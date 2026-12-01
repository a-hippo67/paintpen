#include "capture.h"
#include <gdiplus.h>
#include <cstring>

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

} // namespace pp
