package de.telekom.epub.ui.manga;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Rect;
import android.util.Log;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.InputStream;
import java.io.RandomAccessFile;
import java.net.URLDecoder;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.Locale;
import java.util.zip.Inflater;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

/**
 * Reads comic image pages from CBZ/ZIP volumes and fixed-layout EPUB volumes
 * and prepares them for the E-Ink screen. Pages are scaled to the screen width
 * only; tall pages keep their full height and are scrolled by the reader.
 */
final class MangaPages {
    private static final String TAG = "TOLINO_MANGA";
    private static final String[] IMG_EXTS = {".jpg", ".jpeg", ".png", ".webp", ".gif", ".bmp"};

    private MangaPages() {}

    static final class Archive {
        final ZipFile zip;
        final String[] entries;
        final String coverEntry;
        final PdfCtx pdfCtx;
        final PdfPage[] pdfPages;
        final PdfPage pdfCover;

        Archive(ZipFile zip, String[] entries, String coverEntry) {
            this.zip = zip;
            this.entries = entries;
            this.coverEntry = coverEntry;
            this.pdfCtx = null;
            this.pdfPages = null;
            this.pdfCover = null;
        }

        Archive(PdfCtx pdfCtx, PdfPage[] pdfPages, PdfPage pdfCover) {
            this.zip = null;
            this.entries = new String[0];
            this.coverEntry = null;
            this.pdfCtx = pdfCtx;
            this.pdfPages = pdfPages;
            this.pdfCover = pdfCover;
        }

        boolean isPdf() {
            return pdfCtx != null;
        }

        int pageCount() {
            return isPdf() ? pdfPages.length : entries.length;
        }

        void close() {
            if (pdfCtx != null) {
                try { pdfCtx.raf.close(); } catch (Throwable ignored) {}
                return;
            }
            try { zip.close(); } catch (Throwable ignored) {}
        }
    }

    /** One PDF page image: byte range of the embedded JPEG and its pixel size. */
    private static final class PdfPage {
        final long dataOff;
        final int dataLen;
        final int width;
        final int height;

        PdfPage(long dataOff, int dataLen, int width, int height) {
            this.dataOff = dataOff;
            this.dataLen = dataLen;
            this.width = width;
            this.height = height;
        }
    }

    private static final class PdfCtx {
        final RandomAccessFile raf;
        final long[] offsets;
        final int root;

        PdfCtx(RandomAccessFile raf, long[] offsets, int root) {
            this.raf = raf;
            this.offsets = offsets;
            this.root = root;
        }
    }

