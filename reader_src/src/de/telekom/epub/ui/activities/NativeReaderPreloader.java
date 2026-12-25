package de.telekom.epub.ui.activities;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.SystemClock;
import android.util.Log;

import de.telekom.epub.business.beans.BeanDeliverable;
import de.telekom.epub.ui.utils.DocumentFontSettings;

import java.io.File;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * Keeps one CREngine engine alive in the process and opens books in the
 * background before the reader activity needs them. This removes the long
 * pause between the instant cover preview and the real reader page.
 */
final class NativeReaderPreloader {
    private static final String TAG = "TOLINO_NATIVE";
    private static final String PREFS = "native_reader_progress";

    private static final int STATE_IDLE = 0;
    private static final int STATE_OPENING = 1;
    private static final int STATE_READY = 2;
    private static final int STATE_ERROR = 3;

    private static final Object LOCK = new Object();
    private static final Object ENGINE_LOCK = new Object();
    static final ExecutorService bg = Executors.newSingleThreadExecutor();

    private static NativeEpubEngine engine;
    private static String key;
    private static int pages;
    private static int state = STATE_IDLE;
    private static boolean busy;
    private static int prePage0 = -1;
    private static int preGamma = 15;
    private static byte[] preRgba;
    private static String lastError;
    private static boolean warmScheduled;

    private NativeReaderPreloader() {}

    static final class Result {
        NativeEpubEngine engine;
        int pages;
        int prePage0 = -1;
        int gamma = 15;
        byte[] preRgba;
        boolean preloaded;
    }

    private static int readGamma(Context app) {
        int v = 15;
        try {
            v = app.getSharedPreferences("native_reader_prefs", Context.MODE_PRIVATE).getInt("contrast_index", 15);
        } catch (Throwable ignored) {}
        if (v < 0) v = 0;
        if (v > 56) v = 56;
        return v;
    }

    private static String makeKey(String path, NativeReaderActivity.Style s) {
        return path + "|" + s.w + "x" + s.h
                + "|" + (s.face == null ? "" : s.face)
                + "|" + s.sizePx + "|" + s.linePercent
                + "|" + s.left + "," + s.top + "," + s.right + "," + s.bottom
                + "|" + (s.align == null ? "" : s.align)
                + "|" + s.hyphOn + ":" + (s.hyphLang == null ? "" : s.hyphLang)
                + "|" + s.indentPct + "|" + s.paraPct + "|" + s.embeddedStyle;
    }

    private static NativeEpubEngine ensureEngine(Context app, int w, int h) {
        synchronized (ENGINE_LOCK) {
            if (engine == null) {
                long t0 = SystemClock.uptimeMillis();
                NativeEpubEngine e = new NativeEpubEngine(app);
                e.init(w, h);
                engine = e;
                Log.i(TAG, "engine ready initMs=" + (SystemClock.uptimeMillis() - t0));
            }
            return engine;
        }
    }

    private static void scheduleWarm(final Context app) {
        synchronized (LOCK) {
            if (engine != null || busy || state != STATE_IDLE || warmScheduled) return;
            warmScheduled = true;
        }
        bg.execute(new Runnable() {
            @Override
            public void run() {
                try {
                    ensureEngine(app, 0, 0);
                } catch (Throwable t) {
                    Log.w(TAG, "warm failed", t);
                } finally {
                    synchronized (LOCK) {
                        warmScheduled = false;
                    }
                }
            }
        });
    }

    /** Called when the launcher comes back. Reopens the last book in the background. */
    static void preloadLast(Context ctx) {
        try {
            if (ctx == null) return;
            final Context app = ctx.getApplicationContext();
            SharedPreferences sp = app.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
            String path = sp.getString("last_path", null);
            if (path == null || path.length() == 0 || !new File(path).exists()) {
                scheduleWarm(app);
                return;
            }
            NativeReaderActivity.Style s = new NativeReaderActivity.Style();
            s.w = sp.getInt("last_w", 0);
            s.h = sp.getInt("last_h", 0);
            s.face = sp.getString("last_face", "Droid Serif");
            s.sizePx = sp.getInt("last_size", 31);
            s.linePercent = sp.getInt("last_line", 100);
            s.left = sp.getInt("last_left", 24);
            s.top = sp.getInt("last_top", 12);
            s.right = sp.getInt("last_right", 24);
            s.bottom = sp.getInt("last_bottom", 12);
            s.align = sp.getString("last_align", "none");
            if (s.w < 200 || s.h < 200) {
                scheduleWarm(app);
                return;
            }
            preload(app, path, s);
        } catch (Throwable t) {
            Log.w(TAG, "preloadLast failed", t);
        }
    }

