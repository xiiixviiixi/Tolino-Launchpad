package de.telekom.epub.ui.activities;

import android.content.Context;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/** Two-column card grid for the Apps page: 8 apps per page with a title header. */
public final class AppsCardView {
    private static final int APPS_PER_PAGE = 8;
    private static final int COLUMNS = 2;
    private static final int CARD_MIN_HEIGHT_DP = 130;

    private AppsCardView() {}

    private static final class AppEntry {
        CharSequence label;
        String subtitle;
        Drawable icon;
        Intent intent;
    }

    private static final class PagesView extends LinearLayout {
        private final int touchSlop;
        private float downX;
        private float downY;
        private boolean dragged;
        Runnable onNext;
        Runnable onPrev;

        PagesView(Context context) {
            super(context);
            setOrientation(VERTICAL);
            touchSlop = ViewConfiguration.get(context).getScaledTouchSlop();
        }

        @Override
        public boolean dispatchTouchEvent(MotionEvent ev) {
            int action = ev.getActionMasked();
            if (action == MotionEvent.ACTION_DOWN) {
                downX = ev.getX();
                downY = ev.getY();
                dragged = false;
            } else if (action == MotionEvent.ACTION_MOVE) {
                float dx = ev.getX() - downX;
                float dy = ev.getY() - downY;
                if (Math.abs(dx) > touchSlop && Math.abs(dx) > Math.abs(dy)) {
                    dragged = true;
                }
            } else if (action == MotionEvent.ACTION_UP) {
                if (dragged) {
                    dragged = false;
                    float dx = ev.getX() - downX;
                    Runnable actionToRun = null;
                    if (dx < 0f && onNext != null) actionToRun = onNext;
                    else if (dx > 0f && onPrev != null) actionToRun = onPrev;
                    MotionEvent cancel = MotionEvent.obtain(ev);
                    cancel.setAction(MotionEvent.ACTION_CANCEL);
                    super.dispatchTouchEvent(cancel);
                    cancel.recycle();
                    if (actionToRun != null) {
                        actionToRun.run();
                        return true;
                    }
                }
            }
            return super.dispatchTouchEvent(ev);
        }
    }

    private static final class PageState {
        final Context context;
        final ArrayList<AppEntry> apps = new ArrayList<AppEntry>();
        final LinearLayout grid;
        final TextView pagePill;
        int page = 0;

        PageState(Context context, LinearLayout grid, TextView pagePill) {
            this.context = context;
            this.grid = grid;
            this.pagePill = pagePill;
        }

        int pageCount() {
            return Math.max(1, (apps.size() + APPS_PER_PAGE - 1) / APPS_PER_PAGE);
        }

        void goPrev() {
            if (page > 0) {
                page--;
                showPage();
            }
        }

        void goNext() {
            if (page < pageCount() - 1) {
                page++;
                showPage();
            }
        }

        void showPage() {
            int total = pageCount();
            if (page >= total) page = total - 1;
            if (page < 0) page = 0;
            if (pagePill != null) {
                pagePill.setText("PAGE " + (page + 1) + " / " + total);
            }
            grid.removeAllViews();
            int start = page * APPS_PER_PAGE;
            int end = Math.min(apps.size(), start + APPS_PER_PAGE);
            int index = start;
            while (index < end) {
                LinearLayout row = new LinearLayout(context);
                row.setOrientation(LinearLayout.HORIZONTAL);
                row.setWeightSum(COLUMNS);
                LinearLayout.LayoutParams rowLp = new LinearLayout.LayoutParams(
                        LinearLayout.LayoutParams.MATCH_PARENT,
                        LinearLayout.LayoutParams.WRAP_CONTENT);
                rowLp.bottomMargin = dp(context, 8f);
                row.setLayoutParams(rowLp);
                for (int col = 0; col < COLUMNS; col++) {
                    View cell;
                    if (index < end) {
                        cell = card(context, apps.get(index));
                        index++;
                    } else {
                        cell = new View(context);
                    }
                    LinearLayout.LayoutParams cellLp = new LinearLayout.LayoutParams(
                            0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f);
                    cellLp.leftMargin = dp(context, 4f);
                    cellLp.rightMargin = dp(context, 4f);
                    cell.setLayoutParams(cellLp);
                    row.addView(cell);
                }
                grid.addView(row);
            }
        }
    }

    public static View build(Context context) {
        final PagesView root = new PagesView(context);
        root.setBackgroundColor(0xFFFFFFFF);
        int side = dp(context, 16f);
        root.setPadding(side, dp(context, 8f), side, dp(context, 4f));

        LinearLayout header = new LinearLayout(context);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(android.view.Gravity.CENTER_VERTICAL);
        LinearLayout.LayoutParams headerLp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT);
        headerLp.bottomMargin = dp(context, 12f);
        header.setLayoutParams(headerLp);

