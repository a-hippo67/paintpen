package com.gcx.paintpen;

import java.io.DataInputStream;
import java.io.EOFException;
import java.io.IOException;
import java.io.OutputStream;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.TimeUnit;

/** TCP client. control=true -> main control connection (can send messages);
 *  control=false -> screen stream connection (receive frames only). */
public class NetClient {
    public interface Listener {
        void onFrame(int type, int rx, int ry, int rw, int rh,
                     int imgW, int imgH, int seq, byte[] jpeg);
        void onStatus(String msg);
    }

    public static final int MSG_FRAME_FULL = 0x01;
    public static final int MSG_FRAME_ROI  = 0x02;
    public static final int MSG_FRAME_DIFF = 0x03;
    public static final int MSG_PEN = 0x10;
    public static final int MSG_TOUCH = 0x11;
    public static final int MSG_VIEWPORT = 0x12;
    public static final int MSG_PEN_BATCH = 0x13;
    public static final int MSG_CONFIG = 0x20;

    public static final int ACTION_DOWN = 0;
    public static final int ACTION_MOVE = 1;
    public static final int ACTION_UP = 2;

    private final Listener listener;
    private final boolean control;
    private final ArrayBlockingQueue<byte[]> queue = new ArrayBlockingQueue<byte[]>(512);
    private Socket socket;
    private OutputStream out;
    private volatile boolean running = false;

    public NetClient(Listener listener) { this(listener, true); }
    public NetClient(Listener listener, boolean control) {
        this.listener = listener;
        this.control = control;
    }

    /** Verbose error text: class + message + first stack frames + cause. Also dumps the
     *  full stack trace to logcat (tag PaintPen) — `adb logcat -s PaintPen`. */
    public static String describe(Throwable e) {
        String detail = e.getClass().getName() + ": " + e.getMessage();
        StackTraceElement[] st = e.getStackTrace();
        for (int i = 0; i < st.length && i < 3; i++) {
            detail += (i == 0 ? " @ " : " <- ")
                    + st[i].getClassName() + "." + st[i].getMethodName()
                    + "(" + st[i].getFileName() + ":" + st[i].getLineNumber() + ")";
        }
        Throwable cause = e.getCause();
        if (cause != null) {
            detail += " | cause " + cause.getClass().getName() + ": " + cause.getMessage();
        }
        android.util.Log.e("PaintPen", detail, e);
        return detail;
    }

    public boolean connect(String host, int port) {
        if (control) listener.onStatus("连接中 " + host + ":" + port + " ...");
        try {
            socket = new Socket();
            socket.connect(new InetSocketAddress(host, port), 4000);
            socket.setTcpNoDelay(true);
            running = true;
            if (control) {
                out = socket.getOutputStream();
                new Thread(writerLoop, "pp-writer").start();
            }
            new Thread(readerLoop, "pp-reader-" + port).start();
            if (control) listener.onStatus("已连接 " + host + ":" + port);
            return true;
        } catch (Throwable e) {
            if (control) listener.onStatus("连接失败: " + describe(e));
            running = false;
            return false;
        }
    }

    public void disconnect() {
        running = false;
        try { if (socket != null) socket.close(); } catch (IOException ignored) {}
    }

    public boolean isConnected() { return running && socket != null && socket.isConnected(); }

    private Runnable writerLoop = new Runnable() {
        public void run() {
            while (running) {
                try {
                    byte[] msg = queue.poll(200, TimeUnit.MILLISECONDS);
                    if (msg != null && out != null) out.write(msg);
                } catch (Throwable e) {
                    running = false;
                    listener.onStatus("发送线程退出: " + describe(e));
                    break;
                }
            }
        }
    };

