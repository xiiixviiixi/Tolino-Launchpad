package de.telekom.epub.ui.manga;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Bitmap;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.File;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;

/** Online manga detail: add/remove library, download chapters, read in the manga reader. */
public final class RakuDetailActivity extends Activity {
    private static final String TAG = "TOLINO_RAKU";
    private static final int PAGE_SIZE = 7;
    private static final int REFRESH_EVERY_TURNS = 4;

    private final Handler handler = new Handler(Looper.getMainLooper());
    private View rootView;
    private TextView nameView;
    private TextView metaView;
    private TextView descView;
    private TextView libraryButton;
    private TextView downloadAllButton;
    private ImageView sortButton;
    private TextView statusView;
    private LinearLayout listView;
    private View prevButton;
    private View nextButton;
    private TextView pageLabel;
    private ImageView wifiIcon;
    private ImageView batteryIcon;
    private ImageView detailCover;
    private TextView detailCoverPlaceholder;
    private BroadcastReceiver statusReceiver;
    private View discoverButton;
    private MangaOnline.Listener onlineListener;
    private JSONObject aniMeta;
    private String aniTitle = "";
    private int coverGen = 0;

    private String sourceId;
    private String mangaId;
    private String titleExtra;
    private volatile String coverUrl = "";
    private boolean inLibrary = false;
    private String downloadDir = RakuClient.DEFAULT_DOWNLOAD_DIR;
    private JSONObject details;
    private JSONArray chapters = new JSONArray();
    private boolean sortDescending = false;
    private int page = 0;
    private MangaSwipe swipe;
    private int turns = 0;
    private int loadGen = 0;
    private boolean destroyed = false;
    private boolean loading = false;
    private boolean actionBusy = false;
    private String busyChapterId = null;
    private boolean downloadAllBusy = false;
    private int downloadAllGen = 0;
    private volatile String activeJobId = null;
    private final HashMap<String, Integer> chapterProgress = new HashMap<String, Integer>();
    private final HashMap<String, View> rowViews = new HashMap<String, View>();
    private long lastProgressRefresh = 0L;
    private boolean syncRunning = false;
    private boolean syncPending = false;
    private final ExecutorService io = Executors.newCachedThreadPool(new ThreadFactory() {
        @Override
        public Thread newThread(Runnable r) {
            Thread t = new Thread(r, "RakuDetailIO");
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
        AniListStore.init(getApplicationContext());
        if (!MangaOnline.isNetworkConnected(this)) {
            Log.i(TAG, "Discover detail not opened: Internet is unavailable");
            finish();
            return;
        }
        int layout = MangaUi.res(this, "activity_manga_online_detail", "layout");
        if (layout == 0) {
            Log.e(TAG, "activity_manga_online_detail layout missing");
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

        Intent intent = getIntent();
        sourceId = intent == null ? null : intent.getStringExtra("source_id");
        mangaId = intent == null ? null : intent.getStringExtra("manga_id");
        titleExtra = intent == null ? "" : intent.getStringExtra("title");
        String coverExtra = intent == null ? null : intent.getStringExtra("cover");
        coverUrl = coverExtra == null ? "" : coverExtra;
        inLibrary = intent != null && intent.getBooleanExtra("in_library", false);
        if (sourceId == null || mangaId == null) {
            finish();
            return;
        }

        rootView = findViewById(MangaUi.id(this, "raku_detail_root"));
        nameView = (TextView) findViewById(MangaUi.id(this, "raku_detail_name"));
        metaView = (TextView) findViewById(MangaUi.id(this, "raku_detail_meta"));
        descView = (TextView) findViewById(MangaUi.id(this, "raku_detail_desc"));
        libraryButton = (TextView) findViewById(MangaUi.id(this, "raku_detail_library"));
        downloadAllButton = (TextView) findViewById(MangaUi.id(this, "raku_detail_download_all"));
        statusView = (TextView) findViewById(MangaUi.id(this, "raku_detail_status"));
        listView = (LinearLayout) findViewById(MangaUi.id(this, "raku_detail_list"));
        prevButton = findViewById(MangaUi.id(this, "raku_detail_prev"));
        nextButton = findViewById(MangaUi.id(this, "raku_detail_next"));
        pageLabel = (TextView) findViewById(MangaUi.id(this, "raku_detail_page"));
        wifiIcon = (ImageView) findViewById(MangaUi.id(this, "raku_detail_wifi"));
        batteryIcon = (ImageView) findViewById(MangaUi.id(this, "raku_detail_battery"));
        detailCover = (ImageView) findViewById(MangaUi.id(this, "raku_detail_cover"));
        detailCoverPlaceholder = (TextView) findViewById(
                MangaUi.id(this, "raku_detail_cover_placeholder"));

        if (nameView != null && titleExtra != null) nameView.setText(titleExtra);
        View back = findViewById(MangaUi.id(this, "raku_detail_back"));
        if (back != null) {
            back.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    finish();
                }
            });
        }
        discoverButton = findViewById(MangaUi.id(this, "raku_detail_discover"));
        if (discoverButton != null) {
            discoverButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    closeDiscover();
                }
            });
        }
        View settingsButton = findViewById(MangaUi.id(this, "raku_detail_settings"));
        if (settingsButton != null) {
            settingsButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    MangaSettingsActivity.show(RakuDetailActivity.this, true);
                }
            });
        }
        if (libraryButton != null) {
            libraryButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    toggleLibrary();
                }
            });
        }
        if (downloadAllButton != null) {
            downloadAllButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    onDownloadAllClick();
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
        sortButton = (ImageView) findViewById(MangaUi.id(this, "raku_detail_sort"));
        if (sortButton != null) {
            sortButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    sortDescending = !sortDescending;
                    updateSortButton();
                    sortChapters();
                    page = 0;
                    turns++;
                    renderChapters();
                    EinkRefresh.fullRefresh(rootView, turns % REFRESH_EVERY_TURNS == 0);
                }
            });
        }
        updateSortButton();
        bindInfo();
        ensureAniListMeta();
        refreshLocalLibraryFlag();
    }

    private void refreshLocalLibraryFlag() {
        runIo(new Runnable() {
            @Override
            public void run() {
                final boolean found = MangaStore.findLibraryDir(
                        getApplicationContext(), sourceId, mangaId) != null;
                if (!found) return;
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        if (destroyed) return;
                        if (!inLibrary) {
                            inLibrary = true;
                            if (libraryButton != null) {
                                libraryButton.setText("REMOVE FROM LIBRARY");
                            }
                        }
                    }
                });
            }
        });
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
        loadAll(false);
    }

    @Override
    protected void onPause() {
        super.onPause();
        if (onlineListener != null) {
            MangaOnline.unregister(onlineListener);
            onlineListener = null;
        }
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
        downloadAllBusy = false;
        downloadAllGen++;
        io.shutdownNow();
        super.onDestroy();
    }

    private void closeDiscover() {
        if (isFinishing()) return;
        try {
            Intent intent = new Intent();
            intent.setClassName(this, "de.telekom.epub.ui.manga.RakuActivity");
            intent.addFlags(Intent.FLAG_ACTIVITY_CLEAR_TOP | Intent.FLAG_ACTIVITY_SINGLE_TOP);
            intent.putExtra("close_discover", true);
            startActivity(intent);
        } catch (Throwable t) {
            Log.w(TAG, "discover close failed: " + t);
        }
        finish();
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
            Log.i(TAG, "Discover detail closed: Internet is unavailable");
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

    private void setStatus(String message) {
        if (statusView == null) return;
        if (message == null || message.length() == 0) {
            statusView.setVisibility(View.GONE);
        } else {
            statusView.setText(message);
            statusView.setVisibility(View.VISIBLE);
        }
    }

    private void bindInfo() {
        String title = titleExtra == null ? "" : titleExtra;
        String author = "";
        String status = "";
        String desc = "";
        if (details != null) {
            title = RakuClient.str(details, "title", title);
            author = RakuClient.str(details, "author", "");
            status = RakuClient.str(details, "status", "");
            desc = RakuClient.str(details, "description", "");
        }
        if (nameView != null) {
            nameView.setText(title.length() == 0 ? "Manga" : title);
        }
        StringBuilder meta = new StringBuilder();
        if (author.length() > 0) meta.append(author);
        if (status.length() > 0) {
            if (meta.length() > 0) meta.append(" | ");
            meta.append(status);
        }
        if (aniMeta != null) {
            int score = aniMeta.optInt("averageScore", -1);
            if (score >= 0) {
                if (meta.length() > 0) meta.append(" | ");
                meta.append(score).append("%");
            }
            int year = aniMeta.optInt("year", -1);
            if (year > 0) {
                if (meta.length() > 0) meta.append(" | ");
                meta.append(year);
            }
        }
        if (sourceId != null && sourceId.length() > 0) {
            if (meta.length() > 0) meta.append(" | ");
            meta.append("Source: ").append(sourceId);
        }
        if (metaView != null) metaView.setText(meta.toString());
        if (descView != null) {
            if (desc.length() > 0) {
                descView.setText(desc);
                descView.setVisibility(View.VISIBLE);
            } else {
                descView.setVisibility(View.GONE);
            }
        }
        if (libraryButton != null) {
            libraryButton.setText(inLibrary ? "REMOVE FROM LIBRARY" : "ADD TO LIBRARY");
        }
        if (downloadAllButton != null) {
            downloadAllButton.setText(downloadAllBusy ? "CANCEL DOWNLOAD" : "DOWNLOAD ALL");
        }
    }

    private void loadAll(final boolean forceRefresh) {
        if (destroyed || isFinishing()) return;
        if (!MangaOnline.isOnline(this)) return;
        if (loading) return;
        loading = true;
        final int gen = ++loadGen;
        final Context app = getApplicationContext();
        if (chapters.length() == 0) setStatus(forceRefresh ? "Refreshing..." : "Loading chapters...");
        runIo(new Runnable() {
            @Override
            public void run() {
                boolean alive = RakuClient.ping();
                if (!alive) {
                    handler.post(new Runnable() {
                        @Override
                        public void run() {
                            if (!destroyed) RakuBridge.start(app);
                        }
                    });
                    long deadline = System.currentTimeMillis() + 30000L;
                    while (!alive && !destroyed && gen == loadGen
                            && System.currentTimeMillis() < deadline) {
                        try {
                            Thread.sleep(450L);
                        } catch (Throwable ignored) {
                        }
                        alive = RakuClient.ping();
                    }
                }
                if (!alive) {
                    handler.post(new Runnable() {
                        @Override
                        public void run() {
                            loading = false;
                            if (destroyed || gen != loadGen) return;
                            setStatus("Cannot reach the online engine. Go back and open Online again.");
                        }
                    });
                    return;
                }
                if (forceRefresh) {
                    RakuClient.refreshDetails(sourceId, mangaId);
                }
                RakuClient.Resp dr = RakuClient.details(sourceId, mangaId);
                JSONObject det = null;
                if (dr.ok()) {
                    JSONArray da = dr.arr();
                    if (da != null && da.length() > 0) det = da.optJSONObject(0);
                }
                RakuClient.Resp cr = RakuClient.chapters(sourceId, mangaId);
                JSONArray chs = cr.ok() ? cr.arr() : null;
                if (chs == null || chs.length() == 0 || forceRefresh) {
                    RakuClient.refreshChapters(sourceId, mangaId);
                    cr = RakuClient.chapters(sourceId, mangaId);
                    JSONArray chs2 = cr.ok() ? cr.arr() : null;
                    if (chs2 != null) chs = chs2;
                }
                final String dir = RakuClient.downloadDir();
                final JSONObject fdet = det;
                final JSONArray fchs = chs;
                final RakuClient.Resp fcr = cr;
                final boolean fForce = forceRefresh;
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        loading = false;
                        if (destroyed || isFinishing() || gen != loadGen) return;
                        details = fdet;
                        downloadDir = dir;
                        if (coverUrl == null || coverUrl.length() == 0) {
                            String c = RakuClient.str(fdet, "manga_cover", "");
                            if (c.length() == 0) c = RakuClient.str(fdet, "cover_url", "");
                            if (c.length() == 0) c = RakuClient.str(fdet, "cover", "");
                            if (c.length() > 0) coverUrl = c;
                        }
                        ensureAniListMeta();
                        bindDetailCover();
                        if (fchs == null) {
                            bindInfo();
                            if (chapters.length() == 0) {
                                setStatus("Could not load chapters.\n\n" + fcr.message());
                            }
                            return;
                        }
                        chapters = fchs;
                        sortChapters();
                        bindInfo();
                        renderChapters();
                        if (fForce) setStatus("Chapters updated.");
                        else if (statusView != null && statusView.getVisibility() == View.VISIBLE
                                && !isDownloadStatus()) {
                            setStatus("");
                        }
                        syncDownloadedToManga();
                    }
                });
            }
        });
    }

    private boolean isDownloadStatus() {
        if (busyChapterId != null || downloadAllBusy) return true;
        return false;
    }

    private int pageCount() {
        return Math.max(1, (chapters.length() + PAGE_SIZE - 1) / PAGE_SIZE);
    }

    private void turn(int delta) {
        int pages = pageCount();
        int next = page + delta;
        if (next < 0 || next >= pages) return;
        page = next;
        turns++;
        renderChapters();
        EinkRefresh.fullRefresh(rootView, turns % REFRESH_EVERY_TURNS == 0);
    }

    private String mangaTitle() {
        String t = "";
        if (details != null) t = RakuClient.str(details, "title", "").trim();
        if (t.length() == 0 && titleExtra != null) t = titleExtra.trim();
        return t.length() > 0 ? t : "Manga";
    }

    private void updateSortButton() {
        if (sortButton == null) return;
        int res = MangaUi.res(this,
                sortDescending ? "ic_manga_sort_desc" : "ic_manga_sort_asc", "drawable");
        if (res != 0) sortButton.setImageResource(res);
        sortButton.setContentDescription(sortDescending
                ? "Sorted high to low" : "Sorted low to high");
    }

    private void sortChapters() {
        if (chapters == null || chapters.length() < 2) return;
        ArrayList<JSONObject> list = new ArrayList<JSONObject>();
        for (int i = 0; i < chapters.length(); i++) {
            JSONObject ch = chapters.optJSONObject(i);
            if (ch != null) list.add(ch);
        }
        Collections.sort(list, new Comparator<JSONObject>() {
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
        JSONArray sorted = new JSONArray();
        for (int i = 0; i < list.size(); i++) sorted.put(list.get(i));
        chapters = sorted;
    }

    private static double chapterNumber(JSONObject ch) {
        if (ch == null) return Double.NaN;
        String num = ch.isNull("chapter_num") ? "" : RakuClient.str(ch, "chapter_num", "").trim();
        double v = parseFirstNumber(num);
        if (!Double.isNaN(v)) return v;
        v = parseFirstNumber(RakuClient.str(ch, "title", "").trim());
        return v;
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

    private String chapterTitleFor(JSONObject ch) {
        int total = chapters.length();
        int idx = 0;
        String id = RakuClient.str(ch, "id", "");
        for (int i = 0; i < total; i++) {
            JSONObject o = chapters.optJSONObject(i);
            if (o == ch || (o != null && id.length() > 0
                    && id.equals(RakuClient.str(o, "id", "")))) {
                idx = i;
                break;
            }
        }
        return chapterTitle(ch, idx, total);
    }

    private void syncDownloadedToManga() {
        if (destroyed) return;
        if (syncRunning) {
            syncPending = true;
            return;
        }
        syncRunning = true;
        final String dir = downloadDir;
        final String source = sourceId;
        final String manga = mangaId;
        final String title = mangaTitle();
        final JSONArray list = chapters;
        final int total = list.length();
        runIo(new Runnable() {
            @Override
            public void run() {
                try {
                    boolean hasDownloaded = false;
                    for (int i = 0; i < total; i++) {
                        JSONObject ch = list.optJSONObject(i);
                        if (ch == null) continue;
                        String id = RakuClient.str(ch, "id", "");
                        if (id.length() == 0) continue;
                        String path = RakuClient.chapterPath(dir, source, manga, id);
                        if (path == null) continue;
                        String chTitle = chapterTitle(ch, i, total);
                        MangaStore.linkOnlineChapter(getApplicationContext(),
                                MangaStore.chapterTarget(title, chTitle, path), new File(path));
                        File dest = MangaStore.importChapter(new File(path), title, chTitle);
                        if (dest != null) {
                            hasDownloaded = true;
                            AniListSync.rememberChapterNumber(dest, chapterNumber(ch));
                            Log.i(TAG, "saved chapter to " + dest.getAbsolutePath());
                        }
                    }
                    if (hasDownloaded) saveLibraryAndCover(title);
                } catch (Throwable t) {
                    Log.w(TAG, "sync downloads failed: " + t);
                }
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        syncRunning = false;
                        if (syncPending && !destroyed) {
                            syncPending = false;
                            syncDownloadedToManga();
                        }
                    }
                });
            }
        });
    }

    private void renderChapters() {
        if (listView == null || pageLabel == null) return;
        int pages = pageCount();
        if (page >= pages) page = pages - 1;
        if (page < 0) page = 0;
        pageLabel.setText((page + 1) + " of " + pages);
        MangaUi.setEnabledLook(prevButton, page > 0);
        MangaUi.setEnabledLook(nextButton, page < pages - 1);
        rowViews.clear();
        listView.removeAllViews();
        int total = chapters.length();
        if (total == 0) {
            if (!isDownloadStatus()) setStatus("No chapters found.");
            return;
        }
        int rowLayout = MangaUi.res(this, "manga_volume_row", "layout");
        if (rowLayout == 0) return;
        LayoutInflater inflater = LayoutInflater.from(this);
        int start = page * PAGE_SIZE;
        int end = Math.min(total, start + PAGE_SIZE);
        for (int i = start; i < end; i++) {
            final JSONObject ch = chapters.optJSONObject(i);
            if (ch == null) continue;
            View row = inflater.inflate(rowLayout, listView, false);
            TextView titleView = (TextView) row.findViewById(MangaUi.id(this, "manga_row_title"));
            TextView tagView = (TextView) row.findViewById(MangaUi.id(this, "manga_row_tag"));
            TextView progressView = (TextView) row.findViewById(MangaUi.id(this, "manga_row_progress"));
            ProgressBar barView = (ProgressBar) row.findViewById(MangaUi.id(this, "manga_row_bar"));
            String id = RakuClient.str(ch, "id", "");
            String title = chapterTitle(ch, i, total);
            String localPath = RakuClient.chapterPath(downloadDir, sourceId, mangaId, id);
            File savedFile = MangaStore.findChapter(mangaTitle(), title);
            boolean local = localPath != null || savedFile != null;
            boolean read = ch.optBoolean("read", false);
            Integer pct = chapterProgress.get(id);
            boolean downloading = pct != null;
            if (id.length() > 0) rowViews.put(id, row);
            if (titleView != null) titleView.setText(title);
            if (tagView != null) {
                tagView.setVisibility(View.VISIBLE);
                if (downloading) tagView.setText("DOWNLOADING");
                else tagView.setText(local ? "DOWNLOADED" : "ONLINE");
            }
            if (progressView != null) {
                if (downloading) progressView.setText(pct + "%");
                else progressView.setText(read ? "READ" : "");
            }
            if (barView != null) {
                if (downloading) {
                    barView.setVisibility(View.VISIBLE);
                    barView.setProgress(Math.max(0, Math.min(100, pct)));
                } else {
                    barView.setVisibility(View.GONE);
                }
            }
            row.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    openChapter(ch);
                }
            });
            listView.addView(row);
        }
    }

    private void applyRowProgress(String chId, int pct) {
        View row = rowViews.get(chId);
        if (row == null) return;
        TextView tagView = (TextView) row.findViewById(MangaUi.id(this, "manga_row_tag"));
        TextView progressView = (TextView) row.findViewById(MangaUi.id(this, "manga_row_progress"));
        ProgressBar barView = (ProgressBar) row.findViewById(MangaUi.id(this, "manga_row_bar"));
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

    private void postProgress(final String chId, final int pct, final boolean force) {
        handler.post(new Runnable() {
            @Override
            public void run() {
                if (destroyed) return;
                chapterProgress.put(chId, pct);
                applyRowProgress(chId, pct);
                long now = System.currentTimeMillis();
                if (force || now - lastProgressRefresh >= 500L) {
                    lastProgressRefresh = now;
                    if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
                }
            }
        });
    }

    private void clearChapterProgress(final String chId) {
        chapterProgress.remove(chId);
        if (listView != null) {
            renderChapters();
            if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
        }
    }

    // ---- chapter open / download ----

    private void openChapter(final JSONObject ch) {
        if (ch == null || busyChapterId != null || downloadAllBusy) {
            if (downloadAllBusy) setStatus("Downloading all chapters. Cancel first to open a chapter.");
            else if (busyChapterId != null) setStatus("A chapter is downloading. Please wait...");
            return;
        }
        final String chId = RakuClient.str(ch, "id", "");
        if (chId.length() == 0) return;
        final String chTitle = chapterTitleFor(ch);
        String onlinePath = RakuClient.chapterPath(downloadDir, sourceId, mangaId, chId);
        File saved = MangaStore.findChapter(mangaTitle(), chTitle);
        if (saved != null && saved.isFile() && saved.length() > 0) {
            if (onlinePath != null) {
                MangaStore.linkOnlineChapter(this, saved, new File(onlinePath));
            }
            saveCoverForDownload(mangaTitle());
            markOpened(ch, chId);
            openLocal(saved.getAbsolutePath());
            return;
        }
        if (onlinePath != null) {
            MangaStore.linkOnlineChapter(this,
                    MangaStore.chapterTarget(mangaTitle(), chTitle, onlinePath),
                    new File(onlinePath));
            copyAndOpen(ch, chId, onlinePath, chTitle);
            return;
        }
        busyChapterId = chId;
        chapterProgress.put(chId, 0);
        applyRowProgress(chId, 0);
        if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
        final Context app = getApplicationContext();
        final String fMangaTitle = mangaTitle();
        final String fChTitle = chTitle;
        runIo(new Runnable() {
            @Override
            public void run() {
                RakuClient.Resp r = RakuClient.createDownloadJob(sourceId, mangaId, chId);
                if (!r.ok()) {
                    final String msg = r.message();
                    finishChapterDownload(ch, chId, null, "Could not start download: " + msg);
                    return;
                }
                String jobId = parseJobId(r.body);
                if (jobId == null || jobId.length() == 0) {
                    finishChapterDownload(ch, chId, null, "Could not start download.");
                    return;
                }
                long deadline = System.currentTimeMillis() + 240000L;
                String path = null;
                String err = null;
                int misses = 0;
                activeJobId = jobId;
                while (!destroyed && busyChapterId != null && chId.equals(busyChapterId)
                        && System.currentTimeMillis() < deadline) {
                    RakuClient.Resp jr = RakuClient.job(jobId);
                    if (!jr.ok()) {
                        String p = RakuClient.chapterPath(downloadDir, sourceId, mangaId, chId);
                        if (p != null) {
                            path = p;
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
                            path = RakuClient.chapterPath(downloadDir, sourceId, mangaId, chId);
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
                            int total = pd.optInt("total", 0);
                            int pct = total > 0
                                    ? Math.max(0, Math.min(100, processed * 100 / total)) : 0;
                            postProgress(chId, pct, false);
                        }
                    }
                    try {
                        Thread.sleep(600L);
                    } catch (Throwable ignored) {
                    }
                }
                activeJobId = null;
                if (destroyed || busyChapterId == null || !chId.equals(busyChapterId)) {
                    RakuClient.cancelJob(jobId);
                    return;
                }
                if (path == null || path.length() == 0 || !(new File(path).isFile())) {
                    finishChapterDownload(ch, chId, null,
                            err == null ? "Download failed" : err);
                    return;
                }
                MangaStore.linkOnlineChapter(getApplicationContext(),
                        MangaStore.chapterTarget(fMangaTitle, fChTitle, path), new File(path));
                File dest = MangaStore.importChapter(new File(path), fMangaTitle, fChTitle);
                if (dest != null) {
                    AniListSync.rememberChapterNumber(dest, chapterNumber(ch));
                    saveLibraryAndCover(fMangaTitle);
                }
                final String openPath = dest != null && dest.isFile()
                        ? dest.getAbsolutePath() : path;
                RakuClient.updateLastRead(sourceId, mangaId, chId);
                RakuClient.markChapterRead(sourceId, mangaId, chId, true);
                finishChapterDownload(ch, chId, openPath, null);
            }
        });
    }

    private void copyAndOpen(final JSONObject ch, final String chId,
            final String sourcePath, final String chTitle) {
        busyChapterId = chId;
        chapterProgress.put(chId, 0);
        applyRowProgress(chId, 0);
        if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
        final String fMangaTitle = mangaTitle();
        final String fChTitle = chTitle;
        runIo(new Runnable() {
            @Override
            public void run() {
                MangaStore.linkOnlineChapter(getApplicationContext(),
                        MangaStore.chapterTarget(fMangaTitle, fChTitle, sourcePath),
                        new File(sourcePath));
                File dest = MangaStore.importChapter(new File(sourcePath), fMangaTitle, fChTitle);
                if (dest != null) {
                    AniListSync.rememberChapterNumber(dest, chapterNumber(ch));
                    saveLibraryAndCover(fMangaTitle);
                }
                final String openPath = dest != null && dest.isFile()
                        ? dest.getAbsolutePath() : sourcePath;
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        if (destroyed) return;
                        if (busyChapterId == null || !chId.equals(busyChapterId)) return;
                        busyChapterId = null;
                        chapterProgress.remove(chId);
                        setStatus("");
                        markOpened(ch, chId);
                        renderChapters();
                        if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
                        openLocal(openPath);
                    }
                });
            }
        });
    }

    private void finishChapterDownload(final JSONObject ch, final String chId,
            final String path, final String error) {
        handler.post(new Runnable() {
            @Override
            public void run() {
                if (destroyed) return;
                if (!chId.equals(busyChapterId)) return;
                busyChapterId = null;
                chapterProgress.remove(chId);
                if (path != null) {
                    try {
                        ch.put("downloaded", true);
                        ch.put("read", true);
                    } catch (Throwable ignored) {
                    }
                    setStatus("");
                    renderChapters();
                    if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
                    openLocal(path);
                } else {
                    setStatus("Chapter failed: " + (error == null ? "unknown error" : error));
                    renderChapters();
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

    private void markOpened(final JSONObject ch, final String chId) {
        try {
            ch.put("read", true);
        } catch (Throwable ignored) {
        }
        runIo(new Runnable() {
            @Override
            public void run() {
                RakuClient.updateLastRead(sourceId, mangaId, chId);
                RakuClient.markChapterRead(sourceId, mangaId, chId, true);
            }
        });
    }

    private void saveCoverForDownload(String title) {
        if (title == null || title.trim().length() == 0) return;
        String cleanTitle = title.trim();
        if (coverUrl != null && coverUrl.trim().length() > 0) {
            MangaStore.rememberCoverUrl(cleanTitle, coverUrl);
        }
        File dir = MangaStore.seriesDirForTitle(cleanTitle);
        if (dir.isDirectory()) {
            AniListSync.fetchMetadataIfMissingAsync(getApplicationContext(), dir, cleanTitle);
        }
    }

    private void ensureAniListMeta() {
        final String title = mangaTitle();
        if (title == null || title.length() == 0 || "Manga".equals(title)) {
            bindDetailCover();
            return;
        }
        if (title.equals(aniTitle)) return;
        aniTitle = title;
        aniMeta = AniListDiscover.getCached(title);
        bindInfo();
        bindDetailCover();
        AniListDiscover.fetchOneAsync(title, new AniListDiscover.OneCallback() {
            @Override
            public void onResult(final JSONObject entry) {
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        if (destroyed || isFinishing()) return;
                        if (!title.equals(aniTitle)) return;
                        aniMeta = entry;
                        bindInfo();
                        bindDetailCover();
                        if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
                    }
                });
            }
        });
    }

    private void bindDetailCover() {
        if (detailCover == null) return;
        final int gen = ++coverGen;
        final String title = mangaTitle();
        detailCover.setTag(title + ":" + gen);
        detailCover.setImageDrawable(null);
        if (detailCoverPlaceholder != null) {
            detailCoverPlaceholder.setText("COVER");
            detailCoverPlaceholder.setVisibility(View.VISIBLE);
        }
        final ImageView view = detailCover;
        final TextView ph = detailCoverPlaceholder;
        AniListDiscover.loadCoverAsync(title, coverUrl, 360,
                new AniListDiscover.CoverCallback() {
                    @Override
                    public void onBitmap(final Bitmap bmp) {
                        if (bmp == null) return;
                        handler.post(new Runnable() {
                            @Override
                            public void run() {
                                if (destroyed || isFinishing() || gen != coverGen) return;
                                view.setImageBitmap(bmp);
                                if (ph != null) ph.setVisibility(View.GONE);
                                if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
                            }
                        });
                    }
                });
    }

    private void saveLibraryAndCover(String title) {
        MangaStore.saveLibraryEntry(getApplicationContext(), title, sourceId, mangaId, coverUrl);
        saveCoverForDownload(title);
    }

    private void openLocal(String path) {
        File file = new File(path);
        if (!file.isFile()) {
            setStatus("Chapter file not found.");
            return;
        }
        int saved = MangaStore.savedPage(this, file);
        MangaOpen.openMangaVolume(this, file, saved > 0 ? saved : 1);
    }

    // ---- library and download-all actions ----

    private void toggleLibrary() {
        if (actionBusy) return;
        final String title = mangaTitle();
        final Context app = getApplicationContext();
        if (inLibrary) {
            File dir = MangaStore.findLibraryDir(app, sourceId, mangaId);
            if (dir == null) dir = MangaStore.seriesDirForTitle(title);
            if (MangaStore.hasDownloadedChapters(dir)) {
                showNotice("Cannot remove from library",
                        "This manga has downloaded chapters on this device.\n\n"
                                + "Delete all downloaded chapters first, then remove it from the library.");
                return;
            }
        }
        actionBusy = true;
        final boolean adding = !inLibrary;
        setStatus(adding ? "Adding to library..." : "Removing from library...");
        runIo(new Runnable() {
            @Override
            public void run() {
                boolean localOk;
                if (adding) {
                    localOk = MangaStore.saveLibraryEntry(app, title, sourceId, mangaId, coverUrl);
                    if (localOk) saveCoverForDownload(title);
                    RakuClient.Resp r = RakuClient.addToLibrary(sourceId, mangaId);
                    if (!r.ok()) Log.w(TAG, "online library add failed: " + r.message());
                } else {
                    File dir = MangaStore.findLibraryDir(app, sourceId, mangaId);
                    if (dir == null) dir = MangaStore.seriesDirForTitle(title);
                    if (MangaStore.hasDownloadedChapters(dir)) {
                        localOk = false;
                    } else if (dir.isDirectory() && MangaStore.readLibraryInfo(dir) != null) {
                        localOk = MangaStore.removeLibraryEntryByDir(app, dir);
                    } else {
                        localOk = true;
                    }
                    RakuClient.Resp r = RakuClient.removeFromLibrary(sourceId, mangaId);
                    if (!r.ok()) Log.w(TAG, "online library remove failed: " + r.message());
                }
                final boolean ok = localOk;
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        actionBusy = false;
                        if (destroyed) return;
                        if (ok) {
                            inLibrary = adding;
                            if (libraryButton != null) {
                                libraryButton.setText(inLibrary
                                        ? "REMOVE FROM LIBRARY" : "ADD TO LIBRARY");
                            }
                            setStatus(inLibrary ? "Added to library." : "Removed from library.");
                        } else {
                            setStatus("Cannot remove from library while chapters are downloaded.");
                        }
                    }
                });
            }
        });
    }

    private void showNotice(String title, String message) {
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

    private void onDownloadAllClick() {
        if (downloadAllBusy) {
            downloadAllBusy = false;
            downloadAllGen++;
            if (downloadAllButton != null) downloadAllButton.setText("DOWNLOAD ALL");
            final String jid = activeJobId;
            activeJobId = null;
            if (jid != null) {
                runIo(new Runnable() {
                    @Override
                    public void run() {
                        RakuClient.cancelJob(jid);
                    }
                });
            }
            chapterProgress.clear();
            renderChapters();
            if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
            return;
        }
        if (busyChapterId != null) {
            setStatus("Wait for the chapter download to finish.");
            return;
        }
        downloadAllBusy = true;
        final int gen = ++downloadAllGen;
        if (downloadAllButton != null) downloadAllButton.setText("CANCEL DOWNLOAD");
        setStatus("");
        final JSONArray list = chapters;
        final String dir = downloadDir;
        final String fMangaTitle = mangaTitle();
        final int total = list.length();
        runIo(new Runnable() {
            @Override
            public void run() {
                for (int i = 0; i < total; i++) {
                    if (destroyed || !downloadAllBusy || gen != downloadAllGen) break;
                    final JSONObject ch = list.optJSONObject(i);
                    if (ch == null) continue;
                    final String chId = RakuClient.str(ch, "id", "");
                    if (chId.length() == 0) continue;
                    final String chTitle = chapterTitle(ch, i, total);
                    if (RakuClient.chapterPath(dir, sourceId, mangaId, chId) != null
                            || MangaStore.findChapter(fMangaTitle, chTitle) != null) {
                        try {
                            ch.put("downloaded", true);
                        } catch (Throwable ignored) {
                        }
                        continue;
                    }
                    postProgress(chId, 0, true);
                    RakuClient.Resp r = RakuClient.createDownloadJob(sourceId, mangaId, chId);
                    if (!r.ok()) {
                        Log.w(TAG, "could not start download for " + chTitle + ": " + r.message());
                        handler.post(new Runnable() {
                            @Override
                            public void run() {
                                if (!destroyed) clearChapterProgress(chId);
                            }
                        });
                        continue;
                    }
                    final String jobId = parseJobId(r.body);
                    if (jobId == null || jobId.length() == 0) {
                        handler.post(new Runnable() {
                            @Override
                            public void run() {
                                if (!destroyed) clearChapterProgress(chId);
                            }
                        });
                        continue;
                    }
                    activeJobId = jobId;
                    long deadline = System.currentTimeMillis() + 240000L;
                    String path = null;
                    int misses = 0;
                    while (!destroyed && downloadAllBusy && gen == downloadAllGen
                            && System.currentTimeMillis() < deadline) {
                        RakuClient.Resp jr = RakuClient.job(jobId);
                        if (!jr.ok()) {
                            String p = RakuClient.chapterPath(dir, sourceId, mangaId, chId);
                            if (p != null) {
                                path = p;
                                break;
                            }
                            misses++;
                            if (misses >= 3) break;
                            try {
                                Thread.sleep(400L);
                            } catch (Throwable ignored) {
                            }
                            continue;
                        }
                        misses = 0;
                        JSONObject jo = jr.obj();
                        if (jo == null) {
                            misses++;
                            if (misses >= 3) break;
                            try {
                                Thread.sleep(400L);
                            } catch (Throwable ignored) {
                            }
                            continue;
                        }
                        String type = jo.optString("type", "");
                        if ("COMPLETED".equals(type)) {
                            JSONArray data = jo.optJSONArray("data");
                            if (data != null && data.length() > 0 && !data.isNull(0)) {
                                path = data.optString(0, "");
                            }
                            if (path == null || path.length() == 0) {
                                path = RakuClient.chapterPath(dir, sourceId, mangaId, chId);
                            }
                            break;
                        }
                        if ("ERROR".equals(type)) {
                            JSONObject ed = jo.optJSONObject("data");
                            String m = ed != null ? RakuClient.str(ed, "message", "") : "";
                            Log.w(TAG, "chapter download failed " + chTitle + ": " + m);
                            break;
                        }
                        if ("PENDING".equals(type)) {
                            JSONObject pd = jo.optJSONObject("data");
                            if (pd != null && "DOWNLOADING".equals(pd.optString("type", ""))) {
                                int processed = pd.optInt("processed", 0);
                                int pages = pd.optInt("total", 0);
                                int pct = pages > 0
                                        ? Math.max(0, Math.min(100, processed * 100 / pages)) : 0;
                                postProgress(chId, pct, false);
                            }
                        }
                        try {
                            Thread.sleep(600L);
                        } catch (Throwable ignored) {
                        }
                    }
                    activeJobId = null;
                    if (destroyed || !downloadAllBusy || gen != downloadAllGen) {
                        RakuClient.cancelJob(jobId);
                        break;
                    }
                    if (path != null && path.length() > 0 && new File(path).isFile()) {
                        MangaStore.linkOnlineChapter(getApplicationContext(),
                                MangaStore.chapterTarget(fMangaTitle, chTitle, path),
                                new File(path));
                        File dest = MangaStore.importChapter(new File(path), fMangaTitle, chTitle);
                        if (dest != null) {
                            AniListSync.rememberChapterNumber(dest, chapterNumber(ch));
                            saveLibraryAndCover(fMangaTitle);
                        }
                        try {
                            ch.put("downloaded", true);
                        } catch (Throwable ignored) {
                        }
                        Log.i(TAG, "downloaded chapter " + chTitle);
                    } else {
                        Log.w(TAG, "download failed for " + chTitle);
                    }
                    handler.post(new Runnable() {
                        @Override
                        public void run() {
                            if (destroyed) return;
                            chapterProgress.remove(chId);
                            renderChapters();
                            if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
                        }
                    });
                }
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        if (destroyed || gen != downloadAllGen) return;
                        downloadAllBusy = false;
                        if (downloadAllButton != null) downloadAllButton.setText("DOWNLOAD ALL");
                        chapterProgress.clear();
                        renderChapters();
                        if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
                        loadAll(false);
                    }
                });
            }
        });
    }
}
