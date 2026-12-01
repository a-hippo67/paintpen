#pragma once
#include <vector>
#include <windows.h>

namespace pp {

struct Shot {
    int w = 0, h = 0;
    std::vector<BYTE> jpeg;
};

void InitGdiPlus();
void ShutdownGdiPlus();
void GetVirtualScreen(int& x, int& y, int& w, int& h);

// Capture a rectangle in virtual-screen coordinates, scaled to outW x outH, encode as JPEG.
Shot CaptureRect(int sx, int sy, int srcW, int srcH, int outW, int outH, int quality);

} // namespace pp