    private Runnable readerLoop = new Runnable() {
        public void run() {
            try {
                DataInputStream in = new DataInputStream(socket.getInputStream());
                while (running) {
                    byte[] magic = readFully(in, 4);
                    if (magic[0] != 'P' || magic[1] != 'P' || magic[2] != 'E' || magic[3] != 'N') {
                        listener.onStatus("协议错误: magic=" + String.format("%02x%02x%02x%02x",
                                magic[0], magic[1], magic[2], magic[3]));
                        break;
                    }
                    int type = in.readUnsignedByte();
                    in.readUnsignedByte();           // flags
                    in.readUnsignedShort();          // reserved
                    int len = in.readInt();          // big endian
                    if (len < 0 || len > 16 * 1024 * 1024) {
                        listener.onStatus("协议错误: len=" + len + " type=" + type);
                        break;
                    }
                    byte[] payload = readFully(in, len);
                    ByteBuffer bb = ByteBuffer.wrap(payload).order(ByteOrder.BIG_ENDIAN);
                    if (type == MSG_FRAME_FULL) {
                        if (len < 20) continue;
                        int sw = bb.getInt(), sh = bb.getInt();
                        int iw = bb.getInt(), ih = bb.getInt();
                        int seq = bb.getInt();
                        listener.onFrame(type, 0, 0, sw, sh, iw, ih, seq,
                                         Arrays.copyOfRange(payload, 20, len));
                    } else if (type == MSG_FRAME_ROI || type == MSG_FRAME_DIFF) {
                        if (len < 28) continue;
                        int rx = bb.getInt(), ry = bb.getInt(), rw = bb.getInt(), rh = bb.getInt();
                        int iw = bb.getInt(), ih = bb.getInt();
                        int seq = bb.getInt();
                        listener.onFrame(type, rx, ry, rw, rh, iw, ih, seq,
                                         Arrays.copyOfRange(payload, 28, len));
                    }
                }
            } catch (Throwable e) {
                if (running) listener.onStatus("连接断开: " + describe(e));
            }
            running = false;
        }
    };

    private static byte[] readFully(DataInputStream in, int n) throws IOException {
        byte[] b = new byte[n];
        int off = 0;
        while (off < n) {
            int r = in.read(b, off, n - off);
            if (r < 0) throw new EOFException();
            off += r;
        }
        return b;
    }

    private void queueMsg(int type, byte[] payload) {
        if (!control) return;
        ByteBuffer b = ByteBuffer.allocate(12 + payload.length).order(ByteOrder.BIG_ENDIAN);
        b.put(new byte[] { 'P', 'P', 'E', 'N' });
        b.put((byte) type); b.put((byte) 0); b.putShort((short) 0);
        b.putInt(payload.length);
        b.put(payload);
        queue.offer(b.array());
    }

    /** x/y are PC virtual-screen physical pixels. */
    public void sendEvent(int type, int x, int y, int action, int button) {
        ByteBuffer p = ByteBuffer.allocate(10).order(ByteOrder.BIG_ENDIAN);
        p.putShort((short) x); p.putShort((short) y);
        p.put((byte) action); p.put((byte) button);
        p.putShort((short) 0); p.putShort((short) 0);
        queueMsg(type, p.array());
    }

    /** Each point is {x, y, action, button}. Flushed as one message on pen-up. */
    public void sendPenBatch(ArrayList<int[]> points) {
        if (points == null || points.isEmpty()) return;
        ByteBuffer p = ByteBuffer.allocate(2 + points.size() * 10).order(ByteOrder.BIG_ENDIAN);
        p.putShort((short) points.size());
        for (int i = 0; i < points.size(); i++) {
            int[] e = points.get(i);
            p.putShort((short) e[0]); p.putShort((short) e[1]);
            p.put((byte) e[2]); p.put((byte) e[3]);
            p.putShort((short) 0); p.putShort((short) 0);
        }
        queueMsg(MSG_PEN_BATCH, p.array());
    }

    public void sendViewport(int x, int y, int w, int h) {
        ByteBuffer p = ByteBuffer.allocate(16).order(ByteOrder.BIG_ENDIAN);
        p.putInt(x); p.putInt(y); p.putInt(w); p.putInt(h);
        queueMsg(MSG_VIEWPORT, p.array());
    }

    public void sendConfig(Config c) {
        ByteBuffer p = ByteBuffer.allocate(8).order(ByteOrder.BIG_ENDIAN);
        p.put((byte) (c.roiMode ? 1 : 0));
        p.put((byte) c.quality);
        p.put((byte) c.fps);
        p.put((byte) (c.stylusMode ? 1 : 0));
        p.putShort((short) c.scale);
        int flags = (c.batchPen ? 1 : 0) | (c.diffMode ? 2 : 0)
                 | ((c.mouseMode & 0x03) << 2);
        p.put((byte) flags);
        p.put((byte) c.streams);
        queueMsg(MSG_CONFIG, p.array());
    }
}
