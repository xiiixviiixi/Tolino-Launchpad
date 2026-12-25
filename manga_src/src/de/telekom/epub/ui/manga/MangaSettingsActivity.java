package de.telekom.epub.ui.manga;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.PackageInfo;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.widget.CompoundButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.File;
import java.util.ArrayList;
import java.util.HashSet;

/**
 * Settings page with two tabs: Settings and Sources.
 * Sources uses the RakuYomi helper while it is open. The helper is stopped on
 * close unless the page was opened from Discover, or Discover is being opened
 * from this page.
 */
public final class MangaSettingsActivity extends Activity {
    private static final String TAG = "TOLINO_RAKU";
    private static final String ANILIST_TAG = "TOLINO_ANILIST";
    private static final int TAB_SETTINGS = 0;
    private static final int TAB_SOURCES = 1;
    private static final int SOURCES_PAGE_SIZE = 7;
    private static final int REFRESH_EVERY_TURNS = 4;

    private static final class SourceEntry {
        final JSONObject src;
        final boolean installed;
        final String note;

        SourceEntry(JSONObject src, boolean installed, String note) {
            this.src = src;
            this.installed = installed;
            this.note = note;
        }
    }

    private final Handler handler = new Handler(Looper.getMainLooper());

    private MangaSwipe swipe;
    private View rootView;
    private View panelSettings;
    private View panelSources;
    private LinearLayout listView;
    private TextView statusView;
    private View bottomBar;
    private View prevButton;
    private View nextButton;
    private TextView pageLabel;
    private TextView tabSettingsLabel;
    private TextView tabSourcesLabel;
    private View tabSources;
    private View discoverButton;
    private ImageView wifiIcon;
    private ImageView batteryIcon;
    private BroadcastReceiver statusReceiver;
    private MangaOnline.Listener onlineListener;
    private TextView helperStatus;
    private TextView helperActionButton;
    private CompoundButton autoDeleteButton;
    private TextView autoDeleteDesc;
    private CompoundButton sleepCoverButton;
    private TextView sleepCoverDesc;
    private TextView clearCacheButton;
    private TextView cacheDesc;
    private TextView anilistStatus;
    private TextView anilistDesc;
    private TextView anilistConnectButton;
    private TextView anilistCheckButton;
    private TextView anilistDisconnectButton;
    private String accountNotice = "";
    private boolean accountChecking = false;
    private int accountCheckGen = 0;
    private boolean cacheCleared = false;
    private boolean updatingSettings = false;
    private boolean keepBridge = false;
    private boolean openingDiscover = false;
    private boolean helperBusy = false;
    private int helperGen = 0;

    private final ArrayList<SourceEntry> sourceItems = new ArrayList<SourceEntry>();
    private JSONArray languages;
    private int tabIndex = TAB_SETTINGS;
    private int page = 0;
    private int turns = 0;
    private int bridgeGen = 0;
    private int sourceGen = 0;
    private boolean destroyed = false;
    private boolean bridgeReady = false;
    private boolean bridgeConnecting = false;
    private boolean loadingSources = false;
    private boolean actionBusy = false;

