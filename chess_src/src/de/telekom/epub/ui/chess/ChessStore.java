package de.telekom.epub.ui.chess;

import android.content.Context;
import android.content.SharedPreferences;
import android.util.Log;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;

/** SharedPreferences persistence for finished chess matches. */
final class ChessStore {
    static final String PREFS = "tolino_chess";
    private static final String TAG = "TOLINO_CHESS";
    private static final String KEY_HISTORY = "history";
    static final int MAX_ENTRIES = 200;

    static final class Entry {
        String mode;
        String difficulty;
        String playerColor;
        String result;
        int moves;
        long time;

        String modeLabel() {
            if ("cpu".equals(mode)) {
                String d = "easy".equals(difficulty) ? "Easy"
                        : ("hard".equals(difficulty) ? "Hard" : "Med");
                return "vs CPU (" + d + ")";
            }
            return "2 Players";
        }

        String colorLabel() {
            if ("white".equals(playerColor)) return "White";
            if ("black".equals(playerColor)) return "Black";
            return "-";
        }

        String resultLabel() {
            if (result == null || result.length() == 0) return "DRAW";
            return result;
        }

        String dateLabel() {
            return stamp(time);
        }
    }

    private ChessStore() {}

    private static SharedPreferences prefs(Context context) {
        return context.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    static ArrayList<Entry> loadHistory(Context context) {
        ArrayList<Entry> out = new ArrayList<Entry>();
        try {
            String json = prefs(context).getString(KEY_HISTORY, null);
            if (json == null || json.length() == 0) return out;
            JSONArray arr = new JSONArray(json);
            for (int i = 0; i < arr.length(); i++) {
                JSONObject o = arr.optJSONObject(i);
                if (o == null) continue;
                Entry e = new Entry();
                e.mode = o.optString("mode", "cpu");
                e.difficulty = o.optString("difficulty", "med");
                e.playerColor = o.optString("playerColor", "white");
                e.result = o.optString("result", "DRAW");
                e.moves = o.optInt("moves", 0);
                e.time = o.optLong("time", 0L);
                out.add(e);
            }
        } catch (Throwable t) {
            Log.w(TAG, "history read failed: " + t);
        }
        return out;
    }

    static void saveHistory(Context context, ArrayList<Entry> history) {
        try {
            JSONArray arr = new JSONArray();
            int count = Math.min(history.size(), MAX_ENTRIES);
            for (int i = 0; i < count; i++) {
                Entry e = history.get(i);
                JSONObject o = new JSONObject();
                o.put("mode", e.mode == null ? "cpu" : e.mode);
                o.put("difficulty", e.difficulty == null ? "med" : e.difficulty);
                o.put("playerColor", e.playerColor == null ? "" : e.playerColor);
                o.put("result", e.result == null ? "DRAW" : e.result);
                o.put("moves", e.moves);
                o.put("time", e.time);
                arr.put(o);
            }
            prefs(context).edit().putString(KEY_HISTORY, arr.toString()).apply();
        } catch (Throwable t) {
            Log.w(TAG, "history save failed: " + t);
        }
    }

    static void addEntry(Context context, Entry entry) {
        ArrayList<Entry> list = loadHistory(context);
        list.add(0, entry);
        while (list.size() > MAX_ENTRIES) {
            list.remove(list.size() - 1);
        }
        saveHistory(context, list);
    }

    static void clearHistory(Context context) {
        prefs(context).edit().remove(KEY_HISTORY).apply();
    }

    static String stamp(long time) {
        if (time <= 0L) return "";
        try {
            return new SimpleDateFormat("yyyy-MM-dd HH:mm", Locale.US).format(new Date(time));
        } catch (Throwable t) {
            return "";
        }
    }
}
