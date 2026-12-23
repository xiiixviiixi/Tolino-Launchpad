package de.telekom.epub.ui.news;

import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Typeface;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.os.Bundle;
import android.util.Log;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.util.ArrayList;

/**
 * Article reader: launcher-style header (back, clock, light, Wi-Fi, battery and
 * text size icon), lead image, headline, date, key takeaways box and serif body
 * text. Tap the left or right edge to turn a page.
 */
public final class NewsReaderActivity extends Activity {
    private static final String TAG = "TOLINO_NEWS";
    static final String EXTRA_TITLE = "title";
    static final String EXTRA_LINK = "link";
    static final String EXTRA_SOURCE = "source";
    static final String EXTRA_CATEGORY = "category";
    static final String EXTRA_FEED_TITLE = "feedTitle";
    static final String EXTRA_DATE = "date";
    static final String EXTRA_IMAGE = "image";
    static final String EXTRA_BODY = "body";
    static final String EXTRA_TAKEAWAYS = "takeaways";

    private static final int READER_IMAGE_WIDTH = 720;
    private static final int REFRESH_EVERY_TURNS = 4;
    private static final float[] BODY_SIZES_SP = {16.5f, 19.5f, 22.5f};
    private static final float TAKEAWAY_SCALE = 16f / 19.5f;

    private View rootView;
    private ScrollView scroll;
    private ImageView fontButton;
    private ImageView wifiIcon;
    private ImageView batteryIcon;
    private BroadcastReceiver statusReceiver;
    private TextView headlineView;
    private TextView metaView;
    private TextView bodyView;
    private ImageView leadImage;
    private LinearLayout takeawaysBox;
    private LinearLayout takeawaysList;
    private final ArrayList<TextView> takeawayViews = new ArrayList<TextView>();

    private String link = "";
    private int fontIndex = 1;
    private int turns = 0;
    private float downX;
    private float downY;
    private boolean dragged;
    private int touchSlop;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        int layout = NewsUi.res(this, "activity_news_reader", "layout");
        if (layout == 0) {
            Log.e(TAG, "activity_news_reader layout missing");
            finish();
            return;
        }
        setContentView(layout);

        rootView = findViewById(NewsUi.id(this, "news_reader_root"));
        scroll = (ScrollView) findViewById(NewsUi.id(this, "news_reader_scroll"));
        fontButton = (ImageView) findViewById(NewsUi.id(this, "news_reader_font"));
        wifiIcon = (ImageView) findViewById(NewsUi.id(this, "news_reader_wifi"));
        batteryIcon = (ImageView) findViewById(NewsUi.id(this, "news_reader_battery"));
        headlineView = (TextView) findViewById(NewsUi.id(this, "news_reader_headline"));
        metaView = (TextView) findViewById(NewsUi.id(this, "news_reader_meta"));
        bodyView = (TextView) findViewById(NewsUi.id(this, "news_reader_body"));
        leadImage = (ImageView) findViewById(NewsUi.id(this, "news_reader_image"));
        takeawaysBox = (LinearLayout) findViewById(NewsUi.id(this, "news_reader_takeaways_box"));
        takeawaysList = (LinearLayout) findViewById(NewsUi.id(this, "news_reader_takeaways"));

        Intent intent = getIntent();
        String title = safe(intent.getStringExtra(EXTRA_TITLE));
        link = safe(intent.getStringExtra(EXTRA_LINK));
        String source = safe(intent.getStringExtra(EXTRA_SOURCE));
        String feedTitle = safe(intent.getStringExtra(EXTRA_FEED_TITLE));
        long date = intent.getLongExtra(EXTRA_DATE, 0L);
        String imageUrl = safe(intent.getStringExtra(EXTRA_IMAGE));
        String body = safe(intent.getStringExtra(EXTRA_BODY));
        ArrayList<String> takeaways = intent.getStringArrayListExtra(EXTRA_TAKEAWAYS);

        if (source.length() == 0) source = feedTitle;

