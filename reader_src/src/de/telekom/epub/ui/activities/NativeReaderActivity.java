package de.telekom.epub.ui.activities;

import android.app.Dialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.ContentValues;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.net.Uri;
import android.os.BatteryManager;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.util.Log;
import android.util.LruCache;
import android.util.TypedValue;
import android.view.Display;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.CompoundButton;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;

import de.telekom.epub.business.beans.BeanDeliverable;
import de.telekom.epub.business.beans.BeanTocEntry;
import de.telekom.epub.persistence.db.DbHelper;
import de.telekom.epub.ui.types.FontSizeCategory;
import de.telekom.epub.ui.types.FontType;
import de.telekom.epub.ui.types.FrameSizeType;
import de.telekom.epub.ui.types.LineHeightMultiplier;
import de.telekom.epub.ui.types.TextAlignType;
import de.telekom.epub.ui.utils.DocumentFontSettings;
import de.telekom.epub.ui.utils.SleepscreenUtil;
import de.telekom.epub.ui.views.TelekomRadioButton;
import de.telekom.epub.ui.views.TelekomSwitchButton;

import java.io.File;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * Native reader screen. Keeps the existing ReaderChrome UI and renders EPUB
 * pages with KOReader's CREngine engine instead of the Readium WebView.
 */
public class NativeReaderActivity extends ReadiumViewerActivity {
    private static final String TAG = "TOLINO_NATIVE";
    private static final String PREFS = "native_reader_progress";
    private static final String READER_PREFS = "native_reader_prefs";
    private static final int LONG_PRESS_MS = 450;
    private static final int HANDLE_HIT_RADIUS = 34;

    private final Handler main = new Handler(Looper.getMainLooper());
    private static final int FONTS_PER_PAGE = 20;
    private Typeface fontLabelTypeface;
    private int fontPage1Height;
    private boolean hyphOn = true;
    private String hyphLang = "en-US";
    private int firstIndentPct = 0;
    private int paraSpacingPct = 0;
    private boolean embeddedStyleOn = true;
    private TelekomSwitchButton hyphSwitch;
    private TelekomSwitchButton embeddedSwitch;
    private TextView hyphLangValue;
    private List<UserFonts.Entry> fontDialogUserFonts;
    private String[] fontDialogStockNames;
    private View.OnClickListener fontDialogClickListener;
    private final View[] indentOptions = new View[3];
    private final View[] paraOptions = new View[3];
    private boolean typographyUpdating;
    private static final String[] HYPH_LANG_IDS = {"en-US", "en-GB", "de"};
    private static final String[] HYPH_LANG_LABELS = {"English (US)", "English (UK)", "Deutsch"};
    private static final int[] INDENT_STEPS = {100, 150, 200};
    private static final int[] PARA_STEPS = {40, 80, 120};
    private int fontPageIndex;
    private String[] fontDialogNames;
    private List fontDialogMoreButtons;
    private ArrayList<TelekomRadioButton> fontDialogButtons;
    private LinearLayout fontDialogGrid;
    private TextView fontDialogPageLabel;
    private ViewGroup fontDialogSwitcher;
    private View fontDialogPage2;
    private final ExecutorService worker = Executors.newSingleThreadExecutor();
    private final LruCache<Integer, Bitmap> pageCache = new LruCache<Integer, Bitmap>(3) {
        @Override
        protected int sizeOf(Integer key, Bitmap value) {
            return 1;
        }

        @Override
        protected void entryRemoved(boolean evicted, Integer key, Bitmap oldValue, Bitmap newValue) {
            // Recycle pages that leave the cache so old renders do not pile up.
            // Keep the shared cover bitmap, it is reused by getCoverBitmap().
            if (oldValue != null && oldValue != newValue && oldValue != coverBitmap
                    && !oldValue.isRecycled()) {
                try { oldValue.recycle(); } catch (Throwable ignored) {}
            }
        }
    };

    private NativeReaderView pageView;
    private NativeEpubEngine engine;
    private String bookPath;
    private int renderW;
    private int renderH;
    private Bitmap coverBitmap;
    private int coverW;
    private int coverH;
    private int pageCount;
    private int currentPage0;
    private boolean opened;
    private boolean destroyed;
    private int requestGen;
    private volatile List<BeanTocEntry> tocList = new ArrayList<BeanTocEntry>();
    private FrameLayout webviewBox;
    private View loadingOverlay;
    private TextView loadingText;
    private Style activeStyle;

    // ---- Customization (dark mode, contrast, e-ink refresh) ----
    private volatile boolean darkMode;
    private volatile int contrastIndex = 15;
    private int refreshEveryPages = 6;
    private boolean refreshEnabled = true;
    private boolean refreshOnChapter;
    private boolean refreshBlackFlash = true;
    private int pageTurnsSinceRefresh;
    private int lastChapterIndex = -1;
    private boolean customizeUpdating;
    private boolean customizeShowListenerSet;
    private TelekomSwitchButton darkSwitch;
    private TelekomSwitchButton refreshEnabledSwitch;
    private TelekomSwitchButton chapterRefreshSwitch;
    private TelekomSwitchButton blackFlashSwitch;
    private SeekBar contrastBar;
    private SeekBar pagesBar;
    private TextView pagesValue;
    private TextView stockLabelTemplate;
    private boolean dictDownloadBusy;

    private float downX;
    private float downY;

    // ---- Text selection UI ----
    private Runnable longPressRunnable;
    private boolean longPressFired;
    private boolean selecting;
    private String selectionText = "";
    private final List<int[]> selectionBoxes = new ArrayList<int[]>();
    private int dragMode;
    private int dragAnchorX;
    private int dragAnchorY;
    private int lastDragX = -1;
    private int lastDragY = -1;
    private int selectionGen;
    private LinearLayout selectionBar;

    // ---- Popup panel (dictionary, translation, dictionary settings) ----
    private FrameLayout popupLayer;
    private LinearLayout popupPanel;
    private TextView popupTitleView;
    private TextView popupBodyView;
    private ScrollView popupScroll;
    private int popupSession;
    private TextView popupLangEn;
    private TextView popupLangDe;

    // Immutable snapshot of the current font settings.
    static final class Style {
        String face;
        int sizePx;
        int linePercent;
        int left;
        int top;
        int right;
        int bottom;
        String align;
        boolean hyphOn;
        String hyphLang;
        int indentPct;
        int paraPct;
        boolean embeddedStyle;
        int framePx;
        int w;
        int h;
    }

    private static final class RenderResult {
        Bitmap bitmap;
        byte[] rgba;
        Style style;
        int page0;
        int pages;
        String toc;
        int w;
        int h;
        long renderMs;
        boolean pageTurn;
        boolean fullRefreshAfter;
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        try {
            loadCustomizationPrefs();
            applySystemNightMode(darkMode);
            webviewBox = (FrameLayout) findViewById(getId("webview"));
            if (webviewBox == null) {
                Log.e(TAG, "webview container not found");
            } else {
                webviewBox.removeAllViews();
                pageView = new NativeReaderView(this);
                pageView.setLayoutParams(new FrameLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
                pageView.setOnTouchListener(new View.OnTouchListener() {
                    @Override
                    public boolean onTouch(View v, MotionEvent event) {
                        return handlePageTouch(event);
                    }
                });
                webviewBox.addView(pageView);
                ensureSelectionBar();
                ensureLoadingOverlay();
            }
            bookPath = resolveBookPath();
            Log.i(TAG, "NativeReaderActivity path=" + bookPath);
            if (bookPath == null) {
                showError("This book has no local EPUB file.");
                return;
            }
            final File f = new File(bookPath);
            if (!f.exists() || !f.canRead()) {
                showError("Cannot read the book file:\n" + bookPath);
                return;
            }
            final Style style = readStyle();
            renderW = style.w;
            renderH = style.h;
            final int gen = ++requestGen;
            worker.execute(new Runnable() {
                @Override
                public void run() {
                    try {
                        long t0 = SystemClock.uptimeMillis();
                        NativeReaderPreloader.Result res = NativeReaderPreloader.acquire(
                                getApplicationContext(), bookPath, style);
                        engine = res.engine;
                        engine.setGamma(contrastIndex);
                        long t1 = SystemClock.uptimeMillis();
                        int pages = res.pages;
                        if (pages <= 0) throw new RuntimeException("document has no pages");
                        int start0 = restorePage(pages);
                        Bitmap cover = start0 == 0 ? getCoverBitmap(renderW, renderH) : null;
                        engine.setBatteryState(batteryState(getApplicationContext()));
                        boolean reused = cover == null && res.preRgba != null && res.prePage0 == start0
                                && res.gamma == contrastIndex;
                        long t2 = SystemClock.uptimeMillis();
                        byte[] rgba = cover != null ? null : (reused ? res.preRgba : engine.renderPage(start0));
                        long t3 = SystemClock.uptimeMillis();
                        String toc = engine.getToc();
                        RenderResult r = new RenderResult();
                        r.rgba = rgba;
                        r.style = style;
                        r.bitmap = cover != null ? applyLook(cover) : toBitmap(rgba, renderW, renderH);
                        r.page0 = start0;
                        r.pages = pages;
                        r.toc = toc;
                        r.w = renderW;
                        r.h = renderH;
                        r.renderMs = SystemClock.uptimeMillis() - t0;
                        Log.i(TAG, "open preloaded=" + res.preloaded + " reusedPage=" + reused
                                + " openMs=" + (t1 - t0) + " gotoMs=" + (t2 - t1)
                                + " renderMs=" + (t3 - t2)
                                + " pages=" + pages + " start=" + (start0 + 1)
                                + " cover=" + (cover != null)
                                + " perf=" + engine.getPerf());
                        postOpened(r, gen);
                    } catch (Throwable t) {
                        Log.e(TAG, "open failed", t);
                        postError("Cannot open this book with the native engine.\n\n"
                                + t.getMessage() + "\n\nProtected (DRM) books are not supported by the native engine.",
                                gen);
                    }
                }
            });
        } catch (Throwable t) {
            Log.e(TAG, "onCreate failed", t);
            showError("Native reader error:\n" + Log.getStackTraceString(t));
        }
    }

    private int getId(String name) {
        return getResources().getIdentifier(name, "id", getPackageName());
    }

    private int dp(float v) {
        return Math.round(v * getResources().getDisplayMetrics().density);
    }

    private String resolveBookPath() {
        String p = null;
        try {
            BeanDeliverable d = deliverable;
            if (d != null) p = d.getContentPath();
        } catch (Throwable ignored) {}
        if (p == null || p.isEmpty()) p = filePath;
        if (p == null || p.isEmpty()) {
            try {
                Uri u = getIntent() == null ? null : getIntent().getData();
                if (u != null) p = u.getPath();
            } catch (Throwable ignored) {}
        }
        return normalizePath(p);
    }

    static String normalizePath(String p) {
        if (p == null || p.isEmpty()) return null;
        if (p.startsWith("file://") || p.startsWith("content://")) {
            try {
                Uri u = Uri.parse(p);
                String path = u.getPath();
                if (path != null && !path.isEmpty()) p = path;
            } catch (Throwable ignored) {}
        }
        if (p.startsWith("/")) {
            File f = new File(p);
            if (f.exists()) return p;
            try {
                String dec = Uri.decode(p);
                if (!dec.equals(p) && new File(dec).exists()) return dec;
            } catch (Throwable ignored) {}
        }
        return p;
    }

    private static String alignName(TextAlignType t) {
        if (t == null) return "none";
        try {
            String n = t.name();
            if ("JUSTIFY".equals(n)) return "justify";
            if ("LEFT".equals(n)) return "left";
            if ("RIGHT".equals(n)) return "right";
            if ("CENTER".equals(n)) return "center";
        } catch (Throwable ignored) {}
        return "none";
    }

    private static String faceName(FontType type) {
        if (type == null) return "Droid Serif";
        String display = "";
        String file = "";
        try { display = type.getDisplayName(); } catch (Throwable ignored) {}
        try { file = type.getFileRegular(); } catch (Throwable ignored) {}
        String all = (display == null ? "" : display) + " " + (file == null ? "" : file);
        String low = all.toLowerCase();
        if (low.contains("publisher") || low.contains("default")) return "Droid Serif";
        if (low.contains("dyslex")) return "OpenDyslexicAlta";
        if (low.contains("atkinson")) return "Atkinson Hyperlegible";
        if (low.contains("bitter")) return "Bitter Pro";
        if (low.contains("notosans") || low.contains("noto sans")) return "Noto Sans";
        if (low.contains("vollkorn")) return "Vollkorn";
        if (low.contains("ubuntu")) return "Ubuntu";
        if (low.contains("texturina")) return "Texturina";
        if (low.contains("fira")) return "Fira Sans";
        if (low.contains("droidserif") || low.contains("droid serif")) return "Droid Serif";
        if (low.contains("droidsans") || low.contains("droid sans")) return "Droid Sans";
        if (display != null && !display.isEmpty()) return display;
        return "Droid Serif";
    }

    private Style readStyle() {
        DocumentFontSettings fs = currentFontSettings;
        if (fs == null) {
            try { fs = DocumentFontSettings.getDefaultSettings(); } catch (Throwable ignored) {}
            currentFontSettings = fs;
        }
        return computeStyle(this, fs);
    }

    static int batteryState(Context ctx) {
        try {
            IntentFilter filter = new IntentFilter(Intent.ACTION_BATTERY_CHANGED);
            Intent intent = ctx.registerReceiver(null, filter);
            if (intent == null) return -2;
            int level = intent.getIntExtra(BatteryManager.EXTRA_LEVEL, -1);
            int scale = intent.getIntExtra(BatteryManager.EXTRA_SCALE, -1);
            int status = intent.getIntExtra(BatteryManager.EXTRA_STATUS, -1);
            if (level < 0 || scale <= 0) return -2;
            int pct = Math.round(level * 100f / scale);
            if (pct < 0) pct = 0;
            if (pct > 100) pct = 100;
            if (status == BatteryManager.BATTERY_STATUS_CHARGING) return -1;
            return pct;
        } catch (Throwable ignored) {}
        return -2;
    }

    static Style computeStyle(Context ctx, DocumentFontSettings fs) {
        Style s = new Style();
        s.face = "Droid Serif";
        s.sizePx = 31;
        s.linePercent = 100;
        s.align = "none";
        s.hyphOn = true;
        s.hyphLang = "en-US";
        s.indentPct = 0;
        s.paraPct = 0;
        s.embeddedStyle = true;
        s.framePx = 0;
        try {
            SharedPreferences rp = ctx.getSharedPreferences(READER_PREFS, Context.MODE_PRIVATE);
            s.hyphOn = rp.getBoolean("hyph_on", true);
            String hl = rp.getString("hyph_lang", "en-US");
            if (hl != null && hl.length() > 0) s.hyphLang = hl;
            s.indentPct = nearestOption(INDENT_STEPS, rp.getInt("first_indent", 0));
            s.paraPct = nearestOption(PARA_STEPS, rp.getInt("para_spacing", 0));
            s.embeddedStyle = rp.getBoolean("embedded_style", true);
        } catch (Throwable ignored) {}
        try { s.face = faceName(fs.getFontType()); } catch (Throwable ignored) {}
        try {
            SharedPreferences rp = ctx.getSharedPreferences(READER_PREFS, Context.MODE_PRIVATE);
            String uf = rp.getString("user_font", "");
            if (uf != null && uf.length() > 0) s.face = uf;
        } catch (Throwable ignored) {}
        try {
            FontSizeCategory c = fs.getFontSizeCategory();
            if (c != null) {
                int pt = c.toPoints();
                if (pt > 0) s.sizePx = Math.round(pt * 4f / 3f);
            }
        } catch (Throwable ignored) {}
        try {
            LineHeightMultiplier lh = fs.getFontLineHeightMultiplier();
            if (lh != null) {
                float v = lh.toValue();
                s.linePercent = v > 0f ? Math.round(v * 100f) : 100;
            }
        } catch (Throwable ignored) {}
        try {
            FrameSizeType ft = fs.getFrameSizeType();
            if (ft != null) s.framePx = ft.toPixel();
        } catch (Throwable ignored) {}
        try { s.align = alignName(fs.getTextAlignType()); } catch (Throwable ignored) {}
        int extra = Math.max(s.framePx, 0);
        int sw = 0, sh = 0;
        try {
            DisplayMetrics dm = ctx.getResources().getDisplayMetrics();
            sw = dm.widthPixels;
            sh = dm.heightPixels;
            WindowManager wm = (WindowManager) ctx.getSystemService(Context.WINDOW_SERVICE);
            Display display = wm == null ? null : wm.getDefaultDisplay();
            if (display != null) {
                Point real = new Point();
                try { display.getRealSize(real); } catch (Throwable ignored) {}
                if (real.x > 0 && real.y > 0) {
                    if ((dm.widthPixels > dm.heightPixels) != (real.x > real.y) && real.x != real.y) {
                        int t = real.x;
                        real.x = real.y;
                        real.y = t;
                    }
                    sw = real.x;
                    sh = real.y;
                }
            }
        } catch (Throwable ignored) {}
        if (sw < 200) sw = 758;
        if (sh < 200) sh = 1024;
        s.w = sw;
        s.h = sh;
        s.left = 24 + extra;
        s.right = 24 + extra;
        s.top = 12 + extra / 2;
        s.bottom = 12 + extra / 2;
        return s;
    }

