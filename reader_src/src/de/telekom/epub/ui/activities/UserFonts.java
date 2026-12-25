package de.telekom.epub.ui.activities;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.AssetManager;
import android.graphics.Typeface;
import android.os.SystemClock;
import android.util.Log;

import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.RandomAccessFile;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.List;

/** Scans the SD card Fonts folder for .ttf/.otf files. */
final class UserFonts {
    private static final String TAG = "TOLINO_NATIVE";
    static final String DIR = "/storage/sdcard1/Fonts";

    static final class Entry {
        final String family;
        final String display;
        final String path;
        final File file;

        Entry(String family, String display, String path, File file) {
            this.family = family;
            this.display = display;
            this.path = path;
            this.file = file;
        }
    }

    private UserFonts() {}

    private static final String[] DIRS = {"/storage/sdcard1/Fonts", "/sdcard/Fonts"};

    private static final String ASSET_DIR = "fonts";
    private static final String PREFS = "native_reader_prefs";
    private static final String KEY_BUNDLED_VERSION = "fonts_bundled_version";

    // Bundled font files inside the APK (relative to assets/fonts). A fixed
    // list avoids slow AssetManager.list() calls on the device (each takes
    // about 0.5-0.9 s here; listing the folders cost 4-5 s per engine start).
    private static final String[] BUNDLED_FILES = {
            "AdobeCaslonPro/Caslon-Pro-Regular.otf",
            "Bookerly/Bookerly-Bold.ttf",
            "Bookerly/Bookerly-Italic.ttf",
            "Bookerly/Bookerly-Regular.ttf",
            "EBGaramond/EBGaramond-Bold.ttf",
            "EBGaramond/EBGaramond-Italic.ttf",
            "EBGaramond/EBGaramond-Regular.ttf",
            "Georgia/Georgia-Bold.ttf",
            "Georgia/Georgia-Italic.ttf",
            "Georgia/Georgia-Regular.ttf",
            "Literata/Literata-Bold.ttf",
            "Literata/Literata-Italic.ttf",
            "Literata/Literata-Regular.ttf",
            "Merriweather/Merriweather-Bold.otf",
            "Merriweather/Merriweather-Italic.otf",
            "Merriweather/Merriweather-Regular.otf",
            "Palatino/Palatino.ttf"
    };

    // The font folders on the SD card and in the APK barely change, but the
    // scan is slow (about 4-5 s on the device). Cache the result for the
    // process so the reader open and the engine warm-up do not scan again.
    private static List<Entry> cachedList;
    private static boolean bundledScanned;

    static File bundledDir(Context ctx) {
        return new File(ctx.getFilesDir(), "fonts");
    }

    /** Copies bundled fonts from APK assets into app files so CREngine can read them. */
    private static int versionCode(Context ctx) {
        try {
            return ctx.getPackageManager().getPackageInfo(ctx.getPackageName(), 0).versionCode;
        } catch (Throwable t) {
            return -1;
        }
    }

