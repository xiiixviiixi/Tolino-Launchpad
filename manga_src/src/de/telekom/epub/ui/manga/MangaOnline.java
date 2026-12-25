package de.telekom.epub.ui.manga;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.wifi.WifiManager;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;

import java.net.InetSocketAddress;
import java.net.Socket;
import java.util.ArrayList;

/**
 * Shared online state for the manga pages.
 *
 * Checks the active network and confirms real reachability with a short TCP
 * probe to AniList. Listeners are called on the main thread. The receiver and
 * probe exist only while at least one page or dialog is listening.
 */
final class MangaOnline {
    private static final String TAG = "TOLINO_MANGA";
    private static final String PROBE_HOST = "graphql.anilist.co";
    private static final int PROBE_PORT = 443;
    private static final int PROBE_TIMEOUT_MS = 3000;
    private static final long PROBE_TTL_MS = 15000L;

    interface Listener {
        void onOnlineChanged(boolean online);
    }

    private static final Object LOCK = new Object();
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ArrayList<Listener> LISTENERS = new ArrayList<Listener>();
    private static Context appContext = null;
    private static BroadcastReceiver receiver = null;
    private static Boolean onlineState = null;
    private static boolean lastProbeOnline = false;
    private static long lastProbeAt = 0L;
    private static boolean probing = false;

    private MangaOnline() {
    }

    static boolean isNetworkConnected(Context context) {
        if (context == null) return false;
        try {
            ConnectivityManager cm = (ConnectivityManager) context.getApplicationContext()
                    .getSystemService(Context.CONNECTIVITY_SERVICE);
            if (cm == null) return false;
            NetworkInfo info = cm.getActiveNetworkInfo();
            return info != null && info.isConnected();
        } catch (Throwable t) {
            return false;
        }
    }

    /** Last known Internet state, or a quick network check before the first probe. */
    static boolean isOnline(Context context) {
        synchronized (LOCK) {
            if (onlineState != null) return onlineState;
        }
        return isNetworkConnected(context);
    }

    static void register(Context context, Listener listener) {
        if (context == null || listener == null) return;
        boolean initial;
        synchronized (LOCK) {
            if (!LISTENERS.contains(listener)) LISTENERS.add(listener);
            if (appContext == null) {
                try {
                    appContext = context.getApplicationContext();
                } catch (Throwable ignored) {
                }
                if (appContext == null) appContext = context;
            }
            if (receiver == null) registerReceiverLocked();
            boolean connected = isNetworkConnected(appContext);
            if (!connected) {
                onlineState = false;
            } else if (onlineState == null || !onlineState) {
                // Show the page while the probe confirms a fresh connection.
                onlineState = true;
                lastProbeAt = 0L;
            }
            initial = onlineState;
        }
        try {
            listener.onOnlineChanged(initial);
        } catch (Throwable ignored) {
        }
        refresh(false);
    }

    static void unregister(Listener listener) {
        if (listener == null) return;
        synchronized (LOCK) {
            LISTENERS.remove(listener);
            if (LISTENERS.isEmpty() && receiver != null) {
                try {
                    appContext.unregisterReceiver(receiver);
                } catch (Throwable ignored) {
                }
                receiver = null;
            }
        }
    }

    private static void registerReceiverLocked() {
        if (appContext == null || receiver != null) return;
        receiver = new BroadcastReceiver() {
            @Override
            public void onReceive(Context context, Intent intent) {
                refresh(true);
            }
        };
        try {
            IntentFilter filter = new IntentFilter();
            filter.addAction(ConnectivityManager.CONNECTIVITY_ACTION);
            filter.addAction(WifiManager.WIFI_STATE_CHANGED_ACTION);
            filter.addAction(WifiManager.NETWORK_STATE_CHANGED_ACTION);
            appContext.registerReceiver(receiver, filter);
        } catch (Throwable t) {
            Log.w(TAG, "online receiver failed: " + t);
            receiver = null;
        }
    }

    private static void refresh(boolean forceProbe) {
        Context context;
        synchronized (LOCK) {
            context = appContext;
        }
        if (context == null) return;
        boolean connected = isNetworkConnected(context);
        boolean changed = false;
        boolean startProbe = false;
        long now = System.currentTimeMillis();
        synchronized (LOCK) {
            boolean nextState;
            if (!connected) {
                nextState = false;
                lastProbeOnline = false;
                lastProbeAt = now;
            } else {
                boolean fresh = !forceProbe && lastProbeAt > 0
                        && now - lastProbeAt < PROBE_TTL_MS;
                if (fresh) {
                    nextState = lastProbeOnline;
                } else {
                    nextState = onlineState == null ? true : onlineState;
                    if (!probing) startProbe = true;
                }
            }
            if (onlineState == null || onlineState != nextState) {
                onlineState = nextState;
                changed = true;
            }
        }
        if (startProbe) startProbe();
        if (changed) notifyListeners();
    }

    private static void startProbe() {
        final Context context;
        synchronized (LOCK) {
            if (probing || appContext == null) return;
            probing = true;
            context = appContext;
        }
        Thread thread = new Thread(new Runnable() {
            @Override
            public void run() {
                boolean reachable = false;
                Socket socket = null;
                try {
                    socket = new Socket();
                    socket.connect(new InetSocketAddress(PROBE_HOST, PROBE_PORT),
                            PROBE_TIMEOUT_MS);
                    reachable = true;
                } catch (Throwable ignored) {
                } finally {
                    if (socket != null) {
                        try {
                            socket.close();
                        } catch (Throwable ignored) {
                        }
                    }
                }
                final boolean nextState = isNetworkConnected(context) && reachable;
                boolean changed = false;
                synchronized (LOCK) {
                    probing = false;
                    lastProbeOnline = nextState;
                    lastProbeAt = System.currentTimeMillis();
                    if (onlineState == null || onlineState != nextState) {
                        onlineState = nextState;
                        changed = true;
                    }
                }
                if (changed) notifyListeners();
            }
        }, "MangaOnlineProbe");
        thread.setDaemon(true);
        thread.start();
    }

    private static void notifyListeners() {
        final ArrayList<Listener> copy;
        final boolean value;
        synchronized (LOCK) {
            if (LISTENERS.isEmpty()) return;
            copy = new ArrayList<Listener>(LISTENERS);
            value = onlineState != null && onlineState;
        }
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                synchronized (LOCK) {
                    copy.retainAll(LISTENERS);
                }
                for (int i = 0; i < copy.size(); i++) {
                    try {
                        copy.get(i).onOnlineChanged(value);
                    } catch (Throwable ignored) {
                    }
                }
            }
        });
    }
}
