package de.telekom.epub.ui.manga;

import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.DisplayMetrics;
import android.util.Log;
import android.util.LruCache;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.CompoundButton;
import android.widget.ImageView;
import android.widget.SeekBar;
import android.widget.TextView;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * In-launcher manga reader. Full-screen page view that fits pages to the
 * screen width (times the zoom) and scrolls tall pages without animation.
 * Tap zones: top 10% scrolls up, bottom 10% scrolls down; in the middle 80%
 * the left 10% turns to the previous page and the right 10% turns to the next
 * page. Swipe up or down also scrolls. Pulling down from the top 10% band
 * shows the header on every page and never scrolls the page. A simple tap
 * never opens the header, like the book reader. The header has back, clock, Wi-Fi, battery, illumination
 * and controls. The illumination button opens a panel copied from the book
 * reader light settings: illumination toggle, brightness, dark mode and
 * contrast. The controls button opens a dropdown panel under the header:
 * swipe scroll, scroll distance, continuous scrolling and zoom.
 */
public final class MangaReaderActivity extends Activity {
    private static final String TAG = "TOLINO_MANGA";
    private static final int REFRESH_EVERY_TURNS = 4;
    private static final float SCROLL_BAND = 0.10f;
    private static final float TURN_BAND = 0.10f;

    private static final String PREFS = "tolino_manga_reader";
    private static final String KEY_SWIPE = "swipe_scroll";
    private static final String KEY_SCROLL_PERCENT = "scroll_percent";
    private static final String KEY_CONTINUOUS = "continuous";
    private static final String KEY_ZOOM = "zoom_percent";
    private static final String KEY_DARK_MODE = "dark_mode";
    private static final String KEY_CONTRAST = "contrast_index";

    private final Handler main = new Handler(Looper.getMainLooper());
    private final ExecutorService worker = Executors.newSingleThreadExecutor();
    private final ExecutorService downloadWorker = Executors.newSingleThreadExecutor();
    private final LruCache<Integer, Bitmap> cache = new LruCache<Integer, Bitmap>(2);

    private final HashMap<Integer, Bitmap> stripPages = new HashMap<Integer, Bitmap>();
    private final HashSet<Integer> stripPending = new HashSet<Integer>();
    private int stripEpoch = 0;
    private boolean syncBusy = false;
    private int lastDesiredTop = -1;
    private int lastDesiredBottom = -1;

    private View rootView;
    private MangaReaderView pageView;
    private View bar;
    private ImageView wifiIcon;
    private ImageView batteryIcon;
    private BroadcastReceiver statusReceiver;
    private TextView statusView;
    private TextView pagePill;
    private TextView nextDownloadButton;
    private View controlsPanel;
    private View controlsButton;
    private View illuminationPanel;
    private View illuminationButton;
    private CompoundButton illuminationSwitch;
    private SeekBar brightnessBar;
    private CompoundButton darkSwitch;
    private SeekBar contrastBar;
    private boolean illuminationUpdating = false;
    private boolean illuminationVisible = false;
    private boolean darkMode = false;
    private int contrastIndex = 15;
    private View divider;
    private View dividerLeft;
    private View dividerGap;
    private View dividerRight;
    private int headerBorder = 2;
    private CompoundButton swipeSwitch;
    private CompoundButton continuousSwitch;
    private SeekBar scrollBar;
    private SeekBar zoomBar;
    private TextView scrollValue;
    private TextView zoomValue;
    private boolean controlsUpdating = false;

    private File file;
    private MangaPages.Archive archive;
    private int total = 0;
    private int current = 0;
    private int targetW = 0;
    private int gen = 0;
    private int turns = 0;
    private int prefetching = -1;
    private boolean barVisible = false;
    private boolean controlsVisible = false;
    private boolean destroyed = false;
    private boolean pullFired = false;
    private float downX;
    private float downY;

