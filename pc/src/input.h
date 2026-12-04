#pragma once
#include <stdint.h>

namespace pp {

// action: 0=DOWN, 1=MOVE, 2=UP.  button: 1=touch, 2=pen.
// x/y are virtual-screen physical pixels.
// Pen and touch both inject LEFT button; the pen has a signal watchdog
// (see InputWatchdog) and a jitter window (see InputPoll).
void InjectMouse(int x, int y, int action, int button);

// Releases a held pen button if no pen signal arrived within the timeout,
// so a lost stylus (UP event never arrives) cannot keep controlling the mouse.
void InputWatchdog();

// Drops all mouse state (client gone / session over) and releases the button.
void InputReset();

// Flushes a DOWN that waited out the anti-jitter window. Call once per frame.
void InputPoll();

// One recorded incoming event: what the tablet sent and whether the PC
// actually drove the mouse for it. Used by the diagnostics query.
struct InjectLogEntry {
    uint32_t t;
    int16_t  x, y;
    uint8_t  action, button, injected, pad;
};

// 0 = never drive the mouse, 1 = pen only, 2 = pen + touch.
void SetMouseMode(int m);

// Copies up to max recent entries (oldest first). Returns the number copied.
int InjectLogCopy(InjectLogEntry* out, int max);
void InjectLogClear();

} // namespace pp
