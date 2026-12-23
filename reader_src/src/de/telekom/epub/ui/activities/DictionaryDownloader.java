package de.telekom.epub.ui.activities;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;

import java.io.BufferedInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.ConnectException;
import java.net.HttpURLConnection;
import java.net.SocketTimeoutException;
import java.net.URL;
import java.net.UnknownHostException;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.zip.GZIPInputStream;

import javax.net.ssl.HttpsURLConnection;

/** Downloads StarDict dictionaries and installs them in /sdcard/Dictionaries. */
final class DictionaryDownloader {
    private static final String TAG = "TOLINO_NATIVE";

    static final class Item {
        final String id;
        final String name;
        final String detail;
        final String url;

        Item(String id, String name, String detail, String url) {
            this.id = id;
            this.name = name;
            this.detail = detail;
            this.url = url;
        }
    }

    interface Listener {
        void onProgress(int percent);
        void onDone(boolean ok, String message);
    }

    private static final String GITLAB = "https://gitlab.com/avsej/dicts-stardict-form-xdxf/raw/d636cc5e8d4a47e22ac7466f4af6d435a8a3f650/";

    static final Item[] ITEMS = {
            new Item("gcide", "English dictionary (GCIDE)", "108,121 words - 15 MB",
                    "http://build.koreader.rocks/download/dict/gcide.tar.gz"),
            new Item("en-en", "English explanatory dictionary", "45,897 words",
                    GITLAB + "002c/stardict-comn_sdict05_eng_eng_main-2.4.2.tar.gz"),
            new Item("en-de", "English-German dictionary", "128,707 words",
                    GITLAB + "002d/stardict-comn_sdict_axm05_English_German-2.4.2.tar.gz"),
            new Item("de-en", "German-English dictionary", "96,803 words",
                    GITLAB + "002c/stardict-comn_sdict05_german-english-2.4.2.tar.gz"),
            new Item("en-es", "English-Spanish dictionary", "22,527 words",
                    GITLAB + "002c/stardict-comn_sdict05_eng-spa-2.4.2.tar.gz"),
            new Item("fr-en", "French-English dictionary", "41,398 words",
                    GITLAB + "002c/stardict-comn_sdict05_french-english-2.4.2.tar.gz"),
            new Item("it-en", "Italian-English dictionary", "12,156 words",
                    GITLAB + "002c/stardict-comn_sdict05_italian-english-2.4.2.tar.gz"),
            new Item("pt-en", "Portuguese-English dictionary", "6,106 words",
                    GITLAB + "002c/stardict-comn_sdict05_portuguese-english-2.4.2.tar.gz"),
            new Item("nl-en", "Dutch-English dictionary", "18,244 words",
                    GITLAB + "002c/stardict-comn_sdict05_dutch-english-2.4.2.tar.gz"),
    };

    private DictionaryDownloader() {}

    static boolean isInstalled(Item item) {
        File dir = DictionaryStore.dictDir();
        String id = item.id;
        File ifo = new File(dir, id + ".ifo");
        File idx = new File(dir, id + ".idx");
        File plain = new File(dir, id + ".dict");
        File dz = new File(dir, id + ".dict.dz");
        return ifo.isFile() && idx.isFile() && (plain.isFile() || dz.isFile());
    }

    static void download(Context ctx, final Item item, final Listener listener) {
        final Context app = ctx.getApplicationContext();
        final Handler h = new Handler(Looper.getMainLooper());
        Thread t = new Thread(new Runnable() {
            @Override public void run() {
                boolean ok = false;
                String message;
                try {
                    File tmp = new File(app.getCacheDir(), "dict-" + item.id + ".tar.gz.part");
                    downloadToFile(item, tmp, new Listener() {
                        @Override public void onProgress(int percent) {
                            final int p = percent;
                            h.post(new Runnable() {
                                @Override public void run() { listener.onProgress(p); }
                            });
                        }
                        @Override public void onDone(boolean done, String msg) {}
                    });
                    List<File> written = new ArrayList<File>();
                    try {
                        installTarGz(item, tmp, written);
                        ok = true;
                        message = "installed";
                        Log.i(TAG, "dictionary downloaded id=" + item.id);
                    } catch (Throwable e) {
                        for (int i = 0; i < written.size(); i++) written.get(i).delete();
                        throw e;
                    } finally {
                        tmp.delete();
                    }
                } catch (Throwable e) {
                    message = friendly(e);
                    Log.w(TAG, "dictionary download failed id=" + item.id + " err=" + e);
                }
                final boolean fok = ok;
                final String fmsg = message;
                h.post(new Runnable() {
                    @Override public void run() { listener.onDone(fok, fmsg); }
                });
            }
        }, "dict-download");
        t.start();
    }

