package de.telekom.epub.ui.game2048;

import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.util.Log;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;

/** Binds the shared Tolino Launchpad app header: back, title, clock, light, Wi-Fi, battery. */
final class Game2048Header {
    private static final String TAG = "TOLINO_2048";

    private final Activity activity;
    private final ImageView wifiIcon;
    private final ImageView batteryIcon;
    private BroadcastReceiver statusReceiver;

    Game2048Header(Activity activity) {
        this.activity = activity;
        wifiIcon = (ImageView) activity.findViewById(Game2048Ui.id(activity, "chess_wifi"));
        batteryIcon = (ImageView) activity.findViewById(Game2048Ui.id(activity, "chess_battery"));
    }

    void bind() {
        TextView title = (TextView) activity.findViewById(Game2048Ui.id(activity, "chess_header_status"));
        if (title != null) {
            title.setText("2048");
            title.setVisibility(View.VISIBLE);
        }
        ImageView back = (ImageView) activity.findViewById(Game2048Ui.id(activity, "chess_back"));
        if (back != null) {
            back.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    activity.finish();
                }
            });
        }
    }

    void resume() {
        applyLightButton();
        registerStatus();
        updateStatusIcons();
    }

    void pause() {
        if (statusReceiver != null) {
            try {
                activity.unregisterReceiver(statusReceiver);
            } catch (Throwable ignored) {}
            statusReceiver = null;
        }
    }

    private void applyLightButton() {
        try {
            Class<?> cls = Class.forName("de.telekom.epub.ui.activities.LightButton");
            cls.getMethod("apply", Activity.class).invoke(null, activity);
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
            activity.registerReceiver(statusReceiver, filter);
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
            WifiManager wm = (WifiManager) activity.getSystemService(Context.WIFI_SERVICE);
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
        setHeaderIcon(wifiIcon, name);
    }

    private void updateBatteryIcon() {
        if (batteryIcon == null) return;
        String name = "head_battery_full";
        try {
            Intent b = activity.registerReceiver(null, new IntentFilter(Intent.ACTION_BATTERY_CHANGED));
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
        setHeaderIcon(batteryIcon, name);
    }

    private void setHeaderIcon(ImageView view, String name) {
        int res = Game2048Ui.res(activity, name, "drawable");
        if (res != 0) view.setImageResource(res);
    }
}