    private int restorePage(int pages) {
        int page0 = -1;
        try {
            SharedPreferences sp = getSharedPreferences(PREFS, MODE_PRIVATE);
            if (sp.contains(bookPath + ":page")) {
                page0 = sp.getInt(bookPath + ":page", 0);
            }
        } catch (Throwable ignored) {}
        if (page0 < 0) {
            try {
                BeanDeliverable d = deliverable;
                if (d != null && d.getCurrentDisplayedPageNumber() > 0) {
                    page0 = d.getCurrentDisplayedPageNumber() - 1;
                }
            } catch (Throwable ignored) {}
        }
        if (page0 < 0) page0 = 0;
        if (page0 >= pages) page0 = pages - 1;
        return page0;
    }

    private void saveLastStyle(Style s) {
        if (s == null || bookPath == null) return;
        try {
            SharedPreferences sp = getSharedPreferences(PREFS, MODE_PRIVATE);
            sp.edit()
                    .putString("last_path", bookPath)
                    .putInt("last_w", s.w)
                    .putInt("last_h", s.h)
                    .putString("last_face", s.face)
                    .putInt("last_size", s.sizePx)
                    .putInt("last_line", s.linePercent)
                    .putInt("last_left", s.left)
                    .putInt("last_top", s.top)
                    .putInt("last_right", s.right)
                    .putInt("last_bottom", s.bottom)
                    .putString("last_align", s.align)
                    .apply();
        } catch (Throwable ignored) {}
    }

    private void saveProgress() {
        if (!opened || bookPath == null || pageCount <= 0) return;
        try {
            SharedPreferences sp = getSharedPreferences(PREFS, MODE_PRIVATE);
            sp.edit().putInt(bookPath + ":page", currentPage0).putInt(bookPath + ":count", pageCount).apply();
        } catch (Throwable ignored) {}
    }

    private synchronized Bitmap getCoverBitmap(int w, int h) {
        if (w <= 0 || h <= 0 || engine == null) return null;
        if (coverBitmap != null && !coverBitmap.isRecycled() && coverW == w && coverH == h) {
            return coverBitmap;
        }
        try {
            byte[] data = engine.getCoverImage();
            if (data == null || data.length < 8) return null;
            BitmapFactory.Options bounds = new BitmapFactory.Options();
            bounds.inJustDecodeBounds = true;
            BitmapFactory.decodeByteArray(data, 0, data.length, bounds);
            int bw = bounds.outWidth;
            int bh = bounds.outHeight;
            if (bw <= 0 || bh <= 0) return null;
            int sample = 1;
            while ((bw / (sample * 2)) >= w && (bh / (sample * 2)) >= h) sample *= 2;
            BitmapFactory.Options opts = new BitmapFactory.Options();
            opts.inSampleSize = sample;
            opts.inPreferredConfig = Bitmap.Config.RGB_565;
            Bitmap src = BitmapFactory.decodeByteArray(data, 0, data.length, opts);
            if (src == null) return null;
            int sw = src.getWidth();
            int sh = src.getHeight();
            Bitmap out = Bitmap.createBitmap(w, h, Bitmap.Config.RGB_565);
            Canvas canvas = new Canvas(out);
            canvas.drawColor(Color.WHITE);
            Paint paint = new Paint(Paint.FILTER_BITMAP_FLAG | Paint.DITHER_FLAG);
            float scale = Math.min((float) w / sw, (float) h / sh);
            float dw = sw * scale;
            float dh = sh * scale;
            int left = Math.round((w - dw) * 0.5f);
            int top = Math.round((h - dh) * 0.5f);
            int right = Math.min(w, left + Math.round(dw));
            int bottom = Math.min(h, top + Math.round(dh));
            if (left > 0) {
                canvas.drawBitmap(src, new Rect(0, 0, 1, sh), new Rect(0, 0, left, h), paint);
            }
            if (right < w) {
                canvas.drawBitmap(src, new Rect(sw - 1, 0, sw, sh), new Rect(right, 0, w, h), paint);
            }
            if (top > 0) {
                canvas.drawBitmap(src, new Rect(0, 0, sw, 1), new Rect(0, 0, w, top), paint);
            }
            if (bottom < h) {
                canvas.drawBitmap(src, new Rect(0, sh - 1, sw, sh), new Rect(0, bottom, w, h), paint);
            }
            canvas.drawBitmap(src, new Rect(0, 0, sw, sh), new Rect(left, top, right, bottom), paint);
            src.recycle();
            coverBitmap = out;
            coverW = w;
            coverH = h;
            return out;
        } catch (Throwable t) {
            Log.w(TAG, "cover image failed", t);
            return null;
        }
    }

    private Bitmap toBitmap(byte[] rgba, int w, int h) {
        if (rgba == null || rgba.length < w * h * 4) {
            throw new RuntimeException("render returned no pixel data");
        }
        int[] pixels = new int[w * h];
        for (int i = 0, o = 0; i < pixels.length; i++, o += 4) {
            int r = rgba[o] & 0xff;
            int g = rgba[o + 1] & 0xff;
            int b = rgba[o + 2] & 0xff;
            pixels[i] = 0xff000000 | (r << 16) | (g << 8) | b;
        }
        // RGB_565 halves the memory of a page; pages are grayscale on E-Ink.
        // It is mutable so applyLook() can invert dark pages in place.
        Bitmap out = Bitmap.createBitmap(w, h, Bitmap.Config.RGB_565);
        out.setPixels(pixels, 0, w, 0, 0, w, h);
        return out;
    }

    private Bitmap applyLook(Bitmap src) {
        if (src == null || !darkMode) return src;
        int w = src.getWidth();
        int h = src.getHeight();
        int[] px = new int[w * h];
        src.getPixels(px, 0, w, 0, 0, w, h);
        for (int i = 0; i < px.length; i++) {
            int c = px[i];
            int r = 255 - ((c >> 16) & 0xff);
            int g = 255 - ((c >> 8) & 0xff);
            int b = 255 - (c & 0xff);
            px[i] = 0xff000000 | (r << 16) | (g << 8) | b;
        }
        if (src.isMutable()) {
            // In-place invert: no second full-page bitmap.
            src.setPixels(px, 0, w, 0, 0, w, h);
            return src;
        }
        // Immutable bitmap (for example the cached cover): invert into one new
        // RGB_565 bitmap and leave the source intact because it is cached.
        Bitmap out = Bitmap.createBitmap(w, h, Bitmap.Config.RGB_565);
        out.setPixels(px, 0, w, 0, 0, w, h);
        return out;
    }

    private List<BeanTocEntry> parseToc(String raw) {
        List<BeanTocEntry> list = new ArrayList<BeanTocEntry>();
        if (raw == null || raw.isEmpty()) return list;
        String[] lines = raw.split("\n");
        for (String line : lines) {
            if (line.isEmpty()) continue;
            String[] parts = line.split("\t", 3);
            if (parts.length < 3) continue;
            int page = 0;
            int level = 0;
            try { page = Integer.parseInt(parts[0].trim()); } catch (Throwable ignored) {}
            try { level = Integer.parseInt(parts[1].trim()); } catch (Throwable ignored) {}
            String label = parts[2];
            list.add(new BeanTocEntry(level, label, "native:" + page, (double) page));
        }
        return list;
    }

    private void postOpened(final RenderResult r, final int gen) {
        main.post(new Runnable() {
            @Override
            public void run() {
                if (destroyed || gen != requestGen) return;
                renderW = r.w;
                renderH = r.h;
                pageCount = r.pages;
                currentPage0 = r.page0;
                tocList = parseToc(r.toc);
                opened = true;
                lastChapterIndex = chapterIndexForPage(r.page0);
                pageTurnsSinceRefresh = 0;
                activeStyle = r.style;
                pageCache.evictAll();
                if (pageView != null) pageView.setPage(r.bitmap, r.page0 == 0 && r.rgba == null, r.page0 + 1, r.pages);
                NativeReaderPreloader.noteOpenedPage(bookPath, r.style, r.pages, r.page0, r.rgba);
                saveLastStyle(r.style);
                Log.i(TAG, "opened TOC entries=" + tocList.size()
                        + (tocList.isEmpty() ? "" : " first=" + tocList.get(0).getTocText() + "@" + tocList.get(0).getTocPage())
                        + " view=" + (pageView == null ? 0 : pageView.getWidth()) + "x"
                        + (pageView == null ? 0 : pageView.getHeight()));
                if (r.page0 > 0) {
                    updateChromeAndMenu();
                } else {
                    ReaderChrome.onPageChanged(NativeReaderActivity.this);
                    try { updateChapterPosition(); } catch (Throwable ignored) {}
                    try { setBookmarkForDeliverable(); } catch (Throwable ignored) {}
                }
                saveProgress();
                syncLastReadToLibrary(true);
            }
        });
    }

    /**
     * Keep the stock library database and sleep screen in sync with the native
     * reader. Without this, the stock "last book read" sleep screen keeps showing
     * the last book opened in the old Readium reader.
     */
    private long lastSyncTime;
    private int lastSyncPage = -1;

    private void syncLastReadToLibrary(boolean triggerSleep) {
        if (!opened) return;
        try {
            BeanDeliverable d = deliverable;
            if (d == null) return;
            long pk = d.getPrimaryKey();
            if (pk <= 0L) return;
            try { setBookmarkForDeliverable(); } catch (Throwable ignored) {}
            long now = System.currentTimeMillis();
            int syncPage = d.getCurrentDisplayedPageNumber();
            // finishReader() and onPause() both run when the reader closes;
            // skip the second DB write and sleep screen refresh for the same page.
            if (syncPage == lastSyncPage && now - lastSyncTime < 1500L) {
                saveProgress();
                return;
            }
            lastSyncPage = syncPage;
            lastSyncTime = now;
            try {
                Class<?> c = Class.forName("de.telekom.epub.business.http.LastModifiedTimestampManager");
                Object delta = c.getMethod("getDeltaTime").invoke(null);
                if (delta instanceof Long) now += ((Long) delta).longValue();
            } catch (Throwable ignored) {}
            ContentValues cv = new ContentValues();
            cv.put("lastReadingDate", now);
            int pages = d.getPageCount();
            int page = d.getCurrentDisplayedPageNumber();
            if (pages > 0 && page > 0) {
                cv.put("currentPage", page);
                cv.put("pageCount", pages);
                cv.put("progress", d.getProgress());
            }
            DbHelper.getInstance().updateDeliverable(cv, pk);
            if (triggerSleep) SleepscreenUtil.onSleepScreenChanged(this);
            Log.i(TAG, "last read updated: " + d.getTitle() + " page=" + page + "/" + pages);
        } catch (Throwable t) {
            Log.w(TAG, "last read update failed", t);
        }
    }

    private void postError(final String message, final int gen) {
        main.post(new Runnable() {
            @Override
            public void run() {
                if (destroyed || gen != requestGen) return;
                hideLoading();
                showError(message);
            }
        });
    }

    private void showError(String message) {
        Log.e(TAG, "ERROR: " + message);
        TextView tv = new TextView(this);
        tv.setText(message);
        tv.setTextColor(Color.BLACK);
        tv.setBackgroundColor(Color.WHITE);
        tv.setTextSize(16);
        tv.setGravity(Gravity.CENTER);
        tv.setPadding(dp(24), dp(24), dp(24), dp(24));
        if (webviewBox != null) {
            webviewBox.removeAllViews();
            webviewBox.addView(tv, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        }
    }

    private void updateChromeAndMenu() {
        ReaderChrome.onPageChanged(this);
        try { updateChapterPosition(); } catch (Throwable ignored) {}
        try { setBookmarkForDeliverable(); } catch (Throwable ignored) {}
        saveProgress();
    }

    private boolean handlePageTouch(MotionEvent e) {
        if (ReaderChrome.handleTopSwipe(this, e)) {
            if (e.getActionMasked() == MotionEvent.ACTION_DOWN) clearSelection();
            return true;
        }
        if (!touchEnabled) return true;
        int action = e.getActionMasked();
        if (isMenuVisible) {
            if (action == MotionEvent.ACTION_UP) makeMenuInvisible();
            return true;
        }
        if (action == MotionEvent.ACTION_DOWN) {
            downX = e.getX();
            downY = e.getY();
            longPressFired = false;
            dragMode = 0;
            if (selecting) {
                int mode = hitHandle(e.getX(), e.getY());
                if (mode != 0) {
                    cancelLongPress();
                    beginHandleDrag(mode);
                    return true;
                }
            }
            scheduleLongPress(e.getX(), e.getY());
            return true;
        }
        if (action == MotionEvent.ACTION_MOVE) {
            if (dragMode != 0) {
                updateHandleDrag(e.getX(), e.getY());
                return true;
            }
            if (!longPressFired) {
                float mx = Math.abs(e.getX() - downX);
                float my = Math.abs(e.getY() - downY);
                if (mx > dp(14) || my > dp(14)) cancelLongPress();
            }
            return true;
        }
        if (action == MotionEvent.ACTION_CANCEL) {
            cancelLongPress();
            dragMode = 0;
            return true;
        }
        if (action == MotionEvent.ACTION_UP) {
            cancelLongPress();
            if (dragMode != 0) {
                dragMode = 0;
                selectionGen++;
                return true;
            }
            if (longPressFired) {
                longPressFired = false;
                return true;
            }
            float dx = e.getX() - downX;
            float dy = e.getY() - downY;
            int fling = Math.max(70, dp(56));
            if (Math.abs(dx) > fling && Math.abs(dx) > Math.abs(dy) * 1.5f) {
                if (selecting) clearSelection();
                if (dx < 0) {
                    if (isAfterLastPage()) {
                        try { showRecommendations(); } catch (Throwable ignored) {}
                    } else {
                        nextPage();
                    }
                } else {
                    previousPage();
                }
                return true;
            }
            if (Math.abs(dx) < fling && Math.abs(dy) < fling) {
                if (selecting) {
                    clearSelection();
                    return true;
                }
                int vw = pageView == null ? 0 : pageView.getWidth();
                float frac = vw > 0 ? e.getX() / vw : 0.5f;
                if (frac < 0.32f) {
                    previousPage();
                } else if (frac > 0.68f) {
                    nextPage();
                }
            }
            return true;
        }
        return true;
    }

    // ---- Selection, action bar, dictionary, translation ----

    private void ensureLoadingOverlay() {
        if (webviewBox == null || loadingOverlay != null) return;
        TextView tv = new TextView(this);
        tv.setText("Changing font..." + (char) 10 + "Please wait");
        tv.setTextColor(Color.BLACK);
        tv.setTypeface(normalTypeface());
        tv.setTextSize(TypedValue.COMPLEX_UNIT_PX, 30f);
        tv.setGravity(Gravity.CENTER);
        tv.setPadding(dp(28), dp(20), dp(28), dp(20));
        tv.setBackground(panelBackground());
        loadingText = tv;
        loadingOverlay = tv;
        loadingOverlay.setVisibility(View.GONE);
        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.CENTER);
        webviewBox.addView(loadingOverlay, lp);
    }

    private void showLoading(String text) {
        ensureLoadingOverlay();
        if (loadingOverlay == null) return;
        if (loadingText != null && text != null) loadingText.setText(text);
        loadingOverlay.setVisibility(View.VISIBLE);
        if (webviewBox != null) webviewBox.bringChildToFront(loadingOverlay);
        Log.i(TAG, "loading shown: " + (text == null ? "" : text.replace((char) 10, ' ')));
    }

    private void hideLoading() {
        if (loadingOverlay == null) return;
        if (loadingOverlay.getVisibility() == View.GONE) return;
        loadingOverlay.setVisibility(View.GONE);
        Log.i(TAG, "loading hidden");
    }