    private static String lower(String s) {
        return s == null ? "" : s.toLowerCase(Locale.US);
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

    /** All image entries of the archive in natural reading order. */
    static ArrayList<String> allImageEntries(ZipFile zip) {
        ArrayList<String> names = new ArrayList<String>();
        if (zip == null) return names;
        Enumeration<? extends ZipEntry> en = zip.entries();
        while (en.hasMoreElements()) {
            ZipEntry e = en.nextElement();
            if (e == null || e.isDirectory()) continue;
            if (isImageEntry(e.getName())) names.add(e.getName());
        }
        Collections.sort(names, new Comparator<String>() {
            @Override
            public int compare(String a, String b) {
                return MangaStore.naturalCompare(a, b);
            }
        });
        return names;
    }

    /** True for pages that KCC stored rotated 90 degrees (wide covers and spreads). */
    static boolean isKccRotated(String name) {
        if (name == null) return false;
        String n = lower(name);
        return n.contains("-kcc-a") || n.contains("-kcc-d");
    }

    private static boolean comicInfoMarksCover(ZipFile zip) {
        try {
            ZipEntry ci = null;
            Enumeration<? extends ZipEntry> en = zip.entries();
            while (en.hasMoreElements()) {
                ZipEntry e = en.nextElement();
                if (e != null && e.getName().equalsIgnoreCase("ComicInfo.xml")) {
                    ci = e;
                    break;
                }
            }
            if (ci == null) return false;
            InputStream in = zip.getInputStream(ci);
            try {
                byte[] buf = new byte[8192];
                int n = in.read(buf);
                if (n <= 0) return false;
                String xml = new String(buf, 0, n, "UTF-8");
                return xml.contains("FrontCover");
            } finally {
                try { in.close(); } catch (Throwable ignored) {}
            }
        } catch (Throwable t) {
            return false;
        }
    }

    /** A leading image that is a cover page (not a story page). */
    static boolean isCoverEntry(ZipFile zip, String name) {
        if (name == null) return false;
        String n = lower(name);
        if (n.contains("cover") || n.contains("folder") || n.contains("front")
                || n.contains("thumb") || n.contains("promo")) {
            return true;
        }
        if (isKccRotated(name)) return true;
        return comicInfoMarksCover(zip);
    }

    /** Reading pages of a CBZ/ZIP: image entries with a leading cover page removed when present. */
    static ArrayList<String> readingEntries(ZipFile zip) {
        ArrayList<String> all = allImageEntries(zip);
        if (all.size() > 1 && isCoverEntry(zip, all.get(0))) {
            all.remove(0);
        }
        return all;
    }

    // ---- EPUB (fixed layout) support ----

    private static final class EpubIndex {
        String cover;
        ArrayList<String> pages = new ArrayList<String>();
    }

    private static String findZipEntry(ZipFile zip, String path) {
        if (path == null || path.length() == 0) return null;
        if (zip.getEntry(path) != null) return path;
        String p = path;
        while (p.startsWith("/")) p = p.substring(1);
        if (zip.getEntry(p) != null) return p;
        Enumeration<? extends ZipEntry> en = zip.entries();
        while (en.hasMoreElements()) {
            ZipEntry e = en.nextElement();
            if (e != null && !e.isDirectory() && e.getName().equalsIgnoreCase(p)) return e.getName();
        }
        return null;
    }

    private static String readEntryText(ZipFile zip, String name, int maxBytes) {
        String actual = findZipEntry(zip, name);
        if (actual == null) return null;
        ZipEntry e = zip.getEntry(actual);
        if (e == null) return null;
        InputStream in = null;
        try {
            in = zip.getInputStream(e);
            ByteArrayOutputStream bos = new ByteArrayOutputStream();
            byte[] buf = new byte[4096];
            int total = 0;
            int n;
            while ((n = in.read(buf)) > 0) {
                int take = Math.min(n, maxBytes - total);
                if (take > 0) bos.write(buf, 0, take);
                total += n;
                if (total >= maxBytes) break;
            }
            return new String(bos.toByteArray(), "UTF-8");
        } catch (Throwable t) {
            return null;
        } finally {
            if (in != null) try { in.close(); } catch (Throwable ignored) {}
        }
    }

    private static String dirOf(String path) {
        int i = path == null ? -1 : path.lastIndexOf('/');
        return i >= 0 ? path.substring(0, i + 1) : "";
    }

    private static String resolvePath(String baseDir, String rel) {
        if (rel == null) return null;
        rel = rel.trim();
        int cut = rel.indexOf('#');
        if (cut >= 0) rel = rel.substring(0, cut);
        cut = rel.indexOf('?');
        if (cut >= 0) rel = rel.substring(0, cut);
        try {
            rel = URLDecoder.decode(rel.replace("+", "%2B"), "UTF-8");
        } catch (Throwable ignored) {}
        String full = rel.startsWith("/") ? rel.substring(1) : baseDir + rel;
        ArrayList<String> parts = new ArrayList<String>();
        String[] seg = full.split("/");
        for (String s : seg) {
            if (s.length() == 0 || s.equals(".")) continue;
            if (s.equals("..")) {
                if (!parts.isEmpty()) parts.remove(parts.size() - 1);
            } else {
                parts.add(s);
            }
        }
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < parts.size(); i++) {
            if (i > 0) sb.append('/');
            sb.append(parts.get(i));
        }
        return sb.toString();
    }

    private static String attr(String tag, String name) {
        if (tag == null || name == null) return null;
        int i = 0;
        while (true) {
            i = tag.indexOf(name, i);
            if (i < 0) return null;
            if (i > 0 && !Character.isWhitespace(tag.charAt(i - 1))) {
                i += name.length();
                continue;
            }
            int j = i + name.length();
            while (j < tag.length() && Character.isWhitespace(tag.charAt(j))) j++;
            if (j >= tag.length() || tag.charAt(j) != '=') {
                i += name.length();
                continue;
            }
            j++;
            while (j < tag.length() && Character.isWhitespace(tag.charAt(j))) j++;
            if (j >= tag.length()) return null;
            char q = tag.charAt(j);
            if (q != '"' && q != '\'') return null;
            int end = tag.indexOf(q, j + 1);
            if (end < 0) return null;
            return tag.substring(j + 1, end);
        }
    }

    private static ArrayList<String> tags(String xml, String tagName) {
        ArrayList<String> out = new ArrayList<String>();
        if (xml == null || tagName == null) return out;
        String open = "<" + tagName;
        int i = 0;
        while ((i = xml.indexOf(open, i)) >= 0) {
            int after = i + open.length();
            if (after < xml.length()) {
                char c = xml.charAt(after);
                if (Character.isLetterOrDigit(c) || c == '-' || c == ':' || c == '_') {
                    i = after;
                    continue;
                }
            }
            int end = xml.indexOf('>', after);
            if (end < 0) break;
            out.add(xml.substring(i, end + 1));
            i = end + 1;
        }
        return out;
    }

    private static String findOpf(ZipFile zip) {
        String container = readEntryText(zip, "META-INF/container.xml", 64 * 1024);
        if (container != null) {
            for (String t : tags(container, "rootfile")) {
                String p = attr(t, "full-path");
                if (p != null && findZipEntry(zip, p) != null) return p;
            }
        }
        Enumeration<? extends ZipEntry> en = zip.entries();
        while (en.hasMoreElements()) {
            ZipEntry e = en.nextElement();
            if (e != null && !e.isDirectory() && lower(e.getName()).endsWith(".opf")) return e.getName();
        }
        return null;
    }

