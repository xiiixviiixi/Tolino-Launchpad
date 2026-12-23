package de.telekom.epub.ui.activities.menu.settings;

import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import de.telekom.epub.ui.activities.BaseActivity;
import de.telekom.epub.ui.activities.HomeLayouts;
import de.telekom.epub.ui.activities.LayoutPreview;

/**
 * Lists the 7 home layout modes and saves the choice under home_layout_mode.
 * Extends the stock BaseActivity so the launcher app header and the stock
 * page header (application_main_menu_slimtop) look the same as in Settings.
 */
public class AppearanceActivity extends BaseActivity {
    private LinearLayout list;
    private String[] names;
    private String[] descs;

    @Override
    protected int getRootViewId() {
        return getResources().getIdentifier("appearance_root", "id", getPackageName());
    }

    @Override
    protected void onProgressDialogCancel() { }

    @Override
    protected void onWifiRequestCanceled() { }

    @Override
    protected void onWifiRequestSuccessful() { }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        int layoutId = getResources().getIdentifier("appearance_activity", "layout", getPackageName());
        if (layoutId == 0) {
            finish();
            return;
        }
        setContentView(layoutId);

        int titleId = getResources().getIdentifier("application_main_menu_slimtop_area_lable", "id", getPackageName());
        TextView title = (TextView) findViewById(titleId);
        int titleStr = getResources().getIdentifier("appearance_title", "string", getPackageName());
        if (title != null && titleStr != 0) title.setText(getString(titleStr));

        int backId = getResources().getIdentifier("application_main_menu_slimtop_button_back", "id", getPackageName());
        View back = findViewById(backId);
        if (back != null) {
            back.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) { finish(); }
            });
        }

        list = (LinearLayout) findViewById(
                getResources().getIdentifier("appearance_list", "id", getPackageName()));
        int namesId = getResources().getIdentifier("home_layout_names", "array", getPackageName());
        int descsId = getResources().getIdentifier("home_layout_descs", "array", getPackageName());
        if (namesId != 0) names = getResources().getStringArray(namesId);
        if (descsId != 0) descs = getResources().getStringArray(descsId);
        build();
    }

    private void build() {
        if (list == null || names == null) return;
        list.removeAllViews();
        final int selected = HomeLayouts.mode(this);
        int rowId = getResources().getIdentifier("appearance_row", "layout", getPackageName());
        int markId = getResources().getIdentifier("appearance_mark", "id", getPackageName());
        int previewId = getResources().getIdentifier("appearance_preview", "id", getPackageName());
        int nameId = getResources().getIdentifier("appearance_name", "id", getPackageName());
        int descId = getResources().getIdentifier("appearance_desc", "id", getPackageName());
        int checkId = getResources().getIdentifier("appearance_check", "id", getPackageName());
        int dividerId = getResources().getIdentifier("appearance_divider", "id", getPackageName());
        if (rowId == 0) return;
        for (int i = 0; i < names.length; i++) {
            final int index = i;
            View row = getLayoutInflater().inflate(rowId, list, false);
            boolean sel = (i == selected);
            View click = row;
            int rowTarget = getResources().getIdentifier("appearance_row", "id", getPackageName());
            if (rowTarget != 0) {
                View inner = row.findViewById(rowTarget);
                if (inner != null) click = inner;
            }
            View mark = row.findViewById(markId);
            LayoutPreview preview = (LayoutPreview) row.findViewById(previewId);
            TextView name = (TextView) row.findViewById(nameId);
            TextView desc = (TextView) row.findViewById(descId);
            ImageView check = (ImageView) row.findViewById(checkId);
            View divider = row.findViewById(dividerId);
            if (mark != null) mark.setVisibility(sel ? View.VISIBLE : View.INVISIBLE);
            if (preview != null) preview.setMode(i);
            if (name != null) {
                name.setText(names[i]);
                name.setTypeface(null, sel ? android.graphics.Typeface.BOLD : android.graphics.Typeface.NORMAL);
            }
            if (desc != null) desc.setText(descs != null && i < descs.length ? descs[i] : "");
            if (check != null) check.setVisibility(sel ? View.VISIBLE : View.INVISIBLE);
            if (divider != null) divider.setVisibility(i == names.length - 1 ? View.GONE : View.VISIBLE);
            list.addView(row, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            click.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    HomeLayouts.setMode(AppearanceActivity.this, index);
                    build();
                }
            });
        }
    }
}