    static void show(Activity from, boolean keepBridge) {
        if (from == null || from.isFinishing()) return;
        try {
            Intent intent = new Intent();
            intent.setClassName(from, "de.telekom.epub.ui.manga.MangaSettingsActivity");
            intent.putExtra("keep_bridge", keepBridge);
            from.startActivity(intent);
        } catch (Throwable t) {
            Log.w(TAG, "settings launch failed: " + t);
        }
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        Intent launchIntent = getIntent();
        keepBridge = launchIntent != null && launchIntent.getBooleanExtra("keep_bridge", false);
        AniListStore.init(getApplicationContext());
        int layout = MangaUi.res(this, "activity_manga_settings", "layout");
        if (layout == 0) {
            Log.e(TAG, "activity_manga_settings layout missing");
            finish();
            return;
        }
        setContentView(layout);
        rootView = findViewById(MangaUi.id(this, "manga_settings_root"));
        panelSettings = findViewById(MangaUi.id(this, "manga_settings_panel_settings"));
        panelSources = findViewById(MangaUi.id(this, "manga_settings_panel_sources"));
        listView = (LinearLayout) findViewById(MangaUi.id(this, "manga_settings_list"));
        statusView = (TextView) findViewById(MangaUi.id(this, "manga_settings_status"));
        bottomBar = findViewById(MangaUi.id(this, "manga_settings_bottom"));
        prevButton = findViewById(MangaUi.id(this, "manga_settings_prev"));
        nextButton = findViewById(MangaUi.id(this, "manga_settings_next"));
        pageLabel = (TextView) findViewById(MangaUi.id(this, "manga_settings_page"));
        tabSettingsLabel = (TextView) findViewById(
                MangaUi.id(this, "manga_settings_tab_settings_label"));
        tabSourcesLabel = (TextView) findViewById(
                MangaUi.id(this, "manga_settings_tab_sources_label"));
        helperStatus = (TextView) findViewById(
                MangaUi.id(this, "manga_settings_helper_status"));
        helperActionButton = (TextView) findViewById(
                MangaUi.id(this, "manga_settings_helper_action"));
        autoDeleteButton = (CompoundButton) findViewById(
                MangaUi.id(this, "manga_settings_auto_delete"));
        autoDeleteDesc = (TextView) findViewById(
                MangaUi.id(this, "manga_settings_auto_delete_desc"));
        sleepCoverButton = (CompoundButton) findViewById(
                MangaUi.id(this, "manga_settings_sleep_cover"));
        sleepCoverDesc = (TextView) findViewById(
                MangaUi.id(this, "manga_settings_sleep_cover_desc"));
        clearCacheButton = (TextView) findViewById(
                MangaUi.id(this, "manga_settings_clear_cache"));
        cacheDesc = (TextView) findViewById(
                MangaUi.id(this, "manga_settings_cache_desc"));
        anilistStatus = (TextView) findViewById(
                MangaUi.id(this, "manga_settings_anilist_status"));
        anilistDesc = (TextView) findViewById(
                MangaUi.id(this, "manga_settings_anilist_desc"));
        anilistConnectButton = (TextView) findViewById(
                MangaUi.id(this, "manga_settings_anilist_connect"));
        anilistCheckButton = (TextView) findViewById(
                MangaUi.id(this, "manga_settings_anilist_check"));
        anilistDisconnectButton = (TextView) findViewById(
                MangaUi.id(this, "manga_settings_anilist_disconnect"));
        discoverButton = findViewById(MangaUi.id(this, "manga_settings_discover"));
        wifiIcon = (ImageView) findViewById(MangaUi.id(this, "manga_settings_wifi"));
        batteryIcon = (ImageView) findViewById(MangaUi.id(this, "manga_settings_battery"));
        swipe = new MangaSwipe(this, new MangaSwipe.Listener() {
            @Override
            public void onSwipe(int direction) {
                if (tabIndex != TAB_SOURCES) return;
                turn(direction);
            }
        });

        View back = findViewById(MangaUi.id(this, "manga_settings_back"));
        if (back != null) {
            back.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    finish();
                }
            });
        }
        View activeSettings = findViewById(MangaUi.id(this, "manga_settings_settings"));
        if (activeSettings != null) {
            activeSettings.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    finish();
                }
            });
        }
        if (discoverButton != null) {
            discoverButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    openDiscover();
                }
            });
        }
        View tabSettings = findViewById(MangaUi.id(this, "manga_settings_tab_settings"));
        if (tabSettings != null) {
            tabSettings.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    selectTab(TAB_SETTINGS);
                }
            });
        }
        tabSources = findViewById(MangaUi.id(this, "manga_settings_tab_sources"));
        if (tabSources != null) {
            tabSources.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    selectTab(TAB_SOURCES);
                }
            });
        }
        if (autoDeleteButton != null) {
            autoDeleteButton.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
                @Override
                public void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
                    if (updatingSettings) return;
                    MangaSettings.setAutoDelete(MangaSettingsActivity.this,
                            isChecked ? MangaSettings.AUTO_DELETE_EP : MangaSettings.AUTO_DELETE_OFF);
                    updateSettingsUi();
                }
            });
        }
        if (sleepCoverButton != null) {
            sleepCoverButton.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
                @Override
                public void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
                    if (updatingSettings) return;
                    MangaSettings.setSleepCover(MangaSettingsActivity.this, isChecked);
                    updateSettingsUi();
                    MangaSleepCover.onSettingChanged(getApplicationContext());
                }
            });
        }
        if (clearCacheButton != null) {
            clearCacheButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    clearCoverCache();
                }
            });
        }
        if (anilistConnectButton != null) {
            anilistConnectButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    accountCheckGen++;
                    accountChecking = false;
                    accountNotice = "";
                    renderAniListBanner();
                    AniListQrDialog.show(MangaSettingsActivity.this, new Runnable() {
                        @Override
                        public void run() {
                            if (!alive()) return;
                            accountCheckGen++;
                            accountChecking = false;
                            accountNotice = "";
                            renderAniListBanner();
                            refreshRoot();
                        }
                    });
                }
            });
        }
        if (anilistCheckButton != null) {
            anilistCheckButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    accountNotice = "";
                    verifyAniListAccount();
                }
            });
        }
        if (anilistDisconnectButton != null) {
            anilistDisconnectButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    accountCheckGen++;
                    accountChecking = false;
                    AniListStore.clearToken();
                    accountNotice = "";
                    Log.i(ANILIST_TAG, "AniList disconnected");
                    renderAniListBanner();
                    refreshRoot();
                }
            });
        }
        if (helperActionButton != null) {
            helperActionButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    onHelperAction();
                }
            });
        }
        if (prevButton != null) {
            prevButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    turn(-1);
                }
            });
        }
        if (nextButton != null) {
            nextButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    turn(1);
                }
            });
        }

        updateHelperStatus();
        updateSettingsUi();
        setupOnlineListener();
        applyOnlineState(MangaOnline.isOnline(this));
        selectTab(TAB_SETTINGS);
    }

    @Override
    protected void onResume() {
        super.onResume();
        if (destroyed) return;
        applyLightButton();
        registerStatus();
        updateStatusIcons();
        AniListSync.flushQueueAsync(getApplicationContext());
        if (onlineListener == null) setupOnlineListener();
        applyOnlineState(MangaOnline.isOnline(this));
        updateHelperStatus();
        if (AniListStore.readToken().length() > 0 && MangaOnline.isOnline(this)) {
            verifyAniListAccount();
        } else {
            renderAniListBanner();
        }
        refreshRoot();
    }

    @Override
    public boolean dispatchTouchEvent(MotionEvent ev) {
        if (swipe != null && tabIndex == TAB_SOURCES && swipe.handle(ev)) return true;
        return super.dispatchTouchEvent(ev);
    }

    @Override
    protected void onPause() {
        super.onPause();
        accountCheckGen++;
        accountChecking = false;
        if (onlineListener != null) {
            MangaOnline.unregister(onlineListener);
            onlineListener = null;
        }
        if (statusReceiver != null) {
            try {
                unregisterReceiver(statusReceiver);
            } catch (Throwable ignored) {
            }
            statusReceiver = null;
        }
    }

    @Override
    protected void onDestroy() {
        destroyed = true;
        accountCheckGen++;
        bridgeGen++;
        sourceGen++;
        helperGen++;
        if (onlineListener != null) {
            MangaOnline.unregister(onlineListener);
            onlineListener = null;
        }
        if (statusReceiver != null) {
            try {
                unregisterReceiver(statusReceiver);
            } catch (Throwable ignored) {
            }
            statusReceiver = null;
        }
        if (!keepBridge && !openingDiscover
                && RakuBridge.isInstalled(getApplicationContext())) {
            RakuBridge.stop(getApplicationContext());
        }
        super.onDestroy();
    }

    private boolean alive() {
        return !destroyed && !isFinishing();
    }

    private void refreshRoot() {
        if (rootView != null && !destroyed) EinkRefresh.fullRefresh(rootView, false);
    }

    private void openDiscover() {
        if (openingDiscover || destroyed) return;
        if (!MangaOnline.isOnline(this)) return;
        openingDiscover = true;
        try {
            Intent intent = new Intent();
            intent.setClassName(this, "de.telekom.epub.ui.manga.RakuActivity");
            intent.addFlags(Intent.FLAG_ACTIVITY_CLEAR_TOP | Intent.FLAG_ACTIVITY_SINGLE_TOP);
            startActivity(intent);
            finish();
        } catch (Throwable t) {
            openingDiscover = false;
            Log.w(TAG, "discover launch failed: " + t);
        }
    }

    private void applyLightButton() {
        try {
            Class<?> cls = Class.forName("de.telekom.epub.ui.activities.LightButton");
            cls.getMethod("apply", Activity.class).invoke(null, this);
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
                String action = intent == null ? null : intent.getAction();
                if (WifiManager.NETWORK_STATE_CHANGED_ACTION.equals(action)
                        || WifiManager.WIFI_STATE_CHANGED_ACTION.equals(action)) {
                    AniListSync.flushQueueAsync(getApplicationContext());
                }
            }
        };
        try {
            IntentFilter filter = new IntentFilter();
            filter.addAction(Intent.ACTION_BATTERY_CHANGED);
            filter.addAction(WifiManager.WIFI_STATE_CHANGED_ACTION);
            filter.addAction(WifiManager.RSSI_CHANGED_ACTION);
            filter.addAction(WifiManager.NETWORK_STATE_CHANGED_ACTION);
            registerReceiver(statusReceiver, filter);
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
            WifiManager wm = (WifiManager) getSystemService(Context.WIFI_SERVICE);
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
        } catch (Throwable ignored) {
        }
        setIcon(wifiIcon, name);
    }

    private void updateBatteryIcon() {
        if (batteryIcon == null) return;
        String name = "head_battery_full";
        try {
            Intent b = registerReceiver(null, new IntentFilter(Intent.ACTION_BATTERY_CHANGED));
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
        } catch (Throwable ignored) {
        }
        setIcon(batteryIcon, name);
    }

    private void setIcon(ImageView view, String name) {
        int res = MangaUi.res(this, name, "drawable");
        if (res != 0) view.setImageResource(res);
    }

    private void updateSettingsUi() {
        int mode = MangaSettings.autoDelete(this);
        updatingSettings = true;
        if (autoDeleteButton != null) {
            autoDeleteButton.setChecked(mode != MangaSettings.AUTO_DELETE_OFF);
        }
        if (autoDeleteDesc != null) autoDeleteDesc.setText(MangaSettings.autoDeleteDescription(mode));
        if (cacheDesc != null) {
            cacheDesc.setText(cacheCleared
                    ? "Cover cache cleared."
                    : "Remove saved manga cover images.");
        }
        boolean sleep = MangaSettings.sleepCover(this);
        if (sleepCoverButton != null) sleepCoverButton.setChecked(sleep);
        updatingSettings = false;
        if (sleepCoverDesc != null) {
            sleepCoverDesc.setText(sleep
                    ? "Show the last read manga cover on the Last read book sleep screen."
                    : "Off. Only e-books appear on the Last read book sleep screen.");
        }
        renderAniListBanner();
        refreshRoot();
    }

    private void renderAniListBanner() {
        if (anilistStatus == null && anilistDesc == null) return;
        String token = AniListStore.readToken();
        if (token.length() == 0) {
            if (anilistStatus != null) anilistStatus.setText("Not connected");
            if (anilistDesc != null) {
                anilistDesc.setText(accountNotice.length() > 0
                        ? accountNotice
                        : "Sync reading progress with AniList.");
            }
            if (anilistConnectButton != null) {
                anilistConnectButton.setText("CONNECT");
                anilistConnectButton.setVisibility(View.VISIBLE);
            }
            if (anilistCheckButton != null) anilistCheckButton.setVisibility(View.GONE);
            if (anilistDisconnectButton != null) anilistDisconnectButton.setVisibility(View.GONE);
            return;
        }
        String viewer = AniListStore.readViewerName();
        if (anilistStatus != null) {
            anilistStatus.setText(viewer.length() > 0
                    ? "Connected as " + viewer
                    : (accountChecking ? "Checking account..." : "AniList account saved"));
        }
        if (anilistDesc != null) {
            anilistDesc.setText(accountNotice.length() > 0
                    ? accountNotice
                    : "Reading progress syncs when Wi-Fi is available.");
        }
        if (anilistConnectButton != null) {
            anilistConnectButton.setText("SWITCH ACCOUNT");
            anilistConnectButton.setVisibility(View.VISIBLE);
        }
        if (anilistCheckButton != null) {
            anilistCheckButton.setVisibility(
                    accountNotice.length() > 0 && !accountChecking ? View.VISIBLE : View.GONE);
        }
        if (anilistDisconnectButton != null) anilistDisconnectButton.setVisibility(View.VISIBLE);
    }

    private void verifyAniListAccount() {
        if (accountChecking || destroyed) return;
        final String token = AniListStore.readToken();
        if (token.length() == 0) {
            renderAniListBanner();
            return;
        }
        accountChecking = true;
        final int gen = ++accountCheckGen;
        renderAniListBanner();
        AniListAuth.checkViewerAsync(token, new AniListAuth.ViewerCallback() {
            @Override
            public void onResult(final AniListAuth.ViewerResult result) {
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        if (destroyed || gen != accountCheckGen) return;
                        accountChecking = false;
                        if (!token.equals(AniListStore.readToken())) return;
                        if (result.ok) {
                            AniListStore.saveToken(token, result.name);
                            accountNotice = "";
                            Log.i(ANILIST_TAG, "AniList account verified as " + result.name);
                        } else if (result.invalidToken) {
                            AniListStore.clearToken();
                            accountNotice = result.message + " Connect again to renew access.";
                            Log.w(ANILIST_TAG, "AniList saved token was rejected");
                        } else {
                            accountNotice = result.message + " Check Wi-Fi and tap CHECK AGAIN.";
                        }
                        renderAniListBanner();
                        refreshRoot();
                    }
                });
            }
        });
    }

    private void clearCoverCache() {
        boolean ok = true;
        try {
            java.io.File dir = new java.io.File(getCacheDir(), "manga_covers");
            java.io.File[] files = dir.listFiles();
            if (files != null) {
                for (int i = 0; i < files.length; i++) {
                    if (files[i] != null && files[i].isFile() && !files[i].delete()) ok = false;
                }
            }
        } catch (Throwable t) {
            ok = false;
            Log.w(TAG, "clear cover cache failed: " + t);
        }
        cacheCleared = ok;
        updateSettingsUi();
    }

    private void updateHelperStatus() {
        if (helperStatus == null) return;
        if (helperBusy) {
            if (helperActionButton != null) {
                helperActionButton.setEnabled(false);
                helperActionButton.setClickable(false);
            }
            return;
        }
        boolean installed = RakuBridge.isInstalled(this);
        if (helperActionButton != null) {
            helperActionButton.setEnabled(true);
            helperActionButton.setClickable(true);
            helperActionButton.setText(installed ? "CHECK FOR UPDATE" : "DOWNLOAD & INSTALL");
        }
        String status;
        if (!installed) {
            status = "Not installed.\nTap DOWNLOAD & INSTALL to get it from GitHub.";
        } else {
            String version = "";
            try {
                PackageInfo pi = getPackageManager()
                        .getPackageInfo(RakuClient.BRIDGE_PKG, 0);
                if (pi.versionName != null) version = pi.versionName;
            } catch (Throwable ignored) {
            }
            status = version.length() > 0
                    ? "Installed\nVersion " + version
                    : "Installed";
        }
        helperStatus.setText(status);
    }

    private void setHelperStatus(String message) {
        if (helperActionButton != null) {
            helperActionButton.setEnabled(false);
            helperActionButton.setClickable(false);
            helperActionButton.setText("PLEASE WAIT...");
        }
        if (helperStatus != null) helperStatus.setText(message);
        refreshRoot();
    }

    private void onHelperAction() {
        if (helperBusy || destroyed) return;
        if (!MangaOnline.isOnline(this)) {
            helperStatus.setText("No connection.\nConnect to Wi-Fi to use GitHub.");
            refreshRoot();
            return;
        }
        if (!RakuBridge.isInstalled(this)) {
            startHelperDownload("Preparing helper...");
            return;
        }
        helperBusy = true;
        final int gen = ++helperGen;
        setHelperStatus("Checking GitHub for updates...");
        RakuBridge.checkForUpdate(getApplicationContext(), new RakuBridge.UpdateCallback() {
            @Override
            public void onUpdateAvailable() {
                if (!alive() || gen != helperGen) return;
                startHelperDownload("Update available. Downloading...");
            }

            @Override
            public void onUpToDate() {
                if (!alive() || gen != helperGen) return;
                helperBusy = false;
                updateHelperStatus();
                if (helperStatus != null) {
                    helperStatus.setText(helperStatus.getText() + "\nUp to date.");
                }
                refreshRoot();
            }

            @Override
            public void onError(String message) {
                if (!alive() || gen != helperGen) return;
                helperBusy = false;
                updateHelperStatus();
                if (helperStatus != null) {
                    helperStatus.setText("Could not check for updates:\n" + message);
                }
                refreshRoot();
            }
        });
    }

    private void startHelperDownload(String firstMessage) {
        helperBusy = true;
        final int gen = ++helperGen;
        setHelperStatus(firstMessage);
        RakuBridge.prepareRemoteHelper(this, new RakuBridge.Callback() {
            @Override
            public void onStatus(String message) {
                if (!alive() || gen != helperGen) return;
                if (helperStatus != null) helperStatus.setText(message);
                refreshRoot();
            }

            @Override
            public void onApkReady(File apk) {
                if (!alive() || gen != helperGen) return;
                helperBusy = false;
                if (helperActionButton != null) {
                    helperActionButton.setEnabled(true);
                    helperActionButton.setClickable(true);
                    helperActionButton.setText(RakuBridge.isInstalled(MangaSettingsActivity.this)
                            ? "CHECK FOR UPDATE" : "DOWNLOAD & INSTALL");
                }
                if (helperStatus != null) {
                    helperStatus.setText("Tap INSTALL in the Android screen to finish.\nThen return here.");
                }
                refreshRoot();
                if (!RakuBridge.launchInstaller(MangaSettingsActivity.this, apk)
                        && helperStatus != null) {
                    helperStatus.setText("Allow installation, then tap the helper button again.");
                    refreshRoot();
                }
            }

            @Override
            public void onError(String message) {
                if (!alive() || gen != helperGen) return;
                helperBusy = false;
                updateHelperStatus();
                if (helperStatus != null) {
                    helperStatus.setText("Download failed:\n" + message);
                }
                refreshRoot();
            }
        });
    }

    private void setupOnlineListener() {
        if (onlineListener != null) return;
        onlineListener = new MangaOnline.Listener() {
            @Override
            public void onOnlineChanged(boolean onlineNow) {
                applyOnlineState(onlineNow);
            }
        };
        MangaOnline.register(getApplicationContext(), onlineListener);
    }

    private void applyOnlineState(boolean onlineNow) {
        if (destroyed) return;
        if (discoverButton != null) {
            discoverButton.setVisibility(onlineNow ? View.VISIBLE : View.GONE);
            discoverButton.setClickable(onlineNow);
            discoverButton.setEnabled(onlineNow);
        }
        if (tabSources != null) {
            tabSources.setVisibility(onlineNow ? View.VISIBLE : View.GONE);
            tabSources.setClickable(onlineNow);
            tabSources.setEnabled(onlineNow);
        }
        if (!onlineNow && tabIndex == TAB_SOURCES) {
            selectTab(TAB_SETTINGS);
            return;
        }
        refreshRoot();
    }

    // ---- tabs ----

    private void selectTab(int tab) {
        if (destroyed) return;
        if (tab == TAB_SOURCES && !MangaOnline.isOnline(this)) tab = TAB_SETTINGS;
        tabIndex = tab;
        if (tabSettingsLabel != null) tabSettingsLabel.setSelected(tab == TAB_SETTINGS);
        if (tabSourcesLabel != null) tabSourcesLabel.setSelected(tab == TAB_SOURCES);
        if (tab == TAB_SETTINGS) {
            if (panelSettings != null) panelSettings.setVisibility(View.VISIBLE);
            if (panelSources != null) panelSources.setVisibility(View.GONE);
            if (bottomBar != null) bottomBar.setVisibility(View.GONE);
            updateHelperStatus();
            refreshRoot();
            return;
        }
        if (panelSettings != null) panelSettings.setVisibility(View.GONE);
        if (panelSources != null) panelSources.setVisibility(View.VISIBLE);
        if (!RakuBridge.isInstalled(this)) {
            bridgeReady = false;
            showStatus("Online helper is not installed.\n\nOpen Discover to install the helper.");
            return;
        }
        if (bridgeReady) {
            if (actionBusy) {
                showStatus("Please wait...");
            } else if (sourceItems.isEmpty()) {
                loadSources();
            } else {
                renderSources();
                refreshRoot();
            }
        } else {
            if (sourceItems.isEmpty()) showStatus("Starting online engine...");
            ensureBridge();
            refreshRoot();
        }
    }

    // ---- bridge ----

    private void ensureBridge() {
        if (!alive()) return;
        if (!MangaOnline.isOnline(this)) {
            bridgeReady = false;
            bridgeConnecting = false;
            return;
        }
        if (!RakuBridge.isInstalled(this)) {
            bridgeReady = false;
            bridgeConnecting = false;
            showStatus("Online helper is not installed.\n\nOpen Discover to install the helper.");
            return;
        }
        if (bridgeConnecting) return;
        bridgeConnecting = true;
        final int gen = ++bridgeGen;
        final Context app = getApplicationContext();
        Thread thread = new Thread(new Runnable() {
            @Override
            public void run() {
                boolean repaired = RakuBridge.repairSettings(app);
                if (RakuBridge.repairSources(app)) repaired = true;
                boolean ok = RakuClient.ping();
                if (repaired && ok) {
                    handler.post(new Runnable() {
                        @Override
                        public void run() {
                            if (!destroyed) RakuBridge.stop(app);
                        }
                    });
                    try {
                        Thread.sleep(1200L);
                    } catch (Throwable ignored) {
                    }
                    ok = false;
                }
                if (!ok) {
                    handler.post(new Runnable() {
                        @Override
                        public void run() {
                            if (destroyed || gen != bridgeGen) return;
                            if (tabIndex == TAB_SOURCES && sourceItems.isEmpty()) {
                                showStatus("Starting online engine...");
                            }
                            RakuBridge.start(app);
                        }
                    });
                    long deadline = System.currentTimeMillis() + 30000L;
                    while (!ok && !destroyed && gen == bridgeGen
                            && System.currentTimeMillis() < deadline) {
                        try {
                            Thread.sleep(450L);
                        } catch (Throwable ignored) {
                        }
                        ok = RakuClient.ping();
                    }
                }
                final boolean fok = ok;
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        bridgeConnecting = false;
                        if (!alive() || gen != bridgeGen) return;
                        if (fok) {
                            bridgeReady = true;
                            if (tabIndex == TAB_SOURCES && !actionBusy) {
                                loadSources();
                            }
                        } else {
                            bridgeReady = false;
                            if (tabIndex == TAB_SOURCES) {
                                showStatus("Could not start the online engine.\n\n"
                                        + "Make sure the helper is installed, then open Sources again to try again.");
                            }
                        }
                    }
                });
            }
        }, "RakuSettingsConnect");
        thread.setDaemon(true);
        thread.start();
    }

    // ---- sources data ----

    private boolean sourceMatches(JSONObject src, JSONArray langs) {
        JSONArray sl = src.optJSONArray("languages");
        if (sl == null || sl.length() == 0) return true;
        if (langs == null || langs.length() == 0) return true;
        for (int i = 0; i < sl.length(); i++) {
            String l = sl.optString(i, "");
            for (int j = 0; j < langs.length(); j++) {
                if (l.equalsIgnoreCase(langs.optString(j, ""))) return true;
            }
        }
        return false;
    }

    private void loadSources() {
        if (!bridgeReady || destroyed || loadingSources) return;
        loadingSources = true;
        final int gen = ++sourceGen;
        showStatus("Loading sources...");
        Thread thread = new Thread(new Runnable() {
            @Override
            public void run() {
                final RakuClient.Resp ir = RakuClient.installedSources();
                final RakuClient.Resp ar = RakuClient.availableSources();
                final JSONArray langs = RakuClient.settingsLanguages();
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        loadingSources = false;
                        if (!alive() || gen != sourceGen) return;
                        languages = langs;
                        JSONArray installed = ir.ok() ? ir.arr() : null;
                        JSONArray available = ar.ok() ? ar.arr() : null;
                        if (installed == null && available == null) {
                            showStatus("Could not load sources.\n\n" + ir.message());
                            return;
                        }
                        sourceItems.clear();
                        HashSet<String> installedIds = new HashSet<String>();
                        if (installed != null) {
                            for (int i = 0; i < installed.length(); i++) {
                                JSONObject o = installed.optJSONObject(i);
                                if (o == null) continue;
                                String id = RakuClient.str(o, "id", "");
                                if (RakuBridge.isBlockedSource(id)) continue;
                                sourceItems.add(new SourceEntry(o, true, null));
                                installedIds.add(id);
                            }
                        }
                        if (available != null) {
                            for (int i = 0; i < available.length(); i++) {
                                JSONObject o = available.optJSONObject(i);
                                if (o == null) continue;
                                String id = RakuClient.str(o, "id", "");
                                if (installedIds.contains(id)) continue;
                                if (RakuBridge.isBlockedSource(id)) continue;
                                if (!sourceMatches(o, langs)) continue;
                                sourceItems.add(new SourceEntry(o, false, null));
                            }
                        } else {
                            sourceItems.add(new SourceEntry(null, false,
                                    "Source list not loaded. Tap to retry."));
                        }
                        if (sourceItems.isEmpty()) {
                            showStatus("No sources found.");
                            return;
                        }
                        renderSources();
                        refreshRoot();
                    }
                });
            }
        }, "RakuSettingsSources");
        thread.setDaemon(true);
        thread.start();
    }

    private int pageCount(int size) {
        return Math.max(1, (size + SOURCES_PAGE_SIZE - 1) / SOURCES_PAGE_SIZE);
    }

    private void turn(int delta) {
        if (actionBusy || loadingSources || sourceItems.isEmpty()) return;
        int pages = pageCount(sourceItems.size());
        int next = page + delta;
        if (next < 0 || next >= pages) return;
        page = next;
        turns++;
        renderSources();
        EinkRefresh.fullRefresh(rootView, turns % REFRESH_EVERY_TURNS == 0);
    }

    private void showStatus(String message) {
        if (statusView != null) {
            statusView.setText(message);
            statusView.setVisibility(View.VISIBLE);
        }
        if (listView != null) listView.setVisibility(View.GONE);
        if (bottomBar != null) bottomBar.setVisibility(View.GONE);
        refreshRoot();
    }

    private void renderSources() {
        int size = sourceItems.size();
        if (size == 0) {
            showStatus("No sources found.");
            return;
        }
        int pages = pageCount(size);
        if (page >= pages) page = pages - 1;
        if (page < 0) page = 0;
        if (statusView != null) statusView.setVisibility(View.GONE);
        if (listView != null) {
            listView.setVisibility(View.VISIBLE);
            listView.removeAllViews();
        }
        if (bottomBar != null) bottomBar.setVisibility(View.VISIBLE);
        if (pageLabel != null) pageLabel.setText((page + 1) + " of " + pages);
        MangaUi.setEnabledLook(prevButton, page > 0);
        MangaUi.setEnabledLook(nextButton, page < pages - 1);

        int start = page * SOURCES_PAGE_SIZE;
        int end = Math.min(size, start + SOURCES_PAGE_SIZE);
        for (int i = start; i < end; i++) {
            final SourceEntry entry = sourceItems.get(i);
            if (entry.note != null) {
                addRow(entry.note, "INFO", "", new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        loadSources();
                    }
                });
                continue;
            }
            String name = RakuClient.str(entry.src, "name", RakuClient.str(entry.src, "id", ""));
            addRow(name, entry.installed ? "INSTALLED" : "AVAILABLE",
                    entry.installed ? "REMOVE" : "INSTALL",
                    new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            onSourceClick(entry);
                        }
                    });
        }
    }

    private void addRow(String title, String tag, String progress, View.OnClickListener click) {
        if (listView == null) return;
        int rowLayout = MangaUi.res(this, "manga_volume_row", "layout");
        if (rowLayout == 0) return;
        View row = LayoutInflater.from(this).inflate(rowLayout, listView, false);
        TextView titleView = (TextView) row.findViewById(MangaUi.id(this, "manga_row_title"));
        TextView tagView = (TextView) row.findViewById(MangaUi.id(this, "manga_row_tag"));
        TextView progressView = (TextView) row.findViewById(MangaUi.id(this, "manga_row_progress"));
        if (titleView != null) titleView.setText(title);
        if (tagView != null) {
            if (tag == null || tag.length() == 0) {
                tagView.setVisibility(View.GONE);
            } else {
                tagView.setVisibility(View.VISIBLE);
                tagView.setText(tag);
            }
        }
        if (progressView != null) progressView.setText(progress == null ? "" : progress);
        row.setOnClickListener(click);
        listView.addView(row);
    }

    // ---- source install / remove ----

    private void onSourceClick(final SourceEntry entry) {
        if (entry == null) return;
        if (entry.note != null) {
            loadSources();
            return;
        }
        if (actionBusy || entry.src == null) return;
        final String id = RakuClient.str(entry.src, "id", "");
        final String name = RakuClient.str(entry.src, "name", id);
        if (entry.installed) {
            try {
                new AlertDialog.Builder(MangaSettingsActivity.this)
                        .setTitle("Remove source?")
                        .setMessage("Remove \"" + name + "\" from online manga?")
                        .setPositiveButton("Remove", new DialogInterface.OnClickListener() {
                            @Override
                            public void onClick(DialogInterface d, int which) {
                                d.dismiss();
                                doUninstall(id, name);
                            }
                        })
                        .setNegativeButton("Cancel", null)
                        .show();
            } catch (Throwable t) {
                Log.w(TAG, "uninstall dialog failed: " + t);
            }
        } else {
            doInstall(id, name, entry.src);
        }
    }

    private void doInstall(final String id, final String name, final JSONObject src) {
        if (actionBusy) return;
        actionBusy = true;
        showStatus("Installing " + name + "...");
        final String sos = src.isNull("source_of_source") ? ""
                : RakuClient.str(src, "source_of_source", "");
        final JSONArray cachedLanguages = languages;
        Thread thread = new Thread(new Runnable() {
            @Override
            public void run() {
                JSONArray configured = cachedLanguages;
                if (configured == null || configured.length() == 0) {
                    configured = RakuClient.settingsLanguages();
                }
                RakuClient.Resp r = RakuClient.installSource(id, sos, configured);
                if (r.ok()) {
                    JSONObject o = r.obj();
                    if (o != null && "selection_required".equals(o.optString("type", ""))) {
                        JSONArray pick = pickLanguages(o.optJSONArray("languages"), configured);
                        if (pick.length() > 0) {
                            r = RakuClient.installSource(id, sos, pick);
                        }
                    }
                }
                final RakuClient.Resp fr = r;
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        actionBusy = false;
                        if (!alive()) return;
                        if (fr.ok()) {
                            loadSources();
                        } else {
                            showErrorDialog("Could not install source", fr.message());
                            loadSources();
                        }
                    }
                });
            }
        }, "RakuSettingsInstall");
        thread.setDaemon(true);
        thread.start();
    }

    private JSONArray pickLanguages(JSONArray offered, JSONArray configured) {
        JSONArray out = new JSONArray();
        if (offered == null || offered.length() == 0) return out;
        if (configured != null) {
            for (int i = 0; i < offered.length(); i++) {
                String l = offered.optString(i, "");
                for (int j = 0; j < configured.length(); j++) {
                    if (l.equalsIgnoreCase(configured.optString(j, ""))) {
                        out.put(l);
                        return out;
                    }
                }
            }
        }
        String first = offered.optString(0, "");
        if (first.length() > 0) out.put(first);
        return out;
    }

    private void doUninstall(final String id, final String name) {
        if (actionBusy) return;
        actionBusy = true;
        showStatus("Removing " + name + "...");
        Thread thread = new Thread(new Runnable() {
            @Override
            public void run() {
                final RakuClient.Resp r = RakuClient.uninstallSource(id);
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        actionBusy = false;
                        if (!alive()) return;
                        if (r.ok()) {
                            loadSources();
                        } else {
                            showErrorDialog("Could not remove source", r.message());
                            loadSources();
                        }
                    }
                });
            }
        }, "RakuSettingsUninstall");
        thread.setDaemon(true);
        thread.start();
    }

    private void showErrorDialog(String title, String message) {
        try {
            new AlertDialog.Builder(MangaSettingsActivity.this)
                    .setTitle(title)
                    .setMessage(message)
                    .setPositiveButton("OK", null)
                    .show();
        } catch (Throwable t) {
            Log.w(TAG, "dialog failed: " + t);
        }
    }
}
