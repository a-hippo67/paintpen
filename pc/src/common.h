#pragma once
#include <stdint.h>
#include <winsock2.h>

namespace pp {

static const char MAGIC[4] = { 'P', 'P', 'E', 'N' };
static const uint8_t MSG_FRAME_FULL = 0x01;
static const uint8_t MSG_FRAME_ROI  = 0x02;
static const uint8_t MSG_FRAME_DIFF = 0x03;   // changed-pixels patch; coords are IMAGE pixels
static const uint8_t MSG_PEN        = 0x10;
static const uint8_t MSG_TOUCH      = 0x11;
static const uint8_t MSG_VIEWPORT   = 0x12;
static const uint8_t MSG_PEN_BATCH  = 0x13;   // count:uint16 + N x EventMsg
static const uint8_t MSG_CONFIG     = 0x20;
static const uint8_t MSG_INJECT_LOG = 0x21;   // diagnostics: recent injections
static const uint8_t MSG_PING       = 0x30;
static const uint8_t MSG_PONG       = 0x31;

#pragma pack(push, 1)
struct Header {
    char     magic[4];
    uint8_t  type;
    uint8_t  flags;
    uint16_t reserved;
    uint32_t len;
};
struct SnapHeader {
    int32_t  screenW, screenH, imgW, imgH;
    uint32_t seq;
};
struct RoiHeader {
    int32_t  rx, ry, rw, rh, imgW, imgH;
    uint32_t seq;
};
struct EventMsg {
    int16_t  x, y;
    uint8_t  action, button;
    uint16_t pressure, pad;
};
struct ViewportMsg {
    int32_t x, y, w, h;
};
struct ConfigMsg {
    uint8_t  roiEnabled, quality, fps, stylusMode;
    uint16_t scalePercent;
    uint8_t  flags;        // bit0=batchPen, bit1=diffMode
    uint8_t  streamCount;  // 1..10 screen streams
};
#pragma pack(pop)

inline uint32_t be32(uint32_t v) { return htonl(v); }
inline uint32_t rd32(const uint8_t* p) {
    return ((uint32_t)p[0] << 24) | ((uint32_t)p[1] << 16) |
           ((uint32_t)p[2] << 8) | (uint32_t)p[3];
}
inline void wr32(uint8_t* p, uint32_t v) {
    p[0] = (uint8_t)(v >> 24); p[1] = (uint8_t)(v >> 16);
    p[2] = (uint8_t)(v >> 8);  p[3] = (uint8_t)v;
}
inline uint16_t rd16(const uint8_t* p) { return (uint16_t)((p[0] << 8) | p[1]); }
inline void wr16(uint8_t* p, uint16_t v) { p[0] = (uint8_t)(v >> 8); p[1] = (uint8_t)v; }

} // namespace pp
