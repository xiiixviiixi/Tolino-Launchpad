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
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;

/**
 * Series detail: cover, title, total volumes, overall progress, CONTINUE
 * button and a paginated volume list. Tap a volume to launch the reader.
 */
public final class MangaDetailActivity extends Activity {
    private static final String TAG = "TOLINO_MANGA";
    private static final int PAGE_SIZE = 5;
    private static final int REFRESH_EVERY_TURNS = 4;

    private final Handler handler = new Handler(Looper.getMainLooper());
    private View rootView;
    private ImageView coverView;
    private TextView placeholder;
    private TextView nameView;
    private TextView countView;
    private ProgressBar progressBar;
    private TextView progressText;
    private TextView continueButton;
    private LinearLayout list;
    private View prevButton;
    private View nextButton;
    private TextView pageLabel;
    private ImageView wifiIcon;
    private ImageView batteryIcon;
    private BroadcastReceiver statusReceiver;

    private String seriesId;
    private MangaStore.Series series;
    private int page = 0;
    private int turns = 0;
    private int loadGen = 0;
    private boolean destroyed = false;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        int layout = MangaUi.res(this, "activity_manga_detail", "layout");
        if (layout == 0) {
            Log.e(TAG, "activity_manga_detail layout missing");
            finish();
            return;
        }
        setContentView(layout);

        seriesId = getIntent() == null ? null : getIntent().getStringExtra("series_id");
        rootView = findViewById(MangaUi.id(this, "manga_detail_root"));
        wifiIcon = (ImageView) findViewById(MangaUi.id(this, "manga_detail_wifi"));
        batteryIcon = (ImageView) findViewById(MangaUi.id(this, "manga_detail_battery"));
        coverView = (ImageView) findViewById(MangaUi.id(this, "manga_detail_cover"));
        placeholder = (TextView) findViewById(MangaUi.id(this, "manga_detail_placeholder"));
        nameView = (TextView) findViewById(MangaUi.id(this, "manga_detail_name"));
        countView = (TextView) findViewById(MangaUi.id(this, "manga_detail_count"));
        progressBar = (ProgressBar) findViewById(MangaUi.id(this, "manga_detail_progress"));
        progressText = (TextView) findViewById(MangaUi.id(this, "manga_detail_progress_text"));
        continueButton = (TextView) findViewById(MangaUi.id(this, "manga_detail_continue"));
        list = (LinearLayout) findViewById(MangaUi.id(this, "manga_detail_list"));
        prevButton = findViewById(MangaUi.id(this, "manga_detail_prev"));
        nextButton = findViewById(MangaUi.id(this, "manga_detail_next"));
        pageLabel = (TextView) findViewById(MangaUi.id(this, "manga_detail_page"));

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
    }

    @Override
    protected void onResume() {
        super.onResume();
        applyLightButton();
        registerStatus();
        updateStatusIcons();
        loadSeries();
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
                    }
                });
            }
        });
    }

    private int pageCount() {
        if (series == null) return 1;
        return Math.max(1, (series.volumes.size() + PAGE_SIZE - 1) / PAGE_SIZE);
    }

    private void turn(int delta) {
        int pages = pageCount();
        int next = page + delta;
        if (next < 0 || next >= pages) return;
        page = next;
        turns++;
        renderList();
        EinkRefresh.fullRefresh(rootView, turns % REFRESH_EVERY_TURNS == 0);
    }

    private void bindSeries() {
        if (series == null) {
            if (nameView != null) nameView.setText("Series not found");
            if (continueButton != null) continueButton.setVisibility(View.GONE);
            if (list != null) list.removeAllViews();
            return;
        }
        if (nameView != null) nameView.setText(series.title);
        if (countView != null) {
            countView.setText(series.volumes.size()
                    + (series.volumes.size() == 1 ? " VOLUME" : " VOLUMES"));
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
        if (page >= pageCount()) page = pageCount() - 1;
        renderList();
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
                        if (!s.id.equals(view.getTag())) {
                            bmp.recycle();
                            return;
                        }
                        view.setImageBitmap(bmp);
                        if (ph != null) ph.setVisibility(View.GONE);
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

    private void renderList() {
        if (list == null || pageLabel == null) return;
        int pages = pageCount();
        if (page >= pages) page = pages - 1;
        if (page < 0) page = 0;
        pageLabel.setText((page + 1) + " of " + pages);
        MangaUi.setEnabledLook(prevButton, page > 0);
        MangaUi.setEnabledLook(nextButton, page < pages - 1);

        list.removeAllViews();
        if (series == null || series.volumes.isEmpty()) return;
        int rowLayout = MangaUi.res(this, "manga_volume_row", "layout");
        if (rowLayout == 0) return;
        LayoutInflater inflater = LayoutInflater.from(this);
        int start = page * PAGE_SIZE;
        int end = Math.min(series.volumes.size(), start + PAGE_SIZE);
        for (int i = start; i < end; i++) {
            final MangaStore.Volume vol = series.volumes.get(i);
            View row = inflater.inflate(rowLayout, list, false);
            TextView title = (TextView) row.findViewById(MangaUi.id(this, "manga_row_title"));
            TextView tag = (TextView) row.findViewById(MangaUi.id(this, "manga_row_tag"));
            TextView progress = (TextView) row.findViewById(MangaUi.id(this, "manga_row_progress"));
            if (title != null) title.setText(vol.name);
            if (tag != null) tag.setText(vol.format);
            if (progress != null) {
                boolean done = vol.totalPages > 0 && vol.page >= vol.totalPages;
                if (done) {
                    progress.setText("DONE");
                } else if (vol.totalPages > 0) {
                    progress.setText(Math.max(0, vol.page) + " / " + vol.totalPages);
                } else if (vol.page > 0) {
                    progress.setText("P. " + vol.page);
                } else {
                    progress.setText("UNREAD");
                }
                progress.setTextColor(done || vol.page > 0 ? 0xFF000000 : 0xFF444444);
            }
            row.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    MangaOpen.openMangaVolume(MangaDetailActivity.this, vol.file,
                            vol.page > 0 ? vol.page : 1);
                }
            });
            list.addView(row);
        }
    }
}