    private static void downloadToFile(Item item, File out, Listener listener) throws IOException {
        String url = item.url;
        HttpURLConnection conn = null;
        for (int hop = 0; hop < 5; hop++) {
            URL u = new URL(url);
            conn = (HttpURLConnection) u.openConnection();
            if (conn instanceof HttpsURLConnection) {
                ((HttpsURLConnection) conn).setSSLSocketFactory(TranslateClient.tls12Factory());
            }
            conn.setInstanceFollowRedirects(false);
            conn.setConnectTimeout(15000);
            conn.setReadTimeout(30000);
            conn.setRequestProperty("User-Agent", "Mozilla/5.0 (Linux; Android 4.4.2)");
            int code = conn.getResponseCode();
            if (code == 301 || code == 302 || code == 303 || code == 307 || code == 308) {
                String loc = conn.getHeaderField("Location");
                try { conn.disconnect(); } catch (Throwable ignored) {}
                conn = null;
                if (loc == null) throw new IOException("Bad redirect");
                url = new URL(u, loc).toString();
                continue;
            }
            if (code != 200) throw new IOException("HTTP " + code);
            break;
        }
        if (conn == null) throw new IOException("Too many redirects");
        InputStream in = null;
        FileOutputStream fos = null;
        try {
            long total = conn.getContentLength();
            in = conn.getInputStream();
            fos = new FileOutputStream(out);
            byte[] buf = new byte[16384];
            long done = 0;
            int lastPct = -2;
            long lastPost = 0;
            int n;
            while ((n = in.read(buf)) > 0) {
                fos.write(buf, 0, n);
                done += n;
                int pct = -1;
                if (total > 0) pct = (int) Math.min(100, done * 100 / total);
                long now = System.currentTimeMillis();
                if (pct != lastPct && (now - lastPost > 300 || pct == 100)) {
                    lastPct = pct;
                    lastPost = now;
                    listener.onProgress(pct);
                }
            }
            fos.flush();
        } finally {
            if (in != null) try { in.close(); } catch (IOException ignored) {}
            if (fos != null) try { fos.close(); } catch (IOException ignored) {}
            if (conn != null) try { conn.disconnect(); } catch (Throwable ignored) {}
        }
    }

