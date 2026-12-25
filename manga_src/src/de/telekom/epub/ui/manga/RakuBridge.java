package de.telekom.epub.ui.manga;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.Signature;
import android.net.Uri;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.util.Log;

import java.io.BufferedInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.net.URL;
import java.net.URLConnection;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Locale;

import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLSocket;
import javax.net.ssl.SSLSocketFactory;

import org.json.JSONArray;
import org.json.JSONObject;

/** Finds, downloads, validates and installs the RakuYomi Bridge helper APK. */
final class RakuBridge {
    private static final String TAG = "TOLINO_RAKU";
    private static final String HELPER_APK = "RakuyomiBridgeHeadless-tolino.apk";
    /** Sources that hang the rakuyomi engine and lock every API call. */
    private static final String[] BLOCKED_SOURCES = {
            "multi.ehentai"
    };
    private static final String HELPER_URL =
            "https://github.com/xiiixviiixi/Tolino-Launchpad/releases/latest/download/RakuyomiBridgeHeadless.apk";
    private static final long MAX_APK_BYTES = 80L * 1024L * 1024L;
    /** Certificate SHA-256 of the official RakuYomi Bridge helper APK. */
    private static final String UPSTREAM_HELPER_CERT_SHA256 =
            "00bc5ecaaca3aa481b2431e60c1af6793bd18b3e1173534e949823f940738c9a";
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    interface Callback {
        void onStatus(String message);
        void onApkReady(File apk);
        void onError(String message);
    }

    interface UpdateCallback {
        void onUpdateAvailable();
        void onUpToDate();
        void onError(String message);
    }

    private RakuBridge() {
    }