        LinearLayout titles = new LinearLayout(context);
        titles.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams titlesLp = new LinearLayout.LayoutParams(
                0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f);
        titles.setLayoutParams(titlesLp);

        TextView title = new TextView(context);
        title.setText("Apps");
        title.setTextSize(TypedValue.COMPLEX_UNIT_SP, 26f);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        title.setTextColor(0xFF000000);
        title.getPaint().setAntiAlias(false);
        titles.addView(title, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                LinearLayout.LayoutParams.WRAP_CONTENT));

        header.addView(titles);

        final TextView pagePill = new TextView(context);
        pagePill.setText("PAGE 1 / 1");
        pagePill.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11f);
        pagePill.setTypeface(Typeface.DEFAULT_BOLD);
        pagePill.setTextColor(0xFF000000);
        pagePill.getPaint().setAntiAlias(false);
        pagePill.setGravity(android.view.Gravity.CENTER);
        pagePill.setSingleLine(true);
        int pillBg = res(context, "app_page_pill", "drawable");
        if (pillBg != 0) pagePill.setBackgroundResource(pillBg);
        pagePill.setPadding(dp(context, 12f), dp(context, 6f), dp(context, 12f), dp(context, 6f));
        pagePill.setClickable(true);
        header.addView(pagePill, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                LinearLayout.LayoutParams.WRAP_CONTENT));
        root.addView(header);

        LinearLayout grid = new LinearLayout(context);
        grid.setOrientation(LinearLayout.VERTICAL);
        grid.setLayoutParams(new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT));
        root.addView(grid);

        final PageState state = new PageState(context, grid, pagePill);
        collectApps(context, state.apps);

        root.onNext = new Runnable() {
            @Override
            public void run() {
                state.goNext();
            }
        };
        root.onPrev = new Runnable() {
            @Override
            public void run() {
                state.goPrev();
            }
        };
        pagePill.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (state.pageCount() > 1) {
                    state.page++;
                    if (state.page >= state.pageCount()) state.page = 0;
                    state.showPage();
                }
            }
        });
        state.showPage();
        return root;
    }

    private static void collectApps(Context context, ArrayList<AppEntry> apps) {
        String pkg = context.getPackageName();

        Intent browserIntent = new Intent();
        browserIntent.setClassName(pkg, "de.telekom.epub.ui.activities.menu.BrowserActivity");
        addEntry(apps, "Browser", "Web & Links",
                loadDrawable(context, "ic_app_browser"), browserIntent);

        Intent newsIntent = new Intent();
        newsIntent.setClassName(pkg, "de.telekom.epub.ui.news.NewsFeedActivity");
        addEntry(apps, "News", "Kagi Daily Feeds",
                loadDrawable(context, "ic_news_launchpad"), newsIntent);

        Intent calcIntent = new Intent();
        calcIntent.setClassName(pkg, "de.telekom.epub.ui.calc.CalcActivity");
        addEntry(apps, "Calculator", "BigDecimal Math",
                loadDrawable(context, "ic_calc_launchpad"), calcIntent);

        Intent chessIntent = new Intent();
        chessIntent.setClassName(pkg, "de.telekom.epub.ui.chess.ChessActivity");
        addEntry(apps, "Chess", "Offline E-Ink Chess",
                loadDrawable(context, "ic_chess_launchpad"), chessIntent);

        Intent game2048Intent = new Intent();
        game2048Intent.setClassName(pkg, "de.telekom.epub.ui.game2048.Game2048Activity");
        addEntry(apps, "2048", "Offline E-Ink Puzzle",
                loadDrawable(context, "ic_game2048_launchpad"), game2048Intent);

        Intent mangaIntent = new Intent();
        mangaIntent.setClassName(pkg, "de.telekom.epub.ui.manga.MangaActivity");
        addEntry(apps, "Manga", "Comic Library",
                loadDrawable(context, "ic_app_manga"), mangaIntent);

        Intent zlibIntent = new Intent();
        zlibIntent.setClassName(pkg, "de.telekom.epub.ui.zlib.ZlibActivity");
        addEntry(apps, "Z-Library", "Book Downloads",
                loadDrawable(context, "ic_app_zlib"), zlibIntent);

        PackageManager pm = context.getPackageManager();
        Intent query = new Intent(Intent.ACTION_MAIN);
        query.addCategory(Intent.CATEGORY_LAUNCHER);
        List<ResolveInfo> resolved = null;
        try {
            resolved = pm.queryIntentActivities(query, 0);
        } catch (Throwable ignored) {}
        if (resolved == null) return;

        for (int i = 0; i < resolved.size(); i++) {
            ResolveInfo info = resolved.get(i);
            ActivityInfo activity = info == null ? null : info.activityInfo;
            if (activity == null || activity.packageName == null) continue;
            String appPkg = activity.packageName;
            if (appPkg.equals(pkg)
                    || appPkg.equals("de.telekom.epub")
                    || appPkg.equals("tolino.crashreporter")
                    || appPkg.equals("com.ntx.msg")
                    || appPkg.equals("ntx.PowerEnhance")
                    || appPkg.equals("git.shin.rakuyomi_bridge.headless")) {
                continue;
            }
            CharSequence label = info.loadLabel(pm);
            Drawable icon = info.loadIcon(pm);
            String subtitle = "Installed App";
            String lower = appPkg.toLowerCase(Locale.US);
            if (appPkg.equals("com.android.settings")) {
                Drawable custom = loadDrawable(context, "ic_app_settings");
                if (custom != null) icon = custom;
                subtitle = "System & Wi-Fi";
            } else if (lower.contains("koreader")) {
                Drawable custom = loadDrawable(context, "ic_app_koreader");
                if (custom != null) icon = custom;
                subtitle = "E-Book Reader";
            }
            Intent intent = new Intent(Intent.ACTION_MAIN);
            intent.addCategory(Intent.CATEGORY_LAUNCHER);
            intent.setClassName(appPkg, activity.name);
            intent.addFlags(0x10200000);
            addEntry(apps, label, subtitle, icon, intent);
        }
    }

    private static void addEntry(ArrayList<AppEntry> apps, CharSequence label,
            String subtitle, Drawable icon, Intent intent) {
        AppEntry entry = new AppEntry();
        entry.label = label == null ? "" : label;
        entry.subtitle = subtitle == null ? "" : subtitle;
        entry.icon = icon;
        entry.intent = intent;
        apps.add(entry);
    }

    private static View card(Context context, final AppEntry entry) {
        LinearLayout card = new LinearLayout(context);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setMinimumHeight(dp(context, CARD_MIN_HEIGHT_DP));
        int bg = res(context, "app_card_bg", "drawable");
        if (bg != 0) card.setBackgroundResource(bg);
        card.setPadding(dp(context, 12f), dp(context, 11f),
                dp(context, 14f), dp(context, 11f));
        card.setClickable(true);
        card.setFocusable(true);
        card.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    v.getContext().startActivity(entry.intent);
                } catch (Throwable ignored) {}
            }
        });

        ImageView icon = new ImageView(context);
        icon.setImageDrawable(entry.icon);
        icon.setScaleType(ImageView.ScaleType.FIT_CENTER);
        int tileBg = res(context, "app_icon_tile_bg", "drawable");
        if (tileBg != 0) icon.setBackgroundResource(tileBg);
        int pad = dp(context, 8f);
        icon.setPadding(pad, pad, pad, pad);
        card.addView(icon, new LinearLayout.LayoutParams(dp(context, 48f), dp(context, 48f)));

        TextView name = new TextView(context);
        name.setText(entry.label);
        name.setTextSize(TypedValue.COMPLEX_UNIT_SP, 19f);
        name.setTypeface(Typeface.DEFAULT_BOLD);
        name.setTextColor(0xFF000000);
        name.getPaint().setAntiAlias(false);
        name.setSingleLine(true);
        name.setEllipsize(TextUtils.TruncateAt.END);
        LinearLayout.LayoutParams nameLp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT);
        nameLp.topMargin = dp(context, 12f);
        card.addView(name, nameLp);

        TextView sub = new TextView(context);
        sub.setText(entry.subtitle);
        sub.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f);
        sub.setTextColor(0xFF000000);
        sub.getPaint().setAntiAlias(false);
        sub.setSingleLine(true);
        sub.setEllipsize(TextUtils.TruncateAt.END);
        LinearLayout.LayoutParams subLp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT);
        subLp.topMargin = dp(context, 2f);
        card.addView(sub, subLp);
        return card;
    }

    private static Drawable loadDrawable(Context context, String name) {
        int id = res(context, name, "drawable");
        if (id == 0) return null;
        try {
            return context.getResources().getDrawable(id);
        } catch (Throwable t) {
            return null;
        }
    }

    private static int res(Context context, String name, String type) {
        try {
            return context.getResources().getIdentifier(name, type, context.getPackageName());
        } catch (Throwable t) {
            return 0;
        }
    }

    private static int dp(Context context, float value) {
        return Math.round(value * context.getResources().getDisplayMetrics().density);
    }
}
