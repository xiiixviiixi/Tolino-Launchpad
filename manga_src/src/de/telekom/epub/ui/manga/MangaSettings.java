package de.telekom.epub.ui.manga;

import android.content.Context;
import android.content.SharedPreferences;

/** User settings for the manga module, stored in SharedPreferences. */
final class MangaSettings {
    private static final String PREFS = "tolino_manga_settings";

    static final int AUTO_DELETE_OFF = 0;
    static final int AUTO_DELETE_EP = 1;
    static final int AUTO_DELETE_CHAPTER = 2;
    static final int AUTO_DELETE_WHOLE_MANGA = 3;
    static final int AUTO_DELETE_COUNT = 4;

    private static final String KEY_AUTO_DELETE = "auto_delete";
    private static final String KEY_SAVE_COVER = "save_online_cover";
    private static final String KEY_HIDE_READ = "hide_read";
    private static final String KEY_SLEEP_COVER = "sleep_cover";

    private MangaSettings() {}

    private static SharedPreferences prefs(Context context) {
        return context.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    static int autoDelete(Context context) {
        if (context == null) return AUTO_DELETE_OFF;
        int v = prefs(context).getInt(KEY_AUTO_DELETE, AUTO_DELETE_OFF);
        if (v < 0 || v >= AUTO_DELETE_COUNT) return AUTO_DELETE_OFF;
        return v;
    }

    static void setAutoDelete(Context context, int value) {
        if (context == null) return;
        if (value < 0 || value >= AUTO_DELETE_COUNT) value = AUTO_DELETE_OFF;
        prefs(context).edit().putInt(KEY_AUTO_DELETE, value).apply();
    }

    /** Shows the last read manga cover on the Last read book sleep screen. */
    static boolean sleepCover(Context context) {
        return context != null && prefs(context).getBoolean(KEY_SLEEP_COVER, true);
    }

    static void setSleepCover(Context context, boolean enabled) {
        if (context == null) return;
        prefs(context).edit().putBoolean(KEY_SLEEP_COVER, enabled).apply();
    }

    /** Shelf and detail views start with the 0-1 (low to high) order. */
    static boolean defaultSortDescending(Context context) {
        return false;
    }

    static boolean hideRead(Context context) {
        return context != null && prefs(context).getBoolean(KEY_HIDE_READ, false);
    }

    static void setHideRead(Context context, boolean hide) {
        if (context == null) return;
        prefs(context).edit().putBoolean(KEY_HIDE_READ, hide).apply();
    }

    static String autoDeleteLabel(int mode) {
        switch (mode) {
            case AUTO_DELETE_EP:
                return "EP";
            case AUTO_DELETE_CHAPTER:
                return "CHAPTER";
            case AUTO_DELETE_WHOLE_MANGA:
                return "WHOLE MANGA";
            default:
                return "OFF";
        }
    }

    static String autoDeleteDescription(int mode) {
        switch (mode) {
            case AUTO_DELETE_EP:
                return "Delete each finished episode file after reading.";
            case AUTO_DELETE_CHAPTER:
                return "Delete all read files in this manga after reading.";
            case AUTO_DELETE_WHOLE_MANGA:
                return "Delete the whole manga folder when all files are read.";
            default:
                return "Off. Read files stay on the device.";
        }
    }
}
