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
};

void RunApp(HINSTANCE hInst);

} // namespace pp
