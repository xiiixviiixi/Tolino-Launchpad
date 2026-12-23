package de.telekom.epub.ui.calc;

import android.content.Context;
import android.content.SharedPreferences;
import android.util.Log;
import java.math.BigDecimal;
import java.util.ArrayList;
import org.json.JSONArray;
import org.json.JSONObject;

/** SharedPreferences persistence for calculator history and memory. */
final class CalcStore {
    static final String PREFS = "tolino_calc";
    private static final String TAG = "TOLINO_CALC";
    private static final String KEY_HISTORY = "history";
    private static final String KEY_INDEX = "next_index";
    private static final String KEY_MEMORY = "memory";
    static final int MAX_ENTRIES = 200;

    static final class Entry {
        String expr;
        String result;
        long time;
        int index;
    }

    private CalcStore() {}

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
                e.expr = o.optString("expr", "");
                e.result = o.optString("result", "");
                e.time = o.optLong("time", 0L);
                e.index = o.optInt("index", 0);
                if (e.expr.length() == 0 || e.result.length() == 0) continue;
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
                o.put("expr", e.expr);
                o.put("result", e.result);
                o.put("time", e.time);
                o.put("index", e.index);
                arr.put(o);
            }
            prefs(context).edit().putString(KEY_HISTORY, arr.toString()).apply();
        } catch (Throwable t) {
            Log.w(TAG, "history save failed: " + t);
        }
    }

    static int nextIndex(Context context) {
        int idx = prefs(context).getInt(KEY_INDEX, 1);
        if (idx < 1) idx = 1;
        prefs(context).edit().putInt(KEY_INDEX, idx + 1).apply();
        return idx;
    }

    static void clearHistory(Context context) {
        prefs(context).edit().remove(KEY_HISTORY).putInt(KEY_INDEX, 1).apply();
    }

    static BigDecimal loadMemory(Context context) {
        String s = prefs(context).getString(KEY_MEMORY, "0");
        try {
            if (s == null || s.length() == 0 || s.equals("Error")) return BigDecimal.ZERO;
            return new BigDecimal(s);
        } catch (Throwable t) {
            return BigDecimal.ZERO;
        }
    }

    static void saveMemory(Context context, BigDecimal value) {
        try {
            String s = CalcEngine.format(value == null ? BigDecimal.ZERO : value);
            prefs(context).edit().putString(KEY_MEMORY, s).apply();
        } catch (Throwable t) {
            Log.w(TAG, "memory save failed: " + t);
        }
    }
}