    private static void fallbackEpub(ZipFile zip, EpubIndex idx) {
        ArrayList<String> all = allImageEntries(zip);
        if (all.isEmpty()) return;
        if (all.size() > 1 && isCoverEntry(zip, all.get(0))) {
            idx.cover = all.get(0);
            all.remove(0);
        }
        idx.pages = all;
    }

    private static EpubIndex readEpub(ZipFile zip) {
        EpubIndex idx = new EpubIndex();
        String opfPath = findOpf(zip);
        String opf = opfPath == null ? null : readEntryText(zip, opfPath, 512 * 1024);
        if (opf == null) {
            fallbackEpub(zip, idx);
            return idx;
        }
        String opfDir = dirOf(opfPath);
        HashMap<String, String> manifest = new HashMap<String, String>();
        String cover = null;
        String metaCoverId = null;
        for (String t : tags(opf, "item")) {
            String id = attr(t, "id");
            String href = attr(t, "href");
            if (href == null) continue;
            String path = resolvePath(opfDir, href);
            if (id != null) manifest.put(id, path);
            String props = attr(t, "properties");
            if (props != null && (" " + props + " ").contains(" cover-image ")) cover = path;
        }
        for (String t : tags(opf, "meta")) {
            String name = attr(t, "name");
            if (name != null && name.equalsIgnoreCase("cover")) metaCoverId = attr(t, "content");
        }
        if (cover == null && metaCoverId != null) cover = manifest.get(metaCoverId);
        if (cover != null) cover = findZipEntry(zip, cover);

        for (String r : tags(opf, "itemref")) {
            String idref = attr(r, "idref");
            if (idref == null) continue;
            String pagePath = manifest.get(idref);
            if (pagePath == null) continue;
            String xhtml = readEntryText(zip, pagePath, 256 * 1024);
            if (xhtml == null) continue;
            String img = null;
            ArrayList<String> imgs = tags(xhtml, "img");
            if (!imgs.isEmpty()) img = attr(imgs.get(0), "src");
            if (img == null) {
                ArrayList<String> svgs = tags(xhtml, "image");
                if (!svgs.isEmpty()) {
                    img = attr(svgs.get(0), "xlink:href");
                    if (img == null) img = attr(svgs.get(0), "href");
                }
            }
            if (img == null) continue;
            String resolved = resolvePath(dirOf(pagePath), img);
            String actual = findZipEntry(zip, resolved);
            if (actual == null) continue;
            if (cover != null && actual.equalsIgnoreCase(cover)) continue;
            if (!idx.pages.contains(actual)) idx.pages.add(actual);
        }
        if (idx.pages.isEmpty()) {
            fallbackEpub(zip, idx);
        } else {
            idx.cover = cover;
        }
        return idx;
    }

    // ---- PDF support (embedded JPEG page images) ----

    private static byte[] pdfReadRaw(RandomAccessFile raf, long off, int len) throws Exception {
        byte[] buf = new byte[len];
        synchronized (raf) {
            raf.seek(off);
            raf.readFully(buf);
        }
        return buf;
    }

    private static byte[] pdfRead(PdfCtx ctx, long off, int len) throws Exception {
        return pdfReadRaw(ctx.raf, off, len);
    }

    private static boolean isPdfNameChar(char c) {
        return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z')
                || (c >= '0' && c <= '9') || c == '_' || c == '-' || c == '.' || c == '+' || c == '*';
    }

    private static int pdfRefAt(String s, int i) {
        int n = s.length();
        while (i < n && Character.isWhitespace(s.charAt(i))) i++;
        int a = i;
        while (i < n && s.charAt(i) >= '0' && s.charAt(i) <= '9') i++;
        if (i == a) return -1;
        int num;
        try { num = Integer.parseInt(s.substring(a, i)); } catch (NumberFormatException e) { return -1; }
        int j = i;
        while (j < n && Character.isWhitespace(s.charAt(j))) j++;
        int g = j;
        while (j < n && s.charAt(j) >= '0' && s.charAt(j) <= '9') j++;
        int k = j;
        while (k < n && Character.isWhitespace(s.charAt(k))) k++;
        if (j > g && k < n && s.charAt(k) == 'R') return num;
        return -1;
    }

    private static ArrayList<Integer> pdfArrayRefs(String arr) {
        ArrayList<Integer> refs = new ArrayList<Integer>();
        if (arr == null) return refs;
        int i = 0;
        int n = arr.length();
        while (i < n) {
            char c = arr.charAt(i);
            if (c >= '0' && c <= '9') {
                int s = i;
                while (i < n && arr.charAt(i) >= '0' && arr.charAt(i) <= '9') i++;
                int num;
                try { num = Integer.parseInt(arr.substring(s, i)); } catch (NumberFormatException e) { continue; }
                int j = i;
                while (j < n && Character.isWhitespace(arr.charAt(j))) j++;
                int g = j;
                while (j < n && arr.charAt(j) >= '0' && arr.charAt(j) <= '9') j++;
                int k = j;
                while (k < n && Character.isWhitespace(arr.charAt(k))) k++;
                if (j > g && k < n && arr.charAt(k) == 'R') {
                    refs.add(Integer.valueOf(num));
                    i = k + 1;
                }
            } else {
                i++;
            }
        }
        return refs;
    }

