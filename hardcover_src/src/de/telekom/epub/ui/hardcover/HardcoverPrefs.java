package de.telekom.epub.ui.hardcover;

import android.content.Context;
import android.content.SharedPreferences;

/** Stored Hardcover login, options and book links. */
final class HardcoverPrefs {
    private static final String PREFS = "tolino_hardcover";
    private static final String KEY_TOKEN = "token";
    private static final String KEY_USER_ID = "user_id";
    private static final String KEY_USERNAME = "username";
    private static final String KEY_AUTO_SYNC = "auto_sync";
    private static final String KEY_UNREAD = "sync_unread";
    private static final String KEY_PRIVACY = "privacy";
    private static final String KEY_LINKS = "links";
    private static final String KEY_LAST_SYNC = "last_sync";
    private static final String KEY_LAST_RESULT = "last_result";

    private HardcoverPrefs() {
    }

    private static SharedPreferences prefs(Context context) {
        return context.getApplicationContext()
                .getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    static String token(Context c) {
        return c == null ? "" : nz(prefs(c).getString(KEY_TOKEN, ""));
    }

    static String userId(Context c) {
        return c == null ? "" : nz(prefs(c).getString(KEY_USER_ID, ""));
    }

    static String username(Context c) {
        return c == null ? "" : nz(prefs(c).getString(KEY_USERNAME, ""));
    }

    static boolean isLoggedIn(Context c) {
        return token(c).length() > 0 && userId(c).length() > 0;
    }

    static void saveLogin(Context c, String token, String userId, String username, int privacy) {
        if (c == null) return;
        SharedPreferences.Editor e = prefs(c).edit()
                .putString(KEY_TOKEN, nz(token))
                .putString(KEY_USER_ID, nz(userId))
                .putString(KEY_USERNAME, nz(username))
                .putInt(KEY_PRIVACY, privacy > 0 ? privacy : 1);
        e.apply();
    }

    static void logout(Context c) {
        if (c == null) return;
        prefs(c).edit()
                .remove(KEY_TOKEN)
                .remove(KEY_USER_ID)
                .remove(KEY_USERNAME)
                .remove(KEY_LINKS)
                .remove(KEY_LAST_SYNC)
                .remove(KEY_LAST_RESULT)
                .apply();
    }

    static boolean autoSync(Context c) {
        return c == null || prefs(c).getBoolean(KEY_AUTO_SYNC, true);
    }

    static void setAutoSync(Context c, boolean v) {
        if (c == null) return;
        prefs(c).edit().putBoolean(KEY_AUTO_SYNC, v).apply();
    }

    static boolean syncUnread(Context c) {
        return c == null || prefs(c).getBoolean(KEY_UNREAD, true);
    }

    static void setSyncUnread(Context c, boolean v) {
        if (c == null) return;
        prefs(c).edit().putBoolean(KEY_UNREAD, v).apply();
    }

    static int privacy(Context c) {
        int v = c == null ? 1 : prefs(c).getInt(KEY_PRIVACY, 1);
        if (v < 1 || v > 3) return 1;
        return v;
    }

    static void setPrivacy(Context c, int v) {
        if (c == null) return;
        if (v < 1 || v > 3) v = 1;
        prefs(c).edit().putInt(KEY_PRIVACY, v).apply();
    }

    static String privacyLabel(int v) {
        if (v == 2) return "FOLLOWERS";
        if (v == 3) return "PRIVATE";
        return "PUBLIC";
    }

    static String links(Context c) {
        return c == null ? "{}" : nz(prefs(c).getString(KEY_LINKS, "{}"));
    }

    static void setLinks(Context c, String json) {
        if (c == null) return;
        prefs(c).edit().putString(KEY_LINKS, json == null ? "{}" : json).apply();
    }

    static long lastSync(Context c) {
        return c == null ? 0L : prefs(c).getLong(KEY_LAST_SYNC, 0L);
    }

    static void setLastSync(Context c, long ms) {
        if (c == null) return;
        prefs(c).edit().putLong(KEY_LAST_SYNC, ms).apply();
    }

    static String lastResult(Context c) {
        return c == null ? "" : nz(prefs(c).getString(KEY_LAST_RESULT, ""));
    }

    static void setLastResult(Context c, String text) {
        if (c == null) return;
        prefs(c).edit().putString(KEY_LAST_RESULT, nz(text)).apply();
    }

    private static String nz(String s) {
        return s == null ? "" : s;
    }
}
