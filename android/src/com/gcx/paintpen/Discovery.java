package com.gcx.paintpen;

import android.content.Context;
import android.net.nsd.NsdManager;
import android.net.nsd.NsdServiceInfo;

import java.net.DatagramPacket;
import java.net.DatagramSocket;

/** Finds the PC via mDNS (NsdManager) and a LAN broadcast fallback. */
public class Discovery {
    public interface HostListener {
        void onHost(String host, int port);
    }

    public static void start(Context c, final HostListener cb) {
        final NsdManager nm = (NsdManager) c.getSystemService(Context.NSD_SERVICE);
        try {
            nm.discoverServices("_paintpen._tcp", NsdManager.PROTOCOL_DNS_SD,
                new NsdManager.DiscoveryListener() {
                    public void onDiscoveryStarted(String type) { }
                    public void onDiscoveryStopped(String type) { }
                    public void onStartDiscoveryFailed(String type, int code) { }
                    public void onStopDiscoveryFailed(String type, int code) { }
                    public void onServiceLost(NsdServiceInfo s) { }
                    public void onServiceFound(final NsdServiceInfo s) {
                        nm.resolveService(s, new NsdManager.ResolveListener() {
                            public void onResolveFailed(NsdServiceInfo info, int code) { }
                            public void onServiceResolved(NsdServiceInfo info) {
                                if (info.getHost() != null) {
                                    cb.onHost(info.getHost().getHostAddress(), info.getPort());
                                }
                            }
                        });
                    }
                });
        } catch (Exception ignored) { }

        new Thread(new Runnable() {
            public void run() {
                DatagramSocket sock = null;
                try {
                    sock = new DatagramSocket(8766);
                    sock.setBroadcast(true);
                    while (true) {
                        byte[] buf = new byte[256];
                        DatagramPacket p = new DatagramPacket(buf, buf.length);
                        sock.receive(p);
                        String msg = new String(p.getData(), 0, p.getLength());
                        if (msg.startsWith("PAINTPEN1:")) {
                            try {
                                int port = Integer.parseInt(msg.substring(10).trim());
                                cb.onHost(p.getAddress().getHostAddress(), port);
                            } catch (NumberFormatException ignored2) { }
                        }
                    }
                } catch (Exception ignored) {
                } finally {
                    if (sock != null) sock.close();
                }
            }
        }, "pp-discovery").start();
    }
}
