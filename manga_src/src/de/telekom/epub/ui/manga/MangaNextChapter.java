package de.telekom.epub.ui.manga;

import android.content.Context;
import android.util.Log;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.File;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;

/** Finds the next online chapter for a downloaded library series. */
final class MangaNextChapter {
    private static final String TAG = "TOLINO_MANGA";

    static final class OnlineNext {
        final String sourceId;
        final String mangaId;
        final String mangaTitle;
        final String chapterId;
        final String chapterTitle;
        final double chapterNumber;
        final int chapterIndex;
        final int chapterCount;

        OnlineNext(String sourceId, String mangaId, String mangaTitle, String chapterId,
                   String chapterTitle, double chapterNumber, int chapterIndex, int chapterCount) {
            this.sourceId = sourceId;
            this.mangaId = mangaId;
            this.mangaTitle = mangaTitle;
            this.chapterId = chapterId;
            this.chapterTitle = chapterTitle;
            this.chapterNumber = chapterNumber;
            this.chapterIndex = chapterIndex;
            this.chapterCount = chapterCount;
        }
    }

    private MangaNextChapter() {
    }

    static final class Lookup {
        final OnlineNext next;
        final boolean ok;

        Lookup(OnlineNext next, boolean ok) {
            this.next = next;
            this.ok = ok;
        }
    }

    /** Blocking lookup. ok=false means the online list could not be checked. */
    static Lookup lookupOnlineNext(Context context, File currentFile) {
        if (currentFile == null) return new Lookup(null, true);
        File dir = currentFile.getParentFile();
        MangaStore.LibraryInfo lib = MangaStore.readLibraryInfo(dir);
        if (lib == null) return new Lookup(null, true);
        RakuClient.Resp r = RakuClient.chapters(lib.sourceId, lib.mangaId);
        if (!r.ok()) {
            Log.w(TAG, "next chapter list failed: " + r.message());
            return new Lookup(null, false);
        }
        JSONArray raw = r.arr();
        if (raw == null) return new Lookup(null, false);
        JSONArray sorted = sortChapters(raw);
        int total = sorted.length();
        int idx = findLocalIndex(sorted, currentFile);
        if (idx < 0 || idx + 1 >= total) return new Lookup(null, true);
        JSONObject ch = sorted.optJSONObject(idx + 1);
        if (ch == null) return new Lookup(null, true);
        String chId = RakuClient.str(ch, "id", "").trim();
        if (chId.length() == 0) return new Lookup(null, true);
        String title = chapterTitle(ch, idx + 1, total);
        String mangaTitle = lib.title != null ? lib.title.trim() : "";
        if (mangaTitle.length() == 0 && dir != null) mangaTitle = dir.getName();
        if (mangaTitle.length() == 0) mangaTitle = "Manga";
        return new Lookup(new OnlineNext(lib.sourceId, lib.mangaId, mangaTitle, chId, title,
                chapterNumber(ch), idx + 1, total), true);
    }

    /** True when a local file is the given online chapter. */
    static boolean matchesOnlineChapter(File localFile, OnlineNext ch) {
        if (localFile == null || ch == null) return false;
        String base = baseName(localFile);
        if (base.equals(MangaStore.safeChapterName(ch.chapterTitle))
                || base.equalsIgnoreCase(MangaStore.safeChapterName(ch.chapterTitle))) {
            return true;
        }
        double target = ch.chapterNumber;
        if (Double.isNaN(target)) return false;
        int remembered = rememberedChapterNumber(localFile);
        if (remembered > 0 && (Math.abs(target - remembered) < 0.0001d
                || (int) Math.floor(target) == remembered)) {
            return true;
        }
        double parsed = AniListSync.parseFirstNumber(base);
        return !Double.isNaN(parsed) && (Math.abs(parsed - target) < 0.0001d
                || (int) Math.floor(parsed) == (int) Math.floor(target));
    }