    private static boolean pdfIsType(String dict, String type) {
        if (dict == null) return false;
        int i = dict.indexOf("/Type");
        if (i < 0) return false;
        i += 5;
        while (i < dict.length() && Character.isWhitespace(dict.charAt(i))) i++;
        String t = "/" + type;
        if (!dict.startsWith(t, i)) return false;
        int end = i + t.length();
        return end >= dict.length() || !isPdfNameChar(dict.charAt(end));
    }

    private static String pdfObjDict(PdfCtx ctx, int num) throws Exception {
        if (num < 0 || num >= ctx.offsets.length || ctx.offsets[num] < 0) return null;
        long off = ctx.offsets[num];
        long len = ctx.raf.length();
        if (off < 0 || off >= len) return null;
        int n = (int) Math.min(8192L, len - off);
        String s = new String(pdfRead(ctx, off, n), "ISO-8859-1");
        int e = s.indexOf("endobj");
        int st = s.indexOf("stream");
        int cut = -1;
        if (e >= 0) cut = e;
        if (st >= 0 && (cut < 0 || st < cut)) cut = st;
        if (cut >= 0) s = s.substring(0, cut);
        return s;
    }

    private static int pdfIntValue(PdfCtx ctx, String dict, String key) throws Exception {
        if (dict == null) return -1;
        int i = dict.indexOf(key);
        if (i < 0) return -1;
        i += key.length();
        while (i < dict.length() && Character.isWhitespace(dict.charAt(i))) i++;
        int s = i;
        while (i < dict.length() && dict.charAt(i) >= '0' && dict.charAt(i) <= '9') i++;
        if (i == s) return -1;
        int val;
        try { val = Integer.parseInt(dict.substring(s, i)); } catch (NumberFormatException e) { return -1; }
        int j = i;
        while (j < dict.length() && Character.isWhitespace(dict.charAt(j))) j++;
        if (j < dict.length() && dict.startsWith("0 R", j)) {
            String target = pdfObjDict(ctx, val);
            if (target == null) return -1;
            int p = target.indexOf("obj");
            if (p < 0) return -1;
            p += 3;
            while (p < target.length() && Character.isWhitespace(target.charAt(p))) p++;
            int q = p;
            while (q < target.length() && target.charAt(q) >= '0' && target.charAt(q) <= '9') q++;
            if (q == p) return -1;
            try { return Integer.parseInt(target.substring(p, q)); } catch (NumberFormatException e) { return -1; }
        }
        return val;
    }

    private static byte[] pdfInflate(byte[] src) {
        if (src == null) return null;
        Inflater inf = new Inflater();
        try {
            inf.setInput(src);
            ByteArrayOutputStream bos = new ByteArrayOutputStream(Math.max(256, src.length * 2));
            byte[] buf = new byte[4096];
            while (!inf.finished()) {
                int k = inf.inflate(buf);
                if (k <= 0) {
                    if (inf.needsInput() || inf.needsDictionary()) break;
                    break;
                }
                bos.write(buf, 0, k);
            }
            return bos.toByteArray();
        } catch (Throwable t) {
            return null;
        } finally {
            inf.end();
        }
    }

    private static PdfCtx pdfOpenCtx(RandomAccessFile raf, long len) throws Exception {
        int tailLen = (int) Math.min(len, 4096L);
        String tail = new String(pdfReadRaw(raf, len - tailLen, tailLen), "ISO-8859-1");
        int sx = tail.lastIndexOf("startxref");
        if (sx < 0) return null;
        int i = sx + 9;
        while (i < tail.length() && Character.isWhitespace(tail.charAt(i))) i++;
        int j = i;
        while (j < tail.length() && tail.charAt(j) >= '0' && tail.charAt(j) <= '9') j++;
        if (j == i) return null;
        long xrefOff = Long.parseLong(tail.substring(i, j));
        if (xrefOff < 0 || xrefOff >= len) return null;
        int chunkLen = (int) Math.min(len - xrefOff, 1024L * 1024L);
        String x = new String(pdfReadRaw(raf, xrefOff, chunkLen), "ISO-8859-1");
        int xr = x.indexOf("xref");
        if (xr < 0) return null;
        if (xr > 0) x = x.substring(xr);
        String[] lines = x.split("\\r\\n|\\n|\\r");
        HashMap<Integer, Long> map = new HashMap<Integer, Long>();
        int idx = 1;
        while (idx < lines.length) {
            String line = lines[idx].trim();
            idx++;
            if (line.length() == 0 || line.startsWith("trailer")) continue;
            String[] parts = line.split("\\s+");
            if (parts.length != 2) continue;
            int first, count;
            try {
                first = Integer.parseInt(parts[0]);
                count = Integer.parseInt(parts[1]);
            } catch (NumberFormatException e) {
                continue;
            }
            for (int n = 0; n < count && idx < lines.length; n++, idx++) {
                String ent = lines[idx].trim();
                if (ent.length() < 18 || ent.charAt(ent.length() - 1) != 'n') continue;
                int sp = ent.indexOf(' ');
                if (sp <= 0) continue;
                try {
                    long off = Long.parseLong(ent.substring(0, sp));
                    map.put(Integer.valueOf(first + n), Long.valueOf(off));
                } catch (NumberFormatException ignored) {}
            }
        }
        if (map.isEmpty()) return null;
        int size = 0;
        for (Integer k : map.keySet()) {
            if (k.intValue() + 1 > size) size = k.intValue() + 1;
        }
        long[] offsets = new long[size];
        for (int k = 0; k < size; k++) offsets[k] = -1;
        for (java.util.Map.Entry<Integer, Long> e : map.entrySet()) {
            int k = e.getKey().intValue();
            if (k >= 0 && k < size) offsets[k] = e.getValue().longValue();
        }
        int root = -1;
        int tr = x.indexOf("trailer");
        if (tr >= 0) {
            int r = x.indexOf("/Root", tr);
            if (r >= 0) root = pdfRefAt(x, r + 5);
        }
        return new PdfCtx(raf, offsets, root);
    }

