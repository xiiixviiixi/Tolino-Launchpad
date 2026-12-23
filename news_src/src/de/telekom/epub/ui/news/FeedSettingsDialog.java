package de.telekom.epub.ui.news;

import android.app.Dialog;
import android.content.Context;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.text.InputType;
import android.text.TextUtils;
import android.util.Log;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import java.util.ArrayList;
import java.util.Locale;

/** Full-screen settings dialog: add, edit, delete custom feeds and reset defaults. */
public final class FeedSettingsDialog {
    private static final String TAG = "TOLINO_NEWS";

    public interface Listener {
        void onFeedsChanged();
    }

    private final Context context;
    private final Listener listener;
    private final Dialog dialog;
    private final LinearLayout listBox;
    private final EditText urlField;
    private final EditText categoryField;
    private final TextView saveButton;
    private final TextView clearButton;

    private int editingIndex = -1;

    public FeedSettingsDialog(Context context, Listener listener) {
        this.context = context;
        this.listener = listener;
        this.dialog = new Dialog(context, android.R.style.Theme_Light_NoTitleBar_Fullscreen);
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);

        int layout = NewsUi.res(context, "dialog_manage_feeds", "layout");
        View root = LayoutInflater.from(context).inflate(layout, null);
        dialog.setContentView(root);

        listBox = (LinearLayout) root.findViewById(NewsUi.id(context, "news_settings_list"));
        urlField = (EditText) root.findViewById(NewsUi.id(context, "news_settings_url"));
        categoryField = (EditText) root.findViewById(NewsUi.id(context, "news_settings_category"));
        saveButton = (TextView) root.findViewById(NewsUi.id(context, "news_settings_save"));
        clearButton = (TextView) root.findViewById(NewsUi.id(context, "news_settings_clear"));

        if (urlField != null) urlField.setInputType(InputType.TYPE_CLASS_TEXT
                | InputType.TYPE_TEXT_VARIATION_URI);

