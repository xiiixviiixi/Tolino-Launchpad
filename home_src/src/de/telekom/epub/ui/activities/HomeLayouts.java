package de.telekom.epub.ui.activities;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.util.Log;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import de.telekom.epub.application.SDCardHelper;
import de.telekom.epub.business.beans.BeanDeliverable;
import de.telekom.epub.reader.ReaderOpeningActivity;
import de.telekom.epub.ui.activities.menu.settings.AppearanceActivity;
import de.telekom.epub.ui.utils.ReadProgressBadge;
import java.io.File;
import java.util.ArrayList;
import java.util.List;

/**
 * Owns the single home layout host between the header and the bottom nav.
 * Only the active layout is inflated; inactive layouts and stock cover slots stay empty.
 */
public final class HomeLayouts {
    private static final String PREFS = "tolino_home";
    private static final String KEY_MODE = "home_layout_mode";
    private static final String LOG = "TOLINO_LAYOUT";
    private static final String[] LAYOUT_NAMES = {
            "classic", "editorial", "list", "focus", "quote", "zen", "stats"
    };

    private static List<BeanDeliverable> books;
    private static int appliedMode = -1;

    private HomeLayouts() {}

    private static final class Item {
        BeanDeliverable book;
        String title;
        String author;
        int pct;
    }

    public static int mode(Context context) {
        return context.getSharedPreferences(PREFS, Context.MODE_PRIVATE).getInt(KEY_MODE, 0);
    }

    public static void setMode(Context context, int value) {
        if (value < 0 || value >= LAYOUT_NAMES.length) value = 0;
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                .edit().putInt(KEY_MODE, value).apply();
    }

    private static int res(Context c, String type, String name) {
        return c.getResources().getIdentifier(name, type, c.getPackageName());
    }

    private static View find(Context c, String name) {
        int id = res(c, "id", name);
        if (id == 0 || !(c instanceof Activity)) return null;
        return ((Activity) c).findViewById(id);
    }

    private static View v(View root, String name) {
        if (root == null) return null;
        int id = res(root.getContext(), "id", name);
        return id == 0 ? null : root.findViewById(id);
    }