    /** Opens an image PDF and lists its embedded JPEG pages. */
    private static Archive openPdf(File file) {
        RandomAccessFile raf = null;
        try {
            raf = new RandomAccessFile(file, "r");
            long len = raf.length();
            if (len <= 0) {
                raf.close();
                return null;
            }
            PdfCtx ctx = pdfOpenCtx(raf, len);
            if (ctx == null) {
                raf.close();
                return null;
            }
            int catalog = ctx.root;
            if (catalog < 0 || catalog >= ctx.offsets.length || ctx.offsets[catalog] < 0) {
                catalog = -1;
                for (int k = 0; k < ctx.offsets.length; k++) {
                    if (ctx.offsets[k] < 0) continue;
                    String dd = pdfObjDict(ctx, k);
                    if (dd != null && pdfIsType(dd, "Catalog")) {
                        catalog = k;
                        break;
                    }
                }
            }
            if (catalog < 0) {
                raf.close();
                return null;
            }
            String cat = pdfObjDict(ctx, catalog);
            int pi = cat == null ? -1 : cat.indexOf("/Pages");
            if (pi < 0) {
                raf.close();
                return null;
            }
            int pagesRef = pdfRefAt(cat, pi + 6);
            if (pagesRef < 0) {
                raf.close();
                return null;
            }
            ArrayList<Integer> pageObjs = new ArrayList<Integer>();
            pdfCollectPages(ctx, pagesRef, pageObjs, 0);
            ArrayList<PdfPage> imgs = new ArrayList<PdfPage>();
            for (int k = 0; k < pageObjs.size(); k++) {
                PdfPage pg = pdfPageImage(ctx, pageObjs.get(k).intValue());
                if (pg != null) imgs.add(pg);
            }
            if (imgs.isEmpty()) {
                raf.close();
                return null;
            }
            // Leading landscape images are the cover (wide cover pages).
            PdfPage cover = null;
            int start = 0;
            while (start < imgs.size() - 1 && imgs.get(start).width > imgs.get(start).height) {
                if (cover == null) cover = imgs.get(start);
                start++;
            }
            if (start > 0) imgs = new ArrayList<PdfPage>(imgs.subList(start, imgs.size()));
            if (imgs.isEmpty()) {
                raf.close();
                return null;
            }
            return new Archive(ctx, imgs.toArray(new PdfPage[imgs.size()]), cover);
        } catch (Throwable t) {
            Log.w(TAG, "open pdf failed: " + t);
            if (raf != null) try { raf.close(); } catch (Throwable ignored) {}
            return null;
        }
    }

    private static void pdfCollectPages(PdfCtx ctx, int num, ArrayList<Integer> out, int depth) throws Exception {
        if (num < 0 || depth > 32) return;
        String d = pdfObjDict(ctx, num);
        if (d == null) return;
        if (pdfIsType(d, "Pages")) {
            String arr = null;
            int i = d.indexOf("/Kids");
            if (i >= 0) {
                int p = i + 5;
                while (p < d.length() && Character.isWhitespace(d.charAt(p))) p++;
                if (p < d.length() && d.charAt(p) == '[') {
                    int e = d.indexOf(']', p);
                    arr = e < 0 ? d.substring(p) : d.substring(p, e);
                } else {
                    int kref = pdfRefAt(d, p);
                    String kd = kref >= 0 ? pdfObjDict(ctx, kref) : null;
                    if (kd != null) {
                        int a = kd.indexOf('[');
                        int e = a < 0 ? -1 : kd.indexOf(']', a + 1);
                        if (a >= 0) arr = e < 0 ? kd.substring(a) : kd.substring(a, e);
                    }
                }
            }
            if (arr != null) {
                ArrayList<Integer> kids = pdfArrayRefs(arr);
                for (int k = 0; k < kids.size(); k++) {
                    pdfCollectPages(ctx, kids.get(k).intValue(), out, depth + 1);
                }
            }
            return;
        }
        if (pdfIsType(d, "Page")) out.add(Integer.valueOf(num));
    }

