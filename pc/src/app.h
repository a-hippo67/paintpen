#pragma once
#include <windows.h>

namespace pp {

struct Settings {
    int  port = 8765;
    int  fps = 15;
    int  quality = 80;
    int  scalePercent = 100;
    bool roi = false;
    bool stylusMode = true;
    bool diffMode = false;    // only send changed pixels (mutually exclusive with ROI)
    bool batchPen = false;    // collect pen trail, flush on pen-up
    int  streams = 1;         // 1..10 screen data connections (ports P+1..P+N)
    int  mouseMode = 1;       // 0=never drive mouse, 1=pen only, 2=pen+touch
};

void RunApp(HINSTANCE hInst);

} // namespace pp