    private static JSONArray sortChapters(JSONArray raw) {
        ArrayList<JSONObject> list = new ArrayList<JSONObject>();
        for (int i = 0; i < raw.length(); i++) {
            JSONObject ch = raw.optJSONObject(i);
            if (ch != null) list.add(ch);
        }
        Collections.sort(list, new Comparator<JSONObject>() {
            @Override
            public int compare(JSONObject a, JSONObject b) {
                double na = chapterNumber(a);
                double nb = chapterNumber(b);
                boolean ua = Double.isNaN(na);
                boolean ub = Double.isNaN(nb);
                int c;
                if (!ua && !ub) {
                    c = na < nb ? -1 : (na > nb ? 1 : 0);
                } else if (ua != ub) {
                    c = ua ? 1 : -1;
                } else {
                    c = 0;
                }
                if (c == 0) {
                    c = MangaStore.naturalCompare(
                            RakuClient.str(a, "title", ""),
                            RakuClient.str(b, "title", ""));
                    if (c == 0) {
                        c = MangaStore.naturalCompare(
                                RakuClient.str(a, "id", ""),
                                RakuClient.str(b, "id", ""));
                    }
                }
                return c;
            }
        });
        JSONArray sorted = new JSONArray();
        for (int i = 0; i < list.size(); i++) sorted.put(list.get(i));
        return sorted;
    }

    private static int findLocalIndex(JSONArray sorted, File currentFile) {
        int total = sorted.length();
        String base = baseName(currentFile);
        // 1. Imported chapters keep the online chapter title as their file name.
        for (int i = 0; i < total; i++) {
            JSONObject ch = sorted.optJSONObject(i);
            if (ch == null) continue;
            String safe = MangaStore.safeChapterName(chapterTitle(ch, i, total));
            if (base.equals(safe) || base.equalsIgnoreCase(safe)) return i;
        }
        // 2. Chapter numbers remembered from earlier Raku downloads.
        int remembered = rememberedChapterNumber(currentFile);
        if (remembered > 0) {
            for (int i = 0; i < total; i++) {
                JSONObject ch = sorted.optJSONObject(i);
                if (ch == null) continue;
                double n = chapterNumber(ch);
                if (!Double.isNaN(n) && Math.abs(n - remembered) < 0.0001d) return i;
            }
            for (int i = 0; i < total; i++) {
                JSONObject ch = sorted.optJSONObject(i);
                if (ch == null) continue;
                double n = chapterNumber(ch);
                if (!Double.isNaN(n) && (int) Math.floor(n) == remembered) return i;
            }
        }
        // 3. Chapter number parsed from names such as "Chapter 12".
        double parsed = AniListSync.parseFirstNumber(base);
        if (!Double.isNaN(parsed) && parsed >= 0d) {
            for (int i = 0; i < total; i++) {
                JSONObject ch = sorted.optJSONObject(i);
                if (ch == null) continue;
                double n = chapterNumber(ch);
                if (!Double.isNaN(n) && Math.abs(n - parsed) < 0.0001d) return i;
            }
            for (int i = 0; i < total; i++) {
                JSONObject ch = sorted.optJSONObject(i);
                if (ch == null) continue;
                double n = chapterNumber(ch);
                if (!Double.isNaN(n) && (int) Math.floor(n) == (int) Math.floor(parsed)) return i;
            }
        }
        return -1;
    }

    private static int rememberedChapterNumber(File localFile) {
        try {
            File dir = localFile.getParentFile();
            File nums = AniListStore.chapterNumsFile(dir);
            if (nums == null || !nums.isFile() || nums.length() <= 0) return 0;
            String text = AniListStore.readText(nums);
            if (text == null) return 0;
            JSONObject map = new JSONObject(text);
            return map.optInt(localFile.getName(), 0);
        } catch (Throwable ignored) {
            return 0;
        }
    }

    private static String baseName(File f) {
        String name = f == null ? "" : f.getName();
        int dot = name.lastIndexOf('.');
        return dot > 0 ? name.substring(0, dot) : name;
    }

    private static double chapterNumber(JSONObject ch) {
        if (ch == null) return Double.NaN;
        String num = ch.isNull("chapter_num") ? "" : RakuClient.str(ch, "chapter_num", "").trim();
        double v = AniListSync.parseFirstNumber(num);
        if (!Double.isNaN(v)) return v;
        return AniListSync.parseFirstNumber(RakuClient.str(ch, "title", "").trim());
    }

    private static String chapterTitle(JSONObject ch, int index, int total) {
        String title = RakuClient.str(ch, "title", "").trim();
        if (title.length() == 0 || "Unknown title".equalsIgnoreCase(title)) {
            String num = ch.isNull("chapter_num") ? "" : RakuClient.str(ch, "chapter_num", "").trim();
            if (num.endsWith(".0")) num = num.substring(0, num.length() - 2);
            title = num.length() > 0 ? ("Chapter " + num) : ("Chapter " + (total - index));
        }
        return title;
    }
}