    private void ensureSelectionBar() {
        if (webviewBox == null || selectionBar != null) return;
        selectionBar = new LinearLayout(this);
        selectionBar.setOrientation(LinearLayout.HORIZONTAL);
        selectionBar.setBackground(panelBackground());
        selectionBar.setVisibility(View.GONE);
        TextView look = makeTextButton("Look up", 22f, new View.OnClickListener() {
            @Override public void onClick(View v) { doLookUp(); }
        });
        look.setPadding(dp(18), 0, dp(18), 0);
        look.setLayoutParams(new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.MATCH_PARENT));
        selectionBar.addView(look);
        selectionBar.addView(makeDivider(true));
        TextView translate = makeTextButton("Translate", 22f, new View.OnClickListener() {
            @Override public void onClick(View v) { doTranslate(); }
        });
        translate.setPadding(dp(18), 0, dp(18), 0);
        translate.setLayoutParams(new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.MATCH_PARENT));
        selectionBar.addView(translate);
        selectionBar.addView(makeDivider(true));
        TextView copy = makeTextButton("Copy", 22f, new View.OnClickListener() {
            @Override public void onClick(View v) { doCopy(); }
        });
        copy.setPadding(dp(18), 0, dp(18), 0);
        copy.setLayoutParams(new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.MATCH_PARENT));
        selectionBar.addView(copy);
        webviewBox.addView(selectionBar, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, dp(52)));
    }

    private Typeface normalTypeface() {
        TextView tpl = stockLabelTemplate();
        if (tpl != null && tpl.getTypeface() != null) return tpl.getTypeface();
        return Typeface.create("sans-serif", Typeface.NORMAL);
    }

    private GradientDrawable panelBackground() {
        GradientDrawable g = new GradientDrawable();
        g.setShape(GradientDrawable.RECTANGLE);
        g.setColor(Color.WHITE);
        g.setStroke(Math.max(1, dp(1)), Color.BLACK);
        g.setCornerRadius(dp(8));
        return g;
    }

    private TextView makeTextButton(String text, float px, View.OnClickListener listener) {
        TextView tv = new TextView(this);
        tv.setText(text);
        tv.setTextColor(Color.BLACK);
        tv.setTypeface(Typeface.create("serif", Typeface.NORMAL));
        tv.setTextSize(TypedValue.COMPLEX_UNIT_PX, px);
        tv.setSingleLine(true);
        tv.setGravity(Gravity.CENTER);
        tv.setClickable(true);
        tv.setOnClickListener(listener);
        return tv;
    }

    private View makeCloseIcon(View.OnClickListener listener) {
        View v = new View(this) {
            @Override protected void onDraw(Canvas canvas) {
                float w = getWidth();
                float h = getHeight();
                float inset = Math.min(w, h) * 0.28f;
                Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
                p.setColor(Color.BLACK);
                p.setStrokeWidth(Math.max(2f, dp(2)));
                p.setStrokeCap(Paint.Cap.ROUND);
                canvas.drawLine(inset, inset, w - inset, h - inset, p);
                canvas.drawLine(w - inset, inset, inset, h - inset, p);
            }
        };
        v.setClickable(true);
        v.setFocusable(true);
        v.setContentDescription("Close");
        v.setOnClickListener(listener);
        return v;
    }

    private View makeDivider(boolean vertical) {
        View v = new View(this);
        v.setBackgroundColor(Color.BLACK);
        if (vertical) {
            v.setLayoutParams(new LinearLayout.LayoutParams(Math.max(1, dp(1)), ViewGroup.LayoutParams.MATCH_PARENT));
        } else {
            v.setLayoutParams(new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, Math.max(1, dp(1))));
        }
        return v;
    }

    private void positionSelectionBar(List<int[]> boxes) {
        if (selectionBar == null || pageView == null || boxes == null || boxes.isEmpty()) return;
        int minX = Integer.MAX_VALUE, maxX = Integer.MIN_VALUE;
        int minY = Integer.MAX_VALUE, maxY = Integer.MIN_VALUE;
        for (int i = 0; i < boxes.size(); i++) {
            int[] b = boxes.get(i);
            minX = Math.min(minX, b[0]);
            maxX = Math.max(maxX, b[2]);
            minY = Math.min(minY, b[1]);
            maxY = Math.max(maxY, b[3]);
        }
        int vw = pageView.getWidth();
        int vh = pageView.getHeight();
        if (vw <= 0 || vh <= 0) return;
        int vx0 = Math.round(pageView.pageToViewX(minX));
        int vx1 = Math.round(pageView.pageToViewX(maxX));
        int vy0 = Math.round(pageView.pageToViewY(minY));
        int vy1 = Math.round(pageView.pageToViewY(maxY));
        int bh = dp(52);
        selectionBar.setVisibility(View.VISIBLE);
        selectionBar.measure(View.MeasureSpec.makeMeasureSpec(vw, View.MeasureSpec.AT_MOST),
                View.MeasureSpec.makeMeasureSpec(bh, View.MeasureSpec.EXACTLY));
        int bw = selectionBar.getMeasuredWidth();
        int left = (vx0 + vx1) / 2 - bw / 2;
        left = Math.max(4, Math.min(vw - bw - 4, left));
        int top = vy0 - bh - 10;
        if (top < 4) top = vy1 + 12;
        top = Math.max(4, Math.min(vh - bh - 4, top));
        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(bw, bh, Gravity.TOP | Gravity.LEFT);
        lp.leftMargin = left;
        lp.topMargin = top;
        selectionBar.setLayoutParams(lp);
        selectionBar.bringToFront();
    }

    private void applySelection(String text, List<int[]> boxes) {
        if (text == null || text.trim().isEmpty() || boxes == null || boxes.isEmpty() || pageView == null) return;
        selectionText = text.trim();
        selectionBoxes.clear();
        for (int i = 0; i < boxes.size(); i++) selectionBoxes.add(boxes.get(i));
        selecting = true;
        pageView.setSelection(selectionBoxes);
        ensureSelectionBar();
        positionSelectionBar(selectionBoxes);
    }

    private void clearSelection() {
        if (!selecting && selectionBoxes.isEmpty()
                && (selectionBar == null || selectionBar.getVisibility() != View.VISIBLE)) return;
        selecting = false;
        selectionGen++;
        selectionText = "";
        selectionBoxes.clear();
        dragMode = 0;
        if (pageView != null) pageView.clearSelection();
        if (selectionBar != null) selectionBar.setVisibility(View.GONE);
    }

    private void scheduleLongPress(final float x, final float y) {
        cancelLongPress();
        longPressRunnable = new Runnable() {
            @Override public void run() {
                longPressRunnable = null;
                if (destroyed || !touchEnabled || isMenuVisible || !opened || pageView == null) return;
                longPressFired = true;
                final int px = Math.round(pageView.viewToPageX(x));
                final int py = Math.round(pageView.viewToPageY(y));
                worker.execute(new Runnable() {
                    @Override public void run() {
                        try {
                            if (engine == null) return;
                            final NativeEpubEngine.WordBox w = engine.wordAt(px, py);
                            main.post(new Runnable() {
                                @Override public void run() {
                                    if (destroyed || w == null || !pointNearBox(px, py, w)) return;
                                    List<int[]> boxes = new ArrayList<int[]>();
                                    boxes.add(new int[]{w.x0, w.y0, w.x1, w.y1});
                                    applySelection(w.word, boxes);
                                }
                            });
                        } catch (Throwable t) {
                            Log.w(TAG, "wordAt failed", t);
                        }
                    }
                });
            }
        };
        main.postDelayed(longPressRunnable, LONG_PRESS_MS);
    }

    private void cancelLongPress() {
        if (longPressRunnable != null) {
            main.removeCallbacks(longPressRunnable);
            longPressRunnable = null;
        }
    }

    private static boolean pointNearBox(int x, int y, NativeEpubEngine.WordBox w) {
        return x >= w.x0 - 10 && x <= w.x1 + 10 && y >= w.y0 - 6 && y <= w.y1 + 8;
    }

    private int handleY(int boxBottom) {
        int ph = pageView == null ? 0 : pageView.getPageHeightPx();
        if (ph <= 0) ph = renderH > 0 ? renderH : 1024;
        return Math.min(boxBottom + 2, ph - 16);
    }

    private int hitHandle(float vx, float vy) {
        if (!selecting || selectionBoxes.isEmpty() || pageView == null) return 0;
        int[] first = selectionBoxes.get(0);
        int[] last = selectionBoxes.get(selectionBoxes.size() - 1);
        float sx = pageView.pageToViewX(first[0]);
        float sy = pageView.pageToViewY(handleY(first[3]));
        float ex = pageView.pageToViewX(last[2]);
        float ey = pageView.pageToViewY(handleY(last[3]));
        double ds = Math.hypot(vx - sx, vy - sy);
        double de = Math.hypot(vx - ex, vy - ey);
        if (ds <= HANDLE_HIT_RADIUS && ds <= de) return 1;
        if (de <= HANDLE_HIT_RADIUS) return 2;
        return 0;
    }

    private void beginHandleDrag(int mode) {
        if (selectionBoxes.isEmpty()) return;
        dragMode = mode;
        lastDragX = -1;
        lastDragY = -1;
        if (mode == 2) {
            int[] f = selectionBoxes.get(0);
            dragAnchorX = f[0] + 2;
            dragAnchorY = (f[1] + f[3]) / 2;
        } else {
            int[] l = selectionBoxes.get(selectionBoxes.size() - 1);
            dragAnchorX = l[2] - 2;
            dragAnchorY = (l[1] + l[3]) / 2;
        }
    }

    private void updateHandleDrag(float vx, float vy) {
        if (pageView == null || engine == null) return;
        final int px = Math.round(pageView.viewToPageX(vx));
        final int py = Math.round(pageView.viewToPageY(vy));
        if (lastDragX >= 0 && Math.abs(px - lastDragX) < 4 && Math.abs(py - lastDragY) < 4) return;
        lastDragX = px;
        lastDragY = py;
        final int gen = ++selectionGen;
        final int ax = dragAnchorX;
        final int ay = dragAnchorY;
        worker.execute(new Runnable() {
            @Override public void run() {
                try {
                    if (engine == null) return;
                    final NativeEpubEngine.Selection sel = engine.selectRange(ax, ay, px, py);
                    main.post(new Runnable() {
                        @Override public void run() {
                            if (destroyed || gen != selectionGen || !selecting || dragMode == 0) return;
                            if (sel == null || sel.text == null || sel.text.trim().isEmpty() || sel.boxes.isEmpty()) return;
                            applySelection(sel.text, sel.boxes);
                        }
                    });
                } catch (Throwable t) {
                    Log.w(TAG, "selection drag failed", t);
                }
            }
        });
    }

    private void doCopy() {
        String text = selectionText;
        if (text == null || text.isEmpty()) return;
        try {
            ClipboardManager cm = (ClipboardManager) getSystemService(Context.CLIPBOARD_SERVICE);
            cm.setPrimaryClip(ClipData.newPlainText("text", text));
            Toast.makeText(this, "Copied", Toast.LENGTH_SHORT).show();
            Log.i(TAG, "copied chars=" + text.length());
        } catch (Throwable t) {
            Log.w(TAG, "copy failed", t);
        }
        clearSelection();
    }

    private void doLookUp() {
        final String word = selectionText == null ? "" : selectionText.trim();
        if (word.isEmpty()) return;
        clearSelection();
        final int gen = createTextPopup(word, "Looking up\u2026");
        if (gen < 0) return;
        worker.execute(new Runnable() {
            @Override public void run() {
                List<DictionaryStore.Entry> found = new ArrayList<DictionaryStore.Entry>();
                int count = 0;
                try {
                    found = DictionaryStore.lookup(getApplicationContext(), word);
                    count = DictionaryStore.list(getApplicationContext()).size();
                } catch (Throwable t) {
                    Log.w(TAG, "dictionary lookup failed", t);
                }
                final List<DictionaryStore.Entry> entries = found;
                final int dictCount = count;
                main.post(new Runnable() {
                    @Override public void run() {
                        if (destroyed || gen != popupSession || popupBodyView == null) return;
                        StringBuilder sb = new StringBuilder();
                        if (entries.isEmpty()) {
                            sb.append("No entry for \u201C").append(word).append("\u201D.");
                            if (dictCount == 0) {
                                sb.append("\n\nNo dictionaries are installed.\nCopy StarDict files (.ifo, .idx, .dict or .dict.dz) to:\n")
                                        .append(DictionaryStore.dictDir().getAbsolutePath());
                            }
                        } else {
                            for (int i = 0; i < entries.size(); i++) {
                                if (i > 0) sb.append("\n\n");
                                sb.append(entries.get(i).bookName).append("\n").append(entries.get(i).text);
                            }
                        }
                        setPopupBody(sb.toString());
                    }
                });
            }
        });
    }

    private void doTranslate() {
        final String text = selectionText == null ? "" : selectionText.trim();
        if (text.isEmpty()) return;
        clearSelection();
        final String target = getTranslateTarget();
        final int gen = createTextPopup(text, "Translating\u2026");
        if (gen < 0) return;
        addTranslateLanguageRow(gen, text);
        requestTranslation(gen, text, target);
    }

    private void addTranslateLanguageRow(final int gen, final String text) {
        popupPanel.addView(makeDivider(false));
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(dp(16), dp(8), dp(8), dp(8));
        TextView label = new TextView(this);
        label.setText("Translate to:");
        label.setTextColor(Color.BLACK);
        label.setTypeface(Typeface.create("serif", Typeface.NORMAL));
        label.setTextSize(TypedValue.COMPLEX_UNIT_PX, 20f);
        row.addView(label, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        popupLangEn = makeTextButton("English", 20f, new View.OnClickListener() {
            @Override public void onClick(View v) { switchTranslateTarget(gen, text, "en"); }
        });
        popupLangEn.setPadding(dp(12), dp(8), dp(12), dp(8));
        popupLangDe = makeTextButton("Deutsch", 20f, new View.OnClickListener() {
            @Override public void onClick(View v) { switchTranslateTarget(gen, text, "de"); }
        });
        popupLangDe.setPadding(dp(12), dp(8), dp(12), dp(8));
        row.addView(popupLangEn);
        row.addView(popupLangDe);
        popupPanel.addView(row, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        refreshTranslateButtons(getTranslateTarget());
    }

    private void refreshTranslateButtons(String target) {
        if (popupLangEn != null) {
            popupLangEn.setTypeface(Typeface.create("serif", "en".equals(target) ? Typeface.BOLD : Typeface.NORMAL));
        }
        if (popupLangDe != null) {
            popupLangDe.setTypeface(Typeface.create("serif", "de".equals(target) ? Typeface.BOLD : Typeface.NORMAL));
        }
    }

    private void switchTranslateTarget(int gen, String text, String lang) {
        setTranslateTarget(lang);
        if (gen != popupSession) return;
        refreshTranslateButtons(lang);
        if (popupBodyView != null) setPopupBody(text + "\n\nTranslating\u2026");
        requestTranslation(gen, text, lang);
    }

    private void requestTranslation(final int gen, final String text, final String target) {
        worker.execute(new Runnable() {
            @Override public void run() {
                String result = null;
                try {
                    result = TranslateClient.translate(text, target);
                } catch (Throwable t) {
                    Log.w(TAG, "translate failed: " + t);
                }
                final String translated = result;
                main.post(new Runnable() {
                    @Override public void run() {
                        if (destroyed || gen != popupSession || popupBodyView == null) return;
                        if (translated != null && !translated.isEmpty()) {
                            setPopupBody(text + "\n\n" + translated);
                        } else {
                            setPopupBody(text + "\n\nTranslation failed. Check the internet connection.");
                        }
                    }
                });
            }
        });
    }

    private String getTranslateTarget() {
        String v = null;
        try {
            v = getSharedPreferences(READER_PREFS, MODE_PRIVATE).getString("translate_lang", null);
        } catch (Throwable ignored) {}
        if (v == null || v.isEmpty()) {
            String loc = Locale.getDefault().getLanguage();
            v = (loc != null && loc.startsWith("de")) ? "de" : "en";
        }
        return v;
    }

    private void setTranslateTarget(String lang) {
        try {
            getSharedPreferences(READER_PREFS, MODE_PRIVATE).edit().putString("translate_lang", lang).commit();
        } catch (Throwable ignored) {}
    }

    // ---- Popup panels ----

    private LinearLayout openPopup(String title) {
        if (webviewBox == null) return null;
        dismissPopup();
        popupLayer = new FrameLayout(this);
        popupLayer.setBackgroundColor(0x99000000);
        popupLayer.setClickable(true);
        popupLayer.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { dismissPopup(); }
        });
        popupPanel = new LinearLayout(this);
        popupPanel.setOrientation(LinearLayout.VERTICAL);
        popupPanel.setBackground(panelBackground());
        popupPanel.setClickable(true);
        popupPanel.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {}
        });
        LinearLayout header = new LinearLayout(this);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);
        header.setPadding(dp(20), dp(10), dp(20), dp(10));
        popupTitleView = new TextView(this);
        popupTitleView.setText(title == null ? "" : title);
        popupTitleView.setTextColor(Color.BLACK);
        popupTitleView.setTypeface(normalTypeface());
        popupTitleView.setTextSize(TypedValue.COMPLEX_UNIT_PX, 30f);
        popupTitleView.setSingleLine(true);
        popupTitleView.setEllipsize(TextUtils.TruncateAt.END);
        header.addView(popupTitleView, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        View close = makeCloseIcon(new View.OnClickListener() {
            @Override public void onClick(View v) { dismissPopup(); }
        });
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(dp(44), dp(44));
        header.addView(close, clp);
        popupPanel.addView(header, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        popupPanel.addView(makeDivider(false));
        int vw = webviewBox.getWidth();
        if (vw <= 0) vw = getResources().getDisplayMetrics().widthPixels;
        int panelW = Math.min(Math.max(dp(280), vw - dp(28)), dp(520));
        popupLayer.addView(popupPanel, new FrameLayout.LayoutParams(panelW, ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.CENTER));
        webviewBox.addView(popupLayer, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        return popupPanel;
    }

    private int createTextPopup(String title, String initialBody) {
        if (openPopup(title) == null) return -1;
        popupScroll = new ScrollView(this);
        popupBodyView = new TextView(this);
        popupBodyView.setTextColor(Color.BLACK);
        popupBodyView.setTypeface(Typeface.create("serif", Typeface.NORMAL));
        popupBodyView.setTextSize(TypedValue.COMPLEX_UNIT_PX, 22f);
        popupBodyView.setLineSpacing(4f, 1.0f);
        popupBodyView.setPadding(dp(20), dp(14), dp(20), dp(14));
        popupScroll.addView(popupBodyView, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        popupPanel.addView(popupScroll, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        setPopupBody(initialBody);
        return popupSession;
    }

    private void setPopupBody(String text) {
        if (popupBodyView == null || popupPanel == null || popupScroll == null) return;
        popupBodyView.setText(text);
        int panelW = dp(480);
        if (popupPanel.getLayoutParams() != null && popupPanel.getLayoutParams().width > 0) {
            panelW = popupPanel.getLayoutParams().width;
        }
        int contentW = Math.max(dp(120), panelW - dp(40));
        popupBodyView.measure(View.MeasureSpec.makeMeasureSpec(contentW, View.MeasureSpec.AT_MOST),
                View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED));
        int vh = webviewBox == null ? 0 : webviewBox.getHeight();
        if (vh <= 0) vh = getResources().getDisplayMetrics().heightPixels;
        int maxH = Math.max(dp(120), vh - dp(200));
        int bodyH = Math.min(popupBodyView.getMeasuredHeight(), maxH);
        LinearLayout.LayoutParams lp = (LinearLayout.LayoutParams) popupScroll.getLayoutParams();
        lp.height = bodyH;
        popupScroll.setLayoutParams(lp);
    }

    private void dismissPopup() {
        popupSession++;
        popupLangEn = null;
        popupLangDe = null;
        if (popupLayer != null && webviewBox != null) {
            try { webviewBox.removeView(popupLayer); } catch (Throwable ignored) {}
        }
        popupLayer = null;
        popupPanel = null;
        popupTitleView = null;
        popupBodyView = null;
        popupScroll = null;
    }

    // ---- Dictionary settings ----

    @Override
    protected void showFontDialog() {
        super.showFontDialog();
        main.postDelayed(new Runnable() {
            @Override public void run() {
                Dialog d = findFontDialog();
                if (d != null && d.isShowing()) {
                    applyFontDialogPaddings(d);
                    injectTypographyRows(d);
                    injectDictionaryRow();
                    setupFontSelectPage(d);
                    resetFontSelectPage(d);
                    applyUserFontLabel(d);
                }
            }
        }, 150);
    }

    private void applyFontDialogPaddings(Dialog d) {
        try {
            int pad = dp(30);
            View a1 = d.findViewById(getId("font_settings_button_font_size_category_1_text"));
            View a9 = d.findViewById(getId("font_settings_button_font_size_category_9_text"));
            if (a1 != null && a1.getParent() instanceof LinearLayout) {
                LinearLayout row = (LinearLayout) a1.getParent();
                row.setPadding(pad, row.getPaddingTop(), pad, row.getPaddingBottom());
                zeroMargin(a1, true);
                if (a9 != null) zeroMargin(a9, false);
            }
            View more = d.findViewById(getId("font_settings_font_more_area"));
            if (more != null) {
                if (more instanceof ViewGroup && ((ViewGroup) more).getChildCount() > 0) {
                    View left = ((ViewGroup) more).getChildAt(0);
                    if (left != null) left.setPadding(0, left.getPaddingTop(), left.getPaddingRight(), left.getPaddingBottom());
                }
                if (more.getParent() instanceof LinearLayout) {
                    LinearLayout area = (LinearLayout) more.getParent();
                    area.setPadding(pad, area.getPaddingTop(), dp(20), area.getPaddingBottom());
                }
            }
            String[] iconIds = {"viewer_menu_font_lineheight_s", "viewer_menu_font_align_justify", "viewer_menu_font_frame_s"};
            for (int i = 0; i < iconIds.length; i++) {
                View icon = d.findViewById(getId(iconIds[i]));
                if (icon == null) continue;
                View iconRow = (View) icon.getParent();
                if (iconRow == null) continue;
                View row = (View) iconRow.getParent();
                if (row != null) row.setPadding(pad, row.getPaddingTop(), pad, row.getPaddingBottom());
            }
            View reset = d.findViewById(getId("viewer_menu_font_reset_checkbox_layout"));
            if (reset != null) {
                reset.setPadding(pad, 0, pad, 0);
                ViewGroup.LayoutParams rlp = reset.getLayoutParams();
                if (rlp instanceof LinearLayout.LayoutParams) {
                    LinearLayout.LayoutParams rlp2 = (LinearLayout.LayoutParams) rlp;
                    rlp2.height = dp(56);
                    rlp2.weight = 0f;
                    reset.setLayoutParams(rlp2);
                }
            }
            View decor = d.getWindow() != null ? d.getWindow().getDecorView() : null;
            if (decor != null) resizeFontDialogTexts(decor);
            fitFontMoreLabel(d);
        } catch (Throwable t) {
            Log.w(TAG, "font dialog padding failed", t);
        }
    }

    private void resizeFontDialogTexts(View v) {
        if (v == null) return;
        if (v instanceof TextView) {
            String cn = v.getClass().getName();
            int id = v.getId();
            boolean skip = cn.contains("FontIcon") || cn.contains("RadioButton") || cn.contains("SwitchButton")
                    || cn.contains("CheckBox")
                    || "tolino_action_button".equals(v.getTag())
                    || id == getId("font_settings_button_font_size_category_1_text")
                    || id == getId("font_settings_button_font_size_category_9_text");
            if (!skip) ((TextView) v).setTextSize(TypedValue.COMPLEX_UNIT_PX, 30f);
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) resizeFontDialogTexts(g.getChildAt(i));
        }
    }

    private void fitFontMoreLabel(Dialog d) {
        try {
            View v = d.findViewById(getId("font_settings_font_more_label"));
            if (!(v instanceof TextView)) return;
            if (fontLabelTypeface == null) fontLabelTypeface = Typeface.create("serif", Typeface.NORMAL);
            final TextView label = (TextView) v;
            applyFittedFontLabel(label);
            label.addOnLayoutChangeListener(new View.OnLayoutChangeListener() {
                @Override public void onLayoutChange(View v2, int l, int t, int r, int b,
                        int ol, int ot, int or, int ob) {
                    applyFittedFontLabel(label);
                }
            });
        } catch (Throwable t) {
            Log.w(TAG, "fit font label failed", t);
        }
    }

    private void applyFittedFontLabel(TextView label) {
        try {
            if (fontLabelTypeface == null) fontLabelTypeface = Typeface.create("serif", Typeface.NORMAL);
            if (label.getTypeface() != fontLabelTypeface) label.setTypeface(fontLabelTypeface);
            if (Math.abs(label.getTextSize() - 30f) > 0.6f) {
                label.setTextSize(TypedValue.COMPLEX_UNIT_PX, 30f);
            }
        } catch (Throwable ignored) {}
    }

    private static void zeroMargin(View v, boolean left) {
        ViewGroup.LayoutParams lp = v.getLayoutParams();
        if (!(lp instanceof ViewGroup.MarginLayoutParams)) return;
        ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) lp;
        if (left) mlp.leftMargin = 0;
        else mlp.rightMargin = 0;
        v.setLayoutParams(mlp);
    }

    private TextView typographyLabel(String text) {
        TextView tv = new TextView(this);
        tv.setText(text);
        tv.setTextColor(Color.BLACK);
        Typeface tf = null;
        TextView tpl = stockLabelTemplate();
        if (tpl != null) tf = tpl.getTypeface();
        if (tf == null) tf = Typeface.create("sans-serif", Typeface.NORMAL);
        tv.setTypeface(tf);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_PX, 30f);
        tv.setSingleLine(true);
        return tv;
    }

    private static String hyphLangLabel(String id) {
        for (int i = 0; i < HYPH_LANG_IDS.length; i++) {
            if (HYPH_LANG_IDS[i].equals(id)) return HYPH_LANG_LABELS[i];
        }
        return HYPH_LANG_LABELS[0];
    }

    private static int nearestOption(int[] steps, int v) {
        if (steps == null || steps.length == 0) return v;
        int best = steps[0];
        int bestD = Math.abs(v - best);
        for (int i = 1; i < steps.length; i++) {
            int d = Math.abs(v - steps[i]);
            if (d < bestD) { bestD = d; best = steps[i]; }
        }
        return best;
    }

    private void syncTypographyUi() {
        typographyUpdating = true;
        try {
            if (hyphSwitch != null) hyphSwitch.setChecked(hyphOn);
            if (embeddedSwitch != null) embeddedSwitch.setChecked(embeddedStyleOn);
            if (hyphLangValue != null) hyphLangValue.setText(hyphLangLabel(hyphLang) + "  >");
            for (int i = 0; i < 3; i++) {
                if (paraOptions[i] != null) paraOptions[i].setSelected(PARA_STEPS[i] == paraSpacingPct);
                if (indentOptions[i] != null) indentOptions[i].setSelected(INDENT_STEPS[i] == firstIndentPct);
            }
        } finally {
            typographyUpdating = false;
        }
    }

    private LinearLayout addTypographyOptionRow(final LinearLayout root, int index, String label,
            final int[] steps, final View[] out, final boolean indentRow) {
        int layoutId = getResources().getIdentifier("dialog_font_settings_typo_option_row", "layout", getPackageName());
        if (layoutId == 0) return null;
        View inflated = getLayoutInflater().inflate(layoutId, null, false);
        if (!(inflated instanceof LinearLayout)) return null;
        LinearLayout row = (LinearLayout) inflated;
        row.setPadding(dp(30), row.getPaddingTop(), dp(30), row.getPaddingBottom());
        row.setTag("tolino_typo_row");
        if (row.getChildCount() >= 2) {
            View lv = row.getChildAt(0);
            if (lv instanceof TextView) {
                ((TextView) lv).setText(label);
                ((TextView) lv).setTextSize(TypedValue.COMPLEX_UNIT_PX, 30f);
            }
            View iconWrap = row.getChildAt(1);
            if (iconWrap instanceof ViewGroup) {
                ViewGroup g = (ViewGroup) iconWrap;
                for (int i = 0; i < 3 && i < g.getChildCount(); i++) {
                    final int pick = i;
                    View opt = g.getChildAt(i);
                    opt.setClickable(true);
                    opt.setFocusable(true);
                    opt.setTag("tolino_typo_option");
                    opt.setOnClickListener(new View.OnClickListener() {
                        @Override public void onClick(View v) {
                            int val = steps[pick];
                            if (indentRow) {
                                firstIndentPct = val;
                                saveCustomizationInt("first_indent", val);
                            } else {
                                paraSpacingPct = val;
                                saveCustomizationInt("para_spacing", val);
                            }
                            syncTypographyUi();
                            applyCurrentStyle();
                        }
                    });
                    out[i] = opt;
                }
            }
        }
        root.addView(row, index, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(56)));
        return row;
    }

    private void injectTypographyRows(final Dialog d) {
        try {
            View switcherV = d.findViewById(getId("font_settings_viewswitcher"));
            if (!(switcherV instanceof ViewGroup)) return;
            ViewGroup switcher = (ViewGroup) switcherV;
            if (switcher.getChildCount() < 2) return;
            View page1V = switcher.getChildAt(0);
            if (!(page1V instanceof LinearLayout)) return;
            final LinearLayout root = (LinearLayout) page1V;
            if (root.findViewWithTag("tolino_typo_rows") != null) {
                syncTypographyUi();
                return;
            }
            View reset = d.findViewById(getId("viewer_menu_font_reset_checkbox_layout"));
            int insertAt = reset != null && reset.getParent() == root
                    ? root.indexOfChild(reset) : root.getChildCount();

            LinearLayout hyphRow = new LinearLayout(this);
            hyphRow.setOrientation(LinearLayout.HORIZONTAL);
            hyphRow.setGravity(Gravity.CENTER_VERTICAL);
            hyphRow.setPadding(dp(30), 0, dp(30), 0);
            hyphRow.setTag("tolino_typo_rows");
            hyphRow.addView(typographyLabel("Hyphenation"),
                    new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            hyphLangValue = typographyLabel("");
            hyphLangValue.setPadding(dp(8), dp(10), dp(8), dp(10));
            hyphLangValue.setClickable(true);
            hyphLangValue.setFocusable(true);
            hyphLangValue.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    int idx = 0;
                    for (int i = 0; i < HYPH_LANG_IDS.length; i++) {
                        if (HYPH_LANG_IDS[i].equals(hyphLang)) { idx = i; break; }
                    }
                    idx = (idx + 1) % HYPH_LANG_IDS.length;
                    hyphLang = HYPH_LANG_IDS[idx];
                    try {
                        getSharedPreferences(READER_PREFS, MODE_PRIVATE).edit()
                                .putString("hyph_lang", hyphLang).commit();
                    } catch (Throwable ignored) {}
                    syncTypographyUi();
                    applyCurrentStyle();
                }
            });
            hyphRow.addView(hyphLangValue, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            hyphSwitch = new TelekomSwitchButton(this);
            hyphSwitch.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
                @Override public void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
                    if (typographyUpdating) return;
                    hyphOn = isChecked;
                    saveCustomizationBoolean("hyph_on", isChecked);
                    applyCurrentStyle();
                }
            });
            LinearLayout.LayoutParams hyphSwLp = new LinearLayout.LayoutParams(dp(72), dp(56));
            hyphSwLp.leftMargin = dp(6);
            hyphRow.addView(hyphSwitch, hyphSwLp);
            root.addView(hyphRow, insertAt++, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(56)));

            View lineIcon = d.findViewById(getId("viewer_menu_font_lineheight_m"));
            if (lineIcon != null) {
                View iconWrap = (View) lineIcon.getParent();
                View lineRow = iconWrap == null ? null : (View) iconWrap.getParent();
                if (lineRow != null && lineRow.getParent() == root) {
                    int topAt = root.indexOfChild(lineRow) + 1;
                    addTypographyOptionRow(root, topAt, "Paragraph spacing:",
                            PARA_STEPS, paraOptions, false);
                    addTypographyOptionRow(root, topAt + 1, "First-line indent:",
                            INDENT_STEPS, indentOptions, true);
                }
            }

            LinearLayout embedRow = new LinearLayout(this);
            embedRow.setOrientation(LinearLayout.HORIZONTAL);
            embedRow.setGravity(Gravity.CENTER_VERTICAL);
            embedRow.setPadding(dp(30), 0, dp(30), 0);
            embedRow.setTag("tolino_typo_row");
            embedRow.addView(typographyLabel("Embedded style"),
                    new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            embeddedSwitch = new TelekomSwitchButton(this);
            embeddedSwitch.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
                @Override public void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
                    if (typographyUpdating) return;
                    embeddedStyleOn = isChecked;
                    saveCustomizationBoolean("embedded_style", isChecked);
                    applyCurrentStyle();
                }
            });
            embedRow.addView(embeddedSwitch, new LinearLayout.LayoutParams(dp(72), dp(56)));
            int embedAt = reset != null && reset.getParent() == root
                    ? root.indexOfChild(reset) : root.getChildCount();
            root.addView(embedRow, embedAt, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(56)));
            syncTypographyUi();
        } catch (Throwable t) {
            Log.w(TAG, "inject typography rows failed", t);
        }
    }

    private void injectDictionaryRow() {
        try {
            final Dialog d = findFontDialog();
            if (d == null || !d.isShowing()) return;
            View switcherV = d.findViewById(getId("font_settings_viewswitcher"));
            if (!(switcherV instanceof ViewGroup)) return;
            ViewGroup switcher = (ViewGroup) switcherV;
            if (switcher.getChildCount() < 2) return;
            View page1V = switcher.getChildAt(0);
            if (!(page1V instanceof LinearLayout)) return;
            final LinearLayout root = (LinearLayout) page1V;
            if (root.findViewWithTag("tolino_dict_row") != null) return;
            View divider = new View(this);
            divider.setBackgroundColor(Color.BLACK);
            LinearLayout row = new LinearLayout(this);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setPadding(dp(30), dp(10), dp(30), dp(14));
            row.setTag("tolino_dict_row");
            row.setClickable(true);
            row.setFocusable(true);
            Typeface labelTf = null;
            TextView tpl = stockLabelTemplate();
            if (tpl != null) labelTf = tpl.getTypeface();
            if (labelTf == null) labelTf = Typeface.create("sans-serif", Typeface.NORMAL);
            TextView label = new TextView(this);
            label.setText("Dictionaries");
            label.setTextColor(Color.BLACK);
            label.setTypeface(labelTf);
            label.setTextSize(TypedValue.COMPLEX_UNIT_PX, 30f);
            TextView open = makeOpenStyleButton("Open");
            row.addView(label, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            row.addView(open, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            View.OnClickListener openDict = new View.OnClickListener() {
                @Override public void onClick(View v) {
                    closeFontDialog();
                    main.postDelayed(new Runnable() {
                        @Override public void run() { showDictionariesPopup(); }
                    }, 220);
                }
            };
            open.setOnClickListener(openDict);
            row.setOnClickListener(openDict);
            root.addView(divider, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, Math.max(1, dp(1))));
            root.addView(row, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            if (fontPage1Height <= 0) {
                int w = switcher.getWidth() > 0 ? switcher.getWidth() : getResources().getDisplayMetrics().widthPixels;
                int h = root.getPaddingTop() + root.getPaddingBottom();
                for (int i = 0; i < root.getChildCount(); i++) {
                    View child = root.getChildAt(i);
                    if (child == null || child.getVisibility() == View.GONE) continue;
                    ViewGroup.LayoutParams clp = child.getLayoutParams();
                    int ch;
                    if (clp != null && clp.height > 0) {
                        ch = clp.height;
                    } else {
                        int cw = clp != null && clp.width > 0 ? clp.width : w;
                        if (clp != null && clp.width == ViewGroup.LayoutParams.MATCH_PARENT) cw = w;
                        child.measure(View.MeasureSpec.makeMeasureSpec(cw, View.MeasureSpec.EXACTLY),
                                View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED));
                        ch = child.getMeasuredHeight();
                    }
                    h += ch;
                    if (clp instanceof ViewGroup.MarginLayoutParams) {
                        ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) clp;
                        h += mlp.topMargin + mlp.bottomMargin;
                    }
                }
                ViewGroup.LayoutParams slp = switcher.getLayoutParams();
                if (h > 0 && slp != null) {
                    slp.height = h;
                    switcher.setLayoutParams(slp);
                    fontPage1Height = h;
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "inject dictionary row failed", t);
        }
    }

    private void loadUserFonts() {
        List<UserFonts.Entry> scannedFonts = UserFonts.list(this);
        fontDialogUserFonts = new ArrayList<UserFonts.Entry>();
        if (scannedFonts != null) {
            for (int fi = 0; fi < scannedFonts.size(); fi++) {
                UserFonts.Entry entry = scannedFonts.get(fi);
                boolean dup = false;
                for (int fj = 0; fj < fontDialogUserFonts.size(); fj++) {
                    if (fontDialogUserFonts.get(fj).family.equalsIgnoreCase(entry.family)) {
                        dup = true;
                        break;
                    }
                }
                if (!dup) fontDialogUserFonts.add(entry);
            }
        }
    }

    private String[] combinedFontNames(String[] stockNames) {
        if (fontDialogUserFonts == null || fontDialogUserFonts.isEmpty()) return stockNames;
        String[] combined = new String[stockNames.length + fontDialogUserFonts.size()];
        System.arraycopy(stockNames, 0, combined, 0, stockNames.length);
        for (int ui = 0; ui < fontDialogUserFonts.size(); ui++) {
            combined[stockNames.length + ui] = "user://" + fontDialogUserFonts.get(ui).path;
        }
        return combined;
    }

    private void refreshUserFonts() {
        try {
            if (fontDialogStockNames == null || fontDialogGrid == null) return;
            loadUserFonts();
            fontDialogNames = combinedFontNames(fontDialogStockNames);
            fontPageIndex = 0;
            buildFontSelectPage(fontDialogClickListener);
            Dialog d = findFontDialog();
            if (d != null) applyUserFontLabel(d);
        } catch (Throwable t) {
            Log.w(TAG, "refresh user fonts failed", t);
        }
    }

    private void setupFontSelectPage(final Dialog d) {
        try {
            View switcherV = d.findViewById(getId("font_settings_viewswitcher"));
            if (!(switcherV instanceof ViewGroup)) return;
            final ViewGroup switcher = (ViewGroup) switcherV;
            if (switcher.getChildCount() < 2) return;
            View page2V = switcher.getChildAt(1);
            if (!(page2V instanceof LinearLayout)) return;
            final LinearLayout page2 = (LinearLayout) page2V;

            final View more = d.findViewById(getId("font_settings_font_more_area"));
            final View.OnClickListener openListener = new View.OnClickListener() {
                @Override public void onClick(View v) {
                    try {
                        if (switcher instanceof android.widget.ViewSwitcher) {
                            ((android.widget.ViewSwitcher) switcher).showNext();
                        }
                        applyFontSelectHeight(true);
                    } catch (Throwable t) {
                        Log.w(TAG, "open font page failed", t);
                    }
                }
            };

            if (page2.findViewWithTag("tolino_font_select_page") != null) {
                if (more != null) more.setOnClickListener(openListener);
                ViewGroup.LayoutParams rlp = page2.getLayoutParams();
                if (rlp != null && rlp.width != ViewGroup.LayoutParams.MATCH_PARENT) {
                    rlp.width = ViewGroup.LayoutParams.MATCH_PARENT;
                    page2.setLayoutParams(rlp);
                }
                refreshUserFonts();
                return;
            }

            String[] names = null;
            try {
                Field nf = d.getClass().getDeclaredField("displayNames");
                nf.setAccessible(true);
                names = (String[]) nf.get(d);
            } catch (Throwable ignored) {}
            if (names == null || names.length == 0) return;
            fontDialogStockNames = names;
            loadUserFonts();
            names = combinedFontNames(names);

            Object clickObj = null;
            try {
                Field cf = d.getClass().getDeclaredField("fontFaceOnClickListener");
                cf.setAccessible(true);
                clickObj = cf.get(d);
            } catch (Throwable ignored) {}
            final View.OnClickListener fontClickListener = clickObj instanceof View.OnClickListener
                    ? (View.OnClickListener) clickObj : null;
            fontDialogClickListener = fontClickListener;
            List moreList = null;
            try {
                Field mf = d.getClass().getDeclaredField("moreFontFaceButtons");
                mf.setAccessible(true);
                moreList = (List) mf.get(d);
            } catch (Throwable ignored) {}

            fontDialogSwitcher = switcher;
            fontDialogPage2 = page2;
            fontDialogNames = names;
            fontDialogMoreButtons = moreList;
            fontPageIndex = 0;

            ViewGroup.LayoutParams rlp = page2.getLayoutParams();
            if (rlp != null) {
                rlp.width = ViewGroup.LayoutParams.MATCH_PARENT;
                page2.setLayoutParams(rlp);
            }
            page2.setTag("tolino_font_select_page");
            for (int i = 0; i < page2.getChildCount(); i++) page2.getChildAt(i).setVisibility(View.GONE);

            LinearLayout backRow = new LinearLayout(this);
            backRow.setOrientation(LinearLayout.HORIZONTAL);
            backRow.setGravity(Gravity.CENTER_VERTICAL);
            backRow.setPadding(dp(30), dp(10), dp(30), dp(10));
            backRow.setTag("tolino_font_select_back");
            backRow.setClickable(true);
            backRow.setFocusable(true);
            ImageView backIcon = new ImageView(this);
            int iconId = getResources().getIdentifier("ic_font_back", "drawable", getPackageName());
            if (iconId != 0) backIcon.setImageResource(iconId);
            backRow.addView(backIcon, new LinearLayout.LayoutParams(dp(26), dp(26)));
            TextView backLabel = new TextView(this);
            backLabel.setText("Back");
            backLabel.setTextColor(Color.BLACK);
            Typeface backTf = null;
            TextView backTpl = stockLabelTemplate();
            if (backTpl != null) backTf = backTpl.getTypeface();
            if (backTf == null) backTf = Typeface.create("sans-serif", Typeface.NORMAL);
            backLabel.setTypeface(backTf);
            backLabel.setTextSize(TypedValue.COMPLEX_UNIT_PX, 30f);
            LinearLayout.LayoutParams backLabelLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            backLabelLp.leftMargin = dp(10);
            backRow.addView(backLabel, backLabelLp);
            backRow.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    try {
                        if (switcher instanceof android.widget.ViewSwitcher) {
                            ((android.widget.ViewSwitcher) switcher).showPrevious();
                        }
                        applyFontSelectHeight(false);
                    } catch (Throwable t) {
                        Log.w(TAG, "font back failed", t);
                    }
                }
            });
            page2.addView(backRow, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            ScrollView scroll = new ScrollView(this);
            fontDialogGrid = new LinearLayout(this);
            fontDialogGrid.setOrientation(LinearLayout.VERTICAL);
            fontDialogGrid.setPadding(dp(30), dp(6), dp(30), dp(10));
            scroll.addView(fontDialogGrid, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            page2.addView(scroll, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            int layoutId = getResources().getIdentifier("dialog_font_settings_page_two_ng", "layout", getPackageName());
            fontDialogButtons = new ArrayList<TelekomRadioButton>();
            if (layoutId != 0) {
                for (int copy = 0; copy < 2; copy++) {
                    View inflated = getLayoutInflater().inflate(layoutId, null, false);
                    collectFontButtons(inflated, fontDialogButtons);
                }
            }

            int pageCount = (names.length + FONTS_PER_PAGE - 1) / FONTS_PER_PAGE;
            if (pageCount > 1) {
                LinearLayout pager = new LinearLayout(this);
                pager.setOrientation(LinearLayout.HORIZONTAL);
                pager.setGravity(Gravity.CENTER_VERTICAL);
                pager.setPadding(dp(30), dp(6), dp(30), dp(6));
                TextView prev = makeTextButton("<", 30f, new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        if (fontPageIndex > 0) {
                            fontPageIndex--;
                            buildFontSelectPage(fontClickListener);
                            applyFontSelectHeight(true);
                        }
                    }
                });
                TextView next = makeTextButton(">", 30f, new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        int pc = (fontDialogNames.length + FONTS_PER_PAGE - 1) / FONTS_PER_PAGE;
                        if (fontPageIndex < pc - 1) {
                            fontPageIndex++;
                            buildFontSelectPage(fontClickListener);
                            applyFontSelectHeight(true);
                        }
                    }
                });
                fontDialogPageLabel = new TextView(this);
                fontDialogPageLabel.setTextColor(Color.BLACK);
                fontDialogPageLabel.setTypeface(Typeface.create("serif", Typeface.NORMAL));
                fontDialogPageLabel.setTextSize(TypedValue.COMPLEX_UNIT_PX, 30f);
                fontDialogPageLabel.setGravity(Gravity.CENTER);
                pager.addView(prev, new LinearLayout.LayoutParams(dp(50), dp(44)));
                pager.addView(fontDialogPageLabel, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
                pager.addView(next, new LinearLayout.LayoutParams(dp(50), dp(44)));
                page2.addView(pager, new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            }

            if (more != null) more.setOnClickListener(openListener);
            buildFontSelectPage(fontClickListener);
        } catch (Throwable t) {
            Log.w(TAG, "setup font select page failed", t);
        }
    }

    private void collectFontButtons(View v, List<TelekomRadioButton> out) {
        if (out == null || v == null) return;
        if (v instanceof TelekomRadioButton) {
            out.add((TelekomRadioButton) v);
            return;
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) collectFontButtons(g.getChildAt(i), out);
        }
    }

    private void buildFontSelectPage(View.OnClickListener fontClickListener) {
        try {
            if (fontDialogGrid == null || fontDialogNames == null) return;
            final Dialog d = findFontDialog();
            String currentName = null;
            Object settingsObj = findFieldValue(d, "currentFontSettings");
            if (settingsObj instanceof DocumentFontSettings) {
                try {
                    FontType ct = ((DocumentFontSettings) settingsObj).getFontType();
                    if (ct != null) currentName = ct.getDisplayName();
                } catch (Throwable ignored) {}
            }
            String activeUser = getUserFontFamily();
            if (activeUser.length() > 0) currentName = null;
            fontDialogGrid.removeAllViews();
            int start = fontPageIndex * FONTS_PER_PAGE;
            int count = Math.min(FONTS_PER_PAGE, fontDialogNames.length - start);
            int rows = (count + 1) / 2;
            for (int r = 0; r < rows; r++) {
                LinearLayout row = new LinearLayout(this);
                row.setOrientation(LinearLayout.HORIZONTAL);
                row.setGravity(Gravity.CENTER_VERTICAL);
                for (int c = 0; c < 2; c++) {
                    int slot = r * 2 + c;
                    if (slot < count && fontDialogButtons != null && slot < fontDialogButtons.size()) {
                        TelekomRadioButton b = fontDialogButtons.get(slot);
                        String key = fontDialogNames[start + slot];
                        if (key != null && key.startsWith("user://")) {
                            bindUserFontButton(d, b, key.substring(7), activeUser, fontClickListener);
                        } else {
                            bindFontButton(d, b, key, currentName, fontClickListener);
                        }
                        if (b.getParent() instanceof ViewGroup) ((ViewGroup) b.getParent()).removeView(b);
                        row.addView(b, new LinearLayout.LayoutParams(0, dp(58), 1f));
                    } else {
                        View spacer = new View(this);
                        row.addView(spacer, new LinearLayout.LayoutParams(0, dp(58), 1f));
                    }
                }
                fontDialogGrid.addView(row, new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, dp(58)));
            }
            if (fontDialogPageLabel != null) {
                int pc = (fontDialogNames.length + FONTS_PER_PAGE - 1) / FONTS_PER_PAGE;
                fontDialogPageLabel.setText("Page " + (fontPageIndex + 1) + "/" + pc);
            }
        } catch (Throwable t) {
            Log.w(TAG, "build font select page failed", t);
        }
    }

    private void bindFontButton(Dialog d, TelekomRadioButton b, String keyName, String currentName,
            View.OnClickListener fontClickListener) {
        b.setVisibility(View.VISIBLE);
        b.setSingleLine(true);
        b.setEllipsize(TextUtils.TruncateAt.END);
        b.setTextColor(Color.BLACK);
        FontType ft = null;
        try {
            java.util.Map<String, FontType> map = FontType.getUserfontsMap();
            if (map != null) ft = map.get(keyName);
        } catch (Throwable ignored) {}
        if (ft == null) {
            try { ft = FontType.forDisplayString(keyName); } catch (Throwable ignored) {}
        }
        String label = keyName;
        if (ft != null) {
            try {
                String dn = ft.getDisplayName();
                if (dn != null && !dn.isEmpty()) label = dn;
            } catch (Throwable ignored) {}
            try {
                Typeface tf = ft.getTypeface();
                if (tf != null) b.setTypeface(tf);
            } catch (Throwable ignored) {}
            try { applyStockFontButtonSize(d, ft, b); } catch (Throwable ignored) {}
        }
        b.setOrigText(label);
        b.setText(label);
        b.setChecked(label.equals(currentName));
        final View.OnClickListener stockListener = fontClickListener;
        b.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                clearUserFontPref();
                if (stockListener != null) stockListener.onClick(v);
                Dialog cur = findFontDialog();
                if (cur != null && cur.isShowing()) {
                    try { cur.dismiss(); } catch (Throwable ignored) {}
                }
            }
        });
        if (fontDialogMoreButtons != null && !fontDialogMoreButtons.contains(b)) {
            try { fontDialogMoreButtons.add(b); } catch (Throwable ignored) {}
        }
    }

    private String getUserFontFamily() {
        try {
            String v = getSharedPreferences(READER_PREFS, MODE_PRIVATE).getString("user_font", "");
            return v == null ? "" : v;
        } catch (Throwable t) {
            return "";
        }
    }

    private void clearUserFontPref() {
        try {
            getSharedPreferences(READER_PREFS, MODE_PRIVATE).edit()
                    .putString("user_font", "").putString("user_font_path", "").commit();
        } catch (Throwable ignored) {}
    }

    private void applyUserFontLabel(Dialog d) {
        String uf = getUserFontFamily();
        if (d == null || uf.length() == 0) return;
        try {
            View v = d.findViewById(getId("font_settings_font_more_label"));
            if (v instanceof TextView) ((TextView) v).setText(uf);
        } catch (Throwable ignored) {}
    }

    private void bindUserFontButton(Dialog d, TelekomRadioButton b, String path, String activeUser,
            View.OnClickListener stockListener) {
        b.setVisibility(View.VISIBLE);
        b.setSingleLine(true);
        b.setEllipsize(TextUtils.TruncateAt.END);
        b.setTextColor(Color.BLACK);
        b.setTextSize(TypedValue.COMPLEX_UNIT_PX, 24f);
        UserFonts.Entry entry = null;
        if (fontDialogUserFonts != null) {
            for (int i = 0; i < fontDialogUserFonts.size(); i++) {
                if (fontDialogUserFonts.get(i).path.equals(path)) {
                    entry = fontDialogUserFonts.get(i);
                    break;
                }
            }
        }
        String label = entry != null ? entry.display : new File(path).getName();
        Typeface tf = entry != null ? UserFonts.typeface(entry) : null;
        if (tf != null) b.setTypeface(tf);
        b.setOrigText(label);
        b.setText(label);
        b.setChecked(label.equals(activeUser));
        final UserFonts.Entry chosen = entry;
        b.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                if (chosen == null) return;
                try {
                    getSharedPreferences(READER_PREFS, MODE_PRIVATE).edit()
                            .putString("user_font", chosen.family)
                            .putString("user_font_path", chosen.path).commit();
                } catch (Throwable ignored) {}
                Dialog cur = findFontDialog();
                applyUserFontLabel(cur);
                applyCurrentStyle();
                if (cur != null && cur.isShowing()) {
                    try { cur.dismiss(); } catch (Throwable ignored) {}
                }
            }
        });
    }

    private void applyStockFontButtonSize(Dialog d, FontType ft, TelekomRadioButton b) throws Exception {
        if (d == null) return;
        Method[] methods = d.getClass().getDeclaredMethods();
        for (int i = 0; i < methods.length; i++) {
            Method m = methods[i];
            if (!"setFontFaceButtonSize".equals(m.getName())) continue;
            Class<?>[] pt = m.getParameterTypes();
            if (pt.length == 2 && pt[0].isInstance(ft) && pt[1].isInstance(b)) {
                m.setAccessible(true);
                m.invoke(d, ft, b);
                return;
            }
        }
    }

    private void applyFontSelectHeight(boolean page2) {
        try {
            if (fontDialogSwitcher == null || fontDialogPage2 == null) return;
            ViewGroup.LayoutParams lp = fontDialogSwitcher.getLayoutParams();
            if (lp == null || lp.height <= 0) return;
            if (fontPage1Height <= 0) fontPage1Height = lp.height;
            int target;
            if (page2) {
                int w = fontDialogSwitcher.getWidth();
                if (w <= 0) w = getResources().getDisplayMetrics().widthPixels;
                int maxH = fontPage1Height > 0 ? fontPage1Height
                        : getResources().getDisplayMetrics().heightPixels - dp(120);
                fontDialogPage2.measure(
                        View.MeasureSpec.makeMeasureSpec(w, View.MeasureSpec.EXACTLY),
                        View.MeasureSpec.makeMeasureSpec(maxH, View.MeasureSpec.AT_MOST));
                target = fontDialogPage2.getMeasuredHeight();
                if (target <= 0) return;
                if (target > maxH) target = maxH;
            } else {
                target = fontPage1Height;
            }
            if (lp.height != target) {
                lp.height = target;
                fontDialogSwitcher.setLayoutParams(lp);
            }
            fontDialogSwitcher.requestLayout();
        } catch (Throwable t) {
            Log.w(TAG, "font select height failed", t);
        }
    }

    private void resetFontSelectPage(Dialog d) {
        try {
            if (fontDialogSwitcher == null) return;
            if (fontDialogSwitcher instanceof android.widget.ViewSwitcher) {
                android.widget.ViewSwitcher sw = (android.widget.ViewSwitcher) fontDialogSwitcher;
                if (sw.getDisplayedChild() != 0) sw.showPrevious();
            }
            ViewGroup.LayoutParams lp = fontDialogSwitcher.getLayoutParams();
            if (lp != null && fontPage1Height > 0 && lp.height != fontPage1Height) {
                lp.height = fontPage1Height;
                fontDialogSwitcher.setLayoutParams(lp);
                fontDialogSwitcher.requestLayout();
            }

        } catch (Throwable ignored) {}
    }

    private static Object findFieldValue(Dialog d, String name) {
        if (d == null) return null;
        Class<?> c = d.getClass();
        while (c != null && c != Object.class) {
            try {
                Field f = c.getDeclaredField(name);
                f.setAccessible(true);
                return f.get(d);
            } catch (NoSuchFieldException ignored) {
            } catch (Throwable t) {
                return null;
            }
            c = c.getSuperclass();
        }
        return null;
    }

    private Dialog findFontDialog() {
        return findDialogField("fontSettingsDialog");
    }

    private Dialog findDialogField(String name) {
        Class<?> c = getClass();
        while (c != null && c != Object.class) {
            try {
                Field f = c.getDeclaredField(name);
                f.setAccessible(true);
                Object v = f.get(this);
                if (v instanceof Dialog) return (Dialog) v;
            } catch (NoSuchFieldException ignored) {
            } catch (Throwable t) {
                return null;
            }
            c = c.getSuperclass();
        }
        return null;
    }

    private void closeFontDialog() {
        try {
            Dialog d = findFontDialog();
            if (d == null || !d.isShowing()) return;
            View close = d.findViewById(getId("viewer_menu_context_menu_font_close_button"));
            if (close != null) close.performClick();
            else d.dismiss();
        } catch (Throwable t) {
            Log.w(TAG, "close font dialog failed", t);
        }
    }

    private void showDictionariesPopup() {
        if (webviewBox == null) return;
        clearSelection();
        List<DictionaryStore.Info> infos = DictionaryStore.list(this);
        if (openPopup("Dictionaries") == null) return;
        final int gen = popupSession;
        LinearLayout list = new LinearLayout(this);
        list.setOrientation(LinearLayout.VERTICAL);
        list.setPadding(0, dp(4), 0, dp(8));
        if (infos.isEmpty()) {
            TextView tv = new TextView(this);
            tv.setText("No dictionaries found.\n\nCopy StarDict files (.ifo, .idx and .dict or .dict.dz) to:\n"
                    + DictionaryStore.dictDir().getAbsolutePath());
            tv.setTextColor(Color.BLACK);
            tv.setTypeface(normalTypeface());
            tv.setTextSize(TypedValue.COMPLEX_UNIT_PX, 22f);
            tv.setLineSpacing(4f, 1.0f);
            tv.setPadding(dp(20), dp(14), dp(20), dp(14));
            list.addView(tv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        } else {
            for (int i = 0; i < infos.size(); i++) {
                final DictionaryStore.Info info = infos.get(i);
                final int index = i;
                if (i > 0) list.addView(makeDivider(false));
                LinearLayout row = new LinearLayout(this);
                row.setOrientation(LinearLayout.HORIZONTAL);
                row.setGravity(Gravity.CENTER_VERTICAL);
                row.setPadding(dp(20), dp(8), dp(20), dp(8));
                TextView name = new TextView(this);
                name.setText(info.bookName);
                name.setTextColor(Color.BLACK);
                name.setTypeface(normalTypeface());
                name.setTextSize(TypedValue.COMPLEX_UNIT_PX, 22f);
                name.setSingleLine(true);
                name.setEllipsize(TextUtils.TruncateAt.END);
                row.addView(name, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
                if (index > 0) {
                    TextView up = makeTextButton("Up", 20f, new View.OnClickListener() {
                        @Override public void onClick(View v) {
                            DictionaryStore.move(NativeReaderActivity.this, info.base, -1);
                            if (gen == popupSession) showDictionariesPopup();
                        }
                    });
                    up.setTypeface(normalTypeface());
                    up.setPadding(dp(10), dp(6), dp(10), dp(6));
                    row.addView(up);
                }
                if (index < infos.size() - 1) {
                    TextView down = makeTextButton("Down", 20f, new View.OnClickListener() {
                        @Override public void onClick(View v) {
                            DictionaryStore.move(NativeReaderActivity.this, info.base, 1);
                            if (gen == popupSession) showDictionariesPopup();
                        }
                    });
                    down.setTypeface(normalTypeface());
                    down.setPadding(dp(10), dp(6), dp(10), dp(6));
                    row.addView(down);
                }
                TextView state = makeTextButton(info.enabled ? "On" : "Off", 20f, new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        DictionaryStore.setEnabled(NativeReaderActivity.this, info.base, !info.enabled);
                        if (gen == popupSession) showDictionariesPopup();
                    }
                });
                state.setTypeface(Typeface.create(normalTypeface(), info.enabled ? Typeface.BOLD : Typeface.NORMAL));
                state.setPadding(dp(12), dp(6), dp(12), dp(6));
                row.addView(state);
                list.addView(row, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            }
        }
        list.addView(makeDivider(false));
        LinearLayout dlRow = new LinearLayout(this);
        dlRow.setOrientation(LinearLayout.HORIZONTAL);
        dlRow.setGravity(Gravity.CENTER_VERTICAL);
        dlRow.setPadding(dp(20), dp(8), dp(20), dp(8));
        dlRow.setClickable(true);
        dlRow.setFocusable(true);
        TextView dlLabel = new TextView(this);
        dlLabel.setText("Download dictionaries");
        dlLabel.setTextColor(Color.BLACK);
        dlLabel.setTypeface(normalTypeface());
        dlLabel.setTextSize(TypedValue.COMPLEX_UNIT_PX, 30f);
        dlLabel.setSingleLine(true);
        dlLabel.setEllipsize(TextUtils.TruncateAt.END);
        dlRow.addView(dlLabel, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        TextView dlOpen = makeOpenStyleButton("Open");
        dlRow.addView(dlOpen);
        View.OnClickListener dlClick = new View.OnClickListener() {
            @Override public void onClick(View v) { showDownloadDictionariesPopup(); }
        };
        dlOpen.setOnClickListener(dlClick);
        dlRow.setOnClickListener(dlClick);
        list.addView(dlRow, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        ScrollView scroll = new ScrollView(this);
        scroll.addView(list, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        popupPanel.addView(scroll, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        int panelW = popupPanel.getLayoutParams() != null && popupPanel.getLayoutParams().width > 0
                ? popupPanel.getLayoutParams().width
                : Math.min(dp(480), getResources().getDisplayMetrics().widthPixels - dp(28));
        list.measure(View.MeasureSpec.makeMeasureSpec(panelW, View.MeasureSpec.AT_MOST),
                View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED));
        int vh = webviewBox.getHeight();
        if (vh <= 0) vh = getResources().getDisplayMetrics().heightPixels;
        int maxH = Math.max(dp(120), vh - dp(190));
        int h = Math.min(list.getMeasuredHeight(), maxH);
        LinearLayout.LayoutParams slp = (LinearLayout.LayoutParams) scroll.getLayoutParams();
        slp.height = h;
        scroll.setLayoutParams(slp);
    }

    private void showDownloadDictionariesPopup() {
        if (webviewBox == null) return;
        clearSelection();
        if (openPopup("Download dictionaries") == null) return;
        LinearLayout list = new LinearLayout(this);
        list.setOrientation(LinearLayout.VERTICAL);
        list.setPadding(0, dp(4), 0, dp(8));
        for (int i = 0; i < DictionaryDownloader.ITEMS.length; i++) {
            final DictionaryDownloader.Item item = DictionaryDownloader.ITEMS[i];
            if (i > 0) list.addView(makeDivider(false));
            boolean installed = DictionaryDownloader.isInstalled(item);
            LinearLayout row = new LinearLayout(this);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setPadding(dp(20), dp(8), dp(20), dp(8));
            LinearLayout texts = new LinearLayout(this);
            texts.setOrientation(LinearLayout.VERTICAL);
            TextView name = new TextView(this);
            name.setText(item.name);
            name.setTextColor(Color.BLACK);
            name.setTypeface(normalTypeface());
            name.setTextSize(TypedValue.COMPLEX_UNIT_PX, 22f);
            name.setSingleLine(true);
            name.setEllipsize(TextUtils.TruncateAt.END);
            texts.addView(name);
            TextView detail = new TextView(this);
            detail.setText(item.detail);
            detail.setTextColor(Color.BLACK);
            detail.setTypeface(normalTypeface());
            detail.setTextSize(TypedValue.COMPLEX_UNIT_PX, 18f);
            texts.addView(detail);
            row.addView(texts, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            TextView action = makeOpenStyleButton(installed ? "Installed" : "Download");
            row.addView(action);
            if (!installed) {
                View.OnClickListener dlAction = new View.OnClickListener() {
                    @Override public void onClick(View v) { startDictionaryDownload(item); }
                };
                action.setOnClickListener(dlAction);
                row.setClickable(true);
                row.setFocusable(true);
                row.setOnClickListener(dlAction);
            } else {
                action.setClickable(false);
            }
            list.addView(row, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        }
        ScrollView scroll = new ScrollView(this);
        scroll.addView(list, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        popupPanel.addView(scroll, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        int panelW = popupPanel.getLayoutParams() != null && popupPanel.getLayoutParams().width > 0
                ? popupPanel.getLayoutParams().width
                : Math.min(dp(480), getResources().getDisplayMetrics().widthPixels - dp(28));
        list.measure(View.MeasureSpec.makeMeasureSpec(panelW, View.MeasureSpec.AT_MOST),
                View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED));
        int vh = webviewBox.getHeight();
        if (vh <= 0) vh = getResources().getDisplayMetrics().heightPixels;
        int maxH = Math.max(dp(120), vh - dp(190));
        int h = Math.min(list.getMeasuredHeight(), maxH);
        LinearLayout.LayoutParams slp = (LinearLayout.LayoutParams) scroll.getLayoutParams();
        slp.height = h;
        scroll.setLayoutParams(slp);
    }

    private void startDictionaryDownload(final DictionaryDownloader.Item item) {
        if (dictDownloadBusy) {
            createTextPopup("Download dictionary", "A download is already in progress.");
            return;
        }
        final int gen = createTextPopup("Download dictionary", "Downloading " + item.name + "...");
        if (gen < 0) return;
        dictDownloadBusy = true;
        final int[] lastPct = {-2};
        DictionaryDownloader.download(this, item, new DictionaryDownloader.Listener() {
            @Override public void onProgress(int percent) {
                if (gen != popupSession) return;
                if (percent == lastPct[0]) return;
                lastPct[0] = percent;
                String body = "Downloading " + item.name + "...";
                if (percent >= 0) body += "\n\n" + percent + "%";
                setPopupBody(body);
            }
            @Override public void onDone(boolean ok, String message) {
                dictDownloadBusy = false;
                if (gen != popupSession) return;
                if (ok) showDictionariesPopup();
                else setPopupBody("Download failed.\n\n" + message);
            }
        });
    }

    @Override
    public boolean onKeyUp(int keyCode, KeyEvent event) {
        // BasicViewerActivity.onKeyUp closes the reader on KEYCODE_BACK before
        // onBackPressed is called, so intercept Back while a popup or selection is open.
        if (keyCode == KeyEvent.KEYCODE_BACK) {
            if (popupLayer != null) {
                dismissPopup();
                return true;
            }
            if (selecting) {
                clearSelection();
                return true;
            }
        }
        return super.onKeyUp(keyCode, event);
    }

    @Override
    public void onBackPressed() {
        if (popupLayer != null) {
            dismissPopup();
            return;
        }
        if (selecting) {
            clearSelection();
            return;
        }
        super.onBackPressed();
    }

    @Override
    public int getCurrentPageNumber() {
        return pageCount > 0 ? currentPage0 + 1 : 0;
    }

    @Override
    public double getPageCount() {
        return pageCount;
    }

    @Override
    public String getCurrentPageLocation() {
        return "native:" + currentPage0;
    }

    @Override
    public void navigateToPage(double page) {
        goToPage0((int) Math.floor(page));
    }

    @Override
    public void navigateToPage(double page, boolean flag) {
        navigateToPage(page);
    }

    @Override
    public void onPageSelectedFromSeekbar(double page) {
        navigateToPage(page);
    }

    @Override
    public void navigateToLocation(String location) {
        navigateToLocation(location, false);
    }

    @Override
    public void navigateToLocation(String location, Runnable runnable) {
        navigateToLocation(location, false);
        if (runnable != null) runnable.run();
    }

    @Override
    public void navigateToLocation(String location, boolean flag) {
        if (location == null) return;
        int page0 = -1;
        if (location.startsWith("native:")) {
            try { page0 = Integer.parseInt(location.substring(7)); } catch (Throwable ignored) {}
        }
        if (page0 >= 0) goToPage0(page0);
    }

    @Override
    protected void nextPage() {
        if (leftHandModeActivated) goToPage0(currentPage0 - 1);
        else goToPage0(currentPage0 + 1);
    }

    @Override
    public void previousPage() {
        if (leftHandModeActivated) goToPage0(currentPage0 + 1);
        else goToPage0(currentPage0 - 1);
    }

    @Override
    protected void onTriggeredPageTurn(boolean forward) {
        if (!forward) return;
        if (leftHandModeActivated) previousPage();
        else nextPage();
    }

    private void goToPage0(final int target) {
        if (!opened || pageCount <= 0) return;
        clearSelection();
        dismissPopup();
        int p = Math.max(0, Math.min(pageCount - 1, target));
        if (p == currentPage0) return;
        currentPage0 = p;
        Bitmap cached = pageCache.get(p);
        if (cached != null && !cached.isRecycled()) {
            if (pageView != null) pageView.setPage(cached, p == 0 && coverBitmap != null, p + 1, pageCount);
            handlePageDisplay(p, true, false);
            updateChromeAndMenu();
            return;
        }
        final int gen = ++requestGen;
        final long t0 = SystemClock.uptimeMillis();
        worker.execute(new Runnable() {
            @Override
            public void run() {
                try {
                    if (engine == null) return;
                    engine.setBatteryState(batteryState(getApplicationContext()));
                    Bitmap cover = p == 0 ? getCoverBitmap(renderW, renderH) : null;
                    byte[] rgba = cover != null ? null : engine.renderPage(p);
                    RenderResult r = new RenderResult();
                    r.rgba = rgba;
                    r.bitmap = cover != null ? applyLook(cover) : toBitmap(rgba, renderW, renderH);
                    r.page0 = p;
                    r.pages = pageCount;
                    r.w = renderW;
                    r.h = renderH;
                    r.renderMs = SystemClock.uptimeMillis() - t0;
                    r.pageTurn = true;
                    postRender(r, gen);
                } catch (Throwable t) {
                    Log.e(TAG, "render failed", t);
                    postError("Page render failed: " + t.getMessage(), gen);
                }
            }
        });
    }

    private void postRender(final RenderResult r, final int gen) {
        main.post(new Runnable() {
            @Override
            public void run() {
                if (destroyed) return;
                if (r.bitmap != null && !r.bitmap.isRecycled()) pageCache.put(r.page0, r.bitmap);
                if (gen != requestGen) return;
                if (activeStyle != null && r.rgba != null) {
                    NativeReaderPreloader.noteOpenedPage(bookPath, activeStyle, pageCount, r.page0, r.rgba);
                }
                if (pageView != null) pageView.setPage(r.bitmap, r.page0 == 0 && r.rgba == null, r.page0 + 1, pageCount);
                handlePageDisplay(r.page0, r.pageTurn, r.fullRefreshAfter);
                Log.i(TAG, "page=" + (r.page0 + 1) + "/" + pageCount + " renderMs=" + r.renderMs);
                updateChromeAndMenu();
            }
        });
    }

    @Override
    public boolean isAfterLastPage() {
        return pageCount > 0 && currentPage0 >= pageCount - 1;
    }

    @Override
    protected boolean isOnDocumentEndPosition() {
        if (pageCount <= 0) return false;
        return getCurrentPageNumber() >= pageCount - 4;
    }

    @Override
    protected boolean isTapEnabled() {
        return touchEnabled;
    }

    @Override
    public List getTocList() {
        List<BeanTocEntry> l = tocList;
        return l == null ? new ArrayList<BeanTocEntry>() : l;
    }

    @Override
    public int getSizeOfTocList() {
        List<BeanTocEntry> l = tocList;
        return l == null ? 0 : l.size();
    }

    private int chapterIndexForPage(int page0) {
        List<BeanTocEntry> l = tocList;
        if (l == null || l.isEmpty()) return 0;
        int idx = 0;
        for (int i = 0; i < l.size(); i++) {
            double p = l.get(i).getTocPage();
            int entry0 = (int) Math.round(p);
            if (entry0 <= page0) idx = i;
            else break;
        }
        return idx;
    }

    @Override
    public int getCurrentChapterTocListIndex() {
        return chapterIndexForPage(currentPage0);
    }

    @Override
    public String getCurrentChapterTitle() {
        List<BeanTocEntry> l = tocList;
        if (l == null || l.isEmpty()) return "";
        int idx = chapterIndexForPage(currentPage0);
        String t = l.get(idx).getTocText();
        return t == null ? "" : t;
    }

    @Override
    public int getNextChapter() {
        List<BeanTocEntry> l = tocList;
        if (l == null || l.isEmpty()) return 0;
        int idx = chapterIndexForPage(currentPage0);
        return idx < l.size() - 1 ? idx + 1 : idx;
    }

    @Override
    public int getPreviousChapter() {
        List<BeanTocEntry> l = tocList;
        if (l == null || l.isEmpty()) return 0;
        int idx = chapterIndexForPage(currentPage0);
        return idx > 0 ? idx - 1 : 0;
    }

    @Override
    public int getRemainingPages() {
        List<BeanTocEntry> l = tocList;
        if (pageCount <= 0) return 0;
        int nextStart = pageCount;
        if (l != null && !l.isEmpty()) {
            int idx = chapterIndexForPage(currentPage0);
            if (idx + 1 < l.size()) {
                nextStart = (int) Math.round(l.get(idx + 1).getTocPage());
            }
        }
        int remaining = nextStart - currentPage0;
        if (remaining < 0) remaining = 0;
        return remaining;
    }

    @Override
    protected void setBookmarkForDeliverable() {
        try {
            BeanDeliverable d = deliverable;
            if (d != null && pageCount > 0) {
                d.setCurrentDisplayedPageNumber(getCurrentPageNumber());
                d.setPageCount(pageCount);
                d.setBookmarkPosition("native:" + currentPage0);
                d.setProgress((float) (currentPage0 + 1) / (float) pageCount);
            }
        } catch (Throwable t) {
            Log.w(TAG, "setBookmark failed", t);
        }
        saveProgress();
    }

    @Override
    protected void finishReader(boolean flag) {
        saveProgress();
        try { setBookmarkForDeliverable(); } catch (Throwable ignored) {}
        syncLastReadToLibrary(true);
        super.finishReader(flag);
    }

    @Override
    protected void onPause() {
        saveProgress();
        syncLastReadToLibrary(true);
        super.onPause();
    }

    // ---- Font settings ----

    @Override
    public void onFontChanged(String fontName, DocumentFontSettings settings, boolean flag) {
        if (settings != null) currentFontSettings = settings;
        applyCurrentStyle();
    }

    @Override
    public void onFontSizeChanged(FontSizeCategory category) {
        if (currentFontSettings == null) {
            try { currentFontSettings = DocumentFontSettings.getDefaultSettings(); } catch (Throwable ignored) {}
        }
        if (currentFontSettings != null && category != null) {
            try { currentFontSettings.setFontSizeCategory(category); } catch (Throwable ignored) {}
        }
        onFontChanged(null, currentFontSettings, false);
    }

    private void applyCurrentStyle() {
        clearSelection();
        dismissPopup();
        if (!opened || bookPath == null || destroyed) {
            if (readStyle() != null) {
                Style s = readStyle();
                if (s.w != renderW || s.h != renderH) {
                    renderW = s.w;
                    renderH = s.h;
                }
            }
            return;
        }
        final Style style = readStyle();
        final boolean reopen = style.w != renderW || style.h != renderH;
        final float fraction = pageCount > 0 ? (currentPage0 + 0.5f) / pageCount : 0f;
        final int gen = ++requestGen;
        final long t0 = SystemClock.uptimeMillis();
        boolean faceChanged = activeStyle != null && activeStyle.face != null
                && style.face != null && !activeStyle.face.equals(style.face);
        showLoading(faceChanged ? ("Changing font..." + (char) 10 + "Please wait")
                : ("Updating page..." + (char) 10 + "Please wait"));
        worker.execute(new Runnable() {
            @Override
            public void run() {
                try {
                    if (engine == null) return;
                    int pages;
                    if (reopen) {
                        pages = engine.openBook(bookPath, style.w, style.h,
                                style.face, style.sizePx, style.linePercent,
                                style.left, style.top, style.right, style.bottom, style.align,
                                style.hyphOn, style.hyphLang, style.indentPct, style.paraPct, style.embeddedStyle);
                    } else {
                        pages = engine.applySettings(style.face, style.sizePx, style.linePercent,
                                style.left, style.top, style.right, style.bottom, style.align,
                                style.hyphOn, style.hyphLang, style.indentPct, style.paraPct, style.embeddedStyle);
                    }
                    if (pages <= 0) throw new RuntimeException("document has no pages after settings change");
                    engine.setGamma(contrastIndex);
                    int target = (int) Math.floor(fraction * pages);
                    if (target < 0) target = 0;
                    if (target >= pages) target = pages - 1;
                    engine.setBatteryState(batteryState(getApplicationContext()));
                    Bitmap cover = target == 0 ? getCoverBitmap(style.w, style.h) : null;
                    byte[] rgba = cover != null ? null : engine.renderPage(target);
                    RenderResult r = new RenderResult();
                    r.rgba = rgba;
                    r.style = style;
                    r.bitmap = cover != null ? applyLook(cover) : toBitmap(rgba, style.w, style.h);
                    r.page0 = target;
                    r.pages = pages;
                    r.toc = engine.getToc();
                    r.w = style.w;
                    r.h = style.h;
                    r.renderMs = SystemClock.uptimeMillis() - t0;
                    Log.i(TAG, "settings applied reopen=" + reopen + " size=" + style.w + "x" + style.h
                            + " face=" + style.face + " px=" + style.sizePx + " line=" + style.linePercent
                            + " align=" + style.align + " pages=" + pages + " target=" + (target + 1)
                            + " hyph=" + style.hyphOn + ":" + style.hyphLang
                            + " indent=" + style.indentPct + " para=" + style.paraPct
                            + " embedded=" + style.embeddedStyle);
                    postSettings(r, gen);
                } catch (Throwable t) {
                    Log.e(TAG, "apply settings failed", t);
                    postError("Font settings failed: " + t.getMessage(), gen);
                }
            }
        });
    }

    private void postSettings(final RenderResult r, final int gen) {
        main.post(new Runnable() {
            @Override
            public void run() {
                if (destroyed || gen != requestGen) return;
                renderW = r.w;
                renderH = r.h;
                pageCount = r.pages;
                currentPage0 = r.page0;
                activeStyle = r.style;
                tocList = parseToc(r.toc);
                lastChapterIndex = chapterIndexForPage(r.page0);
                pageTurnsSinceRefresh = 0;
                pageCache.evictAll();
                hideLoading();
                if (pageView != null) pageView.setPage(r.bitmap, r.page0 == 0 && r.rgba == null, r.page0 + 1, r.pages);
                NativeReaderPreloader.noteOpenedPage(bookPath, r.style, r.pages, r.page0, r.rgba);
                saveLastStyle(r.style);
                Log.i(TAG, "page after settings=" + (currentPage0 + 1) + "/" + pageCount);
                updateChromeAndMenu();
            }
        });
    }

    // ---- Customization: dark mode, contrast, e-ink refresh ----

    @Override
    protected void showInBookLightDialog() {
        super.showInBookLightDialog();
        main.postDelayed(new Runnable() {
            @Override public void run() { injectCustomization(); }
        }, 150);
    }

    private void loadCustomizationPrefs() {
        try {
            SharedPreferences sp = getSharedPreferences(READER_PREFS, MODE_PRIVATE);
            darkMode = stockNightModeEnabled();
            contrastIndex = clampInt(sp.getInt("contrast_index", 15), 0, 56);
            refreshEveryPages = clampInt(sp.getInt("refresh_every_pages", 6), 0, 20);
            refreshEnabled = sp.getBoolean("refresh_enabled", true);
            refreshOnChapter = sp.getBoolean("refresh_on_chapter", false);
            refreshBlackFlash = sp.getBoolean("refresh_black_flash", true);
            hyphOn = sp.getBoolean("hyph_on", true);
            String hl = sp.getString("hyph_lang", "en-US");
            if (hl != null && hl.length() > 0) hyphLang = hl;
            firstIndentPct = nearestOption(INDENT_STEPS, sp.getInt("first_indent", 0));
            paraSpacingPct = nearestOption(PARA_STEPS, sp.getInt("para_spacing", 0));
            embeddedStyleOn = sp.getBoolean("embedded_style", true);
        } catch (Throwable ignored) {}
    }

    private static int clampInt(int v, int lo, int hi) {
        return v < lo ? lo : (v > hi ? hi : v);
    }

    private void saveCustomizationInt(String key, int value) {
        try {
            getSharedPreferences(READER_PREFS, MODE_PRIVATE).edit().putInt(key, value).commit();
        } catch (Throwable ignored) {}
    }

    private void saveCustomizationBoolean(String key, boolean value) {
        try {
            getSharedPreferences(READER_PREFS, MODE_PRIVATE).edit().putBoolean(key, value).commit();
        } catch (Throwable ignored) {}
    }

    private static Object preferencesManager() throws Exception {
        Class<?> c = Class.forName("de.telekom.epub.application.ApplicationPreferencesManager");
        return c.getMethod("getInstance").invoke(null);
    }

    private boolean stockNightModeEnabled() {
        try {
            Class<?> c = Class.forName("de.telekom.epub.application.ApplicationPreferencesManager");
            Object v = c.getMethod("getPrefIsNightmodeEnabled").invoke(preferencesManager());
            return Boolean.TRUE.equals(v);
        } catch (Throwable t) {
            return false;
        }
    }

    private void applySystemNightMode(boolean on) {
        try {
            Class<?> c = Class.forName("de.telekom.epub.application.ApplicationPreferencesManager");
            c.getMethod("setPrefNightmodeEnabled", boolean.class).invoke(preferencesManager(), Boolean.valueOf(on));
        } catch (Throwable t) {
            Log.w(TAG, "night mode pref failed: " + t);
        }
        try {
            Class<?> sh = Class.forName("de.telekom.epub.utils.ScreenHelper");
            sh.getMethod("setNightMode", boolean.class).invoke(null, Boolean.valueOf(on));
            Log.i(TAG, "system night mode=" + on);
        } catch (Throwable t) {
            Log.w(TAG, "night mode screen failed: " + t);
        }
    }

    private void setDarkModeEnabled(boolean on) {
        darkMode = on;
        saveCustomizationBoolean("dark_mode", on);
        applySystemNightMode(on);
        Log.i(TAG, "dark mode=" + on);
        rerenderCurrentPage();
    }

    private void setContrastIndex(int index) {
        index = clampInt(index, 0, 56);
        if (index == contrastIndex) return;
        contrastIndex = index;
        saveCustomizationInt("contrast_index", index);
        Log.i(TAG, "contrast index=" + index);
        rerenderCurrentPage();
    }

    private void setRefreshEnabled(boolean on) {
        refreshEnabled = on;
        saveCustomizationBoolean("refresh_enabled", on);
        Log.i(TAG, "full refresh enabled=" + on);
        syncCustomizeUi();
    }

    private void setRefreshOnChapter(boolean on) {
        refreshOnChapter = on;
        saveCustomizationBoolean("refresh_on_chapter", on);
        Log.i(TAG, "refresh on chapter=" + on);
    }

    private void setRefreshBlackFlash(boolean on) {
        refreshBlackFlash = on;
        saveCustomizationBoolean("refresh_black_flash", on);
        Log.i(TAG, "black flash=" + on);
    }

    private void rerenderCurrentPage() {
        if (!opened || engine == null || destroyed || pageCount <= 0) return;
        clearSelection();
        final int page0 = currentPage0;
        final int gen = ++requestGen;
        final long t0 = SystemClock.uptimeMillis();
        worker.execute(new Runnable() {
            @Override public void run() {
                try {
                    if (engine == null) return;
                    engine.setGamma(contrastIndex);
                    engine.setBatteryState(batteryState(getApplicationContext()));
                    Bitmap cover = page0 == 0 ? getCoverBitmap(renderW, renderH) : null;
                    byte[] rgba = cover != null ? null : engine.renderPage(page0);
                    RenderResult r = new RenderResult();
                    r.rgba = rgba;
                    r.style = activeStyle;
                    r.bitmap = cover != null ? applyLook(cover) : toBitmap(rgba, renderW, renderH);
                    r.page0 = page0;
                    r.pages = pageCount;
                    r.w = renderW;
                    r.h = renderH;
                    r.renderMs = SystemClock.uptimeMillis() - t0;
                    r.fullRefreshAfter = true;
                    Log.i(TAG, "look refresh renderMs=" + r.renderMs);
                    postRender(r, gen);
                } catch (Throwable t) {
                    Log.e(TAG, "rerender failed", t);
                }
            }
        });
    }

    private void handlePageDisplay(int page0, boolean pageTurn, boolean forceFullRefresh) {
        int chapter = chapterIndexForPage(page0);
        boolean chapterChanged = lastChapterIndex >= 0 && chapter != lastChapterIndex;
        lastChapterIndex = chapter;
        if (forceFullRefresh) {
            if (pageTurn) pageTurnsSinceRefresh = 0;
            requestEinkFullRefresh();
            return;
        }
        if (!pageTurn) return;
        pageTurnsSinceRefresh++;
        if (!refreshEnabled) return;
        if ((refreshOnChapter && chapterChanged)
                || (refreshEveryPages > 0 && pageTurnsSinceRefresh >= refreshEveryPages)) {
            pageTurnsSinceRefresh = 0;
            requestEinkFullRefresh();
        }
    }

    private void requestEinkFullRefresh() {
        requestEinkFullRefresh(refreshBlackFlash);
    }

    private void requestEinkFullRefresh(boolean flash) {
        if (pageView == null) return;
        String name = flash ? "FULL_REFRESH" : "GLR16_FULL";
        int fallback = flash ? 0x22 : 0x27;
        try {
            int mode = refreshModeValue(name, fallback);
            Class<?> sh = Class.forName("de.telekom.epub.utils.ScreenHelper");
            Method m = sh.getMethod("refreshPartial", View.class, boolean.class, int.class);
            m.invoke(null, pageView, Boolean.valueOf(true), Integer.valueOf(mode));
            Log.i(TAG, "eink refresh mode=" + name + " 0x" + Integer.toHexString(mode));
        } catch (Throwable t) {
            Log.w(TAG, "eink refresh failed: " + t);
        }
    }

    private static int refreshModeValue(String name, int fallback) {
        try {
            Class<?> c = Class.forName("de.telekom.epub.utils.ScreenHelper$RefreshMode");
            Object e = Enum.valueOf((Class) c, name);
            Field f = c.getDeclaredField("intValue");
            f.setAccessible(true);
            return f.getInt(e);
        } catch (Throwable t) {
            return fallback;
        }
    }

    private void injectCustomization() {
        try {
            final Dialog d = findDialogField("inBookLightSettingsDialog");
            if (d == null || !d.isShowing()) return;
            View title = d.findViewById(getId("light_settings_header_title"));
            if (title instanceof TextView) ((TextView) title).setText("Customization");
            View night = d.findViewById(getId("light_settings_nightmode_layout"));
            if (night != null) night.setVisibility(View.GONE);
            View rootV = d.findViewById(getId("dialog_light_settings_root"));
            if (!(rootV instanceof LinearLayout)) return;
            LinearLayout root = (LinearLayout) rootV;
            if (root.findViewWithTag("tolino_customize_panel") == null) buildCustomizePanel(root);
            applyStockLightPaddings(d);
            syncCustomizeUi();
            if (!customizeShowListenerSet) {
                customizeShowListenerSet = true;
                d.setOnShowListener(new DialogInterface.OnShowListener() {
                    @Override public void onShow(DialogInterface dialog) {
                        main.postDelayed(new Runnable() {
                            @Override public void run() { injectCustomization(); }
                        }, 120);
                    }
                });
            }
            root.requestLayout();
        } catch (Throwable t) {
            Log.w(TAG, "inject customization failed", t);
        }
    }

    private TextView stockLabelTemplate() {
        if (stockLabelTemplate == null) {
            try {
                int layoutId = getResources().getIdentifier("light_settings_brightness", "layout", getPackageName());
                int tvId = getResources().getIdentifier("light_settings_brightness_subtitle", "id", getPackageName());
                if (layoutId != 0 && tvId != 0) {
                    View v = getLayoutInflater().inflate(layoutId, null);
                    View found = v.findViewById(tvId);
                    if (found instanceof TextView) stockLabelTemplate = (TextView) found;
                }
            } catch (Throwable t) {
                Log.w(TAG, "label template failed", t);
            }
        }
        return stockLabelTemplate;
    }

    private TextView customizeLabel(String text, boolean title) {
        TextView tv = new TextView(this);
        tv.setText(text);
        TextView t = stockLabelTemplate();
        if (t != null) {
            tv.setTypeface(t.getTypeface());
            tv.setTextColor(t.getCurrentTextColor());
        } else {
            tv.setTextColor(Color.BLACK);
            tv.setTypeface(Typeface.create("serif", Typeface.NORMAL));
        }
        tv.setTextSize(TypedValue.COMPLEX_UNIT_PX, 30f);
        return tv;
    }

    private TextView customizeSection(String text) {
        TextView tv = customizeLabel(text, true);
        tv.setPadding(dp(30), dp(9), dp(30), dp(3));
        return tv;
    }

    private LinearLayout customizeToggleRow(String label, TelekomSwitchButton sw, boolean title) {
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(dp(30), 0, dp(28), 0);
        row.addView(customizeLabel(label, title), new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        row.addView(sw, new LinearLayout.LayoutParams(dp(72), dp(56)));
        return row;
    }

    private static void hidePlainViewChildren(View v) {
        if (!(v instanceof ViewGroup)) return;
        ViewGroup g = (ViewGroup) v;
        for (int i = 0; i < g.getChildCount(); i++) {
            View c = g.getChildAt(i);
            if (c == null) continue;
            if (c.getClass() == View.class) c.setVisibility(View.GONE);
            else if (c instanceof ViewGroup) hidePlainViewChildren(c);
        }
    }

    private int dimenPx(String name, int fallbackDp) {
        try {
            int id = getResources().getIdentifier(name, "dimen", getPackageName());
            if (id != 0) return getResources().getDimensionPixelSize(id);
        } catch (Throwable ignored) {}
        return dp(fallbackDp);
    }

    private void applyStockLightPaddings(Dialog d) {
        try {
            View boost = d.findViewById(getId("light_settings_extended_brightness_layout"));
            if (boost instanceof ViewGroup) hidePlainViewChildren(boost);
            View title = d.findViewById(getId("light_settings_brightness_subtitle"));
            if (title != null) {
                if (title instanceof TextView) {
                    ((TextView) title).setTextSize(TypedValue.COMPLEX_UNIT_PX, 30f);
                }
                title.setPadding(dp(30), title.getPaddingTop(), dp(30), title.getPaddingBottom());
                ViewGroup.LayoutParams lp = title.getLayoutParams();
                if (lp instanceof ViewGroup.MarginLayoutParams) {
                    ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) lp;
                    mlp.leftMargin = 0;
                    mlp.rightMargin = 0;
                    title.setLayoutParams(mlp);
                }
            }
            View sw = d.findViewById(getId("light_settings_light_on_off_switch"));
            if (sw != null) {
                ViewGroup.LayoutParams lp = sw.getLayoutParams();
                if (lp instanceof ViewGroup.MarginLayoutParams) {
                    ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) lp;
                    mlp.rightMargin = dp(28);
                    sw.setLayoutParams(mlp);
                }
            }
            View illumBar = d.findViewById(getId("light_settings_brightness_seekbar"));
            if (illumBar != null) {
                ViewGroup.LayoutParams lp = illumBar.getLayoutParams();
                if (lp instanceof ViewGroup.MarginLayoutParams) {
                    ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) lp;
                    mlp.topMargin = dimenPx("application_light_slider_margin", 10) - dp(12);
                    illumBar.setLayoutParams(mlp);
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "stock light padding failed", t);
        }
    }

    private SeekBar makeCustomizeSeekBar(int max) {
        SeekBar sb = null;
        try {
            int layoutId = getResources().getIdentifier("light_settings_brightness", "layout", getPackageName());
            if (layoutId != 0) {
                View v = getLayoutInflater().inflate(layoutId, null);
                int sbId = getResources().getIdentifier("light_settings_brightness_seekbar", "id", getPackageName());
                View found = v.findViewById(sbId);
                if (found instanceof SeekBar) {
                    ViewGroup parent = (ViewGroup) found.getParent();
                    if (parent != null) parent.removeView(found);
                    sb = (SeekBar) found;
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "seekbar inflate failed", t);
        }
        if (sb == null) sb = new SeekBar(this);
        sb.setMax(max);
        return sb;
    }

    private LinearLayout.LayoutParams customizeSeekBarParams() {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        try {
            int id = getResources().getIdentifier("application_light_slider_margin", "dimen", getPackageName());
            if (id != 0) lp.topMargin = getResources().getDimensionPixelSize(id);
        } catch (Throwable ignored) {}
        return lp;
    }

    private static String pagesValueText(int n) {
        if (n <= 0) return "Off";
        return n == 1 ? "1 page" : n + " pages";
    }

    private static String pagesTitleText(int n) {
        return "Full page refresh / " + pagesValueText(n).toLowerCase();
    }

    private void buildCustomizePanel(LinearLayout root) {
        final LinearLayout panel = new LinearLayout(this);
        panel.setOrientation(LinearLayout.VERTICAL);
        panel.setTag("tolino_customize_panel");

        darkSwitch = new TelekomSwitchButton(this);
        darkSwitch.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            @Override public void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
                if (customizeUpdating) return;
                setDarkModeEnabled(isChecked);
            }
        });
        panel.addView(customizeToggleRow("Dark mode", darkSwitch, true));

        panel.addView(customizeSection("Contrast / darkness"));
        contrastBar = makeCustomizeSeekBar(56);
        contrastBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {}
            @Override public void onStartTrackingTouch(SeekBar seekBar) {}
            @Override public void onStopTrackingTouch(SeekBar seekBar) {
                if (customizeUpdating) return;
                setContrastIndex(seekBar.getProgress());
            }
        });
        panel.addView(contrastBar, customizeSeekBarParams());
        View contrastGap = new View(this);
        panel.addView(contrastGap, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dimenPx("application_light_margin_subheadings", 11)));

        panel.addView(makeDivider(false));
        refreshEnabledSwitch = new TelekomSwitchButton(this);
        refreshEnabledSwitch.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            @Override public void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
                if (customizeUpdating) return;
                setRefreshEnabled(isChecked);
            }
        });
        LinearLayout pagesRow = new LinearLayout(this);
        pagesRow.setOrientation(LinearLayout.HORIZONTAL);
        pagesRow.setGravity(Gravity.CENTER_VERTICAL);
        pagesRow.setPadding(dp(30), 0, dp(28), 0);
        pagesValue = customizeLabel(pagesTitleText(refreshEveryPages), true);
        pagesValue.setSingleLine(true);
        pagesRow.addView(pagesValue, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        pagesRow.addView(refreshEnabledSwitch, new LinearLayout.LayoutParams(dp(72), dp(56)));
        panel.addView(pagesRow);
        pagesBar = makeCustomizeSeekBar(20);
        pagesBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
                if (pagesValue != null && refreshEnabled) pagesValue.setText(pagesTitleText(progress));
            }
            @Override public void onStartTrackingTouch(SeekBar seekBar) {}
            @Override public void onStopTrackingTouch(SeekBar seekBar) {
                if (customizeUpdating || !refreshEnabled) return;
                int v = clampInt(seekBar.getProgress(), 0, 20);
                if (v == refreshEveryPages) return;
                refreshEveryPages = v;
                pageTurnsSinceRefresh = 0;
                saveCustomizationInt("refresh_every_pages", v);
                Log.i(TAG, "refresh every pages=" + v);
            }
        });
        LinearLayout.LayoutParams pagesBarLp = customizeSeekBarParams();
        pagesBarLp.topMargin = pagesBarLp.topMargin - dp(12);
        panel.addView(pagesBar, pagesBarLp);

        chapterRefreshSwitch = new TelekomSwitchButton(this);
        chapterRefreshSwitch.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            @Override public void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
                if (customizeUpdating) return;
                setRefreshOnChapter(isChecked);
            }
        });
        panel.addView(customizeToggleRow("Refresh on chapter change", chapterRefreshSwitch, false));

        blackFlashSwitch = new TelekomSwitchButton(this);
        blackFlashSwitch.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            @Override public void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
                if (customizeUpdating) return;
                setRefreshBlackFlash(isChecked);
            }
        });
        panel.addView(customizeToggleRow("Black flash", blackFlashSwitch, false));

        LinearLayout clearWrap = new LinearLayout(this);
        clearWrap.setOrientation(LinearLayout.HORIZONTAL);
        clearWrap.setGravity(Gravity.CENTER_VERTICAL);
        clearWrap.setPadding(dp(30), dp(10), dp(30), dp(14));
        TextView clearBtn = makeActionButton("Clear ghosting", true);
        TextView refreshBtn = makeActionButton("Refresh now", false);
        clearBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                pageTurnsSinceRefresh = 0;
                requestEinkFullRefresh(true);
            }
        });
        refreshBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                pageTurnsSinceRefresh = 0;
                requestEinkFullRefresh();
            }
        });
        LinearLayout.LayoutParams btnLp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        clearWrap.addView(clearBtn, btnLp);
        clearWrap.addView(new View(this), new LinearLayout.LayoutParams(0, 1, 1f));
        clearWrap.addView(refreshBtn, btnLp);
        panel.addView(clearWrap);

        root.addView(panel, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        syncCustomizeUi();
    }

    private TextView makeOpenStyleButton(String text) {
        TextView b = makeActionButton(text, false);
        b.setTextSize(TypedValue.COMPLEX_UNIT_PX, 23f);
        b.setTag("tolino_action_button");
        return b;
    }

    private TextView makeActionButton(String text, boolean filled) {
        TextView b = new TextView(this);
        b.setText(text);
        TextView tpl = stockLabelTemplate();
        if (tpl != null) {
            b.setTypeface(Typeface.create(tpl.getTypeface(), Typeface.BOLD));
        } else {
            b.setTypeface(Typeface.create("serif", Typeface.BOLD));
        }
        b.setTextSize(TypedValue.COMPLEX_UNIT_PX, 26f);
        b.setGravity(Gravity.CENTER);
        b.setPadding(dp(11), dp(5), dp(11), dp(5));
        b.setClickable(true);
        b.setFocusable(true);
        b.setSingleLine(true);
        int radius = dp(6);
        if (filled) {
            b.setBackground(new ActionButtonBg(true, radius, Math.max(2, dp(2)), Color.BLACK));
        } else {
            b.setBackground(new ActionButtonBg(false, radius, 1.5f, Color.argb(230, 0, 0, 0)));
        }
        int normalText = filled ? Color.WHITE : Color.BLACK;
        int pressedText = filled ? Color.BLACK : Color.WHITE;
        b.setTextColor(new ColorStateList(
                new int[][]{new int[]{android.R.attr.state_pressed}, new int[]{}},
                new int[]{pressedText, normalText}));
        return b;
    }

    private static class ActionButtonBg extends Drawable {
        private final boolean filled;
        private final float radius;
        private final float strokeWidth;
        private final int borderColor;
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF rect = new RectF();

        ActionButtonBg(boolean filled, float radius, float strokeWidth, int borderColor) {
            this.filled = filled;
            this.radius = radius;
            this.strokeWidth = strokeWidth;
            this.borderColor = borderColor;
        }

        private boolean pressed() {
            for (int s : getState()) if (s == android.R.attr.state_pressed) return true;
            return false;
        }

        @Override public void draw(Canvas canvas) {
            rect.set(getBounds());
            boolean p = pressed();
            float inset = strokeWidth / 2f;
            rect.inset(inset, inset);
            int fill = filled ? (p ? Color.WHITE : Color.BLACK) : (p ? Color.BLACK : Color.WHITE);
            paint.setStyle(Paint.Style.FILL);
            paint.setColor(fill);
            canvas.drawRoundRect(rect, radius, radius, paint);
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(strokeWidth);
            paint.setColor(p ? Color.BLACK : borderColor);
            canvas.drawRoundRect(rect, radius, radius, paint);
        }

        @Override public boolean isStateful() { return true; }
        @Override protected boolean onStateChange(int[] state) { invalidateSelf(); return true; }
        @Override public void setAlpha(int alpha) { paint.setAlpha(alpha); }
        @Override public void setColorFilter(android.graphics.ColorFilter cf) { paint.setColorFilter(cf); }
        @Override public int getOpacity() { return android.graphics.PixelFormat.TRANSLUCENT; }
    }

    private void syncCustomizeUi() {
        customizeUpdating = true;
        try {
            if (darkSwitch != null) darkSwitch.setChecked(darkMode);
            if (refreshEnabledSwitch != null) refreshEnabledSwitch.setChecked(refreshEnabled);
            if (refreshEnabledSwitch != null) refreshEnabledSwitch.setEnabled(true);
            if (chapterRefreshSwitch != null) chapterRefreshSwitch.setChecked(refreshOnChapter);
            if (chapterRefreshSwitch != null) chapterRefreshSwitch.setEnabled(refreshEnabled);
            if (blackFlashSwitch != null) blackFlashSwitch.setChecked(refreshBlackFlash);
            if (contrastBar != null) contrastBar.setProgress(clampInt(contrastIndex, 0, 56));
            if (pagesBar != null) pagesBar.setProgress(clampInt(refreshEveryPages, 0, 20));
            if (pagesBar != null) pagesBar.setEnabled(refreshEnabled);
            if (pagesValue != null) pagesValue.setText(refreshEnabled ? pagesTitleText(refreshEveryPages) : "Full page refresh / off");
        } finally {
            customizeUpdating = false;
        }
    }

    // ---- Rotation ----

    @Override
    public void onConfigurationChanged(Configuration newConfig) {
        super.onConfigurationChanged(newConfig);
        main.postDelayed(new Runnable() {
            @Override
            public void run() {
                if (!destroyed && opened) applyCurrentStyle();
            }
        }, 150);
    }

    @Override
    protected void onDestroy() {
        destroyed = true;
        requestGen++;
        cancelLongPress();
        clearSelection();
        dismissPopup();
        try { DictionaryStore.closeAll(); } catch (Throwable ignored) {}
        try { TranslateClient.clearCache(); } catch (Throwable ignored) {}
        pageCache.evictAll();
        pageView = null;
        engine = null;
        try {
            worker.execute(new Runnable() {
                @Override
                public void run() {
                    NativeReaderPreloader.release();
                }
            });
        } catch (Throwable t) {
            NativeReaderPreloader.release();
        }
        try { worker.shutdown(); } catch (Throwable ignored) {}
        try { super.onDestroy(); } catch (Throwable t) { Log.w(TAG, "super.onDestroy failed", t); }
    }
}
