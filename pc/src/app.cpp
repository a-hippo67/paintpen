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

namespace pp {

#define PP_PORT_EDIT   101
#define PP_FPS_EDIT    102
#define PP_Q_EDIT      103
#define PP_SCALE_EDIT  104
#define PP_ROI_CHECK   105
#define PP_SAVE_BTN    106
#define PP_MENU_SHOW   1
#define PP_MENU_SET    2
#define PP_MENU_QUIT   3

static HINSTANCE g_hInst = NULL;
static HWND g_main = NULL, g_settings = NULL;
static NOTIFYICONDATAW g_nid;
static bool g_running = true;
static SOCKET g_listen = INVALID_SOCKET;
static volatile int g_clients = 0;
static volatile DWORD g_frames = 0;
static Settings g_set;
static HFONT g_font = NULL;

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
}
static void SaveSettings() {
    std::wstring ini = IniPath();
    const wchar_t* p = ini.c_str();
    wchar_t buf[32];
    swprintf(buf, 32, L"%d", g_set.port);
    ::WritePrivateProfileStringW(L"paintpen", L"port", buf, p);
    swprintf(buf, 32, L"%d", g_set.fps);
    ::WritePrivateProfileStringW(L"paintpen", L"fps", buf, p);
    swprintf(buf, 32, L"%d", g_set.quality);
    ::WritePrivateProfileStringW(L"paintpen", L"quality", buf, p);
    swprintf(buf, 32, L"%d", g_set.scalePercent);
    ::WritePrivateProfileStringW(L"paintpen", L"scale", buf, p);
    ::WritePrivateProfileStringW(L"paintpen", L"roi", g_set.roi ? L"1" : L"0", p);
    ::WritePrivateProfileStringW(L"paintpen", L"stylus", g_set.stylusMode ? L"1" : L"0", p);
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

struct Client {
    SOCKET sock;
    CRITICAL_SECTION lock;
    volatile bool alive;
    ConfigMsg cfg;
    ViewportMsg vp;
    bool vpValid;
    bool firstFrame;
};

// registry of live clients, used to push PC-side settings changes immediately
static CRITICAL_SECTION g_clientLock;
static std::vector<Client*> g_clientList;

static void SyncSettingsToClients() {
    EnterCriticalSection(&g_clientLock);
    for (size_t i = 0; i < g_clientList.size(); ++i) {
        Client* c = g_clientList[i];
        c->cfg.quality = (uint8_t)g_set.quality;
        c->cfg.fps = (uint8_t)g_set.fps;
        c->cfg.scalePercent = (uint16_t)g_set.scalePercent;
        c->cfg.roiEnabled = g_set.roi ? 1 : 0;
        c->cfg.stylusMode = g_set.stylusMode ? 1 : 0;
    }
    LeaveCriticalSection(&g_clientLock);
}

static DWORD WINAPI SenderThread(LPVOID param) {
    Client* c = (Client*)param;
    uint32_t seq = 0;
    while (c->alive) {
        int vsx, vsy, vw, vh;
        GetVirtualScreen(vsx, vsy, vw, vh);
        int scale = c->cfg.scalePercent > 0 ? c->cfg.scalePercent : g_set.scalePercent;
        if (scale < 10) scale = 10; if (scale > 100) scale = 100;
        int quality = c->cfg.quality > 0 ? c->cfg.quality : g_set.quality;
        int fps = c->cfg.fps > 0 ? c->cfg.fps : g_set.fps;
        if (fps < 1) fps = 1; if (fps > 60) fps = 60;
        std::vector<BYTE> payload;
        uint8_t type = MSG_FRAME_FULL;
        Shot shot;

        if (c->cfg.roiEnabled && c->vpValid && !c->firstFrame) {
            int rx = c->vp.x, ry = c->vp.y, rw = c->vp.w, rh = c->vp.h;
            if (rw < 64) rw = 64; if (rh < 64) rh = 64;
            if (rx < vsx) rx = vsx; if (ry < vsy) ry = vsy;
            if (rx + rw > vsx + vw) rx = vsx + vw - rw;
            if (ry + rh > vsy + vh) ry = vsy + vh - rh;
            if (rx < vsx) rx = vsx; if (ry < vsy) ry = vsy;
            int ow = rw * scale / 100, oh = rh * scale / 100;
            if (ow < 1) ow = 1; if (oh < 1) oh = 1;
            shot = CaptureRect(rx, ry, rw, rh, ow, oh, quality);
            RoiHeader rhdr;
            rhdr.rx = htonl(rx); rhdr.ry = htonl(ry);
            rhdr.rw = htonl(rw); rhdr.rh = htonl(rh);
            rhdr.imgW = htonl(shot.w); rhdr.imgH = htonl(shot.h);
            rhdr.seq = htonl(seq++);
            payload.resize(sizeof(RoiHeader) + shot.jpeg.size());
            memcpy(payload.data(), &rhdr, sizeof(rhdr));
            if (!shot.jpeg.empty()) memcpy(payload.data() + sizeof(rhdr), shot.jpeg.data(), shot.jpeg.size());
            type = MSG_FRAME_ROI;
        } else {
            int ow = vw * scale / 100, oh = vh * scale / 100;
            if (ow < 1) ow = 1; if (oh < 1) oh = 1;
            shot = CaptureRect(vsx, vsy, vw, vh, ow, oh, quality);
            SnapHeader sh;
            sh.screenW = htonl(vw); sh.screenH = htonl(vh);
            sh.imgW = htonl(shot.w); sh.imgH = htonl(shot.h);
            sh.seq = htonl(seq++);
            payload.resize(sizeof(SnapHeader) + shot.jpeg.size());
            memcpy(payload.data(), &sh, sizeof(sh));
            if (!shot.jpeg.empty()) memcpy(payload.data() + sizeof(sh), shot.jpeg.data(), shot.jpeg.size());
            c->firstFrame = false;   // always send one full frame so tablet learns screen size
        }
        if (payload.empty()) { ::Sleep(50); continue; }
        EnterCriticalSection(&c->lock);
        bool ok = SendMsg(c->sock, type, payload.data(), (uint32_t)payload.size());
        LeaveCriticalSection(&c->lock);
        if (!ok) { c->alive = false; break; }
        ::InterlockedIncrement((volatile LONG*)&g_frames);
        InputWatchdog();              // pen signal silence -> release held button
        ::Sleep(1000 / fps);
    }
    return 0;
}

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
        } else if (h.type == MSG_VIEWPORT) {
            if (payload.size() >= sizeof(ViewportMsg)) {
                ViewportMsg v;
                memcpy(&v, payload.data(), sizeof(v));
                c->vp.x = (int32_t)rd32((const uint8_t*)&v.x);
                c->vp.y = (int32_t)rd32((const uint8_t*)&v.y);
                c->vp.w = (int32_t)rd32((const uint8_t*)&v.w);
                c->vp.h = (int32_t)rd32((const uint8_t*)&v.h);
                c->vpValid = true;
            }
        } else if (h.type == MSG_CONFIG) {
            if (payload.size() >= sizeof(ConfigMsg)) {
                ConfigMsg cfg;
                memcpy(&cfg, payload.data(), sizeof(cfg));
                c->cfg.roiEnabled = cfg.roiEnabled;
                c->cfg.stylusMode = cfg.stylusMode;
                c->cfg.quality = cfg.quality ? cfg.quality : g_set.quality;
                c->cfg.fps = cfg.fps ? cfg.fps : g_set.fps;
                uint16_t sp = rd16((const uint8_t*)&cfg.scalePercent);
                c->cfg.scalePercent = sp ? sp : (uint16_t)g_set.scalePercent;
            }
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

static DWORD WINAPI ClientThread(LPVOID param) {
    SOCKET s = (SOCKET)(ULONG_PTR)param;
    Client c;
    memset(&c, 0, sizeof(c));
    c.sock = s;
    c.alive = true;
    c.firstFrame = true;
    c.cfg.quality = g_set.quality;
    c.cfg.fps = g_set.fps;
    c.cfg.scalePercent = (uint16_t)g_set.scalePercent;
    c.cfg.roiEnabled = g_set.roi ? 1 : 0;
    c.cfg.stylusMode = g_set.stylusMode ? 1 : 0;
    InitializeCriticalSection(&c.lock);
    ::InterlockedIncrement((volatile LONG*)&g_clients);
    EnterCriticalSection(&g_clientLock);
    g_clientList.push_back(&c);
    LeaveCriticalSection(&g_clientLock);
    HANDLE sender = ::CreateThread(NULL, 0, SenderThread, &c, 0, NULL);
    ReceiverThread(&c);
    c.alive = false;
    if (sender) { ::WaitForSingleObject(sender, 3000); ::CloseHandle(sender); }
    ::closesocket(s);
    InputWatchdog();               // client gone -> release any held pen button
    EnterCriticalSection(&g_clientLock);
    for (size_t i = 0; i < g_clientList.size(); ++i) {
        if (g_clientList[i] == &c) { g_clientList.erase(g_clientList.begin() + i); break; }
    }
    LeaveCriticalSection(&g_clientLock);
    DeleteCriticalSection(&c.lock);
    AddLog(L"客户端断开 (当前连接数 %d)", g_clients - 1);
    ::InterlockedDecrement((volatile LONG*)&g_clients);
    return 0;
}

static DWORD WINAPI ListenThread(LPVOID) {
    g_listen = ::socket(AF_INET, SOCK_STREAM, IPPROTO_TCP);
    int yes = 1;
    ::setsockopt(g_listen, SOL_SOCKET, SO_REUSEADDR, (const char*)&yes, sizeof(yes));
    sockaddr_in addr;
    memset(&addr, 0, sizeof(addr));
    addr.sin_family = AF_INET;
    addr.sin_port = htons((u_short)g_set.port);
    addr.sin_addr.s_addr = htonl(INADDR_ANY);
    int wsaErr = 0;
    if (::bind(g_listen, (sockaddr*)&addr, sizeof(addr)) != 0) wsaErr = ::WSAGetLastError();
    else if (::listen(g_listen, SOMAXCONN) != 0) wsaErr = ::WSAGetLastError();
    if (wsaErr != 0) {
        ::closesocket(g_listen); g_listen = INVALID_SOCKET;
        AddLog(L"监听失败: WSA错误 %d (端口 %d 被占用或无权限?)", wsaErr, g_set.port);
        MessageBoxW(g_main, L"端口绑定失败，请在设置里换一个端口。", L"PaintPen", MB_ICONERROR);
        return 0;
    }
    AddLog(L"监听中: 端口 %d", g_set.port);
    while (g_running) {
        sockaddr_in peer;
        int plen = sizeof(peer);
        SOCKET c = ::accept(g_listen, (sockaddr*)&peer, &plen);
        if (c == INVALID_SOCKET) {
            if (g_running) AddLog(L"accept 失败: WSA错误 %d", ::WSAGetLastError());
            break;
        }
        char ip[64] = { 0 };
        ::inet_ntop(AF_INET, &peer.sin_addr, ip, sizeof(ip));
        AddLog(L"客户端接入 %hs:%d", ip, (int)ntohs(peer.sin_port));
        HANDLE t = ::CreateThread(NULL, 0, ClientThread, (LPVOID)(ULONG_PTR)c, 0, NULL);
        if (t) ::CloseHandle(t); else ::closesocket(c);
    }
    return 0;
}

static void RestartListener() {
    if (g_listen != INVALID_SOCKET) { ::closesocket(g_listen); g_listen = INVALID_SOCKET; }
    HANDLE t = ::CreateThread(NULL, 0, ListenThread, NULL, 0, NULL);
    if (t) ::CloseHandle(t);
}

static LRESULT CALLBACK SettingsWndProc(HWND h, UINT msg, WPARAM wp, LPARAM lp) {
    switch (msg) {
    case WM_CREATE: {
        const int x0 = 16, w = 140;
        int y = 16;
        struct Row { int id; const wchar_t* label; };
        Row rows[4] = {
            { PP_PORT_EDIT, L"监听端口" }, { PP_FPS_EDIT, L"帧率 FPS" },
            { PP_Q_EDIT, L"JPEG 质量 (1-100)" }, { PP_SCALE_EDIT, L"分辨率缩放 %" }
        };
        for (int i = 0; i < 4; ++i) {
            HWND lb = CreateWindowExW(0, L"STATIC", rows[i].label, WS_CHILD | WS_VISIBLE,
                            x0, y + 4, 150, 20, h, NULL, g_hInst, NULL);
            wchar_t buf[32];
            int val = (rows[i].id == PP_PORT_EDIT) ? g_set.port :
                      (rows[i].id == PP_FPS_EDIT) ? g_set.fps :
                      (rows[i].id == PP_Q_EDIT) ? g_set.quality : g_set.scalePercent;
            swprintf(buf, 32, L"%d", val);
            HWND ed = CreateWindowExW(WS_EX_CLIENTEDGE, L"EDIT", buf, WS_CHILD | WS_VISIBLE | WS_TABSTOP,
                            x0 + 160, y, 100, 24, h, (HMENU)(INT_PTR)rows[i].id, g_hInst, NULL);
            if (g_font) { ::SendMessageW(lb, WM_SETFONT, (WPARAM)g_font, TRUE);
                          ::SendMessageW(ed, WM_SETFONT, (WPARAM)g_font, TRUE); }
            y += 32;
        }
        HWND cb = CreateWindowExW(0, L"BUTTON", L"只传输平板可见区域 (ROI，移动时会重新请求)",
                        WS_CHILD | WS_VISIBLE | BS_AUTOCHECKBOX, x0, y, 330, 24,
                        h, (HMENU)(INT_PTR)PP_ROI_CHECK, g_hInst, NULL);
        if (g_set.roi) ::CheckDlgButton(h, PP_ROI_CHECK, BST_CHECKED);
        y += 34;
        HWND sb = CreateWindowExW(0, L"BUTTON", L"保存", WS_CHILD | WS_VISIBLE | BS_DEFPUSHBUTTON,
                        x0 + 120, y, 100, 28, h, (HMENU)(INT_PTR)PP_SAVE_BTN, g_hInst, NULL);
        if (g_font) { ::SendMessageW(cb, WM_SETFONT, (WPARAM)g_font, TRUE);
                      ::SendMessageW(sb, WM_SETFONT, (WPARAM)g_font, TRUE); }
        return 0;
    }
    case WM_COMMAND:
        if (LOWORD(wp) == PP_SAVE_BTN) {
            int port = (int)::GetDlgItemInt(h, PP_PORT_EDIT, NULL, FALSE);
            int fps = (int)::GetDlgItemInt(h, PP_FPS_EDIT, NULL, FALSE);
            int q = (int)::GetDlgItemInt(h, PP_Q_EDIT, NULL, FALSE);
            int scale = (int)::GetDlgItemInt(h, PP_SCALE_EDIT, NULL, FALSE);
            if (port < 1 || port > 65535) port = 8765;
            if (fps < 1) fps = 1; if (fps > 60) fps = 60;
            if (q < 1) q = 1; if (q > 100) q = 100;
            if (scale < 10) scale = 10; if (scale > 100) scale = 100;
            bool oldPort = (port != g_set.port);
            g_set.port = port; g_set.fps = fps; g_set.quality = q; g_set.scalePercent = scale;
            g_set.roi = ::IsDlgButtonChecked(h, PP_ROI_CHECK) == BST_CHECKED;
            SaveSettings();
            SyncSettingsToClients();   // push to every connected client immediately
            if (oldPort) RestartListener();
            MessageBoxW(h, L"已保存。端口变更会重启监听；mDNS 广播端口会在约 2 秒内更新。",
                        L"PaintPen", MB_ICONINFORMATION);
        }
        return 0;
    case WM_CLOSE:
        ::ShowWindow(h, SW_HIDE);
        return 0;
    }
    return ::DefWindowProcW(h, msg, wp, lp);
}

static void ShowSettings() {
    if (g_settings && ::IsWindow(g_settings)) { ::ShowWindow(g_settings, SW_SHOW); ::SetForegroundWindow(g_settings); return; }
    g_settings = ::CreateWindowExW(WS_EX_DLGMODALFRAME, L"PPSettings", L"PaintPen 设置",
                                   WS_OVERLAPPED | WS_CAPTION | WS_SYSMENU,
                                   CW_USEDEFAULT, CW_USEDEFAULT, 350, 240, NULL, NULL, g_hInst, NULL);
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
            ::AppendMenuW(menu, MF_STRING, PP_MENU_SET, L"设置");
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
        InputWatchdog();           // backup release when no sender loop is running
        ::InvalidateRect(h, NULL, FALSE);
        return 0;
    case WM_PAINT: {
        PAINTSTRUCT ps;
        HDC dc = ::BeginPaint(h, &ps);
        int vsx, vsy, vw, vh; GetVirtualScreen(vsx, vsy, vw, vh);
        wchar_t buf[4096];
        swprintf(buf, 4096,
            L"PaintPen 屏幕手写服务\r\n\r\n"
            L"本机 IP：%hs\r\n监听端口：%d\r\n客户端：%d\r\n发送帧数：%u\r\n"
            L"屏幕：%dx%d (原点 %d,%d)\r\n帧率：%d FPS  质量：%d  缩放：%d%%\r\n"
            L"ROI 优化：%ls\r\n\r\n"
            L"关闭窗口会缩到托盘；单击托盘图标或右键菜单可恢复。\r\n"
            L"平板用 mDNS (_paintpen._tcp.local) 或局域网广播自动发现本机。",
            LocalIPv4().c_str(), g_set.port, g_clients, g_frames,
            vw, vh, vsx, vsy, g_set.fps, g_set.quality, g_set.scalePercent,
            g_set.roi ? L"开" : L"关");
        EnterCriticalSection(&g_logLock);
        size_t start = g_log.size() > 8 ? g_log.size() - 8 : 0;
        for (size_t i = start; i < g_log.size(); ++i) {
            wcscat(buf, L"\r\n");
            wcscat(buf, g_log[i].c_str());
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
    // DPI awareness: without this, GetSystemMetrics returns logical (scaled-down) coords
    // while BitBlt reads physical pixels -> captured image is the top-left crop only.
    ::SetProcessDPIAware();
    InitializeCriticalSection(&g_clientLock);
    HDC sdc = ::GetDC(NULL);
    g_font = ::CreateFontW(-MulDiv(10, ::GetDeviceCaps(sdc, LOGPIXELSY), 72),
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
        WS_OVERLAPPEDWINDOW, CW_USEDEFAULT, CW_USEDEFAULT, 520, 480,
        NULL, NULL, hInst, NULL);
    if (g_main) { ::ShowWindow(g_main, SW_SHOW); ::UpdateWindow(g_main); }

    RestartListener();
    StartDiscovery(g_set.port);

    MSG msg;
    while (g_running && ::GetMessageW(&msg, NULL, 0, 0) > 0) {
        ::TranslateMessage(&msg); ::DispatchMessageW(&msg);
    }
    g_running = false;
    if (g_listen != INVALID_SOCKET) { ::closesocket(g_listen); g_listen = INVALID_SOCKET; }
    StopDiscovery();
    ShutdownGdiPlus();
    DeleteCriticalSection(&g_logLock);
    DeleteCriticalSection(&g_clientLock);
    WSACleanup();
}

} // namespace pp