        View close = root.findViewById(NewsUi.id(context, "news_settings_close"));
        if (close != null) {
            close.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    dialog.dismiss();
                }
            });
        }

        if (saveButton != null) {
            saveButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    saveFeed();
                }
            });
        }
        if (clearButton != null) {
            clearButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    clearForm();
                }
            });
        }
        View reset = root.findViewById(NewsUi.id(context, "news_settings_reset"));
        if (reset != null) {
            reset.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    FeedRepository.resetCustom(context);
                    clearForm();
                    refreshList();
                    notifyChanged();
                    toast("Default Kagi feeds restored");
                }
            });
        }

        refreshList();
        clearForm();
    }

    public void show() {
        dialog.show();
        Window w = dialog.getWindow();
        if (w != null) {
            w.setLayout(WindowManager.LayoutParams.MATCH_PARENT,
                    WindowManager.LayoutParams.MATCH_PARENT);
            w.setBackgroundDrawable(new ColorDrawable(Color.WHITE));
        }
    }

    private void refreshList() {
        if (listBox == null) return;
        listBox.removeAllViews();
        ArrayList<Feed> custom = FeedRepository.customFeeds(context);
        if (custom.isEmpty()) {
            TextView empty = new TextView(context);
            empty.setText("No custom feeds. Default Kagi feeds are active.");
            empty.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f);
            empty.setTextColor(0xFF000000);
            empty.setPadding(0, NewsUi.dp(context, 8f), 0, NewsUi.dp(context, 8f));
            listBox.addView(empty);
            return;
        }
        for (int i = 0; i < custom.size(); i++) {
            final int index = i;
            final Feed feed = custom.get(i);
            LinearLayout row = new LinearLayout(context);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setPadding(0, NewsUi.dp(context, 3f), 0, NewsUi.dp(context, 3f));

            TextView info = new TextView(context);
            info.setText(feed.category.toUpperCase(Locale.US) + " · " + feed.url);
            info.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f);
            info.setTextColor(0xFF000000);
            info.setSingleLine(true);
            info.setEllipsize(TextUtils.TruncateAt.MIDDLE);
            info.setPadding(0, NewsUi.dp(context, 12f), 0, NewsUi.dp(context, 12f));
            info.setClickable(true);
            info.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    loadForEdit(index);
                }
            });
            row.addView(info, new LinearLayout.LayoutParams(0,
                    ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

            TextView edit = makeButton("EDIT");
            edit.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    loadForEdit(index);
                }
            });
            row.addView(edit);

            TextView del = makeButton("DELETE");
            del.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    deleteAt(index);
                }
            });
            row.addView(del);

            listBox.addView(row);
        }
    }

    private TextView makeButton(String text) {
        TextView b = new TextView(context);
        b.setText(text);
        b.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12f);
        b.setTypeface(Typeface.DEFAULT_BOLD);
        b.setTextColor(0xFF000000);
        b.setGravity(Gravity.CENTER);
        b.setMinHeight(NewsUi.dp(context, 48f));
        b.setMinWidth(NewsUi.dp(context, 48f));
        b.setPadding(NewsUi.dp(context, 10f), NewsUi.dp(context, 8f),
                NewsUi.dp(context, 10f), NewsUi.dp(context, 8f));
        b.setClickable(true);
        b.setFocusable(true);
        int bg = NewsUi.res(context, "news_button_bg", "drawable");
        if (bg != 0) b.setBackgroundResource(bg);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.leftMargin = NewsUi.dp(context, 4f);
        b.setLayoutParams(lp);
        return b;
    }

    private void loadForEdit(int index) {
        ArrayList<Feed> custom = FeedRepository.customFeeds(context);
        if (index < 0 || index >= custom.size()) return;
        Feed feed = custom.get(index);
        editingIndex = index;
        if (urlField != null) urlField.setText(feed.url);
        if (categoryField != null) categoryField.setText(feed.category);
        if (saveButton != null) saveButton.setText("UPDATE FEED");
        if (clearButton != null) clearButton.setVisibility(View.VISIBLE);
    }

    private void clearForm() {
        editingIndex = -1;
        if (urlField != null) urlField.setText("");
        if (categoryField != null) categoryField.setText("");
        if (saveButton != null) saveButton.setText("ADD FEED");
        if (clearButton != null) clearButton.setVisibility(View.GONE);
    }

    private void saveFeed() {
        String url = urlField == null ? "" : urlField.getText().toString().trim();
        String cat = categoryField == null ? "" : categoryField.getText().toString().trim();
        if (url.length() == 0) {
            toast("Enter a feed URL");
            return;
        }
        if (!url.startsWith("http://") && !url.startsWith("https://")) {
            url = "https://" + url;
        }
        if (cat.length() == 0) {
            toast("Enter a category");
            return;
        }
        cat = FeedRepository.canonicalCategory(context, cat);
        if (cat.length() == 0) {
            toast("Enter a category");
            return;
        }
        ArrayList<Feed> custom = FeedRepository.customFeeds(context);
        for (int i = 0; i < custom.size(); i++) {
            if (i == editingIndex) continue;
            if (custom.get(i).url.equalsIgnoreCase(url)) {
                toast("Feed already exists");
                return;
            }
        }
        Feed feed = new Feed(cat, cat, url);
        if (editingIndex >= 0 && editingIndex < custom.size()) {
            FeedRepository.updateCustom(context, editingIndex, feed);
            toast("Feed updated");
            Log.i(TAG, "feed updated " + cat + " " + url);
        } else {
            FeedRepository.addCustom(context, feed);
            toast("Feed added");
            Log.i(TAG, "feed added " + cat + " " + url);
        }
        clearForm();
        refreshList();
        notifyChanged();
    }

    private void deleteAt(int index) {
        FeedRepository.deleteCustom(context, index);
        if (editingIndex == index) {
            clearForm();
        } else if (editingIndex > index) {
            editingIndex--;
        }
        refreshList();
        notifyChanged();
        toast("Feed deleted");
    }

    private void notifyChanged() {
        if (listener != null) listener.onFeedsChanged();
    }

    private void toast(String text) {
        Toast.makeText(context, text, Toast.LENGTH_SHORT).show();
    }
}