    private static float dp(Context c, float value) {
        return TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, value,
                c.getResources().getDisplayMetrics());
    }

    private static void setTxt(View root, String id, String text) {
        View t = v(root, id);
        if (t instanceof TextView) ((TextView) t).setText(text == null ? "" : text);
    }

    private static void clearHost(ViewGroup host) {
        if (host == null) return;
        for (int i = 0; i < host.getChildCount(); i++) recycle(host.getChildAt(i));
        host.removeAllViews();
    }

    private static void recycle(View view) {
        if (view == null) return;
        if (view instanceof ImageView) {
            Drawable d = ((ImageView) view).getDrawable();
            ((ImageView) view).setImageDrawable(null);
            if (d instanceof BitmapDrawable) {
                Bitmap b = ((BitmapDrawable) d).getBitmap();
                if (b != null && !b.isRecycled()) {
                    try { b.recycle(); } catch (Throwable t) { }
                }
            }
        }
        if (view instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) view;
            for (int i = 0; i < g.getChildCount(); i++) recycle(g.getChildAt(i));
        }
    }

    private static Bitmap loadCover(BeanDeliverable book, int reqW, int reqH) {
        try {
            if (book == null) return null;
            String name = book.getDeliverableIdSanitized();
            if (name == null || name.length() == 0) return null;
            File dir = SDCardHelper.FILE_BITMAP_ORIGINAL;
            if (dir == null) return null;
            File file = new File(dir, name);
            if (!file.exists()) return null;
            BitmapFactory.Options bounds = new BitmapFactory.Options();
            bounds.inJustDecodeBounds = true;
            BitmapFactory.decodeFile(file.getAbsolutePath(), bounds);
            int w = bounds.outWidth;
            int h = bounds.outHeight;
            if (w <= 0 || h <= 0) return null;
            int sample = 1;
            while (w / (sample * 2) >= reqW && h / (sample * 2) >= reqH) sample *= 2;
            BitmapFactory.Options opts = new BitmapFactory.Options();
            opts.inSampleSize = sample;
            opts.inPreferredConfig = Bitmap.Config.RGB_565;
            return BitmapFactory.decodeFile(file.getAbsolutePath(), opts);
        } catch (Throwable t) {
            return null;
        }
    }

    private static Runnable openAction(final Activity a, final BeanDeliverable b) {
        return new Runnable() {
            public void run() {
                openBook(a, b);
            }
        };
    }

    private static void openBook(Activity a, BeanDeliverable b) {
        if (a == null || b == null) return;
        try {
            ReadingStats.beginSession(a);
            if (a instanceof ReaderOpeningActivity) {
                ((ReaderOpeningActivity) a).startReader(b.getPrimaryKey(), a, false);
            }
        } catch (Throwable t) {
            Log.e(LOG, "open failed", t);
        }
    }

    private static String statusShort(Item it) {
        return it.pct <= 0 ? "NEW" : it.pct + "%";
    }

    private static int minsLeft(BeanDeliverable b) {
        if (b == null) return -1;
        int pages = b.getPageCount();
        int cur = b.getCurrentDisplayedPageNumber();
        if (pages > 1 && cur >= 0 && cur <= pages) {
            int shown = cur > 0 ? cur : 1;
            int rem = Math.max(1, pages - shown);
            return Math.max(1, rem / 2);
        }
        return -1;
    }

    private static String etaText(BeanDeliverable b) {
        if (b == null) return "";
        int pages = b.getPageCount();
        int cur = b.getCurrentDisplayedPageNumber();
        if (pages > 1 && cur >= 0 && cur <= pages) {
            int shown = cur > 0 ? cur : 1;
            int mins = minsLeft(b);
            return "Page " + shown + " of " + pages + " \u00b7 ~" + mins + " min left";
        }
        return "";
    }

    /** "42 of 340 pages read" when page data exists, else empty. */
    private static String pagesReadText(BeanDeliverable b) {
        if (b == null) return "";
        int pages = b.getPageCount();
        int cur = b.getCurrentDisplayedPageNumber();
        if (pages > 1 && cur >= 0 && cur <= pages) {
            int shown = cur > 0 ? cur : 1;
            return shown + " of " + pages + " pages read";
        }
        return "";
    }

    /** "298 pages left \u00b7 ~149 min left" when page data exists, else empty. */
    private static String pagesLeftText(BeanDeliverable b) {
        if (b == null) return "";
        int pages = b.getPageCount();
        int cur = b.getCurrentDisplayedPageNumber();
        if (pages > 1 && cur >= 0 && cur <= pages) {
            int shown = cur > 0 ? cur : 1;
            int rem = Math.max(0, pages - shown);
            int mins = minsLeft(b);
            return rem + (rem == 1 ? " page left" : " pages left") + " \u00b7 ~" + mins + " min left";
        }
        return "";
    }

    private static String formatDuration(long seconds) {
        long mins = seconds / 60L;
        if (mins < 60L) return mins + "m";
        return (mins / 60L) + "h " + (mins % 60L) + "m";
    }

    private static List<Item> loadItems(int count) {
        List<Item> out = new ArrayList<Item>();
        if (books == null) return out;
        int limit = Math.min(count, books.size());
        for (int i = 0; i < limit; i++) {
            BeanDeliverable b = books.get(i);
            if (b == null) continue;
            Item it = new Item();
            it.book = b;
            String title = b.getTitle();
            it.title = (title == null || title.length() == 0) ? "Untitled" : title;
            String author = b.getAuthorString();
            it.author = author == null ? "" : author;
            it.pct = ReadProgressBadge.compute(b);
            out.add(it);
        }
        return out;
    }

    // ---- hooks called from patched stock / custom code ----

    /** Called from HomeActivity.initLibraryCovers before the stock bento binder. */
    @SuppressWarnings("unchecked")
    public static boolean onBooks(Activity activity, List list) {
        books = (List<BeanDeliverable>) list;
        if (mode(activity) == 0) {
            return false;
        }
        render(activity);
        return true;
    }

    /** Called from CustomLauncherHelper.setupAppBar on every Home resume. */
    public static void onResume(Activity activity) {
        ReadingStats.endSession(activity);
        int m = mode(activity);
        if (m == 0) {
            if (appliedMode > 0) restoreClassic(activity);
            appliedMode = 0;
            return;
        }
        int hostId = res(activity, "id", "home_activity_layout_host");
        if (hostId == 0) return;
        if (m != appliedMode) {
            if (books != null) {
                render(activity);
            } else {
                View paging = find(activity, "home_activity_app_area_first_part_paging");
                if (paging != null) paging.setVisibility(View.GONE);
                View host = activity.findViewById(hostId);
                if (host != null) host.setVisibility(View.VISIBLE);
            }
        }
    }

    /** Called from patched SettingsMenuActivity to wire the Appearance row. */
    public static void bindSettingsRow(final Activity activity, String idName) {
        View row = find(activity, idName);
        if (row == null) return;
        row.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                try {
                    activity.startActivity(new Intent(activity, AppearanceActivity.class));
                } catch (Throwable t) {
                    Log.e(LOG, "appearance failed", t);
                }
            }
        });
    }

    private static void restoreClassic(Activity activity) {
        View host = find(activity, "home_activity_layout_host");
        if (host instanceof ViewGroup) {
            clearHost((ViewGroup) host);
            host.setVisibility(View.GONE);
        }
        View paging = find(activity, "home_activity_app_area_first_part_paging");
        if (paging != null) paging.setVisibility(View.VISIBLE);
        appliedMode = 0;
    }

    private static void render(Activity a) {
        View hostView = find(a, "home_activity_layout_host");
        if (!(hostView instanceof ViewGroup)) return;
        ViewGroup host = (ViewGroup) hostView;
        View paging = find(a, "home_activity_app_area_first_part_paging");
        int m = mode(a);
        appliedMode = m;
        clearHost(host);
        host.setBackgroundColor(Color.WHITE);
        if (m == 0) {
            host.setVisibility(View.GONE);
            if (paging != null) paging.setVisibility(View.VISIBLE);
            return;
        }
        if (paging != null) paging.setVisibility(View.GONE);
        host.setVisibility(View.VISIBLE);

        List<BeanDeliverable> list = books;
        if (list == null || list.isEmpty()) {
            int emptyId = res(a, "layout", "home_layout_empty");
            if (emptyId == 0) return;
            View root = LayoutInflater.from(a).inflate(emptyId, host, false);
            host.addView(root, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
            bindEmpty(a, root);
            return;
        }
        if (m < 1 || m >= LAYOUT_NAMES.length) return;
        int layoutId = res(a, "layout", "home_layout_" + LAYOUT_NAMES[m]);
        if (layoutId == 0) return;
        View root = LayoutInflater.from(a).inflate(layoutId, host, false);
        host.addView(root, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        switch (m) {
            case 1: bindEditorial(a, root); break;
            case 2: bindList(a, root); break;
            case 3: bindFocus(a, root); break;
            case 4: bindQuote(a, root); break;
            case 5: bindZen(a, root); break;
            case 6: bindStats(a, root); break;
            default: break;
        }
    }

    private static void bindEmpty(final Activity a, View root) {
        View btn = v(root, "empty_button");
        TapFlash.attach(btn, new Runnable() {
            public void run() { CustomLauncherHelper.showPage(a, 1); }
        });
    }

    private static void bindHero(final Activity a, View root, final Item it) {
        setTxt(root, "hero_title", it.title);
        setTxt(root, "hero_author", it.author);
        EinkBar bar = (EinkBar) v(root, "hero_bar");
        if (bar != null) bar.setProgress(it.pct);
        setTxt(root, "hero_pct", it.pct + "%");
        String read = pagesReadText(it.book);
        String left = pagesLeftText(it.book);
        setTxt(root, "hero_status", (read.length() > 0 ? read + " \u00b7 " : "") + it.pct + "%");
        setTxt(root, "hero_meta", left);
        ImageView cover = (ImageView) v(root, "hero_cover");
        if (cover != null) cover.setImageBitmap(loadCover(it.book, 300, 450));
        Runnable act = openAction(a, it.book);
        View tap = v(root, "hero_tap");
        if (tap == null) tap = v(root, "hero_block");
        if (tap != null) TapFlash.attach(tap, act);
        View resume = v(root, "hero_resume");
        if (resume != null) TapFlash.attach(resume, act);
    }

    private static void bindShelf(final Activity a, View root, int start, int count) {
        bindShelf(a, root, start, count, "home_item_cover");
    }

    private static void bindShelf(final Activity a, View root, int start, int count, String itemLayoutName) {
        LinearLayout shelf = (LinearLayout) v(root, "shelf_container");
        if (shelf == null) return;
        shelf.removeAllViews();
        List<Item> all = loadItems(start + count + 1);
        List<Item> its = new ArrayList<Item>();
        for (int i = start; i < all.size() && its.size() < count; i++) its.add(all.get(i));
        if (its.isEmpty()) {
            TextView t = new TextView(a);
            t.setText("No recent books yet");
            t.setTextColor(Color.BLACK);
            t.setTextSize(13);
            shelf.addView(t);
            return;
        }
        int itemLayout = res(a, "layout", itemLayoutName);
        boolean editorial = "home_item_shelf".equals(itemLayoutName);
        for (final Item it : its) {
            View row = LayoutInflater.from(a).inflate(itemLayout, shelf, false);
            ImageView iv = (ImageView) v(row, "row_cover");
            if (iv != null) iv.setImageBitmap(loadCover(it.book, 180, 260));
            setTxt(row, "row_title", it.title);
            if (editorial) {
                setTxt(row, "row_author", it.author);
            } else {
                setTxt(row, "row_pct", statusShort(it));
            }
            TapFlash.attach(row, openAction(a, it.book));
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    0, editorial ? ViewGroup.LayoutParams.WRAP_CONTENT : ViewGroup.LayoutParams.MATCH_PARENT, 1f);
            lp.setMargins((int) dp(a, 4), 0, (int) dp(a, 4), 0);
            shelf.addView(row, lp);
        }
        if (editorial) {
            // Keep every shelf cover box at a 3:4 portrait ratio (height = width * 4 / 3).
            shelf.post(new Runnable() {
                public void run() {
                    for (int i = 0; i < shelf.getChildCount(); i++) {
                        View child = shelf.getChildAt(i);
                        View box = v(child, "row_cover_box");
                        int w = child.getWidth();
                        if (box == null || w <= 0) continue;
                        ViewGroup.LayoutParams blp = box.getLayoutParams();
                        if (blp == null) continue;
                        int h = Math.round(w * 4f / 3f);
                        if (blp.height != h) {
                            blp.height = h;
                            box.setLayoutParams(blp);
                        }
                    }
                }
            });
        }
    }

    /** Force a hero cover box to a 3:4 portrait ratio (width = height * 3 / 4). */
    private static void fitHeroBox(final View heroBox) {
        if (heroBox == null) return;
        heroBox.post(new Runnable() {
            public void run() {
                int h = heroBox.getHeight();
                if (h <= 0) return;
                ViewGroup.LayoutParams lp = heroBox.getLayoutParams();
                if (!(lp instanceof LinearLayout.LayoutParams)) return;
                LinearLayout.LayoutParams llp = (LinearLayout.LayoutParams) lp;
                llp.weight = 0f;
                llp.width = Math.round(h * 3f / 4f);
                heroBox.setLayoutParams(llp);
            }
        });
    }

    private static void bindMini(final Activity a, View card, final Item it, boolean showAuthor) {
        ImageView iv = (ImageView) v(card, "row_cover");
        if (iv != null) iv.setImageBitmap(loadCover(it.book, 110, 160));
        setTxt(card, "row_title", it.title);
        if (showAuthor) {
            setTxt(card, "row_author", it.author);
        } else {
            View au = v(card, "row_author");
            if (au != null) au.setVisibility(View.GONE);
        }
        EinkBar bar = (EinkBar) v(card, "row_bar");
        if (bar != null) bar.setProgress(it.pct);
        setTxt(card, "row_pct", statusShort(it));
        TapFlash.attach(card, openAction(a, it.book));
    }

    // ---- layout 1: Editorial Hero ----
    private static void bindEditorial(final Activity a, View root) {
        List<Item> items = loadItems(5);
        if (items.isEmpty()) return;
        bindHero(a, root, items.get(0));

        int todayMin = ReadingStats.todaySeconds(a) / 60;
        setTxt(root, "today_val", todayMin + " / " + ReadingStats.GOAL_MIN + " min");
        EinkBar todayBar = (EinkBar) v(root, "today_bar");
        if (todayBar != null) {
            todayBar.setProgress(Math.min(100, todayMin * 100 / ReadingStats.GOAL_MIN));
        }
        int streak = ReadingStats.streakDays(a);
        setTxt(root, "streak_text", streak + (streak == 1 ? " day" : " days"));
        bindShelf(a, root, 1, 4, "home_item_shelf");
        // Hero cover box: 3:4 portrait (width = height * 3 / 4), no letterbox gaps.
        final View heroBox = v(root, "hero_cover_box");
        if (heroBox != null) {
            heroBox.post(new Runnable() {
                public void run() {
                    int h = heroBox.getHeight();
                    if (h <= 0) return;
                    ViewGroup.LayoutParams lp = heroBox.getLayoutParams();
                    if (!(lp instanceof LinearLayout.LayoutParams)) return;
                    LinearLayout.LayoutParams llp = (LinearLayout.LayoutParams) lp;
                    llp.weight = 0f;
                    llp.width = Math.round(h * 3f / 4f);
                    heroBox.setLayoutParams(llp);
                }
            });
        }
    }

    // ---- layout 2: Typographic List ----
    private static void bindList(final Activity a, View root) {
        List<Item> items = loadItems(7);
        if (items.isEmpty()) return;
        bindHero(a, root, items.get(0));
        LinearLayout container = (LinearLayout) v(root, "list_container");
        if (container == null) return;
        container.removeAllViews();
        if (items.size() <= 1) {
            TextView t = new TextView(a);
            t.setText("Nothing queued yet");
            t.setTextColor(Color.BLACK);
            t.setTextSize(13);
            int pad = (int) dp(a, 12);
            t.setPadding(pad, pad, pad, pad);
            container.addView(t);
            return;
        }
        int rowLayout = res(a, "layout", "home_item_list");
        for (int i = 1; i < items.size(); i++) {
            final Item it = items.get(i);
            View row = LayoutInflater.from(a).inflate(rowLayout, container, false);
            setTxt(row, "row_rank", String.format("%02d", i));
            setTxt(row, "row_title", it.title);
            setTxt(row, "row_author", it.author);
            setTxt(row, "row_pct", statusShort(it));
            TapFlash.attach(row, openAction(a, it.book));
            container.addView(row, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        }
    }

    // ---- layout 3: Focus + Queue ----
    private static void bindFocus(final Activity a, View root) {
        List<Item> items = loadItems(4);
        if (items.isEmpty()) return;
        bindHero(a, root, items.get(0));
        fitHeroBox(v(root, "hero_cover_box"));

        int todayMin = ReadingStats.todaySeconds(a) / 60;
        int streak = ReadingStats.streakDays(a);
        setTxt(root, "focus_telemetry",
                "Streak: " + streak + (streak == 1 ? " day" : " days")
                        + " \u00b7 Today: " + todayMin + "m");

        LinearLayout queue = (LinearLayout) v(root, "queue_container");
        if (queue == null) return;
        queue.removeAllViews();
        if (items.size() <= 1) {
            TextView t = new TextView(a);
            t.setText("Nothing queued yet");
            t.setTextColor(Color.BLACK);
            t.setTextSize(14);
            int pad = (int) dp(a, 10);
            t.setPadding(0, pad, 0, pad);
            queue.addView(t);
            return;
        }
        int rowLayout = res(a, "layout", "home_item_queue");
        for (int i = 1; i < items.size(); i++) {
            final Item it = items.get(i);
            View row = LayoutInflater.from(a).inflate(rowLayout, queue, false);
            setTxt(row, "row_rank", String.format("%02d", i));
            setTxt(row, "row_title", it.title);
            setTxt(row, "row_author", it.author);
            setTxt(row, "row_pct", statusShort(it));
            EinkBar bar = (EinkBar) v(row, "row_bar");
            if (bar != null) bar.setProgress(it.pct);
            TapFlash.attach(row, openAction(a, it.book));
            queue.addView(row, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        }
    }

    // ---- layout 4: Quote + Shelf ----
    private static void bindQuote(final Activity a, View root) {
        List<Item> items = loadItems(4);
        if (items.isEmpty()) return;
        String quote = str(a, "home_quote_text");
        String source = str(a, "home_quote_source");
        setTxt(root, "quote_text", quote);
        setTxt(root, "quote_source", source);
        bindHero(a, root, items.get(0));
        fitHeroBox(v(root, "hero_cover_box"));
        bindShelf(a, root, 1, 3);
        final LinearLayout shelf = (LinearLayout) v(root, "shelf_container");
        final Context ctx = a;
        if (shelf != null) {
            shelf.post(new Runnable() {
                public void run() {
                    for (int i = 0; i < shelf.getChildCount(); i++) {
                        View card = shelf.getChildAt(i);
                        View box = v(card, "row_cover_box");
                        if (box == null) continue;
                        int h = box.getHeight();
                        if (h <= 0) h = card.getHeight() - Math.round(dp(ctx, 48));
                        if (h <= 0) continue;
                        ViewGroup.LayoutParams lp = box.getLayoutParams();
                        if (!(lp instanceof LinearLayout.LayoutParams)) continue;
                        LinearLayout.LayoutParams llp = (LinearLayout.LayoutParams) lp;
                        llp.width = Math.round(h * 3f / 4f);
                        llp.gravity = Gravity.CENTER_HORIZONTAL;
                        box.setLayoutParams(llp);
                    }
                }
            });
        }
    }

    private static String str(Context c, String name) {
        int id = res(c, "string", name);
        return id == 0 ? "" : c.getString(id);
    }

    // ---- layout 5: Minimal Zen ----
    private static void bindZen(final Activity a, View root) {
        List<Item> items = loadItems(1);
        if (items.isEmpty()) return;
        final Item hero = items.get(0);
        bindHero(a, root, hero);
        int mins = minsLeft(hero.book);
        setTxt(root, "hero_status", hero.pct + "%" + (mins > 0 ? " \u00b7 " + mins + "m left" : ""));
        // Open directly without the inverted black tap flash.
        View tap = v(root, "hero_tap");
        if (tap != null) {
            tap.setOnClickListener(new View.OnClickListener() {
                public void onClick(View view) {
                    openBook(a, hero.book);
                }
            });
        }
    }

    private static void bindStatCard(final Activity a, View card, final Item it) {
        ImageView iv = (ImageView) v(card, "row_cover");
        if (iv != null) iv.setImageBitmap(loadCover(it.book, 240, 360));
        setTxt(card, "row_title", it.title);
        setTxt(card, "row_author", it.author);
        EinkBar bar = (EinkBar) v(card, "row_bar");
        if (bar != null) bar.setProgress(it.pct);
        setTxt(card, "row_pct", statusShort(it));
        String read = pagesReadText(it.book);
        int mins = minsLeft(it.book);
        String meta = read;
        if (mins > 0) meta = meta.length() > 0 ? meta + " \u00b7 ~" + mins + " min left" : "~" + mins + " min left";
        setTxt(card, "row_meta", meta);
        TapFlash.attach(card, openAction(a, it.book));
        final View box = v(card, "row_cover_box");
        final Context ctx = a;
        if (box != null) {
            box.post(new Runnable() {
                public void run() {
                    int h = box.getHeight();
                    if (h <= 0) h = card.getHeight() - Math.round(dp(ctx, 20));
                    if (h <= 0) return;
                    ViewGroup.LayoutParams lp = box.getLayoutParams();
                    if (lp == null) return;
                    int w = Math.round(h * 3f / 4f);
                    if (lp.width != w) {
                        lp.width = w;
                        box.setLayoutParams(lp);
                    }
                }
            });
        }
    }

    // ---- layout 6: Stats Dashboard ----
    private static void bindStats(final Activity a, View root) {
        int[] week = ReadingStats.weekSeconds(a);
        EinkChart chart = (EinkChart) v(root, "chart");
        if (chart != null) chart.setValues(week);
        setTxt(root, "week_total", formatDuration(ReadingStats.weekTotal(a)) + " total");
        setTxt(root, "goal_val", (ReadingStats.todaySeconds(a) / 60) + "/" + ReadingStats.GOAL_MIN + "m");
        setTxt(root, "streak_val", String.valueOf(ReadingStats.streakDays(a)));
        setTxt(root, "books_val", String.valueOf(books == null ? 0 : books.size()));

        LinearLayout grid = (LinearLayout) v(root, "grid_container");
        if (grid == null) return;
        grid.removeAllViews();
        List<Item> its = loadItems(4);
        int cardLayout = res(a, "layout", "home_item_stat");
        for (int r = 0; r < 2; r++) {
            LinearLayout row = new LinearLayout(a);
            row.setOrientation(LinearLayout.HORIZONTAL);
            LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
            rlp.setMargins(0, r == 0 ? 0 : (int) dp(a, 4), 0, r == 0 ? (int) dp(a, 4) : 0);
            grid.addView(row, rlp);
            for (int c = 0; c < 2; c++) {
                int idx = r * 2 + c;
                LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                        0, ViewGroup.LayoutParams.MATCH_PARENT, 1f);
                clp.setMargins(c == 0 ? 0 : (int) dp(a, 4), 0, c == 0 ? (int) dp(a, 4) : 0, 0);
                if (idx < its.size()) {
                    View card = LayoutInflater.from(a).inflate(cardLayout, row, false);
                    bindStatCard(a, card, its.get(idx));
                    row.addView(card, clp);
                } else {
                    row.addView(new View(a), clp);
                }
            }
        }
    }
}
