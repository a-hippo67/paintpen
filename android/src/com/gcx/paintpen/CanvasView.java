package com.gcx.paintpen;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.view.MotionEvent;
import android.view.View;

import java.util.ArrayList;

/** Displays PC screen frames; maps stylus/touch to PC coordinates. */
public class CanvasView extends View implements NetClient.Listener {
    private Bitmap bitmap;
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
    private final RectF imgRect = new RectF();

    private int srcX = 0, srcY = 0, srcW = 0, srcH = 0;
    private int screenW = 0, screenH = 0;
    private float baseScale = 1f, userScale = 1f, panX = 0f, panY = 0f;

    private NetClient net;
    private Config cfg;
    private long lastSeq = -1;                 // global seq across all streams

    private boolean penDown = false;
    private int penId = -1;
    // Anti-jitter: a pen press shorter than PEN_JITTER_MS is treated as a tap of
    // the stylus resting on the screen and is never sent to the PC, so the
    // Windows cursor cannot blink on every accidental touch.
    private static final long PEN_JITTER_MS = 45;
    private boolean penPending = false;
    private long penDownAt = 0;
    private int penDownX = 0, penDownY = 0;
    private final ArrayList<int[]> penTrail = new ArrayList<int[]>();
    private boolean touchDragging = false;
    private float lastX = 0f, lastY = 0f;
    private boolean pinching = false;
    private float pinchDist = 1f, pinchScale = 1f, pinchAX = 0f, pinchAY = 0f;
    private long lastViewport = 0;

    public CanvasView(Context c) { super(c); }

    public void attach(NetClient n, Config c) { net = n; cfg = c; }

    /** Back to home screen: drop network ref and gesture state. */
    public void detach() {
        net = null; cfg = null;
        bitmap = null;
        penTrail.clear();
        penPending = false;
        removeCallbacks(penFlush);
        lastSeq = -1;
        resetTransform();
    }

    public void resetTransform() {
        userScale = 1f; panX = 0f; panY = 0f;
        pinching = false; touchDragging = false; penDown = false; penId = -1;
        imgRect.set(0, 0, 0, 0);
    }

    public void onStatus(String msg) { /* shown by activity */ }

    public void onFrame(int type, int rx, int ry, int rw, int rh,
                        int imgW, int imgH, int seq, byte[] jpeg) {
        Bitmap patch = BitmapFactory.decodeByteArray(jpeg, 0, jpeg.length);
        if (patch == null) return;

        if (type == NetClient.MSG_FRAME_DIFF) {
            // DIFF coordinates are IMAGE pixels; never touch srcRect.
            if (bitmap == null || bitmap.getWidth() != imgW || bitmap.getHeight() != imgH) return;
            if (seq <= lastSeq) return;
            lastSeq = seq;
            Canvas cv = new Canvas(bitmap);
            cv.drawBitmap(patch, rx, ry, null);
            postInvalidate();
            return;
        }

        if (seq < lastSeq) return;             // stale frame from another stream
        lastSeq = seq;
        if (bitmap != null && (bitmap.getWidth() != patch.getWidth()
                || bitmap.getHeight() != patch.getHeight())) {
            bitmap.recycle();
            bitmap = null;
        }
        if (bitmap == null) {
            bitmap = patch.copy(Bitmap.Config.ARGB_8888, true);  // mutable for DIFF patches
        } else {
            Canvas cv = new Canvas(bitmap);
            cv.drawBitmap(patch, 0, 0, null);
        }
        if (type == NetClient.MSG_FRAME_FULL) {
            screenW = rw; screenH = rh;
            srcX = 0; srcY = 0; srcW = rw; srcH = rh;
        } else {                                // FRAME_ROI: screen coords
            srcX = rx; srcY = ry; srcW = rw; srcH = rh;
            if (screenW <= 0) { screenW = rx + rw; screenH = ry + rh; }
        }
        recalcBase();
        postInvalidate();
    }

