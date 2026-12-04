#include "net.h"
#include "app.h"
#include "capture.h"
#include "mdns.h"
#include "input.h"
#include <ws2tcpip.h>
#include <commctrl.h>
#include <cstdarg>
#include <cstdio>
#include <cstring>
#include <string>
#include <vector>

namespace pp {

#define PP_MENU_SHOW   1
#define PP_MENU_SET    2
#define PP_MENU_QUIT   3
#define PP_CLOSE_BTN   201

static const int MAX_STREAMS = 10;

static HINSTANCE g_hInst = NULL;
static HWND g_main = NULL, g_settings = NULL;
static NOTIFYICONDATAW g_nid;
static bool g_running = true;
static volatile int g_clients = 0;
static volatile DWORD g_frames = 0;
static Settings g_set;
static HFONT g_font = NULL, g_smallFont = NULL;

static SOCKET g_listens[MAX_STREAMS + 1];   // [0]=main control, [1..N]=screen streams
static int g_listenCount = 0;
static CRITICAL_SECTION g_clientLock;

static std::wstring IniPath() {
    wchar_t path[MAX_PATH] = { 0 };
    ::GetModuleFileNameW(NULL, path, MAX_PATH);
    wchar_t* slash = wcsrchr(path, L'\\');
    if (slash) *(slash + 1) = 0; else path[0] = 0;
    return std::wstring(path) + L"paintpen.ini";
}
static void LoadSettings() {
    std::wstring ini = IniPath();
    const wchar_t* p = ini.c_str();
    g_set.port = ::GetPrivateProfileIntW(L"paintpen", L"port", 8765, p);
    g_set.fps = ::GetPrivateProfileIntW(L"paintpen", L"fps", 15, p);
    g_set.quality = ::GetPrivateProfileIntW(L"paintpen", L"quality", 80, p);
    g_set.scalePercent = ::GetPrivateProfileIntW(L"paintpen", L"scale", 100, p);
    g_set.roi = ::GetPrivateProfileIntW(L"paintpen", L"roi", 0, p) != 0;
    g_set.stylusMode = ::GetPrivateProfileIntW(L"paintpen", L"stylus", 1, p) != 0;
    g_set.diffMode = ::GetPrivateProfileIntW(L"paintpen", L"diff", 0, p) != 0;
    g_set.batchPen = ::GetPrivateProfileIntW(L"paintpen", L"batch", 0, p) != 0;
    g_set.streams = ::GetPrivateProfileIntW(L"paintpen", L"streams", 1, p);
    g_set.mouseMode = ::GetPrivateProfileIntW(L"paintpen", L"mouse", 1, p);
    if (g_set.streams < 1) g_set.streams = 1;
    if (g_set.streams > MAX_STREAMS) g_set.streams = MAX_STREAMS;
}
static void SaveSettings() {
    std::wstring ini = IniPath();
    const wchar_t* p = ini.c_str();
    wchar_t buf[32];
    swprintf(buf, 32, L"%d", g_set.port);    ::WritePrivateProfileStringW(L"paintpen", L"port", buf, p);
    swprintf(buf, 32, L"%d", g_set.fps);     ::WritePrivateProfileStringW(L"paintpen", L"fps", buf, p);
    swprintf(buf, 32, L"%d", g_set.quality); ::WritePrivateProfileStringW(L"paintpen", L"quality", buf, p);
    swprintf(buf, 32, L"%d", g_set.scalePercent); ::WritePrivateProfileStringW(L"paintpen", L"scale", buf, p);
    ::WritePrivateProfileStringW(L"paintpen", L"roi", g_set.roi ? L"1" : L"0", p);
    ::WritePrivateProfileStringW(L"paintpen", L"stylus", g_set.stylusMode ? L"1" : L"0", p);
    ::WritePrivateProfileStringW(L"paintpen", L"diff", g_set.diffMode ? L"1" : L"0", p);
    ::WritePrivateProfileStringW(L"paintpen", L"batch", g_set.batchPen ? L"1" : L"0", p);
    swprintf(buf, 32, L"%d", g_set.streams); ::WritePrivateProfileStringW(L"paintpen", L"streams", buf, p);
    swprintf(buf, 32, L"%d", g_set.mouseMode); ::WritePrivateProfileStringW(L"paintpen", L"mouse", buf, p);
}

static CRITICAL_SECTION g_logLock;
static std::vector<std::wstring> g_log;

static void AddLog(const wchar_t* fmt, ...) {
    wchar_t buf[512];
    va_list args;
    va_start(args, fmt);
    vswprintf(buf, 512, fmt, args);
    va_end(args);
    SYSTEMTIME st;
    ::GetLocalTime(&st);
    wchar_t line[600];
    swprintf(line, 600, L"[%02d:%02d:%02d] %s", st.wHour, st.wMinute, st.wSecond, buf);
    EnterCriticalSection(&g_logLock);
    g_log.push_back(line);
    if (g_log.size() > 200) g_log.erase(g_log.begin(), g_log.begin() + (g_log.size() - 200));
    LeaveCriticalSection(&g_logLock);
}

// ---- global frame source ---------------------------------------------------
struct Frame {
    uint8_t type = MSG_FRAME_FULL;
    std::vector<BYTE> payload;
    uint32_t seq = 0;
};
static CRITICAL_SECTION g_frameLock;
static std::vector<Frame> g_frameQueue;     // newest at back
static volatile LONG g_seq = 0;
static Pixels g_diffPrev;
static ViewportMsg g_vp;
static bool g_vpValid = false;
static volatile bool g_captureOn = false;
static HANDLE g_captureThread = NULL;

static void PushFrame(uint8_t type, const void* hdr, int hdrLen, const std::vector<BYTE>& jpeg) {
    Frame f;
    f.type = type;
    f.seq = (uint32_t)::InterlockedIncrement((volatile LONG*)&g_seq);
    f.payload.resize(hdrLen + jpeg.size());
    memcpy(f.payload.data(), hdr, hdrLen);
    // Overwrite the header's seq placeholder with the real global sequence.
    if (type == MSG_FRAME_FULL && hdrLen >= 20) wr32(f.payload.data() + 16, f.seq);
    else if ((type == MSG_FRAME_ROI || type == MSG_FRAME_DIFF) && hdrLen >= 28)
        wr32(f.payload.data() + 24, f.seq);
    if (!jpeg.empty()) memcpy(f.payload.data() + hdrLen, jpeg.data(), jpeg.size());
    EnterCriticalSection(&g_frameLock);
    g_frameQueue.push_back(f);
    if (g_frameQueue.size() > 8) g_frameQueue.erase(g_frameQueue.begin(), g_frameQueue.begin() + (g_frameQueue.size() - 8));
    LeaveCriticalSection(&g_frameLock);
}

static DWORD WINAPI CaptureThread(LPVOID) {
    while (g_captureOn) {
        int vsx, vsy, vw, vh;
        GetVirtualScreen(vsx, vsy, vw, vh);
        int scale = g_set.scalePercent;
        if (scale < 10) scale = 10; if (scale > 100) scale = 100;
        int quality = g_set.quality;
        if (quality < 1) quality = 1; if (quality > 100) quality = 100;
        int fps = g_set.fps;
        if (fps < 1) fps = 1; if (fps > 60) fps = 60;

        int cx = vsx, cy = vsy, cw = vw, ch = vh;
        bool roi = false;
        if (g_set.roi && !g_set.diffMode && g_vpValid) {
            cx = g_vp.x; cy = g_vp.y; cw = g_vp.w; ch = g_vp.h;
            if (cw < 64) cw = 64; if (ch < 64) ch = 64;
            if (cx < vsx) cx = vsx; if (cy < vsy) cy = vsy;
            if (cx + cw > vsx + vw) cx = vsx + vw - cw;
            if (cy + ch > vsy + vh) cy = vsy + vh - ch;
            roi = true;
        }
        int ow = cw * scale / 100, oh = ch * scale / 100;
        if (ow < 1) ow = 1; if (oh < 1) oh = 1;

        bool emitted = false;
        if (g_set.diffMode) {
            Pixels cur = CapturePixels(cx, cy, cw, ch, ow, oh);
            int rx = 0, ry = 0, rw = 0, rh = 0;
            bool havePrev = (g_diffPrev.w == cur.w && g_diffPrev.h == cur.h);
            bool changed = havePrev && DiffBoundingBox(g_diffPrev, cur, 18, rx, ry, rw, rh);
            double areaRatio = changed ? (double)rw * rh / (double)(ow * oh) : 1.0;
            if (changed && areaRatio < 0.60) {
                Shot s = EncodePatch(cur, rx, ry, rw, rh, quality);
                RoiHeader h;
                h.rx = htonl(rx); h.ry = htonl(ry); h.rw = htonl(rw); h.rh = htonl(rh);
                h.imgW = htonl(ow); h.imgH = htonl(oh);
                h.seq = 0;   // PushFrame assigns the real global seq
                PushFrame(MSG_FRAME_DIFF, &h, sizeof(h), s.jpeg);
                emitted = true;
            } else {
                Shot s = EncodePixels(cur, quality);
                SnapHeader h;
                h.screenW = htonl(vw); h.screenH = htonl(vh);
                h.imgW = htonl(ow); h.imgH = htonl(oh); h.seq = 0;
                PushFrame(MSG_FRAME_FULL, &h, sizeof(h), s.jpeg);
                emitted = true;
            }
            g_diffPrev = cur;
        } else {
            Shot s = CaptureRect(cx, cy, cw, ch, ow, oh, quality);
            if (roi) {
                RoiHeader h;
                h.rx = htonl(cx); h.ry = htonl(cy); h.rw = htonl(cw); h.rh = htonl(ch);
                h.imgW = htonl(s.w); h.imgH = htonl(s.h); h.seq = 0;
                PushFrame(MSG_FRAME_ROI, &h, sizeof(h), s.jpeg);
            } else {
                SnapHeader h;
                h.screenW = htonl(vw); h.screenH = htonl(vh);
                h.imgW = htonl(s.w); h.imgH = htonl(s.h); h.seq = 0;
                PushFrame(MSG_FRAME_FULL, &h, sizeof(h), s.jpeg);
            }
            emitted = true;
        }
        (void)emitted;
        ::InterlockedIncrement((volatile LONG*)&g_frames);
        InputWatchdog();
        InputPoll();          // flush a DOWN that waited out the jitter window
        ::Sleep(1000 / fps);
    }
    return 0;
}

// ---- connections -----------------------------------------------------------
static void RestartListener();

struct Client {
    SOCKET sock;
    CRITICAL_SECTION lock;
    volatile bool alive;
};

static DWORD WINAPI ReceiverThread(LPVOID param) {
    Client* c = (Client*)param;
    Header h;
    std::vector<BYTE> payload;
    while (c->alive) {
        if (!RecvMsg(c->sock, h, payload)) break;
        if (h.type == MSG_PEN || h.type == MSG_TOUCH) {
            if (payload.size() >= sizeof(EventMsg)) {
                EventMsg e;
                memcpy(&e, payload.data(), sizeof(e));
                int x = (int16_t)rd16((const uint8_t*)&e.x);
                int y = (int16_t)rd16((const uint8_t*)&e.y);
                InjectMouse(x, y, e.action, h.type == MSG_PEN ? 2 : 1);
            }
        } else if (h.type == MSG_PEN_BATCH) {
            // count:uint16 followed by N x EventMsg(10B). Execute in order on pen-up.
            if (payload.size() >= 2) {
                int count = rd16(payload.data());
                int maxCount = (int)((payload.size() - 2) / sizeof(EventMsg));
                if (count > maxCount) count = maxCount;
                for (int i = 0; i < count; ++i) {
                    EventMsg e;
                    memcpy(&e, payload.data() + 2 + i * sizeof(EventMsg), sizeof(e));
                    int x = (int16_t)rd16((const uint8_t*)&e.x);
                    int y = (int16_t)rd16((const uint8_t*)&e.y);
                    InjectMouse(x, y, e.action, e.button == 2 ? 2 : 1);
                }
                AddLog(L"收到笔迹批量 %d 点", count);
            }
        } else if (h.type == MSG_VIEWPORT) {
            if (payload.size() >= sizeof(ViewportMsg)) {
                ViewportMsg v;
                memcpy(&v, payload.data(), sizeof(v));
                g_vp.x = (int32_t)rd32((const uint8_t*)&v.x);
                g_vp.y = (int32_t)rd32((const uint8_t*)&v.y);
                g_vp.w = (int32_t)rd32((const uint8_t*)&v.w);
                g_vp.h = (int32_t)rd32((const uint8_t*)&v.h);
                g_vpValid = true;
            }
        } else if (h.type == MSG_CONFIG) {
            if (payload.size() >= sizeof(ConfigMsg)) {
                ConfigMsg cfg;
                memcpy(&cfg, payload.data(), sizeof(cfg));
                g_set.roi = cfg.roiEnabled != 0;
                g_set.stylusMode = cfg.stylusMode != 0;
                g_set.batchPen = (cfg.flags & 0x01) != 0;
                int newMouse = (cfg.flags >> 2) & 0x03;
                if (newMouse > 2) newMouse = 2;
                g_set.mouseMode = newMouse;
                SetMouseMode(newMouse);
                bool newDiff = (cfg.flags & 0x02) != 0;
                if (newDiff != g_set.diffMode) g_diffPrev.w = 0;   // force a full keyframe
                g_set.diffMode = newDiff;
                if (cfg.quality) g_set.quality = cfg.quality;
                if (cfg.fps) g_set.fps = cfg.fps;
                uint16_t sp = rd16((const uint8_t*)&cfg.scalePercent);
                if (sp) g_set.scalePercent = sp;
                int newStreams = cfg.streamCount;
                if (newStreams < 1) newStreams = 1;
                if (newStreams > MAX_STREAMS) newStreams = MAX_STREAMS;
                if (newStreams != g_set.streams) {
                    g_set.streams = newStreams;
                    RestartListener();   // reopen P+1..P+N for the new stream count
                }
                SetDiscoveryStreams(g_set.streams);
                SaveSettings();
                AddLog(L"平板下发设置: %d FPS Q%d 缩放%d%% 差分%d 批绘%d 流%d",
                       g_set.fps, g_set.quality, g_set.scalePercent,
                       g_set.diffMode ? 1 : 0, g_set.batchPen ? 1 : 0, g_set.streams);
            }
        } else if (h.type == MSG_INJECT_LOG) {
            if (!payload.empty() && payload[0] == 1) InjectLogClear();
            InjectLogEntry entries[128];
            int n = InjectLogCopy(entries, 128);
            std::vector<BYTE> rep(2 + n * 12);
            wr16(rep.data(), (uint16_t)n);   // big endian, like the rest of the protocol
            for (int i = 0; i < n; ++i) {
                BYTE* q = rep.data() + 2 + i * 12;
                wr32(q, entries[i].t);
                wr16(q + 4, (uint16_t)entries[i].x);
                wr16(q + 6, (uint16_t)entries[i].y);
                q[8] = entries[i].action; q[9] = entries[i].button;
                q[10] = entries[i].injected; q[11] = 0;
            }
            EnterCriticalSection(&c->lock);
            SendMsg(c->sock, MSG_INJECT_LOG, rep.data(), (uint32_t)rep.size());
            LeaveCriticalSection(&c->lock);
        } else if (h.type == MSG_PING) {
            EnterCriticalSection(&c->lock);
            SendMsg(c->sock, MSG_PONG, NULL, 0);
            LeaveCriticalSection(&c->lock);
        }
    }
    c->alive = false;
    ::shutdown(c->sock, SD_BOTH);
    return 0;
}

static DWORD WINAPI StreamThread(LPVOID param) {
    struct StreamArg { SOCKET sock; int index; };
    StreamArg* arg = (StreamArg*)param;
    SOCKET s = arg->sock;
    int index = arg->index;
    delete arg;

    int fps = g_set.fps / g_set.streams;
    if (fps < 1) fps = 1;
    if (fps > 60) fps = 60;
    int interval = 1000 / fps;
    // phase offset: stream i starts i*(interval/N) ms late -> evenly spaced frames
    int phase = index * interval / (g_set.streams > 0 ? g_set.streams : 1);
    if (phase > 0) ::Sleep(phase);

    uint32_t lastSeq = 0;
    // A newly attached stream must get a keyframe first: DIFF patches are useless
    // to a tablet that has no cached bitmap yet (and a static screen emits only DIFF).
    {
        int vsx, vsy, vw, vh;
        GetVirtualScreen(vsx, vsy, vw, vh);
        int scale = g_set.scalePercent;
        if (scale < 10) scale = 10; if (scale > 100) scale = 100;
        int quality = g_set.quality;
        if (quality < 1) quality = 1; if (quality > 100) quality = 100;
        int ow = vw * scale / 100, oh = vh * scale / 100;
        if (ow < 1) ow = 1; if (oh < 1) oh = 1;
        Shot shot = CaptureRect(vsx, vsy, vw, vh, ow, oh, quality);
        SnapHeader sh;
        sh.screenW = htonl(vw); sh.screenH = htonl(vh);
        sh.imgW = htonl(ow); sh.imgH = htonl(oh);
        lastSeq = (uint32_t)::InterlockedIncrement((volatile LONG*)&g_seq);
        sh.seq = htonl(lastSeq);
        std::vector<BYTE> key(sizeof(sh) + shot.jpeg.size());
        memcpy(key.data(), &sh, sizeof(sh));
        if (!shot.jpeg.empty()) memcpy(key.data() + sizeof(sh), shot.jpeg.data(), shot.jpeg.size());
        if (!SendMsg(s, MSG_FRAME_FULL, key.data(), (uint32_t)key.size())) { ::closesocket(s); return 0; }
    }
    while (g_running) {
        Frame f;
        bool has = false;
        EnterCriticalSection(&g_frameLock);
        for (int i = (int)g_frameQueue.size() - 1; i >= 0; --i) {
            if (g_frameQueue[i].seq > lastSeq) {
                f = g_frameQueue[i];
                lastSeq = f.seq;
                has = true;
                break;
            }
        }
        LeaveCriticalSection(&g_frameLock);
        if (has) {
            if (!SendMsg(s, f.type, f.payload.data(), (uint32_t)f.payload.size())) break;
        }
        ::Sleep(interval);
    }
    ::closesocket(s);
    return 0;
}

static DWORD WINAPI MainClientThread(LPVOID param) {
    SOCKET s = (SOCKET)(ULONG_PTR)param;
    Client c;
    memset(&c, 0, sizeof(c));
    c.sock = s;
    c.alive = true;
    InitializeCriticalSection(&c.lock);
    ::InterlockedIncrement((volatile LONG*)&g_clients);
    ReceiverThread(&c);
    c.alive = false;
    ::closesocket(s);
    InputReset();            // client gone -> stop driving the mouse
    ::InterlockedDecrement((volatile LONG*)&g_clients);
    DeleteCriticalSection(&c.lock);
    AddLog(L"控制连接断开 (当前 %d)", g_clients - 1);
    return 0;
}

static DWORD WINAPI ListenThread(LPVOID) {
    fd_set fds;
    while (g_running) {
        FD_ZERO(&fds);
        int maxFd = 0;
        for (int i = 0; i < g_listenCount; ++i) {
            if (g_listens[i] != INVALID_SOCKET) {
                FD_SET(g_listens[i], &fds);
                if ((int)g_listens[i] > maxFd) maxFd = (int)g_listens[i];
            }
        }
        TIMEVAL tv = { 1, 0 };
        int r = ::select(0, &fds, NULL, NULL, &tv);
        if (r <= 0) continue;
        for (int i = 0; i < g_listenCount; ++i) {
            SOCKET ls = g_listens[i];
            if (ls == INVALID_SOCKET || !FD_ISSET(ls, &fds)) continue;
            sockaddr_in peer;
            int plen = sizeof(peer);
            SOCKET c = ::accept(ls, (sockaddr*)&peer, &plen);
            if (c == INVALID_SOCKET) continue;
            char ip[64] = { 0 };
            ::inet_ntop(AF_INET, &peer.sin_addr, ip, sizeof(ip));
            if (i == 0) {
                AddLog(L"控制连接 %hs:%d", ip, (int)ntohs(peer.sin_port));
                HANDLE t = ::CreateThread(NULL, 0, MainClientThread, (LPVOID)(ULONG_PTR)c, 0, NULL);
                if (t) ::CloseHandle(t); else ::closesocket(c);
            } else {
                AddLog(L"画面流 %d 接入 %hs:%d", i, ip, (int)ntohs(peer.sin_port));
                struct StreamArg { SOCKET sock; int index; };
                StreamArg* arg = new StreamArg;
                arg->sock = c; arg->index = i;
                HANDLE t = ::CreateThread(NULL, 0, StreamThread, arg, 0, NULL);
                if (!t) { ::closesocket(c); delete arg; } else ::CloseHandle(t);
            }
        }
    }
    return 0;
}

static void RestartListener() {
    for (int i = 0; i < MAX_STREAMS + 1; ++i) {
        if (g_listens[i] != INVALID_SOCKET) { ::closesocket(g_listens[i]); g_listens[i] = INVALID_SOCKET; }
    }
    g_listenCount = g_set.streams + 1;
    int yes = 1;
    for (int i = 0; i < g_listenCount; ++i) {
        SOCKET ls = ::socket(AF_INET, SOCK_STREAM, IPPROTO_TCP);
        g_listens[i] = ls;
        ::setsockopt(ls, SOL_SOCKET, SO_REUSEADDR, (const char*)&yes, sizeof(yes));
        sockaddr_in addr;
        memset(&addr, 0, sizeof(addr));
        addr.sin_family = AF_INET;
        addr.sin_port = htons((u_short)(g_set.port + i));
        addr.sin_addr.s_addr = htonl(INADDR_ANY);
        int wsaErr = 0;
        if (::bind(ls, (sockaddr*)&addr, sizeof(addr)) != 0) wsaErr = ::WSAGetLastError();
        else if (::listen(ls, SOMAXCONN) != 0) wsaErr = ::WSAGetLastError();
        if (wsaErr != 0) {
            AddLog(L"端口 %d 绑定失败 WSA=%d", g_set.port + i, wsaErr);
            if (i == 0) MessageBoxW(g_main, L"主端口绑定失败，请在平板端或 ini 中换端口。", L"PaintPen", MB_ICONERROR);
        }
    }
    AddLog(L"监听: 控制 %d + 画面流 %d..%d", g_set.port, g_set.port + 1,
           g_set.port + g_set.streams);
}

// ---- UI --------------------------------------------------------------------
static LRESULT CALLBACK SettingsWndProc(HWND h, UINT msg, WPARAM wp, LPARAM lp) {
    switch (msg) {
    case WM_CREATE: {
        wchar_t buf[2048];
        swprintf(buf, 2048,
            L"PaintPen 设置（只读）\r\n\r\n"
            L"设置只在平板主界面改，连接时下发；\r\n"
            L"电脑端与画布中均不可改。\r\n\r\n"
            L"主端口：%d\r\n"
            L"画面端口：%d-%d（%d 路，每路约 %d FPS）\r\n"
            L"总帧率：%d FPS  质量：%d  缩放：%d%%\r\n"
            L"ROI：%ls  差分：%ls  笔迹批绘：%ls\r\n"
            L"手写笔：%ls  鼠标：%ls\r\n",
            g_set.port, g_set.port + 1, g_set.port + g_set.streams, g_set.streams,
            g_set.fps / g_set.streams > 0 ? g_set.fps / g_set.streams : 1,
            g_set.fps, g_set.quality, g_set.scalePercent,
            g_set.roi ? L"开" : L"关",
            g_set.diffMode ? L"开" : L"关",
            g_set.batchPen ? L"开" : L"关",
            g_set.stylusMode ? L"开" : L"关",
            g_set.mouseMode == 0 ? L"完全关闭" : (g_set.mouseMode == 1 ? L"仅手写笔" : L"手写笔+触摸"));
        HWND txt = ::CreateWindowExW(0, L"EDIT", buf,
            WS_CHILD | WS_VISIBLE | ES_MULTILINE | ES_READONLY | ES_AUTOVSCROLL | WS_VSCROLL,
            12, 12, 440, 520, h, NULL, g_hInst, NULL);
        HWND btn = ::CreateWindowExW(0, L"BUTTON", L"关闭",
            WS_CHILD | WS_VISIBLE | BS_DEFPUSHBUTTON, 190, 544, 100, 28,
            h, (HMENU)(INT_PTR)PP_CLOSE_BTN, g_hInst, NULL);
        if (g_smallFont) ::SendMessageW(txt, WM_SETFONT, (WPARAM)g_smallFont, TRUE);
        if (g_font) ::SendMessageW(btn, WM_SETFONT, (WPARAM)g_font, TRUE);
        return 0;
    }
    case WM_COMMAND:
        if (LOWORD(wp) == PP_CLOSE_BTN) ::ShowWindow(h, SW_HIDE);
        return 0;
    case WM_CLOSE:
        ::ShowWindow(h, SW_HIDE);
        return 0;
    }
    return ::DefWindowProcW(h, msg, wp, lp);
}

static void ShowSettings() {
    if (g_settings && ::IsWindow(g_settings)) {
        ::ShowWindow(g_settings, SW_SHOW); ::SetForegroundWindow(g_settings); return;
    }
    g_settings = ::CreateWindowExW(WS_EX_DLGMODALFRAME, L"PPSettings", L"PaintPen 设置（只读）",
        WS_OVERLAPPED | WS_CAPTION | WS_SYSMENU, CW_USEDEFAULT, CW_USEDEFAULT, 480, 620,
        NULL, NULL, g_hInst, NULL);
    if (g_settings) { ::ShowWindow(g_settings, SW_SHOW); ::UpdateWindow(g_settings); }
}

static LRESULT CALLBACK MainWndProc(HWND h, UINT msg, WPARAM wp, LPARAM lp) {
    switch (msg) {
    case WM_CREATE:
        memset(&g_nid, 0, sizeof(g_nid));
        g_nid.cbSize = sizeof(NOTIFYICONDATA);
        g_nid.hWnd = h; g_nid.uID = 1;
        g_nid.uFlags = NIF_ICON | NIF_MESSAGE | NIF_TIP;
        g_nid.uCallbackMessage = WM_APP + 1;
        g_nid.hIcon = ::LoadIcon(NULL, IDI_APPLICATION);
        wcscpy(g_nid.szTip, L"PaintPen 屏幕手写服务");
        ::Shell_NotifyIconW(NIM_ADD, &g_nid);
        ::SetTimer(h, 1, 1000, NULL);
        return 0;
    case WM_APP + 1:
        if (lp == WM_LBUTTONUP || lp == WM_LBUTTONDBLCLK) {
            ::ShowWindow(h, SW_SHOW); ::SetForegroundWindow(h);
        } else if (lp == WM_RBUTTONUP) {
            POINT pt; ::GetCursorPos(&pt);
            HMENU menu = ::CreatePopupMenu();
            ::AppendMenuW(menu, MF_STRING, PP_MENU_SHOW, L"显示窗口");
            ::AppendMenuW(menu, MF_STRING, PP_MENU_SET, L"设置（只读）");
            ::AppendMenuW(menu, MF_SEPARATOR, 0, NULL);
            ::AppendMenuW(menu, MF_STRING, PP_MENU_QUIT, L"退出");
            ::SetForegroundWindow(h);
            ::TrackPopupMenu(menu, TPM_RIGHTBUTTON, pt.x, pt.y, 0, h, NULL);
            ::DestroyMenu(menu);
        }
        return 0;
    case WM_COMMAND:
        if (LOWORD(wp) == PP_MENU_SHOW) { ::ShowWindow(h, SW_SHOW); ::SetForegroundWindow(h); }
        else if (LOWORD(wp) == PP_MENU_SET) ShowSettings();
        else if (LOWORD(wp) == PP_MENU_QUIT) { g_running = false; ::PostQuitMessage(0); }
        return 0;
    case WM_CLOSE:
        ::ShowWindow(h, SW_HIDE);
        return 0;
    case WM_TIMER:
        InputWatchdog();
        ::InvalidateRect(h, NULL, FALSE);
        return 0;
    case WM_PAINT: {
        PAINTSTRUCT ps;
        HDC dc = ::BeginPaint(h, &ps);
        int vsx, vsy, vw, vh; GetVirtualScreen(vsx, vsy, vw, vh);
        wchar_t buf[4096];
        swprintf(buf, 4096,
            L"PaintPen 屏幕手写服务 v2\r\n\r\n"
            L"本机 IP：%hs\r\n控制端口：%d  画面端口：%d-%d (%d 路)\r\n"
            L"控制连接：%d  已发帧：%u\r\n"
            L"屏幕：%dx%d (原点 %d,%d)\r\n"
            L"设置由平板下发：%d FPS  Q%d  缩放%d%%\r\n"
            L"ROI：%ls  差分：%ls  笔迹批绘：%ls\r\n\r\n"
            L"关闭窗口会缩到托盘；单击图标或右键菜单恢复。",
            LocalIPv4().c_str(), g_set.port, g_set.port + 1, g_set.port + g_set.streams,
            g_set.streams, g_clients, g_frames, vw, vh, vsx, vsy,
            g_set.fps, g_set.quality, g_set.scalePercent,
            g_set.roi ? L"开" : L"关",
            g_set.diffMode ? L"开" : L"关",
            g_set.batchPen ? L"开" : L"关");
        EnterCriticalSection(&g_logLock);
        size_t start = g_log.size() > 8 ? g_log.size() - 8 : 0;
        for (size_t i = start; i < g_log.size(); ++i) {
            wcscat(buf, L"\r\n"); wcscat(buf, g_log[i].c_str());
        }
        LeaveCriticalSection(&g_logLock);
        RECT rc; ::GetClientRect(h, &rc);
        ::SetBkMode(dc, TRANSPARENT);
        HGDIOBJ oldFont = g_font ? ::SelectObject(dc, g_font) : NULL;
        ::DrawTextW(dc, buf, -1, &rc, DT_LEFT | DT_TOP);
        if (oldFont) ::SelectObject(dc, oldFont);
        ::EndPaint(h, &ps);
        return 0;
    }
    case WM_DESTROY:
        g_running = false;
        ::Shell_NotifyIconW(NIM_DELETE, &g_nid);
        ::KillTimer(h, 1);
        ::PostQuitMessage(0);
        return 0;
    }
    return ::DefWindowProcW(h, msg, wp, lp);
}

void RunApp(HINSTANCE hInst) {
    g_hInst = hInst;
    ::SetProcessDPIAware();
    for (int i = 0; i < MAX_STREAMS + 1; ++i) g_listens[i] = INVALID_SOCKET;
    InitializeCriticalSection(&g_clientLock);
    InitializeCriticalSection(&g_frameLock);
    HDC sdc = ::GetDC(NULL);
    int dpiY = ::GetDeviceCaps(sdc, LOGPIXELSY);
    g_font = ::CreateFontW(-MulDiv(10, dpiY, 72),
        0, 0, 0, FW_NORMAL, 0, 0, 0, DEFAULT_CHARSET,
        OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, CLEARTYPE_QUALITY, DEFAULT_PITCH,
        L"Microsoft YaHei UI");
    g_smallFont = ::CreateFontW(-MulDiv(8, dpiY, 72),
        0, 0, 0, FW_NORMAL, 0, 0, 0, DEFAULT_CHARSET,
        OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, CLEARTYPE_QUALITY, DEFAULT_PITCH,
        L"Microsoft YaHei UI");
    ::ReleaseDC(NULL, sdc);
    InitializeCriticalSection(&g_logLock);
    LoadSettings();
    InitGdiPlus();
    WSADATA wsa; WSAStartup(MAKEWORD(2, 2), &wsa);

    WNDCLASSW wc;
    memset(&wc, 0, sizeof(wc));
    wc.lpfnWndProc = MainWndProc; wc.hInstance = hInst;
    wc.hIcon = ::LoadIcon(NULL, IDI_APPLICATION);
    wc.hCursor = ::LoadCursor(NULL, IDC_ARROW);
    wc.hbrBackground = (HBRUSH)(COLOR_WINDOW + 1);
    wc.lpszClassName = L"PaintPenMain";
    ::RegisterClassW(&wc);
    WNDCLASSW wc2 = wc;
    wc2.lpfnWndProc = SettingsWndProc;
    wc2.lpszClassName = L"PPSettings";
    ::RegisterClassW(&wc2);

    g_main = ::CreateWindowExW(0, L"PaintPenMain", L"PaintPen - 屏幕手写服务",
        WS_OVERLAPPEDWINDOW, CW_USEDEFAULT, CW_USEDEFAULT, 560, 460,
        NULL, NULL, hInst, NULL);
    if (g_main) { ::ShowWindow(g_main, SW_SHOW); ::UpdateWindow(g_main); }

    RestartListener();
    HANDLE listenThread = ::CreateThread(NULL, 0, ListenThread, NULL, 0, NULL);
    if (listenThread) ::CloseHandle(listenThread);
    g_captureOn = true;
    g_captureThread = ::CreateThread(NULL, 0, CaptureThread, NULL, 0, NULL);
    StartDiscovery(g_set.port);
    SetDiscoveryStreams(g_set.streams);

    MSG msg;
    while (g_running && ::GetMessageW(&msg, NULL, 0, 0) > 0) {
        ::TranslateMessage(&msg); ::DispatchMessageW(&msg);
    }
    g_running = false;
    g_captureOn = false;
    if (g_captureThread) { ::WaitForSingleObject(g_captureThread, 3000); ::CloseHandle(g_captureThread); }
    for (int i = 0; i < MAX_STREAMS + 1; ++i) {
        if (g_listens[i] != INVALID_SOCKET) { ::closesocket(g_listens[i]); g_listens[i] = INVALID_SOCKET; }
    }
    StopDiscovery();
    ShutdownGdiPlus();
    if (g_smallFont) ::DeleteObject(g_smallFont);
    if (g_font) ::DeleteObject(g_font);
    DeleteCriticalSection(&g_frameLock);
    DeleteCriticalSection(&g_logLock);
    DeleteCriticalSection(&g_clientLock);
    WSACleanup();
}

} // namespace pp
