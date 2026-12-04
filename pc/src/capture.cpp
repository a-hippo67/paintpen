#include "capture.h"
#include <gdiplus.h>
#include <cstring>
#include <algorithm>

using namespace Gdiplus;

namespace pp {

static ULONG_PTR g_gdiplusToken = 0;

void InitGdiPlus() {
    if (g_gdiplusToken) return;
    GdiplusStartupInput input;
    input.GdiplusVersion = 1;
    input.DebugEventCallback = NULL;
    input.SuppressBackgroundThread = FALSE;
    input.SuppressExternalCodecs = FALSE;
    GdiplusStartup(&g_gdiplusToken, &input, NULL);
}

void ShutdownGdiPlus() {
    if (g_gdiplusToken) { GdiplusShutdown(g_gdiplusToken); g_gdiplusToken = 0; }
}

void GetVirtualScreen(int& x, int& y, int& w, int& h) {
    x = ::GetSystemMetrics(SM_XVIRTUALSCREEN);
    y = ::GetSystemMetrics(SM_YVIRTUALSCREEN);
    w = ::GetSystemMetrics(SM_CXVIRTUALSCREEN);
    h = ::GetSystemMetrics(SM_CYVIRTUALSCREEN);
    if (w <= 0 || h <= 0) { x = y = 0; w = ::GetSystemMetrics(SM_CXSCREEN); h = ::GetSystemMetrics(SM_CYSCREEN); }
}

static int GetEncoderClsid(const WCHAR* format, CLSID* clsid) {
    UINT num = 0, size = 0;
    GetImageEncodersSize(&num, &size);
    if (size == 0) return -1;
    ImageCodecInfo* info = (ImageCodecInfo*)malloc(size);
    if (!info) return -1;
    GetImageEncoders(num, size, info);
    int found = -1;
    for (UINT i = 0; i < num; ++i) {
        if (wcscmp(info[i].MimeType, format) == 0) { *clsid = info[i].Clsid; found = (int)i; break; }
    }
    free(info);
    return found;
}

static std::vector<BYTE> EncodeJpeg(HBITMAP hbmp, int quality) {
    std::vector<BYTE> out;
    if (quality < 1) quality = 1;
    if (quality > 100) quality = 100;
    Bitmap bmp(hbmp, NULL);
    IStream* stream = NULL;
    if (FAILED(CreateStreamOnHGlobal(NULL, TRUE, &stream))) return out;
    CLSID jpegClsid;
    if (GetEncoderClsid(L"image/jpeg", &jpegClsid) >= 0) {
        ULONG q = (ULONG)quality;
        EncoderParameters params;
        params.Count = 1;
        params.Parameter[0].Guid = EncoderQuality;
        params.Parameter[0].Type = EncoderParameterValueTypeLong;
        params.Parameter[0].NumberOfValues = 1;
        params.Parameter[0].Value = &q;
        bmp.Save(stream, &jpegClsid, &params);
    }
    HGLOBAL hg = NULL;
    GetHGlobalFromStream(stream, &hg);
    if (hg) {
        DWORD sz = (DWORD)GlobalSize(hg);
        BYTE* p = (BYTE*)GlobalLock(hg);
        if (p) { out.assign(p, p + sz); GlobalUnlock(hg); }
    }
    stream->Release();
    return out;
}

Shot CaptureRect(int sx, int sy, int srcW, int srcH, int outW, int outH, int quality) {
    Shot shot;
    if (srcW <= 0 || srcH <= 0 || outW <= 0 || outH <= 0) return shot;
    HDC hdc = ::GetDC(NULL);
    HDC mem = ::CreateCompatibleDC(hdc);
    HBITMAP hbmp = ::CreateCompatibleBitmap(hdc, outW, outH);
    HGDIOBJ old = ::SelectObject(mem, hbmp);
    ::SetStretchBltMode(mem, HALFTONE);
    ::StretchBlt(mem, 0, 0, outW, outH, hdc, sx, sy, srcW, srcH, SRCCOPY | CAPTUREBLT);
    ::SelectObject(mem, old);
    ::DeleteDC(mem);
    ::ReleaseDC(NULL, hdc);
    shot.w = outW; shot.h = outH;
    shot.jpeg = EncodeJpeg(hbmp, quality);
    ::DeleteObject(hbmp);
    return shot;
}

// top-down DIB: negative biHeight, rows are DWORD-aligned; strip padding into packed RGB.
Pixels CapturePixels(int sx, int sy, int srcW, int srcH, int outW, int outH) {
    Pixels p;
    if (srcW <= 0 || srcH <= 0 || outW <= 0 || outH <= 0) return p;
    p.w = outW; p.h = outH;
    HDC hdc = ::GetDC(NULL);
    HDC mem = ::CreateCompatibleDC(hdc);
    HBITMAP hbmp = ::CreateCompatibleBitmap(hdc, outW, outH);
    HGDIOBJ old = ::SelectObject(mem, hbmp);
    ::SetStretchBltMode(mem, HALFTONE);
    ::StretchBlt(mem, 0, 0, outW, outH, hdc, sx, sy, srcW, srcH, SRCCOPY | CAPTUREBLT);
    ::SelectObject(mem, old);

    BITMAPINFOHEADER bih;
    memset(&bih, 0, sizeof(bih));
    bih.biSize = sizeof(bih);
    bih.biWidth = outW; bih.biHeight = -outH;   // top-down
    bih.biPlanes = 1; bih.biBitCount = 24; bih.biCompression = BI_RGB;
    BITMAPINFO bi; memset(&bi, 0, sizeof(bi)); bi.bmiHeader = bih;
    int row = (outW * 3 + 3) & ~3;
    std::vector<BYTE> raw((size_t)row * outH, 0);
    ::GetDIBits(hdc, hbmp, 0, outH, raw.data(), &bi, DIB_RGB_COLORS);
    p.rgb.resize((size_t)outW * outH * 3);
    for (int y = 0; y < outH; ++y) {
        memcpy(p.rgb.data() + (size_t)y * outW * 3, raw.data() + (size_t)y * row, outW * 3);
    }
    ::DeleteObject(hbmp);
    ::DeleteDC(mem);
    ::ReleaseDC(NULL, hdc);
    return p;
}

static HBITMAP PixelsToBitmap(const Pixels& p) {
    HDC hdc = ::GetDC(NULL);
    HBITMAP hbmp = ::CreateCompatibleBitmap(hdc, p.w, p.h);
    BITMAPINFO bi; memset(&bi, 0, sizeof(bi));
    bi.bmiHeader.biSize = sizeof(BITMAPINFOHEADER);
    bi.bmiHeader.biWidth = p.w; bi.bmiHeader.biHeight = -p.h;
    bi.bmiHeader.biPlanes = 1; bi.bmiHeader.biBitCount = 24; bi.bmiHeader.biCompression = BI_RGB;
    int row = (p.w * 3 + 3) & ~3;
    std::vector<BYTE> raw((size_t)row * p.h, 0);
    for (int y = 0; y < p.h; ++y) {
        memcpy(raw.data() + (size_t)y * row, p.rgb.data() + (size_t)y * p.w * 3, p.w * 3);
    }
    ::SetDIBits(hdc, hbmp, 0, p.h, raw.data(), &bi, DIB_RGB_COLORS);
    ::ReleaseDC(NULL, hdc);
    return hbmp;
}

Shot EncodePixels(const Pixels& p, int quality) {
    Shot shot;
    if (p.w <= 0 || p.h <= 0) return shot;
    HBITMAP hbmp = PixelsToBitmap(p);
    shot.w = p.w; shot.h = p.h;
    shot.jpeg = EncodeJpeg(hbmp, quality);
    ::DeleteObject(hbmp);
    return shot;
}

Shot EncodePatch(const Pixels& p, int x, int y, int w, int h, int quality) {
    Shot shot;
    if (w <= 0 || h <= 0 || x < 0 || y < 0 || x + w > p.w || y + h > p.h) return shot;
    Pixels sub;
    sub.w = w; sub.h = h; sub.rgb.resize((size_t)w * h * 3);
    for (int row = 0; row < h; ++row) {
        memcpy(sub.rgb.data() + (size_t)row * w * 3,
               p.rgb.data() + ((size_t)(y + row) * p.w + x) * 3, w * 3);
    }
    return EncodePixels(sub, quality);
}

bool DiffBoundingBox(const Pixels& a, const Pixels& b, int threshold,
                     int& rx, int& ry, int& rw, int& rh) {
    if (a.w != b.w || a.h != b.h || a.w <= 0 || a.h <= 0) return false;
    const int B = 16;
    int bx0 = a.w, by0 = a.h, bx1 = -1, by1 = -1;
    for (int by = 0; by < a.h; by += B) {
        int yEnd = std::min(by + B, a.h);
        for (int bx = 0; bx < a.w; bx += B) {
            int xEnd = std::min(bx + B, a.w);
            bool dirty = false;
            for (int y = by; y < yEnd && !dirty; ++y) {
                const BYTE* pa = a.rgb.data() + (size_t)y * a.w * 3;
                const BYTE* pb = b.rgb.data() + (size_t)y * b.w * 3;
                for (int x = bx; x < xEnd; ++x) {
                    int i = x * 3;
                    int d0 = pa[i] > pb[i] ? pa[i] - pb[i] : pb[i] - pa[i];
                    int d1 = pa[i+1] > pb[i+1] ? pa[i+1] - pb[i+1] : pb[i+1] - pa[i+1];
                    int d2 = pa[i+2] > pb[i+2] ? pa[i+2] - pb[i+2] : pb[i+2] - pa[i+2];
                    if (d0 > threshold || d1 > threshold || d2 > threshold) { dirty = true; break; }
                }
            }
            if (dirty) {
                if (bx < bx0) bx0 = bx;
                if (by < by0) by0 = by;
                if (xEnd > bx1) bx1 = xEnd;
                if (yEnd > by1) by1 = yEnd;
            }
        }
    }
    if (bx1 < 0) return false;
    rx = bx0; ry = by0; rw = bx1 - bx0; rh = by1 - by0;
    return true;
}

} // namespace pp
