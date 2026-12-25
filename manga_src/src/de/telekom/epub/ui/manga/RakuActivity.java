package de.telekom.epub.ui.manga;

import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Bitmap;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.Editable;
import android.text.TextWatcher;
import android.util.Log;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;

/**
 * Discover page: online search bar, recommended manga below it, and search
 * results shown in the same list. Starts the RakuYomi helper on open and stops
 * it when the page closes.
 */
public final class RakuActivity extends Activity {
    private static final String TAG = "TOLINO_RAKU";
    private static final int PAGE_SIZE = 5;
    private static final int REFRESH_EVERY_TURNS = 4;
    private static final String SETUP_TEXT =
            "Discover and online manga use the RakuYomi helper app. It runs the manga engine on this device.\n\n"
                    + "The helper is not installed yet.\n\n"
                    + "- About 40 MB download, or use the copy in Download\n"
                    + "- Wi-Fi is needed to install and to load manga\n"
                    + "- Uses about 30 MB RAM while Discover is open";

    private final Handler handler = new Handler(Looper.getMainLooper());
    private final Runnable coverRefresh = new Runnable() {
        @Override
        public void run() {
            if (destroyed || isFinishing() || rootView == null || !rootView.isShown()) return;
            EinkRefresh.fullRefresh(rootView, false);
        }
    };
    private View rootView;
    private View bottomBar;
    private LinearLayout listView;
    private TextView headingView;
    private TextView statusView;
    private LinearLayout setupPanel;
    private TextView setupBody;
    private TextView setupButton;
    private View searchBar;
    private EditText searchInput;
    private LinearLayout suggestionsPanel;
    private TextView searchButton;
    private int suggestionsGen = 0;
    private Runnable pendingSuggest = null;
    private boolean suggestionsVisible = false;
    private boolean suppressWatcher = false;
    private int savedListVis = View.GONE;
    private int savedHeadingVis = View.GONE;
    private int savedStatusVis = View.GONE;
    private int savedBottomVis = View.GONE;
    private final HashMap<String, View> discoverRows = new HashMap<String, View>();
    private View prevButton;
    private View nextButton;
    private TextView pageLabel;
    private ImageView wifiIcon;
    private ImageView batteryIcon;
    private BroadcastReceiver statusReceiver;
    private View discoverButton;
    private MangaOnline.Listener onlineListener;

    private final ArrayList<JSONObject> items = new ArrayList<JSONObject>();
    private String lastQuery = "";
    private boolean searchMode = false;
    private int page = 0;
    private MangaSwipe swipe;
    private int turns = 0;
    private int loadGen = 0;
    private boolean destroyed = false;
    private boolean bridgeReady = false;
    private boolean bridgeConnecting = false;
    private boolean installing = false;
    private final ExecutorService io = Executors.newCachedThreadPool(new ThreadFactory() {
        @Override
        public Thread newThread(Runnable r) {
            Thread t = new Thread(r, "RakuIO");
            t.setDaemon(true);
            return t;
        }
    });

