package de.telekom.epub.ui.hardcover;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.util.Log;
import android.view.View;
import android.widget.TextView;

/**
 * Wires the Hardcover row on the My accounts page and drives background sync.
 */
public final class HardcoverAccount {
    private static final String TAG = "TOLINO_HARDCOVER";
    private static final long AUTO_THROTTLE_MS = 60L * 1000L;
    private static long lastAutoAttempt = 0L;

    private HardcoverAccount() {
    }

    /** Called from AccountMenuActivity.onResume and from the login dialog, inside the launcher process. */
    public static void wire(final Activity activity) {
        if (activity == null) return;
        int rowId = HardcoverUi.id(activity, "account_menu_activity_hardcover_button");
        if (rowId == 0) return;
        View row = activity.findViewById(rowId);
        if (row == null) return;
        TextView title = (TextView) activity.findViewById(
                HardcoverUi.id(activity, "account_menu_activity_hardcover_title"));
        TextView desc = (TextView) activity.findViewById(
                HardcoverUi.id(activity, "account_menu_activity_hardcover_desc"));
        View settings = activity.findViewById(
                HardcoverUi.id(activity, "account_menu_activity_hardcover_settings"));
        final boolean in = HardcoverPrefs.isLoggedIn(activity);
        if (title != null) title.setText("Hardcover");
        if (desc != null) {
            if (in) {
                String name = HardcoverPrefs.username(activity);
                desc.setText("Connected as " + (name.length() > 0 ? name : "Hardcover")
                        + ". Tap to sign out.");
            } else {
                desc.setText("Not connected. Tap to sign in and sync books.");
            }
        }
        if (settings != null) {
            settings.setVisibility(in ? View.VISIBLE : View.GONE);
            settings.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    HardcoverSettingsDialog.show(activity);
                }
            });
        }
        row.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (HardcoverPrefs.isLoggedIn(activity)) {
                    confirmSignOut(activity);
                } else {
                    HardcoverLoginDialog.show(activity, new Runnable() {
                        @Override
                        public void run() {
                            wire(activity);
                            maybeSync(activity, true);
                        }
                    });
                }
            }
        });
    }

    /** Called from CustomLauncherHelper.setupAppBar on every Home resume. */
    public static void onHomeResume(Activity activity) {
        if (activity == null) return;
        maybeSync(activity, false);
    }

    private static void confirmSignOut(final Activity activity) {
        try {
            new AlertDialog.Builder(activity)
                    .setTitle("Sign out of Hardcover?")
                    .setMessage("Reading status and progress will stop syncing to Hardcover until you sign in again.")
                    .setPositiveButton("Sign out", new DialogInterface.OnClickListener() {
                        @Override
                        public void onClick(DialogInterface dialog, int which) {
                            dialog.dismiss();
                            HardcoverPrefs.logout(activity.getApplicationContext());
                            wire(activity);
                        }
                    })
                    .setNegativeButton("Cancel", null)
                    .show();
        } catch (Throwable t) {
            Log.w(TAG, "sign out dialog failed: " + t);
        }
    }

    private static void maybeSync(Context context, boolean force) {
        if (context == null) return;
        final Context app = context.getApplicationContext();
        if (!HardcoverPrefs.isLoggedIn(app)) return;
        if (!force && !HardcoverPrefs.autoSync(app)) return;
        if (HardcoverSync.isRunning()) return;
        if (!isWifiConnected(app)) return;
        long now = System.currentTimeMillis();
        if (!force && now - lastAutoAttempt < AUTO_THROTTLE_MS) return;
        lastAutoAttempt = now;
        HardcoverSync.runAsync(app, null);
    }

    private static boolean isWifiConnected(Context context) {
        try {
            WifiManager wm = (WifiManager) context.getSystemService(Context.WIFI_SERVICE);
            if (wm == null || !wm.isWifiEnabled()) return false;
            WifiInfo info = wm.getConnectionInfo();
            return info != null && info.getNetworkId() != -1;
        } catch (Throwable t) {
            return false;
        }
    }
}
