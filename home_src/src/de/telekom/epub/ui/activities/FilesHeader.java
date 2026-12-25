package de.telekom.epub.ui.activities;

import android.app.Activity;
import android.view.View;
import java.util.HashMap;

/**
 * Shows the file manager controls in the shared launcher app header:
 * standard back button and select/view/action buttons.
 */
public final class FilesHeader {
    private static final HashMap<String, Integer> ID_CACHE = new HashMap<String, Integer>();

    private FilesHeader() {
    }

    public static void show(Activity activity) {
        if (activity == null) return;

        View back = find(activity, "home_activity_notes_back");
        View header = back != null && back.getParent() instanceof View ? (View) back.getParent() : null;
        View searchLayout = find(activity, "home_activity_main_menu_button_search_layout");
        View select = find(activity, "files_select");
        View viewMode = find(activity, "files_view");
        View cancel = find(activity, "files_action_cancel");
        View copy = find(activity, "files_action_copy");
        View move = find(activity, "files_action_move");
        View delete = find(activity, "files_action_delete");
        View paste = find(activity, "files_paste_here");

        if (back != null) back.setVisibility(View.VISIBLE);
        if (header != null) {
            header.setPadding(dp(activity, 12f), header.getPaddingTop(),
                    header.getPaddingRight(), header.getPaddingBottom());
        }
        if (searchLayout != null) searchLayout.setVisibility(View.GONE);
        if (select != null) select.setVisibility(View.VISIBLE);
        if (viewMode != null) viewMode.setVisibility(View.VISIBLE);
        if (cancel != null) cancel.setVisibility(View.GONE);
        if (copy != null) copy.setVisibility(View.GONE);
        if (move != null) move.setVisibility(View.GONE);
        if (delete != null) delete.setVisibility(View.GONE);
        if (paste != null) paste.setVisibility(View.GONE);
    }

    public static void hide(Activity activity) {
        if (activity == null) return;

        View back = find(activity, "home_activity_notes_back");
        View header = back != null && back.getParent() instanceof View ? (View) back.getParent() : null;
        View searchLayout = find(activity, "home_activity_main_menu_button_search_layout");
        View select = find(activity, "files_select");
        View viewMode = find(activity, "files_view");
        View cancel = find(activity, "files_action_cancel");
        View copy = find(activity, "files_action_copy");
        View move = find(activity, "files_action_move");
        View delete = find(activity, "files_action_delete");
        View paste = find(activity, "files_paste_here");

        if (back != null) back.setVisibility(View.GONE);
        if (header != null) {
            header.setPadding(dp(activity, 20f), header.getPaddingTop(),
                    header.getPaddingRight(), header.getPaddingBottom());
        }
        if (searchLayout != null) searchLayout.setVisibility(View.VISIBLE);
        if (select != null) select.setVisibility(View.GONE);
        if (viewMode != null) viewMode.setVisibility(View.GONE);
        if (cancel != null) cancel.setVisibility(View.GONE);
        if (copy != null) copy.setVisibility(View.GONE);
        if (move != null) move.setVisibility(View.GONE);
        if (delete != null) delete.setVisibility(View.GONE);
        if (paste != null) paste.setVisibility(View.GONE);
    }

    private static View find(Activity activity, String name) {
        int id;
        synchronized (ID_CACHE) {
            Integer cached = ID_CACHE.get(name);
            id = cached == null ? 0 : cached.intValue();
        }
        if (id == 0) {
            id = activity.getResources().getIdentifier(name, "id", activity.getPackageName());
            if (id != 0) {
                synchronized (ID_CACHE) {
                    ID_CACHE.put(name, Integer.valueOf(id));
                }
            }
        }
        return id == 0 ? null : activity.findViewById(id);
    }

    private static int dp(Activity activity, float value) {
        return Math.round(value * activity.getResources().getDisplayMetrics().density);
    }
}