    /** Called from OpenReaderActivity as soon as a book is tapped. */
    static void preloadForDeliverable(Context ctx, BeanDeliverable d) {
        try {
            if (ctx == null || d == null) return;
            String path = NativeReaderActivity.normalizePath(d.getContentPath());
            if (path == null || !path.toLowerCase().endsWith(".epub")) return;
            File f = new File(path);
            if (!f.exists() || !f.canRead()) return;
            DocumentFontSettings fs = null;
            try {
                if (d.getBookmarkPosition() != null) {
                    fs = DocumentFontSettings.getDeliverableSettings(d);
                }
            } catch (Throwable ignored) {}
            if (fs == null) {
                try { fs = DocumentFontSettings.getDefaultSettings(); } catch (Throwable ignored) {}
            }
            if (fs == null) return;
            final Context app = ctx.getApplicationContext();
            NativeReaderActivity.Style s = NativeReaderActivity.computeStyle(app, fs);
            preload(app, path, s);
        } catch (Throwable t) {
            Log.w(TAG, "preloadForDeliverable failed", t);
        }
    }

    static void preloadForPath(Context ctx, String rawPath) {
        try {
            if (ctx == null) return;
            String path = NativeReaderActivity.normalizePath(rawPath);
            if (path == null || !path.toLowerCase().endsWith(".epub")) return;
            File f = new File(path);
            if (!f.exists() || !f.canRead()) return;
            final Context app = ctx.getApplicationContext();
            DocumentFontSettings fs = DocumentFontSettings.getDefaultSettings();
            NativeReaderActivity.Style s = NativeReaderActivity.computeStyle(app, fs);
            preload(app, path, s);
        } catch (Throwable t) {
            Log.w(TAG, "preloadForPath failed", t);
        }
    }

    private static void preload(final Context app, final String path, final NativeReaderActivity.Style s) {
        final String k = makeKey(path, s);
        synchronized (LOCK) {
            if (busy) return;
            if (state == STATE_OPENING) return;
            if (k.equals(key) && state == STATE_READY) return;
            state = STATE_OPENING;
            key = k;
            pages = 0;
            prePage0 = -1;
            preGamma = 15;
            preRgba = null;
            lastError = null;
        }
        bg.execute(new Runnable() {
            @Override
            public void run() {
                try {
                    long t0 = SystemClock.uptimeMillis();
                    NativeEpubEngine e = ensureEngine(app, s.w, s.h);
                    int gamma = readGamma(app);
                    e.setGamma(gamma);
                    int p = e.openBook(path, s.w, s.h, s.face, s.sizePx, s.linePercent,
                            s.left, s.top, s.right, s.bottom, s.align,
                            s.hyphOn, s.hyphLang, s.indentPct, s.paraPct, s.embeddedStyle);
                    if (p <= 0) throw new RuntimeException("document has no pages");
                    long t1 = SystemClock.uptimeMillis();
                    int saved = 0;
                    try {
                        SharedPreferences sp = app.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
                        saved = sp.getInt(path + ":page", 0);
                    } catch (Throwable ignored) {}
                    if (saved < 0) saved = 0;
                    if (saved >= p) saved = p - 1;
                    byte[] rgba = null;
                    int pre = -1;
                    try {
                        e.setBatteryState(NativeReaderActivity.batteryState(app));
                        rgba = e.renderPage(saved);
                        pre = saved;
                    } catch (Throwable t) {
                        Log.w(TAG, "preload render failed", t);
                    }
                    long t2 = SystemClock.uptimeMillis();
                    synchronized (LOCK) {
                        if (!k.equals(key)) return;
                        pages = p;
                        prePage0 = pre;
                        preGamma = gamma;
                        preRgba = rgba;
                        state = STATE_READY;
                        LOCK.notifyAll();
                    }
                    Log.i(TAG, "preloaded " + path + " pages=" + p
                            + " openMs=" + (t1 - t0) + " renderMs=" + (t2 - t1)
                            + " page=" + (saved + 1) + " perf=" + e.getPerf());
                } catch (Throwable t) {
                    Log.w(TAG, "preload failed " + path, t);
                    synchronized (LOCK) {
                        if (k.equals(key)) {
                            lastError = String.valueOf(t);
                            state = STATE_ERROR;
                            LOCK.notifyAll();
                        }
                    }
                }
            }
        });
    }

