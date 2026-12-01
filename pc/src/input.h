#pragma once

namespace pp {

// action: 0=DOWN, 1=MOVE, 2=UP.  button: 1=touch, 2=pen.
// x/y are virtual-screen physical pixels.
// Pen and touch both inject LEFT button; pen has a signal watchdog (see InputWatchdog).
void InjectMouse(int x, int y, int action, int button);

// Releases a held pen button if no pen signal arrived within the timeout,
// so a lost stylus (UP event never arrives) cannot keep controlling the mouse.
void InputWatchdog();

} // namespace pp