    static void ensureBundled(Context ctx) {
        if (ctx == null) return;
        try {
            long t0 = SystemClock.uptimeMillis();
            int version = versionCode(ctx);
            File base = bundledDir(ctx);
            if (version > 0) {
                try {
                    SharedPreferences sp = ctx.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
                    if (sp.getInt(KEY_BUNDLED_VERSION, -1) == version && base.isDirectory()) {
                        return;
                    }
                } catch (Throwable ignored) {}
            }
            AssetManager am = ctx.getAssets();
            if (!base.exists()) base.mkdirs();
            int copied = 0;
            int skipped = 0;
            for (int i = 0; i < BUNDLED_FILES.length; i++) {
                String rel = BUNDLED_FILES[i];
                int slash = rel.indexOf('/');
                String folder = slash < 0 ? "" : rel.substring(0, slash);
                String name = slash < 0 ? rel : rel.substring(slash + 1);
                File sub = folder.length() == 0 ? base : new File(base, folder);
                if (!sub.exists()) sub.mkdirs();
                File out = new File(sub, name);
                if (out.exists() && out.length() > 0) {
                    skipped++;
                    continue;
                }
                InputStream in = null;
                FileOutputStream os = null;
                try {
                    in = am.open(ASSET_DIR + "/" + rel);
                    os = new FileOutputStream(out);
                    byte[] buf = new byte[16384];
                    int n;
                    while ((n = in.read(buf)) > 0) os.write(buf, 0, n);
                    os.flush();
                    copied++;
                } catch (Throwable t) {
                    Log.w(TAG, "copy bundled font failed: " + rel, t);
                } finally {
                    try { if (os != null) os.close(); } catch (Throwable ignored) {}
                    try { if (in != null) in.close(); } catch (Throwable ignored) {}
                }
            }
            if (version > 0) {
                try {
                    ctx.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit()
                            .putInt(KEY_BUNDLED_VERSION, version).apply();
                } catch (Throwable ignored) {}
            }
            Log.i(TAG, "bundled fonts copied=" + copied + " skipped=" + skipped
                    + " ms=" + (SystemClock.uptimeMillis() - t0));
        } catch (Throwable t) {
            Log.w(TAG, "extract bundled fonts failed", t);
        }
    }

    static File ensureDir() {
        for (int i = 0; i < DIRS.length; i++) {
            File d = new File(DIRS[i]);
            try {
                if (!d.exists()) d.mkdirs();
            } catch (Throwable ignored) {}
            if (d.isDirectory()) return d;
        }
        return new File(DIR);
    }

    private static void collectFonts(File dir, List<File> out, int depth) {
        if (dir == null || depth > 4) return;
        File[] files = dir.listFiles();
        if (files == null) return;
        Arrays.sort(files, new Comparator<File>() {
            @Override public int compare(File a, File b) {
                return a.getName().compareToIgnoreCase(b.getName());
            }
        });
        for (int i = 0; i < files.length; i++) {
            File f = files[i];
            if (f == null) continue;
            if (f.isDirectory()) {
                collectFonts(f, out, depth + 1);
            } else if (f.isFile()) {
                out.add(f);
            }
        }
    }

    static synchronized List<Entry> list(Context ctx) {
        if (cachedList != null) return cachedList;
        List<Entry> out = new ArrayList<Entry>();
        try {
            long t0 = SystemClock.uptimeMillis();
            File scanDir = null;
            for (int di = 0; di < DIRS.length && scanDir == null; di++) {
                File dir = new File(DIRS[di]);
                try {
                    if (!dir.exists()) dir.mkdirs();
                } catch (Throwable ignored) {}
                if (dir.isDirectory()) scanDir = dir;
            }
            List<File> fontFiles = new ArrayList<File>();
            if (scanDir != null) collectFonts(scanDir, fontFiles, 0);
            long t1 = SystemClock.uptimeMillis();
            if (ctx != null) {
                if (!bundledScanned) {
                    ensureBundled(ctx);
                    bundledScanned = true;
                }
                long t1b = SystemClock.uptimeMillis();
                File bundled = bundledDir(ctx);
                if (bundled.isDirectory()) collectFonts(bundled, fontFiles, 0);
                Log.i(TAG, "user font scan files=" + fontFiles.size()
                        + " sdMs=" + (t1 - t0) + " bundleMs=" + (t1b - t1)
                        + " listMs=" + (SystemClock.uptimeMillis() - t1b));
            } else {
                Log.i(TAG, "user font scan files=" + fontFiles.size() + " sdMs=" + (t1 - t0));
            }
            for (int i = 0; i < fontFiles.size(); i++) {
                File f = fontFiles.get(i);
                String low = f.getName().toLowerCase();
                if (!low.endsWith(".ttf") && !low.endsWith(".otf")) continue;
                String family = familyName(f);
                String display = family;
                if (display == null || display.isEmpty()) {
                    display = f.getName();
                    int dot = display.lastIndexOf('.');
                    if (dot > 0) display = display.substring(0, dot);
                    family = display;
                }
                out.add(new Entry(family, display, f.getAbsolutePath(), f));
            }
            cachedList = out;
        } catch (Throwable t) {
            Log.w(TAG, "scan user fonts failed", t);
        }
        return out;
    }

