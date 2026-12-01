#include "input.h"
#include <windows.h>

namespace pp {

// watchdog state: only the PEN button is guarded. Touch drags come from a finger
// that is physically on the screen, so silence there is normal and must not release.
static volatile LONG g_penHeld = 0;
static volatile DWORD g_lastPenInput = 0;
static const DWORD PEN_TIMEOUT_MS = 300;

void InputWatchdog() {
    if (!g_penHeld) return;
    if (::GetTickCount() - g_lastPenInput < PEN_TIMEOUT_MS) return;
    INPUT in;
    ZeroMemory(&in, sizeof(in));
    in.type = INPUT_MOUSE;
    in.mi.dwFlags = MOUSEEVENTF_LEFTUP;
    ::SendInput(1, &in, sizeof(INPUT));
    g_penHeld = 0;
}

void InjectMouse(int x, int y, int action, int button) {
    ::SetCursorPos(x, y);
    if (action == 1) {                       // MOVE: refresh pen signal timestamp
        if (button == 2) g_lastPenInput = ::GetTickCount();
        return;
    }
    INPUT in;
    ZeroMemory(&in, sizeof(in));
    in.type = INPUT_MOUSE;
    // 笔与触摸统一映射为左键（之前笔被映射成右键，按需求改为左键）
    in.mi.dwFlags = (action == 0) ? MOUSEEVENTF_LEFTDOWN : MOUSEEVENTF_LEFTUP;
    if (button == 2) {
        if (action == 0) { g_penHeld = 1; g_lastPenInput = ::GetTickCount(); }
        else             { g_penHeld = 0; }
    }
    ::SendInput(1, &in, sizeof(INPUT));
}

} // namespace pp
