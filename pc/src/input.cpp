#include "input.h"
#include <windows.h>

namespace pp {

// ---------------------------------------------------------------------------
// The PC mouse is only ever touched while a real signal is present (AHK style).
// Guards that keep a noisy tablet from making the Windows cursor flicker:
//
//  1. jitter tap   - a pen DOWN/UP pair shorter than JITTER_MS is swallowed:
//                    the button is never pressed, so nothing flickers.
//  2. micro move   - MOVE events that do not actually change the position are
//                    dropped, so the cursor is not redrawn in place.
//  3. idle disarm  - after IDLE_MS without any signal the mouse is released
//                    and marked disarmed; stray events are ignored until a
//                    fresh signal arrives.
// ---------------------------------------------------------------------------
static volatile LONG g_penHeld = 0;          // left button currently held down
static volatile DWORD g_lastPenInput = 0;    // last pen signal timestamp
static volatile DWORD g_lastSignal = 0;      // last signal of any kind
static volatile LONG g_armed = 0;            // signal gate (1 = may drive the mouse)
static volatile LONG g_lastX = 0, g_lastY = 0;
static volatile bool g_havePos = false;
static volatile DWORD g_downAt = 0;          // when the current DOWN arrived
static volatile bool g_downPending = false;  // DOWN not yet honoured (jitter window)
static volatile LONG g_downX = 0, g_downY = 0;
static volatile LONG g_mouseMode = 1;      // 0=never, 1=pen only, 2=pen+touch

static const DWORD PEN_TIMEOUT_MS = 300;     // pen signal lost -> release button
static const DWORD JITTER_MS = 30;           // shorter than this = pen jitter (pen only)
static const DWORD IDLE_ARM_MS = 250;        // no signal for this long -> disarm
static const int MOVE_EPS = 1;               // ignore movement below this (px)

// ---- diagnostics ring ------------------------------------------------------
static const int LOG_MAX = 128;
static InjectLogEntry g_log[LOG_MAX];
static volatile LONG g_logHead = 0;          // next write slot
static CRITICAL_SECTION g_logLock;
static bool g_logLockReady = false;

static void LogEnsure() {
    if (!g_logLockReady) {
        InitializeCriticalSection(&g_logLock);
        g_logLockReady = true;
    }
}
static void LogEvent(int x, int y, int action, int button, int injected) {
    LogEnsure();
    EnterCriticalSection(&g_logLock);
    LONG slot = g_logHead % LOG_MAX;
    InjectLogEntry& e = g_log[slot];
    e.t = ::GetTickCount();
    e.x = (int16_t)x; e.y = (int16_t)y;
    e.action = (uint8_t)action; e.button = (uint8_t)button;
    e.injected = (uint8_t)(injected ? 1 : 0); e.pad = 0;
    g_logHead++;
    LeaveCriticalSection(&g_logLock);
}
int InjectLogCopy(InjectLogEntry* out, int max) {
    LogEnsure();
    if (max > LOG_MAX) max = LOG_MAX;
    EnterCriticalSection(&g_logLock);
    LONG head = g_logHead;
    LONG total = head < LOG_MAX ? head : LOG_MAX;
    int n = (int)(total < max ? total : max);
    for (int i = 0; i < n; ++i) {
        LONG idx = (head - n + i) % LOG_MAX;
        out[i] = g_log[idx];
    }
    LeaveCriticalSection(&g_logLock);
    return n;
}
void InjectLogClear() {
    LogEnsure();
    EnterCriticalSection(&g_logLock);
    g_logHead = 0;
    LeaveCriticalSection(&g_logLock);
}

static void SendLeftDown(int x, int y) {
    INPUT in;
    ZeroMemory(&in, sizeof(in));
    in.type = INPUT_MOUSE;
    in.mi.dwFlags = MOUSEEVENTF_LEFTDOWN;
    ::SendInput(1, &in, sizeof(INPUT));
    g_penHeld = 1;
    ::SetCursorPos(x, y);
}
static void SendLeftUp() {
    INPUT in;
    ZeroMemory(&in, sizeof(in));
    in.type = INPUT_MOUSE;
    in.mi.dwFlags = MOUSEEVENTF_LEFTUP;
    ::SendInput(1, &in, sizeof(INPUT));
    g_penHeld = 0;
}

void InputReset() {
    // Client gone or session over: drop everything, release the button.
    if (g_penHeld) SendLeftUp();
    g_penHeld = 0;
    g_armed = 0;
    g_havePos = false;
    g_downPending = false;
}

void InputWatchdog() {
    DWORD now = ::GetTickCount();
    if (g_penHeld && now - g_lastPenInput >= PEN_TIMEOUT_MS) {
        SendLeftUp();
    }
    if (g_armed && now - g_lastSignal >= IDLE_ARM_MS) {
        g_armed = 0;              // no signal for a while -> stop driving the mouse
        g_havePos = false;
    }
}

void SetMouseMode(int m) {
    if (m < 0) m = 0;
    if (m > 2) m = 2;
    g_mouseMode = m;
}

void InjectMouse(int x, int y, int action, int button) {
    DWORD now = ::GetTickCount();
    if (g_mouseMode == 0 || (g_mouseMode == 1 && button != 2)) {
        LogEvent(x, y, action, button, 0);   // gated: the mouse is never touched
        return;
    }
    g_lastSignal = now;
    if (button == 2) g_lastPenInput = now;

    if (action == 1) {                       // MOVE
        if (g_downPending) {
            // the pen really moves -> this is a genuine press, honour it now
            g_downPending = false;
            SendLeftDown(x, y);
            g_havePos = true; g_lastX = x; g_lastY = y;
            g_armed = 1;
            LogEvent(x, y, 0, button, 1);
            return;
        }
        if (!g_havePos) {
            g_havePos = true; g_lastX = x; g_lastY = y; g_armed = 1;
            LogEvent(x, y, 1, button, 0);
            return;
        }
        int dx = x - g_lastX, dy = y - g_lastY;
        if (dx * dx + dy * dy < MOVE_EPS * MOVE_EPS) {
            LogEvent(x, y, 1, button, 0);     // jitter: cursor not redrawn
            return;
        }
        g_lastX = x; g_lastY = y;
        g_armed = 1;
        ::SetCursorPos(x, y);
        LogEvent(x, y, 1, button, 1);
        return;
    }

    if (action == 0) {                       // DOWN
        if (g_penHeld) { LogEvent(x, y, 0, button, 0); return; }
        g_armed = 1;
        g_havePos = true; g_lastX = x; g_lastY = y;
        if (button == 2) {                   // pen: wait out the jitter window
            g_downPending = true;
            g_downAt = now;
            g_downX = x; g_downY = y;
            LogEvent(x, y, 0, button, 0);     // not pressed yet
            return;
        }
        // touch: press right away (a tap is DOWN+UP in one go, do not swallow it)
        SendLeftDown(x, y);
        LogEvent(x, y, 0, button, 1);
        return;
    }

    // UP
    if (g_downPending) {                    // pen only
        g_downPending = false;
        if (now - g_downAt < JITTER_MS) {
            LogEvent(x, y, 2, button, 0);     // jitter tap: never press the button
            return;
        }
        SendLeftDown(g_downX, g_downY);       // a real press: press and release
        LogEvent(x, y, 0, button, 1);
        SendLeftUp();
        LogEvent(x, y, 2, button, 1);
        return;
    }
    if (!g_penHeld) { LogEvent(x, y, 2, button, 0); return; }  // UP without DOWN
    SendLeftUp();
    LogEvent(x, y, 2, button, 1);
}

// Called every frame: flushes a pending DOWN once the jitter window elapsed.
void InputPoll() {
    if (!g_downPending) return;
    if (::GetTickCount() - g_downAt < JITTER_MS) return;
    g_downPending = false;
    SendLeftDown(g_downX, g_downY);
    LogEvent(g_downX, g_downY, 0, 2, 1);
}

} // namespace pp
