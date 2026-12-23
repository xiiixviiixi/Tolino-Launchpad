package de.telekom.epub.ui.activities;

import android.content.Context;
import android.content.res.AssetManager;
import android.graphics.Typeface;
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

    static File bundledDir(Context ctx) {
        return new File(ctx.getFilesDir(), "fonts");
    }

    /** Copies bundled fonts from APK assets into app files so CREngine can read them. */
    static void ensureBundled(Context ctx) {
        if (ctx == null) return;
        try {
            AssetManager am = ctx.getAssets();
            String[] families = am.list(ASSET_DIR);
            if (families == null || families.length == 0) return;
            File base = bundledDir(ctx);
            if (!base.exists()) base.mkdirs();
            for (int di = 0; di < families.length; di++) {
                String folder = families[di];
                if (folder == null || folder.length() == 0) continue;
                String[] files = null;
                try { files = am.list(ASSET_DIR + "/" + folder); } catch (Throwable ignored) {}
                if (files == null || files.length == 0) continue;
                File sub = new File(base, folder);
                if (!sub.exists()) sub.mkdirs();
                for (int fi = 0; fi < files.length; fi++) {
                    String name = files[fi];
                    if (name == null) continue;
                    String low = name.toLowerCase();
                    if (!low.endsWith(".ttf") && !low.endsWith(".otf")) continue;
                    File out = new File(sub, name);
                    if (out.exists() && out.length() > 0) continue;
                    InputStream in = null;
                    FileOutputStream os = null;
                    try {
                        in = am.open(ASSET_DIR + "/" + folder + "/" + name);
                        os = new FileOutputStream(out);
                        byte[] buf = new byte[16384];
                        int n;
                        while ((n = in.read(buf)) > 0) os.write(buf, 0, n);
                        os.flush();
                    } catch (Throwable t) {
                        Log.w(TAG, "copy bundled font failed: " + folder + "/" + name, t);
                    } finally {
                        try { if (os != null) os.close(); } catch (Throwable ignored) {}
                        try { if (in != null) in.close(); } catch (Throwable ignored) {}
                    }
                }
            }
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

    static List<Entry> list(Context ctx) {
        List<Entry> out = new ArrayList<Entry>();
        try {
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
            if (ctx != null) {
                ensureBundled(ctx);
                File bundled = bundledDir(ctx);
                if (bundled.isDirectory()) collectFonts(bundled, fontFiles, 0);
            }
            Log.i(TAG, "user font scan files=" + fontFiles.size());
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
