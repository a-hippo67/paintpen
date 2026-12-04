#pragma once

namespace pp {

// Starts mDNS responder (_paintpen._tcp.local) and LAN broadcast beacons.
void StartDiscovery(int tcpPort);
void StopDiscovery();
// Number of screen streams (ports tcpPort+1..+N) advertised in the TXT record.
void SetDiscoveryStreams(int n);

} // namespace pp
