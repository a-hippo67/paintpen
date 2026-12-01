#include "net.h"
#include <ws2tcpip.h>
#include <cstring>

namespace pp {

bool SendAll(SOCKET s, const void* data, int len) {
    const char* p = (const char*)data;
    while (len > 0) {
        int n = ::send(s, p, len, 0);
        if (n <= 0) return false;
        p += n; len -= n;
    }
    return true;
}

bool RecvAll(SOCKET s, void* data, int len) {
    char* p = (char*)data;
    while (len > 0) {
        int n = ::recv(s, p, len, 0);
        if (n <= 0) return false;
        p += n; len -= n;
    }
    return true;
}

bool SendMsg(SOCKET s, uint8_t type, const void* payload, uint32_t len) {
    Header h;
    memcpy(h.magic, MAGIC, 4);
    h.type = type; h.flags = 0; h.reserved = 0; h.len = be32(len);
    if (!SendAll(s, &h, sizeof(h))) return false;
    if (len && payload && !SendAll(s, payload, (int)len)) return false;
    return true;
}

bool RecvMsg(SOCKET s, Header& h, std::vector<uint8_t>& payload) {
    if (!RecvAll(s, &h, sizeof(h))) return false;
    if (memcmp(h.magic, MAGIC, 4) != 0) return false;
    uint32_t len = rd32((const uint8_t*)&h.len);
    if (len > 8 * 1024 * 1024) return false;
    payload.resize(len);
    if (len && !RecvAll(s, payload.data(), (int)len)) return false;
    return true;
}

std::string LocalIPv4() {
    char name[256] = { 0 };
    if (::gethostname(name, sizeof(name)) != 0) return "127.0.0.1";
    struct addrinfo hints, *res = NULL;
    memset(&hints, 0, sizeof(hints));
    hints.ai_family = AF_INET; hints.ai_socktype = SOCK_STREAM;
    if (::getaddrinfo(name, NULL, &hints, &res) != 0) return "127.0.0.1";
    std::string out = "127.0.0.1";
    for (struct addrinfo* p = res; p; p = p->ai_next) {
        sockaddr_in* sin = (sockaddr_in*)p->ai_addr;
        if (sin->sin_addr.S_un.S_addr != INADDR_LOOPBACK) {
            char buf[64] = { 0 };
            ::inet_ntop(AF_INET, &sin->sin_addr, buf, sizeof(buf));
            out = buf;
            break;
        }
    }
    ::freeaddrinfo(res);
    return out;
}

} // namespace pp