    private boolean swipeScroll = true;
    private int scrollPercent = 80;
    private boolean continuous = true;
    private File nextLocalFile;
    private MangaNextChapter.OnlineNext nextOnline;
    private boolean onlineNextLoading = false;
    private boolean onlineNextChecked = false;
    private boolean onlineNextFailed = false;
    private boolean pendingDownloadAfterResolve = false;
    private int onlineNextGen = 0;
    private boolean chapterSwitching = false;
    private boolean downloadingNext = false;
    private int downloadGen = 0;
    private volatile String activeNextJobId = null;
    private volatile boolean bridgeStartedByReader = false;
    private int nextDownloadPct = -1;
    private String nextDownloadError = null;
    private boolean nextDownloadVisible = false;
    private boolean nextDownloadEnabled = true;
    private String nextDownloadLabel = "";
    private int openGen = 0;
    private int zoomPercent = 100;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        AniListStore.init(getApplicationContext());
        int layout = MangaUi.res(this, "activity_manga_reader", "layout");
        if (layout == 0) {
            Log.e(TAG, "activity_manga_reader layout missing");
            finish();
            return;
        }
        setContentView(layout);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);

        rootView = findViewById(MangaUi.id(this, "manga_reader_root"));
        pageView = (MangaReaderView) findViewById(MangaUi.id(this, "manga_reader_page_view"));
        bar = findViewById(MangaUi.id(this, "manga_reader_bar"));
        wifiIcon = (ImageView) findViewById(MangaUi.id(this, "manga_reader_wifi"));
        batteryIcon = (ImageView) findViewById(MangaUi.id(this, "manga_reader_battery"));
        statusView = (TextView) findViewById(MangaUi.id(this, "manga_reader_status"));
        pagePill = (TextView) findViewById(MangaUi.id(this, "manga_reader_page_pill"));
        controlsPanel = findViewById(MangaUi.id(this, "manga_reader_controls_panel"));
        controlsButton = findViewById(MangaUi.id(this, "manga_reader_controls"));
        illuminationPanel = findViewById(MangaUi.id(this, "manga_reader_illumination_panel"));
        illuminationButton = findViewById(MangaUi.id(this, "manga_reader_illumination"));
        illuminationSwitch = (CompoundButton) findViewById(MangaUi.id(this, "manga_reader_illumination_switch"));
        brightnessBar = (SeekBar) findViewById(MangaUi.id(this, "manga_reader_brightness_seekbar"));
        darkSwitch = (CompoundButton) findViewById(MangaUi.id(this, "manga_reader_dark_switch"));
        contrastBar = (SeekBar) findViewById(MangaUi.id(this, "manga_reader_contrast_seekbar"));
        divider = findViewById(MangaUi.id(this, "manga_reader_divider"));
        dividerLeft = findViewById(MangaUi.id(this, "manga_reader_divider_left"));
        dividerGap = findViewById(MangaUi.id(this, "manga_reader_divider_gap"));
        dividerRight = findViewById(MangaUi.id(this, "manga_reader_divider_right"));
        setupHeaderDivider();
        swipeSwitch = (CompoundButton) findViewById(MangaUi.id(this, "manga_reader_swipe_switch"));
        continuousSwitch = (CompoundButton) findViewById(MangaUi.id(this, "manga_reader_continuous_switch"));
        scrollBar = (SeekBar) findViewById(MangaUi.id(this, "manga_reader_scroll_seekbar"));
        zoomBar = (SeekBar) findViewById(MangaUi.id(this, "manga_reader_zoom_seekbar"));
        scrollValue = (TextView) findViewById(MangaUi.id(this, "manga_reader_scroll_value"));
        zoomValue = (TextView) findViewById(MangaUi.id(this, "manga_reader_zoom_value"));
        nextDownloadButton = (TextView) findViewById(MangaUi.id(this, "manga_reader_next_download"));
        if (nextDownloadButton != null) {
            nextDownloadButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    onDownloadNextClick();
                }
            });
        }

        loadPrefs();
        bindControls();

        View back = findViewById(MangaUi.id(this, "manga_reader_back"));
        if (back != null) {
            back.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    finish();
                }
            });
        }
        if (pageView != null) {
            pageView.setZoom(zoomPercent / 100f);
            applyLook();
            pageView.setListener(new MangaReaderView.Listener() {
                @Override
                public void onVisiblePagesChanged(int topPage0, int bottomPage0) {
                    onContinuousVisible(topPage0, bottomPage0);
                }
            });
            pageView.setOnTouchListener(new View.OnTouchListener() {
                @Override
                public boolean onTouch(View v, MotionEvent e) {
                    return handleTouch(e);
                }
            });
        }

        DisplayMetrics dm = getResources().getDisplayMetrics();
        targetW = dm.widthPixels;

        String path = getIntent() == null ? null : getIntent().getStringExtra("path");
        int startPage = getIntent() == null ? 0 : getIntent().getIntExtra("page", 0);
        if (path == null || path.isEmpty()) {
            showStatus("No manga file.");
            return;
        }
        file = new File(path);
        if (!file.isFile()) {
            showStatus("Cannot read the manga file:\n" + path);
            return;
        }
        openVolume(startPage);
    }

    @Override
    protected void onResume() {
        super.onResume();
        registerStatus();
        updateStatusIcons();
    }

    @Override
    protected void onPause() {
        super.onPause();
        if (statusReceiver != null) {
            try {
                unregisterReceiver(statusReceiver);
            } catch (Throwable ignored) {}
            statusReceiver = null;
        }
        if (file != null && total > 0) MangaStore.savePage(this, file, current + 1);
        MangaSleepCover.onMangaRead(getApplicationContext());
    }

    private void registerStatus() {
        if (statusReceiver != null) return;
        statusReceiver = new BroadcastReceiver() {
            @Override
            public void onReceive(Context context, Intent intent) {
                updateStatusIcons();
            }
        };
        try {
            IntentFilter filter = new IntentFilter();
            filter.addAction(Intent.ACTION_BATTERY_CHANGED);
            filter.addAction(WifiManager.WIFI_STATE_CHANGED_ACTION);
            filter.addAction(WifiManager.RSSI_CHANGED_ACTION);
            filter.addAction(WifiManager.NETWORK_STATE_CHANGED_ACTION);
            registerReceiver(statusReceiver, filter);
        } catch (Throwable t) {
            Log.w(TAG, "status receiver failed: " + t);
        }
    }

    private void updateStatusIcons() {
        updateWifiIcon();
        updateBatteryIcon();
    }

    private void updateWifiIcon() {
        if (wifiIcon == null) return;
        String name = "head_wifi_disconnected";
        try {
            WifiManager wm = (WifiManager) getSystemService(Context.WIFI_SERVICE);
            if (wm != null && wm.isWifiEnabled()) {
                WifiInfo info = wm.getConnectionInfo();
                if (info != null && info.getNetworkId() != -1) {
                    int rssi = info.getRssi();
                    if (rssi >= -60) name = "head_wifi_full";
                    else if (rssi >= -70) name = "head_wifi_high";
                    else if (rssi >= -80) name = "head_wifi_low";
                    else name = "head_wifi_zero";
                }
            }
        } catch (Throwable ignored) {}
        setIcon(wifiIcon, name);
    }

    private void updateBatteryIcon() {
        if (batteryIcon == null) return;
        String name = "head_battery_full";
        try {
            Intent b = registerReceiver(null, new IntentFilter(Intent.ACTION_BATTERY_CHANGED));
            if (b != null) {
                int status = b.getIntExtra("status", 0);
                int level = b.getIntExtra("level", 0);
                int scale = b.getIntExtra("scale", 100);
                if (scale <= 0) scale = 100;
                int pct = level * 100 / scale;
                if (status == 2) name = "head_battery_charging";
                else if (pct <= 5) name = "head_battery_empty";
                else if (pct <= 20) name = "head_battery_low";
                else if (pct <= 50) name = "head_battery_medium1";
                else if (pct <= 90) name = "head_battery_medium2";
            }
        } catch (Throwable ignored) {}
        setIcon(batteryIcon, name);
    }

    private void setIcon(ImageView view, String name) {
        int res = MangaUi.res(this, name, "drawable");
        if (res != 0) view.setImageResource(res);
    }

    private static int clampInt(int value, int min, int max) {
        if (value < min) return min;
        if (value > max) return max;
        return value;
    }

    private void loadPrefs() {
        SharedPreferences p = getSharedPreferences(PREFS, MODE_PRIVATE);
        swipeScroll = p.getBoolean(KEY_SWIPE, true);
        scrollPercent = clampInt(p.getInt(KEY_SCROLL_PERCENT, 80), 10, 100);
        continuous = p.getBoolean(KEY_CONTINUOUS, true);
        zoomPercent = clampInt(p.getInt(KEY_ZOOM, 100), 50, 100);
        darkMode = p.getBoolean(KEY_DARK_MODE, false);
        contrastIndex = clampInt(p.getInt(KEY_CONTRAST, 15), 0, 56);
    }

    private void savePrefs() {
        getSharedPreferences(PREFS, MODE_PRIVATE).edit()
                .putBoolean(KEY_SWIPE, swipeScroll)
                .putInt(KEY_SCROLL_PERCENT, scrollPercent)
                .putBoolean(KEY_CONTINUOUS, continuous)
                .putInt(KEY_ZOOM, zoomPercent)
                .putBoolean(KEY_DARK_MODE, darkMode)
                .putInt(KEY_CONTRAST, contrastIndex)
                .apply();
    }

    private void bindClick(int id, final Runnable action) {
        View v = findViewById(id);
        if (v == null) return;
        v.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View x) {
                action.run();
            }
        });
    }

    private void bindControls() {
        bindClick(MangaUi.id(this, "manga_reader_controls"), new Runnable() {
            @Override
            public void run() {
                setControlsVisible(!controlsVisible);
            }
        });
        bindClick(MangaUi.id(this, "manga_reader_illumination"), new Runnable() {
            @Override
            public void run() {
                setIlluminationVisible(!illuminationVisible);
            }
        });
        if (illuminationSwitch != null) {
            illuminationSwitch.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
                @Override
                public void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
                    if (illuminationUpdating) return;
                    setLightEnabled(isChecked);
                    Log.i(TAG, "illumination enabled=" + isChecked);
                }
            });
        }
        if (brightnessBar != null) {
            brightnessBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
                @Override
                public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
                    if (illuminationUpdating || !fromUser) return;
                    if (illuminationSwitch != null && !illuminationSwitch.isChecked()) {
                        illuminationUpdating = true;
                        illuminationSwitch.setChecked(true);
                        illuminationUpdating = false;
                        setLightEnabled(true);
                    }
                    setLightBrightness(percentToBrightness(progress));
                    Log.i(TAG, "illumination brightness=" + progress);
                }
                @Override
                public void onStartTrackingTouch(SeekBar seekBar) {}
                @Override
                public void onStopTrackingTouch(SeekBar seekBar) {}
            });
        }
        if (darkSwitch != null) {
            darkSwitch.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
                @Override
                public void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
                    if (illuminationUpdating) return;
                    setDarkMode(isChecked);
                }
            });
        }
        if (contrastBar != null) {
            contrastBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
                @Override
                public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
                    if (illuminationUpdating || !fromUser) return;
                    contrastIndex = clampInt(progress, 0, 56);
                    applyLook();
                }
                @Override
                public void onStartTrackingTouch(SeekBar seekBar) {}
                @Override
                public void onStopTrackingTouch(SeekBar seekBar) {
                    savePrefs();
                    Log.i(TAG, "contrast index=" + contrastIndex);
                    EinkRefresh.fullRefresh(rootView, false);
                }
            });
        }
        if (swipeSwitch != null) {
            swipeSwitch.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
                @Override
                public void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
                    if (controlsUpdating) return;
                    if (swipeScroll == isChecked) return;
                    swipeScroll = isChecked;
                    savePrefs();
                    Log.i(TAG, "controls swipe=" + swipeScroll);
                }
            });
        }
        if (continuousSwitch != null) {
            continuousSwitch.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
                @Override
                public void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
                    if (controlsUpdating) return;
                    if (continuous == isChecked) return;
                    setContinuousEnabled(isChecked);
                }
            });
        }
        if (scrollBar != null) {
            scrollBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
                @Override
                public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
                    int pct = (progress + 1) * 10;
                    if (scrollValue != null) scrollValue.setText(pct + "%");
                    if (controlsUpdating) return;
                    if (pct == scrollPercent) return;
                    scrollPercent = pct;
                    savePrefs();
                    Log.i(TAG, "controls scroll=" + scrollPercent);
                }
                @Override
                public void onStartTrackingTouch(SeekBar seekBar) {}
                @Override
                public void onStopTrackingTouch(SeekBar seekBar) {}
            });
        }
        if (zoomBar != null) {
            zoomBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
                @Override
                public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
                    int pct = (progress + 5) * 10;
                    if (zoomValue != null) zoomValue.setText(pct + "%");
                    if (controlsUpdating) return;
                    if (pct == zoomPercent) return;
                    adjustZoom(pct - zoomPercent);
                }
                @Override
                public void onStartTrackingTouch(SeekBar seekBar) {}
                @Override
                public void onStopTrackingTouch(SeekBar seekBar) {}
            });
        }
        updateControlsUi();
    }

    private void updateControlsUi() {
        controlsUpdating = true;
        if (swipeSwitch != null) swipeSwitch.setChecked(swipeScroll);
        if (continuousSwitch != null) continuousSwitch.setChecked(continuous);
        if (scrollValue != null) scrollValue.setText(scrollPercent + "%");
        if (scrollBar != null) scrollBar.setProgress(scrollPercent / 10 - 1);
        if (zoomValue != null) zoomValue.setText(zoomPercent + "%");
        if (zoomBar != null) zoomBar.setProgress(zoomPercent / 10 - 5);
        controlsUpdating = false;
    }

    private void updateIlluminationUi() {
        illuminationUpdating = true;
        if (illuminationSwitch != null) illuminationSwitch.setChecked(isLightEnabled());
        if (brightnessBar != null) brightnessBar.setProgress(brightnessToPercent(getLightBrightness()));
        if (darkSwitch != null) darkSwitch.setChecked(darkMode);
        if (contrastBar != null) contrastBar.setProgress(contrastIndex);
        illuminationUpdating = false;
    }

    private void setControlsVisible(boolean visible) {
        if (controlsPanel == null || controlsVisible == visible) return;
        if (visible && illuminationVisible) setIlluminationVisible(false);
        controlsVisible = visible;
        if (visible) {
            setBarVisible(true);
            updateControlsUi();
            controlsPanel.setVisibility(View.VISIBLE);
            Log.i(TAG, "controls open");
        } else {
            controlsPanel.setVisibility(View.GONE);
            Log.i(TAG, "controls close");
        }
        updateActiveHeader();
        if (controlsButton != null) {
            controlsButton.post(new Runnable() {
                @Override
                public void run() {
                    if (controlsVisible) updateHeaderDivider();
                }
            });
        }
        EinkRefresh.fullRefresh(rootView, false);
    }

    private void setIlluminationVisible(boolean visible) {
        if (illuminationPanel == null || illuminationVisible == visible) return;
        if (visible && controlsVisible) setControlsVisible(false);
        illuminationVisible = visible;
        if (visible) {
            setBarVisible(true);
            updateIlluminationUi();
            illuminationPanel.setVisibility(View.VISIBLE);
            Log.i(TAG, "illumination open");
        } else {
            illuminationPanel.setVisibility(View.GONE);
            Log.i(TAG, "illumination close");
        }
        updateActiveHeader();
        if (illuminationButton != null) {
            illuminationButton.post(new Runnable() {
                @Override
                public void run() {
                    if (illuminationVisible) updateHeaderDivider();
                }
            });
        }
        EinkRefresh.fullRefresh(rootView, false);
    }

    private void setDarkMode(boolean on) {
        darkMode = on;
        savePrefs();
        applyLook();
        Log.i(TAG, "dark mode=" + on);
        EinkRefresh.fullRefresh(rootView, false);
    }

    private float contrastFactor() {
        return 1f + (contrastIndex - 15) * 0.02f;
    }

    private void applyLook() {
        if (pageView != null) pageView.setLook(darkMode, contrastFactor());
    }

    private Object lightCall(String method, Class<?>[] types, Object... args) {
        try {
            Class<?> c = Class.forName("de.telekom.epub.ui.lightSettings.LightSettingsController");
            return c.getMethod(method, types).invoke(null, args);
        } catch (Throwable t) {
            Log.w(TAG, "light call failed: " + method + " " + t);
            return null;
        }
    }

    private boolean isLightEnabled() {
        Object v = lightCall("isFrontLightEnabled", new Class<?>[]{Context.class}, this);
        return Boolean.TRUE.equals(v);
    }

    private void setLightEnabled(boolean on) {
        lightCall("setFrontLightEnabled", new Class<?>[]{Context.class, boolean.class}, this, Boolean.valueOf(on));
    }

    private int lightBrightnessMin() {
        Object v = lightCall("getBrightnessMinValue", new Class<?>[0]);
        return v instanceof Integer ? ((Integer) v).intValue() : 0;
    }

    private int lightBrightnessMax() {
        Object v = lightCall("getBrightnessMaxValue", new Class<?>[0]);
        return v instanceof Integer ? ((Integer) v).intValue() : 100;
    }

    private int getLightBrightness() {
        Object v = lightCall("getCurrentBrightness", new Class<?>[]{Context.class}, this);
        return v instanceof Integer ? ((Integer) v).intValue() : lightBrightnessMin();
    }

    private void setLightBrightness(int value) {
        lightCall("setFrontLightBrightness", new Class<?>[]{Context.class, int.class}, this, Integer.valueOf(value));
    }

    private int percentToBrightness(int percent) {
        int min = lightBrightnessMin();
        int max = lightBrightnessMax();
        return min + Math.round((max - min) * percent / 100f);
    }

    private int brightnessToPercent(int value) {
        int min = lightBrightnessMin();
        int max = lightBrightnessMax();
        int span = max - min;
        if (span <= 0) return 0;
        return clampInt(Math.round((value - min) * 100f / span), 0, 100);
    }

    private int borderThickness() {
        float density = getResources().getDisplayMetrics().density;
        return Math.max(1, Math.round(density * 1.5f));
    }

    private void setupHeaderDivider() {
        headerBorder = borderThickness();
        if (divider != null) {
            ViewGroup.LayoutParams lp = divider.getLayoutParams();
            if (lp != null) {
                lp.height = headerBorder;
                divider.setLayoutParams(lp);
            }
        }
        if (dividerLeft != null) dividerLeft.setBackgroundColor(0xE6000000);
        if (dividerRight != null) dividerRight.setBackgroundColor(0xE6000000);
        if (dividerGap != null) {
            dividerGap.setBackgroundDrawable(new MangaHeaderDrawables.DividerGapDrawable(headerBorder));
        }
        View.OnLayoutChangeListener headerListener = new View.OnLayoutChangeListener() {
            @Override
            public void onLayoutChange(View v, int l, int t, int r, int b,
                    int ol, int ot, int or, int ob) {
                if (controlsVisible || illuminationVisible) updateHeaderDivider();
            }
        };
        if (controlsButton != null) controlsButton.addOnLayoutChangeListener(headerListener);
        if (illuminationButton != null) illuminationButton.addOnLayoutChangeListener(headerListener);
        updateHeaderDivider();
    }

    private View activeButton() {
        if (controlsVisible) return controlsButton;
        if (illuminationVisible) return illuminationButton;
        return null;
    }

    private void updateActiveHeader() {
        if (controlsButton != null) controlsButton.setBackgroundDrawable(null);
        if (illuminationButton != null) illuminationButton.setBackgroundDrawable(null);
        View active = activeButton();
        if (active != null) {
            float density = getResources().getDisplayMetrics().density;
            int topInset = Math.max(1, Math.round(density * 3f));
            int radius = Math.max(1, Math.round(density * 6f));
            active.setBackgroundDrawable(
                    new MangaHeaderDrawables.ActiveBorderDrawable(headerBorder, topInset, radius));
        }
        updateHeaderDivider();
    }

    private void updateHeaderDivider() {
        if (dividerLeft == null) return;
        View active = activeButton();
        if (active == null) {
            setDividerWidths(-1, 0, 0);
            return;
        }
        int totalWidth = bar != null && bar.getWidth() > 0
                ? bar.getWidth() : getResources().getDisplayMetrics().widthPixels;
        int[] loc = new int[2];
        int[] base = new int[2];
        active.getLocationInWindow(loc);
        if (bar != null) bar.getLocationInWindow(base);
        int left = loc[0] - base[0];
        int width = active.getWidth();
        if (width <= 0) width = MangaUi.px(this, 46f);
        if (left < 0) left = 0;
        if (left > totalWidth) left = totalWidth;
        if (left + width > totalWidth) width = totalWidth - left;
        int right = totalWidth - left - width;
        if (right < 0) right = 0;
        setDividerWidths(left, width, right);
    }

    private void setDividerWidths(int left, int gap, int right) {
        setViewWidth(dividerLeft, left);
        setViewWidth(dividerGap, gap);
        setViewWidth(dividerRight, right);
    }

    private void setViewWidth(View view, int width) {
        if (view == null) return;
        ViewGroup.LayoutParams lp = view.getLayoutParams();
        if (lp == null) return;
        if (lp.width != width) {
            lp.width = width;
            view.setLayoutParams(lp);
        }
    }

    @Override
    public void onBackPressed() {
        if (controlsVisible) {
            setControlsVisible(false);
            return;
        }
        if (illuminationVisible) {
            setIlluminationVisible(false);
            return;
        }
        super.onBackPressed();
    }

    private void adjustZoom(int delta) {
        int value = clampInt(zoomPercent + delta, 50, 100);
        if (value == zoomPercent) return;
        zoomPercent = value;
        savePrefs();
        updateControlsUi();
        Log.i(TAG, "controls zoom=" + zoomPercent);
        if (pageView == null) return;
        float z = zoomPercent / 100f;
        if (!continuous) {
            pageView.setZoom(z);
            EinkRefresh.fullRefresh(rootView, false);
            return;
        }
        Bitmap keep = stripPages.remove(Integer.valueOf(current));
        stripEpoch++;
        stripPending.clear();
        pageView.clearStrip();
        for (Bitmap b : stripPages.values()) {
            if (b != null && !b.isRecycled()) b.recycle();
        }
        stripPages.clear();
        pageView.setZoom(z);
        if (keep != null && !keep.isRecycled()) {
            stripPages.put(Integer.valueOf(current), keep);
            pageView.addStripPage(current, keep);
        }
        syncContinuous(current, current);
        EinkRefresh.fullRefresh(rootView, false);
    }

    private void recycleCacheRemaining() {
        try {
            Map<Integer, Bitmap> snap = cache.snapshot();
            for (Bitmap b : snap.values()) {
                if (b != null && !b.isRecycled()) b.recycle();
            }
        } catch (Throwable ignored) {}
        cache.evictAll();
    }

    private void setContinuousEnabled(boolean on) {
        if (continuous == on) return;
        continuous = on;
        savePrefs();
        updateControlsUi();
        Log.i(TAG, "controls continuous=" + continuous);
        if (pageView == null) return;
        if (on) {
            Bitmap bmp = cache.remove(Integer.valueOf(current));
            recycleCacheRemaining();
            if (bmp != null && !bmp.isRecycled()) {
                startContinuous(current, bmp, false);
            } else {
                pageView.setZoom(zoomPercent / 100f);
                pageView.setContinuous(true);
                pageView.clearStrip();
                loadPage(current);
            }
        } else {
            Bitmap keep = stripPages.remove(Integer.valueOf(current));
            stripEpoch++;
            stripPending.clear();
            pageView.clearStrip();
            for (Bitmap b : stripPages.values()) {
                if (b != null && !b.isRecycled()) b.recycle();
            }
            stripPages.clear();
            pageView.setContinuous(false);
            pageView.setZoom(zoomPercent / 100f);
            if (keep != null && !keep.isRecycled()) {
                cache.put(Integer.valueOf(current), keep);
                display(current, keep, false);
            } else {
                loadPage(current);
            }
        }
        EinkRefresh.fullRefresh(rootView, false);
    }

    private boolean inDesired(int page, int top, int bottom) {
        if (top < 0) return false;
        if (page == top) return true;
        if (bottom > top && page == bottom) return true;
        if (page == bottom + 1) return true;
        if (top > 0 && bottom <= top && page == top - 1) return true;
        return false;
    }

    private void onContinuousVisible(int top, int bottom) {
        if (!continuous || destroyed || syncBusy) return;
        if (top != current) {
            setCurrentPage(top, false);
        }
        syncContinuous(top, bottom);
        updateNextDownloadButton();
    }

    private void syncContinuous(int top, int bottom) {
        if (archive == null || destroyed) return;
        syncBusy = true;
        lastDesiredTop = top;
        lastDesiredBottom = bottom;
        ArrayList<Integer> loaded = new ArrayList<Integer>(stripPages.keySet());
        for (int i = 0; i < loaded.size(); i++) {
            int p = loaded.get(i).intValue();
            if (!inDesired(p, top, bottom)) {
                Bitmap b = stripPages.remove(Integer.valueOf(p));
                if (pageView != null) pageView.removeStripPage(p);
                if (b != null && !b.isRecycled()) b.recycle();
            }
        }
        ArrayList<Integer> pending = new ArrayList<Integer>(stripPending);
        for (int i = 0; i < pending.size(); i++) {
            int p = pending.get(i).intValue();
            if (!inDesired(p, top, bottom)) stripPending.remove(Integer.valueOf(p));
        }
        requestIfMissing(top);
        if (bottom > top) requestIfMissing(bottom);
        requestIfMissing(bottom + 1);
        if (top > 0 && bottom <= top) requestIfMissing(top - 1);
        syncBusy = false;
    }

    private void requestIfMissing(int page) {
        if (page < 0 || page >= total) return;
        Integer key = Integer.valueOf(page);
        if (stripPages.containsKey(key)) return;
        if (stripPending.contains(key)) return;
        requestStripPage(page);
    }

    private void requestStripPage(final int page) {
        if (archive == null) return;
        Integer key = Integer.valueOf(page);
        stripPending.add(key);
        final int epoch = stripEpoch;
        worker.execute(new Runnable() {
            @Override
            public void run() {
                final Bitmap bmp = MangaPages.loadPage(archive, page, targetW);
                main.post(new Runnable() {
                    @Override
                    public void run() {
                        Integer k = Integer.valueOf(page);
                        if (epoch != stripEpoch) {
                            stripPending.remove(k);
                            if (bmp != null && !bmp.isRecycled()) bmp.recycle();
                            return;
                        }
                        if (destroyed) {
                            stripPending.remove(k);
                            if (bmp != null && !bmp.isRecycled()) bmp.recycle();
                            return;
                        }
                        if (bmp == null) {
                            stripPending.remove(k);
                            return;
                        }
                        if (!inDesired(page, lastDesiredTop, lastDesiredBottom)
                                || stripPages.containsKey(k)) {
                            stripPending.remove(k);
                            if (!bmp.isRecycled()) bmp.recycle();
                            return;
                        }
                        stripPending.remove(k);
                        stripPages.put(k, bmp);
                        if (pageView != null) pageView.addStripPage(page, bmp);
                    }
                });
            }
        });
    }

    private void openVolume(final int startPageExtra) {
        final String lower = file.getName().toLowerCase(Locale.US);
        if (lower.endsWith(".cbr")) {
            showStatus("CBR (RAR) archives are not supported by the manga reader yet.");
            return;
        }
        worker.execute(new Runnable() {
            @Override
            public void run() {
                final MangaPages.Archive opened = MangaPages.open(file);
                if (opened == null) {
                    main.post(new Runnable() {
                        @Override
                        public void run() {
                            if (!destroyed) showStatus("Cannot open this volume.\n\n" + file.getName());
                        }
                    });
                    return;
                }
                final int pages = opened.pageCount();
                int start = startPageExtra > 0 ? startPageExtra : MangaStore.savedPage(MangaReaderActivity.this, file);
                if (start <= 0) start = 1;
                if (start > pages) start = pages;
                final int page0 = start - 1;
                final Bitmap bmp = MangaPages.loadPage(opened, page0, targetW);
                if (bmp == null) {
                    opened.close();
                    main.post(new Runnable() {
                        @Override
                        public void run() {
                            if (!destroyed) showStatus("Cannot decode the pages of this volume.");
                        }
                    });
                    return;
                }
                main.post(new Runnable() {
                    @Override
                    public void run() {
                        if (destroyed) {
                            bmp.recycle();
                            opened.close();
                            return;
                        }
                        archive = opened;
                        total = pages;
                        cache.put(Integer.valueOf(page0), bmp);
                        display(page0, bmp, true);
                        resetNextChapterState();
                        prefetch(page0 + 1);
                    }
                });
            }
        });
    }

    private void handleTouchInternal(MotionEvent e) {
        if (e == null) return;
        int action = e.getActionMasked();
        if (controlsVisible || illuminationVisible) {
            if (action == MotionEvent.ACTION_UP) {
                if (controlsVisible) setControlsVisible(false);
                if (illuminationVisible) setIlluminationVisible(false);
            }
            return;
        }
        int topEdge = MangaUi.px(this, 64f);
        if (pageView != null && pageView.getHeight() > 0) {
            topEdge = Math.max(topEdge, (int) (pageView.getHeight() * SCROLL_BAND));
        }
        int pullThreshold = Math.max(60, MangaUi.px(this, 48f));
        if (action == MotionEvent.ACTION_DOWN) {
            downX = e.getX();
            downY = e.getY();
            pullFired = false;
            return;
        }
        if (action == MotionEvent.ACTION_MOVE) {
            float dx = e.getX() - downX;
            float dy = e.getY() - downY;
            if (!pullFired && downY <= topEdge && dy > pullThreshold
                    && Math.abs(dy) > Math.abs(dx) * 1.5f) {
                pullFired = true;
                setBarVisible(true);
            }
            return;
        }
        if (action == MotionEvent.ACTION_CANCEL) {
            pullFired = false;
            return;
        }
        if (action != MotionEvent.ACTION_UP) return;
        if (pullFired) {
            pullFired = false;
            return;
        }
        float dx = e.getX() - downX;
        float dy = e.getY() - downY;
        // Pull down from the top edge always opens the top bar. It never scrolls
        // the page and never turns the page, on every page including page 1.
        if (downY <= topEdge && dy > pullThreshold && Math.abs(dy) > Math.abs(dx) * 1.5f) {
            setBarVisible(true);
            return;
        }
        int fling = Math.max(70, MangaUi.px(this, 56f));
        if (Math.abs(dx) > fling && Math.abs(dx) > Math.abs(dy) * 1.5f) {
            if (continuous) return;
            if (barVisible) setBarVisible(false);
            turn(dx < 0 ? 1 : -1);
            return;
        }
        if (Math.abs(dy) > fling && Math.abs(dy) > Math.abs(dx) * 1.5f) {
            if (barVisible) setBarVisible(false);
            if (swipeScroll) scrollStep(dy < 0 ? 1 : -1);
            return;
        }
        if (Math.abs(dx) < fling && Math.abs(dy) < fling) {
            if (barVisible) {
                setBarVisible(false);
                return;
            }
            if (pageView == null) return;
            int vw = pageView.getWidth();
            int vh = pageView.getHeight();
            if (vw <= 0 || vh <= 0) return;
            float fx = e.getX() / vw;
            float fy = e.getY() / vh;
            if (fy < SCROLL_BAND) {
                scrollStep(-1);
            } else if (fy > 1f - SCROLL_BAND) {
                scrollStep(1);
            } else if (fx < TURN_BAND) {
                if (!continuous) turn(-1);
            } else if (fx > 1f - TURN_BAND) {
                if (!continuous) turn(1);
            }
        }
    }

    private boolean handleTouch(MotionEvent e) {
        handleTouchInternal(e);
        return true;
    }

    private void scrollStep(int dir) {
        if (pageView == null) return;
        int vh = pageView.getHeight();
        if (vh <= 0) return;
        int step = Math.max(1, Math.round(vh * scrollPercent / 100f));
        scrollPage(dir * step);
    }

    private void scrollPage(int dy) {
        if (pageView == null) return;
        boolean moved = pageView.scrollBy(dy);
        Log.i(TAG, "reader scroll " + (dy < 0 ? "up" : "down") + " moved=" + moved);
        if (continuous && dy > 0 && isAtChapterEnd()) {
            handleChapterEnd();
            return;
        }
        updateNextDownloadButton();
    }

    private void setBarVisible(boolean visible) {
        if (bar == null || barVisible == visible) return;
        barVisible = visible;
        bar.setVisibility(visible ? View.VISIBLE : View.GONE);
        if (visible) updateStatusIcons();
        EinkRefresh.fullRefresh(rootView, false);
    }

    private void turn(int delta) {
        if (total <= 0 || continuous || chapterSwitching) return;
        int target = current + delta;
        if (target >= total) {
            if (delta > 0) handleChapterEnd();
            return;
        }
        if (target < 0) return;
        Bitmap cached = cache.get(Integer.valueOf(target));
        if (cached != null && !cached.isRecycled()) {
            display(target, cached, false);
            prefetch(target + 1);
            return;
        }
        loadPage(target);
    }

    private void loadPage(final int page0) {
        final MangaPages.Archive a = archive;
        if (a == null) return;
        final int request = ++gen;
        worker.execute(new Runnable() {
            @Override
            public void run() {
                if (destroyed || request != gen) return;
                final Bitmap bmp = MangaPages.loadPage(a, page0, targetW);
                main.post(new Runnable() {
                    @Override
                    public void run() {
                        if (destroyed || request != gen) {
                            if (bmp != null && bmp != cache.get(Integer.valueOf(page0))) bmp.recycle();
                            return;
                        }
                        if (bmp == null) {
                            showStatus("Cannot decode page " + (page0 + 1) + ".");
                            return;
                        }
                        cache.put(Integer.valueOf(page0), bmp);
                        display(page0, bmp, false);
                        prefetch(page0 + 1);
                    }
                });
            }
        });
    }

    private void prefetch(final int page0) {
        if (continuous) return;
        final MangaPages.Archive a = archive;
        if (a == null || page0 < 0 || page0 >= total) return;
        if (cache.get(Integer.valueOf(page0)) != null) return;
        if (prefetching >= 0) return;
        prefetching = page0;
        final int request = gen;
        worker.execute(new Runnable() {
            @Override
            public void run() {
                if (destroyed || continuous || request != gen) {
                    main.post(new Runnable() {
                        @Override
                        public void run() {
                            if (prefetching == page0) prefetching = -1;
                        }
                    });
                    return;
                }
                final Bitmap bmp = MangaPages.loadPage(a, page0, targetW);
                main.post(new Runnable() {
                    @Override
                    public void run() {
                        if (prefetching == page0) prefetching = -1;
                        if (bmp == null) return;
                        if (destroyed || continuous) {
                            bmp.recycle();
                            return;
                        }
                        if (cache.get(Integer.valueOf(page0)) == null) {
                            cache.put(Integer.valueOf(page0), bmp);
                        } else {
                            bmp.recycle();
                        }
                    }
                });
            }
        });
    }

    private void display(int page0, Bitmap bmp, boolean first) {
        if (statusView != null) statusView.setVisibility(View.GONE);
        if (continuous) {
            startContinuous(page0, bmp, first);
            return;
        }
        current = page0;
        if (pageView != null) pageView.setPage(bmp);
        setCurrentPage(page0, first);
    }

    private void startContinuous(int page0, Bitmap bmp, boolean first) {
        if (pageView == null) {
            if (bmp != null && !bmp.isRecycled()) bmp.recycle();
            return;
        }
        cache.remove(Integer.valueOf(page0));
        stripEpoch++;
        stripPending.clear();
        stripPages.clear();
        pageView.clearStrip();
        pageView.setContinuous(true);
        pageView.setZoom(zoomPercent / 100f);
        recycleCacheRemaining();
        stripPages.put(Integer.valueOf(page0), bmp);
        pageView.addStripPage(page0, bmp);
        setCurrentPage(page0, first);
        syncContinuous(page0, page0);
    }

    private void updatePagePill() {
        if (pagePill == null) return;
        if (total > 0) {
            pagePill.setText((current + 1) + "/" + total);
        } else {
            pagePill.setText("1/1");
        }
    }

    private void setCurrentPage(int page0, boolean first) {
        current = page0;
        updatePagePill();
        MangaStore.savePage(this, file, page0 + 1);
        if (first) MangaSleepCover.onMangaRead(getApplicationContext());
        turns++;
        boolean refresh = first || (turns % REFRESH_EVERY_TURNS == 0);
        if (refresh) EinkRefresh.fullRefresh(rootView, true);
        Log.d(TAG, "reader page=" + (page0 + 1) + "/" + total + " refresh=" + refresh);
        updateNextDownloadButton();
    }

    private void clearNextChapterState() {
        onlineNextGen++;
        nextLocalFile = null;
        nextOnline = null;
        onlineNextLoading = false;
        onlineNextChecked = false;
        onlineNextFailed = false;
        pendingDownloadAfterResolve = false;
        nextDownloadPct = -1;
        nextDownloadError = null;
        updateNextDownloadButton();
    }

    private void resetNextChapterState() {
        onlineNextGen++;
        nextLocalFile = MangaStore.nextChapterFile(file);
        nextOnline = null;
        onlineNextLoading = false;
        onlineNextChecked = false;
        onlineNextFailed = false;
        pendingDownloadAfterResolve = false;
        nextDownloadPct = -1;
        nextDownloadError = null;
        updateNextDownloadButton();
        resolveOnlineNextIfPossible();
    }

    private boolean resolveOnlineNextIfPossible() {
        if (destroyed || chapterSwitching || file == null || onlineNextLoading) return false;
        final File currentFile = file;
        if (MangaStore.readLibraryInfo(currentFile.getParentFile()) == null) {
            onlineNextChecked = true;
            onlineNextFailed = false;
            updateNextDownloadButton();
            return false;
        }
        if (!MangaOnline.isNetworkConnected(this)) {
            onlineNextChecked = true;
            onlineNextFailed = true;
            updateNextDownloadButton();
            return false;
        }
        final int gen = ++onlineNextGen;
        onlineNextLoading = true;
        onlineNextChecked = false;
        onlineNextFailed = false;
        updateNextDownloadButton();
        downloadWorker.execute(new Runnable() {
            @Override
            public void run() {
                MangaNextChapter.OnlineNext found = null;
                boolean lookupOk = false;
                try {
                    if (ensureRakuBridge(20000L) && !destroyed && gen == onlineNextGen) {
                        MangaNextChapter.Lookup lookup = MangaNextChapter.lookupOnlineNext(
                                getApplicationContext(), currentFile);
                        found = lookup.next;
                        lookupOk = lookup.ok;
                    }
                } catch (Throwable t) {
                    Log.w(TAG, "next online resolve failed: " + t);
                }
                final MangaNextChapter.OnlineNext result = found;
                final boolean ok = lookupOk;
                main.post(new Runnable() {
                    @Override
                    public void run() {
                        if (destroyed || gen != onlineNextGen || file == null
                                || !file.getAbsolutePath().equals(currentFile.getAbsolutePath())) return;
                        onlineNextLoading = false;
                        onlineNextChecked = true;
                        if (result != null) {
                            File matching = MangaStore.findChapter(result.mangaTitle, result.chapterTitle);
                            if (matching != null && matching.isFile()) {
                                nextLocalFile = matching;
                                nextOnline = null;
                                onlineNextFailed = false;
                            } else if (nextLocalFile != null && nextLocalFile.isFile()
                                    && MangaNextChapter.matchesOnlineChapter(nextLocalFile, result)) {
                                nextOnline = null;
                                onlineNextFailed = false;
                            } else {
                                // Do not skip a missing episode to a later downloaded chapter.
                                nextLocalFile = null;
                                nextOnline = result;
                                onlineNextFailed = false;
                            }
                        } else {
                            nextOnline = null;
                            onlineNextFailed = !ok;
                        }
                        if (result == null && !ok) Log.w(TAG, "next online lookup unavailable");
                        updateNextDownloadButton();
                        if (nextOnline != null && pendingDownloadAfterResolve) {
                            pendingDownloadAfterResolve = false;
                            startNextDownload();
                        } else if (nextOnline == null) {
                            pendingDownloadAfterResolve = false;
                        }
                    }
                });
            }
        });
        return true;
    }

    private boolean ensureRakuBridge(long timeoutMs) {
        if (RakuClient.ping()) return true;
        if (destroyed) return false;
        final Context app = getApplicationContext();
        if (!RakuBridge.isInstalled(app)) return false;
        if (!bridgeStartedByReader) {
            main.post(new Runnable() {
                @Override
                public void run() {
                    if (!destroyed) {
                        RakuBridge.start(app);
                        bridgeStartedByReader = true;
                    }
                }
            });
        }
        long deadline = System.currentTimeMillis() + timeoutMs;
        boolean alive = false;
        while (!destroyed && !alive && System.currentTimeMillis() < deadline) {
            try {
                Thread.sleep(450L);
            } catch (Throwable ignored) {
            }
            if (destroyed) return false;
            alive = RakuClient.ping();
        }
        return alive || (!destroyed && RakuClient.ping());
    }

    private void handleChapterEnd() {
        if (destroyed || chapterSwitching || downloadingNext) return;
        if (nextLocalFile != null && nextLocalFile.isFile()) {
            switchToChapter(nextLocalFile, true);
            return;
        }
        if (nextLocalFile != null) {
            nextLocalFile = null;
            nextOnline = null;
            onlineNextChecked = false;
            onlineNextFailed = false;
        }
        if (!onlineNextChecked && !onlineNextLoading) {
            resolveOnlineNextIfPossible();
        }
        updateNextDownloadButton();
    }

    private boolean isAtChapterEnd() {
        if (total <= 0 || archive == null) return false;
        if (continuous) {
            if (pageView == null) return false;
            return pageView.isAtBottom() && lastDesiredBottom >= total - 1;
        }
        return current >= total - 1;
    }

    private void updateNextDownloadButton() {
        if (nextDownloadButton == null) return;
        if (chapterSwitching) {
            applyNextDownloadState(false, "DOWNLOAD NEXT EPISODE", true);
            return;
        }
        boolean hasLocal = nextLocalFile != null && nextLocalFile.isFile();
        boolean atEnd = isAtChapterEnd();
        boolean show = false;
        boolean enabled = true;
        String label = "DOWNLOAD NEXT EPISODE";
        if (downloadingNext) {
            show = true;
            enabled = false;
            label = nextDownloadPct >= 0
                    ? ("DOWNLOADING " + nextDownloadPct + "%")
                    : "DOWNLOADING NEXT EPISODE...";
        } else if (!hasLocal && atEnd) {
            if (nextOnline != null) {
                show = true;
                enabled = true;
                label = nextDownloadError != null
                        ? "RETRY DOWNLOAD NEXT EPISODE" : "DOWNLOAD NEXT EPISODE";
            } else if (onlineNextLoading) {
                show = true;
                enabled = false;
                label = "CHECKING NEXT EPISODE...";
            } else if (onlineNextFailed) {
                show = true;
                enabled = true;
                label = nextDownloadError != null
                        ? "RETRY DOWNLOAD NEXT EPISODE" : "DOWNLOAD NEXT EPISODE";
            }
        }
        applyNextDownloadState(show, label, enabled);
    }

    private void applyNextDownloadState(boolean show, String label, boolean enabled) {
        if (nextDownloadButton == null) return;
        String safeLabel = label == null ? "" : label;
        boolean changed = show != nextDownloadVisible
                || (show && (enabled != nextDownloadEnabled || !safeLabel.equals(nextDownloadLabel)));
        nextDownloadVisible = show;
        nextDownloadEnabled = enabled;
        nextDownloadLabel = safeLabel;
        if (!changed) return;
        if (show) {
            nextDownloadButton.setText(safeLabel);
            nextDownloadButton.setEnabled(enabled);
            nextDownloadButton.setClickable(enabled);
            nextDownloadButton.setTextColor(enabled ? 0xFFFFFFFF : 0xFFBBBBBB);
            nextDownloadButton.setVisibility(View.VISIBLE);
        } else {
            nextDownloadButton.setVisibility(View.GONE);
        }
        if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
    }

    private void onDownloadNextClick() {
        if (destroyed || chapterSwitching || downloadingNext) return;
        if (nextLocalFile != null && nextLocalFile.isFile()) {
            switchToChapter(nextLocalFile, true);
            return;
        }
        if (nextOnline == null) {
            pendingDownloadAfterResolve = true;
            nextDownloadError = null;
            if (!resolveOnlineNextIfPossible()) {
                if (!onlineNextLoading) {
                    pendingDownloadAfterResolve = false;
                    onlineNextFailed = true;
                    nextDownloadError = "Next episode unavailable";
                    updateNextDownloadButton();
                }
            }
            return;
        }
        startNextDownload();
    }

    private void startNextDownload() {
        if (destroyed || chapterSwitching || downloadingNext || nextOnline == null) return;
        final MangaNextChapter.OnlineNext target = nextOnline;
        downloadingNext = true;
        nextDownloadPct = -1;
        nextDownloadError = null;
        final int gen = ++downloadGen;
        updateNextDownloadButton();
        final Context app = getApplicationContext();
        downloadWorker.execute(new Runnable() {
            @Override
            public void run() {
                runNextDownload(app, target, gen);
            }
        });
    }

    private void postNextDownloadPct(final int gen, final int pct) {
        main.post(new Runnable() {
            @Override
            public void run() {
                if (destroyed || gen != downloadGen || !downloadingNext) return;
                if (pct == nextDownloadPct) return;
                nextDownloadPct = pct;
                updateNextDownloadButton();
            }
        });
    }

    private void runNextDownload(Context app, MangaNextChapter.OnlineNext target, int gen) {
        String path = null;
        String err = null;
        String jobId = null;
        try {
            if (!ensureRakuBridge(30000L)) {
                err = "Online engine unavailable";
            } else {
                String dir = RakuClient.downloadDir();
                path = RakuClient.chapterPath(dir, target.sourceId, target.mangaId, target.chapterId);
                if (path == null || !(new File(path).isFile())) {
                    RakuClient.Resp r = RakuClient.createDownloadJob(
                            target.sourceId, target.mangaId, target.chapterId);
                    if (!r.ok()) {
                        err = "Could not start download: " + r.message();
                    } else {
                        jobId = parseJobId(r.body);
                        if (jobId == null || jobId.length() == 0) {
                            err = "Could not start download";
                        } else {
                            activeNextJobId = jobId;
                            long deadline = System.currentTimeMillis() + 240000L;
                            int misses = 0;
                            while (!destroyed && gen == downloadGen
                                    && System.currentTimeMillis() < deadline) {
                                RakuClient.Resp jr = RakuClient.job(jobId);
                                if (!jr.ok()) {
                                    String p = RakuClient.chapterPath(dir, target.sourceId,
                                            target.mangaId, target.chapterId);
                                    if (p != null) {
                                        path = p;
                                        err = null;
                                        break;
                                    }
                                    misses++;
                                    if (misses >= 3) {
                                        err = jr.message();
                                        break;
                                    }
                                    try {
                                        Thread.sleep(400L);
                                    } catch (Throwable ignored) {
                                    }
                                    continue;
                                }
                                misses = 0;
                                JSONObject jo = jr.obj();
                                if (jo == null) {
                                    err = "Invalid download reply";
                                    break;
                                }
                                String type = jo.optString("type", "");
                                if ("COMPLETED".equals(type)) {
                                    JSONArray data = jo.optJSONArray("data");
                                    if (data != null && data.length() > 0 && !data.isNull(0)) {
                                        path = data.optString(0, "");
                                    }
                                    if (path == null || path.length() == 0) {
                                        path = RakuClient.chapterPath(dir, target.sourceId,
                                                target.mangaId, target.chapterId);
                                    }
                                    if (path == null || path.length() == 0) {
                                        err = "No file path returned";
                                    }
                                    break;
                                }
                                if ("ERROR".equals(type)) {
                                    JSONObject ed = jo.optJSONObject("data");
                                    String m = ed != null ? RakuClient.str(ed, "message", "") : "";
                                    err = m.length() > 0 ? m : "Download failed";
                                    break;
                                }
                                if ("PENDING".equals(type)) {
                                    JSONObject pd = jo.optJSONObject("data");
                                    if (pd != null && "DOWNLOADING".equals(pd.optString("type", ""))) {
                                        int processed = pd.optInt("processed", 0);
                                        int total = pd.optInt("total", 0);
                                        int pct = total > 0
                                                ? Math.max(0, Math.min(100, processed * 100 / total))
                                                : -1;
                                        postNextDownloadPct(gen, pct);
                                    }
                                }
                                try {
                                    Thread.sleep(600L);
                                } catch (Throwable ignored) {
                                }
                            }
                            activeNextJobId = null;
                            if (destroyed || gen != downloadGen) {
                                RakuClient.cancelJob(jobId);
                                return;
                            }
                            if (err == null && (path == null || path.length() == 0
                                    || !(new File(path).isFile()))) {
                                err = "Download failed";
                            }
                        }
                    }
                }
            }
        } catch (Throwable t) {
            err = t.getMessage() == null ? t.toString() : t.getMessage();
        } finally {
            if (jobId != null && jobId.equals(activeNextJobId)) activeNextJobId = null;
        }
        if (destroyed || gen != downloadGen) return;
        if (path == null || path.length() == 0 || !(new File(path).isFile())) {
            final String fail = err == null ? "Download failed" : err;
            Log.w(TAG, "next episode download failed: " + fail);
            main.post(new Runnable() {
                @Override
                public void run() {
                    if (destroyed || gen != downloadGen) return;
                    downloadingNext = false;
                    nextDownloadPct = -1;
                    nextDownloadError = fail;
                    updateNextDownloadButton();
                }
            });
            return;
        }
        File dest = null;
        try {
            MangaStore.linkOnlineChapter(app,
                    MangaStore.chapterTarget(target.mangaTitle, target.chapterTitle, path),
                    new File(path));
            dest = MangaStore.importChapter(new File(path), target.mangaTitle, target.chapterTitle);
            if (dest != null) {
                AniListSync.rememberChapterNumber(dest, target.chapterNumber);
                MangaStore.saveLibraryEntry(app, target.mangaTitle, target.sourceId,
                        target.mangaId, null);
            }
        } catch (Throwable t) {
            Log.w(TAG, "next episode import failed: " + t);
        }
        final File imported = dest;
        main.post(new Runnable() {
            @Override
            public void run() {
                if (destroyed || gen != downloadGen) return;
                if (imported != null && imported.isFile()) {
                    downloadingNext = false;
                    nextDownloadPct = -1;
                    nextDownloadError = null;
                    switchToChapter(imported, true);
                } else {
                    downloadingNext = false;
                    nextDownloadPct = -1;
                    nextDownloadError = "Could not save the next episode";
                    updateNextDownloadButton();
                }
            }
        });
        try {
            RakuClient.updateLastRead(target.sourceId, target.mangaId, target.chapterId);
            RakuClient.markChapterRead(target.sourceId, target.mangaId, target.chapterId, true);
        } catch (Throwable ignored) {
        }
    }

    private static String parseJobId(String body) {
        try {
            JSONArray arr = new JSONArray("[" + body + "]");
            String id = arr.optString(0, "");
            if (id == null) return null;
            id = id.trim();
            if (id.startsWith("\"") && id.endsWith("\"") && id.length() >= 2) {
                id = id.substring(1, id.length() - 1);
            }
            return id;
        } catch (Throwable t) {
            return null;
        }
    }

    private void switchToChapter(final File nextFile, final boolean fromEnd) {
        if (destroyed || chapterSwitching || nextFile == null || !nextFile.isFile()) return;
        final File oldFile = file;
        final MangaPages.Archive oldArchive = archive;
        final int oldTotal = total;
        chapterSwitching = true;
        gen++;
        stripEpoch++;
        stripPending.clear();
        prefetching = -1;
        if (fromEnd && oldFile != null && oldTotal > 0) {
            MangaStore.savePage(this, oldFile, oldTotal);
        }
        final int request = ++openGen;
        clearNextChapterState();
        if (pageView != null) {
            if (continuous) {
                pageView.clearStrip();
            } else {
                pageView.setPage(null);
            }
        }
        for (Bitmap b : stripPages.values()) {
            if (b != null && !b.isRecycled()) b.recycle();
        }
        stripPages.clear();
        recycleCacheRemaining();
        archive = null;
        total = 0;
        current = 0;
        lastDesiredTop = -1;
        lastDesiredBottom = -1;
        if (statusView != null) statusView.setVisibility(View.GONE);
        final Context app = getApplicationContext();
        final boolean finishOld = fromEnd && oldFile != null && oldTotal > 0;
        worker.execute(new Runnable() {
            @Override
            public void run() {
                if (oldArchive != null) {
                    try {
                        oldArchive.close();
                    } catch (Throwable ignored) {
                    }
                }
                if (finishOld) {
                    try {
                        AniListSync.onChapterCompleted(app, oldFile);
                        MangaStore.handleAutoDelete(app, oldFile);
                    } catch (Throwable t) {
                        Log.w(TAG, "chapter completion failed: " + t);
                    }
                }
                if (destroyed || request != openGen) return;
                final MangaPages.Archive opened = MangaPages.open(nextFile);
                if (opened == null) {
                    main.post(new Runnable() {
                        @Override
                        public void run() {
                            if (destroyed || request != openGen) return;
                            chapterSwitching = false;
                            showStatus("Cannot open next chapter.\n\n" + nextFile.getName());
                        }
                    });
                    return;
                }
                final int pages = opened.pageCount();
                final Bitmap bmp = pages > 0 ? MangaPages.loadPage(opened, 0, targetW) : null;
                if (bmp == null) {
                    opened.close();
                    main.post(new Runnable() {
                        @Override
                        public void run() {
                            if (destroyed || request != openGen) return;
                            chapterSwitching = false;
                            showStatus("Cannot read the next chapter.\n\n" + nextFile.getName());
                        }
                    });
                    return;
                }
                main.post(new Runnable() {
                    @Override
                    public void run() {
                        if (destroyed || request != openGen) {
                            if (!bmp.isRecycled()) bmp.recycle();
                            opened.close();
                            return;
                        }
                        file = nextFile;
                        archive = opened;
                        total = pages;
                        current = 0;
                        cache.put(Integer.valueOf(0), bmp);
                        display(0, bmp, true);
                        prefetch(1);
                        chapterSwitching = false;
                        resetNextChapterState();
                    }
                });
            }
        });
    }

    private void showStatus(String message) {
        if (statusView == null) return;
        statusView.setText(message);
        statusView.setVisibility(View.VISIBLE);
        if (bar != null) bar.setVisibility(View.GONE);
        barVisible = false;
    }

    @Override
    protected void onDestroy() {
        destroyed = true;
        downloadGen++;
        onlineNextGen++;
        gen++;
        stripEpoch++;
        stripPending.clear();
        for (Bitmap b : stripPages.values()) {
            if (b != null && !b.isRecycled()) b.recycle();
        }
        stripPages.clear();
        cache.evictAll();
        final MangaPages.Archive a = archive;
        archive = null;
        final boolean completed = isFinishing() && file != null && total > 0 && current >= total - 1;
        final File completedFile = file;
        pendingDownloadAfterResolve = false;
        final String cancelJobId = activeNextJobId;
        activeNextJobId = null;
        final boolean stopBridge = bridgeStartedByReader;
        if (cancelJobId != null) {
            Thread cancelThread = new Thread(new Runnable() {
                @Override
                public void run() {
                    try {
                        RakuClient.cancelJob(cancelJobId);
                    } catch (Throwable ignored) {
                    }
                    if (stopBridge) {
                        try {
                            RakuBridge.stop(getApplicationContext());
                        } catch (Throwable ignored) {
                        }
                    }
                }
            }, "MangaNextCancel");
            cancelThread.setDaemon(true);
            cancelThread.start();
        } else if (stopBridge) {
            try {
                RakuBridge.stop(getApplicationContext());
            } catch (Throwable ignored) {
            }
        }
        downloadWorker.shutdownNow();
        final Context app = getApplicationContext();
        worker.execute(new Runnable() {
            @Override
            public void run() {
                if (a != null) {
                    try { a.close(); } catch (Throwable ignored) {}
                }
                if (completed) {
                    AniListSync.onChapterCompleted(app, completedFile);
                    MangaStore.handleAutoDelete(app, completedFile);
                }
            }
        });
        worker.shutdown();
        super.onDestroy();
    }
}
