package de.telekom.epub.ui.zlib;

import android.content.Context;
import android.content.SharedPreferences;

/** Stored Z-Library session and server settings. */
final class ZlibPrefs {
    private static final String PREFS = "tolino_zlib";
    private static final String KEY_BASE = "base_url";
    private static final String KEY_USER_ID = "user_id";
    private static final String KEY_USER_KEY = "user_key";
    private static final String KEY_EMAIL = "email";

    private ZlibPrefs() {
    }

    private static SharedPreferences prefs(Context context) {
        return context.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    static String base(Context context) {
        if (context == null) return "";
        String v = prefs(context).getString(KEY_BASE, "");
        return v == null ? "" : v;
    }

    static void setBase(Context context, String base) {
        if (context == null) return;
        prefs(context).edit().putString(KEY_BASE, base == null ? "" : base).apply();
    }

    static String userId(Context context) {
        if (context == null) return "";
        String v = prefs(context).getString(KEY_USER_ID, "");
        return v == null ? "" : v;
    }

    static String userKey(Context context) {
        if (context == null) return "";
        String v = prefs(context).getString(KEY_USER_KEY, "");
        return v == null ? "" : v;
    }

    static String email(Context context) {
        if (context == null) return "";
        String v = prefs(context).getString(KEY_EMAIL, "");
        return v == null ? "" : v;
    }

    static boolean isSignedIn(Context context) {
        return userId(context).length() > 0 && userKey(context).length() > 0;
    }

    static void saveSession(Context context, String userId, String userKey, String email) {
        if (context == null) return;
        prefs(context).edit()
                .putString(KEY_USER_ID, userId == null ? "" : userId)
                .putString(KEY_USER_KEY, userKey == null ? "" : userKey)
                .putString(KEY_EMAIL, email == null ? "" : email)
                .apply();
    }

    static void signOut(Context context) {
        if (context == null) return;
        prefs(context).edit()
                .remove(KEY_USER_ID)
                .remove(KEY_USER_KEY)
                .remove(KEY_EMAIL)
                .remove(KEY_BASE)
                .apply();
    }
}
