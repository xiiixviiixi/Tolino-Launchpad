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
import android.text.Html;
import android.text.Spannable;
import android.text.Spanned;
import android.text.style.StyleSpan;
import android.text.style.URLSpan;
import android.util.Log;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.Locale;

/**
 * Paginated News home feed: page 1 has 1 hero card + 2 compact cards, later pages
 * show 6 cards per page (2 rows x 3 cards). Category tabs, launcher-style header
 * with status icons, refresh, settings (manage feeds), swipe paging and a
 * library-style bottom page bar.
 */
public final class NewsFeedActivity extends Activity {
    private static final String TAG = "TOLINO_NEWS";
    private static final int FIRST_PAGE_SIZE = 3;
    private static final int GRID_PAGE_SIZE = 6;
    private static final int HERO_IMAGE_WIDTH = 700;
    private static final int THUMB_IMAGE_WIDTH = 160;
    private static final int GRID_IMAGE_WIDTH = 240;
    private static final int REFRESH_EVERY_TURNS = 4;

    private View rootView;
    private View contentArea;
    private View pageView;
    private LinearLayout gridPage;
    private View timelinePage;
    private LinearLayout timelineRows;
    private TextView statusView;
    private View prevButton;
    private View nextButton;
    private TextView pageLabel;
    private HorizontalScrollView pillsScroll;
    private LinearLayout pillsBox;
    private ImageView wifiIcon;
    private ImageView batteryIcon;
    private BroadcastReceiver statusReceiver;

    private String category = FeedRepository.CATEGORY_ALL;
    private final ArrayList<String> categories = new ArrayList<String>();
    private ArrayList<NewsItem> items = new ArrayList<NewsItem>();
    private int page = 0;
    private int[] timelineStartsCache;
    private int timelineCacheW;
    private int timelineCacheH;
    private int timelineCacheCount;
    private boolean timelinePendingLayout;
    private int loadGen = 0;
    private int turns = 0;
    private boolean loading = false;
    private float swipeDownX;
    private float swipeDownY;
    private boolean swipeInContent;
    private boolean swipeActive;

    private View heroCard;
    private ImageView heroImage;
    private TextView heroPlaceholder;
    private TextView heroSource;
    private TextView heroTime;
    private TextView heroPill;
    private TextView heroHeadline;
    private TextView heroTake1;
    private TextView heroTake2;

    private View compact1Card;
    private ImageView compact1Image;
    private TextView compact1Placeholder;
    private TextView compact1Meta;
    private TextView compact1Headline;
    private TextView compact1Summary;

    private View compact2Card;
    private ImageView compact2Image;
    private TextView compact2Placeholder;
    private TextView compact2Meta;
    private TextView compact2Headline;
    private TextView compact2Summary;

    private View compact3Card;
    private ImageView compact3Image;
    private TextView compact3Placeholder;
    private TextView compact3Meta;
    private TextView compact3Headline;
    private TextView compact3Summary;

    private final ArrayList<GridCard> gridCards = new ArrayList<GridCard>();

    private static final class GridCard {
        View card;
        ImageView image;
        TextView placeholder;
        TextView meta;
        TextView headline;
        TextView summary;
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        int layout = NewsUi.res(this, "activity_news_feed", "layout");
        if (layout == 0) {
            Log.e(TAG, "activity_news_feed layout missing");
            finish();
            return;
        }
        setContentView(layout);

        rootView = findViewById(NewsUi.id(this, "news_feed_root"));
        contentArea = findViewById(NewsUi.id(this, "news_content"));
        pageView = findViewById(NewsUi.id(this, "news_page"));
        gridPage = (LinearLayout) findViewById(NewsUi.id(this, "news_grid_page"));
        timelinePage = findViewById(NewsUi.id(this, "news_timeline_page"));
        timelineRows = (LinearLayout) findViewById(NewsUi.id(this, "news_timeline_rows"));
        if (timelineRows != null) {
            timelineRows.addOnLayoutChangeListener(new View.OnLayoutChangeListener() {
                @Override
                public void onLayoutChange(View v, int left, int top, int right, int bottom,
                        int oldLeft, int oldTop, int oldRight, int oldBottom) {
                    if (timelinePendingLayout && isTimeline() && !items.isEmpty()
                            && right - left > 0 && bottom - top > 0) {
                        timelinePendingLayout = false;
                        timelineRows.post(new Runnable() {
                            @Override
                            public void run() {
                                if (isTimeline() && !items.isEmpty()) {
                                    renderTimeline();
                                    updatePager();
                                }
                            }
                        });
                    }
                }
            });
        }
        statusView = (TextView) findViewById(NewsUi.id(this, "news_status"));
        prevButton = findViewById(NewsUi.id(this, "news_prev"));
        nextButton = findViewById(NewsUi.id(this, "news_next"));
        pageLabel = (TextView) findViewById(NewsUi.id(this, "news_page_label"));
        pillsScroll = (HorizontalScrollView) findViewById(NewsUi.id(this, "news_pills_scroll"));
        pillsBox = (LinearLayout) findViewById(NewsUi.id(this, "news_pills"));