    @Override
    protected void onSizeChanged(int w, int h, int oldw, int oldh) {
        super.onSizeChanged(w, h, oldw, oldh);
        recalcBase();
    }

    private void recalcBase() {
        float rw = screenW > 0 ? screenW : srcW;
        float rh = screenH > 0 ? screenH : srcH;
        if (rw <= 0 || rh <= 0 || getWidth() <= 0 || getHeight() <= 0) { baseScale = 1f; return; }
        baseScale = Math.min(getWidth() / rw, getHeight() / rh);
    }

    private float originX() { return (getWidth() - screenW * baseScale) / 2f; }
    private float originY() { return (getHeight() - screenH * baseScale) / 2f; }

    /** Recompute imgRect from the current transform state — never map against a stale rect. */
    private void syncRect() {
        float k = baseScale * userScale;
        float left = originX() + srcX * k + panX;
        float top = originY() + srcY * k + panY;
        imgRect.set(left, top, left + srcW * k, top + srcH * k);
    }

    /** Keep the image from being thrown off-screen (part of the "drift" fix). */
    private void clampPan() {
        float k = baseScale * userScale;
        float cw = srcW * k, ch = srcH * k;
        float left = originX() + srcX * k + panX;
        float top = originY() + srcY * k + panY;
        float vw = getWidth(), vh = getHeight();
        if (vw > 0) {
            if (cw >= vw) {
                if (left > 0) panX -= left;
                if (left + cw < vw) panX += vw - (left + cw);
            } else {
                if (left < 0) panX -= left;
                if (left + cw > vw) panX -= (left + cw - vw);
            }
        }
        if (vh > 0) {
            if (ch >= vh) {
                if (top > 0) panY -= top;
                if (top + ch < vh) panY += vh - (top + ch);
            } else {
                if (top < 0) panY -= top;
                if (top + ch > vh) panY -= (top + ch - vh);
            }
        }
        syncRect();
    }

    @Override
    protected void onDraw(Canvas c) {
        super.onDraw(c);
        c.drawColor(Color.rgb(18, 20, 26));
        if (bitmap == null) return;
        syncRect();
        c.drawBitmap(bitmap, null, imgRect, paint);
    }

    // ---- coordinate mapping -----------------------------------------------
    private float mapX(float vx) {
        syncRect();
        if (imgRect.width() <= 0) return 0;
        return srcX + (vx - imgRect.left) * srcW / imgRect.width();
    }
    private float mapY(float vy) {
        syncRect();
        if (imgRect.height() <= 0) return 0;
        return srcY + (vy - imgRect.top) * srcH / imgRect.height();
    }
    private static int clampInt(float v, int lo, int hi) {
        int i = Math.round(v);
        if (i < lo) i = lo;
        if (i > hi) i = hi;
        return i;
    }

    private void sendEvent(MotionEvent ev, int idx, int type, int action) {
        if (net == null || !net.isConnected()) return;
        int x = clampInt(mapX(ev.getX(idx)), 0, 65535);
        int y = clampInt(mapY(ev.getY(idx)), 0, 65535);
        net.sendEvent(type, x, y, action, type == NetClient.MSG_PEN ? 2 : 1);
    }

    /** Pen events are buffered until pen-up (batchPen option). */
    private void trailEvent(MotionEvent ev, int idx, int action) {
        if (net == null || !net.isConnected()) return;
        int x = clampInt(mapX(ev.getX(idx)), 0, 65535);
        int y = clampInt(mapY(ev.getY(idx)), 0, 65535);
        penTrail.add(new int[] { x, y, action, 2 });
    }

    /** Send a pen event using already-mapped PC coordinates. */
    private void sendPenAt(int x, int y, int action) {
        if (net == null || !net.isConnected()) return;
        net.sendEvent(NetClient.MSG_PEN, x, y, action, 2);
    }

    private final Runnable penFlush = new Runnable() {
        public void run() {
            if (!penPending) return;
            penPending = false;
            sendPenAt(penDownX, penDownY, NetClient.ACTION_DOWN);
        }
    };