    static Typeface typeface(Entry e) {
        if (e == null || e.file == null) return null;
        try {
            return Typeface.createFromFile(e.file);
        } catch (Throwable t) {
            return null;
        }
    }

    /** Reads the font family name (name table ID 1, then 16) from a TTF/OTF file. */
    static String familyName(File file) {
        RandomAccessFile raf = null;
        try {
            raf = new RandomAccessFile(file, "r");
            if (raf.length() < 12) return null;
            raf.seek(0);
            raf.readInt(); // sfnt version
            int numTables = raf.readUnsignedShort();
            raf.skipBytes(6);
            long nameOffset = -1;
            long nameLength = -1;
            for (int i = 0; i < numTables; i++) {
                byte[] rec = new byte[16];
                if (raf.read(rec) != 16) break;
                if (rec[0] == 'n' && rec[1] == 'a' && rec[2] == 'm' && rec[3] == 'e') {
                    nameOffset = readU32(rec, 8);
                    nameLength = readU32(rec, 12);
                    break;
                }
            }
            if (nameOffset < 0 || nameLength <= 0 || nameOffset + nameLength > raf.length()) return null;
            raf.seek(nameOffset);
            int format = raf.readUnsignedShort();
            int count = raf.readUnsignedShort();
            int stringOffset = raf.readUnsignedShort();
            byte[] records = new byte[Math.min(count, 512) * 12];
            raf.readFully(records);
            long stringBase = nameOffset + stringOffset;
            String best16 = null;
            String best1 = null;
            for (int i = 0; i < count && i < 512; i++) {
                int p = i * 12;
                int platform = ((records[p] & 0xff) << 8) | (records[p + 1] & 0xff);
                int encoding = ((records[p + 2] & 0xff) << 8) | (records[p + 3] & 0xff);
                int language = ((records[p + 4] & 0xff) << 8) | (records[p + 5] & 0xff);
                int nameId = ((records[p + 6] & 0xff) << 8) | (records[p + 7] & 0xff);
                int len = ((records[p + 8] & 0xff) << 8) | (records[p + 9] & 0xff);
                int off = ((records[p + 10] & 0xff) << 8) | (records[p + 11] & 0xff);
                if (nameId != 1 && nameId != 16) continue;
                if (len <= 0 || len > 512) continue;
                long at = stringBase + off;
                if (at + len > raf.length()) continue;
                byte[] data = new byte[len];
                raf.seek(at);
                raf.readFully(data);
                String text;
                if (platform == 3 || platform == 0) {
                    text = new String(data, Charset.forName("UTF-16BE"));
                } else {
                    text = new String(data, "ISO-8859-1");
                }
                text = clean(text);
                if (text.isEmpty()) continue;
                boolean english = (platform == 3 && (language == 0x0409 || language == 0))
                        || (platform == 1 && (language == 0 || encoding == 0));
                if (nameId == 1) {
                    if (best1 == null || english) best1 = text;
                } else if (nameId == 16) {
                    if (best16 == null || english) best16 = text;
                }
            }
            if (best16 != null) return best16;
            return best1;
        } catch (Throwable t) {
            return null;
        } finally {
            if (raf != null) {
                try { raf.close(); } catch (Throwable ignored) {}
            }
        }
    }

    private static long readU32(byte[] b, int off) {
        return ((long) (b[off] & 0xff) << 24) | ((b[off + 1] & 0xff) << 16)
                | ((b[off + 2] & 0xff) << 8) | (b[off + 3] & 0xff);
    }

    private static String clean(String s) {
        if (s == null) return "";
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c >= 32 && c != 127) sb.append(c);
        }
        return sb.toString().trim();
    }
}
