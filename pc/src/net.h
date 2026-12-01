#pragma once
#include "common.h"
#include <vector>
#include <string>

namespace pp {

bool SendAll(SOCKET s, const void* data, int len);
bool RecvAll(SOCKET s, void* data, int len);
bool SendMsg(SOCKET s, uint8_t type, const void* payload, uint32_t len);
bool RecvMsg(SOCKET s, Header& h, std::vector<uint8_t>& payload);

// Return first non-loopback IPv4 as dotted string.
std::string LocalIPv4();

} // namespace pp
