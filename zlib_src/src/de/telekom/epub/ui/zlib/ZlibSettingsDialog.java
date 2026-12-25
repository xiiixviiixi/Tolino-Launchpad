package de.telekom.epub.ui.zlib;

import android.app.Activity;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.util.Log;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.PopupWindow;
import android.widget.TextView;

/**
 * Profile dropdown for Z-Library, styled like the library's long-press book
 * menu. Shows the signed-in email and a sign out row. The pointer sits under
 * the profile button in the header.
 */
final class ZlibSettingsDialog {
    private static final String TAG = "TOLINO_ZLIB";
    private static final int POPUP_WIDTH_PX = 280;
    private static final int POINTER_RIGHT_PX = 17;
    private static final int POINTER_WIDTH_PX = 27;

    private final Activity activity;
    private final Runnable onChanged;
    private PopupWindow popup;
    private View rootView;

    private ZlibSettingsDialog(Activity activity, Runnable onChanged) {
        this.activity = activity;
        this.onChanged = onChanged;
    }

    static void show(Activity activity, Runnable onChanged) {
        if (activity == null || activity.isFinishing()) return;
        new ZlibSettingsDialog(activity, onChanged).open();
    }

    private void open() {
        int layout = ZlibUi.res(activity, "dialog_zlib_settings", "layout");
        if (layout == 0) return;
        rootView = LayoutInflater.from(activity).inflate(layout,
                new FrameLayout(activity), false);
        final TextView emailView = (TextView) rootView.findViewById(
                ZlibUi.id(activity, "zlib_settings_email"));
        final TextView signOut = (TextView) rootView.findViewById(
                ZlibUi.id(activity, "zlib_settings_signout"));

        final boolean in = ZlibPrefs.isSignedIn(activity);
        String email = ZlibPrefs.email(activity);
        if (emailView != null) {
            emailView.setText(in
                    ? (email.length() > 0 ? email : "Signed in")
                    : "Not signed in");
        }
        if (signOut != null) {
            signOut.setVisibility(in ? View.VISIBLE : View.GONE);
            signOut.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    ZlibPrefs.signOut(activity);
                    dismiss();
                }
            });
        }
        if (!in) {
            // Nothing to act on; keep the dropdown as a simple info card.
            if (signOut != null) signOut.setVisibility(View.GONE);
        }

        popup = new PopupWindow(rootView,
                POPUP_WIDTH_PX,
                ViewGroup.LayoutParams.WRAP_CONTENT, true);
        popup.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
        popup.setOutsideTouchable(true);
        popup.setFocusable(true);
        popup.setOnDismissListener(new PopupWindow.OnDismissListener() {
            @Override
            public void onDismiss() {
                rootView = null;
                if (onChanged != null) {
                    final Runnable cb = onChanged;
                    activity.runOnUiThread(new Runnable() {
                        @Override
                        public void run() {
                            cb.run();
                        }
                    });
                }
            }
        });

        View anchor = activity.findViewById(ZlibUi.id(activity, "zlib_settings"));
        int x;
        int y;
        if (anchor != null) {
            int[] loc = new int[2];
            anchor.getLocationOnScreen(loc);
            int anchorCenter = loc[0] + anchor.getWidth() / 2;
            int pointerCenterInPopup = POPUP_WIDTH_PX - POINTER_RIGHT_PX
                    - POINTER_WIDTH_PX / 2;
            x = anchorCenter - pointerCenterInPopup;
            y = loc[1] + anchor.getHeight() - 12;
            int screenW = activity.getResources().getDisplayMetrics().widthPixels;
            if (x + POPUP_WIDTH_PX > screenW - 8) x = screenW - 8 - POPUP_WIDTH_PX;
            if (x < 8) x = 8;
        } else {
            x = 0;
            y = 0;
        }
        try {
            popup.showAtLocation(activity.getWindow().getDecorView(),
                    Gravity.TOP | Gravity.LEFT, x, y);
            if (rootView != null) ZlibUi.fullRefresh(rootView, false);
        } catch (Throwable t) {
            Log.w(TAG, "profile dropdown failed: " + t);
        }
    }

    private void dismiss() {
        if (popup != null) {
            try {
                popup.dismiss();
                return;
            } catch (Throwable ignored) {
            }
        }
    }
}
