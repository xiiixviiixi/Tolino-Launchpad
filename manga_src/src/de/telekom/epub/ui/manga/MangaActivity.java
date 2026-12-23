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
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import java.io.File;
import java.util.ArrayList;

/**
 * Manga shelf: paginated 2x2 series grid with filter pills (ALL / READING /
 * UNREAD / FINISHED), snap pagination and E-Ink refresh. Scans only the Manga
 * root folder. No scrolling, no gradients, no animations.
 */
public final class MangaActivity extends Activity {
    private static final String TAG = "TOLINO_MANGA";
    private static final int PAGE_SIZE = 4;
    private static final int REFRESH_EVERY_TURNS = 4;

    private final Handler handler = new Handler(Looper.getMainLooper());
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

    private ArrayList<MangaStore.Series> all = new ArrayList<MangaStore.Series>();
    private final ArrayList<MangaStore.Series> shown = new ArrayList<MangaStore.Series>();
    private int filter = 0;
    private int page = 0;
    private int turns = 0;
    private int scanGen = 0;
    private boolean destroyed = false;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        int layout = MangaUi.res(this, "activity_manga_shelf", "layout");
        if (layout == 0) {
            Log.e(TAG, "activity_manga_shelf layout missing");
            finish();
            return;
        }
        setContentView(layout);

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

        View back = findViewById(MangaUi.id(this, "manga_shelf_back"));
        if (back != null) {
            back.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    finish();
                }
            });
        }
        View refresh = findViewById(MangaUi.id(this, "manga_shelf_refresh"));
        if (refresh != null) {
            refresh.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    scan();
                    EinkRefresh.fullRefresh(rootView, true);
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
        updateStatusIcons();
        scan();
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
    protected void onDestroy() {
        destroyed = true;
        super.onDestroy();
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
                        all = list;
                        applyFilter();
                    }
                });
            }
        });
    }

    private void applyFilter() {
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
        renderPage();
    }

    private int pageCount() {
        return Math.max(1, (shown.size() + PAGE_SIZE - 1) / PAGE_SIZE);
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

    private void renderPage() {
        if (grid == null || pageLabel == null) return;
        int pages = pageCount();
        if (page >= pages) page = pages - 1;
        if (page < 0) page = 0;
        pageLabel.setText((page + 1) + " of " + pages);
        MangaUi.setEnabledLook(prevButton, page > 0);
        MangaUi.setEnabledLook(nextButton, page < pages - 1);

        grid.removeAllViews();
        if (all.isEmpty()) {
            showEmpty("NO MANGA YET",
                    "Copy .cbz, .cbr, .zip, .epub or .pdf files to /storage/sdcard1/manga\n\n"
                            + "Folders become series. Loose files become single volumes.\n\n"
                            + "Tap the refresh icon to rescan.");
            return;
        }
        if (shown.isEmpty()) {
            showEmpty("NO SERIES HERE", "No manga in this filter.");
            return;
        }
        emptyBox.setVisibility(View.GONE);
        grid.setVisibility(View.VISIBLE);

        int cardLayout = MangaUi.res(this, "manga_card_item", "layout");
        if (cardLayout == 0) return;
        LayoutInflater inflater = LayoutInflater.from(this);
        int start = page * PAGE_SIZE;
        int gap = MangaUi.px(this, 6f);
        for (int rowIndex = 0; rowIndex < 2; rowIndex++) {
            LinearLayout row = new LinearLayout(this);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setWeightSum(2f);
            LinearLayout.LayoutParams rowLp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
            if (rowIndex > 0) rowLp.topMargin = MangaUi.px(this, 8f);
            row.setLayoutParams(rowLp);
            for (int col = 0; col < 2; col++) {
                int index = start + rowIndex * 2 + col;
                View cell;
                if (index < shown.size()) {
                    cell = inflater.inflate(cardLayout, row, false);
                    bindCard(cell, shown.get(index));
                } else {
                    cell = new View(this);
                }
                LinearLayout.LayoutParams cellLp = new LinearLayout.LayoutParams(0,
                        LinearLayout.LayoutParams.WRAP_CONTENT, 1f);
                cellLp.leftMargin = gap;
                cellLp.rightMargin = gap;
                row.addView(cell, cellLp);
            }
            grid.addView(row);
        }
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
            volumes.setText("Vol. " + series.volumeNumber() + " / " + series.volumes.size());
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
                            if (!s.id.equals(cover.getTag())) {
                                bmp.recycle();
                                return;
                            }
                            cover.setImageBitmap(bmp);
                            if (ph != null) ph.setVisibility(View.GONE);
                        }
                    });
                }
            });
        }
    }
}