    /**
     * Used by NativeReaderActivity's worker thread. Returns the shared engine
     * with the requested book open, reusing a finished preload when possible.
     */
    static Result acquire(Context ctx, String path, NativeReaderActivity.Style s) {
        final Context app = ctx.getApplicationContext();
        final String k = makeKey(path, s);
        synchronized (LOCK) {
            long deadline = SystemClock.uptimeMillis() + 30000;
            while (state == STATE_OPENING) {
                long rem = deadline - SystemClock.uptimeMillis();
                if (rem <= 0) break;
                try {
                    LOCK.wait(rem);
                } catch (InterruptedException ignored) {}
            }
            if (!busy && k.equals(key) && state == STATE_READY && engine != null) {
                busy = true;
                Result r = new Result();
                r.engine = engine;
                r.pages = pages;
                r.prePage0 = prePage0;
                r.gamma = preGamma;
                // Hand the page buffer to the caller and drop the static reference
                // so it does not stay in memory after it is used.
                r.preRgba = preRgba;
                preRgba = null;
                r.preloaded = true;
                Log.i(TAG, "acquire reused preload pages=" + pages + " page=" + (prePage0 + 1));
                return r;
            }
            busy = true;
            state = STATE_OPENING;
            key = k;
            pages = 0;
            prePage0 = -1;
            preRgba = null;
            lastError = null;
        }
        try {
            NativeEpubEngine e = ensureEngine(app, s.w, s.h);
            int gamma = readGamma(app);
            e.setGamma(gamma);
            int p = e.openBook(path, s.w, s.h, s.face, s.sizePx, s.linePercent,
                    s.left, s.top, s.right, s.bottom, s.align,
                    s.hyphOn, s.hyphLang, s.indentPct, s.paraPct, s.embeddedStyle);
            if (p <= 0) throw new RuntimeException("document has no pages");
            synchronized (LOCK) {
                if (k.equals(key)) {
                    pages = p;
                    state = STATE_READY;
                    LOCK.notifyAll();
                }
            }
            Result r = new Result();
            r.engine = e;
            r.pages = p;
            r.prePage0 = -1;
            r.gamma = gamma;
            r.preRgba = null;
            r.preloaded = false;
            return r;
        } catch (Throwable t) {
            synchronized (LOCK) {
                if (k.equals(key)) {
                    lastError = String.valueOf(t);
                    state = STATE_ERROR;
                    LOCK.notifyAll();
                }
            }
            if (t instanceof RuntimeException) throw (RuntimeException) t;
            throw new RuntimeException(t);
        }
    }

    /** Keeps the shared state aligned with the page shown in the reader. */
    static void noteOpenedPage(String path, NativeReaderActivity.Style s, int pageCount, int page0, byte[] rgba) {
        if (path == null || s == null) return;
        synchronized (LOCK) {
            key = makeKey(path, s);
            pages = pageCount;
            prePage0 = page0;
            // Do not keep the page pixel buffer alive; the reader already
            // converted it to a bitmap. A later open re-renders into the
            // shared engine, which is still warm for this book.
            preRgba = null;
            state = STATE_READY;
        }
    }

    static void release() {
        synchronized (LOCK) {
            busy = false;
        }
    }
}
