#pragma once
#include <vector>
#include <windows.h>

namespace pp {

struct Shot {
    int w = 0, h = 0;
    std::vector<BYTE> jpeg;
};

// Top-down 24bpp RGB, 3 bytes per pixel, no row padding.
struct Pixels {
    int w = 0, h = 0;
    std::vector<BYTE> rgb;
};

void InitGdiPlus();
void ShutdownGdiPlus();
void GetVirtualScreen(int& x, int& y, int& w, int& h);

// Capture a rectangle in virtual-screen coordinates, scaled to outW x outH, encode as JPEG.
Shot CaptureRect(int sx, int sy, int srcW, int srcH, int outW, int outH, int quality);

// Capture the same rectangle as raw top-down RGB pixels (for change detection).
Pixels CapturePixels(int sx, int sy, int srcW, int srcH, int outW, int outH);

// Encode raw top-down RGB pixels as a JPEG (whole image or a sub-rectangle).
Shot EncodePixels(const Pixels& p, int quality);
Shot EncodePatch(const Pixels& p, int x, int y, int w, int h, int quality);

// Smallest bounding box of changed 16x16 blocks between two same-size frames.
// Returns false when no meaningful change. threshold = per-channel delta.
bool DiffBoundingBox(const Pixels& a, const Pixels& b, int threshold,
                     int& rx, int& ry, int& rw, int& rh);

} // namespace pp
