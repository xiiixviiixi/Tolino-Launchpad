package de.telekom.epub.ui.manga;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Bitmap;
import android.graphics.drawable.ColorDrawable;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.PopupWindow;
import android.widget.ProgressBar;
import android.widget.TextView;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.File;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;

/**
 * Series detail: cover, title, total volumes, overall progress, CONTINUE
 * button and a paginated volume list. Tap a volume to launch the reader.
 */
public final class MangaDetailActivity extends Activity {
    private static final String TAG = "TOLINO_MANGA";
    private static final int PAGE_SIZE = 6;
    private static final int REFRESH_EVERY_TURNS = 4;
    private static final int HEADER_MENU_WIDTH_PX = 280;
    private static final int HEADER_MENU_POINTER_RIGHT_PX = 17;
    private static final int HEADER_MENU_POINTER_WIDTH_PX = 27;

    private final Handler handler = new Handler(Looper.getMainLooper());
    private View rootView;
    private ImageView coverView;
    private TextView placeholder;
    private TextView nameView;
    private TextView countView;
    private ProgressBar progressBar;
    private TextView progressText;
    private TextView continueButton;
    private ImageView sortButton;
    private LinearLayout list;
    private View prevButton;
    private View nextButton;
    private TextView pageLabel;
    private ImageView wifiIcon;
    private ImageView batteryIcon;
    private ImageView menuButton;
    private View headerView;
    private View headerCoverBox;
    private View headerInfo;
    private View headerActions;
    private View statusIcons;
    private View selectActions;
    private TextView cancelSelectButton;
    private TextView deleteSelectedButton;
    private BroadcastReceiver statusReceiver;

    private String seriesId;
    private MangaStore.Series series;
    private MangaSwipe swipe;
    private final ArrayList<MangaStore.Volume> orderedVolumes = new ArrayList<MangaStore.Volume>();
    private boolean sortDescending = false;
    private int page = 0;
    private int turns = 0;
    private int loadGen = 0;
    private boolean destroyed = false;
    private PopupWindow volumeMenu;
    private PopupWindow headerMenu;
    private PopupWindow coverMenu;
    private boolean coverBusy = false;
    private boolean metadataBusy = false;
    private boolean selectMode = false;
    private boolean hideRead = false;
    private final HashSet<String> selectedVolumes = new HashSet<String>();
    private View tabDownloaded;
    private View tabAvailable;
    private TextView tabDownloadedLabel;
    private TextView tabAvailableLabel;
    private TextView statusText;
    private int tab = 0;
    private MangaStore.LibraryInfo libInfo;
    private final ArrayList<JSONObject> onlineRaw = new ArrayList<JSONObject>();
    private final ArrayList<OnlineChapter> onlineChapters = new ArrayList<OnlineChapter>();
    private final ArrayList<OnlineChapter> availableChapters = new ArrayList<OnlineChapter>();
    private final HashMap<String, Integer> chapterProgress = new HashMap<String, Integer>();
    private final HashMap<String, View> onlineRows = new HashMap<String, View>();
    private boolean onlineLoading = false;
    private boolean onlineLoaded = false;
    private String onlineError = null;
    private int onlineGen = 0;
    private String busyChapterId = null;
    private volatile String activeJobId = null;
    private boolean bridgeStartedByUs = false;
    private long lastProgressRefresh = 0L;
    private final ExecutorService io = Executors.newCachedThreadPool(new ThreadFactory() {
        @Override
        public Thread newThread(Runnable r) {
            Thread t = new Thread(r, "MangaDetailOnline");
            t.setDaemon(true);
            return t;
        }
    });

    private static final class OnlineChapter {
        final JSONObject ch;
        final String id;
        final String title;

        OnlineChapter(JSONObject ch, String id, String title) {
            this.ch = ch;
            this.id = id;
            this.title = title;
        }
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        AniListStore.init(getApplicationContext());
        int layout = MangaUi.res(this, "activity_manga_detail", "layout");
        if (layout == 0) {
            Log.e(TAG, "activity_manga_detail layout missing");
            finish();
            return;
        }
        setContentView(layout);
        swipe = new MangaSwipe(this, new MangaSwipe.Listener() {
            @Override
            public void onSwipe(int direction) {
                turn(direction);
            }
        });