        heroCard = findViewById(NewsUi.id(this, "news_hero_card"));
        heroImage = (ImageView) findViewById(NewsUi.id(this, "news_hero_image"));
        heroPlaceholder = (TextView) findViewById(NewsUi.id(this, "news_hero_placeholder"));
        heroSource = (TextView) findViewById(NewsUi.id(this, "news_hero_source"));
        heroTime = (TextView) findViewById(NewsUi.id(this, "news_hero_time"));
        heroPill = (TextView) findViewById(NewsUi.id(this, "news_hero_pill"));
        heroHeadline = (TextView) findViewById(NewsUi.id(this, "news_hero_headline"));
        heroTake1 = (TextView) findViewById(NewsUi.id(this, "news_hero_take1"));
        heroTake2 = (TextView) findViewById(NewsUi.id(this, "news_hero_take2"));

        compact1Card = findViewById(NewsUi.id(this, "news_compact1_card"));
        compact1Image = (ImageView) findViewById(NewsUi.id(this, "news_compact1_image"));
        compact1Placeholder = (TextView) findViewById(NewsUi.id(this, "news_compact1_placeholder"));
        compact1Meta = (TextView) findViewById(NewsUi.id(this, "news_compact1_meta"));
        compact1Headline = (TextView) findViewById(NewsUi.id(this, "news_compact1_headline"));
        compact1Summary = (TextView) findViewById(NewsUi.id(this, "news_compact1_summary"));

        compact2Card = findViewById(NewsUi.id(this, "news_compact2_card"));
        compact2Image = (ImageView) findViewById(NewsUi.id(this, "news_compact2_image"));
        compact2Placeholder = (TextView) findViewById(NewsUi.id(this, "news_compact2_placeholder"));
        compact2Meta = (TextView) findViewById(NewsUi.id(this, "news_compact2_meta"));
        compact2Headline = (TextView) findViewById(NewsUi.id(this, "news_compact2_headline"));
        compact2Summary = (TextView) findViewById(NewsUi.id(this, "news_compact2_summary"));

        compact3Card = findViewById(NewsUi.id(this, "news_compact3_card"));
        compact3Image = (ImageView) findViewById(NewsUi.id(this, "news_compact3_image"));
        compact3Placeholder = (TextView) findViewById(NewsUi.id(this, "news_compact3_placeholder"));
        compact3Meta = (TextView) findViewById(NewsUi.id(this, "news_compact3_meta"));
        compact3Headline = (TextView) findViewById(NewsUi.id(this, "news_compact3_headline"));
        compact3Summary = (TextView) findViewById(NewsUi.id(this, "news_compact3_summary"));

        buildGrid();

        wifiIcon = (ImageView) findViewById(NewsUi.id(this, "news_wifi"));
        batteryIcon = (ImageView) findViewById(NewsUi.id(this, "news_battery"));

