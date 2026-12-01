package com.gcx.paintpen;

import android.content.Context;
import android.content.SharedPreferences;

public class Config {
    public boolean stylusMode = true;
    public boolean roiMode = false;
    public int quality = 80;
    public int fps = 15;
    public int scale = 100;

    private static final String PREF = "paintpen";

    public void load(Context c) {
        SharedPreferences p = c.getSharedPreferences(PREF, Context.MODE_PRIVATE);
        stylusMode = p.getBoolean("stylus", true);
        roiMode = p.getBoolean("roi", false);
        quality = p.getInt("quality", 80);
        fps = p.getInt("fps", 15);
        scale = p.getInt("scale", 100);
    }

    public void save(Context c) {
        SharedPreferences.Editor e = c.getSharedPreferences(PREF, Context.MODE_PRIVATE).edit();
        e.putBoolean("stylus", stylusMode);
        e.putBoolean("roi", roiMode);
        e.putInt("quality", quality);
        e.putInt("fps", fps);
        e.putInt("scale", scale);
        e.commit();
    }
}