        seriesId = getIntent() == null ? null : getIntent().getStringExtra("series_id");
        hideRead = MangaSettings.hideRead(this);
        rootView = findViewById(MangaUi.id(this, "manga_detail_root"));
        wifiIcon = (ImageView) findViewById(MangaUi.id(this, "manga_detail_wifi"));
        batteryIcon = (ImageView) findViewById(MangaUi.id(this, "manga_detail_battery"));
        menuButton = (ImageView) findViewById(MangaUi.id(this, "manga_detail_menu"));
        statusIcons = findViewById(MangaUi.id(this, "manga_detail_status_icons"));
        selectActions = findViewById(MangaUi.id(this, "manga_detail_select_actions"));
        cancelSelectButton = (TextView) findViewById(MangaUi.id(this, "manga_detail_cancel"));
        deleteSelectedButton = (TextView) findViewById(
                MangaUi.id(this, "manga_detail_delete_selected"));
        coverView = (ImageView) findViewById(MangaUi.id(this, "manga_detail_cover"));
        placeholder = (TextView) findViewById(MangaUi.id(this, "manga_detail_placeholder"));
        final View coverBox = findViewById(MangaUi.id(this, "manga_detail_cover_box"));
        headerView = findViewById(MangaUi.id(this, "manga_detail_header"));
        headerCoverBox = coverBox;
        headerInfo = findViewById(MangaUi.id(this, "manga_detail_header_info"));
        headerActions = findViewById(MangaUi.id(this, "manga_detail_header_actions"));
        View.OnLongClickListener coverLongClick = new View.OnLongClickListener() {
            @Override
            public boolean onLongClick(View v) {
                if (selectMode) return true;
                showCoverMenu(coverBox != null ? coverBox : v);
                return true;
            }
        };
        if (coverBox != null) {
            coverBox.setLongClickable(true);
            coverBox.setOnLongClickListener(coverLongClick);
        }
        if (coverView != null) {
            coverView.setLongClickable(true);
            coverView.setOnLongClickListener(coverLongClick);
        }
        if (placeholder != null) {
            placeholder.setLongClickable(true);
            placeholder.setOnLongClickListener(coverLongClick);
        }
        nameView = (TextView) findViewById(MangaUi.id(this, "manga_detail_name"));
        countView = (TextView) findViewById(MangaUi.id(this, "manga_detail_count"));
        progressBar = (ProgressBar) findViewById(MangaUi.id(this, "manga_detail_progress"));
        progressText = (TextView) findViewById(MangaUi.id(this, "manga_detail_progress_text"));
        continueButton = (TextView) findViewById(MangaUi.id(this, "manga_detail_continue"));
        list = (LinearLayout) findViewById(MangaUi.id(this, "manga_detail_list"));
        prevButton = findViewById(MangaUi.id(this, "manga_detail_prev"));
        nextButton = findViewById(MangaUi.id(this, "manga_detail_next"));
        pageLabel = (TextView) findViewById(MangaUi.id(this, "manga_detail_page"));
        tabDownloaded = findViewById(MangaUi.id(this, "manga_detail_tab_downloaded"));
        tabAvailable = findViewById(MangaUi.id(this, "manga_detail_tab_available"));
        tabDownloadedLabel = (TextView) findViewById(
                MangaUi.id(this, "manga_detail_tab_downloaded_label"));
        tabAvailableLabel = (TextView) findViewById(
                MangaUi.id(this, "manga_detail_tab_available_label"));
        statusText = (TextView) findViewById(MangaUi.id(this, "manga_detail_status"));
        if (tabDownloaded != null) {
            tabDownloaded.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    setTab(0);
                }
            });
        }
        if (tabAvailable != null) {
            tabAvailable.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    setTab(1);
                }
            });
        }

        View back = findViewById(MangaUi.id(this, "manga_detail_back"));
        if (back != null) {
            back.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    finish();
                }
            });
        }
        if (continueButton != null) {
            continueButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    openContinue();
                }
            });
        }
        if (menuButton != null) {
            menuButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    showHeaderMenu(v);
                }
            });
        }
        if (cancelSelectButton != null) {
            cancelSelectButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    exitSelectMode();
                }
            });
        }
        if (deleteSelectedButton != null) {
            deleteSelectedButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    confirmDeleteSelected();
                }
            });
        }
        if (prevButton != null) {
            prevButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    turn(-1);
                }
            });
        }
        if (nextButton != null) {
            nextButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    turn(1);
                }
            });
        }
        sortDescending = MangaSettings.defaultSortDescending(this);
        sortButton = (ImageView) findViewById(MangaUi.id(this, "manga_detail_sort"));
        if (sortButton != null) {
            sortButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    sortDescending = !sortDescending;
                    updateSortButton();
                    orderVolumes();
                    sortOnlineChapters();
                    page = 0;
                    turns++;
                    renderCurrent();
                    EinkRefresh.fullRefresh(rootView, turns % REFRESH_EVERY_TURNS == 0);
                }
            });
        }
        updateSortButton();
        updateSelectionHeader();
    }

    @Override
    protected void onResume() {
        super.onResume();
        applyLightButton();
        registerStatus();
        updateStatusIcons();
        AniListSync.flushQueueAsync(getApplicationContext());
        loadSeries();
    }

    @Override
    protected void onPause() {
        super.onPause();
        dismissVolumeMenu();
        dismissHeaderMenu();
        dismissCoverMenu();
        if (statusReceiver != null) {
            try {
                unregisterReceiver(statusReceiver);
            } catch (Throwable ignored) {}
            statusReceiver = null;
        }
    }

    private void applyLightButton() {
        try {
            Class<?> cls = Class.forName("de.telekom.epub.ui.activities.LightButton");
            cls.getMethod("apply", Activity.class).invoke(null, this);
        } catch (Throwable t) {
            Log.w(TAG, "light button unavailable: " + t);
        }
    }

    private void registerStatus() {
        if (statusReceiver != null) return;
        statusReceiver = new BroadcastReceiver() {
            @Override
            public void onReceive(Context context, Intent intent) {
                updateStatusIcons();
                String action = intent == null ? null : intent.getAction();
                if (WifiManager.NETWORK_STATE_CHANGED_ACTION.equals(action)
                        || WifiManager.WIFI_STATE_CHANGED_ACTION.equals(action)) {
                    AniListSync.flushQueueAsync(getApplicationContext());
                }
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

    @Override
    public boolean dispatchTouchEvent(MotionEvent ev) {
        if (swipe != null && swipe.handle(ev)) return true;
        return super.dispatchTouchEvent(ev);
    }

    @Override
    protected void onDestroy() {
        destroyed = true;
        onlineGen++;
        final String jid = activeJobId;
        activeJobId = null;
        busyChapterId = null;
        if (jid != null) {
            try {
                io.execute(new Runnable() {
                    @Override
                    public void run() {
                        RakuClient.cancelJob(jid);
                    }
                });
            } catch (Throwable ignored) {}
        }
        io.shutdownNow();
        if (isFinishing() && bridgeStartedByUs) {
            RakuBridge.stop(getApplicationContext());
        }
        dismissVolumeMenu();
        dismissHeaderMenu();
        dismissCoverMenu();
        super.onDestroy();
    }

    private void loadSeries() {
        if (seriesId == null) return;
        final int gen = ++loadGen;
        final Context ctx = getApplicationContext();
        MangaStore.runAsync(new Runnable() {
            @Override
            public void run() {
                final MangaStore.Series loaded = MangaStore.loadSeries(ctx, seriesId);
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        if (destroyed || isFinishing() || gen != loadGen) return;
                        series = loaded;
                        bindSeries();
                        if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
                    }
                });
            }
        });
    }

    private void setTab(int t) {
        if (tab == t) return;
        tab = t;
        page = 0;
        setStatusText("");
        updateTabs();
        if (tab == 1) ensureOnlineChapters();
        renderCurrent();
        if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
    }

    private void updateTabs() {
        if (tabDownloadedLabel != null) tabDownloadedLabel.setSelected(tab == 0);
        if (tabAvailableLabel != null) tabAvailableLabel.setSelected(tab == 1);
    }

    private void renderCurrent() {
        updateTabs();
        if (tab == 0) renderList();
        else renderAvailable();
        applyHeaderMode();
    }

    /** Page 1 shows the full banner. Later pages show a compact header. */
    private void applyHeaderMode() {
        if (headerView == null) return;
        boolean compact = page > 0;
        if (headerView.getLayoutParams() != null) {
            headerView.getLayoutParams().height = compact ? 98 : 256;
            headerView.setPadding(headerView.getPaddingLeft(), compact ? 6 : 8,
                    headerView.getPaddingRight(), compact ? 6 : 8);
        }
        if (headerCoverBox != null && headerCoverBox.getLayoutParams() != null) {
            headerCoverBox.getLayoutParams().width = compact ? 58 : 162;
            headerCoverBox.getLayoutParams().height = compact ? 86 : 236;
            if (compact) {
                headerCoverBox.setPadding(2, 2, 2, 2);
            } else {
                headerCoverBox.setPadding(5, 5, 8, 8);
            }
            headerCoverBox.requestLayout();
        }
        if (headerInfo != null) {
            if (headerInfo instanceof LinearLayout) {
                ((LinearLayout) headerInfo).setGravity(compact
                        ? Gravity.CENTER_VERTICAL : Gravity.TOP);
            }
            headerInfo.setPadding(headerInfo.getPaddingLeft(), compact ? 0 : 4,
                    headerInfo.getPaddingRight(), compact ? 0 : 4);
        }
        if (nameView != null) {
            nameView.setMaxLines(compact ? 1 : 3);
            nameView.setSingleLine(compact);
            nameView.setTextSize(TypedValue.COMPLEX_UNIT_PX, compact ? 21f : 25f);
            nameView.setLineSpacing(0f, compact ? 1f : 0.95f);
        }
        if (countView != null) {
            countView.setVisibility(compact ? View.GONE : View.VISIBLE);
        }
        if (progressText != null) {
            progressText.setVisibility(compact ? View.GONE : View.VISIBLE);
        }
        if (progressBar != null && progressBar.getLayoutParams() != null) {
            progressBar.getLayoutParams().height = compact ? 8 : 10;
            if (progressBar.getLayoutParams() instanceof LinearLayout.LayoutParams) {
                ((LinearLayout.LayoutParams) progressBar.getLayoutParams()).topMargin = compact ? 5 : 14;
            }
            progressBar.requestLayout();
        }
        if (placeholder != null) {
            placeholder.setTextSize(TypedValue.COMPLEX_UNIT_PX, compact ? 14f : 32f);
        }
        boolean showContinue = !compact && continueVolume() != null;
        if (continueButton != null) {
            continueButton.setVisibility(showContinue ? View.VISIBLE : View.GONE);
        }
        if (headerActions != null) {
            headerActions.setVisibility(showContinue ? View.VISIBLE : View.GONE);
        }
        headerView.requestLayout();
    }

    private void setStatusText(String msg) {
        if (statusText == null) return;
        if (msg == null || msg.length() == 0) {
            statusText.setVisibility(View.GONE);
        } else {
            statusText.setText(msg);
            statusText.setVisibility(View.VISIBLE);
        }
    }

    // ---- online chapters (AVAILABLE tab) ----

    private void ensureOnlineChapters() {
        if (onlineLoaded || onlineLoading) return;
        if (libInfo == null) return;
        onlineLoading = true;
        onlineError = null;
        final int gen = ++onlineGen;
        final String source = libInfo.sourceId;
        final String manga = libInfo.mangaId;
        renderAvailable();
        if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
        io.execute(new Runnable() {
            @Override
            public void run() {
                if (!RakuBridge.isInstalled(getApplicationContext())) {
                    postOnlineError(gen, "The online helper is not installed. Open Discover to install it.");
                    return;
                }
                if (!ensureBridgeAlive()) {
                    postOnlineError(gen, "Cannot reach the online engine. Check Wi-Fi and try again.");
                    return;
                }
                RakuClient.Resp cr = RakuClient.chapters(source, manga);
                JSONArray chs = cr.ok() ? cr.arr() : null;
                if (chs == null || chs.length() == 0) {
                    RakuClient.refreshChapters(source, manga);
                    cr = RakuClient.chapters(source, manga);
                    JSONArray chs2 = cr.ok() ? cr.arr() : null;
                    if (chs2 != null) chs = chs2;
                }
                if (chs == null) {
                    postOnlineError(gen, "Could not load chapters.\n\n" + cr.message());
                    return;
                }
                final JSONArray fchs = chs;
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        if (destroyed || gen != onlineGen) return;
                        onlineLoading = false;
                        onlineError = null;
                        buildOnlineChapters(fchs);
                        onlineLoaded = true;
                        page = 0;
                        setStatusText("");
                        renderAvailable();
                        if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
                    }
                });
            }
        });
    }

    private void postOnlineError(final int gen, final String message) {
        handler.post(new Runnable() {
            @Override
            public void run() {
                if (destroyed || gen != onlineGen) return;
                onlineLoading = false;
                onlineError = message;
                renderAvailable();
                if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
            }
        });
    }

    private void buildOnlineChapters(JSONArray arr) {
        onlineRaw.clear();
        if (arr != null) {
            for (int i = 0; i < arr.length(); i++) {
                JSONObject o = arr.optJSONObject(i);
                if (o != null) onlineRaw.add(o);
            }
        }
        sortOnlineChapters();
    }

    private void sortOnlineChapters() {
        if (onlineRaw.size() > 1) {
            Collections.sort(onlineRaw, new Comparator<JSONObject>() {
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
                    return sortDescending ? -c : c;
                }
            });
        }
        onlineChapters.clear();
        int total = onlineRaw.size();
        for (int i = 0; i < total; i++) {
            JSONObject ch = onlineRaw.get(i);
            if (ch == null) continue;
            String id = RakuClient.str(ch, "id", "");
            onlineChapters.add(new OnlineChapter(ch, id, chapterTitle(ch, i, total)));
        }
    }

    private static double chapterNumber(JSONObject ch) {
        if (ch == null) return Double.NaN;
        String num = ch.isNull("chapter_num") ? "" : RakuClient.str(ch, "chapter_num", "").trim();
        double v = parseFirstNumber(num);
        if (!Double.isNaN(v)) return v;
        return parseFirstNumber(RakuClient.str(ch, "title", "").trim());
    }

    private static double parseFirstNumber(String s) {
        if (s == null) return Double.NaN;
        int n = s.length();
        int i = 0;
        while (i < n) {
            char c = s.charAt(i);
            if (c >= '0' && c <= '9') {
                int start = i;
                boolean dot = false;
                while (i < n) {
                    char d = s.charAt(i);
                    if (d >= '0' && d <= '9') {
                        i++;
                    } else if (d == '.' && !dot && i + 1 < n
                            && s.charAt(i + 1) >= '0' && s.charAt(i + 1) <= '9') {
                        dot = true;
                        i++;
                    } else {
                        break;
                    }
                }
                try {
                    return Double.parseDouble(s.substring(start, i));
                } catch (Throwable t) {
                    return Double.NaN;
                }
            }
            i++;
        }
        return Double.NaN;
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

    private void filterAvailableChapters() {
        availableChapters.clear();
        for (int i = 0; i < onlineChapters.size(); i++) {
            OnlineChapter oc = onlineChapters.get(i);
            if (oc != null && !isChapterDownloaded(oc.title)) availableChapters.add(oc);
        }
    }

    private boolean isChapterDownloaded(String chTitle) {
        if (series == null || chTitle == null || chTitle.length() == 0) return false;
        if (MangaStore.findChapter(series.title, chTitle) != null) return true;
        for (int i = 0; i < series.volumes.size(); i++) {
            MangaStore.Volume v = series.volumes.get(i);
            if (v != null && v.name != null && v.name.equalsIgnoreCase(chTitle)) return true;
        }
        return false;
    }

    private void renderAvailable() {
        if (list == null || pageLabel == null) return;
        dismissVolumeMenu();
        list.removeAllViews();
        onlineRows.clear();
        if (series == null) return;
        if (libInfo == null) {
            page = 0;
            pageLabel.setText("1 of 1");
            MangaUi.setEnabledLook(prevButton, false);
            MangaUi.setEnabledLook(nextButton, false);
            setStatusText("This manga has no online link. Add it to the library from Discover to download more chapters.");
            return;
        }
        if (onlineLoading) {
            page = 0;
            pageLabel.setText("1 of 1");
            MangaUi.setEnabledLook(prevButton, false);
            MangaUi.setEnabledLook(nextButton, false);
            setStatusText("Loading chapters...");
            return;
        }
        if (onlineError != null) {
            page = 0;
            pageLabel.setText("1 of 1");
            MangaUi.setEnabledLook(prevButton, false);
            MangaUi.setEnabledLook(nextButton, false);
            setStatusText(onlineError + "\n\nSwitch tabs and return to try again.");
            return;
        }
        if (!onlineLoaded) {
            page = 0;
            pageLabel.setText("1 of 1");
            MangaUi.setEnabledLook(prevButton, false);
            MangaUi.setEnabledLook(nextButton, false);
            return;
        }
        filterAvailableChapters();
        int total = availableChapters.size();
        int pages = Math.max(1, (total + PAGE_SIZE - 1) / PAGE_SIZE);
        if (page >= pages) page = pages - 1;
        if (page < 0) page = 0;
        pageLabel.setText((page + 1) + " of " + pages);
        MangaUi.setEnabledLook(prevButton, page > 0);
        MangaUi.setEnabledLook(nextButton, page < pages - 1);
        if (total == 0) {
            setStatusText("All chapters are downloaded. Check the DOWNLOADED tab.");
            return;
        }
        int rowLayout = MangaUi.res(this, "manga_volume_row", "layout");
        if (rowLayout == 0) return;
        LayoutInflater inflater = LayoutInflater.from(this);
        int start = page * PAGE_SIZE;
        int end = Math.min(total, start + PAGE_SIZE);
        for (int i = start; i < end; i++) {
            final OnlineChapter oc = availableChapters.get(i);
            View row = inflater.inflate(rowLayout, list, false);
            TextView titleView = (TextView) row.findViewById(MangaUi.id(this, "manga_row_title"));
            TextView tagView = (TextView) row.findViewById(MangaUi.id(this, "manga_row_tag"));
            TextView progressView = (TextView) row.findViewById(MangaUi.id(this, "manga_row_progress"));
            ProgressBar barView = (ProgressBar) row.findViewById(MangaUi.id(this, "manga_row_bar"));
            Integer pct = chapterProgress.get(oc.id);
            boolean downloading = busyChapterId != null && busyChapterId.equals(oc.id);
            if (titleView != null) titleView.setText(oc.title);
            if (tagView != null) {
                tagView.setVisibility(View.VISIBLE);
                tagView.setText(downloading || pct != null ? "DOWNLOADING" : "ONLINE");
            }
            if (progressView != null) {
                progressView.setText(pct != null ? (pct + "%") : "DOWNLOAD");
            }
            if (barView != null) {
                if (pct != null || downloading) {
                    barView.setVisibility(View.VISIBLE);
                    barView.setProgress(Math.max(0, Math.min(100, pct == null ? 0 : pct)));
                } else {
                    barView.setVisibility(View.GONE);
                }
            }
            if (oc.id.length() > 0) onlineRows.put(oc.id, row);
            row.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    downloadChapter(oc);
                }
            });
            list.addView(row);
        }
    }

    private boolean ensureBridgeAlive() {
        if (RakuClient.ping()) return true;
        if (!RakuBridge.isInstalled(getApplicationContext())) return false;
        handler.post(new Runnable() {
            @Override
            public void run() {
                if (destroyed) return;
                bridgeStartedByUs = true;
                RakuBridge.start(getApplicationContext());
            }
        });
        long deadline = System.currentTimeMillis() + 30000L;
        while (!destroyed && System.currentTimeMillis() < deadline) {
            sleepQuiet(450L);
            if (RakuClient.ping()) return true;
        }
        return false;
    }

    private void downloadChapter(final OnlineChapter oc) {
        if (oc == null || oc.id.length() == 0 || libInfo == null || series == null) return;
        if (busyChapterId != null) {
            setStatusText("A chapter is downloading. Wait for it to finish.");
            if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
            return;
        }
        if (!RakuBridge.isInstalled(this)) {
            setStatusText("The online helper is not installed. Open Discover to install it.");
            if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
            return;
        }
        busyChapterId = oc.id;
        chapterProgress.put(oc.id, 0);
        setStatusText("Downloading " + oc.title + "...");
        renderAvailable();
        if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
        final String source = libInfo.sourceId;
        final String manga = libInfo.mangaId;
        final String chId = oc.id;
        final String chTitle = oc.title;
        final String title = series.title;
        final String cover = libInfo.coverUrl;
        final Context app = getApplicationContext();
        io.execute(new Runnable() {
            @Override
            public void run() {
                if (!ensureBridgeAlive()) {
                    finishChapterDownload(chId, null,
                            "Cannot reach the online engine. Check Wi-Fi and try again.");
                    return;
                }
                RakuClient.Resp r = RakuClient.createDownloadJob(source, manga, chId);
                if (!r.ok()) {
                    finishChapterDownload(chId, null, "Could not start download: " + r.message());
                    return;
                }
                String jobId = parseJobId(r.body);
                if (jobId == null || jobId.length() == 0) {
                    finishChapterDownload(chId, null, "Could not start download.");
                    return;
                }
                long deadline = System.currentTimeMillis() + 240000L;
                String path = null;
                String err = null;
                int misses = 0;
                final String dir = RakuClient.downloadDir();
                activeJobId = jobId;
                while (!destroyed && busyChapterId != null && chId.equals(busyChapterId)
                        && System.currentTimeMillis() < deadline) {
                    RakuClient.Resp jr = RakuClient.job(jobId);
                    if (!jr.ok()) {
                        String p = RakuClient.chapterPath(dir, source, manga, chId);
                        if (p != null) {
                            path = p;
                            break;
                        }
                        misses++;
                        if (misses >= 3) {
                            err = jr.message();
                            break;
                        }
                        sleepQuiet(400L);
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
                            path = RakuClient.chapterPath(dir, source, manga, chId);
                        }
                        if (path == null || path.length() == 0) err = "No file path returned";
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
                            int pages = pd.optInt("total", 0);
                            int pct = pages > 0
                                    ? Math.max(0, Math.min(100, processed * 100 / pages)) : 0;
                            postChapterProgress(chId, pct, false);
                        }
                    }
                    sleepQuiet(600L);
                }
                activeJobId = null;
                if (destroyed || busyChapterId == null || !chId.equals(busyChapterId)) {
                    RakuClient.cancelJob(jobId);
                    return;
                }
                if (path == null || path.length() == 0 || !(new File(path).isFile())) {
                    finishChapterDownload(chId, null, err == null ? "Download failed" : err);
                    return;
                }
                MangaStore.linkOnlineChapter(app,
                        MangaStore.chapterTarget(title, chTitle, path), new File(path));
                File dest = MangaStore.importChapter(new File(path), title, chTitle);
                if (dest != null) {
                    MangaStore.saveLibraryEntry(app, title, source, manga, cover);
                    AniListSync.rememberChapterNumber(dest, AniListSync.parseFirstNumber(chTitle));
                    File seriesDir = MangaStore.seriesDirForTitle(title);
                    if (seriesDir.isDirectory()) {
                        AniListSync.fetchMetadataIfMissingAsync(app, seriesDir, title);
                    }
                }
                finishChapterDownload(chId, dest != null ? dest.getAbsolutePath() : null,
                        dest != null ? null : "Could not save the chapter.");
            }
        });
    }

    private void postChapterProgress(final String chId, final int pct, final boolean force) {
        handler.post(new Runnable() {
            @Override
            public void run() {
                if (destroyed) return;
                if (busyChapterId == null || !chId.equals(busyChapterId)) return;
                chapterProgress.put(chId, pct);
                View row = onlineRows.get(chId);
                if (row != null) {
                    TextView tagView = (TextView) row.findViewById(
                            MangaUi.id(MangaDetailActivity.this, "manga_row_tag"));
                    TextView progressView = (TextView) row.findViewById(
                            MangaUi.id(MangaDetailActivity.this, "manga_row_progress"));
                    ProgressBar barView = (ProgressBar) row.findViewById(
                            MangaUi.id(MangaDetailActivity.this, "manga_row_bar"));
                    if (tagView != null) {
                        tagView.setVisibility(View.VISIBLE);
                        tagView.setText("DOWNLOADING");
                    }
                    if (progressView != null) progressView.setText(pct + "%");
                    if (barView != null) {
                        barView.setVisibility(View.VISIBLE);
                        barView.setProgress(Math.max(0, Math.min(100, pct)));
                    }
                }
                long now = System.currentTimeMillis();
                if (force || now - lastProgressRefresh >= 700L) {
                    lastProgressRefresh = now;
                    if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
                }
            }
        });
    }

    private void finishChapterDownload(final String chId, final String path, final String error) {
        handler.post(new Runnable() {
            @Override
            public void run() {
                if (destroyed) return;
                if (busyChapterId == null || !chId.equals(busyChapterId)) return;
                busyChapterId = null;
                chapterProgress.remove(chId);
                if (path != null) {
                    onlineRows.remove(chId);
                    setStatusText("Downloaded. The chapter is now in the DOWNLOADED tab.");
                    loadSeries();
                    renderAvailable();
                    if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
                } else {
                    setStatusText("Chapter failed: " + (error == null ? "unknown error" : error));
                    renderAvailable();
                    if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
                }
            }
        });
    }

    private String parseJobId(String body) {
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

    private static void sleepQuiet(long ms) {
        try {
            Thread.sleep(ms);
        } catch (Throwable ignored) {}
    }

    private int pageCount() {
        if (tab == 1) {
            return Math.max(1, (availableChapters.size() + PAGE_SIZE - 1) / PAGE_SIZE);
        }
        if (series == null) return 1;
        return Math.max(1, (orderedVolumes.size() + PAGE_SIZE - 1) / PAGE_SIZE);
    }

    private void turn(int delta) {
        int pages = pageCount();
        int next = page + delta;
        if (next < 0 || next >= pages) return;
        page = next;
        turns++;
        renderCurrent();
        EinkRefresh.fullRefresh(rootView, turns % REFRESH_EVERY_TURNS == 0);
    }

    private void bindSeries() {
        if (series == null) {
            orderedVolumes.clear();
            libInfo = null;
            onlineLoading = false;
            onlineLoaded = false;
            onlineError = null;
            onlineRaw.clear();
            onlineChapters.clear();
            availableChapters.clear();
            if (nameView != null) nameView.setText("Series not found");
            if (continueButton != null) continueButton.setVisibility(View.GONE);
            if (list != null) list.removeAllViews();
            updateTabs();
            setStatusText("");
            return;
        }
        orderVolumes();
        libInfo = MangaStore.libraryInfoForSeries(series);
        if (nameView != null) nameView.setText(series.title);
        if (countView != null) {
            String volText = series.volumes.isEmpty()
                    ? "NO DOWNLOADED CHAPTERS"
                    : (series.volumes.size()
                    + (series.volumes.size() == 1 ? " VOLUME" : " VOLUMES"));
            if (series.library) volText += " \u00b7 IN LIBRARY";
            countView.setText(volText);
        }
        if (progressBar != null) progressBar.setProgress(series.percent());
        if (progressText != null) {
            String status = series.status == MangaStore.STATUS_FINISHED ? "FINISHED"
                    : series.status == MangaStore.STATUS_READING ? "READING" : "UNREAD";
            String pages = series.totalPages > 0
                    ? series.readPages + " / " + series.totalPages + " pages"
                    : status;
            progressText.setText(series.percent() + "% \u00b7 " + pages);
        }
        if (continueButton != null) {
            MangaStore.Volume next = continueVolume();
            continueButton.setVisibility(next == null ? View.GONE : View.VISIBLE);
        }
        if (placeholder != null) {
            placeholder.setText(series.format);
            placeholder.setVisibility(View.VISIBLE);
        }
        bindCover();
        updateTabs();
        if (page >= pageCount()) page = pageCount() - 1;
        if (page < 0) page = 0;
        renderCurrent();
        if (series.folder) {
            final MangaStore.Series s = series;
            AniListSync.fetchMetadataIfMissingAsync(getApplicationContext(),
                    new File(series.id), series.title, new AniListSync.Callback() {
                        @Override
                        public void onDone(boolean changed) {
                            if (!changed) return;
                            handler.post(new Runnable() {
                                @Override
                                public void run() {
                                    if (destroyed || isFinishing()) return;
                                    if (series == null || !s.id.equals(series.id)) return;
                                    bindCover();
                                    if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
                                }
                            });
                        }
                    });
        }
    }

    private void bindCover() {
        if (coverView == null || series == null) return;
        final MangaStore.Series s = series;
        coverView.setTag(s.id);
        coverView.setImageDrawable(null);
        final ImageView view = coverView;
        final TextView ph = placeholder;
        final Context ctx = getApplicationContext();
        MangaStore.runAsync(new Runnable() {
            @Override
            public void run() {
                final Bitmap bmp = MangaStore.ensureCover(ctx, s)
                        ? MangaStore.decodeCover(ctx, s) : null;
                if (bmp == null) return;
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        if (destroyed || isFinishing()) return;
                        if (!s.id.equals(view.getTag())) return;
                        view.setImageBitmap(bmp);
                        if (ph != null) ph.setVisibility(View.GONE);
                        if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
                    }
                });
            }
        });
    }

    private MangaStore.Volume continueVolume() {
        if (series == null || series.volumes.isEmpty()) return null;
        int idx = Math.max(0, Math.min(series.volumes.size() - 1, series.lastVolumeIndex));
        MangaStore.Volume v = series.volumes.get(idx);
        if (v.page > 0) return v;
        for (int i = 0; i < series.volumes.size(); i++) {
            MangaStore.Volume c = series.volumes.get(i);
            if (c.totalPages <= 0 || c.page < c.totalPages) return c;
        }
        return series.volumes.get(0);
    }

    private void openContinue() {
        MangaStore.Volume v = continueVolume();
        if (v == null) return;
        MangaOpen.openMangaVolume(this, v.file, v.page > 0 ? v.page : 1);
    }

    private void orderVolumes() {
        orderedVolumes.clear();
        if (series == null) return;
        for (int i = 0; i < series.volumes.size(); i++) {
            MangaStore.Volume v = series.volumes.get(i);
            if (hideRead && isVolumeDone(v)) continue;
            orderedVolumes.add(v);
        }
        Collections.sort(orderedVolumes, new Comparator<MangaStore.Volume>() {
            @Override
            public int compare(MangaStore.Volume a, MangaStore.Volume b) {
                int c = MangaStore.naturalCompare(a.name, b.name);
                if (c == 0 && a.file != null && b.file != null) {
                    c = MangaStore.naturalCompare(a.file.getName(), b.file.getName());
                }
                return sortDescending ? -c : c;
            }
        });
    }

    private void updateSortButton() {
        if (sortButton == null) return;
        int res = MangaUi.res(this,
                sortDescending ? "ic_manga_sort_desc" : "ic_manga_sort_asc", "drawable");
        if (res != 0) sortButton.setImageResource(res);
        sortButton.setContentDescription(sortDescending
                ? "Sorted high to low" : "Sorted low to high");
    }

    private void renderList() {
        if (list == null || pageLabel == null) return;
        int pages = pageCount();
        if (page >= pages) page = pages - 1;
        if (page < 0) page = 0;
        pageLabel.setText((page + 1) + " of " + pages);
        MangaUi.setEnabledLook(prevButton, page > 0);
        MangaUi.setEnabledLook(nextButton, page < pages - 1);

        dismissVolumeMenu();
        list.removeAllViews();
        if (series == null) return;
        if (orderedVolumes.isEmpty()) {
            setStatusText(series.library
                    ? "No chapters downloaded yet. Open the AVAILABLE tab to download chapters."
                    : "No chapters downloaded yet.");
            return;
        }
        int rowLayout = MangaUi.res(this, "manga_volume_row", "layout");
        if (rowLayout == 0) return;
        LayoutInflater inflater = LayoutInflater.from(this);
        int start = page * PAGE_SIZE;
        int end = Math.min(orderedVolumes.size(), start + PAGE_SIZE);
        for (int i = start; i < end; i++) {
            final MangaStore.Volume vol = orderedVolumes.get(i);
            View row = inflater.inflate(rowLayout, list, false);
            TextView title = (TextView) row.findViewById(MangaUi.id(this, "manga_row_title"));
            TextView tag = (TextView) row.findViewById(MangaUi.id(this, "manga_row_tag"));
            TextView progress = (TextView) row.findViewById(MangaUi.id(this, "manga_row_progress"));
            String path = vol.file == null ? null : vol.file.getAbsolutePath();
            boolean selected = selectMode && path != null && selectedVolumes.contains(path);
            boolean done = isVolumeDone(vol);
            if (title != null) {
                title.setText(vol.name);
                if (selected) title.setTextColor(0xFFFFFFFF);
            }
            if (tag != null) {
                tag.setText(selected ? "SELECTED" : vol.format);
                if (selected) {
                    tag.setBackgroundColor(0xFFFFFFFF);
                    tag.setTextColor(0xFF000000);
                }
            }
            if (progress != null) {
                if (done) {
                    progress.setText("DONE");
                } else if (vol.totalPages > 0) {
                    progress.setText(Math.max(0, vol.page) + " / " + vol.totalPages);
                } else if (vol.page > 0) {
                    progress.setText("P. " + vol.page);
                } else {
                    progress.setText("UNREAD");
                }
                progress.setTextColor(selected ? 0xFFFFFFFF
                        : (done || vol.page > 0 ? 0xFF000000 : 0xFF444444));
            }
            if (selected) {
                int selBg = MangaUi.res(this, "manga_row_selected", "drawable");
                if (selBg != 0) row.setBackgroundResource(selBg);
            }
            row.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (selectMode) {
                        toggleSelected(vol);
                        return;
                    }
                    MangaOpen.openMangaVolume(MangaDetailActivity.this, vol.file,
                            vol.page > 0 ? vol.page : 1);
                }
            });
            row.setOnLongClickListener(new View.OnLongClickListener() {
                @Override
                public boolean onLongClick(View v) {
                    if (selectMode) {
                        toggleSelected(vol);
                        return true;
                    }
                    showVolumeMenu(vol, v);
                    return true;
                }
            });
            list.addView(row);
        }
    }

    private static boolean isVolumeDone(MangaStore.Volume v) {
        return v != null && v.totalPages > 0 && v.page >= v.totalPages;
    }

    private void updateSelectionHeader() {
        if (statusIcons != null) {
            statusIcons.setVisibility(selectMode ? View.GONE : View.VISIBLE);
        }
        if (selectActions != null) {
            selectActions.setVisibility(selectMode ? View.VISIBLE : View.GONE);
        }
        if (deleteSelectedButton != null) {
            int count = selectedVolumes.size();
            boolean canDelete = selectMode && count > 0;
            deleteSelectedButton.setText(count > 0 ? "DELETE (" + count + ")" : "DELETE");
            deleteSelectedButton.setEnabled(canDelete);
            deleteSelectedButton.setClickable(canDelete);
            deleteSelectedButton.setTextColor(canDelete ? 0xFFFFFFFF : 0xFF777777);
        }
    }

    private void enterSelectMode() {
        if (series == null) return;
        dismissVolumeMenu();
        dismissHeaderMenu();
        selectMode = true;
        selectedVolumes.clear();
        updateSelectionHeader();
        renderList();
        if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
    }

    private void exitSelectMode() {
        if (!selectMode) return;
        selectMode = false;
        selectedVolumes.clear();
        updateSelectionHeader();
        renderList();
        if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
    }

    private void toggleSelected(MangaStore.Volume vol) {
        if (!selectMode || vol == null || vol.file == null) return;
        String path = vol.file.getAbsolutePath();
        if (!selectedVolumes.remove(path)) selectedVolumes.add(path);
        updateSelectionHeader();
        renderList();
        if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
    }

    private void toggleHideRead() {
        hideRead = !hideRead;
        MangaSettings.setHideRead(this, hideRead);
        orderVolumes();
        page = 0;
        turns++;
        renderList();
        if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
    }

    private void dismissHeaderMenu() {
        if (headerMenu != null) {
            try {
                headerMenu.dismiss();
            } catch (Throwable ignored) {}
            headerMenu = null;
        }
    }

    private void showHeaderMenu(View anchor) {
        if (anchor == null || series == null) return;
        dismissHeaderMenu();
        dismissVolumeMenu();
        int layout = MangaUi.res(this, "dialog_manga_detail_menu", "layout");
        if (layout == 0) return;
        View content;
        try {
            content = LayoutInflater.from(this).inflate(layout, null);
        } catch (Throwable t) {
            Log.w(TAG, "header menu inflate failed: " + t);
            return;
        }
        TextView select = (TextView) content.findViewById(
                MangaUi.id(this, "manga_detail_menu_select"));
        TextView hide = (TextView) content.findViewById(
                MangaUi.id(this, "manga_detail_menu_hide_read"));
        TextView delete = (TextView) content.findViewById(
                MangaUi.id(this, "manga_detail_menu_delete"));
        if (select != null) {
            select.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    enterSelectMode();
                }
            });
        }
        if (hide != null) {
            hide.setText(hideRead ? "UNHIDE READ" : "HIDE READ");
            hide.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    dismissHeaderMenu();
                    toggleHideRead();
                }
            });
        }
        TextView refreshMeta = (TextView) content.findViewById(
                MangaUi.id(this, "manga_detail_menu_refresh_meta"));
        if (refreshMeta != null) {
            boolean showRefresh = series != null && series.folder;
            refreshMeta.setVisibility(showRefresh ? View.VISIBLE : View.GONE);
            if (showRefresh) {
                refreshMeta.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        dismissHeaderMenu();
                        refreshAniListMetadata();
                    }
                });
            }
        }
        TextView removeLib = (TextView) content.findViewById(
                MangaUi.id(this, "manga_detail_menu_remove_library"));
        View removeDiv = content.findViewById(
                MangaUi.id(this, "manga_detail_menu_remove_divider"));
        boolean showRemove = series != null && series.library;
        if (removeLib != null) {
            removeLib.setVisibility(showRemove ? View.VISIBLE : View.GONE);
            if (showRemove) {
                removeLib.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        dismissHeaderMenu();
                        confirmRemoveFromLibrary();
                    }
                });
            }
        }
        if (removeDiv != null) {
            removeDiv.setVisibility(showRemove ? View.VISIBLE : View.GONE);
        }
        if (delete != null) {
            delete.setText(series != null && series.library && !series.volumes.isEmpty()
                    ? "DELETE DOWNLOADED" : "DELETE MANGA");
            delete.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    dismissHeaderMenu();
                    confirmDeleteSeries();
                }
            });
        }
        final PopupWindow pw = new PopupWindow(content,
                HEADER_MENU_WIDTH_PX, ViewGroup.LayoutParams.WRAP_CONTENT, true);
        pw.setBackgroundDrawable(new ColorDrawable(0x00000000));
        pw.setOutsideTouchable(true);
        pw.setFocusable(true);
        pw.setTouchable(true);
        pw.setOnDismissListener(new PopupWindow.OnDismissListener() {
            @Override
            public void onDismiss() {
                if (headerMenu == pw) headerMenu = null;
                if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
            }
        });
        int[] loc = new int[2];
        anchor.getLocationOnScreen(loc);
        int anchorCenter = loc[0] + anchor.getWidth() / 2;
        int pointerCenterInPopup = HEADER_MENU_WIDTH_PX - HEADER_MENU_POINTER_RIGHT_PX
                - HEADER_MENU_POINTER_WIDTH_PX / 2;
        int menuX = anchorCenter - pointerCenterInPopup;
        int menuY = loc[1] + anchor.getHeight() - 12;
        int screenW = getResources().getDisplayMetrics().widthPixels;
        if (menuX + HEADER_MENU_WIDTH_PX > screenW - 8) {
            menuX = screenW - 8 - HEADER_MENU_WIDTH_PX;
        }
        if (menuX < 8) menuX = 8;
        try {
            pw.showAtLocation(getWindow().getDecorView(),
                    Gravity.TOP | Gravity.LEFT, menuX, menuY);
        } catch (Throwable t) {
            Log.w(TAG, "header menu show failed: " + t);
            return;
        }
        headerMenu = pw;
        if (rootView != null) rootView.post(new Runnable() {
            @Override
            public void run() {
                EinkRefresh.fullRefresh(rootView, false);
            }
        });
    }

    private void dismissCoverMenu() {
        if (coverMenu != null) {
            try {
                coverMenu.dismiss();
            } catch (Throwable ignored) {}
            coverMenu = null;
        }
    }

    private void showCoverMenu(View anchor) {
        if (anchor == null || series == null) return;
        dismissCoverMenu();
        dismissHeaderMenu();
        dismissVolumeMenu();
        int layout = MangaUi.res(this, "dialog_manga_cover_menu", "layout");
        if (layout == 0) return;
        View content;
        try {
            content = LayoutInflater.from(this).inflate(layout, null);
        } catch (Throwable t) {
            Log.w(TAG, "cover menu inflate failed: " + t);
            return;
        }
        TextView downloadAniList = (TextView) content.findViewById(
                MangaUi.id(this, "manga_cover_menu_download_anilist"));
        TextView downloadSource = (TextView) content.findViewById(
                MangaUi.id(this, "manga_cover_menu_download_source"));
        TextView remove = (TextView) content.findViewById(
                MangaUi.id(this, "manga_cover_menu_remove"));
        if (downloadAniList != null) {
            downloadAniList.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    dismissCoverMenu();
                    downloadAniListCover();
                }
            });
        }
        if (downloadSource != null) {
            downloadSource.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    dismissCoverMenu();
                    downloadSourceCover();
                }
            });
        }
        if (remove != null) {
            remove.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    dismissCoverMenu();
                    removeCoverArt();
                }
            });
        }
        final PopupWindow pw = new PopupWindow(content,
                400, ViewGroup.LayoutParams.WRAP_CONTENT);
        pw.setBackgroundDrawable(new ColorDrawable(0x00000000));
        pw.setOutsideTouchable(true);
        pw.setFocusable(true);
        pw.setTouchable(true);
        pw.setOnDismissListener(new PopupWindow.OnDismissListener() {
            @Override
            public void onDismiss() {
                if (coverMenu == pw) coverMenu = null;
                if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
            }
        });
        try {
            pw.showAsDropDown(anchor, 0, MangaUi.px(this, 2f));
        } catch (Throwable t) {
            Log.w(TAG, "cover menu show failed: " + t);
            return;
        }
        coverMenu = pw;
        if (rootView != null) rootView.post(new Runnable() {
            @Override
            public void run() {
                EinkRefresh.fullRefresh(rootView, false);
            }
        });
    }

    private void downloadAniListCover() {
        final MangaStore.Series s = series;
        if (s == null || coverBusy) return;
        coverBusy = true;
        final Context ctx = getApplicationContext();
        MangaStore.runAsync(new Runnable() {
            @Override
            public void run() {
                final int result = AniListSync.downloadAniListCoverBlocking(ctx,
                        new File(s.id), s.title);
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        coverBusy = false;
                        if (destroyed || isFinishing()) return;
                        if (result == AniListSync.COVER_OK) {
                            bindCover();
                            if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
                            showCoverMessage("AniList cover",
                                    "AniList cover art downloaded.");
                        } else if (result == AniListSync.COVER_NO_MATCH) {
                            showCoverMessage("AniList cover",
                                    "No AniList match or cover was found for this title.");
                        } else {
                            showCoverMessage("AniList cover",
                                    "Could not download the AniList cover.\n\n"
                                    + "Check Wi-Fi and try again.");
                        }
                    }
                });
            }
        });
    }

    private void refreshAniListMetadata() {
        final MangaStore.Series s = series;
        if (s == null || !s.folder || metadataBusy) return;
        metadataBusy = true;
        final Context ctx = getApplicationContext();
        AniListSync.refreshMetadataAsync(ctx, new File(s.id), s.title,
                new AniListSync.Callback() {
                    @Override
                    public void onDone(final boolean changed) {
                        handler.post(new Runnable() {
                            @Override
                            public void run() {
                                metadataBusy = false;
                                if (destroyed || isFinishing()) return;
                                if (changed) {
                                    bindCover();
                                    if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
                                    showCoverMessage("AniList metadata",
                                            "AniList metadata refreshed.");
                                } else {
                                    showCoverMessage("AniList metadata",
                                            "No AniList match was found, or the network is not available.\n\n"
                                            + "Check Wi-Fi and try again.");
                                }
                            }
                        });
                    }
                });
    }

    private void downloadSourceCover() {
        final MangaStore.Series s = series;
        if (s == null || coverBusy) return;
        coverBusy = true;
        final Context ctx = getApplicationContext();
        MangaStore.runAsync(new Runnable() {
            @Override
            public void run() {
                final String url = MangaStore.coverUrlForSeries(ctx, s);
                final boolean ok = url != null && url.length() > 0
                        && MangaStore.downloadOriginalCover(ctx, s, url);
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        coverBusy = false;
                        if (destroyed || isFinishing()) return;
                        if (ok) {
                            bindCover();
                            if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
                            showCoverMessage("Main source cover",
                                    "Main source cover art downloaded.");
                        } else if (url == null || url.length() == 0) {
                            showCoverMessage("Main source cover",
                                    "No cover link is saved for this manga.\n\n"
                                    + "Open it in Discover once, then try again.");
                        } else {
                            showCoverMessage("Main source cover",
                                    "Could not download the main source cover.\n\n"
                                    + "Check Wi-Fi and try again.");
                        }
                    }
                });
            }
        });
    }

    private void removeCoverArt() {
        final MangaStore.Series s = series;
        if (s == null || coverBusy) return;
        coverBusy = true;
        final Context ctx = getApplicationContext();
        MangaStore.runAsync(new Runnable() {
            @Override
            public void run() {
                final boolean removed = MangaStore.removeOriginalCover(ctx, s);
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        coverBusy = false;
                        if (destroyed || isFinishing()) return;
                        if (removed) {
                            bindCover();
                            if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
                            showCoverMessage("Cover art", "Cover art removed.");
                        } else {
                            showCoverMessage("Cover art",
                                    "There is no saved cover art to remove.");
                        }
                    }
                });
            }
        });
    }

    private void showCoverMessage(String title, String message) {
        AlertDialog dialog = new AlertDialog.Builder(this)
                .setTitle(title)
                .setMessage(message)
                .setPositiveButton("OK", null)
                .create();
        dialog.setOnShowListener(new DialogInterface.OnShowListener() {
            @Override
            public void onShow(DialogInterface d) {
                if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
            }
        });
        dialog.show();
    }

    private void confirmRemoveFromLibrary() {
        dismissHeaderMenu();
        if (series == null || !series.library) return;
        if (!series.volumes.isEmpty() || MangaStore.hasDownloadedChapters(new File(series.id))) {
            AlertDialog dialog = new AlertDialog.Builder(this)
                    .setTitle("Cannot remove from library")
                    .setMessage("This manga has downloaded chapters on this device.\n\n"
                            + "Delete all downloaded chapters first, then remove it from the library.")
                    .setPositiveButton("OK", null)
                    .create();
            dialog.setOnShowListener(new DialogInterface.OnShowListener() {
                @Override
                public void onShow(DialogInterface d) {
                    if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
                }
            });
            dialog.show();
            return;
        }
        AlertDialog dialog = new AlertDialog.Builder(this)
                .setTitle("Remove from library")
                .setMessage("Remove \"" + series.title
                        + "\" from your library? The library entry and cover will be removed.")
                .setPositiveButton("REMOVE", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int which) {
                        removeFromLibrary();
                    }
                })
                .setNegativeButton("CANCEL", null)
                .create();
        dialog.setOnShowListener(new DialogInterface.OnShowListener() {
            @Override
            public void onShow(DialogInterface d) {
                if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
            }
        });
        dialog.show();
    }

    private void removeFromLibrary() {
        final MangaStore.Series s = series;
        if (s == null) return;
        final Context ctx = getApplicationContext();
        final MangaStore.LibraryInfo info = MangaStore.libraryInfoForSeries(s);
        MangaStore.runAsync(new Runnable() {
            @Override
            public void run() {
                final boolean ok = MangaStore.removeLibraryEntry(ctx, s);
                if (ok && info != null && RakuClient.ping()) {
                    RakuClient.removeFromLibrary(info.sourceId, info.mangaId);
                }
                Log.i(TAG, "remove library " + s.title + " ok=" + ok);
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        if (destroyed || isFinishing()) return;
                        if (ok && !new File(s.id).exists()) finish();
                        else loadSeries();
                    }
                });
            }
        });
    }

    private void confirmDeleteSeries() {
        dismissVolumeMenu();
        dismissHeaderMenu();
        if (series == null) return;
        String title = series.library ? (series.volumes.isEmpty()
                ? "Remove from library" : "Delete downloaded chapters") : "Delete manga";
        String message = series.library
                ? (series.volumes.isEmpty()
                ? "Remove \"" + series.title + "\" from your library? This cannot be undone."
                : "Delete all downloaded chapters of \"" + series.title
                + "\"? The manga stays in your library. This cannot be undone.")
                : "Delete \"" + series.title
                + "\"? All downloaded files and the cover image will be removed. "
                + "This cannot be undone.";
        String positive = series.library && series.volumes.isEmpty() ? "REMOVE" : "DELETE";
        AlertDialog dialog = new AlertDialog.Builder(this)
                .setTitle(title)
                .setMessage(message)
                .setPositiveButton(positive, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int which) {
                        deleteWholeSeries();
                    }
                })
                .setNegativeButton("CANCEL", null)
                .create();
        dialog.setOnShowListener(new DialogInterface.OnShowListener() {
            @Override
            public void onShow(DialogInterface d) {
                if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
            }
        });
        dialog.show();
    }

    private void deleteWholeSeries() {
        final MangaStore.Series s = series;
        if (s == null) return;
        final Context ctx = getApplicationContext();
        MangaStore.runAsync(new Runnable() {
            @Override
            public void run() {
                final boolean ok = MangaStore.deleteSeries(ctx, s);
                Log.i(TAG, "delete series " + s.title + " ok=" + ok);
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        if (destroyed || isFinishing()) return;
                        if (ok && !new File(s.id).exists()) finish();
                        else loadSeries();
                    }
                });
            }
        });
    }

    private void confirmDeleteSelected() {
        if (!selectMode || selectedVolumes.isEmpty() || series == null) return;
        final ArrayList<MangaStore.Volume> targets = new ArrayList<MangaStore.Volume>();
        for (int i = 0; i < series.volumes.size(); i++) {
            MangaStore.Volume v = series.volumes.get(i);
            if (v != null && v.file != null
                    && selectedVolumes.contains(v.file.getAbsolutePath())) {
                targets.add(v);
            }
        }
        if (targets.isEmpty()) return;
        String noun = targets.size() == 1 ? "file" : "files";
        AlertDialog dialog = new AlertDialog.Builder(this)
                .setTitle("Delete selected")
                .setMessage("Delete " + targets.size() + " selected " + noun
                        + "? This cannot be undone.")
                .setPositiveButton("DELETE", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int which) {
                        deleteSelectedVolumes(targets);
                    }
                })
                .setNegativeButton("CANCEL", null)
                .create();
        dialog.setOnShowListener(new DialogInterface.OnShowListener() {
            @Override
            public void onShow(DialogInterface d) {
                if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
            }
        });
        dialog.show();
    }

    private void deleteSelectedVolumes(final ArrayList<MangaStore.Volume> targets) {
        final MangaStore.Series s = series;
        final Context ctx = getApplicationContext();
        MangaStore.runAsync(new Runnable() {
            @Override
            public void run() {
                int deleted = 0;
                for (int i = 0; i < targets.size(); i++) {
                    MangaStore.Volume v = targets.get(i);
                    if (v != null && v.file != null && MangaStore.deleteVolume(ctx, v.file)) {
                        deleted++;
                    }
                }
                final int count = deleted;
                Log.i(TAG, "delete selected volumes=" + count + "/" + targets.size());
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        if (destroyed || isFinishing()) return;
                        selectMode = false;
                        selectedVolumes.clear();
                        updateSelectionHeader();
                        if (s != null && !new File(s.id).exists()) {
                            finish();
                            return;
                        }
                        loadSeries();
                    }
                });
            }
        });
    }

    private void dismissVolumeMenu() {
        if (volumeMenu != null) {
            try {
                volumeMenu.dismiss();
            } catch (Throwable ignored) {}
            volumeMenu = null;
        }
    }

    private void showVolumeMenu(final MangaStore.Volume vol, View anchor) {
        if (vol == null || anchor == null || series == null) return;
        dismissVolumeMenu();
        int layout = MangaUi.res(this, "dialog_manga_volume_menu", "layout");
        if (layout == 0) return;
        View content;
        try {
            content = LayoutInflater.from(this).inflate(layout, null);
        } catch (Throwable t) {
            Log.w(TAG, "volume menu inflate failed: " + t);
            return;
        }
        TextView markRead = (TextView) content.findViewById(
                MangaUi.id(this, "manga_volume_menu_read"));
        TextView markUnread = (TextView) content.findViewById(
                MangaUi.id(this, "manga_volume_menu_unread"));
        TextView delete = (TextView) content.findViewById(
                MangaUi.id(this, "manga_volume_menu_delete"));
        boolean done = vol.totalPages > 0 && vol.page >= vol.totalPages;
        if (markRead != null) {
            markRead.setVisibility(done ? View.GONE : View.VISIBLE);
            markRead.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    markVolume(vol, true);
                }
            });
        }
        if (markUnread != null) {
            markUnread.setVisibility(done ? View.VISIBLE : View.GONE);
            markUnread.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    markVolume(vol, false);
                }
            });
        }
        if (delete != null) {
            delete.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    confirmDeleteVolume(vol);
                }
            });
        }
        final PopupWindow pw = new PopupWindow(content,
                MangaUi.px(this, 260f), ViewGroup.LayoutParams.WRAP_CONTENT);
        pw.setBackgroundDrawable(new ColorDrawable(0x00000000));
        pw.setOutsideTouchable(true);
        pw.setFocusable(true);
        pw.setTouchable(true);
        pw.setOnDismissListener(new PopupWindow.OnDismissListener() {
            @Override
            public void onDismiss() {
                if (volumeMenu == pw) volumeMenu = null;
                if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
            }
        });
        int offsetX = Math.max(0, anchor.getWidth() - pw.getWidth() - 10);
        try {
            pw.showAsDropDown(anchor, offsetX, MangaUi.px(this, 2f));
        } catch (Throwable t) {
            Log.w(TAG, "volume menu show failed: " + t);
            return;
        }
        volumeMenu = pw;
        if (rootView != null) rootView.post(new Runnable() {
            @Override
            public void run() {
                EinkRefresh.fullRefresh(rootView, false);
            }
        });
    }

    private void markVolume(final MangaStore.Volume vol, final boolean read) {
        dismissVolumeMenu();
        if (vol == null || vol.file == null) return;
        MangaStore.setVolumeRead(getApplicationContext(), vol.file, vol.totalPages, read);
        Log.i(TAG, "mark volume read=" + read + " " + vol.name);
        loadSeries();
    }

    private void confirmDeleteVolume(final MangaStore.Volume vol) {
        dismissVolumeMenu();
        if (vol == null || vol.file == null) return;
        AlertDialog dialog = new AlertDialog.Builder(this)
                .setTitle("Delete file")
                .setMessage("Delete \"" + vol.name + "\"? This cannot be undone.")
                .setPositiveButton("DELETE", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int which) {
                        deleteVolume(vol);
                    }
                })
                .setNegativeButton("CANCEL", null)
                .create();
        dialog.setOnShowListener(new DialogInterface.OnShowListener() {
            @Override
            public void onShow(DialogInterface d) {
                if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
            }
        });
        dialog.show();
    }

    private void deleteVolume(final MangaStore.Volume vol) {
        if (vol == null || vol.file == null) return;
        boolean ok = MangaStore.deleteVolume(getApplicationContext(), vol.file);
        Log.i(TAG, "delete volume " + vol.name + " ok=" + ok);
        loadSeries();
    }
}
