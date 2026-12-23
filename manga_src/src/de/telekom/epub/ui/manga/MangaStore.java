package de.telekom.epub.ui.manga;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.Matrix;
import android.util.Log;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

/**
 * Storage, scanning, progress and cover cache for the Manga module.
 * Scans ONLY /storage/sdcard1/manga. Subfolders are series, loose files are
 * single-volume entries. Progress lives in SharedPreferences "tolino_manga".
 */
final class MangaStore {
    static final String TAG = "TOLINO_MANGA";
    static final File ROOT = new File("/storage/sdcard1/manga");
    private static final String PREFS = "tolino_manga";
    private static final String[] EXTS = {".cbz", ".cbr", ".zip", ".epub", ".pdf"};
    private static final String[] IMG_EXTS = {".jpg", ".jpeg", ".png", ".webp", ".gif", ".bmp"};
    private static final ExecutorService POOL = Executors.newCachedThreadPool();

    static final int STATUS_UNREAD = 0;
    static final int STATUS_READING = 1;
    static final int STATUS_FINISHED = 2;

    static final class Volume {
        final File file;
        final String name;
        final String format;
        int totalPages;
        int page;

        Volume(File file, String name, String format) {
            this.file = file;
            this.name = name;
            this.format = format;
        }
    }

    static final class Series {
        final String id;
        final String title;
        final boolean folder;
        final ArrayList<Volume> volumes = new ArrayList<Volume>();
        String format = "CBZ";
        int totalPages;
        int readPages;
        int status = STATUS_UNREAD;
        int lastVolumeIndex = 0;

        int percent() {
            if (totalPages > 0) {
                int pct = (int) ((long) readPages * 100L / totalPages);
                if (pct < 0) pct = 0;
                if (pct > 100) pct = 100;
                return pct;
            }
            if (status == STATUS_FINISHED) return 100;
            return 0;
        }

        Series(String id, String title, boolean folder) {
            this.id = id;
            this.title = title;
            this.folder = folder;
        }

        int volumeNumber() {
            if (status == STATUS_UNREAD) return 1;
            return Math.max(0, Math.min(volumes.size() - 1, lastVolumeIndex)) + 1;
        }
    }

    private MangaStore() {}

    static boolean ensureRoot() {
        try {
            if (!ROOT.isDirectory()) {
                ROOT.mkdirs();
            }
            return ROOT.isDirectory();
        } catch (Throwable t) {
            Log.w(TAG, "mkdir failed: " + t);
            return false;
        }
    }

    static void runAsync(Runnable task) {
        try {
            POOL.execute(task);
        } catch (Throwable t) {
            Log.w(TAG, "async failed: " + t);
        }
    }