    private void runIo(Runnable task) {
        try {
            io.execute(task);
        } catch (Throwable t) {
            Log.w(TAG, "async failed: " + t);
        }
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        if (getIntent() != null && getIntent().getBooleanExtra("close_discover", false)) {
            finish();
            return;
        }
        AniListStore.init(getApplicationContext());
        if (!MangaOnline.isNetworkConnected(this)) {
            Log.i(TAG, "Discover not opened: Internet is unavailable");
            finish();
            return;
        }
        int layout = MangaUi.res(this, "activity_manga_online", "layout");
        if (layout == 0) {
            Log.e(TAG, "activity_manga_online layout missing");
            finish();
            return;
        }
                setContentView(layout);
        MangaStore.ensureRoot();
        swipe = new MangaSwipe(this, new MangaSwipe.Listener() {
            @Override
            public void onSwipe(int direction) {
                turn(direction);
            }
        });
        rootView = findViewById(MangaUi.id(this, "raku_online_root"));
        bottomBar = findViewById(MangaUi.id(this, "raku_online_bottom"));
        listView = (LinearLayout) findViewById(MangaUi.id(this, "raku_online_list"));
        headingView = (TextView) findViewById(MangaUi.id(this, "raku_discover_heading"));
        statusView = (TextView) findViewById(MangaUi.id(this, "raku_online_status"));
        setupPanel = (LinearLayout) findViewById(MangaUi.id(this, "raku_online_setup"));
        setupBody = (TextView) findViewById(MangaUi.id(this, "raku_setup_body"));
        setupButton = (TextView) findViewById(MangaUi.id(this, "raku_setup_install"));
        searchBar = findViewById(MangaUi.id(this, "raku_search_bar"));
        searchInput = (EditText) findViewById(MangaUi.id(this, "raku_search_input"));
        suggestionsPanel = (LinearLayout) findViewById(
                MangaUi.id(this, "raku_suggestions_panel"));
        searchButton = (TextView) findViewById(MangaUi.id(this, "raku_search_button"));
        prevButton = findViewById(MangaUi.id(this, "raku_online_prev"));
        nextButton = findViewById(MangaUi.id(this, "raku_online_next"));
        pageLabel = (TextView) findViewById(MangaUi.id(this, "raku_online_page"));
        wifiIcon = (ImageView) findViewById(MangaUi.id(this, "raku_online_wifi"));
        batteryIcon = (ImageView) findViewById(MangaUi.id(this, "raku_online_battery"));

        View back = findViewById(MangaUi.id(this, "raku_online_back"));
        if (back != null) {
            back.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    finish();
                }
            });
        }
        discoverButton = findViewById(MangaUi.id(this, "raku_online_discover"));
        if (discoverButton != null) {
            discoverButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    finish();
                }
            });
        }
        View settings = findViewById(MangaUi.id(this, "raku_online_settings"));
        if (settings != null) {
            settings.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    MangaSettingsActivity.show(RakuActivity.this, true);
                }
            });
        }
        if (searchButton != null) {
            searchButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    doSearch();
                }
            });
        }
        if (searchInput != null) {
            searchInput.setOnEditorActionListener(new TextView.OnEditorActionListener() {
                @Override
                public boolean onEditorAction(TextView v, int actionId, KeyEvent event) {
                    if (actionId == EditorInfo.IME_ACTION_SEARCH
                            || actionId == EditorInfo.IME_ACTION_DONE) {
                        doSearch();
                        return true;
                    }
                    return false;
                }
            });
            searchInput.addTextChangedListener(new TextWatcher() {
                @Override
                public void beforeTextChanged(CharSequence s, int start, int count, int after) {
                }

                @Override
                public void onTextChanged(CharSequence s, int start, int before, int count) {
                    if (suppressWatcher) return;
                    onSearchTextChanged(s == null ? "" : s.toString());
                }

                @Override
                public void afterTextChanged(Editable s) {
                }
            });
        }
        if (setupButton != null) {
            setupButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    startInstallFlow();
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
        if (setupBody != null) setupBody.setText(SETUP_TEXT);
    }

    @Override
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        if (intent != null && intent.getBooleanExtra("close_discover", false)) {
            finish();
            return;
        }
        setIntent(intent);
    }

    @Override
    protected void onResume() {
        super.onResume();
        if (onlineListener == null) {
            onlineListener = new MangaOnline.Listener() {
                @Override
                public void onOnlineChanged(boolean onlineNow) {
                    applyOnlineState(onlineNow);
                }
            };
            MangaOnline.register(getApplicationContext(), onlineListener);
        }
        if (destroyed || isFinishing()) return;
        applyLightButton();
        registerStatus();
        updateStatusIcons();
        AniListSync.flushQueueAsync(getApplicationContext());
        ensureBridge();
    }

    @Override
    protected void onPause() {
        super.onPause();
        if (onlineListener != null) {
            MangaOnline.unregister(onlineListener);
            onlineListener = null;
        }
        suggestionsGen++;
        if (pendingSuggest != null) {
            handler.removeCallbacks(pendingSuggest);
            pendingSuggest = null;
        }
        hideSuggestions(false);
        if (statusReceiver != null) {
            try {
                unregisterReceiver(statusReceiver);
            } catch (Throwable ignored) {
            }
            statusReceiver = null;
        }
    }

    @Override
    public boolean dispatchTouchEvent(MotionEvent ev) {
        if (swipe != null && swipe.handle(ev)) return true;
        return super.dispatchTouchEvent(ev);
    }

    @Override
    protected void onDestroy() {
        destroyed = true;
        loadGen++;
        suggestionsGen++;
        if (pendingSuggest != null) {
            handler.removeCallbacks(pendingSuggest);
            pendingSuggest = null;
        }
        handler.removeCallbacks(coverRefresh);
        io.shutdownNow();
        if (isFinishing() && RakuBridge.isInstalled(getApplicationContext())) {
            RakuBridge.stop(getApplicationContext());
        }
        super.onDestroy();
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

    private void applyOnlineState(boolean onlineNow) {
        if (discoverButton != null) {
            discoverButton.setVisibility(onlineNow ? View.VISIBLE : View.GONE);
            discoverButton.setClickable(onlineNow);
            discoverButton.setEnabled(onlineNow);
        }
        if (!onlineNow && !destroyed && !isFinishing()) {
            Log.i(TAG, "Discover closed: Internet is unavailable");
            finish();
        }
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
        } catch (Throwable ignored) {
        }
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
        } catch (Throwable ignored) {
        }
        setIcon(batteryIcon, name);
    }

    private void setIcon(ImageView view, String name) {
        int res = MangaUi.res(this, name, "drawable");
        if (res != 0) view.setImageResource(res);
    }

    // ---- bridge setup and connection ----

    private void ensureBridge() {
        if (destroyed || isFinishing()) return;
        if (!MangaOnline.isOnline(this)) return;
        if (!RakuBridge.isInstalled(this)) {
            bridgeReady = false;
            bridgeConnecting = false;
            showSetup();
            return;
        }
        if (bridgeConnecting) return;
        bridgeConnecting = true;
        final int gen = ++loadGen;
        final Context app = getApplicationContext();
        runIo(new Runnable() {
            @Override
            public void run() {
                boolean repaired = RakuBridge.repairSettings(app);
                if (RakuBridge.repairSources(app)) repaired = true;
                boolean ok = RakuClient.ping();
                if (repaired && ok) {
                    handler.post(new Runnable() {
                        @Override
                        public void run() {
                            if (!destroyed) RakuBridge.stop(app);
                        }
                    });
                    try {
                        Thread.sleep(1200L);
                    } catch (Throwable ignored) {
                    }
                    ok = false;
                }
                if (!ok) {
                    handler.post(new Runnable() {
                        @Override
                        public void run() {
                            if (destroyed || gen != loadGen) return;
                            hideSetup();
                            showStatus("Starting online engine...");
                            RakuBridge.start(app);
                        }
                    });
                    long deadline = System.currentTimeMillis() + 30000L;
                    while (!ok && !destroyed && gen == loadGen
                            && System.currentTimeMillis() < deadline) {
                        try {
                            Thread.sleep(450L);
                        } catch (Throwable ignored) {
                        }
                        ok = RakuClient.ping();
                    }
                }
                final boolean fok = ok;
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        bridgeConnecting = false;
                        if (destroyed || isFinishing() || gen != loadGen) return;
                        if (fok) {
                            bridgeReady = true;
                            hideSetup();
                            loadCurrent();
                        } else {
                            bridgeReady = false;
                            hideSetup();
                            showStatus("Could not start the online engine.\n\n"
                                    + "Make sure the helper is installed, then reopen Discover to try again.");
                        }
                    }
                });
            }
        });
    }

    private void showSetup() {
        bridgeReady = false;
        hideSuggestions(false);
        if (searchBar != null) searchBar.setVisibility(View.GONE);
        if (headingView != null) headingView.setVisibility(View.GONE);
        if (listView != null) listView.setVisibility(View.GONE);
        if (statusView != null) statusView.setVisibility(View.GONE);
        if (bottomBar != null) bottomBar.setVisibility(View.GONE);
        if (setupPanel != null) setupPanel.setVisibility(View.VISIBLE);
        if (setupBody != null && !installing) setupBody.setText(SETUP_TEXT);
        if (setupButton != null && !installing) {
            setupButton.setEnabled(true);
            setupButton.setText("INSTALL HELPER");
        }
    }

    private void hideSetup() {
        if (setupPanel != null) setupPanel.setVisibility(View.GONE);
    }

    private void showStatus(String message) {
        hideSetup();
        hideSuggestions(false);
        if (headingView != null) headingView.setVisibility(View.GONE);
        if (statusView != null) {
            statusView.setText(message);
            statusView.setVisibility(View.VISIBLE);
        }
        if (listView != null) listView.setVisibility(View.GONE);
        if (bottomBar != null) bottomBar.setVisibility(View.GONE);
        if (searchBar != null) searchBar.setVisibility(View.VISIBLE);
    }

    private void startInstallFlow() {
        if (installing) return;
        installing = true;
        if (setupButton != null) {
            setupButton.setEnabled(false);
            setupButton.setText("PLEASE WAIT...");
        }
        if (setupBody != null) setupBody.setText("Preparing helper...");
        RakuBridge.prepareHelper(this, new RakuBridge.Callback() {
            @Override
            public void onStatus(String message) {
                if (destroyed) return;
                if (setupBody != null) setupBody.setText(message);
            }

            @Override
            public void onApkReady(File apk) {
                if (destroyed) return;
                installing = false;
                if (setupButton != null) {
                    setupButton.setEnabled(true);
                    setupButton.setText("INSTALL HELPER");
                }
                if (setupBody != null) {
                    setupBody.setText("Tap INSTALL in the Android screen to finish.\n\n"
                            + "Then return here. Discover starts by itself.");
                }
                RakuBridge.launchInstaller(RakuActivity.this, apk);
            }

            @Override
            public void onError(String message) {
                if (destroyed) return;
                installing = false;
                if (setupButton != null) {
                    setupButton.setEnabled(true);
                    setupButton.setText("INSTALL HELPER");
                }
                if (setupBody != null) {
                    setupBody.setText("Install failed:\n" + message);
                }
            }
        });
    }

    // ---- discover list / search ----

    private void doSearch() {
        if (searchInput == null) return;
        if (pendingSuggest != null) {
            handler.removeCallbacks(pendingSuggest);
            pendingSuggest = null;
        }
        suggestionsGen++;
        hideSuggestions(true);
        String q = searchInput.getText().toString().trim();
        try {
            InputMethodManager imm = (InputMethodManager) getSystemService(Context.INPUT_METHOD_SERVICE);
            if (imm != null) imm.hideSoftInputFromWindow(searchInput.getWindowToken(), 0);
        } catch (Throwable ignored) {
        }
        lastQuery = q;
        searchMode = q.length() > 0;
        page = 0;
        items.clear();
        if (listView != null) listView.removeAllViews();
        if (searchMode) {
            showStatus("Searching...");
        } else {
            showStatus("Loading recommendations...");
        }
        if (bridgeReady) {
            loadCurrent();
        } else if (!RakuBridge.isInstalled(this)) {
            showSetup();
        } else {
            ensureBridge();
        }
    }

    private void loadCurrent() {
        if (!bridgeReady || destroyed) return;
        final int gen = ++loadGen;
        final String query = lastQuery;
        final boolean isSearch = query.length() > 0;
        if (items.isEmpty()) {
            showStatus(isSearch ? "Searching..." : "Loading recommendations...");
        }
        runIo(new Runnable() {
            @Override
            public void run() {
                final RakuClient.Resp r = RakuClient.search(query, 1);
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        if (destroyed || isFinishing() || gen != loadGen) return;
                        if (!query.equals(lastQuery)) return;
                        if (!r.ok()) {
                            showStatus(isSearch
                                    ? "Search failed.\n\n" + r.message()
                                    : "Could not load recommendations.\n\n" + r.message());
                            return;
                        }
                        JSONArray top = r.arr();
                        if (top == null || top.length() < 1) {
                            showStatus((isSearch ? "Search" : "Recommendations")
                                    + " failed.\n\nUnexpected reply from the engine.");
                            return;
                        }
                        JSONArray mangas = top.optJSONArray(0);
                        JSONArray errors = top.optJSONArray(1);
                        int errCount = errors == null ? 0 : errors.length();
                        items.clear();
                        if (mangas != null) {
                            for (int i = 0; i < mangas.length(); i++) {
                                JSONObject o = mangas.optJSONObject(i);
                                if (o != null) items.add(o);
                            }
                        }
                        if (items.isEmpty()) {
                            showStatus(isSearch
                                    ? "No results for \"" + query + "\"."
                                    + (errCount > 0 ? "\n\n" + errCount
                                    + " source(s) did not answer." : "")
                                    : "No recommendations found."
                                    + (errCount > 0 ? "\n\n" + errCount
                                    + " source(s) did not answer." : ""));
                            return;
                        }
                        renderList();
                    }
                });
            }
        });
    }

    private int pageCount(int size) {
        return Math.max(1, (size + PAGE_SIZE - 1) / PAGE_SIZE);
    }

    private void turn(int delta) {
        if (items.isEmpty()) return;
        int pages = pageCount(items.size());
        int next = page + delta;
        if (next < 0 || next >= pages) return;
        page = next;
        turns++;
        renderList();
        EinkRefresh.fullRefresh(rootView, turns % REFRESH_EVERY_TURNS == 0);
    }

    private void renderList() {
        int size = items.size();
        if (size == 0) {
            showStatus(searchMode ? "No results." : "No recommendations found.");
            return;
        }
        int pages = pageCount(size);
        if (page >= pages) page = pages - 1;
        if (page < 0) page = 0;
        hideSetup();
        if (headingView != null) {
            headingView.setText(searchMode ? "SEARCH RESULTS" : "RECOMMENDED");
            headingView.setVisibility(View.VISIBLE);
        }
        if (statusView != null) statusView.setVisibility(View.GONE);
        if (listView != null) {
            listView.setVisibility(View.VISIBLE);
            listView.removeAllViews();
        }
        if (searchBar != null) searchBar.setVisibility(View.VISIBLE);
        if (bottomBar != null) bottomBar.setVisibility(View.VISIBLE);
        if (pageLabel != null) pageLabel.setText((page + 1) + " of " + pages);
        MangaUi.setEnabledLook(prevButton, page > 0);
        MangaUi.setEnabledLook(nextButton, page < pages - 1);

        discoverRows.clear();
        ArrayList<String> needTitles = new ArrayList<String>();
        int rowLayout = MangaUi.res(this, "manga_discover_row", "layout");
        LayoutInflater inflater = LayoutInflater.from(this);
        int start = page * PAGE_SIZE;
        int end = Math.min(size, start + PAGE_SIZE);
        for (int i = start; i < end; i++) {
            final JSONObject m = items.get(i);
            if (rowLayout == 0 || listView == null) break;
            View row = inflater.inflate(rowLayout, listView, false);
            String title = RakuClient.str(m, "title", "Unknown title");
            String key = AniListStore.normTitle(title);
            row.setTag(m);
            bindDiscoverRow(row, m, title);
            if (key.length() > 0) discoverRows.put(key, row);
            if (AniListDiscover.needsFetch(title)) needTitles.add(title);
            row.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    openDetail(m);
                }
            });
            listView.addView(row);
        }
        if (!needTitles.isEmpty()) {
            final int pageGen = loadGen;
            AniListDiscover.enrichAsync(needTitles, new AniListDiscover.EnrichCallback() {
                @Override
                public void onResult(final HashMap<String, JSONObject> entries) {
                    handler.post(new Runnable() {
                        @Override
                        public void run() {
                            if (destroyed || isFinishing() || pageGen != loadGen) return;
                            for (String key : entries.keySet()) {
                                View row = discoverRows.get(key);
                                if (row == null) continue;
                                Object tag = row.getTag();
                                if (!(tag instanceof JSONObject)) continue;
                                JSONObject m = (JSONObject) tag;
                                bindDiscoverRow(row, m, RakuClient.str(m, "title", "Unknown title"));
                            }
                            if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
                        }
                    });
                }
            });
        }
    }

    private void bindDiscoverRow(View row, JSONObject m, String title) {
        if (row == null || m == null) return;
        TextView titleView = (TextView) row.findViewById(
                MangaUi.id(this, "manga_discover_row_title"));
        TextView metaView = (TextView) row.findViewById(
                MangaUi.id(this, "manga_discover_row_meta"));
        TextView badgeView = (TextView) row.findViewById(
                MangaUi.id(this, "manga_discover_row_badge"));
        final ImageView coverView = (ImageView) row.findViewById(
                MangaUi.id(this, "manga_discover_row_cover"));
        final TextView placeholder = (TextView) row.findViewById(
                MangaUi.id(this, "manga_discover_row_placeholder"));
        JSONObject src = m.optJSONObject("source");
        String sourceName = src != null
                ? RakuClient.str(src, "name", RakuClient.str(src, "id", "")) : "";
        JSONObject meta = AniListDiscover.getCached(title);
        StringBuilder sb = new StringBuilder();
        if (sourceName.length() > 0) sb.append(sourceName);
        if (meta != null) {
            int score = meta.optInt("averageScore", -1);
            int year = meta.optInt("year", -1);
            if (score >= 0) {
                if (sb.length() > 0) sb.append(" \u00b7 ");
                sb.append(score).append("%");
            }
            if (year > 0) {
                if (sb.length() > 0) sb.append(" \u00b7 ");
                sb.append(year);
            }
        }
        if (titleView != null) titleView.setText(title);
        if (metaView != null) metaView.setText(sb.toString());
        if (badgeView != null) {
            badgeView.setVisibility(m.optBoolean("in_library", false)
                    ? View.VISIBLE : View.GONE);
        }
        if (coverView != null) {
            final String key = AniListStore.normTitle(title);
            coverView.setTag(key);
            coverView.setImageDrawable(null);
            if (placeholder != null) {
                String initial = title != null && title.length() > 0
                        ? title.substring(0, 1).toUpperCase(Locale.US) : "M";
                placeholder.setText(initial);
                placeholder.setVisibility(View.VISIBLE);
            }
            final String fallback = RakuClient.str(m, "manga_cover", "");
            final TextView ph = placeholder;
            final ImageView cv = coverView;
            AniListDiscover.loadCoverAsync(title, fallback, 240,
                    new AniListDiscover.CoverCallback() {
                        @Override
                        public void onBitmap(final Bitmap bmp) {
                            if (bmp == null) return;
                            handler.post(new Runnable() {
                                @Override
                                public void run() {
                                    if (destroyed || isFinishing()) return;
                                    if (!key.equals(cv.getTag())) return;
                                    cv.setImageBitmap(bmp);
                                    if (ph != null) ph.setVisibility(View.GONE);
                                    handler.removeCallbacks(coverRefresh);
                                    handler.postDelayed(coverRefresh, 150L);
                                }
                            });
                        }
                    });
        }
    }

    // ---- search suggestions ----

    private void onSearchTextChanged(String text) {
        final String q = text == null ? "" : text.trim();
        suggestionsGen++;
        if (pendingSuggest != null) {
            handler.removeCallbacks(pendingSuggest);
            pendingSuggest = null;
        }
        hideSuggestions(true);
        if (q.length() < 2) return;
        final int gen = suggestionsGen;
        pendingSuggest = new Runnable() {
            @Override
            public void run() {
                pendingSuggest = null;
                if (destroyed || isFinishing() || gen != suggestionsGen) return;
                AniListDiscover.suggestAsync(q, new AniListDiscover.SuggestCallback() {
                    @Override
                    public void onResult(final ArrayList<String> titles) {
                        handler.post(new Runnable() {
                            @Override
                            public void run() {
                                if (destroyed || isFinishing() || gen != suggestionsGen) return;
                                if (searchInput == null) return;
                                String now = searchInput.getText().toString().trim();
                                if (!q.equals(now)) return;
                                if (titles == null || titles.isEmpty()) return;
                                showSuggestions(titles);
                            }
                        });
                    }
                });
            }
        };
        handler.postDelayed(pendingSuggest, 600L);
    }

    private void showSuggestions(ArrayList<String> titles) {
        if (suggestionsPanel == null || titles == null || titles.isEmpty()) return;
        if (!suggestionsVisible) {
            savedListVis = listView == null ? View.GONE : listView.getVisibility();
            savedHeadingVis = headingView == null ? View.GONE : headingView.getVisibility();
            savedStatusVis = statusView == null ? View.GONE : statusView.getVisibility();
            savedBottomVis = bottomBar == null ? View.GONE : bottomBar.getVisibility();
            suggestionsVisible = true;
        }
        suggestionsPanel.removeAllViews();
        int chipLayout = MangaUi.res(this, "manga_suggestion_chip", "layout");
        if (chipLayout == 0) return;
        int screenW = getResources().getDisplayMetrics().widthPixels;
        int maxWidth = Math.max(120, screenW - MangaUi.px(this, 40f));
        int gap = MangaUi.px(this, 6f);
        LayoutInflater inflater = LayoutInflater.from(this);
        LinearLayout row = null;
        int used = 0;
        int rowCount = 0;
        for (int i = 0; i < titles.size(); i++) {
            final String title = titles.get(i);
            if (title == null || title.trim().length() == 0) continue;
            View chip = inflater.inflate(chipLayout, null, false);
            if (!(chip instanceof TextView)) continue;
            final TextView tv = (TextView) chip;
            tv.setText(title.trim());
            tv.measure(View.MeasureSpec.makeMeasureSpec(maxWidth, View.MeasureSpec.AT_MOST),
                    View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED));
            int w = Math.min(maxWidth, tv.getMeasuredWidth());
            if (w <= 0) w = maxWidth;
            if (row == null) {
                if (rowCount >= 5) break;
                row = new LinearLayout(this);
                row.setOrientation(LinearLayout.HORIZONTAL);
                rowCount++;
                suggestionsPanel.addView(row);
                used = 0;
            } else if (used + gap + w > maxWidth) {
                if (rowCount >= 5) break;
                row = new LinearLayout(this);
                row.setOrientation(LinearLayout.HORIZONTAL);
                rowCount++;
                suggestionsPanel.addView(row);
                used = 0;
            }
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(w,
                    ViewGroup.LayoutParams.WRAP_CONTENT);
            if (used > 0) lp.leftMargin = gap;
            row.addView(chip, lp);
            used += (used > 0 ? gap : 0) + w;
            final String pickTitle = title.trim();
            tv.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    pickSuggestion(pickTitle);
                }
            });
        }
        if (suggestionsPanel.getChildCount() == 0) {
            suggestionsVisible = false;
            return;
        }
        suggestionsPanel.setVisibility(View.VISIBLE);
        if (listView != null) listView.setVisibility(View.GONE);
        if (headingView != null) headingView.setVisibility(View.GONE);
        if (statusView != null) statusView.setVisibility(View.GONE);
        if (bottomBar != null) bottomBar.setVisibility(View.GONE);
        if (searchBar != null) searchBar.setVisibility(View.VISIBLE);
        if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
    }

    private void hideSuggestions(boolean refresh) {
        if (suggestionsPanel != null) {
            suggestionsPanel.setVisibility(View.GONE);
            suggestionsPanel.removeAllViews();
        }
        if (!suggestionsVisible) return;
        suggestionsVisible = false;
        if (listView != null) listView.setVisibility(savedListVis);
        if (headingView != null) headingView.setVisibility(savedHeadingVis);
        if (statusView != null) statusView.setVisibility(savedStatusVis);
        if (bottomBar != null) bottomBar.setVisibility(savedBottomVis);
        if (refresh && rootView != null) EinkRefresh.fullRefresh(rootView, false);
    }

    private void pickSuggestion(String title) {
        if (title == null || searchInput == null) return;
        suggestionsGen++;
        if (pendingSuggest != null) {
            handler.removeCallbacks(pendingSuggest);
            pendingSuggest = null;
        }
        suppressWatcher = true;
        searchInput.setText(title);
        searchInput.setSelection(title.length());
        suppressWatcher = false;
        hideSuggestions(false);
        doSearch();
    }

    private void openDetail(JSONObject m) {
        if (m == null) return;
        JSONObject src = m.optJSONObject("source");
        String sid = src != null ? RakuClient.str(src, "id", "")
                : RakuClient.str(m, "source_id", "");
        String mid = RakuClient.str(m, "id", "");
        if (sid.length() == 0 || mid.length() == 0) {
            Log.w(TAG, "manga without ids");
            return;
        }
        try {
            Intent intent = new Intent();
            intent.setClassName(this, "de.telekom.epub.ui.manga.RakuDetailActivity");
            intent.putExtra("source_id", sid);
            intent.putExtra("manga_id", mid);
            intent.putExtra("title", RakuClient.str(m, "title", "Manga"));
            intent.putExtra("in_library", m.optBoolean("in_library", false));
            intent.putExtra("cover", RakuClient.str(m, "manga_cover", ""));
            startActivity(intent);
        } catch (Throwable t) {
            Log.w(TAG, "detail launch failed: " + t);
        }
    }
}