    private static HashMap<String, Integer> pdfXObjects(PdfCtx ctx, String dict) throws Exception {
        HashMap<String, Integer> map = new HashMap<String, Integer>();
        if (dict == null) return map;
        int i = dict.indexOf("/XObject");
        if (i < 0) return map;
        i += 8;
        while (i < dict.length() && Character.isWhitespace(dict.charAt(i))) i++;
        String sub = null;
        if (dict.startsWith("<<", i)) {
            int end = dict.indexOf(">>", i + 2);
            sub = end < 0 ? dict.substring(i + 2) : dict.substring(i + 2, end);
        } else {
            int ref = pdfRefAt(dict, i);
            if (ref >= 0) {
                String rd = pdfObjDict(ctx, ref);
                int a = rd == null ? -1 : rd.indexOf("<<");
                if (a >= 0) {
                    int b = rd.indexOf(">>", a + 2);
                    sub = b < 0 ? rd.substring(a + 2) : rd.substring(a + 2, b);
                }
            }
        }
        if (sub == null) return map;
        int p = 0;
        while ((p = sub.indexOf('/', p)) >= 0) {
            int q = p + 1;
            while (q < sub.length() && isPdfNameChar(sub.charAt(q))) q++;
            String name = sub.substring(p + 1, q);
            int ref = pdfRefAt(sub, q);
            if (name.length() > 0 && ref >= 0) map.put(name, Integer.valueOf(ref));
            p = q > p ? q : p + 1;
        }
        return map;
    }

    private static byte[] pdfStream(PdfCtx ctx, int num) throws Exception {
        if (num < 0 || num >= ctx.offsets.length || ctx.offsets[num] < 0) return null;
        long off = ctx.offsets[num];
        long len = ctx.raf.length();
        if (off < 0 || off >= len) return null;
        int n = (int) Math.min(4096L, len - off);
        byte[] head = pdfRead(ctx, off, n);
        String hs = new String(head, "ISO-8859-1");
        int si = hs.indexOf("stream");
        if (si < 0) return null;
        String hstr = hs.substring(0, si);
        int p = si + 6;
        if (p < n && head[p] == '\r') p++;
        if (p < n && head[p] == '\n') p++;
        int dataLen = pdfIntValue(ctx, hstr, "/Length");
        if (dataLen <= 0 || off + p + dataLen > len) return null;
        byte[] raw = pdfRead(ctx, off + p, dataLen);
        if (hstr.contains("/FlateDecode")) return pdfInflate(raw);
        return raw;
    }

    private static ArrayList<String> pdfDoNames(byte[] content) {
        ArrayList<String> out = new ArrayList<String>();
        if (content == null) return out;
        String s = new String(content, java.nio.charset.Charset.forName("ISO-8859-1"));
        int i = 0;
        while (i < s.length()) {
            int sl = s.indexOf('/', i);
            if (sl < 0) break;
            int p = sl + 1;
            while (p < s.length() && isPdfNameChar(s.charAt(p))) p++;
            if (p == sl + 1) {
                i = sl + 1;
                continue;
            }
            String name = s.substring(sl + 1, p);
            int q = p;
            while (q < s.length() && Character.isWhitespace(s.charAt(q))) q++;
            if (q > p && s.startsWith("Do", q)) {
                int after = q + 2;
                if (after >= s.length() || !isPdfNameChar(s.charAt(after))) out.add(name);
            }
            i = p;
        }
        return out;
    }

    private static PdfPage pdfImagePage(PdfCtx ctx, int ref) throws Exception {
        if (ref < 0 || ref >= ctx.offsets.length || ctx.offsets[ref] < 0) return null;
        long off = ctx.offsets[ref];
        long len = ctx.raf.length();
        if (off < 0 || off >= len) return null;
        int n = (int) Math.min(4096L, len - off);
        byte[] head = pdfRead(ctx, off, n);
        String hs = new String(head, "ISO-8859-1");
        int si = hs.indexOf("stream");
        if (si < 0) return null;
        String dict = hs.substring(0, si);
        if (!dict.contains("/Image")) return null;
        if (!dict.contains("/DCTDecode")) return null;
        int w = pdfIntValue(ctx, dict, "/Width");
        int h = pdfIntValue(ctx, dict, "/Height");
        int dataLen = pdfIntValue(ctx, dict, "/Length");
        if (w <= 0 || h <= 0 || dataLen <= 0) return null;
        int p = si + 6;
        if (p < n && head[p] == '\r') p++;
        if (p < n && head[p] == '\n') p++;
        long dataOff = off + p;
        if (dataOff + dataLen > len) return null;
        return new PdfPage(dataOff, dataLen, w, h);
    }

