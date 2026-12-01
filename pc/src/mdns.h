#pragma once

namespace pp {

// Starts mDNS responder (_paintpen._tcp.local) and LAN broadcast beacons.
void StartDiscovery(int tcpPort);
void StopDiscovery();

} // namespace pp