        View back = findViewById(NewsUi.id(this, "news_back"));
        if (back != null) {
            back.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    finish();
                }
            });
        }
        View refresh = findViewById(NewsUi.id(this, "news_refresh"));
        if (refresh != null) {
            refresh.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    Log.i(TAG, "refresh");
                    startLoad();
                }
            });
        }
        View settings = findViewById(NewsUi.id(this, "news_settings"));
        if (settings != null) {
            settings.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    openSettings();
                }
            });
        }
        if (prevButton != null) {
            prevButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    turnPage(-1);
                }
            });
        }
        if (nextButton != null) {
            nextButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    turnPage(1);
                }
            });
        }
        if (heroCard != null) {
            heroCard.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (page == 0 && items.size() > 0) openReader(items.get(0));
                }
            });
        }
        if (compact1Card != null) {
            compact1Card.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    openCompact(0);
                }
            });
        }
        if (compact2Card != null) {
            compact2Card.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    openCompact(1);
                }
            });
        }
        if (compact3Card != null) {
            compact3Card.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    openCompact(2);
                }
            });
        }

        categories.clear();
        categories.addAll(FeedRepository.categories(this));
        rebuildPills();
        startLoad();
    }

    private void rebuildPills() {
        if (pillsBox == null) return;
        pillsBox.removeAllViews();
        ArrayList<String> labels = new ArrayList<String>();
        labels.add(FeedRepository.CATEGORY_ALL);
        labels.addAll(categories);
        boolean found = FeedRepository.CATEGORY_ALL.equals(category);
        for (String c : categories) {
            if (c.equalsIgnoreCase(category)) found = true;
        }
        if (!found) category = FeedRepository.CATEGORY_ALL;
        for (final String label : labels) {
            pillsBox.addView(makePill(label));
        }
        // Only the outer 20dp padding remains after the last category (no extra gap).
        int count = pillsBox.getChildCount();
        if (count > 0) {
            View last = pillsBox.getChildAt(count - 1);
            ViewGroup.LayoutParams lp = last.getLayoutParams();
            if (lp instanceof ViewGroup.MarginLayoutParams) {
                ((ViewGroup.MarginLayoutParams) lp).rightMargin = 0;
                last.setLayoutParams(lp);
            }
        }
        updatePillSelection();
    }

    private TextView makePill(final String label) {
        TextView pill = new TextView(this);
        pill.setText(label.toUpperCase(Locale.US));
        pill.setTag(label);
        // Same size and look as the library page tabs (TITLES / AUTHORS / COLLECTIONS).
        pill.setTextSize(TypedValue.COMPLEX_UNIT_SP, 17f);
        pill.setTypeface(Typeface.DEFAULT);
        pill.setGravity(Gravity.CENTER);
        pill.setPadding(NewsUi.dp(this, 14f), NewsUi.dp(this, 6f),
                NewsUi.dp(this, 14f), NewsUi.dp(this, 6f));
        pill.setClickable(true);
        pill.setFocusable(true);
        int bg = NewsUi.res(this, "news_pill_bg", "drawable");
        if (bg != 0) pill.setBackgroundResource(bg);
        int color = NewsUi.res(this, "news_pill_text", "color");
        if (color != 0) pill.setTextColor(getResources().getColorStateList(color));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.rightMargin = NewsUi.dp(this, 8f);
        pill.setLayoutParams(lp);
        pill.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (label.equals(category)) return;
                category = label;
                page = 0;
                updatePillSelection();
                scrollPillIntoView(v);
                Log.i(TAG, "category " + category);
                startLoad();
            }
        });
        return pill;
    }

    private void updatePillSelection() {
        if (pillsBox == null) return;
        for (int i = 0; i < pillsBox.getChildCount(); i++) {
            View child = pillsBox.getChildAt(i);
            Object tag = child.getTag();
            boolean selected = tag instanceof String && ((String) tag).equals(category);
            child.setSelected(selected);
        }
    }

    private void scrollPillIntoView(View pill) {
        if (pillsScroll == null || pill == null) return;
        int x = Math.max(0, pill.getLeft() - NewsUi.dp(this, 20f));
        pillsScroll.scrollTo(x, 0);
    }

    private void openSettings() {
        FeedSettingsDialog dialog = new FeedSettingsDialog(this, new FeedSettingsDialog.Listener() {
            @Override
            public void onFeedsChanged() {
                categories.clear();
                categories.addAll(FeedRepository.categories(NewsFeedActivity.this));
                rebuildPills();
                startLoad();
            }
        });
        dialog.show();
    }

    private void startLoad() {
        final int gen = ++loadGen;
        loading = true;
        items = new ArrayList<NewsItem>();
        timelineStartsCache = null;
        timelinePendingLayout = false;
        page = 0;
        if (pageView != null) pageView.setVisibility(View.GONE);
        if (gridPage != null) gridPage.setVisibility(View.GONE);
        if (timelinePage != null) timelinePage.setVisibility(View.GONE);
        showStatus("Loading news...");
        updatePager();
        Log.i(TAG, "startLoad " + category + " gen=" + gen);
        FeedRepository.load(this, category, new FeedRepository.LoadCallback() {
            @Override
            public void onResult(ArrayList<NewsItem> result, String error) {
                if (gen != loadGen) return;
                loading = false;
                items = result != null ? result : new ArrayList<NewsItem>();
                timelineStartsCache = null;
                timelinePendingLayout = false;
                page = 0;
                if (items.isEmpty()) {
                    if (pageView != null) pageView.setVisibility(View.GONE);
                    if (gridPage != null) gridPage.setVisibility(View.GONE);
                    if (timelinePage != null) timelinePage.setVisibility(View.GONE);
                    showStatus(error != null ? error : "No articles found.");
                } else {
                    if (statusView != null) statusView.setVisibility(View.GONE);
                    boolean timeline = isTimeline();
                    if (pageView != null) pageView.setVisibility(timeline ? View.GONE : View.VISIBLE);
                    if (timelinePage != null) timelinePage.setVisibility(timeline ? View.VISIBLE : View.GONE);
                    renderPage();
                }
                updatePager();
            }
        });
    }

    private void showStatus(String text) {
        if (statusView == null) return;
        statusView.setText(text);
        statusView.setVisibility(View.VISIBLE);
    }

    private boolean isTimeline() {
        return FeedRepository.CATEGORY_TODAY.equalsIgnoreCase(
                FeedRepository.normalizeCategory(category));
    }

    private int pageCount() {
        int n = items.size();
        if (n <= 0) return 0;
        if (isTimeline()) {
            int[] starts = timelineStarts();
            return starts.length > 0 ? starts.length : 1;
        }
        if (n <= FIRST_PAGE_SIZE) return 1;
        return 1 + (n - FIRST_PAGE_SIZE + GRID_PAGE_SIZE - 1) / GRID_PAGE_SIZE;
    }

    private void updatePager() {
        int total = pageCount();
        if (pageLabel != null) {
            if (total <= 0) pageLabel.setText("0 of 0");
            else pageLabel.setText((page + 1) + " of " + total);
        }
        if (prevButton != null) prevButton.setEnabled(!loading && page > 0);
        if (nextButton != null) nextButton.setEnabled(!loading && total > 0 && page < total - 1);
    }

    private void turnPage(int delta) {
        if (loading) return;
        int total = pageCount();
        if (total <= 1) return;
        int next = page + delta;
        if (next < 0 || next >= total) return;
        page = next;
        renderPage();
        updatePager();
        turns++;
        if (turns >= REFRESH_EVERY_TURNS) {
            turns = 0;
            EinkRefresh.fullRefresh(rootView, false);
        }
        Log.i(TAG, "page " + (page + 1) + "/" + total);
    }

    private void renderPage() {
        if (items.isEmpty()) return;
        if (isTimeline()) {
            if (pageView != null) pageView.setVisibility(View.GONE);
            if (gridPage != null) gridPage.setVisibility(View.GONE);
            renderTimeline();
            return;
        }
        if (page == 0) {
            if (gridPage != null) gridPage.setVisibility(View.GONE);
            if (pageView != null) pageView.setVisibility(View.VISIBLE);
            bindHero(items.get(0));
            NewsItem c1 = items.size() > 1 ? items.get(1) : null;
            NewsItem c2 = items.size() > 2 ? items.get(2) : null;
            bindCompact(compact1Card, compact1Image, compact1Placeholder, compact1Meta,
                    compact1Headline, compact1Summary, c1);
            bindCompact(compact2Card, compact2Image, compact2Placeholder, compact2Meta,
                    compact2Headline, compact2Summary, c2);
            bindCompact(compact3Card, compact3Image, compact3Placeholder, compact3Meta,
                    compact3Headline, compact3Summary, null);
        } else {
            // Later pages: 2 rows x 3 cards, 6 news per page.
            if (pageView != null) pageView.setVisibility(View.GONE);
            if (gridPage != null) gridPage.setVisibility(View.VISIBLE);
            int base = FIRST_PAGE_SIZE + (page - 1) * GRID_PAGE_SIZE;
            for (int i = 0; i < gridCards.size(); i++) {
                NewsItem it = (base + i < items.size()) ? items.get(base + i) : null;
                bindGrid(gridCards.get(i), it);
            }
        }
        if (rootView != null) rootView.invalidate();
    }

    private void buildGrid() {
        if (gridPage == null) return;
        gridPage.removeAllViews();
        gridCards.clear();
        int cardLayout = NewsUi.res(this, "news_grid_card", "layout");
        if (cardLayout == 0) {
            Log.e(TAG, "news_grid_card layout missing");
            return;
        }
        LayoutInflater inflater = LayoutInflater.from(this);
        int gap = NewsUi.dp(this, 8f);
        for (int row = 0; row < 2; row++) {
            LinearLayout rowView = new LinearLayout(this);
            rowView.setOrientation(LinearLayout.HORIZONTAL);
            LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
            if (row > 0) rlp.topMargin = gap;
            rowView.setLayoutParams(rlp);
            for (int col = 0; col < 3; col++) {
                View card = inflater.inflate(cardLayout, rowView, false);
                LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(0,
                        ViewGroup.LayoutParams.MATCH_PARENT, 1f);
                if (col > 0) clp.leftMargin = gap;
                card.setLayoutParams(clp);
                GridCard gc = new GridCard();
                gc.card = card;
                gc.image = (ImageView) card.findViewById(NewsUi.id(this, "news_grid_image"));
                gc.placeholder = (TextView) card.findViewById(
                        NewsUi.id(this, "news_grid_placeholder"));
                gc.meta = (TextView) card.findViewById(NewsUi.id(this, "news_grid_meta"));
                gc.headline = (TextView) card.findViewById(
                        NewsUi.id(this, "news_grid_headline"));
                gc.summary = (TextView) card.findViewById(NewsUi.id(this, "news_grid_summary"));
                final int slot = row * 3 + col;
                card.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        openGrid(slot);
                    }
                });
                gridCards.add(gc);
                rowView.addView(card);
            }
            gridPage.addView(rowView);
        }
    }

    private void bindGrid(GridCard gc, NewsItem item) {
        if (gc == null || gc.card == null) return;
        if (item == null) {
            gc.card.setVisibility(View.GONE);
            return;
        }
        gc.card.setVisibility(View.VISIBLE);
        if (gc.meta != null) {
            String m = metaText(item);
            gc.meta.setText(m);
            gc.meta.setVisibility(m.length() > 0 ? View.VISIBLE : View.GONE);
        }
        if (gc.headline != null) gc.headline.setText(item.title);
        if (gc.summary != null) {
            String s = summaryText(item);
            gc.summary.setText(s);
            gc.summary.setVisibility(s.length() > 0 ? View.VISIBLE : View.GONE);
        }
        boolean hasImage = item.imageUrl != null && item.imageUrl.length() > 0;
        if (gc.image != null) {
            if (hasImage) {
                gc.image.setVisibility(View.VISIBLE);
                ImageLoader.load(this, item.imageUrl, GRID_IMAGE_WIDTH, gc.image);
            } else {
                gc.image.setVisibility(View.GONE);
            }
        }
        if (gc.placeholder != null) {
            if (hasImage) {
                gc.placeholder.setVisibility(View.GONE);
            } else {
                gc.placeholder.setText(categoryLabel(item));
                gc.placeholder.setVisibility(View.VISIBLE);
            }
        }
    }

    private void openGrid(int slot) {
        if (page <= 0) return;
        int base = FIRST_PAGE_SIZE + (page - 1) * GRID_PAGE_SIZE;
        int idx = base + slot;
        if (idx < items.size()) openReader(items.get(idx));
    }

    private void openCompact(int slot) {
        if (page != 0 || slot > 1) return;
        int idx = 1 + slot;
        if (idx < items.size()) openReader(items.get(idx));
    }

    private int[] timelineStarts() {
        int n = items.size();
        if (n <= 0 || timelineRows == null) return new int[0];
        int w = timelineRows.getWidth();
        int h = timelineRows.getHeight();
        if (w <= 0 || h <= 0) return new int[0];
        if (timelineStartsCache != null && timelineCacheW == w
                && timelineCacheH == h && timelineCacheCount == n) {
            return timelineStartsCache;
        }
        timelineStartsCache = computeTimelinePageStarts(w, h);
        timelineCacheW = w;
        timelineCacheH = h;
        timelineCacheCount = n;
        return timelineStartsCache;
    }

    /** Splits the timeline into pages with as many full rows as fit in the available height. */
    private int[] computeTimelinePageStarts(int width, int height) {
        int n = items.size();
        int dividerH = NewsUi.dp(this, 2f) + NewsUi.dp(this, 10f);
        int widthSpec = View.MeasureSpec.makeMeasureSpec(width, View.MeasureSpec.EXACTLY);
        int heightSpec = View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED);
        int[] tmp = new int[n];
        int pages = 0;
        int i = 0;
        while (i < n) {
            tmp[pages++] = i;
            int used = 0;
            int count = 0;
            while (i < n) {
                View row = timelineRow(items.get(i));
                row.measure(widthSpec, heightSpec);
                int rh = row.getMeasuredHeight();
                int extra = (count == 0 ? 0 : dividerH) + rh;
                if (count > 0 && used + extra > height) break;
                used += extra;
                count++;
                i++;
            }
        }
        int[] starts = new int[pages];
        System.arraycopy(tmp, 0, starts, 0, pages);
        return starts;
    }

    private void renderTimeline() {
        if (timelineRows == null) return;
        int n = items.size();
        if (n == 0) return;
        int w = timelineRows.getWidth();
        int h = timelineRows.getHeight();
        if (w <= 0 || h <= 0) {
            timelineRows.removeAllViews();
            timelinePendingLayout = true;
            timelineRows.post(new Runnable() {
                @Override
                public void run() {
                    if (timelinePendingLayout && isTimeline() && !items.isEmpty()
                            && timelineRows.getWidth() > 0 && timelineRows.getHeight() > 0) {
                        timelinePendingLayout = false;
                        renderTimeline();
                        updatePager();
                    }
                }
            });
            return;
        }
        int[] starts = timelineStarts();
        if (starts.length == 0) return;
        if (page >= starts.length) page = starts.length - 1;
        if (page < 0) page = 0;
        timelineRows.removeAllViews();
        int start = starts[page];
        int end = page + 1 < starts.length ? starts[page + 1] : n;
        for (int i = start; i < end; i++) {
            timelineRows.addView(timelineRow(items.get(i)));
            if (i + 1 < end) {
                View divider = new TimelineDivider(this);
                LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, NewsUi.dp(this, 2f));
                dlp.bottomMargin = NewsUi.dp(this, 10f);
                divider.setLayoutParams(dlp);
                timelineRows.addView(divider);
            }
        }
        timelineRows.requestLayout();
    }

    private View timelineRow(NewsItem item) {
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setBaselineAligned(false);
        row.setLayoutParams(new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        final TimelineRail rail = new TimelineRail(this);
        row.addView(rail, new LinearLayout.LayoutParams(NewsUi.dp(this, 38f), 0));

        String year = timelineYear(item.title);
        TextView yearView = new TextView(this);
        yearView.setText(year);
        yearView.setTextSize(TypedValue.COMPLEX_UNIT_SP, 23f);
        yearView.setTypeface(Typeface.DEFAULT_BOLD);
        yearView.setTextColor(0xFF000000);
        yearView.setPadding(0, 0, 0, NewsUi.dp(this, 6f));
        row.addView(yearView, new LinearLayout.LayoutParams(
                NewsUi.dp(this, 70f), ViewGroup.LayoutParams.WRAP_CONTENT));

        TextView desc = new TextView(this);
        desc.setText(timelineText(item));
        desc.setTextSize(TypedValue.COMPLEX_UNIT_SP, 17f);
        desc.setTextColor(0xFF000000);
        desc.setLinkTextColor(0xFF000000);
        desc.setLineSpacing(0f, 1.25f);
        desc.setPadding(0, 0, 0, NewsUi.dp(this, 6f));
        row.addView(desc, new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        final View rowView = row;
        row.post(new Runnable() {
            @Override
            public void run() {
                int h = rowView.getHeight();
                ViewGroup.LayoutParams lp = rail.getLayoutParams();
                if (h > 0 && lp != null && lp.height != h) {
                    lp.height = h;
                    rail.setLayoutParams(lp);
                }
            }
        });
        return row;
    }

    private static String timelineYear(String title) {
        if (title == null) return "";
        int colon = title.indexOf(':');
        if (colon > 0) return title.substring(0, colon).trim();
        return "";
    }

    private CharSequence timelineText(NewsItem item) {
        String html = item.html == null ? "" : item.html;
        try {
            html = html.replaceAll("(?is)<img[^>]*>", "");
        } catch (Throwable ignored) {}
        CharSequence text;
        if (html.trim().length() > 0) {
            try {
                text = Html.fromHtml(html);
            } catch (Throwable t) {
                text = item.body;
            }
        } else if (item.body != null && item.body.length() > 0) {
            text = item.body;
        } else {
            int colon = item.title == null ? -1 : item.title.indexOf(':');
            text = colon > 0 ? item.title.substring(colon + 1).trim() : item.title;
        }
        if (text instanceof Spannable) {
            Spannable sp = (Spannable) text;
            URLSpan[] links = sp.getSpans(0, sp.length(), URLSpan.class);
            if (links != null) {
                for (URLSpan link : links) {
                    int start = sp.getSpanStart(link);
                    int end = sp.getSpanEnd(link);
                    sp.removeSpan(link);
                    if (start >= 0 && end > start) {
                        sp.setSpan(new StyleSpan(Typeface.BOLD), start, end,
                                Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                    }
                }
            }
        }
        return text == null ? "" : text;
    }

    private void bindHero(NewsItem item) {
        if (heroCard == null || item == null) return;
        if (heroSource != null) {
            String src = item.source == null ? "" : item.source.trim();
            if (src.length() == 0 || NewsUi.isKagiSource(src)) {
                heroSource.setText("");
                heroSource.setVisibility(View.GONE);
            } else {
                heroSource.setText(src);
                heroSource.setVisibility(View.VISIBLE);
            }
        }
        if (heroTime != null) {
            String time = NewsUi.relativeTime(item.pubDate);
            heroTime.setText(time);
            heroTime.setVisibility(time.length() > 0 ? View.VISIBLE : View.GONE);
        }
        if (heroPill != null) {
            String cat = item.category == null ? "" : item.category.trim();
            heroPill.setText(cat.toUpperCase(Locale.US));
            heroPill.setVisibility(cat.length() > 0 ? View.VISIBLE : View.GONE);
        }
        if (heroHeadline != null) heroHeadline.setText(item.title);

        String t1 = item.takeaways.size() > 0 ? item.takeaways.get(0) : "";
        String t2 = item.takeaways.size() > 1 ? item.takeaways.get(1) : "";
        if (heroTake1 != null) {
            heroTake1.setText(t1.length() > 0 ? "• " + t1 : "");
            heroTake1.setVisibility(t1.length() > 0 ? View.VISIBLE : View.GONE);
        }
        if (heroTake2 != null) {
            heroTake2.setText(t2.length() > 0 ? "• " + t2 : "");
            heroTake2.setVisibility(t2.length() > 0 ? View.VISIBLE : View.GONE);
        }

        boolean hasImage = item.imageUrl != null && item.imageUrl.length() > 0;
        if (heroImage != null) {
            if (hasImage) {
                heroImage.setVisibility(View.VISIBLE);
                ImageLoader.load(this, item.imageUrl, HERO_IMAGE_WIDTH, heroImage);
            } else {
                heroImage.setVisibility(View.GONE);
            }
        }
        if (heroPlaceholder != null) {
            if (hasImage) {
                heroPlaceholder.setVisibility(View.GONE);
            } else {
                heroPlaceholder.setText(categoryLabel(item));
                heroPlaceholder.setVisibility(View.VISIBLE);
            }
        }
    }

    private static String categoryLabel(NewsItem item) {
        String cat = item.category == null ? "" : item.category.trim();
        if (cat.length() == 0) cat = item.source == null ? "" : item.source.trim();
        if (cat.length() == 0) cat = "NEWS";
        return cat.toUpperCase(Locale.US);
    }

    private static String metaText(NewsItem item) {
        String time = NewsUi.relativeTime(item.pubDate);
        String src = item.source == null ? "" : item.source.trim();
        if (NewsUi.isKagiSource(src)) src = "";
        if (src.length() > 0 && time.length() > 0) return src + " · " + time;
        return src.length() > 0 ? src : time;
    }

    private static String summaryText(NewsItem item) {
        if (item == null) return "";
        if (item.takeaways != null && item.takeaways.size() > 0) {
            String t = item.takeaways.get(0);
            if (t != null && t.trim().length() > 0) return "• " + t.trim();
        }
        String b = item.body == null ? "" : item.body.trim();
        if (b.length() == 0) return "";
        if (b.length() > 140) {
            int cut = b.lastIndexOf(' ', 140);
            if (cut < 80) cut = 140;
            b = b.substring(0, cut).trim() + "…";
        }
        return b;
    }

    private void bindCompact(View card, ImageView image, TextView placeholder, TextView meta,
            TextView headline, TextView summary, NewsItem item) {
        if (card == null) return;
        if (item == null) {
            card.setVisibility(View.GONE);
            return;
        }
        card.setVisibility(View.VISIBLE);
        if (meta != null) {
            String m = metaText(item);
            meta.setText(m);
            meta.setVisibility(m.length() > 0 ? View.VISIBLE : View.GONE);
        }
        if (headline != null) headline.setText(item.title);
        if (summary != null) {
            String s = summaryText(item);
            summary.setText(s);
            summary.setVisibility(s.length() > 0 ? View.VISIBLE : View.GONE);
        }
        boolean hasImage = item.imageUrl != null && item.imageUrl.length() > 0;
        if (image != null) {
            if (hasImage) {
                image.setVisibility(View.VISIBLE);
                ImageLoader.load(this, item.imageUrl, THUMB_IMAGE_WIDTH, image);
            } else {
                image.setVisibility(View.GONE);
            }
        }
        if (placeholder != null) {
            if (hasImage) {
                placeholder.setVisibility(View.GONE);
            } else {
                placeholder.setText(categoryLabel(item));
                placeholder.setVisibility(View.VISIBLE);
            }
        }
    }

    private void openReader(NewsItem item) {
        if (item == null) return;
        Intent i = new Intent(this, NewsReaderActivity.class);
        i.putExtra(NewsReaderActivity.EXTRA_TITLE, item.title);
        i.putExtra(NewsReaderActivity.EXTRA_LINK, item.link);
        i.putExtra(NewsReaderActivity.EXTRA_SOURCE, item.source);
        i.putExtra(NewsReaderActivity.EXTRA_CATEGORY, item.category);
        i.putExtra(NewsReaderActivity.EXTRA_FEED_TITLE, item.feedTitle);
        i.putExtra(NewsReaderActivity.EXTRA_DATE, item.pubDate);
        i.putExtra(NewsReaderActivity.EXTRA_IMAGE, item.imageUrl);
        i.putExtra(NewsReaderActivity.EXTRA_BODY, item.body);
        i.putStringArrayListExtra(NewsReaderActivity.EXTRA_TAKEAWAYS, item.takeaways);
        Log.i(TAG, "open reader " + item.link);
        startActivity(i);
    }

    @Override
    public boolean dispatchTouchEvent(MotionEvent ev) {
        int action = ev.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            swipeDownX = ev.getX();
            swipeDownY = ev.getY();
            swipeInContent = isTouchInContent(ev.getRawX(), ev.getRawY());
            swipeActive = false;
        } else if (swipeInContent) {
            float dx = ev.getX() - swipeDownX;
            float dy = ev.getY() - swipeDownY;
            if (!swipeActive && action == MotionEvent.ACTION_MOVE) {
                int slop = NewsUi.dp(this, 12f);
                if (Math.abs(dx) > slop && Math.abs(dx) > Math.abs(dy) * 1.5f) {
                    swipeActive = true;
                    MotionEvent cancel = MotionEvent.obtain(ev.getDownTime(), ev.getEventTime(),
                            MotionEvent.ACTION_CANCEL, ev.getX(), ev.getY(), ev.getMetaState());
                    super.dispatchTouchEvent(cancel);
                    cancel.recycle();
                    return true;
                }
            }
            if (swipeActive) {
                if (action == MotionEvent.ACTION_UP) {
                    if (Math.abs(dx) > NewsUi.dp(this, 60f)) {
                        turnPage(dx < 0 ? 1 : -1);
                    }
                    swipeActive = false;
                    swipeInContent = false;
                } else if (action == MotionEvent.ACTION_CANCEL) {
                    swipeActive = false;
                    swipeInContent = false;
                }
                return true;
            }
        }
        return super.dispatchTouchEvent(ev);
    }

    private boolean isTouchInContent(float rawX, float rawY) {
        if (contentArea == null || contentArea.getVisibility() != View.VISIBLE) return false;
        int[] loc = new int[2];
        contentArea.getLocationOnScreen(loc);
        return rawX >= loc[0] && rawX <= loc[0] + contentArea.getWidth()
                && rawY >= loc[1] && rawY <= loc[1] + contentArea.getHeight();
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

    @Override
    protected void onDestroy() {
        super.onDestroy();
    }
}
