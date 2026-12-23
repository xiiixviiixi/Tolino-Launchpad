package de.telekom.epub.ui.activities;

import android.app.Activity;
import android.os.IBinder;
import android.util.Log;
import android.view.View;

import java.lang.reflect.Method;

/** Opens the Android recent apps panel. */
public final class RecentApps {
    private static final String TAG = "TOLINO_RECENTS";

    private RecentApps() {
    }

    /** Shows the Recent apps icon in the shared slim header and wires it. */
    public static void installHeaderButton(final Activity activity) {
        if (activity == null) {
            return;
        }
        try {
            int id = activity.getResources().getIdentifier(
                    "application_main_menu_slimtop_button_recent", "id", activity.getPackageName());
            if (id == 0) {
                return;
            }
            View button = activity.findViewById(id);
            if (button == null) {
                return;
            }
            button.setVisibility(View.VISIBLE);
            button.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    toggle();
                }
            });
        } catch (Throwable t) {
            Log.w(TAG, "header button failed", t);
        }
    }

    public static void toggle() {
        try {
            Class<?> serviceManager = Class.forName("android.os.ServiceManager");
            Method getService = serviceManager.getMethod("getService", String.class);
            IBinder binder = (IBinder) getService.invoke(null, "statusbar");
            if (binder == null) {
                Log.w(TAG, "statusbar service is null");
                return;
            }
            Class<?> stub = Class.forName("com.android.internal.statusbar.IStatusBarService$Stub");
            Method asInterface = stub.getMethod("asInterface", IBinder.class);
            Object service = asInterface.invoke(null, binder);
            if (service == null) {
                Log.w(TAG, "statusbar interface is null");
                return;
            }
            Class<?> iface = Class.forName("com.android.internal.statusbar.IStatusBarService");
            Method toggleRecentApps = iface.getMethod("toggleRecentApps");
            toggleRecentApps.invoke(service);
        } catch (Throwable t) {
            Log.w(TAG, "toggle failed", t);
        }
    }
}
