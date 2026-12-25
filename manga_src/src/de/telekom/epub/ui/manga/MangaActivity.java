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
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.PopupWindow;
import android.widget.ProgressBar;
import android.widget.TextView;
import java.io.File;
import java.util.ArrayList;

/**
 * Manga shelf: paginated 2x3 series grid (3 cards per row) with filter pills
 * (ALL / READING / UNREAD / FINISHED), snap pagination and E-Ink refresh.
 * Scans only the Manga root folder. No scrolling, no gradients, no animations.
 */
public final class MangaActivity extends Activity {
    private static final String TAG = "TOLINO_MANGA";
    private static final int FIRST_PAGE_SIZE = 3;
    private static final int PAGE_SIZE = 6;
    private static final int NUM_COLUMNS = 3;
    private static final int REFRESH_EVERY_TURNS = 4;

    private final Handler handler = new Handler(Looper.getMainLooper());
    private final Runnable coverRefresh = new Runnable() {
        @Override
        public void run() {
            if (destroyed || isFinishing() || rootView == null || !rootView.isShown()) return;
            EinkRefresh.fullRefresh(rootView, false);
        }
    };
    private View rootView;
    private LinearLayout grid;
    private View emptyBox;
    private TextView emptyTitle;
    private TextView emptyBody;
    private final View[] filterHits = new View[4];
    private final TextView[] filterLabels = new TextView[4];
    private View prevButton;
    private View nextButton;
    private TextView pageLabel;
    private ImageView wifiIcon;
    private ImageView batteryIcon;
    private BroadcastReceiver statusReceiver;
    private View discoverButton;
    private MangaOnline.Listener onlineListener;
    private boolean online = true;
    private View resumeWrap;
    private View resumeCard;
    private View resumeCoverBox;
    private TextView resumeTitle;
    private TextView resumeSub;
    private TextView resumeInfo;
    private TextView resumeState;
    private TextView resumeStorage;
    private TextView resumeFormat;
    private TextView resumeFooter;
    private TextView resumePlaceholder;
    private ImageView resumeCover;
    private ProgressBar resumeProgress;
    private MangaStore.Series resumeSeries;
    private MangaStore.Volume resumeVolume;