    private static PdfPage pdfPageImage(PdfCtx ctx, int pageNum) throws Exception {
        String d = pdfObjDict(ctx, pageNum);
        if (d == null) return null;
        HashMap<String, Integer> xo = pdfXObjects(ctx, d);
        if (xo.isEmpty()) return null;
        ArrayList<Integer> refs = new ArrayList<Integer>();
        int ci = d.indexOf("/Contents");
        if (ci >= 0) {
            int p = ci + 9;
            while (p < d.length() && Character.isWhitespace(d.charAt(p))) p++;
            ArrayList<Integer> contentRefs = new ArrayList<Integer>();
            if (p < d.length() && d.charAt(p) == '[') {
                int e = d.indexOf(']', p);
                contentRefs = pdfArrayRefs(e < 0 ? d.substring(p) : d.substring(p, e));
            } else {
                int ref = pdfRefAt(d, p);
                if (ref >= 0) contentRefs.add(Integer.valueOf(ref));
            }
            for (int k = 0; k < contentRefs.size(); k++) {
                byte[] content = pdfStream(ctx, contentRefs.get(k).intValue());
                ArrayList<String> names = pdfDoNames(content);
                for (int m = 0; m < names.size(); m++) {
                    Integer ref = xo.get(names.get(m));
                    if (ref != null && !refs.contains(ref)) refs.add(ref);
                }
            }
        }
        if (refs.isEmpty()) refs.addAll(xo.values());
        for (int k = 0; k < refs.size(); k++) {
            PdfPage pg = pdfImagePage(ctx, refs.get(k).intValue());
            if (pg != null) return pg;
        }
        return null;
    }

    /** Opens a CBZ/ZIP/EPUB archive or a PDF and lists reading pages. Returns null on error. */
    static Archive open(File file) {
        if (file == null || !file.isFile()) return null;
        if (lower(file.getName()).endsWith(".pdf")) return openPdf(file);
        ZipFile zip = null;
        try {
            zip = new ZipFile(file);
            boolean epub = lower(file.getName()).endsWith(".epub");
            ArrayList<String> names;
            String cover;
            if (epub) {
                EpubIndex idx = readEpub(zip);
                names = idx.pages;
                cover = idx.cover;
            } else {
                ArrayList<String> all = allImageEntries(zip);
                cover = (all.size() > 1 && isCoverEntry(zip, all.get(0))) ? all.get(0) : null;
                names = all;
                if (cover != null) names.remove(0);
            }
            if (names.isEmpty()) {
                zip.close();
                return null;
            }
            return new Archive(zip, names.toArray(new String[names.size()]), cover);
        } catch (Throwable t) {
            Log.w(TAG, "open archive failed: " + t);
            if (zip != null) try { zip.close(); } catch (Throwable ignored) {}
            return null;
        }
    }

    private static Bitmap rotateCw(Bitmap src) {
        if (src == null) return null;
        try {
            Matrix m = new Matrix();
            m.postRotate(90f);
            Bitmap rot = Bitmap.createBitmap(src, 0, 0, src.getWidth(), src.getHeight(), m, true);
            if (rot != null && rot != src) {
                src.recycle();
                return rot;
            }
            return rot != null ? rot : src;
        } catch (Throwable t) {
            Log.w(TAG, "rotate failed: " + t);
            return src;
        }
    }

    /**
     * Decodes one page and scales it to fit the screen width only. The height
     * keeps the page aspect ratio and can be much taller than the screen (for
     * example 1440x10000 webtoon strips), so the reader scrolls the page
     * vertically instead of shrinking or distorting it. The page is converted
     * to grayscale with the same contrast boost as the shelf covers.
     */
    static Bitmap loadPage(Archive archive, int page, int targetW) {
        if (archive == null || targetW <= 0) return null;
        if (archive.isPdf()) {
            if (page < 0 || archive.pdfPages == null || page >= archive.pdfPages.length) return null;
            return loadPdfBitmap(archive, archive.pdfPages[page], targetW);
        }
        if (page < 0 || page >= archive.entries.length) return null;
        ZipEntry entry = archive.zip.getEntry(archive.entries[page]);
        if (entry == null) return null;
        InputStream in = null;
        try {
            BitmapFactory.Options bounds = new BitmapFactory.Options();
            bounds.inJustDecodeBounds = true;
            in = archive.zip.getInputStream(entry);
            BitmapFactory.decodeStream(in, null, bounds);
            try { in.close(); } catch (Throwable ignored) {}
            in = null;
            int w = bounds.outWidth;
            int h = bounds.outHeight;
            if (w <= 0 || h <= 0) return null;
            // Choose the sample size from the page width so the decoded image
            // is never narrower than the screen width.
            int sample = 1;
            int minWidth = Math.max(1, (int) (targetW * 0.95f));
            while (sample < 8 && w / (sample * 2) >= minWidth) sample *= 2;
            BitmapFactory.Options opts = new BitmapFactory.Options();
            opts.inSampleSize = sample;
            opts.inPreferredConfig = Bitmap.Config.RGB_565;
            in = archive.zip.getInputStream(entry);
            Bitmap src = BitmapFactory.decodeStream(in, null, opts);
            if (src == null) return null;
            if (isKccRotated(entry.getName())) {
                src = rotateCw(src);
                if (src == null) return null;
            }
            int sw = src.getWidth();
            int sh = src.getHeight();
            if (sw <= 0 || sh <= 0) {
                src.recycle();
                return null;
            }
            float scale = (float) targetW / sw;
            int dw = targetW;
            int dh = Math.max(1, Math.round(sh * scale));
            // Tall pages use 16-bit pixels to keep memory low on the E-Ink device.
            Bitmap.Config outConfig = dh > 2048 ? Bitmap.Config.RGB_565 : Bitmap.Config.ARGB_8888;
            Bitmap out = Bitmap.createBitmap(dw, dh, outConfig);
            Canvas canvas = new Canvas(out);
            canvas.drawColor(Color.WHITE);
            Paint paint = new Paint(Paint.FILTER_BITMAP_FLAG | Paint.DITHER_FLAG);
            canvas.drawBitmap(src, null, new Rect(0, 0, dw, dh), paint);
            src.recycle();
            toGrayscale(out);
            return out;
        } catch (Throwable t) {
            Log.w(TAG, "page decode failed: " + t);
            return null;
        } finally {
            if (in != null) try { in.close(); } catch (Throwable ignored) {}
        }
    }

