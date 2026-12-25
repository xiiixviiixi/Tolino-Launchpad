package de.telekom.epub.ui.activities;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.ProgressDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.Signature;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.Uri;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.util.Log;
import android.view.View;
import android.widget.TextView;
import android.widget.Toast;

import de.telekom.epub.keeper.AppDataKeeper;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import java.util.ArrayList;
import java.util.List;

import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLContext;
import javax.net.ssl.TrustManagerFactory;

/**
 * GitHub release updater for Tolino Launchpad.
 *
 * On Home resume it checks the latest GitHub release of the repository at most
 * once a day (and once after each version change). A "Check for updates" row in
 * the Menu page runs the same check on demand.
 *
 * When a newer version exists it downloads the release APK, verifies the
 * package name, version and signing certificate, flushes the SD data backup,
 * and opens the Android package installer. The installer updates the app in
 * place with the same signing key, so app data is kept.
 */
public final class LauncherUpdater {
    private static final String TAG = "TOLINO_UPDATE";
    private static final String PREFS = "tolino_update";
    private static final String KEY_LAST_CHECK = "last_check";
    private static final String KEY_LAST_VERSION = "last_version";
    private static final String KEY_PENDING_VERSION = "pending_version";
    private static final String KEY_PENDING_PATH = "pending_path";
    private static final String API_URL =
            "https://api.github.com/repos/xiiixviiixi/Tolino-Launchpad/releases/latest";
    private static final String ASSET_NAME = "TolinoLaunchpad.apk";
    private static final String USER_AGENT = "TolinoLaunchpad-Updater/1.0 (Android 4.4.2)";
    private static final long CHECK_INTERVAL_MS = 24L * 60L * 60L * 1000L;
    private static final long RETRY_MS = 30L * 60L * 1000L;
    private static final long MAX_APK_BYTES = 80L * 1024L * 1024L;
    private static final long MAX_JSON_BYTES = 512L * 1024L;

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static boolean sBusy = false;
    private static boolean sDialogShowing = false;

    private LauncherUpdater() {
    }

    private interface Progress {
        void onProgress(int percent);
    }

    private static final class UpdateException extends IOException {
        UpdateException(String message) {
            super(message);
        }
    }

    /** Called from Home onResume (CustomLauncherHelper.setupAppBar). */
    public static void checkOnStart(final Activity activity) {
        if (activity == null || sBusy) {
            return;
        }
        final String current = currentVersion(activity);
        if (current == null) {
            return;
        }
        SharedPreferences prefs = activity.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
        String pendingVersion = prefs.getString(KEY_PENDING_VERSION, "");
        String pendingPath = prefs.getString(KEY_PENDING_PATH, "");
        if (pendingVersion.length() > 0 && pendingPath.length() > 0) {
            if (compareVersions(pendingVersion, current) <= 0) {
                clearPending(activity);
            } else {
                File pendingApk = new File(pendingPath);
                if (!pendingApk.isFile()) {
                    clearPending(activity);
                } else if (unknownSourcesEnabled(activity)) {
                    try {
                        validateApk(activity, pendingApk, pendingVersion, current);
                        Log.i(TAG, "pending update ready; opening installer version=" + pendingVersion);
                        clearPending(activity);
                        launchInstaller(activity, pendingApk, pendingVersion);
                        return;
                    } catch (Throwable t) {
                        Log.w(TAG, "pending update invalid: " + t);
                        clearPending(activity);
                        pendingApk.delete();
                    }
                } else {
                    showAllowUnknownSourcesDialog(activity, pendingVersion);
                    return;
                }
            }
        }
        long last = prefs.getLong(KEY_LAST_CHECK, 0L);
        String lastVersion = prefs.getString(KEY_LAST_VERSION, "");
        long now = System.currentTimeMillis();
        if (last > 0L && current.equals(lastVersion) && now >= last
                && now - last < CHECK_INTERVAL_MS) {
            return;
        }
        if (!isOnline(activity)) {
            return;
        }
        startCheck(activity, false, prefs, current);
    }

