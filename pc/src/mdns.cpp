#include "mdns.h"
#include "net.h"
#include <winsock2.h>
#include <ws2tcpip.h>
#include <windows.h>
#include <vector>
#include <string>
#include <cstring>
#include <cstdio>

namespace pp {

static SOCKET g_mdns = INVALID_SOCKET;
static SOCKET g_bcast = INVALID_SOCKET;
static HANDLE g_thread = NULL;
static volatile bool g_run = false;
static int g_port = 8765;
static volatile int g_streams = 1;

static void Put16(std::vector<BYTE>& v, uint16_t x) {
    v.push_back((BYTE)(x >> 8)); v.push_back((BYTE)x);
}
static void Put32(std::vector<BYTE>& v, uint32_t x) {
    v.push_back((BYTE)(x >> 24)); v.push_back((BYTE)(x >> 16));
    v.push_back((BYTE)(x >> 8));  v.push_back((BYTE)x);
}
static void PutName(std::vector<BYTE>& v, const std::string& name) {
    size_t start = 0;
    while (start < name.size()) {
        size_t dot = name.find('.', start);
        std::string label = (dot == std::string::npos) ? name.substr(start) : name.substr(start, dot - start);
        if (label.size() > 63) label = label.substr(0, 63);
        v.push_back((BYTE)label.size());
        v.insert(v.end(), label.begin(), label.end());
        if (dot == std::string::npos) break;
        start = dot + 1;
    }
    v.push_back(0);
}
static std::string HostName() {
    char name[256] = { 0 };
    if (::gethostname(name, sizeof(name)) != 0) return "paintpen-pc";
    return name;
}
static void AddAnswer(std::vector<BYTE>& v, const std::string& name,
                      uint16_t type, uint16_t cls, uint32_t ttl,
                      const std::vector<BYTE>& rdata) {
    PutName(v, name);
    Put16(v, type); Put16(v, cls); Put32(v, ttl);
    Put16(v, (uint16_t)rdata.size());
    v.insert(v.end(), rdata.begin(), rdata.end());
}
static std::vector<BYTE> BuildResponse(const std::vector<BYTE>& query, size_t qEnd) {
    std::vector<BYTE> out;
    uint16_t id = (uint16_t)((query[0] << 8) | query[1]);
    Put16(out, id);
    Put16(out, 0x8400); // response, AA
    Put16(out, 1);     // QDCOUNT: echo question
    Put16(out, 4);     // PTR, SRV, TXT, A
    Put16(out, 0); Put16(out, 0);
    if (qEnd > query.size()) qEnd = query.size();
    out.insert(out.end(), query.begin() + 12, query.begin() + qEnd);

    std::string host = HostName();
    std::string inst = "paintpen-" + host + "._paintpen._tcp.local";
    std::string service = "_paintpen._tcp.local";
    std::string target = host + ".local";

    {   // PTR
        std::vector<BYTE> rd; PutName(rd, inst);
        AddAnswer(out, service, 12, 1, 120, rd);
    }
    {   // SRV
        std::vector<BYTE> rd;
        Put16(rd, 0); Put16(rd, 0); Put16(rd, (uint16_t)g_port);
        PutName(rd, target);
        AddAnswer(out, inst, 33, 1, 120, rd);
    }
    {   // TXT
        std::vector<BYTE> rd;
        char s1[32], s2[32], s3[32];
        snprintf(s1, sizeof(s1), "ver=2");
        snprintf(s2, sizeof(s2), "roi=1");
        snprintf(s3, sizeof(s3), "streams=%d", g_streams > 0 ? g_streams : 1);
        const char* txt[3] = { s1, s2, s3 };
        for (int i = 0; i < 3; ++i) {
            rd.push_back((BYTE)strlen(txt[i]));
            rd.insert(rd.end(), txt[i], txt[i] + strlen(txt[i]));
        }
        AddAnswer(out, inst, 16, 1, 120, rd);
    }
    {   // A
        std::vector<BYTE> rd;
        std::string ip = LocalIPv4();
        IN_ADDR addr; ::inet_pton(AF_INET, ip.c_str(), &addr);
        rd.push_back((BYTE)(addr.S_un.S_addr & 0xFF));
        rd.push_back((BYTE)((addr.S_un.S_addr >> 8) & 0xFF));
        rd.push_back((BYTE)((addr.S_un.S_addr >> 16) & 0xFF));
        rd.push_back((BYTE)((addr.S_un.S_addr >> 24) & 0xFF));
        AddAnswer(out, target, 1, 1, 120, rd);
    }
    return out;
}
// Returns end offset of first question that matches our service, else 0.
static size_t FindQuestion(const std::vector<BYTE>& q) {
    if (q.size() < 12) return 0;
    uint16_t qd = (uint16_t)((q[4] << 8) | q[5]);
    if (qd == 0) return 0;
    size_t p = 12;
    for (uint16_t i = 0; i < qd; ++i) {
        std::string name;
        while (p < q.size() && q[p] != 0) {
            size_t len = q[p++];
            if (p + len > q.size()) return 0;
            name.append((const char*)&q[p], len); p += len;
            if (!name.empty()) name += '.';
        }
        if (p >= q.size()) return 0;
        ++p; // terminal zero
        if (p + 4 > q.size()) return 0;
        uint16_t type = (uint16_t)((q[p] << 8) | q[p + 1]);
        if (type == 12 && name.find("_paintpen") != std::string::npos) return p + 4;
        p += 4;
    }
    return 0;
}
static void Announce() {
    if (g_mdns == INVALID_SOCKET) return;
    std::vector<BYTE> dummy(12, 0);
    dummy[4] = 0; dummy[5] = 1; // one question
    std::vector<BYTE> q;
    Put16(q, 0); Put16(q, 0); Put16(q, 1); Put16(q, 0); Put16(q, 0); Put16(q, 0);
    PutName(q, "_paintpen._tcp.local");
    Put16(q, 12); Put16(q, 1);
    std::vector<BYTE> resp = BuildResponse(q, q.size());
    sockaddr_in dst; memset(&dst, 0, sizeof(dst));
    dst.sin_family = AF_INET;
    dst.sin_port = htons(5353);
    dst.sin_addr.s_addr = inet_addr("224.0.0.251");
    ::sendto(g_mdns, (const char*)resp.data(), (int)resp.size(), 0, (sockaddr*)&dst, sizeof(dst));

    if (g_bcast != INVALID_SOCKET) {
        std::string msg = "PAINTPEN1:" + std::to_string(g_port);
        dst.sin_addr.s_addr = inet_addr("255.255.255.255");
        dst.sin_port = htons(8766);
        ::sendto(g_bcast, msg.c_str(), (int)msg.size(), 0, (sockaddr*)&dst, sizeof(dst));
    }
}
static DWORD WINAPI DiscoveryThread(LPVOID) {
    std::vector<char> buf(9000);
    while (g_run) {
        fd_set fds; FD_ZERO(&fds); FD_SET(g_mdns, &fds);
        TIMEVAL tv = { 1, 0 };
        int r = ::select(0, &fds, NULL, NULL, &tv);
        if (r > 0) {
            sockaddr_in from; int flen = sizeof(from);
            int n = ::recvfrom(g_mdns, buf.data(), (int)buf.size(), 0, (sockaddr*)&from, &flen);
            if (n > 12) {
                std::vector<BYTE> q((BYTE*)buf.data(), (BYTE*)buf.data() + n);
                uint16_t flags = (uint16_t)((q[2] << 8) | q[3]);
                if (!(flags & 0x8000)) {
                    size_t qEnd = FindQuestion(q);
                    if (qEnd) {
                        std::vector<BYTE> resp = BuildResponse(q, qEnd);
                        ::sendto(g_mdns, (const char*)resp.data(), (int)resp.size(), 0,
                                 (sockaddr*)&from, sizeof(from));
                    }
                }
            }
        }
        static int tick = 0;
        if (++tick >= 2) { tick = 0; Announce(); }
    }
    return 0;
}
void StartDiscovery(int tcpPort) {
    if (g_run) return;
    g_port = tcpPort;
    WSADATA wsa; WSAStartup(MAKEWORD(2, 2), &wsa);
    g_mdns = ::socket(AF_INET, SOCK_DGRAM, IPPROTO_UDP);
    int yes = 1;
    ::setsockopt(g_mdns, SOL_SOCKET, SO_REUSEADDR, (const char*)&yes, sizeof(yes));
    sockaddr_in addr; memset(&addr, 0, sizeof(addr));
    addr.sin_family = AF_INET; addr.sin_port = htons(5353); addr.sin_addr.s_addr = htonl(INADDR_ANY);
    ::bind(g_mdns, (sockaddr*)&addr, sizeof(addr));
    ip_mreq mreq;
    mreq.imr_multiaddr.s_addr = inet_addr("224.0.0.251");
    mreq.imr_interface.s_addr = htonl(INADDR_ANY);
    ::setsockopt(g_mdns, IPPROTO_IP, IP_ADD_MEMBERSHIP, (const char*)&mreq, sizeof(mreq));

    g_bcast = ::socket(AF_INET, SOCK_DGRAM, IPPROTO_UDP);
    ::setsockopt(g_bcast, SOL_SOCKET, SO_BROADCAST, (const char*)&yes, sizeof(yes));

    g_run = true;
    g_thread = ::CreateThread(NULL, 0, DiscoveryThread, NULL, 0, NULL);
}
void SetDiscoveryStreams(int n) {
    g_streams = n > 0 ? n : 1;
}

void StopDiscovery() {
    g_run = false;
    if (g_thread) { ::WaitForSingleObject(g_thread, 2000); ::CloseHandle(g_thread); g_thread = NULL; }
    if (g_mdns != INVALID_SOCKET) { ::closesocket(g_mdns); g_mdns = INVALID_SOCKET; }
    if (g_bcast != INVALID_SOCKET) { ::closesocket(g_bcast); g_bcast = INVALID_SOCKET; }
}

} // namespace pp