    private ArrayList<MangaStore.Series> all = new ArrayList<MangaStore.Series>();
    private final ArrayList<MangaStore.Series> shown = new ArrayList<MangaStore.Series>();
    private int filter = 0;
    private int page = 0;
    private int turns = 0;
    private int scanGen = 0;
    private boolean destroyed = false;
    private String lastRenderSig = null;
    private PopupWindow seriesMenu;
    private MangaSwipe swipe;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        AniListStore.init(getApplicationContext());
        AniListStore.readToken(); // moves an older external token to private storage
        int layout = MangaUi.res(this, "activity_manga_shelf", "layout");
        if (layout == 0) {
            Log.e(TAG, "activity_manga_shelf layout missing");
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

        rootView = findViewById(MangaUi.id(this, "manga_shelf_root"));
        grid = (LinearLayout) findViewById(MangaUi.id(this, "manga_shelf_grid"));
        emptyBox = findViewById(MangaUi.id(this, "manga_shelf_empty"));
        emptyTitle = (TextView) findViewById(MangaUi.id(this, "manga_shelf_empty_title"));
        emptyBody = (TextView) findViewById(MangaUi.id(this, "manga_shelf_empty_body"));
        prevButton = findViewById(MangaUi.id(this, "manga_shelf_prev"));
        nextButton = findViewById(MangaUi.id(this, "manga_shelf_next"));
        pageLabel = (TextView) findViewById(MangaUi.id(this, "manga_shelf_page"));
        wifiIcon = (ImageView) findViewById(MangaUi.id(this, "manga_shelf_wifi"));
        batteryIcon = (ImageView) findViewById(MangaUi.id(this, "manga_shelf_battery"));
        resumeWrap = findViewById(MangaUi.id(this, "manga_resume_wrap"));
        resumeTitle = (TextView) findViewById(MangaUi.id(this, "manga_resume_title"));
        resumeSub = (TextView) findViewById(MangaUi.id(this, "manga_resume_sub"));
        resumeInfo = (TextView) findViewById(MangaUi.id(this, "manga_resume_info"));
        resumeState = (TextView) findViewById(MangaUi.id(this, "manga_resume_state"));
        resumeStorage = (TextView) findViewById(MangaUi.id(this, "manga_resume_storage"));
        resumeFormat = (TextView) findViewById(MangaUi.id(this, "manga_resume_format"));
        resumeFooter = (TextView) findViewById(MangaUi.id(this, "manga_resume_footer"));
        resumePlaceholder = (TextView) findViewById(MangaUi.id(this, "manga_resume_placeholder"));
        resumeCover = (ImageView) findViewById(MangaUi.id(this, "manga_resume_cover"));
        resumeProgress = (ProgressBar) findViewById(MangaUi.id(this, "manga_resume_progress"));
        resumeCard = findViewById(MangaUi.id(this, "manga_resume_card"));
        resumeCoverBox = findViewById(MangaUi.id(this, "manga_resume_cover_box"));
        View resumeButton = findViewById(MangaUi.id(this, "manga_resume_button"));
        View.OnClickListener resumeClick = new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                openResume();
            }
        };
        if (resumeCard != null) resumeCard.setOnClickListener(resumeClick);
        if (resumeButton != null) resumeButton.setOnClickListener(resumeClick);

        View back = findViewById(MangaUi.id(this, "manga_shelf_back"));
        if (back != null) {
            back.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    finish();
                }
            });
        }
        discoverButton = findViewById(MangaUi.id(this, "manga_shelf_discover"));
        if (discoverButton != null) {
            discoverButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (!online) return;
                    try {
                        Intent intent = new Intent();
                        intent.setClassName(MangaActivity.this,
                                "de.telekom.epub.ui.manga.RakuActivity");
                        startActivity(intent);
                    } catch (Throwable t) {
                        Log.w(TAG, "discover launch failed: " + t);
                    }
                }
            });
        }
        View settings = findViewById(MangaUi.id(this, "manga_shelf_settings"));
        if (settings != null) {
            settings.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    MangaSettingsActivity.show(MangaActivity.this, false);
                }
            });
        }

        int[] hitIds = {
                MangaUi.id(this, "manga_filter_all"),
                MangaUi.id(this, "manga_filter_reading"),
                MangaUi.id(this, "manga_filter_unread"),
                MangaUi.id(this, "manga_filter_finished")
        };
        int[] labelIds = {
                MangaUi.id(this, "manga_filter_all_label"),
                MangaUi.id(this, "manga_filter_reading_label"),
                MangaUi.id(this, "manga_filter_unread_label"),
                MangaUi.id(this, "manga_filter_finished_label")
        };
        for (int i = 0; i < 4; i++) {
            final int idx = i;
            filterHits[i] = findViewById(hitIds[i]);
            filterLabels[i] = (TextView) findViewById(labelIds[i]);
            if (filterHits[i] != null) {
                filterHits[i].setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        if (filter == idx) return;
                        filter = idx;
                        page = 0;
                        turns++;
                        applyFilter();
                        EinkRefresh.fullRefresh(rootView, turns % REFRESH_EVERY_TURNS == 0);
                    }
                });
            }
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
        applyFilter();
    }

    @Override
    protected void onResume() {
        super.onResume();
        applyLightButton();
        registerStatus();
        if (onlineListener == null) {
            onlineListener = new MangaOnline.Listener() {
                @Override
                public void onOnlineChanged(boolean onlineNow) {
                    applyOnlineState(onlineNow);
                }
            };
            MangaOnline.register(getApplicationContext(), onlineListener);
        }
        updateStatusIcons();
        AniListSync.flushQueueAsync(getApplicationContext());
        scan();
    }

    @Override
    protected void onPause() {
        super.onPause();
        dismissSeriesMenu();
        if (onlineListener != null) {
            MangaOnline.unregister(onlineListener);
            onlineListener = null;
        }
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

    private void applyOnlineState(boolean onlineNow) {
        if (destroyed) return;
        if (discoverButton != null) {
            discoverButton.setVisibility(onlineNow ? View.VISIBLE : View.GONE);
            discoverButton.setClickable(onlineNow);
            discoverButton.setEnabled(onlineNow);
        }
        if (online == onlineNow) return;
        online = onlineNow;
        lastRenderSig = null;
        boolean rendered = renderPage();
        if (rendered && rootView != null) EinkRefresh.fullRefresh(rootView, false);
    }

    private String emptyShelfBody() {
        String files = "Or copy .cbz, .cbr, .zip, .epub or .pdf files to /storage/sdcard1/manga.\n"
                + "Folders become series. Loose files become single volumes.";
        if (online) {
            return "Tap the Discover icon at the top to download manga.\n\n" + files;
        }
        return "Connect to Wi-Fi to discover and download manga.\n\n" + files;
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
        handler.removeCallbacks(coverRefresh);
        dismissSeriesMenu();
        super.onDestroy();
    }

    /** Coalesces late cover draws into one clean grayscale E-Ink refresh. */
    private void scheduleCoverRefresh() {
        handler.removeCallbacks(coverRefresh);
        handler.postDelayed(coverRefresh, 150L);
    }

    private void scan() {
        MangaStore.ensureRoot();
        final int gen = ++scanGen;
        final Context ctx = getApplicationContext();
        MangaStore.runAsync(new Runnable() {
            @Override
            public void run() {
                final ArrayList<MangaStore.Series> list = MangaStore.scan(ctx);
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        if (destroyed || isFinishing() || gen != scanGen) return;
                        boolean changed = !listSig(all).equals(listSig(list));
                        all = list;
                        bindResume();
                        boolean rendered = applyFilter();
                        if ((changed || rendered) && rootView != null) {
                            EinkRefresh.fullRefresh(rootView, false);
                        }
                    }
                });
            }
        });
    }

    private static String listSig(ArrayList<MangaStore.Series> list) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < list.size(); i++) {
            MangaStore.Series s = list.get(i);
            sb.append(s.id).append(':').append(s.status).append(':')
                    .append(s.percent()).append(':').append(s.volumes.size()).append(':')
                    .append(s.volumeNumber()).append(';');
        }
        return sb.toString();
    }

    private boolean applyFilter() {
        shown.clear();
        for (int i = 0; i < all.size(); i++) {
            MangaStore.Series s = all.get(i);
            boolean match = filter == 0
                    || (filter == 1 && s.status == MangaStore.STATUS_READING)
                    || (filter == 2 && s.status == MangaStore.STATUS_UNREAD)
                    || (filter == 3 && s.status == MangaStore.STATUS_FINISHED);
            if (match) shown.add(s);
        }
        for (int i = 0; i < 4; i++) {
            if (filterLabels[i] != null) filterLabels[i].setSelected(i == filter);
        }
        return renderPage();
    }

    private int pageCount() {
        if (shown.size() <= FIRST_PAGE_SIZE) return 1;
        return 1 + (shown.size() - FIRST_PAGE_SIZE + PAGE_SIZE - 1) / PAGE_SIZE;
    }

    private void updateResumeVisibility() {
        if (resumeWrap == null) return;
        boolean show = page == 0 && resumeSeries != null && resumeVolume != null;
        resumeWrap.setVisibility(show ? View.VISIBLE : View.GONE);
    }

    private void turn(int delta) {
        int pages = pageCount();
        int next = page + delta;
        if (next < 0 || next >= pages) return;
        page = next;
        turns++;
        renderPage();
        EinkRefresh.fullRefresh(rootView, turns % REFRESH_EVERY_TURNS == 0);
    }

    private void showEmpty(String title, String body) {
        grid.setVisibility(View.GONE);
        emptyBox.setVisibility(View.VISIBLE);
        emptyTitle.setText(title);
        emptyBody.setText(body);
    }

    private boolean renderPage() {
        if (grid == null || pageLabel == null) return false;
        int pages = pageCount();
        if (page >= pages) page = pages - 1;
        if (page < 0) page = 0;
        pageLabel.setText((page + 1) + " of " + pages);
        MangaUi.setEnabledLook(prevButton, page > 0);
        MangaUi.setEnabledLook(nextButton, page < pages - 1);
        updateResumeVisibility();

        String sig = page + "|" + listSig(shown);
        if (sig.equals(lastRenderSig)) return false;
        lastRenderSig = sig;
        dismissSeriesMenu();
        grid.removeAllViews();
        if (all.isEmpty()) {
            showEmpty("NO MANGA YET", emptyShelfBody());
            return true;
        }
        if (shown.isEmpty()) {
            showEmpty("NO SERIES HERE", "No manga in this filter.");
            return true;
        }
        emptyBox.setVisibility(View.GONE);
        grid.setVisibility(View.VISIBLE);

        int cardLayout = MangaUi.res(this, "manga_card_item", "layout");
        if (cardLayout == 0) return true;
        LayoutInflater inflater = LayoutInflater.from(this);
        int start = page == 0 ? 0 : FIRST_PAGE_SIZE + (page - 1) * PAGE_SIZE;
        int rows = page == 0 ? 1 : 2;
        int gap = MangaUi.px(this, 6f);
        int halfGap = gap / 2;
        for (int rowIndex = 0; rowIndex < rows; rowIndex++) {
            if (rowIndex > 0 && start + rowIndex * NUM_COLUMNS >= shown.size()) break;
            LinearLayout row = new LinearLayout(this);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setWeightSum((float) NUM_COLUMNS);
            LinearLayout.LayoutParams rowLp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
            if (rowIndex > 0) rowLp.topMargin = MangaUi.px(this, 6f);
            row.setLayoutParams(rowLp);
            for (int col = 0; col < NUM_COLUMNS; col++) {
                int index = start + rowIndex * NUM_COLUMNS + col;
                View cell;
                if (index < shown.size()) {
                    cell = inflater.inflate(cardLayout, row, false);
                    bindCard(cell, shown.get(index));
                } else {
                    cell = new View(this);
                }
                LinearLayout.LayoutParams cellLp = new LinearLayout.LayoutParams(0,
                        LinearLayout.LayoutParams.WRAP_CONTENT, 1f);
                if (col > 0) cellLp.leftMargin = halfGap;
                if (col < NUM_COLUMNS - 1) cellLp.rightMargin = halfGap;
                row.addView(cell, cellLp);
            }
            grid.addView(row);
        }
        fitResumeHeight();
        return true;
    }

    /**
     * On page 1 the reading box fills the space above the single manga row.
     * This keeps the row's top and bottom gaps equal to the side margins (20dp).
     */
    private void fitResumeHeight() {
        if (grid == null || resumeWrap == null || resumeCard == null) return;
        if (page != 0 || resumeWrap.getVisibility() != View.VISIBLE) return;
        grid.post(new Runnable() {
            @Override
            public void run() {
                if (destroyed || isFinishing() || page != 0) return;
                if (resumeWrap == null || resumeCard == null || grid == null) return;
                if (resumeWrap.getVisibility() != View.VISIBLE) return;
                if (grid.getChildCount() == 0) return;
                View row = grid.getChildAt(0);
                int rowHeight = row.getHeight();
                if (rowHeight <= 0) rowHeight = row.getMeasuredHeight();
                int avail = grid.getHeight();
                if (avail <= 0 || rowHeight <= 0) return;
                int used = grid.getPaddingTop() + grid.getPaddingBottom() + rowHeight;
                int extra = avail - used;
                if (extra <= 1) return;
                ViewGroup.LayoutParams lp = resumeCard.getLayoutParams();
                int cur = resumeCard.getHeight();
                if (cur <= 0) cur = lp.height;
                if (cur <= 0) return;
                lp.height = cur + extra;
                resumeCard.setLayoutParams(lp);
                if (resumeCoverBox != null) {
                    int innerH = lp.height - resumeCard.getPaddingTop()
                            - resumeCard.getPaddingBottom();
                    if (innerH > 0) {
                        ViewGroup.LayoutParams clp = resumeCoverBox.getLayoutParams();
                        clp.height = innerH;
                        clp.width = innerH * 2 / 3;
                        resumeCoverBox.setLayoutParams(clp);
                    }
                }
            }
        });
    }

    private void bindResume() {
        if (resumeWrap == null) return;
        MangaStore.Series best = null;
        for (int i = 0; i < all.size(); i++) {
            MangaStore.Series s = all.get(i);
            if (s.status != MangaStore.STATUS_READING || s.volumes.isEmpty()) continue;
            if (best == null || s.lastOpened > best.lastOpened) best = s;
        }
        MangaStore.Volume vol = best == null ? null : continueVolume(best);
        if (best == null || vol == null || vol.file == null) {
            resumeSeries = null;
            resumeVolume = null;
            updateResumeVisibility();
            return;
        }
        resumeSeries = best;
        resumeVolume = vol;
        updateResumeVisibility();
        if (resumeTitle != null) resumeTitle.setText(best.title);
        int pageNo = Math.max(1, vol.page);
        if (resumeSub != null) {
            if (vol.totalPages > 0) {
                resumeSub.setText(vol.name + " · " + pageNo + "/" + vol.totalPages);
            } else {
                resumeSub.setText(vol.name);
            }
        }
        if (resumeInfo != null) {
            int count = best.volumes.size();
            resumeInfo.setText(count + (count == 1 ? " volume · " : " volumes · ")
                    + best.percent() + "% complete");
        }
        if (resumeState != null) {
            resumeState.setText(best.status == MangaStore.STATUS_READING ? "READING" : "IN PROGRESS");
        }
        if (resumeStorage != null) resumeStorage.setText("ON DEVICE");
        if (resumeFormat != null) resumeFormat.setText(best.format);
        if (resumeFooter != null) {
            if (vol.totalPages > 0) {
                int left = Math.max(0, vol.totalPages - Math.max(0, vol.page));
                resumeFooter.setText(left == 1 ? "1 page left in this chapter"
                        : left + " pages left in this chapter");
            } else {
                resumeFooter.setText("Ready to continue");
            }
        }
        if (resumeProgress != null) {
            int pct = vol.totalPages > 0
                    ? pageNo * 100 / vol.totalPages
                    : best.percent();
            if (pct < 0) pct = 0;
            if (pct > 100) pct = 100;
            resumeProgress.setProgress(pct);
        }
        if (resumeCover != null) {
            resumeCover.setTag(best.id + ":resume");
            resumeCover.setImageDrawable(null);
            if (resumePlaceholder != null) {
                resumePlaceholder.setText(best.format);
                resumePlaceholder.setVisibility(View.VISIBLE);
            }
            final TextView ph = resumePlaceholder;
            final Context ctx = getApplicationContext();
            final MangaStore.Series s = best;
            final ImageView cover = resumeCover;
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
                            if (!(s.id + ":resume").equals(cover.getTag())) return;
                            cover.setImageBitmap(bmp);
                            if (ph != null) ph.setVisibility(View.GONE);
                            scheduleCoverRefresh();
                        }
                    });
                }
            });
        }
    }

    private MangaStore.Volume continueVolume(MangaStore.Series series) {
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

    private void openResume() {
        MangaStore.Volume v = resumeVolume;
        if (v == null || v.file == null) {
            v = continueVolume(resumeSeries);
        }
        if (v == null || v.file == null) return;
        MangaOpen.openMangaVolume(this, v.file, v.page > 0 ? v.page : 1);
    }

    private void bindCard(View card, final MangaStore.Series series) {
        TextView title = (TextView) card.findViewById(MangaUi.id(this, "manga_card_title"));
        TextView badge = (TextView) card.findViewById(MangaUi.id(this, "manga_card_badge"));
        TextView placeholder = (TextView) card.findViewById(MangaUi.id(this, "manga_card_placeholder"));
        final ImageView cover = (ImageView) card.findViewById(MangaUi.id(this, "manga_card_cover"));
        ProgressBar progress = (ProgressBar) card.findViewById(MangaUi.id(this, "manga_card_progress"));
        TextView volumes = (TextView) card.findViewById(MangaUi.id(this, "manga_card_volumes"));

        if (title != null) title.setText(series.title);
        if (badge != null) badge.setText(series.format);
        if (placeholder != null) placeholder.setText(series.format);
        if (progress != null) progress.setProgress(series.percent());
        if (volumes != null) {
            if (series.volumes.isEmpty()) {
                volumes.setText("IN LIBRARY \u00b7 0 CHAPTERS");
            } else {
                volumes.setText("Vol. " + series.volumeNumber() + " / " + series.volumes.size());
            }
        }
        card.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    Intent intent = new Intent();
                    intent.setClassName(MangaActivity.this,
                            "de.telekom.epub.ui.manga.MangaDetailActivity");
                    intent.putExtra("series_id", series.id);
                    startActivity(intent);
                } catch (Throwable t) {
                    Log.w(TAG, "detail launch failed: " + t);
                }
            }
        });
        card.setOnLongClickListener(new View.OnLongClickListener() {
            @Override
            public boolean onLongClick(View v) {
                showSeriesMenu(series, v);
                return true;
            }
        });
        if (cover != null) {
            cover.setTag(series.id);
            cover.setImageDrawable(null);
            if (placeholder != null) placeholder.setVisibility(View.VISIBLE);
            final TextView ph = placeholder;
            final Context ctx = getApplicationContext();
            final MangaStore.Series s = series;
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
                            if (!s.id.equals(cover.getTag())) return;
                            cover.setImageBitmap(bmp);
                            if (ph != null) ph.setVisibility(View.GONE);
                            scheduleCoverRefresh();
                        }
                    });
                }
            });
        }
    }

    private void dismissSeriesMenu() {
        if (seriesMenu != null) {
            try {
                seriesMenu.dismiss();
            } catch (Throwable ignored) {}
            seriesMenu = null;
        }
    }

    private void showSeriesMenu(final MangaStore.Series series, View anchor) {
        if (series == null || anchor == null) return;
        dismissSeriesMenu();
        int layout = MangaUi.res(this, "dialog_manga_series_menu", "layout");
        if (layout == 0) return;
        View content;
        try {
            content = LayoutInflater.from(this).inflate(layout, null);
        } catch (Throwable t) {
            Log.w(TAG, "series menu inflate failed: " + t);
            return;
        }
        TextView delete = (TextView) content.findViewById(
                MangaUi.id(this, "manga_series_menu_delete"));
        TextView removeLib = (TextView) content.findViewById(
                MangaUi.id(this, "manga_series_menu_remove_library"));
        if (removeLib != null) {
            if (series.library) {
                removeLib.setVisibility(View.VISIBLE);
                removeLib.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        dismissSeriesMenu();
                        confirmRemoveFromLibrary(series);
                    }
                });
            } else {
                removeLib.setVisibility(View.GONE);
            }
        }
        if (delete != null) {
            delete.setText(series.library && !series.volumes.isEmpty()
                    ? "DELETE DOWNLOADED" : "DELETE MANGA");
            delete.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    confirmDeleteSeries(series);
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
                if (seriesMenu == pw) seriesMenu = null;
                if (rootView != null) EinkRefresh.fullRefresh(rootView, false);
            }
        });
        int offsetX = Math.max(0, anchor.getWidth() - pw.getWidth() - 10);
        try {
            pw.showAsDropDown(anchor, offsetX, MangaUi.px(this, 2f));
        } catch (Throwable t) {
            Log.w(TAG, "series menu show failed: " + t);
            return;
        }
        seriesMenu = pw;
        if (rootView != null) rootView.post(new Runnable() {
            @Override
            public void run() {
                EinkRefresh.fullRefresh(rootView, false);
            }
        });
    }

    private void confirmDeleteSeries(final MangaStore.Series series) {
        dismissSeriesMenu();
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
                        deleteSeries(series);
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

    private void confirmRemoveFromLibrary(final MangaStore.Series series) {
        dismissSeriesMenu();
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
                        removeFromLibrary(series);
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

    private void removeFromLibrary(final MangaStore.Series series) {
        if (series == null) return;
        final Context ctx = getApplicationContext();
        final MangaStore.LibraryInfo info = MangaStore.libraryInfoForSeries(series);
        MangaStore.runAsync(new Runnable() {
            @Override
            public void run() {
                final boolean ok = MangaStore.removeLibraryEntry(ctx, series);
                if (ok && info != null && RakuClient.ping()) {
                    RakuClient.removeFromLibrary(info.sourceId, info.mangaId);
                }
                Log.i(TAG, "remove library " + series.title + " ok=" + ok);
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        if (destroyed || isFinishing()) return;
                        scan();
                    }
                });
            }
        });
    }

    private void deleteSeries(final MangaStore.Series series) {
        if (series == null) return;
        final Context ctx = getApplicationContext();
        MangaStore.runAsync(new Runnable() {
            @Override
            public void run() {
                final boolean ok = MangaStore.deleteSeries(ctx, series);
                Log.i(TAG, "delete series " + series.title + " ok=" + ok);
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        if (destroyed || isFinishing()) return;
                        scan();
                    }
                });
            }
        });
    }
}