    private static void installTarGz(Item item, File archive, List<File> written) throws IOException {
        File dir = DictionaryStore.dictDir();
        if (!dir.isDirectory() && !dir.mkdirs()) throw new IOException("Cannot create " + dir.getAbsolutePath());
        String base = item.id;
        boolean hasIfo = false;
        boolean hasIdx = false;
        boolean hasDictPlain = false;
        boolean hasDictDz = false;
        boolean hasSyn = false;
        GZIPInputStream gz = new GZIPInputStream(new BufferedInputStream(new FileInputStream(archive)));
        try {
            byte[] hdr = new byte[512];
            String longName = null;
            while (readFully(gz, hdr, 0, 512)) {
                boolean zero = true;
                for (int i = 0; i < 512; i++) {
                    if (hdr[i] != 0) { zero = false; break; }
                }
                if (zero) break;
                String name = cstr(hdr, 0, 100);
                String prefix = cstr(hdr, 345, 155);
                long size = parseOctal(hdr, 124, 12);
                char type = (char) (hdr[156] & 0xff);
                if (type == 'L') {
                    byte[] ln = new byte[(int) Math.min(size, 65536)];
                    readFully(gz, ln, 0, ln.length);
                    skipBytes(gz, size - ln.length);
                    skipPadding(gz, size);
                    longName = cstr(ln, 0, ln.length);
                    continue;
                }
                if (type == 'x' || type == 'g' || type == 'K') {
                    skipBytes(gz, size);
                    skipPadding(gz, size);
                    continue;
                }
                boolean isFile = (type == 0 || type == '0');
                String full = longName != null ? longName : (prefix.length() > 0 ? prefix + "/" + name : name);
                longName = null;
                String ext = null;
                String lower = full.toLowerCase(Locale.US);
                if (isFile) {
                    if (lower.endsWith(".dict.dz")) ext = ".dict.dz";
                    else if (lower.endsWith(".ifo")) ext = ".ifo";
                    else if (lower.endsWith(".idx")) ext = ".idx";
                    else if (lower.endsWith(".dict")) ext = ".dict";
                    else if (lower.endsWith(".syn")) ext = ".syn";
                }
                if (ext == null) {
                    skipBytes(gz, size);
                } else {
                    File out = new File(dir, base + ext);
                    copyEntry(gz, out, size);
                    written.add(out);
                    if (".ifo".equals(ext)) hasIfo = true;
                    else if (".idx".equals(ext)) hasIdx = true;
                    else if (".dict".equals(ext)) hasDictPlain = true;
                    else if (".dict.dz".equals(ext)) hasDictDz = true;
                    else if (".syn".equals(ext)) hasSyn = true;
                }
                skipPadding(gz, size);
            }
        } finally {
            try { gz.close(); } catch (IOException ignored) {}
        }
        if (!hasIfo || !hasIdx || !(hasDictPlain || hasDictDz)) {
            throw new IOException("Archive has no StarDict dictionary");
        }
        if (hasDictDz) new File(dir, base + ".dict").delete();
        else new File(dir, base + ".dict.dz").delete();
        if (!hasSyn) new File(dir, base + ".syn").delete();
        DictionaryStore.closeAll();
    }

    private static void copyEntry(InputStream in, File out, long size) throws IOException {
        FileOutputStream fos = new FileOutputStream(out);
        try {
            byte[] buf = new byte[16384];
            long left = size;
            while (left > 0) {
                int want = (int) Math.min(buf.length, left);
                int n = in.read(buf, 0, want);
                if (n <= 0) throw new IOException("Truncated archive");
                fos.write(buf, 0, n);
                left -= n;
            }
            fos.flush();
        } finally {
            try { fos.close(); } catch (IOException ignored) {}
        }
    }

    private static boolean readFully(InputStream in, byte[] buf, int off, int len) throws IOException {
        int got = 0;
        while (got < len) {
            int n = in.read(buf, off + got, len - got);
            if (n <= 0) return got > 0 && got == len;
            got += n;
        }
        return true;
    }

    private static void skipBytes(InputStream in, long count) throws IOException {
        byte[] buf = new byte[8192];
        long left = count;
        while (left > 0) {
            int n = in.read(buf, 0, (int) Math.min(buf.length, left));
            if (n <= 0) return;
            left -= n;
        }
    }

    private static void skipPadding(InputStream in, long size) throws IOException {
        long rem = size % 512;
        if (rem != 0) skipBytes(in, 512 - rem);
    }

    private static String cstr(byte[] buf, int off, int len) {
        int end = off;
        int max = Math.min(buf.length, off + len);
        while (end < max && buf[end] != 0) end++;
        try {
            return new String(buf, off, end - off, "UTF-8");
        } catch (Throwable t) {
            return "";
        }
    }

    private static long parseOctal(byte[] buf, int off, int len) {
        long v = 0;
        int end = Math.min(buf.length, off + len);
        for (int i = off; i < end; i++) {
            int c = buf[i] & 0xff;
            if (c == 0 || c == ' ') {
                if (v != 0 || i > off + 1) break;
                continue;
            }
            if (c < '0' || c > '7') break;
            v = (v << 3) | (c - '0');
        }
        return v;
    }

    private static String friendly(Throwable e) {
        if (e instanceof UnknownHostException || e instanceof ConnectException || e instanceof SocketTimeoutException) {
            return "No internet connection. Turn on Wi-Fi and try again.";
        }
        String m = e.getMessage();
        if (m != null && m.startsWith("HTTP ")) {
            return "Server error (" + m + "). Try again later.";
        }
        return "Error: " + (m != null ? m : e.getClass().getSimpleName());
    }
}