    /** Cover bitmap of a volume: PDF cover page or the first archive page. */
    static Bitmap loadCover(Archive archive, int targetW) {
        if (archive == null || targetW <= 0) return null;
        if (archive.isPdf()) {
            PdfPage p = archive.pdfCover;
            if (p == null && archive.pdfPages != null && archive.pdfPages.length > 0) p = archive.pdfPages[0];
            return loadPdfBitmap(archive, p, targetW);
        }
        return loadPage(archive, 0, targetW);
    }

    /**
     * Decodes one embedded PDF page image and scales it to the screen width
     * only, keeping the image aspect ratio (tall webtoon pages stay tall).
     */
    private static Bitmap loadPdfBitmap(Archive archive, PdfPage p, int targetW) {
        if (archive == null || p == null || targetW <= 0) return null;
        if (p.dataLen <= 0 || p.dataLen > 40 * 1024 * 1024) return null;
        try {
            byte[] data = pdfRead(archive.pdfCtx, p.dataOff, p.dataLen);
            int w = p.width;
            int sample = 1;
            int minWidth = Math.max(1, (int) (targetW * 0.95f));
            while (sample < 8 && w / (sample * 2) >= minWidth) sample *= 2;
            BitmapFactory.Options opts = new BitmapFactory.Options();
            opts.inSampleSize = sample;
            opts.inPreferredConfig = Bitmap.Config.RGB_565;
            Bitmap src = BitmapFactory.decodeByteArray(data, 0, data.length, opts);
            if (src == null) return null;
            int sw = src.getWidth();
            int sh = src.getHeight();
            if (sw <= 0 || sh <= 0) {
                src.recycle();
                return null;
            }
            float scale = (float) targetW / sw;
            int dw = targetW;
            int dh = Math.max(1, Math.round(sh * scale));
            Bitmap.Config outConfig = dh > 2048 ? Bitmap.Config.RGB_565 : Bitmap.Config.ARGB_8888;
            Bitmap out = Bitmap.createBitmap(dw, dh, outConfig);
            Canvas canvas = new Canvas(out);
            canvas.drawColor(Color.WHITE);
            Paint paint = new Paint(Paint.FILTER_BITMAP_FLAG | Paint.DITHER_FLAG);
            canvas.drawBitmap(src, null, new Rect(0, 0, dw, dh), paint);
            src.recycle();
            toGrayscale(out);
            return out;
        } catch (Throwable t) {
            Log.w(TAG, "pdf page decode failed: " + t);
            return null;
        }
    }

    /** Grayscale + contrast pass, done in bands so tall pages do not need a full int[] copy. */
    private static void toGrayscale(Bitmap bmp) {
        int w = bmp.getWidth();
        int h = bmp.getHeight();
        if (w <= 0 || h <= 0) return;
        final int rows = 128;
        int[] px = new int[w * Math.min(rows, h)];
        for (int y = 0; y < h; y += rows) {
            int bh = Math.min(rows, h - y);
            int n = w * bh;
            if (px.length < n) px = new int[n];
            bmp.getPixels(px, 0, w, 0, y, w, bh);
            for (int i = 0; i < n; i++) {
                int c = px[i];
                int r = (c >> 16) & 0xFF;
                int g = (c >> 8) & 0xFF;
                int b = c & 0xFF;
                int lum = (r * 77 + g * 150 + b * 29) >> 8;
                int v = ((lum - 128) * 118) / 100 + 128;
                if (v < 0) v = 0;
                if (v > 255) v = 255;
                px[i] = 0xFF000000 | (v << 16) | (v << 8) | v;
            }
            bmp.setPixels(px, 0, w, 0, y, w, bh);
        }
    }
}
