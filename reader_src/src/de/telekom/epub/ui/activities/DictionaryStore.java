package de.telekom.epub.ui.activities;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Environment;
import android.util.Log;

import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;

/** Finds, orders and queries StarDict dictionaries in /sdcard/Dictionaries. */
final class DictionaryStore {
    private static final String TAG = "TOLINO_NATIVE";
    private static final String PREFS = "native_reader_dicts";
    private static final Object LOCK = new Object();
    private static final Map<String, StarDict> CACHE = new HashMap<String, StarDict>();

    static final class Info {
        final String base;
        final String bookName;
        final boolean enabled;

        Info(String base, String bookName, boolean enabled) {
            this.base = base;
            this.bookName = bookName;
            this.enabled = enabled;
        }
    }

    static final class Entry {
        final String bookName;
        final String text;

        Entry(String bookName, String text) {
            this.bookName = bookName;
            this.text = text;
        }
    }

    private DictionaryStore() {}

    static File dictDir() {
        return new File(Environment.getExternalStorageDirectory(), "Dictionaries");
    }

    static List<Info> list(Context ctx) {
        SharedPreferences sp = ctx.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
        List<String> order = splitLines(sp.getString("order", ""));
        Set<String> disabled = new HashSet<String>(splitLines(sp.getString("disabled", "")));
        Map<String, String> names = new LinkedHashMap<String, String>();
        File dir = dictDir();
        File[] files = dir.listFiles();
        if (files != null) {
            Arrays.sort(files, new Comparator<File>() {
                @Override
                public int compare(File a, File b) {
                    return a.getName().compareToIgnoreCase(b.getName());
                }
            });
            for (int i = 0; i < files.length; i++) {
                File f = files[i];
                if (f == null || !f.isFile()) continue;
                String n = f.getName();
                if (!n.toLowerCase(Locale.US).endsWith(".ifo")) continue;
                String base = n.substring(0, n.length() - 4);
                File idx = new File(dir, base + ".idx");
                File plain = new File(dir, base + ".dict");
                File dz = new File(dir, base + ".dict.dz");
                if (!idx.isFile() || !idx.canRead()) continue;
                if (!(plain.isFile() && plain.canRead()) && !(dz.isFile() && dz.canRead())) continue;
                names.put(base, StarDict.readBookName(f, base));
            }
        }
        List<Info> out = new ArrayList<Info>();
        Set<String> used = new HashSet<String>();
        for (int i = 0; i < order.size(); i++) {
            String base = order.get(i);
            if (names.containsKey(base) && !used.contains(base)) {
                out.add(new Info(base, names.get(base), !disabled.contains(base)));
                used.add(base);
            }
        }
        for (Map.Entry<String, String> e : names.entrySet()) {
            String base = e.getKey();
            if (!used.contains(base)) out.add(new Info(base, e.getValue(), !disabled.contains(base)));
        }
        return out;
    }

    static void move(Context ctx, String base, int delta) {
        List<Info> l = list(ctx);
        int i = -1;
        for (int k = 0; k < l.size(); k++) {
            if (l.get(k).base.equals(base)) {
                i = k;
                break;
            }
        }
        int j = i + delta;
        if (i < 0 || j < 0 || j >= l.size()) return;
        Info tmp = l.get(i);
        l.set(i, l.get(j));
        l.set(j, tmp);
        StringBuilder sb = new StringBuilder();
        for (int k = 0; k < l.size(); k++) {
            if (k > 0) sb.append('\n');
            sb.append(l.get(k).base);
        }
        prefs(ctx).edit().putString("order", sb.toString()).commit();
    }

    static void setEnabled(Context ctx, String base, boolean enabled) {
        SharedPreferences sp = prefs(ctx);
        Set<String> set = new HashSet<String>(splitLines(sp.getString("disabled", "")));
        if (enabled) set.remove(base);
        else set.add(base);
        StringBuilder sb = new StringBuilder();
        for (String s : set) {
            if (sb.length() > 0) sb.append('\n');
            sb.append(s);
        }
        sp.edit().putString("disabled", sb.toString()).commit();
    }

    static List<Entry> lookup(Context ctx, String raw) {
        List<Entry> out = new ArrayList<Entry>();
        String w = normalizeWord(raw);
        if (w.isEmpty()) return out;
        List<String> candidates = candidates(w);
        List<Info> dicts = list(ctx);
        for (int d = 0; d < dicts.size(); d++) {
            Info info = dicts.get(d);
            if (!info.enabled) continue;
            StarDict sd = get(ctx, info.base);
            if (sd == null) continue;
            for (int c = 0; c < candidates.size(); c++) {
                List<String> articles = null;
                try {
                    articles = sd.lookup(candidates.get(c));
                } catch (Throwable t) {
                    Log.w(TAG, "lookup failed in " + info.base, t);
                }
                if (articles != null && !articles.isEmpty()) {
                    for (int a = 0; a < articles.size(); a++) {
                        out.add(new Entry(info.bookName, articles.get(a)));
                    }
                    break;
                }
            }
        }
        return out;
    }

    static void closeAll() {
        synchronized (LOCK) {
            for (StarDict sd : CACHE.values()) {
                try { sd.close(); } catch (Throwable ignored) {}
            }
            CACHE.clear();
        }
    }

    private static SharedPreferences prefs(Context ctx) {
        return ctx.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    private static StarDict get(Context ctx, String base) {
        synchronized (LOCK) {
            StarDict cached = CACHE.get(base);
            if (cached != null) return cached;
            try {
                StarDict sd = StarDict.open(new File(dictDir(), base + ".ifo"));
                CACHE.put(base, sd);
                return sd;
            } catch (Throwable t) {
                Log.w(TAG, "cannot open dictionary " + base, t);
                return null;
            }
        }
    }

    private static String normalizeWord(String raw) {
        if (raw == null) return "";
        String w = raw.trim();
        int start = 0;
        int end = w.length();
        while (start < end && !isWordChar(w.charAt(start))) start++;
        while (end > start && !isWordChar(w.charAt(end - 1))) end--;
        return w.substring(start, end);
    }

    private static boolean isWordChar(char c) {
        return Character.isLetterOrDigit(c) || c == '\'' || c == '\u2019' || c == '-';
    }

    private static List<String> candidates(String w) {
        List<String> out = new ArrayList<String>();
        addUnique(out, w);
        String low = w.toLowerCase(Locale.US);
        addUnique(out, low);
        String[] suffixes = {"'s", "\u2019s", "s", "es", "ies", "ed", "d", "ing", "ly"};
        for (int i = 0; i < suffixes.length; i++) {
            String sfx = suffixes[i];
            if (low.endsWith(sfx) && low.length() - sfx.length() >= 2) {
                String stem = low.substring(0, low.length() - sfx.length());
                addUnique(out, stem);
                if ("ies".equals(sfx)) addUnique(out, stem + "y");
                if ("ing".equals(sfx) || "ed".equals(sfx)) addUnique(out, stem + "e");
            }
        }
        return out;
    }

    private static void addUnique(List<String> list, String value) {
        if (value == null || value.isEmpty() || list.contains(value)) return;
        list.add(value);
    }

    private static List<String> splitLines(String raw) {
        List<String> out = new ArrayList<String>();
        if (raw == null || raw.isEmpty()) return out;
        String[] parts = raw.split("\n");
        for (int i = 0; i < parts.length; i++) {
            String p = parts[i].trim();
            if (!p.isEmpty() && !out.contains(p)) out.add(p);
        }
        return out;
    }
}