    static boolean isInstalled(Context context) {
        if (context == null) return false;
        try {
            context.getPackageManager().getPackageInfo(RakuClient.BRIDGE_PKG, 0);
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    static void start(Context context) {
        sendLink(context, RakuClient.START_URI);
    }

    static void stop(Context context) {
        sendLink(context, RakuClient.STOP_URI);
    }

    static boolean isBlockedSource(String id) {
        if (id == null) return false;
        for (int i = 0; i < BLOCKED_SOURCES.length; i++) {
            if (BLOCKED_SOURCES[i].equalsIgnoreCase(id)) return true;
        }
        return false;
    }

    /**
     * Removes installed source files that lock up the engine (E-Hentai).
     * Returns true when a source file was deleted.
     */
    static boolean repairSources(Context context) {
        List<String> dirs = new ArrayList<String>();
        dirs.add("/storage/sdcard1/koreader/rakuyomi/sources");
        dirs.add("/sdcard/koreader/rakuyomi/sources");
        try {
            File ext = Environment.getExternalStorageDirectory();
            if (ext != null) {
                dirs.add(new File(ext, "koreader/rakuyomi/sources").getAbsolutePath());
            }
        } catch (Throwable ignored) {
        }
        boolean removed = false;
        for (int d = 0; d < dirs.size(); d++) {
            for (int b = 0; b < BLOCKED_SOURCES.length; b++) {
                String id = BLOCKED_SOURCES[b];
                String[] names = {id + ".aix", "." + id + ".source"};
                for (int n = 0; n < names.length; n++) {
                    try {
                        File f = new File(dirs.get(d), names[n]);
                        if (f.isFile() && f.delete()) removed = true;
                    } catch (Throwable t) {
                        Log.w(TAG, "source cleanup failed " + names[n] + ": " + t);
                    }
                }
            }
        }
        if (removed) Log.i(TAG, "removed incompatible source files from Bridge sources");
        return removed;
    }

    /**
     * Removes the dead tachibana-shin source list from the Bridge settings file.
     * Returns true when a settings file was changed.
     */
    static boolean repairSettings(Context context) {
        List<String> paths = new ArrayList<String>();
        paths.add("/storage/sdcard1/koreader/rakuyomi/settings.json");
        paths.add("/sdcard/koreader/rakuyomi/settings.json");
        try {
            File ext = Environment.getExternalStorageDirectory();
            if (ext != null) {
                paths.add(new File(ext, "koreader/rakuyomi/settings.json").getAbsolutePath());
            }
        } catch (Throwable ignored) {
        }
        boolean changed = false;
        for (int i = 0; i < paths.size(); i++) {
            try {
                File f = new File(paths.get(i));
                if (f.isFile() && sanitizeSettingsFile(f)) changed = true;
            } catch (Throwable t) {
                Log.w(TAG, "settings repair failed " + paths.get(i) + ": " + t);
            }
        }
        if (changed) Log.i(TAG, "removed dead source list from Bridge settings");
        return changed;
    }

    private static boolean sanitizeSettingsFile(File file) throws IOException {
        byte[] raw;
        FileInputStream in = new FileInputStream(file);
        try {
            ByteArrayOutputStream buf = new ByteArrayOutputStream();
            byte[] tmp = new byte[4096];
            int n;
            while ((n = in.read(tmp)) > 0) buf.write(tmp, 0, n);
            raw = buf.toByteArray();
        } finally {
            try { in.close(); } catch (Throwable ignored) {}
        }
        try {
            JSONObject obj = new JSONObject(new String(raw, "UTF-8"));
            JSONArray old = obj.optJSONArray("source_lists");
            if (old == null) return false;
            JSONArray neu = new JSONArray();
            boolean removed = false;
            for (int i = 0; i < old.length(); i++) {
                JSONObject item = old.optJSONObject(i);
                String url = item != null ? item.optString("url", "") : old.optString(i, "");
                if (url.contains("tachibana-shin.github.io/aidoku-sources-next")
                        || url.contains("aidoku-sources-next/index.min.json")) {
                    removed = true;
                    continue;
                }
                neu.put(item != null ? item : old.get(i));
            }
            if (!removed) return false;
            if (neu.length() == 0) {
                JSONObject fallback = new JSONObject();
                fallback.put("url", "https://aidoku-community.github.io/sources/index.min.json");
                fallback.put("type", "aidoku");
                neu.put(fallback);
            }
            obj.put("source_lists", neu);
            byte[] out = obj.toString(2).getBytes("UTF-8");
            File tmp = new File(file.getPath() + ".fix");
            FileOutputStream fos = new FileOutputStream(tmp);
            try {
                fos.write(out);
                fos.flush();
            } finally {
                try { fos.close(); } catch (Throwable ignored) {}
            }
            File bak = new File(file.getPath() + ".bak");
            if (bak.exists()) bak.delete();
            if (file.renameTo(bak)) {
                if (tmp.renameTo(file)) {
                    bak.delete();
                    return true;
                }
                bak.renameTo(file);
            }
            FileOutputStream direct = new FileOutputStream(file);
            try {
                direct.write(out);
                direct.flush();
            } finally {
                try { direct.close(); } catch (Throwable ignored) {}
            }
            tmp.delete();
            return true;
        } catch (Throwable t) {
            Log.w(TAG, "settings file not repairable: " + t);
            return false;
        }
    }

    private static void sendLink(Context context, String uri) {
        if (context == null) return;
        try {
            Intent intent = new Intent(Intent.ACTION_VIEW, Uri.parse(uri));
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            context.startActivity(intent);
        } catch (Throwable t) {
            Log.w(TAG, "bridge link failed " + uri + ": " + t);
        }
    }

    /** Checks the GitHub helper file date against the installed helper. */
    static void checkForUpdate(final Context context, final UpdateCallback cb) {
        if (context == null || cb == null) return;
        final Context app = context.getApplicationContext();
        Thread thread = new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    long remote = fetchRemoteModified(HELPER_URL);
                    PackageInfo installed = app.getPackageManager()
                            .getPackageInfo(RakuClient.BRIDGE_PKG, 0);
                    long local = installed.lastUpdateTime;
                    Log.i(TAG, "helper update check remote=" + remote + " local=" + local);
                    if (remote > local) {
                        postUpdateAvailable(cb);
                    } else {
                        postUpToDate(cb);
                    }
                } catch (Throwable t) {
                    String msg = t.getMessage() == null ? t.toString() : t.getMessage();
                    Log.w(TAG, "helper update check failed: " + msg, t);
                    postUpdateError(cb, msg);
                }
            }
        }, "RakuBridgeUpdate");
        thread.setDaemon(true);
        thread.start();
    }

    /** Runs on a worker thread; callbacks arrive on the main thread. */
    static void prepareHelper(final Activity activity, final Callback cb) {
        prepareHelper(activity, cb, true);
    }

    /** Always downloads the helper from GitHub; skips old local copies. */
    static void prepareRemoteHelper(final Activity activity, final Callback cb) {
        prepareHelper(activity, cb, false);
    }

    private static void prepareHelper(final Activity activity, final Callback cb,
            final boolean allowLocal) {
        if (activity == null || cb == null) return;
        final Context app = activity.getApplicationContext();
        Thread thread = new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    File local = allowLocal ? findLocalHelper(app) : null;
                    if (local != null) {
                        postStatus(cb, "Checking helper...");
                        validateApk(app, local);
                        postReady(cb, local);
                        return;
                    }
                    File dir = downloadFolder(app);
                    File tmp = new File(dir, HELPER_APK + ".part");
                    File dst = new File(dir, HELPER_APK);
                    if (tmp.exists()) tmp.delete();
                    postStatus(cb, "Downloading helper (about 40 MB)...");
                    downloadFile(HELPER_URL, tmp, cb);
                    validateApk(app, tmp);
                    if (dst.exists()) dst.delete();
                    if (!tmp.renameTo(dst)) {
                        throw new IOException("Cannot save helper file");
                    }
                    dst.setReadable(true, false);
                    postReady(cb, dst);
                } catch (Throwable t) {
                    String msg = t.getMessage() == null ? t.toString() : t.getMessage();
                    Log.w(TAG, "helper prepare failed: " + msg);
                    postError(cb, msg);
                }
            }
        }, "RakuBridgeHelper");
        thread.setDaemon(true);
        thread.start();
    }

    static File findLocalHelper(Context context) {
        String[] paths = {
                "/storage/sdcard1/Download/" + HELPER_APK,
                "/sdcard/Download/" + HELPER_APK,
                "/storage/sdcard1/Download/RakuyomiBridgeHeadless.apk",
                "/storage/sdcard1/" + HELPER_APK,
                "/sdcard/" + HELPER_APK
        };
        for (int i = 0; i < paths.length; i++) {
            File f = new File(paths[i]);
            if (f.isFile() && f.length() > 1024 * 1024) return f;
        }
        try {
            File ext = context.getExternalFilesDir(null);
            if (ext != null) {
                File f = new File(ext, HELPER_APK);
                if (f.isFile() && f.length() > 1024 * 1024) return f;
            }
        } catch (Throwable ignored) {
        }
        return null;
    }

    static File downloadFolder(Context context) {
        File dir = null;
        try {
            dir = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS);
        } catch (Throwable ignored) {
        }
        if (dir == null) dir = new File("/storage/sdcard1/Download");
        if (!dir.exists() && !dir.mkdirs()) {
            try {
                dir = context.getExternalFilesDir(null);
            } catch (Throwable ignored) {
            }
        }
        if (dir == null || (!dir.exists() && !dir.mkdirs())) {
            return new File("/data/local/tmp");
        }
        return dir;
    }

    /** Checks package name and that the file is signed with the launcher key. */
    static void validateApk(Context context, File apk) throws IOException {
        try {
            PackageManager pm = context.getPackageManager();
            PackageInfo archive = pm.getPackageArchiveInfo(apk.getAbsolutePath(),
                    PackageManager.GET_SIGNATURES);
            if (archive == null) {
                throw new IOException("The helper file is not a valid app.");
            }
            if (!RakuClient.BRIDGE_PKG.equals(archive.packageName)) {
                throw new IOException("The helper file has the wrong package name.");
            }
            PackageInfo installed = pm.getPackageInfo(context.getPackageName(),
                    PackageManager.GET_SIGNATURES);
            if (!sameSignatures(installed.signatures, archive.signatures)
                    && !signedByUpstreamHelper(archive.signatures)) {
                throw new IOException("The helper file is not signed with a trusted key. "
                        + "Use the Tolino helper build or the official RakuYomi Bridge helper.");
            }
        } catch (IOException e) {
            throw e;
        } catch (Throwable t) {
            throw new IOException("Could not read helper file: " + t);
        }
    }

    /** Opens the system installer if Unknown sources is on; else shows a prompt. */
    static boolean launchInstaller(Activity activity, File apk) {
        if (activity == null || apk == null || !apk.isFile()) return false;
        if (!unknownSourcesEnabled(activity)) {
            showAllowUnknownSources(activity);
            return false;
        }
        try {
            apk.setReadable(true, false);
            Intent intent = new Intent(Intent.ACTION_VIEW);
            intent.setDataAndType(Uri.fromFile(apk),
                    "application/vnd.android.package-archive");
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            intent.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            if (activity.getPackageManager().queryIntentActivities(intent, 0).isEmpty()) {
                showDialog(activity, "Cannot install",
                        "The Android package installer was not found on this device.");
                return false;
            }
            Log.i(TAG, "starting helper installer " + apk.getAbsolutePath());
            activity.startActivity(intent);
            return true;
        } catch (Throwable t) {
            Log.w(TAG, "installer launch failed: " + t);
            showDialog(activity, "Cannot install", "Could not open the installer: " + t);
            return false;
        }
    }

    private static boolean unknownSourcesEnabled(Context context) {
        try {
            return Settings.Secure.getInt(context.getContentResolver(),
                    Settings.Secure.INSTALL_NON_MARKET_APPS, 0) != 0;
        } catch (Throwable t) {
            return true;
        }
    }

    private static void showAllowUnknownSources(final Activity activity) {
        try {
            new AlertDialog.Builder(activity)
                    .setTitle("Allow installation")
                    .setMessage("To install the online manga helper, turn on "
                            + "\"Unknown sources\" in Settings > Security. Tap Open settings, "
                            + "turn it on, then return and tap INSTALL HELPER again.")
                    .setPositiveButton("Open settings", new DialogInterface.OnClickListener() {
                        @Override
                        public void onClick(DialogInterface dialog, int which) {
                            dialog.dismiss();
                            try {
                                activity.startActivity(new Intent(Settings.ACTION_SECURITY_SETTINGS));
                            } catch (Throwable t) {
                                Log.w(TAG, "security settings failed: " + t);
                            }
                        }
                    })
                    .setNegativeButton("Later", null)
                    .show();
        } catch (Throwable t) {
            Log.w(TAG, "allow sources dialog failed: " + t);
        }
    }

    private static void showDialog(Activity activity, String title, String message) {
        try {
            new AlertDialog.Builder(activity)
                    .setTitle(title)
                    .setMessage(message)
                    .setPositiveButton("OK", null)
                    .show();
        } catch (Throwable ignored) {
        }
    }

    private static boolean signedByUpstreamHelper(Signature[] sigs) {
        if (sigs == null || sigs.length == 0) return false;
        try {
            java.security.MessageDigest md = java.security.MessageDigest.getInstance("SHA-256");
            byte[] hash = md.digest(sigs[0].toByteArray());
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < hash.length; i++) {
                int v = hash[i] & 0xff;
                if (v < 16) sb.append('0');
                sb.append(Integer.toHexString(v));
            }
            return UPSTREAM_HELPER_CERT_SHA256.equals(sb.toString());
        } catch (Throwable t) {
            return false;
        }
    }

    private static boolean sameSignatures(Signature[] a, Signature[] b) {
        if (a == null || b == null || a.length == 0 || b.length == 0) return false;
        List<String> left = new ArrayList<String>();
        List<String> right = new ArrayList<String>();
        for (int i = 0; i < a.length; i++) left.add(a[i].toCharsString());
        for (int i = 0; i < b.length; i++) right.add(b[i].toCharsString());
        return left.size() == right.size() && left.containsAll(right) && right.containsAll(left);
    }

    /** Small HTTP response from our raw TLSSocket client (no SSLv3 fallback). */
    private static final class HttpResponse {
        int code;
        String lastModified;
        long contentLength = -1L;
        InputStream in;
        Socket socket;

        void close() {
            if (in != null) try { in.close(); } catch (Throwable ignored) {}
            if (socket != null) try { socket.close(); } catch (Throwable ignored) {}
        }
    }

    private static SSLSocketFactory tlsFactory() throws IOException {
        try {
            Class<?> c = Class.forName("de.telekom.epub.ui.news.Tls12SocketFactory");
            return (SSLSocketFactory) c.getMethod("get").invoke(null);
        } catch (Throwable t) {
            throw new IOException("TLS setup failed: " + t);
        }
    }

    private static String readLine(InputStream in) throws IOException {
        ByteArrayOutputStream buf = new ByteArrayOutputStream();
        int c;
        while ((c = in.read()) != -1) {
            if (c == '\n') break;
            if (c != '\r' && buf.size() < 8192) buf.write(c);
        }
        if (c == -1 && buf.size() == 0) return null;
        return new String(buf.toByteArray(), "ISO-8859-1");
    }

    /**
     * Opens a simple HTTP(S) request with our own TLS socket and follows redirects.
     * KitKat's HttpsURLConnection retries any failed handshake with SSLv3, which
     * hides the real TLS error, so we speak HTTP directly.
     */
    private static HttpResponse request(String urlStr, String method, String accept,
            int readTimeout) throws IOException {
        String currentUrl = urlStr;
        for (int redirect = 0; redirect < 8; redirect++) {
            URL u = new URL(currentUrl);
            String scheme = u.getProtocol();
            boolean https = "https".equalsIgnoreCase(scheme);
            if (!https && !"http".equalsIgnoreCase(scheme)) {
                throw new IOException("Not HTTP: " + currentUrl);
            }
            String host = u.getHost();
            int port = u.getPort() == -1 ? (https ? 443 : 80) : u.getPort();
            String file = u.getFile();
            if (file == null || file.length() == 0) file = "/";
            Socket socket = null;
            try {
                if (https) {
                    SSLSocket ssl = (SSLSocket) tlsFactory().createSocket(host, port);
                    ssl.setSoTimeout(readTimeout);
                    ssl.startHandshake();
                    if (!HttpsURLConnection.getDefaultHostnameVerifier()
                            .verify(host, ssl.getSession())) {
                        throw new IOException("Certificate does not match " + host);
                    }
                    socket = ssl;
                } else {
                    socket = new Socket();
                    socket.connect(new InetSocketAddress(host, port), 15000);
                    socket.setSoTimeout(readTimeout);
                }
                OutputStream out = socket.getOutputStream();
                String hostHeader = u.getPort() == -1 ? host : (host + ":" + port);
                String req = method + " " + file + " HTTP/1.1\r\n"
                        + "Host: " + hostHeader + "\r\n"
                        + "User-Agent: TolinoLaunchpad-Helper/1.0 (Android 4.4.2)\r\n"
                        + "Accept: " + accept + "\r\n"
                        + "Accept-Encoding: identity\r\n"
                        + "Connection: close\r\n\r\n";
                out.write(req.getBytes("ISO-8859-1"));
                out.flush();
                InputStream in = new BufferedInputStream(socket.getInputStream(), 16384);
                HttpResponse res = new HttpResponse();
                res.socket = socket;
                res.in = in;
                String status = readLine(in);
                if (status == null) throw new IOException("Empty HTTP response");
                String[] parts = status.split(" ");
                if (parts.length < 2) throw new IOException("Bad HTTP response: " + status);
                try {
                    res.code = Integer.parseInt(parts[1].trim());
                } catch (NumberFormatException e) {
                    throw new IOException("Bad HTTP response: " + status);
                }
                String location = null;
                while (true) {
                    String line = readLine(in);
                    if (line == null || line.length() == 0) break;
                    int colon = line.indexOf(':');
                    if (colon <= 0) continue;
                    String name = line.substring(0, colon).trim().toLowerCase(Locale.US);
                    String value = line.substring(colon + 1).trim();
                    if (name.equals("location")) {
                        location = value;
                    } else if (name.equals("last-modified")) {
                        res.lastModified = value;
                    } else if (name.equals("content-length")) {
                        try {
                            res.contentLength = Long.parseLong(value);
                        } catch (NumberFormatException ignored) {
                        }
                    }
                }
                if (res.code == 301 || res.code == 302 || res.code == 303
                        || res.code == 307 || res.code == 308) {
                    res.close();
                    socket = null;
                    if (location == null) throw new IOException("Redirect without location");
                    currentUrl = new URL(u, location).toString();
                    continue;
                }
                return res;
            } catch (IOException e) {
                if (socket != null) try { socket.close(); } catch (Throwable ignored) {}
                throw e;
            } catch (Throwable t) {
                if (socket != null) try { socket.close(); } catch (Throwable ignored) {}
                throw new IOException(t.getMessage() == null ? t.toString() : t.getMessage());
            }
        }
        throw new IOException("Too many redirects");
    }

    private static long fetchRemoteModified(String urlStr) throws IOException {
        HttpResponse res = request(urlStr, "HEAD", "*/*", 20000);
        try {
            if (res.code == 404) {
                throw new IOException("The helper file is not on GitHub yet (HTTP 404).");
            }
            if (res.code != 200) {
                throw new IOException("Update check failed (HTTP " + res.code + ")");
            }
            long modified = parseHttpDate(res.lastModified);
            if (modified <= 0) {
                throw new IOException("GitHub did not send the helper file date.");
            }
            return modified;
        } finally {
            res.close();
        }
    }

    private static long parseHttpDate(String value) {
        if (value == null || value.trim().length() == 0) return 0L;
        try {
            SimpleDateFormat format = new SimpleDateFormat(
                    "EEE, dd MMM yyyy HH:mm:ss zzz", Locale.US);
            Date date = format.parse(value.trim());
            return date == null ? 0L : date.getTime();
        } catch (Throwable t) {
            return 0L;
        }
    }

    private static long downloadFile(String urlStr, File dst, final Callback cb)
            throws IOException {
        HttpResponse res = request(urlStr, "GET", "application/octet-stream, */*", 30000);
        FileOutputStream out = null;
        try {
            if (res.code == 404) {
                throw new IOException("The helper file is not on GitHub yet (HTTP 404).");
            }
            if (res.code != 200) {
                throw new IOException("Download failed (HTTP " + res.code + ")");
            }
            long expected = res.contentLength;
            if (expected > MAX_APK_BYTES) throw new IOException("File too large");
            InputStream in = res.in;
            out = new FileOutputStream(dst);
            byte[] buf = new byte[16384];
            long total = 0;
            int lastPct = -1;
            int n;
            while ((n = in.read(buf)) > 0) {
                total += n;
                if (total > MAX_APK_BYTES) throw new IOException("File too large");
                out.write(buf, 0, n);
                if (expected > 0) {
                    int pct = (int) (total * 100L / expected);
                    if (pct > 100) pct = 100;
                    if (pct / 5 != lastPct) {
                        lastPct = pct / 5;
                        postStatus(cb, "Downloading helper... " + pct + "%");
                    }
                }
            }
            out.flush();
            if (total <= 0) throw new IOException("Empty file");
            if (expected > 0 && total != expected) {
                throw new IOException("Download incomplete: " + total + "/" + expected);
            }
            return total;
        } finally {
            if (out != null) try { out.close(); } catch (Throwable ignored) {}
            res.close();
        }
    }

    private static void postStatus(final Callback cb, final String msg) {
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                try {
                    cb.onStatus(msg);
                } catch (Throwable ignored) {
                }
            }
        });
    }

    private static void postReady(final Callback cb, final File apk) {
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                try {
                    cb.onApkReady(apk);
                } catch (Throwable ignored) {
                }
            }
        });
    }

    private static void postError(final Callback cb, final String msg) {
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                try {
                    cb.onError(msg);
                } catch (Throwable ignored) {
                }
            }
        });
    }

    private static void postUpdateAvailable(final UpdateCallback cb) {
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                try {
                    cb.onUpdateAvailable();
                } catch (Throwable ignored) {
                }
            }
        });
    }

    private static void postUpToDate(final UpdateCallback cb) {
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                try {
                    cb.onUpToDate();
                } catch (Throwable ignored) {
                }
            }
        });
    }

    private static void postUpdateError(final UpdateCallback cb, final String msg) {
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                try {
                    cb.onError(msg);
                } catch (Throwable ignored) {
                }
            }
        });
    }
}
