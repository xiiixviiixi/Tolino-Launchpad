package de.telekom.epub.ui.activities;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.graphics.drawable.Drawable;
import android.util.DisplayMetrics;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;

/**
 * Simple sectioned app drawer: plain list of sections, four apps per row,
 * each app shows only its icon and name.
 */
public final class AppsSimpleView {
    private static final String SECTION_APPS = "Apps";
    private static final String SECTION_GAMES = "Games";
    private static final String SECTION_READING = "Reading";
    private static final int COLUMNS = 4;
    private static final int PAGE_FILES = 5;

    private static final class Entry {
        final String section;
        final String label;
        final Drawable icon;
        final Intent intent;
        final int launcherPage;

        Entry(String section, String label, Drawable icon, Intent intent) {
            this(section, label, icon, intent, -1);
        }

        Entry(String section, String label, Drawable icon, Intent intent, int launcherPage) {
            this.section = section;
            this.label = label;
            this.icon = icon;
            this.intent = intent;
            this.launcherPage = launcherPage;
        }
    }

    private static final class Click implements View.OnClickListener {
        private final Context context;
        private final Intent intent;
        private final int launcherPage;

        Click(Context context, Intent intent, int launcherPage) {
            this.context = context;
            this.intent = intent;
            this.launcherPage = launcherPage;
        }

        @Override
        public void onClick(View view) {
            try {
                if (launcherPage >= 0) {
                    if (context instanceof Activity) {
                        CustomLauncherHelper.showPage((Activity) context, launcherPage);
                    }
                    return;
                }
                context.startActivity(intent);
            } catch (Throwable ignored) {
            }
        }
    }

    private AppsSimpleView() {
    }

