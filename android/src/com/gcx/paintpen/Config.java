package com.gcx.paintpen;

import android.content.Context;
import android.content.SharedPreferences;

public class Config {
    public boolean stylusMode = true;
    public boolean roiMode = false;
    public boolean diffMode = false;      // only transmit changed pixels
    public boolean batchPen = false;      // collect pen trail, flush on pen-up
    public int quality = 80;
    public int fps = 15;
    public int scale = 100;
    public int streams = 1;               // 1..10 screen data connections
    public int mouseMode = 1;             // 0=never, 1=pen only, 2=pen+touch

    private static final String PREF = "paintpen";

    public void load(Context c) {
        SharedPreferences p = c.getSharedPreferences(PREF, Context.MODE_PRIVATE);
        stylusMode = p.getBoolean("stylus", true);
        roiMode = p.getBoolean("roi", false);
        diffMode = p.getBoolean("diff", false);
        batchPen = p.getBoolean("batch", false);
        quality = p.getInt("quality", 80);
        fps = p.getInt("fps", 15);
        scale = p.getInt("scale", 100);
        streams = p.getInt("streams", 1);
        mouseMode = p.getInt("mouse", 1);
        if (streams < 1) streams = 1;
        if (streams > 10) streams = 10;
    }

    public void save(Context c) {
        SharedPreferences.Editor e = c.getSharedPreferences(PREF, Context.MODE_PRIVATE).edit();
        e.putBoolean("stylus", stylusMode);
        e.putBoolean("roi", roiMode);
        e.putBoolean("diff", diffMode);
        e.putBoolean("batch", batchPen);
        e.putInt("quality", quality);
        e.putInt("fps", fps);
        e.putInt("scale", scale);
        e.putInt("streams", streams);
        e.putInt("mouse", mouseMode);
        e.commit();
    }
}
