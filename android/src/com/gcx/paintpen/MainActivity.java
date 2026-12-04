package com.gcx.paintpen;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.view.Gravity;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.ScrollView;
import android.widget.TextView;

import java.util.ArrayList;
import java.util.HashSet;

public class MainActivity extends Activity {
    private static final int C_BG = 0xFFF2F4F8;
    private static final int C_PRIMARY = 0xFF3D6FE0;
    private static final int C_PRIMARY_DARK = 0xFF2C55B8;
    private static final int C_CARD = 0xFFFFFFFF;
    private static final int C_TEXT = 0xFF1F2430;
    private static final int C_SUB = 0xFF6B7280;
    private static final int C_DARK = 0xFF12141A;

    private LinearLayout homePanel, canvasPanel, deviceList;
    private EditText hostEdit;
    private TextView homeStatus, canvasStatus;
    private CanvasView view;
    private NetClient client;
    private final ArrayList<NetClient> streams = new ArrayList<NetClient>();
    private final Config cfg = new Config();
    private int port = 8765;
    private boolean connecting = false;
    private final HashSet<String> found = new HashSet<String>();

    private int dp(float v) {
        return Math.round(v * getResources().getDisplayMetrics().density);
    }

    private GradientDrawable card(int color, float radius) {
        GradientDrawable d = new GradientDrawable();
        d.setColor(color);
        d.setCornerRadius(dp(radius));
        return d;
    }

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        requestWindowFeature(Window.FEATURE_NO_TITLE);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN);
        cfg.load(this);

        FrameLayout root = new FrameLayout(this);
        root.setBackgroundColor(C_BG);
        homePanel = buildHomePanel();
        canvasPanel = buildCanvasPanel();
        root.addView(homePanel);
        root.addView(canvasPanel);
        setContentView(root);

        Discovery.start(this, new Discovery.HostListener() {
            public void onHost(final String host, final int p) {
                homePanel.post(new Runnable() {
                    public void run() { addDeviceCard(host, p); }
                });
            }
        });
    }

    // ---- home panel (ToDesk-style entry) -----------------------------------
    private LinearLayout buildHomePanel() {
        ScrollView scroll = new ScrollView(this);
        scroll.setBackgroundColor(C_BG);
        scroll.setFillViewport(true);
        LinearLayout page = new LinearLayout(this);
        page.setOrientation(LinearLayout.VERTICAL);
        scroll.addView(page, new ScrollView.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT));

        LinearLayout header = new LinearLayout(this);
        header.setOrientation(LinearLayout.VERTICAL);
        header.setPadding(dp(24), dp(36), dp(24), dp(28));
        GradientDrawable hb = new GradientDrawable();
        hb.setColors(new int[] { C_PRIMARY, C_PRIMARY_DARK });
        hb.setOrientation(GradientDrawable.Orientation.TL_BR);
        hb.setCornerRadii(new float[] { 0, 0, 0, 0, dp(20), dp(20), dp(20), dp(20) });
        header.setBackgroundDrawable(hb);
        TextView title = new TextView(this);
        title.setText("PaintPen");
        title.setTextColor(Color.WHITE);
        title.setTextSize(26);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        TextView sub = new TextView(this);
        sub.setText("平板手写 · 电脑屏幕映射 · 多路画面");
        sub.setTextColor(0xDDFFFFFF);
        sub.setTextSize(13);
        header.addView(title);
        header.addView(sub);
        page.addView(header);

        LinearLayout body = new LinearLayout(this);
        body.setOrientation(LinearLayout.VERTICAL);
        body.setPadding(dp(16), dp(16), dp(16), dp(16));
        page.addView(body);

        TextView lbl = new TextView(this);
        lbl.setText("局域网设备");
        lbl.setTextColor(C_SUB);
        lbl.setTextSize(13);
        lbl.setPadding(dp(4), dp(8), dp(4), dp(8));
        body.addView(lbl);
        deviceList = new LinearLayout(this);
        deviceList.setOrientation(LinearLayout.VERTICAL);
        body.addView(deviceList);
        TextView none = new TextView(this);
        none.setText("正在搜索…（同一 WiFi 下自动发现）");
        none.setTextColor(C_SUB);
        none.setTextSize(13);
        none.setTag("none");
        deviceList.addView(none);

        LinearLayout manual = new LinearLayout(this);
        manual.setOrientation(LinearLayout.VERTICAL);
        manual.setBackgroundDrawable(card(C_CARD, 14));
        manual.setPadding(dp(16), dp(16), dp(16), dp(16));
        LinearLayout.LayoutParams mp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        mp.topMargin = dp(16);
        body.addView(manual, mp);

        TextView mlbl = new TextView(this);
        mlbl.setText("手动连接");
        mlbl.setTextColor(C_TEXT);
        mlbl.setTextSize(15);
        mlbl.setTypeface(Typeface.DEFAULT_BOLD);
        manual.addView(mlbl);

        hostEdit = new EditText(this);
        hostEdit.setHint("电脑 IP 地址");
        hostEdit.setTextSize(15);
        hostEdit.setSingleLine(true);
        LinearLayout.LayoutParams ep = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        ep.topMargin = dp(10);
        manual.addView(hostEdit, ep);

        Button conn = new Button(this);
        conn.setText("连  接");
        conn.setTextColor(Color.WHITE);
        conn.setTextSize(16);
        conn.setBackgroundDrawable(card(C_PRIMARY, 10));
        LinearLayout.LayoutParams cp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, dp(48));
        cp.topMargin = dp(12);
        manual.addView(conn, cp);
        conn.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) { connectNow(); }
        });

        Button settings = new Button(this);
        settings.setText("设置（帧率 / 质量 / 差分 / 批绘 / 多路 / 手写笔）");
        settings.setTextColor(C_PRIMARY);
        settings.setTextSize(14);
        settings.setBackgroundDrawable(card(0xFFE8EEFB, 10));
        LinearLayout.LayoutParams sp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, dp(44));
        sp.topMargin = dp(12);
        body.addView(settings, sp);
        settings.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) { showSettings(); }
        });

        homeStatus = new TextView(this);
        homeStatus.setText("未连接（设置只在主页可改，连接时下发给电脑）");
        homeStatus.setTextColor(C_SUB);
        homeStatus.setTextSize(13);
        homeStatus.setPadding(dp(20), dp(4), dp(20), dp(16));
        body.addView(homeStatus);

        LinearLayout wrap = new LinearLayout(this);
        wrap.setOrientation(LinearLayout.VERTICAL);
        wrap.addView(scroll, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.MATCH_PARENT));
        return wrap;
    }

    private void addDeviceCard(final String host, final int p) {
        String key = host + ":" + p;
        if (!found.add(key)) return;
        for (int i = 0; i < deviceList.getChildCount(); i++) {
            View c = deviceList.getChildAt(i);
            if ("none".equals(c.getTag())) { deviceList.removeView(c); break; }
        }
        LinearLayout cardBox = new LinearLayout(this);
        cardBox.setOrientation(LinearLayout.HORIZONTAL);
        cardBox.setGravity(Gravity.CENTER_VERTICAL);
        cardBox.setBackgroundDrawable(card(C_CARD, 14));
        cardBox.setPadding(dp(16), dp(12), dp(16), dp(12));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        lp.topMargin = dp(6);
        TextView dot = new TextView(this);
        dot.setText("●");
        dot.setTextColor(0xFF34C759);
        dot.setTextSize(14);
        dot.setPadding(0, 0, dp(10), 0);
        TextView name = new TextView(this);
        name.setText("电脑  " + host + " : " + p);
        name.setTextColor(C_TEXT);
        name.setTextSize(15);
        name.setTypeface(Typeface.DEFAULT_BOLD);
        TextView go = new TextView(this);
        go.setText("连接 ›");
        go.setTextColor(C_PRIMARY);
        go.setTextSize(14);
        go.setGravity(Gravity.END);
        LinearLayout.LayoutParams gp = new LinearLayout.LayoutParams(
                0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f);
        cardBox.addView(dot);
        cardBox.addView(name);
        cardBox.addView(go, gp);
        cardBox.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                hostEdit.setText(host);
                port = p;
                connectNow();
            }
        });
        deviceList.addView(cardBox, lp);
        homeStatus.setText("发现设备 " + key);
    }

    // ---- canvas panel -------------------------------------------------------
    private LinearLayout buildCanvasPanel() {
        LinearLayout panel = new LinearLayout(this);
        panel.setOrientation(LinearLayout.VERTICAL);
        panel.setBackgroundColor(C_DARK);
        panel.setVisibility(View.GONE);

        LinearLayout bar = new LinearLayout(this);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        bar.setBackgroundColor(0xFF1E2430);
        bar.setPadding(dp(12), dp(6), dp(12), dp(6));
        canvasStatus = new TextView(this);
        canvasStatus.setText("已连接");
        canvasStatus.setTextColor(0xFF9FE6B8);
        canvasStatus.setTextSize(12);
        canvasStatus.setPadding(dp(4), 0, dp(8), 0);
        Button disc = new Button(this);
        disc.setText("断开");
        disc.setTextColor(Color.WHITE);
        disc.setTextSize(13);
        disc.setBackgroundDrawable(card(0xFF444D63, 8));
        bar.addView(canvasStatus, new LinearLayout.LayoutParams(0,
                LinearLayout.LayoutParams.WRAP_CONTENT, 1f));
        bar.addView(disc);
        panel.addView(bar, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT));

        view = new CanvasView(this);
        panel.addView(view, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, 0, 1f));
        disc.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) { disconnect(); }
        });
        return panel;
    }

    private void publishStatus(final String msg) {
        canvasStatus.post(new Runnable() {
            public void run() {
                homeStatus.setText(msg);
                canvasStatus.setText(msg);
            }
        });
    }

    private void connectNow() {
        if (connecting) return;
        connecting = true;
        final String host = hostEdit.getText().toString().trim();
        final NetClient[] holder = new NetClient[1];
        holder[0] = new NetClient(new NetClient.Listener() {
            public void onFrame(int type, int rx, int ry, int rw, int rh,
                                int imgW, int imgH, int seq, byte[] jpeg) {
                if (holder[0] == client) view.onFrame(type, rx, ry, rw, rh, imgW, imgH, seq, jpeg);
            }
            public void onStatus(final String msg) {
                if (holder[0] == client) publishStatus(msg);
            }
        });
        final NetClient nc = holder[0];
        publishStatus("连接中 " + host + ":" + port + " ...");
        new Thread(new Runnable() {
            public void run() {
                final boolean ok = nc.connect(host, port);
                runOnUiThread(new Runnable() {
                    public void run() {
                        connecting = false;
                        if (ok) {
                            client = nc;
                            view.attach(nc, cfg);
                            nc.sendConfig(cfg);          // one settings push per connection
                            homePanel.setVisibility(View.GONE);
                            canvasPanel.setVisibility(View.VISIBLE);
                            publishStatus("控制已连接，正在建立 " + cfg.streams + " 路画面…");
                            startStreams(host, port, holder);
                        } else {
                            publishStatus("连接失败，请检查 IP 与防火墙");
                        }
                    }
                });
            }
        }, "pp-connect").start();
    }

    /** Open P+1..P+N after CONFIG gives PC time to reopen the stream ports. */
    private void startStreams(final String host, final int mainPort, final NetClient[] holder) {
        new Thread(new Runnable() {
            public void run() {
                try { Thread.sleep(500); } catch (InterruptedException ignored) {}
                int opened = 0;
                for (int i = 1; i <= cfg.streams; i++) {
                    final int idx = i;
                    NetClient s = null;
                    for (int retry = 0; retry < 4 && s == null; retry++) {
                        NetClient cand = new NetClient(new NetClient.Listener() {
                            public void onFrame(int type, int rx, int ry, int rw, int rh,
                                                int imgW, int imgH, int seq, byte[] jpeg) {
                                if (holder[0] == client) {
                                    view.onFrame(type, rx, ry, rw, rh, imgW, imgH, seq, jpeg);
                                }
                            }
                            public void onStatus(String msg) { /* stream noise ignored */ }
                        }, false);
                        if (cand.connect(host, mainPort + idx)) {
                            s = cand;
                        } else {
                            try { Thread.sleep(300); } catch (InterruptedException ignored) {}
                        }
                    }
                    if (s != null) {
                        synchronized (streams) { streams.add(s); }
                        opened++;
                    } else {
                        publishStatus("画面流 " + idx + " 连接失败");
                    }
                }
                publishStatus("已连接 " + opened + "/" + cfg.streams + " 路画面 · "
                        + (cfg.diffMode ? "差分" : "全帧"));
            }
        }, "pp-streams").start();
    }

    private void disconnect() {
        synchronized (streams) {
            for (int i = 0; i < streams.size(); i++) streams.get(i).disconnect();
            streams.clear();
        }
        if (client != null) client.disconnect();
        client = null;
        view.detach();
        canvasPanel.setVisibility(View.GONE);
        homePanel.setVisibility(View.VISIBLE);
        homeStatus.setText("已断开（设置只在主页可改）");
    }

    @Override
    public void onBackPressed() {
        if (client != null && canvasPanel.getVisibility() == View.VISIBLE) {
            disconnect();
        } else {
            super.onBackPressed();
        }
    }

    private void showSettings() {
        LinearLayout p = new LinearLayout(this);
        p.setOrientation(LinearLayout.VERTICAL);
        p.setPadding(dp(20), dp(10), dp(20), dp(0));
        final CheckBox stylus = new CheckBox(this);
        stylus.setText("手写笔模式：笔=左键，按下时忽略触摸");
        stylus.setChecked(cfg.stylusMode);
        final CheckBox diff = new CheckBox(this);
        diff.setText("差分传输：只传变化像素（与 ROI 互斥，优先）");
        diff.setChecked(cfg.diffMode);
        final CheckBox batch = new CheckBox(this);
        batch.setText("笔迹积压：抬笔后一次性发送轨迹（省流量，有延迟）");
        batch.setChecked(cfg.batchPen);
        final CheckBox roi = new CheckBox(this);
        roi.setText("ROI 优化：只传可见区域（移动会变慢）");
        roi.setChecked(cfg.roiMode);
        TextView lq = new TextView(this); lq.setText("JPEG 质量 (1-100)");
        final EditText q = new EditText(this); q.setText(String.valueOf(cfg.quality));
        TextView lf = new TextView(this); lf.setText("总帧率 FPS (1-60，每路约 FPS/路数)");
        final EditText f = new EditText(this); f.setText(String.valueOf(cfg.fps));
        TextView ls = new TextView(this); ls.setText("分辨率缩放 % (10-100)");
        final EditText s = new EditText(this); s.setText(String.valueOf(cfg.scale));
        TextView lm = new TextView(this); lm.setText("鼠标控制：");
        RadioGroup mg = new RadioGroup(this);
        mg.setOrientation(RadioGroup.HORIZONTAL);
        RadioButton m0 = new RadioButton(this); m0.setText("不控制");
        RadioButton m1 = new RadioButton(this); m1.setText("仅手写笔");
        RadioButton m2 = new RadioButton(this); m2.setText("手写笔+触摸");
        mg.addView(m0); mg.addView(m1); mg.addView(m2);
        if (cfg.mouseMode == 0) m0.setChecked(true);
        else if (cfg.mouseMode == 2) m2.setChecked(true);
        else m1.setChecked(true);
        TextView ln = new TextView(this); ln.setText("画面接口数 1-10（端口 主端口+1 … +N）");
        final EditText n = new EditText(this); n.setText(String.valueOf(cfg.streams));
        p.addView(stylus); p.addView(diff); p.addView(batch); p.addView(roi);
        p.addView(lm); p.addView(mg);
        p.addView(lq); p.addView(q);
        p.addView(lf); p.addView(f);
        p.addView(ls); p.addView(s);
        p.addView(ln); p.addView(n);

        new AlertDialog.Builder(this)
            .setTitle("PaintPen 设置（仅主页可改）")
            .setView(p)
            .setPositiveButton("保存", new DialogInterface.OnClickListener() {
                public void onClick(DialogInterface d, int which) {
                    cfg.stylusMode = stylus.isChecked();
                    cfg.diffMode = diff.isChecked();
                    cfg.batchPen = batch.isChecked();
                    cfg.roiMode = roi.isChecked();
                    int mid = mg.getCheckedRadioButtonId();
                    cfg.mouseMode = (mid == m0.getId()) ? 0 : (mid == m2.getId() ? 2 : 1);
                    try { cfg.quality = Integer.parseInt(q.getText().toString()); } catch (Exception e) { }
                    try { cfg.fps = Integer.parseInt(f.getText().toString()); } catch (Exception e) { }
                    try { cfg.scale = Integer.parseInt(s.getText().toString()); } catch (Exception e) { }
                    try { cfg.streams = Integer.parseInt(n.getText().toString()); } catch (Exception e) { }
                    if (cfg.quality < 1) cfg.quality = 1;
                    if (cfg.quality > 100) cfg.quality = 100;
                    if (cfg.fps < 1) cfg.fps = 1;
                    if (cfg.fps > 60) cfg.fps = 60;
                    if (cfg.scale < 10) cfg.scale = 10;
                    if (cfg.scale > 100) cfg.scale = 100;
                    if (cfg.streams < 1) cfg.streams = 1;
                    if (cfg.streams > 10) cfg.streams = 10;
                    cfg.save(MainActivity.this);
                    homeStatus.setText("已保存，下次连接时下发到电脑");
                }
            })
            .setNegativeButton("取消", null)
            .show();
    }

    @Override
    protected void onDestroy() {
        disconnect();
        super.onDestroy();
    }
}