        View back = findViewById(NewsUi.id(this, "news_reader_back"));
        if (back != null) {
            back.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    finish();
                }
            });
        }

        String shownSource = NewsUi.isKagiSource(source) ? "" : source;

        if (headlineView != null) headlineView.setText(title);

        if (metaView != null) {
            String dateText = NewsUi.absoluteDate(date);
            String meta;
            if (shownSource.length() > 0 && dateText.length() > 0) meta = shownSource + " · " + dateText;
            else if (shownSource.length() > 0) meta = shownSource;
            else meta = dateText;
            metaView.setText(meta);
            metaView.setVisibility(meta.length() > 0 ? View.VISIBLE : View.GONE);
        }

        if (takeawaysBox != null && takeawaysList != null) {
            takeawaysList.removeAllViews();
            takeawayViews.clear();
            if (takeaways != null && !takeaways.isEmpty()) {
                int count = Math.min(3, takeaways.size());
                for (int i = 0; i < count; i++) {
                    String text = safe(takeaways.get(i));
                    if (text.length() == 0) continue;
                    TextView line = new TextView(this);
                    line.setText((takeawaysList.getChildCount() + 1) + ". " + text);
                    line.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16f);
                    line.setTextColor(0xFF000000);
                    line.setTypeface(Typeface.DEFAULT);
                    line.setLineSpacing(0f, 1.25f);
                    line.setPadding(0, 0, 0, NewsUi.dp(this, 4f));
                    takeawaysList.addView(line);
                    takeawayViews.add(line);
                }
                takeawaysBox.setVisibility(
                        takeawaysList.getChildCount() > 0 ? View.VISIBLE : View.GONE);
            } else {
                takeawaysBox.setVisibility(View.GONE);
            }
        }

        if (leadImage != null) {
            if (leadImage instanceof RoundedImageView) {
                ((RoundedImageView) leadImage).setAspectRatio(16f, 9f);
            }
            if (imageUrl.length() > 0) {
                leadImage.setVisibility(View.VISIBLE);
                ImageLoader.load(this, imageUrl, READER_IMAGE_WIDTH, leadImage);
            } else {
                leadImage.setVisibility(View.GONE);
            }
        }

        if (bodyView != null) {
            bodyView.setTypeface(Typeface.SERIF);
            bodyView.setLineSpacing(0f, 1.45f);
            bodyView.setText(body);
        }

        fontIndex = FeedRepository.fontIndex(this);
        applyFontSize();

        if (fontButton != null) {
            fontButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    fontIndex = (fontIndex + 1) % BODY_SIZES_SP.length;
                    FeedRepository.setFontIndex(NewsReaderActivity.this, fontIndex);
                    applyFontSize();
                    Log.i(TAG, "font size index=" + fontIndex);
                }
            });
        }

        touchSlop = ViewConfiguration.get(this).getScaledTouchSlop();
        if (scroll != null) {
            scroll.setOnTouchListener(new View.OnTouchListener() {
                @Override
                public boolean onTouch(View v, MotionEvent event) {
                    int action = event.getActionMasked();
                    if (action == MotionEvent.ACTION_DOWN) {
                        downX = event.getX();
                        downY = event.getY();
                        dragged = false;
                    } else if (action == MotionEvent.ACTION_MOVE) {
                        if (Math.abs(event.getX() - downX) > touchSlop
                                || Math.abs(event.getY() - downY) > touchSlop) {
                            dragged = true;
                        }
                    } else if (action == MotionEvent.ACTION_UP) {
                        if (!dragged) {
                            int w = scroll.getWidth();
                            float x = event.getX();
                            int edge = NewsUi.dp(NewsReaderActivity.this, 64f);
                            if (w > 0 && x >= w - edge && x >= edge) {
                                turnReaderPage(1);
                            } else if (x <= edge) {
                                turnReaderPage(-1);
                            }
                        }
                    }
                    return false;
                }
            });
        }

        NewsUi.applyPureBlackText(rootView);

        Log.i(TAG, "reader open " + title);
    }

    private static String safe(String s) {
        return s == null ? "" : s.trim();
    }

    private void applyFontSize() {
        int idx = fontIndex;
        if (idx < 0 || idx >= BODY_SIZES_SP.length) idx = 1;
        float bodySp = BODY_SIZES_SP[idx];
        if (bodyView != null) bodyView.setTextSize(TypedValue.COMPLEX_UNIT_SP, bodySp);
        float takeawaySp = bodySp * TAKEAWAY_SCALE;
        for (int i = 0; i < takeawayViews.size(); i++) {
            takeawayViews.get(i).setTextSize(TypedValue.COMPLEX_UNIT_SP, takeawaySp);
        }
    }

    @Override
    protected void onResume() {
        super.onResume();
        applyLightButton();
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
        int res = NewsUi.res(this, name, "drawable");
        if (res != 0) view.setImageResource(res);
    }

    private void turnReaderPage(int direction) {
        if (scroll == null || scroll.getChildCount() == 0) return;
        int viewport = scroll.getHeight();
        int content = scroll.getChildAt(0).getHeight();
        int max = Math.max(0, content - viewport);
        int step = Math.max(1, viewport - NewsUi.dp(this, 24f));
        int current = scroll.getScrollY();
        int target = current + direction * step;
        if (target < 0) target = 0;
        if (target > max) target = max;
        if (target == current) return;
        scroll.scrollTo(0, target);
        turns++;
        if (turns >= REFRESH_EVERY_TURNS) {
            turns = 0;
            EinkRefresh.fullRefresh(rootView, false);
        }
        Log.i(TAG, "reader page y=" + target + "/" + max);
    }
}