    private static SharedPreferences prefs(Context context) {
        return context.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    private static String lower(String s) {
        return s == null ? "" : s.toLowerCase(Locale.US);
    }

    static boolean isSupported(File file) {
        if (file == null || !file.isFile()) return false;
        String name = file.getName();
        if (name.startsWith(".")) return false;
        String n = lower(name);
        for (String ext : EXTS) {
            if (n.endsWith(ext)) return true;
        }
        return false;
    }

    private static String formatOf(String fileName) {
        String n = lower(fileName);
        if (n.endsWith(".pdf")) return "PDF";
        if (n.endsWith(".epub")) return "EPUB";
        return "CBZ";
    }

    private static boolean isImageEntry(String name) {
        if (name == null) return false;
        String n = lower(name);
        if (n.startsWith("__macosx/") || n.contains("/__macosx/")) return false;
        String base = n.substring(n.lastIndexOf('/') + 1);
        if (base.startsWith(".")) return false;
        for (String ext : IMG_EXTS) {
            if (n.endsWith(ext)) return true;
        }
        return false;
    }

    private static String stripExt(String name) {
        int dot = name.lastIndexOf('.');
        return dot > 0 ? name.substring(0, dot) : name;
    }

    private static String seriesIdFor(File file) {
        String abs = file.getAbsolutePath();
        File parent = file.getParentFile();
        if (parent != null && parent.getAbsolutePath().equals(ROOT.getAbsolutePath())) {
            return abs;
        }
        return parent != null ? parent.getAbsolutePath() : abs;
    }

    static ArrayList<Series> scan(Context context) {
        ensureRoot();
        ArrayList<Series> result = new ArrayList<Series>();
        try {
            File[] children = ROOT.listFiles();
            if (children == null) return result;
            for (File child : children) {
                if (child == null || child.getName().startsWith(".")) continue;
                if (child.isDirectory()) {
                    Series s = buildSeries(context, child);
                    if (s != null && !s.volumes.isEmpty()) result.add(s);
                } else if (isSupported(child)) {
                    Series s = buildSeries(context, child);
                    if (s != null) result.add(s);
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "scan failed: " + t);
        }
        Collections.sort(result, new Comparator<Series>() {
            @Override
            public int compare(Series a, Series b) {
                return naturalCompare(a.title, b.title);
            }
        });
        return result;
    }

    static Series loadSeries(Context context, String id) {
        if (id == null) return null;
        File file = new File(id);
        if (!file.exists()) return null;
        if (file.isDirectory()) {
            Series s = buildSeries(context, file);
            return (s != null && !s.volumes.isEmpty()) ? s : null;
        }
        return isSupported(file) ? buildSeries(context, file) : null;
    }

    private static Series buildSeries(Context context, File f) {
        SharedPreferences p = prefs(context);
        Series s = new Series(f.getAbsolutePath(), f.isDirectory() ? f.getName() : stripExt(f.getName()), f.isDirectory());
        ArrayList<File> files = new ArrayList<File>();
        if (f.isDirectory()) {
            File[] children = f.listFiles();
            if (children == null) return null;
            for (File c : children) {
                if (c != null && !c.getName().startsWith(".") && isSupported(c)) files.add(c);
            }
        } else if (isSupported(f)) {
            files.add(f);
        }
        if (files.isEmpty()) return null;
        Collections.sort(files, new Comparator<File>() {
            @Override
            public int compare(File a, File b) {
                return naturalCompare(a.getName(), b.getName());
            }
        });

        String lastPath = p.getString("last:" + s.id, null);
        boolean anyProgress = false;
        boolean allDone = true;
        for (int i = 0; i < files.size(); i++) {
            File vf = files.get(i);
            Volume v = new Volume(vf, stripExt(vf.getName()), formatOf(vf.getName()));
            if (i == 0) s.format = v.format;
            String key = vf.getAbsolutePath();
            v.page = p.getInt("page:" + key, 0);
            int storedTotal = p.getInt("total:" + key, 0);
            int total = storedTotal;
            if ("CBZ".equals(v.format) || "EPUB".equals(v.format) || "PDF".equals(v.format)) {
                int actual = countPages(vf, v.format);
                if (actual > 0) total = actual;
            }
            if (total <= 0) {
                total = countPages(vf, v.format);
                if (total > 0) p.edit().putInt("total:" + key, total).apply();
            } else if (total != storedTotal) {
                // Page list changed (for example the cover page is not counted).
                if (storedTotal > total && v.page > 0) {
                    v.page -= (storedTotal - total);
                    if (v.page < 0) v.page = 0;
                }
                if (v.page > total) v.page = total;
                p.edit().putInt("total:" + key, total).putInt("page:" + key, v.page).apply();
            }
            v.totalPages = total;
            if (v.totalPages > 0 && v.page > v.totalPages) v.page = v.totalPages;
            if (v.page > 0) anyProgress = true;
            boolean done = v.totalPages > 0 && v.page >= v.totalPages;
            if (!done) allDone = false;
            s.totalPages += v.totalPages;
            if (v.totalPages > 0) {
                s.readPages += Math.min(v.page, v.totalPages);
            } else if (v.page > 0) {
                s.readPages += v.page;
            }
            if (lastPath != null && lastPath.equals(key)) s.lastVolumeIndex = i;
            s.volumes.add(v);
        }
        if (!anyProgress) {
            s.status = STATUS_UNREAD;
        } else if (allDone) {
            s.status = STATUS_FINISHED;
        } else {
            s.status = STATUS_READING;
        }
        return s;
    }

    static void markOpened(Context context, File file, int lastPage) {
        if (context == null || file == null) return;
        try {
            SharedPreferences p = prefs(context);
            String key = file.getAbsolutePath();
            int cur = p.getInt("page:" + key, 0);
            int total = p.getInt("total:" + key, 0);
            if (total <= 0) {
                total = countPages(file, formatOf(file.getName()));
                if (total > 0) p.edit().putInt("total:" + key, total).apply();
            }
            int page = lastPage > 0 ? lastPage : (cur > 0 ? cur : 1);
            if (total > 0 && page > total) page = total;
            p.edit()
                    .putInt("page:" + key, page)
                    .putString("last:" + seriesIdFor(file), key)
                    .apply();
        } catch (Throwable t) {
            Log.w(TAG, "save progress failed: " + t);
        }
    }

    /** Lightweight progress update from the reader: page is 1-based. */
    static void savePage(Context context, File file, int page) {
        if (context == null || file == null || page <= 0) return;
        try {
            String key = file.getAbsolutePath();
            prefs(context).edit()
                    .putInt("page:" + key, page)
                    .putString("last:" + seriesIdFor(file), key)
                    .apply();
        } catch (Throwable t) {
            Log.w(TAG, "save page failed: " + t);
        }
    }

    static int savedPage(Context context, File file) {
        if (context == null || file == null) return 0;
        try {
            return prefs(context).getInt("page:" + file.getAbsolutePath(), 0);
        } catch (Throwable t) {
            return 0;
        }
    }

    /** Total comic pages: reading pages in a CBZ/ZIP/EPUB archive, page count in a PDF. */
    static int countPages(File file, String format) {
        if (file == null || !file.isFile()) return 0;
        try {
            return countArchivePages(file);
        } catch (Throwable t) {
            return 0;
        }
    }

    private static int countArchivePages(File file) {
        MangaPages.Archive archive = null;
        try {
            archive = MangaPages.open(file);
            return archive == null ? 0 : archive.pageCount();
        } catch (Throwable t) {
            return 0;
        } finally {
            if (archive != null) archive.close();
        }
    }

    private static int countPdfPages(File file) {
        byte[] data = null;
        try {
            long len = file.length();
            if (len <= 0) return 0;
            int cap = 1024 * 1024;
            if (len <= cap * 2) {
                data = readFully(file, 0, (int) len);
            } else {
                byte[] head = readFully(file, 0, cap);
                byte[] tail = readFully(file, len - cap, cap);
                data = new byte[head.length + tail.length];
                System.arraycopy(head, 0, data, 0, head.length);
                System.arraycopy(tail, 0, data, head.length, tail.length);
            }
        } catch (Throwable t) {
            return 0;
        }
        if (data == null) return 0;
        int maxCount = 0;
        int pageObjs = 0;
        for (int i = 0; i + 5 < data.length; i++) {
            if (data[i] != '/') continue;
            if (matches(data, i, "/Count")) {
                int j = i + 6;
                while (j < data.length && isWs(data[j])) j++;
                int val = 0;
                int digits = 0;
                while (j < data.length && data[j] >= '0' && data[j] <= '9' && digits < 7) {
                    val = val * 10 + (data[j] - '0');
                    j++;
                    digits++;
                }
                if (digits > 0 && val > maxCount) maxCount = val;
            } else if (matches(data, i, "/Type")) {
                int j = i + 5;
                while (j < data.length && isWs(data[j])) j++;
                if (matches(data, j, "/Page")
                        && (j + 5 >= data.length || !isNameChar(data[j + 5]))) {
                    pageObjs++;
                }
            }
        }
        if (maxCount > 0) return maxCount;
        return pageObjs;
    }

    private static boolean matches(byte[] data, int off, String token) {
        if (off < 0 || off + token.length() > data.length) return false;
        for (int k = 0; k < token.length(); k++) {
            if (data[off + k] != (byte) token.charAt(k)) return false;
        }
        return true;
    }

    private static boolean isWs(byte b) {
        return b == ' ' || b == '\n' || b == '\r' || b == '\t';
    }

    private static boolean isNameChar(byte b) {
        return (b >= 'a' && b <= 'z') || (b >= 'A' && b <= 'Z') || (b >= '0' && b <= '9') || b == '_';
    }

    private static byte[] readFully(File file, long offset, int length) throws Exception {
        FileInputStream in = new FileInputStream(file);
        try {
            long skipped = 0;
            while (skipped < offset) {
                long s = in.skip(offset - skipped);
                if (s <= 0) break;
                skipped += s;
            }
            byte[] buf = new byte[length];
            int total = 0;
            while (total < length) {
                int r = in.read(buf, total, length - total);
                if (r < 0) break;
                total += r;
            }
            if (total == length) return buf;
            byte[] out = new byte[total];
            System.arraycopy(buf, 0, out, 0, total);
            return out;
        } finally {
            try { in.close(); } catch (Throwable ignored) {}
        }
    }

    // ---- cover cache ----

    private static String sha1(String s) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-1");
            byte[] d = md.digest(s.getBytes("UTF-8"));
            StringBuilder sb = new StringBuilder();
            for (byte b : d) sb.append(String.format(Locale.US, "%02x", b));
            return sb.toString();
        } catch (Throwable t) {
            return Integer.toHexString(s.hashCode());
        }
    }