    private void flushPenTrail() {
        if (penTrail.isEmpty()) return;
        if (net != null && net.isConnected()) net.sendPenBatch(penTrail);
        penTrail.clear();
    }

    private void requestViewport() {
        if (cfg == null || !cfg.roiMode || net == null || !net.isConnected()) return;
        long now = System.currentTimeMillis();
        if (now - lastViewport < 250) return;
        lastViewport = now;
        int x0 = clampInt(mapX(0), 0, Math.max(0, screenW - 1));
        int y0 = clampInt(mapY(0), 0, Math.max(0, screenH - 1));
        int x1 = clampInt(mapX(getWidth()), x0 + 64, Math.max(x0 + 64, screenW));
        int y1 = clampInt(mapY(getHeight()), y0 + 64, Math.max(y0 + 64, screenH));
        net.sendViewport(x0, y0, x1 - x0, y1 - y0);
    }

    // ---- input -------------------------------------------------------------
    @Override
    public boolean onTouchEvent(MotionEvent ev) {
        int action = ev.getActionMasked();
        int idx = ev.getActionIndex();
        int id = ev.getPointerId(idx);
        int tool = ev.getToolType(idx);
        boolean isPen = tool == MotionEvent.TOOL_TYPE_STYLUS || tool == MotionEvent.TOOL_TYPE_ERASER;

        boolean sendMouse = true;
        if (cfg != null && cfg.stylusMode) {
            if (penDown) {
                int pi = ev.findPointerIndex(penId);
                if (pi < 0) {
                    if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_POINTER_UP) {
                        if (cfg.batchPen) flushPenTrail();
                        else if (penPending) {
                            penPending = false;
                            removeCallbacks(penFlush);
                            if (System.currentTimeMillis() - penDownAt >= PEN_JITTER_MS) {
                                sendPenAt(penDownX, penDownY, NetClient.ACTION_DOWN);
                                sendPenAt(penDownX, penDownY, NetClient.ACTION_UP);
                            }
                        }
                        penDown = false; penId = -1;
                    }
                    return true;                    // palm rejection while pen is down
                }
                if (action == MotionEvent.ACTION_MOVE) {
                    if (cfg.batchPen) {
                        trailEvent(ev, pi, NetClient.ACTION_MOVE);
                    } else {
                        if (penPending) {              // real movement -> press now
                            penPending = false;
                            removeCallbacks(penFlush);
                            sendPenAt(clampInt(mapX(ev.getX(pi)), 0, 65535),
                                      clampInt(mapY(ev.getY(pi)), 0, 65535),
                                      NetClient.ACTION_DOWN);
                        }
                        sendEvent(ev, pi, NetClient.MSG_PEN, NetClient.ACTION_MOVE);
                    }
                } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_POINTER_UP) {
                    if (cfg.batchPen) {
                        trailEvent(ev, pi, NetClient.ACTION_UP);
                        flushPenTrail();
                    } else if (penPending) {
                        penPending = false;
                        removeCallbacks(penFlush);
                        if (System.currentTimeMillis() - penDownAt >= PEN_JITTER_MS) {
                            sendPenAt(penDownX, penDownY, NetClient.ACTION_DOWN);
                            sendEvent(ev, pi, NetClient.MSG_PEN, NetClient.ACTION_UP);
                        }
                        // shorter than the jitter window: drop it entirely
                    } else {
                        sendEvent(ev, pi, NetClient.MSG_PEN, NetClient.ACTION_UP);
                    }
                    penDown = false; penId = -1;
                }
                return true;
            }
            if (action == MotionEvent.ACTION_DOWN && isPen) {
                penId = id; penDown = true;
                if (cfg.batchPen) {
                    penTrail.clear();
                    trailEvent(ev, idx, NetClient.ACTION_DOWN);
                } else {
                    penPending = true;
                    penDownAt = System.currentTimeMillis();
                    penDownX = clampInt(mapX(ev.getX(idx)), 0, 65535);
                    penDownY = clampInt(mapY(ev.getY(idx)), 0, 65535);
                    postDelayed(penFlush, PEN_JITTER_MS + 10);
                }
                return true;
            }
            // fingers still pan/zoom the image; they never touch the PC mouse
            sendMouse = false;
        }

        int count = ev.getPointerCount();
        if (action == MotionEvent.ACTION_POINTER_DOWN && count >= 2) {
            pinching = true;
            pinchDist = Math.max(1f, distance(ev, 0, 1));
            pinchScale = userScale;
            // anchor in IMAGE coords, fixed for the whole gesture -> no drift
            float cx = (ev.getX(0) + ev.getX(1)) / 2f;
            float cy = (ev.getY(0) + ev.getY(1)) / 2f;
            pinchAX = mapX(cx);
            pinchAY = mapY(cy);
            touchDragging = false;
            return true;
        }
        if (action == MotionEvent.ACTION_POINTER_UP) {
            if (pinching) {
                pinching = false;
                // re-anchor the drag reference to the surviving finger, otherwise the
                // first MOVE after lifting one finger pans by a huge stale delta
                int rem = (idx == 0) ? 1 : 0;
                if (rem < ev.getPointerCount()) {
                    lastX = ev.getX(rem); lastY = ev.getY(rem);
                }
                return true;
            }
        }
        if (pinching && action == MotionEvent.ACTION_MOVE && count >= 2) {
            float d = distance(ev, 0, 1);
            float ns = pinchScale * d / pinchDist;
            if (ns < 0.25f) ns = 0.25f;
            if (ns > 6f) ns = 6f;
            float cx = (ev.getX(0) + ev.getX(1)) / 2f;
            float cy = (ev.getY(0) + ev.getY(1)) / 2f;
            userScale = ns;
            float k = baseScale * userScale;
            panX = cx - originX() - pinchAX * k;
            panY = cy - originY() - pinchAY * k;
            clampPan();
            requestViewport();
            invalidate();
            return true;
        }
        if (action == MotionEvent.ACTION_DOWN) {
            lastX = ev.getX(idx); lastY = ev.getY(idx);
            touchDragging = false;
            return true;
        }
        if (action == MotionEvent.ACTION_MOVE && !pinching) {
            float dx = ev.getX(idx) - lastX, dy = ev.getY(idx) - lastY;
            if (!touchDragging && Math.sqrt(dx * dx + dy * dy) > 8f) {
                touchDragging = true;
                if (sendMouse) sendEvent(ev, idx, NetClient.MSG_TOUCH, NetClient.ACTION_DOWN);
            }
            if (touchDragging) {
                panX += dx; panY += dy;
                clampPan();
                if (sendMouse) sendEvent(ev, idx, NetClient.MSG_TOUCH, NetClient.ACTION_MOVE);
                requestViewport();
            }
            lastX = ev.getX(idx); lastY = ev.getY(idx);
            invalidate();
            return true;
        }
        if (action == MotionEvent.ACTION_UP) {
            pinching = false;
            if (sendMouse) {
                if (touchDragging) {
                    sendEvent(ev, idx, NetClient.MSG_TOUCH, NetClient.ACTION_UP);
                } else {
                    sendEvent(ev, idx, NetClient.MSG_TOUCH, NetClient.ACTION_DOWN);
                    sendEvent(ev, idx, NetClient.MSG_TOUCH, NetClient.ACTION_UP);
                }
            }
            touchDragging = false;
            return true;
        }
        if (action == MotionEvent.ACTION_CANCEL) {
            touchDragging = false; pinching = false;
            if (penDown && cfg != null && cfg.batchPen) { flushPenTrail(); penDown = false; penId = -1; }
        }
        return true;
    }

    private static float distance(MotionEvent ev, int a, int b) {
        float dx = ev.getX(a) - ev.getX(b), dy = ev.getY(a) - ev.getY(b);
        return (float) Math.sqrt(dx * dx + dy * dy);
    }
}