    public static View build(Context context) {
        ScrollView scroll = new ScrollView(context);
        scroll.setBackgroundColor(0xFFFFFFFF);
        scroll.setFillViewport(true);

        LinearLayout root = new LinearLayout(context);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(0xFFFFFFFF);
        int padH = dp(context, 18);
        root.setPadding(padH, dp(context, 4), padH, dp(context, 18));
        scroll.addView(root, new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        ArrayList<Entry> entries = new ArrayList<Entry>();
        collectApps(context, entries);

        String[] sections = new String[] { SECTION_APPS, SECTION_READING, SECTION_GAMES };
        for (int s = 0; s < sections.length; s++) {
            ArrayList<Entry> group = new ArrayList<Entry>();
            for (int i = 0; i < entries.size(); i++) {
                if (sections[s].equals(entries.get(i).section)) {
                    group.add(entries.get(i));
                }
            }
            if (group.isEmpty()) continue;

            for (int i = 1; i < group.size(); i++) {
                Entry key = group.get(i);
                int j = i - 1;
                while (j >= 0 && group.get(j).label.compareToIgnoreCase(key.label) > 0) {
                    group.set(j + 1, group.get(j));
                    j--;
                }
                group.set(j + 1, key);
            }

            LinearLayout header = new LinearLayout(context);
            header.setOrientation(LinearLayout.HORIZONTAL);
            header.setGravity(Gravity.CENTER_VERTICAL);
            int headerPad = dp(context, 28);
            header.setPadding(headerPad, 0, headerPad, 0);

            TextView title = new TextView(context);
            title.setText(sections[s]);
            title.setTextSize(24f);
            title.setTextColor(0xFF000000);
            title.setGravity(Gravity.LEFT);
            header.addView(title, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            View line = new View(context);
            line.setBackgroundColor(0xFF4D4D4D);
            LinearLayout.LayoutParams lineLp = new LinearLayout.LayoutParams(
                    0, Math.max(1, dp(context, 0.5f)), 1f);
            lineLp.leftMargin = dp(context, 12);
            header.addView(line, lineLp);

            LinearLayout.LayoutParams tp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            tp.topMargin = dp(context, 24);
            tp.bottomMargin = dp(context, 32);
            root.addView(header, tp);

            LinearLayout row = null;
            for (int i = 0; i < group.size(); i++) {
                if (i % COLUMNS == 0) {
                    row = new LinearLayout(context);
                    row.setOrientation(LinearLayout.HORIZONTAL);
                    row.setLayoutParams(new LinearLayout.LayoutParams(
                            ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
                    root.addView(row);
                }
                View cell = buildCell(context, group.get(i));
                LinearLayout.LayoutParams cp = new LinearLayout.LayoutParams(
                        0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
                row.addView(cell, cp);
            }
            if (row != null) {
                int used = group.size() % COLUMNS;
                if (used != 0) {
                    for (int i = used; i < COLUMNS; i++) {
                        View spacer = new View(context);
                        row.addView(spacer, new LinearLayout.LayoutParams(0, 1, 1f));
                    }
                }
            }
        }
        return scroll;
    }

    private static View buildCell(Context context, Entry entry) {
        LinearLayout cell = new LinearLayout(context);
        cell.setOrientation(LinearLayout.VERTICAL);
        cell.setGravity(Gravity.CENTER_HORIZONTAL);
        cell.setPadding(dp(context, 2), dp(context, 6), dp(context, 2), dp(context, 8));
        cell.setClickable(true);
        cell.setFocusable(true);
        cell.setOnClickListener(new Click(context, entry.intent, entry.launcherPage));

        ImageView icon = new ImageView(context);
        icon.setImageDrawable(entry.icon);
        icon.setAlpha(0.9f);
        icon.setScaleType(ImageView.ScaleType.FIT_CENTER);
        int tileBg = context.getResources().getIdentifier("app_icon_tile_bg", "drawable", context.getPackageName());
        if (tileBg != 0) icon.setBackgroundResource(tileBg);
        int iconPad = dp(context, 10);
        icon.setPadding(iconPad, iconPad, iconPad, iconPad);
        int tileSize = dp(context, 56);
        LinearLayout.LayoutParams ip = new LinearLayout.LayoutParams(tileSize, tileSize);
        ip.gravity = Gravity.CENTER_HORIZONTAL;
        cell.addView(icon, ip);

        TextView label = new TextView(context);
        label.setText(entry.label);
        label.setTextSize(13f);
        label.setTextColor(0xFF000000);
        label.setGravity(Gravity.CENTER_HORIZONTAL);
        label.setSingleLine(true);
        label.setEllipsize(android.text.TextUtils.TruncateAt.END);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = dp(context, 6);
        cell.addView(label, lp);
        return cell;
    }

    private static void collectApps(Context context, ArrayList<Entry> out) {
        String ownPackage = context.getPackageName();

        addBuiltIn(context, out, SECTION_APPS, "Browser",
                "de.telekom.epub.ui.activities.menu.BrowserActivity", "ic_app_browser");
        out.add(new Entry(SECTION_APPS, "Files", loadDrawable(context, "ic_app_files"),
                new Intent(), PAGE_FILES));
        addBuiltIn(context, out, SECTION_READING, "News",
                "de.telekom.epub.ui.news.NewsFeedActivity", "ic_news_launchpad");
        addBuiltIn(context, out, SECTION_APPS, "Calculator",
                "de.telekom.epub.ui.calc.CalcActivity", "ic_calc_launchpad");
        addBuiltIn(context, out, SECTION_GAMES, "Chess",
                "de.telekom.epub.ui.chess.ChessActivity", "ic_chess_launchpad");
        addBuiltIn(context, out, SECTION_GAMES, "2048",
                "de.telekom.epub.ui.game2048.Game2048Activity", "ic_game2048_launchpad");
        addBuiltIn(context, out, SECTION_READING, "Manga",
                "de.telekom.epub.ui.manga.MangaActivity", "ic_app_manga");
        addBuiltIn(context, out, SECTION_READING, "Z-Library",
                "de.telekom.epub.ui.zlib.ZlibActivity", "ic_app_zlib");

        PackageManager pm = context.getPackageManager();
        List<ResolveInfo> apps = null;
        try {
            Intent main = new Intent(Intent.ACTION_MAIN);
            main.addCategory(Intent.CATEGORY_LAUNCHER);
            apps = pm.queryIntentActivities(main, 0);
        } catch (Throwable ignored) {
        }
        if (apps == null) return;

        Set<String> seen = new HashSet<String>();
        for (int i = 0; i < apps.size(); i++) {
            ResolveInfo ri = apps.get(i);
            ActivityInfo ai = ri == null ? null : ri.activityInfo;
            if (ai == null || ai.packageName == null) continue;
            String pkg = ai.packageName;
            if (pkg.equals(ownPackage)) continue;
            if (pkg.equals("de.telekom.epub")) continue;
            if (pkg.equals("tolino.crashreporter")) continue;
            if (pkg.equals("com.ntx.msg")) continue;
            if (pkg.equals("ntx.PowerEnhance")) continue;
            if (pkg.equals("git.shin.rakuyomi_bridge.headless")) continue;
            if (!seen.add(pkg)) continue;

            CharSequence label = ri.loadLabel(pm);
            Drawable icon = ri.loadIcon(pm);
            String section = SECTION_APPS;
            String lower = pkg.toLowerCase(Locale.US);
            if (pkg.equals("com.android.settings")) {
                Drawable custom = loadDrawable(context, "ic_app_settings");
                if (custom != null) icon = custom;
            } else if (lower.contains("koreader")) {
                Drawable custom = loadDrawable(context, "ic_app_koreader");
                if (custom != null) icon = custom;
                section = SECTION_READING;
            }

            Intent launch = new Intent(Intent.ACTION_MAIN);
            launch.addCategory(Intent.CATEGORY_LAUNCHER);
            launch.setClassName(pkg, ai.name);
            launch.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_RESET_TASK_IF_NEEDED);
            out.add(new Entry(section, label == null ? pkg : label.toString(), icon, launch));
        }
    }

    private static void addBuiltIn(Context context, ArrayList<Entry> out, String section,
                                   String label, String className, String iconName) {
        Intent intent = new Intent();
        intent.setClassName(context.getPackageName(), className);
        Drawable icon = loadDrawable(context, iconName);
        out.add(new Entry(section, label, icon, intent));
    }

    private static Drawable loadDrawable(Context context, String name) {
        try {
            int id = context.getResources().getIdentifier(name, "drawable", context.getPackageName());
            if (id != 0) return context.getResources().getDrawable(id);
        } catch (Throwable ignored) {
        }
        return null;
    }

    private static int dp(Context context, float value) {
        DisplayMetrics dm = context.getResources().getDisplayMetrics();
        return Math.round(value * dm.density);
    }
}