    static File coverFile(Context context, Series s) {
        if (context == null || s == null || s.volumes.isEmpty()) return null;
        Volume first = s.volumes.get(0);
        String key = s.id + "|" + first.file.length() + "|" + first.file.lastModified() + "|v2";
        File dir = new File(context.getCacheDir(), "manga_covers");
        if (!dir.exists()) dir.mkdirs();
        return new File(dir, sha1(key) + ".png");
    }

    static Bitmap decodeCover(Context context, Series s) {
        File f = coverFile(context, s);
        if (f == null || !f.exists()) return null;
        try {
            return BitmapFactory.decodeFile(f.getAbsolutePath());
        } catch (Throwable t) {
            return null;
        }
    }

    /** Extracts the first page of the first volume as a grayscale PNG. Runs off the UI thread. */
    static boolean ensureCover(Context context, Series s) {
        if (context == null || s == null || s.volumes.isEmpty()) return false;
        File out = coverFile(context, s);
        if (out == null) return false;
        if (out.exists() && out.length() > 0) return true;
        Volume first = s.volumes.get(0);
        if ("PDF".equals(first.format)) return ensurePdfCover(first.file, out);
        if (!"CBZ".equals(first.format) && !"EPUB".equals(first.format)) return false;
        MangaPages.Archive archive = null;
        try {
            archive = MangaPages.open(first.file);
            if (archive == null) return false;
            ArrayList<String> images = new ArrayList<String>();
            if (archive.coverEntry != null) images.add(archive.coverEntry);
            for (String name : archive.entries) {
                if (!images.contains(name)) images.add(name);
            }
            ZipFile zip = archive.zip;
            int tried = 0;
            for (int i = 0; i < images.size() && tried < 5; i++) {
                ZipEntry e = zip.getEntry(images.get(i));
                if (e == null) continue;
                if (e.getSize() > 0 && e.getSize() < 1024) continue;
                tried++;
                Bitmap bmp = decodeFirstPage(zip, e);
                if (bmp == null) continue;
                Bitmap gray = toGrayscale(bmp, 480);
                if (gray == null) continue;
                File tmp = new File(out.getAbsolutePath() + ".tmp");
                FileOutputStream fos = null;
                try {
                    fos = new FileOutputStream(tmp);
                    gray.compress(Bitmap.CompressFormat.PNG, 100, fos);
                    fos.flush();
                    if (!tmp.renameTo(out)) {
                        tmp.delete();
                    }
                    return out.exists() && out.length() > 0;
                } finally {
                    if (fos != null) try { fos.close(); } catch (Throwable ignored) {}
                    try { gray.recycle(); } catch (Throwable ignored) {}
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "cover extract failed: " + t);
        } finally {
            if (archive != null) archive.close();
        }
        return false;
    }

    private static boolean ensurePdfCover(File file, File out) {
        MangaPages.Archive archive = null;
        Bitmap bmp = null;
        Bitmap gray = null;
        FileOutputStream fos = null;
        try {
            archive = MangaPages.open(file);
            if (archive == null) return false;
            bmp = MangaPages.loadCover(archive, 480);
            if (bmp == null) return false;
            gray = toGrayscale(bmp, 480);
            if (gray == null) return false;
            File tmp = new File(out.getAbsolutePath() + ".tmp");
            fos = new FileOutputStream(tmp);
            gray.compress(Bitmap.CompressFormat.PNG, 100, fos);
            fos.flush();
            try { fos.close(); } catch (Throwable ignored) {}
            fos = null;
            if (!tmp.renameTo(out)) {
                tmp.delete();
            }
            return out.exists() && out.length() > 0;
        } catch (Throwable t) {
            Log.w(TAG, "pdf cover extract failed: " + t);
            return false;
        } finally {
            if (fos != null) try { fos.close(); } catch (Throwable ignored) {}
            if (archive != null) archive.close();
            if (bmp != null && !bmp.isRecycled()) bmp.recycle();
            if (gray != null && !gray.isRecycled()) gray.recycle();
        }
    }

    private static Bitmap decodeFirstPage(ZipFile zip, ZipEntry entry) {
        InputStream in = null;
        try {
            BitmapFactory.Options bounds = new BitmapFactory.Options();
            bounds.inJustDecodeBounds = true;
            in = zip.getInputStream(entry);
            BitmapFactory.decodeStream(in, null, bounds);
            try { in.close(); } catch (Throwable ignored) {}
            in = null;
            int w = bounds.outWidth;
            int h = bounds.outHeight;
            if (w <= 0 || h <= 0) return null;
            int sample = 1;
            int maxDim = Math.max(w, h);
            while (maxDim / sample > 720) sample *= 2;
            BitmapFactory.Options opts = new BitmapFactory.Options();
            opts.inSampleSize = sample;
            opts.inPreferredConfig = Bitmap.Config.ARGB_8888;
            in = zip.getInputStream(entry);
            Bitmap bmp = BitmapFactory.decodeStream(in, null, opts);
            if (bmp != null && MangaPages.isKccRotated(entry.getName())) {
                try {
                    Matrix m = new Matrix();
                    m.postRotate(90f);
                    Bitmap rot = Bitmap.createBitmap(bmp, 0, 0, bmp.getWidth(), bmp.getHeight(), m, true);
                    if (rot != null && rot != bmp) {
                        bmp.recycle();
                        bmp = rot;
                    }
                } catch (Throwable ignored) {}
            }
            return bmp;
        } catch (Throwable t) {
            return null;
        } finally {
            if (in != null) try { in.close(); } catch (Throwable ignored) {}
        }
    }

    private static Bitmap toGrayscale(Bitmap src, int maxDim) {
        if (src == null) return null;
        int w = src.getWidth();
        int h = src.getHeight();
        if (w <= 0 || h <= 0) return null;
        float scale = 1f;
        int largest = Math.max(w, h);
        if (largest > maxDim) scale = (float) maxDim / (float) largest;
        int nw = Math.max(1, Math.round(w * scale));
        int nh = Math.max(1, Math.round(h * scale));
        Bitmap scaled = Bitmap.createScaledBitmap(src, nw, nh, true);
        if (scaled == null) return null;
        int[] px = new int[nw * nh];
        scaled.getPixels(px, 0, nw, 0, 0, nw, nh);
        for (int i = 0; i < px.length; i++) {
            int c = px[i];
            int r = (c >> 16) & 0xFF;
            int g = (c >> 8) & 0xFF;
            int b = c & 0xFF;
            int lum = (r * 77 + g * 150 + b * 29) >> 8;
            // 18% contrast boost around mid gray
            int v = ((lum - 128) * 118) / 100 + 128;
            if (v < 0) v = 0;
            if (v > 255) v = 255;
            px[i] = Color.rgb(v, v, v);
        }
        Bitmap out = Bitmap.createBitmap(nw, nh, Bitmap.Config.ARGB_8888);
        out.setPixels(px, 0, nw, 0, 0, nw, nh);
        return out;
    }

    /** Case-insensitive natural compare so "Vol 2" sorts before "Vol 10". */
    static int naturalCompare(String a, String b) {
        String sa = lower(a);
        String sb = lower(b);
        int i = 0, j = 0;
        while (i < sa.length() && j < sb.length()) {
            char ca = sa.charAt(i);
            char cb = sb.charAt(j);
            if (ca >= '0' && ca <= '9' && cb >= '0' && cb <= '9') {
                int si = i;
                while (i < sa.length() && sa.charAt(i) >= '0' && sa.charAt(i) <= '9') i++;
                int sj = j;
                while (j < sb.length() && sb.charAt(j) >= '0' && sb.charAt(j) <= '9') j++;
                String na = sa.substring(si, i).replaceFirst("^0+(?!$)", "");
                String nb = sb.substring(sj, j).replaceFirst("^0+(?!$)", "");
                if (na.length() != nb.length()) return na.length() - nb.length();
                int cmp = na.compareTo(nb);
                if (cmp != 0) return cmp;
            } else {
                if (ca != cb) return ca - cb;
                i++;
                j++;
            }
        }
        return sa.length() - sb.length();
    }
}