    /** Rewires the stock "Search for new version" button on Information & help. */
    public static void installInfoButton(final Activity activity) {
        if (activity == null) {
            return;
        }
        try {
            int id = activity.getResources().getIdentifier(
                    "device_info_activity_update_button", "id", activity.getPackageName());
            if (id == 0) {
                return;
            }
            View button = activity.findViewById(id);
            if (button == null) {
                return;
            }
            if (button instanceof TextView) {
                ((TextView) button).setText(
                        text(activity, "launcher_update_check_button", "Check for updates"));
            }
            button.setVisibility(View.VISIBLE);
            button.setEnabled(true);
            button.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    checkManual(activity);
                }
            });
            Log.i(TAG, "info update button hooked");
        } catch (Throwable t) {
            Log.w(TAG, "info update button hook failed: " + t);
        }
    }

    /** Called from the Information & help page "Check for updates" button. */
    public static void checkManual(final Activity activity) {
        if (activity == null) {
            return;
        }
        String title = text(activity, "launcher_update_check_button", "Check for updates");
        if (sBusy) {
            Log.i(TAG, "manual check ignored: busy");
            return;
        }
        if (!isOnline(activity)) {
            showSimpleDialog(activity, title,
                    text(activity, "launcher_update_no_connection",
                            "No internet connection. Connect to Wi-Fi and try again."));
            return;
        }
        SharedPreferences prefs = activity.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
        startCheck(activity, true, prefs, currentVersion(activity));
    }

    private static void startCheck(final Activity activity, final boolean manual,
            final SharedPreferences prefs, final String current) {
        sBusy = true;
        final ProgressDialog progress = manual ? showSpinner(activity,
                text(activity, "launcher_update_check_button", "Check for updates"),
                text(activity, "launcher_update_checking", "Checking for updates...")) : null;
        Thread thread = new Thread(new Runnable() {
            @Override
            public void run() {
                String latest = null;
                String url = null;
                String error = null;
                try {
                    String json = fetchText(API_URL, MAX_JSON_BYTES);
                    JSONObject root = new JSONObject(json);
                    latest = root.optString("tag_name", "").trim();
                    JSONArray assets = root.optJSONArray("assets");
                    String firstApk = null;
                    if (assets != null) {
                        for (int i = 0; i < assets.length(); i++) {
                            JSONObject asset = assets.optJSONObject(i);
                            if (asset == null) {
                                continue;
                            }
                            String name = asset.optString("name", "");
                            String download = asset.optString("browser_download_url", "");
                            if (download.length() == 0) {
                                continue;
                            }
                            if (name.equalsIgnoreCase(ASSET_NAME)) {
                                url = download;
                                break;
                            }
                            if (firstApk == null && name.toLowerCase().endsWith(".apk")) {
                                firstApk = download;
                            }
                        }
                    }
                    if (url == null) {
                        url = firstApk;
                    }
                    if (latest.length() == 0) {
                        throw new IOException("Missing tag_name");
                    }
                    if (url == null) {
                        throw new IOException("Missing APK asset");
                    }
                    Log.i(TAG, "check current=" + current + " latest=" + latest);
                } catch (Throwable t) {
                    error = t.getMessage() == null ? t.toString() : t.getMessage();
                    Log.w(TAG, "check failed: " + error);
                }
                final String fLatest = latest;
                final String fUrl = url;
                final String fError = error;
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        try {
                            if (progress != null) {
                                progress.dismiss();
                            }
                        } catch (Throwable ignored) {
                        }
                        sBusy = false;
                        long now = System.currentTimeMillis();
                        SharedPreferences.Editor editor = prefs.edit();
                        editor.putString(KEY_LAST_VERSION, current == null ? "" : current);
                        if (fError != null) {
                            editor.putLong(KEY_LAST_CHECK, now - CHECK_INTERVAL_MS + RETRY_MS);
                            editor.commit();
                            if (manual) {
                                showSimpleDialog(activity,
                                        text(activity, "launcher_update_check_button",
                                                "Check for updates"),
                                        text(activity, "launcher_update_error",
                                                "Could not check for updates. Check your connection and try again.")
                                                + "\n\n" + fError);
                            }
                            return;
                        }
                        editor.putLong(KEY_LAST_CHECK, now);
                        editor.commit();
                        String remote = stripV(fLatest);
                        boolean newer = compareVersions(remote, current) > 0;
                        Log.i(TAG, "result current=" + current + " remote=" + remote + " newer=" + newer);
                        if (newer) {
                            showUpdateDialog(activity, remote, fUrl, current);
                        } else if (manual) {
                            showSimpleDialog(activity,
                                    text(activity, "launcher_update_up_to_date_title", "Up to date"),
                                    text(activity, "launcher_update_up_to_date",
                                            "You have the newest version (%1$s).", current));
                        }
                    }
                });
            }
        }, "LauncherUpdater-check");
        thread.setDaemon(true);
        thread.start();
    }

    private static void showUpdateDialog(final Activity activity, final String remoteVersion,
            final String url, final String current) {
        if (activity == null || activity.isFinishing() || sDialogShowing) {
            return;
        }
        if (isDestroyed(activity)) {
            return;
        }
        try {
            sDialogShowing = true;
            AlertDialog.Builder builder = new AlertDialog.Builder(activity);
            builder.setTitle(text(activity, "launcher_update_title", "Update available"));
            builder.setMessage(text(activity, "launcher_update_message",
                    "Tolino Launchpad %1$s is available.\nYou have version %2$s.\n\n"
                            + "Your books, settings and data stay on the device.",
                    remoteVersion, current));
            builder.setPositiveButton(text(activity, "launcher_update_now", "Update"),
                    new DialogInterface.OnClickListener() {
                        @Override
                        public void onClick(DialogInterface dialog, int which) {
                            dialog.dismiss();
                            startDownload(activity, remoteVersion, url, current);
                        }
                    });
            builder.setNegativeButton(text(activity, "launcher_update_later", "Later"),
                    new DialogInterface.OnClickListener() {
                        @Override
                        public void onClick(DialogInterface dialog, int which) {
                            dialog.dismiss();
                            Log.i(TAG, "update postponed for " + remoteVersion);
                        }
                    });
            builder.setOnCancelListener(new DialogInterface.OnCancelListener() {
                @Override
                public void onCancel(DialogInterface dialog) {
                    Log.i(TAG, "update dialog canceled");
                }
            });
            AlertDialog dialog = builder.create();
            dialog.setOnDismissListener(new DialogInterface.OnDismissListener() {
                @Override
                public void onDismiss(DialogInterface dialog) {
                    sDialogShowing = false;
                }
            });
            dialog.show();
        } catch (Throwable t) {
            sDialogShowing = false;
            Log.w(TAG, "update dialog failed: " + t);
        }
    }

    private static void startDownload(final Activity activity, final String remoteVersion,
            final String url, final String current) {
        if (sBusy) {
            return;
        }
        sBusy = true;
        final ProgressDialog progress = showProgress(activity,
                text(activity, "launcher_update_title", "Update available"),
                text(activity, "launcher_update_downloading", "Downloading update %1$s...",
                        remoteVersion));
        final Context app = activity.getApplicationContext();
        Thread thread = new Thread(new Runnable() {
            @Override
            public void run() {
                String error = null;
                File verifiedApk = null;
                try {
                    File dir = Environment.getExternalStoragePublicDirectory(
                            Environment.DIRECTORY_DOWNLOADS);
                    if (dir == null) {
                        dir = new File(Environment.getExternalStorageDirectory(), "Download");
                    }
                    if (!dir.exists() && !dir.mkdirs()) {
                        dir = app.getExternalFilesDir(null);
                    }
                    if (dir == null || (!dir.exists() && !dir.mkdirs())) {
                        throw new IOException("Cannot create download folder");
                    }
                    final File tmp = new File(dir, "TolinoLaunchpad-update.apk.part");
                    File dst = new File(dir, "TolinoLaunchpad-update.apk");
                    if (tmp.exists()) {
                        tmp.delete();
                    }
                    Log.i(TAG, "download start " + url + " -> " + dst);
                    long bytes = downloadFile(url, tmp, new Progress() {
                        @Override
                        public void onProgress(final int percent) {
                            MAIN.post(new Runnable() {
                                @Override
                                public void run() {
                                    try {
                                        if (progress != null && progress.isShowing()) {
                                            progress.setProgress(percent);
                                        }
                                    } catch (Throwable ignored) {
                                    }
                                }
                            });
                        }
                    });
                    Log.i(TAG, "download done bytes=" + bytes);
                    String version = validateApk(activity, tmp, remoteVersion, current);
                    if (dst.exists()) {
                        dst.delete();
                    }
                    if (!tmp.renameTo(dst)) {
                        throw new IOException("Cannot save update file");
                    }
                    dst.setReadable(true, false);
                    verifiedApk = dst;
                    Log.i(TAG, "update file verified version=" + version);
                } catch (Throwable t) {
                    if (t instanceof UpdateException) {
                        error = t.getMessage();
                    } else {
                        String detail = t.getMessage() == null ? t.toString() : t.getMessage();
                        error = text(activity, "launcher_update_download_error",
                                "Could not download the update. Check your connection and try again.")
                                + "\n\n" + detail;
                    }
                    Log.w(TAG, "update failed: " + error);
                }
                final String fError = error;
                final File fApk = verifiedApk;
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        try {
                            if (progress != null) {
                                progress.dismiss();
                            }
                        } catch (Throwable ignored) {
                        }
                        sBusy = false;
                        if (fError != null) {
                            showSimpleDialog(activity,
                                    text(activity, "launcher_update_failed_title", "Update failed"),
                                    fError);
                            return;
                        }
                        launchInstaller(activity, fApk, remoteVersion);
                    }
                });
            }
        }, "LauncherUpdater-download");
        thread.setDaemon(true);
        thread.start();
    }

    private static String validateApk(Activity activity, File apk, String remoteVersion,
            String current) throws UpdateException {
        try {
            PackageManager pm = activity.getPackageManager();
            PackageInfo archive = pm.getPackageArchiveInfo(apk.getAbsolutePath(),
                    PackageManager.GET_SIGNATURES);
            if (archive == null) {
                throw new UpdateException(text(activity, "launcher_update_bad_file",
                        "The downloaded update file is not valid."));
            }
            if (!activity.getPackageName().equals(archive.packageName)) {
                throw new UpdateException(text(activity, "launcher_update_bad_file",
                        "The downloaded update file is not valid."));
            }
            String version = archive.versionName;
            if (version == null || compareVersions(version, remoteVersion) != 0
                    || compareVersions(version, current) <= 0) {
                throw new UpdateException("Version mismatch: file=" + version
                        + " release=" + remoteVersion + " installed=" + current);
            }
            PackageInfo installed = pm.getPackageInfo(activity.getPackageName(),
                    PackageManager.GET_SIGNATURES);
            if (!sameSignatures(installed.signatures, archive.signatures)) {
                throw new UpdateException(text(activity, "launcher_update_bad_signature",
                        "The update file is not signed with the same key as this app. "
                                + "Installation stopped to protect your data."));
            }
            return version;
        } catch (UpdateException e) {
            throw e;
        } catch (Throwable t) {
            throw new UpdateException("Invalid update file: " + t);
        }
    }

    private static void launchInstaller(Activity activity, File apk, String version) {
        if (apk == null || !apk.isFile()) {
            showSimpleDialog(activity, text(activity, "launcher_update_failed_title", "Update failed"),
                    text(activity, "launcher_update_bad_file",
                            "The downloaded update file is not valid."));
            return;
        }
        if (!unknownSourcesEnabled(activity)) {
            savePending(activity, version, apk);
            Log.i(TAG, "unknown sources disabled; asking user to enable it");
            showAllowUnknownSourcesDialog(activity, version);
            return;
        }
        clearPending(activity);
        launchVerifiedInstaller(activity, apk, version);
    }

    private static void showAllowUnknownSourcesDialog(final Activity activity, final String version) {
        if (activity == null || activity.isFinishing() || sDialogShowing || isDestroyed(activity)) {
            return;
        }
        try {
            sDialogShowing = true;
            AlertDialog.Builder builder = new AlertDialog.Builder(activity);
            builder.setTitle(text(activity, "launcher_update_allow_sources_title",
                    "Allow installation"));
            builder.setMessage(text(activity, "launcher_update_allow_sources_message",
                    "To install the update, turn on \"Unknown sources\" in Settings > Security. "
                            + "Tap Open settings, turn it on, then return to Tolino Launchpad."));
            builder.setPositiveButton(text(activity, "launcher_update_open_settings", "Open settings"),
                    new DialogInterface.OnClickListener() {
                        @Override
                        public void onClick(DialogInterface dialog, int which) {
                            dialog.dismiss();
                            try {
                                Log.i(TAG, "opening security settings for update " + version);
                                Intent intent = new Intent(Settings.ACTION_SECURITY_SETTINGS);
                                activity.startActivity(intent);
                            } catch (Throwable t) {
                                Log.w(TAG, "settings launch failed: " + t);
                            }
                        }
                    });
            builder.setNegativeButton(text(activity, "launcher_update_later", "Later"),
                    new DialogInterface.OnClickListener() {
                        @Override
                        public void onClick(DialogInterface dialog, int which) {
                            dialog.dismiss();
                            clearPending(activity);
                            Log.i(TAG, "unknown sources prompt postponed");
                        }
                    });
            AlertDialog dialog = builder.create();
            dialog.setOnDismissListener(new DialogInterface.OnDismissListener() {
                @Override
                public void onDismiss(DialogInterface dialog) {
                    sDialogShowing = false;
                }
            });
            dialog.show();
        } catch (Throwable t) {
            sDialogShowing = false;
            Log.w(TAG, "allow sources dialog failed: " + t);
        }
    }

    private static void launchVerifiedInstaller(final Activity activity, final File apk,
            final String version) {
        try {
            apk.setReadable(true, false);
            final Context app = activity.getApplicationContext();
            Thread thread = new Thread(new Runnable() {
                @Override
                public void run() {
                    try {
                        AppDataKeeper.flush(app);
                    } catch (Throwable t) {
                        Log.w(TAG, "backup flush failed: " + t);
                    }
                    MAIN.post(new Runnable() {
                        @Override
                        public void run() {
                            openInstaller(activity, apk, version);
                        }
                    });
                }
            }, "LauncherUpdater-flush");
            thread.setDaemon(true);
            thread.start();
        } catch (Throwable t) {
            Log.w(TAG, "installer launch failed: " + t);
            showSimpleDialog(activity,
                    text(activity, "launcher_update_failed_title", "Update failed"),
                    text(activity, "launcher_update_installer_missing",
                            "The package installer was not found.") + "\n\n" + t);
        }
    }

    private static void openInstaller(Activity activity, File apk, String version) {
        try {
            Intent intent = new Intent(Intent.ACTION_VIEW);
            intent.setDataAndType(Uri.fromFile(apk),
                    "application/vnd.android.package-archive");
            if (activity.getPackageManager().queryIntentActivities(intent, 0).isEmpty()) {
                showSimpleDialog(activity,
                        text(activity, "launcher_update_failed_title", "Update failed"),
                        text(activity, "launcher_update_installer_missing",
                                "The package installer was not found."));
                return;
            }
            Log.i(TAG, "starting installer: " + apk.getAbsolutePath() + " version=" + version);
            if (!activity.isFinishing()) {
                activity.startActivity(intent);
            } else {
                intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                activity.getApplicationContext().startActivity(intent);
            }
        } catch (Throwable t) {
            Log.w(TAG, "installer launch failed: " + t);
            showSimpleDialog(activity,
                    text(activity, "launcher_update_failed_title", "Update failed"),
                    text(activity, "launcher_update_installer_missing",
                            "The package installer was not found.") + "\n\n" + t);
        }
    }

    private static String fetchText(String urlStr, long maxBytes) throws IOException {
        String currentUrl = urlStr;
        for (int redirect = 0; redirect < 8; redirect++) {
            HttpURLConnection conn = null;
            try {
                URLConnection raw = new URL(currentUrl).openConnection();
                if (!(raw instanceof HttpURLConnection)) {
                    throw new IOException("Not HTTP: " + currentUrl);
                }
                conn = (HttpURLConnection) raw;
                if (conn instanceof HttpsURLConnection) {
                    applyTls((HttpsURLConnection) conn);
                }
                conn.setInstanceFollowRedirects(false);
                conn.setConnectTimeout(15000);
                conn.setReadTimeout(30000);
                conn.setRequestProperty("User-Agent", USER_AGENT);
                conn.setRequestProperty("Accept", "application/vnd.github+json, application/json, */*");
                int code = conn.getResponseCode();
                if (code == 301 || code == 302 || code == 303 || code == 307 || code == 308) {
                    String location = conn.getHeaderField("Location");
                    if (location == null) {
                        throw new IOException("Redirect without location");
                    }
                    currentUrl = new URL(new URL(currentUrl), location).toString();
                    continue;
                }
                if (code < 200 || code >= 300) {
                    throw new IOException("HTTP " + code);
                }
                InputStream in = conn.getInputStream();
                try {
                    ByteArrayOutputStream bos = new ByteArrayOutputStream();
                    byte[] buf = new byte[8192];
                    int n;
                    long total = 0;
                    while ((n = in.read(buf)) > 0) {
                        total += n;
                        if (total > maxBytes) {
                            throw new IOException("Response too large");
                        }
                        bos.write(buf, 0, n);
                    }
                    return new String(bos.toByteArray(), "UTF-8");
                } finally {
                    try {
                        in.close();
                    } catch (Throwable ignored) {
                    }
                }
            } finally {
                if (conn != null) {
                    try {
                        conn.disconnect();
                    } catch (Throwable ignored) {
                    }
                }
            }
        }
        throw new IOException("Too many redirects");
    }

    private static long downloadFile(String urlStr, File dst, Progress progress) throws IOException {
        String currentUrl = urlStr;
        for (int redirect = 0; redirect < 8; redirect++) {
            HttpURLConnection conn = null;
            try {
                URLConnection raw = new URL(currentUrl).openConnection();
                if (!(raw instanceof HttpURLConnection)) {
                    throw new IOException("Not HTTP: " + currentUrl);
                }
                conn = (HttpURLConnection) raw;
                if (conn instanceof HttpsURLConnection) {
                    applyTls((HttpsURLConnection) conn);
                }
                conn.setInstanceFollowRedirects(false);
                conn.setConnectTimeout(15000);
                conn.setReadTimeout(30000);
                conn.setRequestProperty("User-Agent", USER_AGENT);
                conn.setRequestProperty("Accept", "application/octet-stream, */*");
                int code = conn.getResponseCode();
                if (code == 301 || code == 302 || code == 303 || code == 307 || code == 308) {
                    String location = conn.getHeaderField("Location");
                    if (location == null) {
                        throw new IOException("Redirect without location");
                    }
                    currentUrl = new URL(new URL(currentUrl), location).toString();
                    continue;
                }
                if (code != 200) {
                    throw new IOException("HTTP " + code);
                }
                long expected = conn.getContentLength();
                if (expected > MAX_APK_BYTES) {
                    throw new IOException("File too large");
                }
                InputStream in = conn.getInputStream();
                FileOutputStream out = null;
                try {
                    out = new FileOutputStream(dst);
                    byte[] buf = new byte[16384];
                    long total = 0;
                    int lastPercent = -1;
                    int n;
                    while ((n = in.read(buf)) > 0) {
                        total += n;
                        if (total > MAX_APK_BYTES) {
                            throw new IOException("File too large");
                        }
                        out.write(buf, 0, n);
                        if (expected > 0 && progress != null) {
                            int percent = (int) (total * 100L / expected);
                            if (percent > 100) {
                                percent = 100;
                            }
                            if (percent != lastPercent) {
                                lastPercent = percent;
                                progress.onProgress(percent);
                            }
                        }
                    }
                    out.flush();
                    if (total <= 0) {
                        throw new IOException("Empty file");
                    }
                    if (expected > 0 && total != expected) {
                        throw new IOException("Size mismatch: " + total + "/" + expected);
                    }
                    return total;
                } finally {
                    if (out != null) {
                        try {
                            out.close();
                        } catch (Throwable ignored) {
                        }
                    }
                    try {
                        in.close();
                    } catch (Throwable ignored) {
                    }
                }
            } finally {
                if (conn != null) {
                    try {
                        conn.disconnect();
                    } catch (Throwable ignored) {
                    }
                }
            }
        }
        throw new IOException("Too many redirects");
    }

    private static void applyTls(HttpsURLConnection conn) {
        try {
            Class<?> c = Class.forName("de.telekom.epub.ui.news.Tls12SocketFactory");
            c.getMethod("apply", HttpsURLConnection.class).invoke(null, conn);
            return;
        } catch (Throwable t) {
            Log.w(TAG, "Tls12SocketFactory not available: " + t);
        }
        try {
            SSLContext ctx = SSLContext.getInstance("TLSv1.2");
            TrustManagerFactory tmf = TrustManagerFactory.getInstance(
                    TrustManagerFactory.getDefaultAlgorithm());
            tmf.init((java.security.KeyStore) null);
            ctx.init(null, tmf.getTrustManagers(), null);
            conn.setSSLSocketFactory(ctx.getSocketFactory());
        } catch (Throwable t) {
            Log.w(TAG, "TLS 1.2 setup failed: " + t);
        }
    }

    private static boolean sameSignatures(Signature[] a, Signature[] b) {
        if (a == null || b == null || a.length == 0 || b.length == 0) {
            return false;
        }
        List<String> left = new ArrayList<String>();
        List<String> right = new ArrayList<String>();
        for (int i = 0; i < a.length; i++) {
            left.add(a[i].toCharsString());
        }
        for (int i = 0; i < b.length; i++) {
            right.add(b[i].toCharsString());
        }
        return left.size() == right.size() && left.containsAll(right) && right.containsAll(left);
    }

    private static String currentVersion(Context context) {
        try {
            PackageInfo pi = context.getPackageManager().getPackageInfo(context.getPackageName(), 0);
            return pi.versionName == null ? "" : pi.versionName;
        } catch (Throwable t) {
            return null;
        }
    }

    private static boolean unknownSourcesEnabled(Context context) {
        try {
            return Settings.Secure.getInt(context.getContentResolver(),
                    Settings.Secure.INSTALL_NON_MARKET_APPS, 0) != 0;
        } catch (Throwable t) {
            Log.w(TAG, "unknown sources read failed: " + t);
            return true;
        }
    }

    private static boolean isDestroyed(Activity activity) {
        if (activity == null) {
            return true;
        }
        if (activity.isFinishing()) {
            return true;
        }
        try {
            return activity.isDestroyed();
        } catch (Throwable t) {
            return false;
        }
    }

    private static void savePending(Context context, String version, File apk) {
        try {
            context.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit()
                    .putString(KEY_PENDING_VERSION, version)
                    .putString(KEY_PENDING_PATH, apk.getAbsolutePath())
                    .commit();
        } catch (Throwable t) {
            Log.w(TAG, "save pending failed: " + t);
        }
    }

    private static void clearPending(Context context) {
        try {
            context.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit()
                    .remove(KEY_PENDING_VERSION)
                    .remove(KEY_PENDING_PATH)
                    .commit();
        } catch (Throwable t) {
            Log.w(TAG, "clear pending failed: " + t);
        }
    }

    private static boolean isOnline(Context context) {
        try {
            ConnectivityManager cm = (ConnectivityManager) context.getSystemService(
                    Context.CONNECTIVITY_SERVICE);
            NetworkInfo info = cm == null ? null : cm.getActiveNetworkInfo();
            return info != null && info.isConnected();
        } catch (Throwable t) {
            return false;
        }
    }

    private static String stripV(String version) {
        if (version == null) {
            return "";
        }
        String v = version.trim();
        if (v.startsWith("v") || v.startsWith("V")) {
            v = v.substring(1);
        }
        return v;
    }

    private static int compareVersions(String left, String right) {
        int[] a = parseVersion(left);
        int[] b = parseVersion(right);
        int len = Math.max(a.length, b.length);
        for (int i = 0; i < len; i++) {
            int x = i < a.length ? a[i] : 0;
            int y = i < b.length ? b[i] : 0;
            if (x != y) {
                return x < y ? -1 : 1;
            }
        }
        return 0;
    }

    private static int[] parseVersion(String version) {
        String v = stripV(version);
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < v.length(); i++) {
            char c = v.charAt(i);
            if ((c >= '0' && c <= '9') || c == '.') {
                sb.append(c);
            } else {
                break;
            }
        }
        String[] parts = sb.toString().split("\\.");
        int[] out = new int[parts.length];
        for (int i = 0; i < parts.length; i++) {
            try {
                out[i] = Integer.parseInt(parts[i]);
            } catch (Throwable ignored) {
                out[i] = 0;
            }
        }
        return out;
    }

    private static ProgressDialog showSpinner(Activity activity, String title, String message) {
        try {
            ProgressDialog pd = new ProgressDialog(activity);
            pd.setTitle(title);
            pd.setMessage(message);
            pd.setIndeterminate(true);
            pd.setCancelable(false);
            pd.show();
            return pd;
        } catch (Throwable t) {
            Log.w(TAG, "spinner failed: " + t);
            return null;
        }
    }

    private static ProgressDialog showProgress(Activity activity, String title, String message) {
        try {
            ProgressDialog pd = new ProgressDialog(activity);
            pd.setTitle(title);
            pd.setMessage(message);
            pd.setProgressStyle(ProgressDialog.STYLE_HORIZONTAL);
            pd.setMax(100);
            pd.setProgress(0);
            pd.setCancelable(false);
            pd.show();
            return pd;
        } catch (Throwable t) {
            Log.w(TAG, "progress dialog failed: " + t);
            return null;
        }
    }

    private static void showSimpleDialog(final Activity activity, String title, String message) {
        if (activity == null || activity.isFinishing()) {
            return;
        }
        try {
            new AlertDialog.Builder(activity)
                    .setTitle(title)
                    .setMessage(message)
                    .setPositiveButton(text(activity, "launcher_update_ok", "OK"), null)
                    .setCancelable(true)
                    .show();
        } catch (Throwable t) {
            Log.w(TAG, "dialog failed: " + t);
            try {
                Toast.makeText(activity.getApplicationContext(), message, Toast.LENGTH_LONG).show();
            } catch (Throwable ignored) {
            }
        }
    }

    private static String text(Context context, String name, String fallback, Object... args) {
        try {
            int id = context.getResources().getIdentifier(name, "string", context.getPackageName());
            if (id != 0) {
                if (args != null && args.length > 0) {
                    return context.getString(id, args);
                }
                return context.getString(id);
            }
        } catch (Throwable ignored) {
        }
        if (args != null && args.length > 0) {
            try {
                return String.format(fallback, args);
            } catch (Throwable ignored) {
            }
        }
        return fallback;
    }
}
