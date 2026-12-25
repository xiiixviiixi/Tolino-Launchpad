package de.telekom.epub.ui.hardcover;

import android.app.Activity;
import android.app.Dialog;
import android.content.DialogInterface;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.Window;
import android.widget.TextView;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/** Modal Hardcover options, styled like the manga settings dialog. */
final class HardcoverSettingsDialog {
    private static final String TAG = "TOLINO_HARDCOVER";

    private final Activity activity;
    private Dialog dialog;
    private View rootView;
    private TextView autoSyncButton;
    private TextView unreadButton;
    private TextView privacyButton;
    private TextView syncDesc;
    private TextView syncNowButton;
    private boolean busy = false;

    private HardcoverSettingsDialog(Activity activity) {
        this.activity = activity;
    }

    static void show(Activity activity) {
        if (activity == null || activity.isFinishing()) return;
        new HardcoverSettingsDialog(activity).open();
    }

    private void open() {
        int layout = HardcoverUi.res(activity, "dialog_hardcover_settings", "layout");
        if (layout == 0) return;
        rootView = LayoutInflater.from(activity).inflate(layout, null);
        final TextView account = (TextView) rootView.findViewById(
                HardcoverUi.id(activity, "hardcover_settings_account"));
        autoSyncButton = (TextView) rootView.findViewById(
                HardcoverUi.id(activity, "hardcover_settings_auto_sync"));
        unreadButton = (TextView) rootView.findViewById(
                HardcoverUi.id(activity, "hardcover_settings_unread"));
        privacyButton = (TextView) rootView.findViewById(
                HardcoverUi.id(activity, "hardcover_settings_privacy"));
        syncDesc = (TextView) rootView.findViewById(
                HardcoverUi.id(activity, "hardcover_settings_sync_desc"));
        syncNowButton = (TextView) rootView.findViewById(
                HardcoverUi.id(activity, "hardcover_settings_sync_now"));

        String name = HardcoverPrefs.username(activity);
        if (account != null) {
            account.setText("Signed in as "
                    + (name.length() > 0 ? name : "Hardcover account"));
        }
        View close = rootView.findViewById(HardcoverUi.id(activity, "hardcover_settings_close"));
        if (close != null) {
            close.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    dismiss();
                }
            });
        }
        if (autoSyncButton != null) {
            autoSyncButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    HardcoverPrefs.setAutoSync(activity, !HardcoverPrefs.autoSync(activity));
                    updateUi();
                }
            });
        }
        if (unreadButton != null) {
            unreadButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    HardcoverPrefs.setSyncUnread(activity, !HardcoverPrefs.syncUnread(activity));
                    updateUi();
                }
            });
        }
        if (privacyButton != null) {
            privacyButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    int next = HardcoverPrefs.privacy(activity) + 1;
                    if (next > 3) next = 1;
                    HardcoverPrefs.setPrivacy(activity, next);
                    updateUi();
                }
            });
        }
        if (syncNowButton != null) {
            syncNowButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    startSync();
                }
            });
        }

        dialog = new Dialog(activity, android.R.style.Theme_Holo_Light_Dialog);
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
        dialog.setContentView(rootView);
        dialog.setCanceledOnTouchOutside(true);
        dialog.setOnDismissListener(new DialogInterface.OnDismissListener() {
            @Override
            public void onDismiss(DialogInterface d) {
                rootView = null;
            }
        });
        try {
            dialog.show();
            Window w = dialog.getWindow();
            if (w != null) {
                w.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
                w.setGravity(Gravity.CENTER);
            }
            relayout();
        } catch (Throwable t) {
            Log.w(TAG, "settings dialog failed: " + t);
        }
        updateUi();
    }

    private void relayout() {
        if (dialog == null) return;
        Window w = dialog.getWindow();
        if (w == null) return;
        int width = activity.getResources().getDisplayMetrics().widthPixels
                - HardcoverUi.px(activity, 40f);
        int screenHeight = activity.getResources().getDisplayMetrics().heightPixels;
        try {
            DisplayMetrics real = new DisplayMetrics();
            activity.getWindowManager().getDefaultDisplay().getRealMetrics(real);
            if (real.heightPixels > screenHeight) screenHeight = real.heightPixels;
        } catch (Throwable ignored) {
        }
        w.setLayout(width, Math.round(screenHeight * 0.8f));
    }

    private void updateUi() {
        boolean auto = HardcoverPrefs.autoSync(activity);
        boolean unread = HardcoverPrefs.syncUnread(activity);
        if (autoSyncButton != null) autoSyncButton.setText(auto ? "ON" : "OFF");
        if (unreadButton != null) unreadButton.setText(unread ? "ON" : "OFF");
        if (privacyButton != null) {
            privacyButton.setText(HardcoverPrefs.privacyLabel(HardcoverPrefs.privacy(activity)));
        }
        if (syncDesc != null && !HardcoverSync.isRunning()) {
            StringBuilder sb = new StringBuilder();
            if (unread) {
                sb.append("Unread books are added as Want to Read. ");
            } else {
                sb.append("Only started and finished books are synced. ");
            }
            long last = HardcoverPrefs.lastSync(activity);
            if (last > 0) {
                String when = new SimpleDateFormat("MMM d, HH:mm", Locale.US)
                        .format(new Date(last));
                sb.append("Last sync: ").append(when).append(".");
                String lastResult = HardcoverPrefs.lastResult(activity);
                if (lastResult.length() > 0) sb.append("\n").append(lastResult);
            } else {
                sb.append("Not synced yet.");
            }
            syncDesc.setText(sb.toString());
        }
        HardcoverUi.fullRefresh(rootView, false);
    }

    private void startSync() {
        if (busy || HardcoverSync.isRunning()) return;
        if (!HardcoverPrefs.isLoggedIn(activity)) {
            if (syncDesc != null) syncDesc.setText("Not signed in.");
            return;
        }
        busy = true;
        HardcoverUi.setEnabledLook(syncNowButton, false);
        if (syncNowButton != null) syncNowButton.setText("SYNCING...");
        if (syncDesc != null) syncDesc.setText("Syncing with Hardcover...");
        HardcoverUi.fullRefresh(rootView, false);
        HardcoverSync.runAsync(activity.getApplicationContext(), new HardcoverSync.Listener() {
            @Override
            public void onDone(HardcoverSync.Result result) {
                busy = false;
                if (rootView == null || activity.isFinishing()) return;
                HardcoverUi.setEnabledLook(syncNowButton, true);
                if (syncNowButton != null) syncNowButton.setText("SYNC NOW");
                if (syncDesc != null && result != null) {
                    syncDesc.setText(result.summary == null ? "" : result.summary);
                }
                updateUi();
            }
        });
    }

    private void dismiss() {
        if (dialog != null) {
            try {
                dialog.dismiss();
            } catch (Throwable ignored) {
            }
        }
    }
}
