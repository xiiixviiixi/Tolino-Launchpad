package de.telekom.epub.ui.manga;

import android.content.Context;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;

import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.Inet4Address;
import java.net.InetAddress;
import java.net.NetworkInterface;
import java.net.ServerSocket;
import java.net.Socket;
import java.net.SocketTimeoutException;
import java.net.URLDecoder;
import java.security.SecureRandom;
import java.util.Enumeration;
import java.util.Locale;

/**
 * Phone/PC companion login for AniList.
 *
 * The phone opens a short local page on the Tolino. That page links to the
 * AniList Implicit Grant authorization page and has a box to paste the token.
 * The Tolino then checks the token with AniList, saves it to anilist_config.json
 * and shows the connected user name. No client secret is used.
 */
final class AniListAuth {
    private static final String TAG = "TOLINO_ANILIST";

    /**
     * Public AniList application Client ID. Set this before release.
     * Never put an AniList client secret in the app.
     * The Redirect URL of the AniList application must be
     * https://anilist.co/api/v2/oauth/pin
     */
    static final String PUBLIC_CLIENT_ID = "61448";

    private static final String AUTH_ENDPOINT = "https://anilist.co/api/v2/oauth/authorize";
    private static final long PAGE_LIFETIME_MS = 5L * 60L * 1000L;
    private static final int MAX_TOKEN_LENGTH = 4096;
    private static final int MAX_REQUEST_BYTES = 16384;
    private static final String SECRET_CHARS = "abcdefghjkmnpqrstuvwxyz23456789";
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private AniListAuth() {
    }

    static final class ViewerResult {
        final boolean ok;
        final String name;
        final String message;
        final boolean invalidToken;

        ViewerResult(boolean ok, String name, String message, boolean invalidToken) {
            this.ok = ok;
            this.name = name == null ? "" : name;
            this.message = message == null ? "" : message;
            this.invalidToken = invalidToken;
        }
    }

    interface ViewerCallback {
        void onResult(ViewerResult result);
    }

    interface LoginListener {
        void onStarted(String url);
        void onChecking();
        void onRejected(String message);
        void onConnected(String viewerName);
        void onExpired();
        void onError(String message);
    }

    /** Returns the configured public Client ID, or an empty string if not set. */
    static String clientId() {
        String id = cleanClientId(AniListStore.readClientId());
        if (id.length() == 0) id = cleanClientId(PUBLIC_CLIENT_ID);
        return id;
    }

    private static String cleanClientId(String raw) {
        if (raw == null) return "";
        String s = raw.trim();
        if (s.length() == 0 || s.length() > 32) return "";
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c < '0' || c > '9') return "";
        }
        return s;
    }

    static String cleanToken(String raw) {
        if (raw == null) return "";
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < raw.length(); i++) {
            char c = raw.charAt(i);
            if (!Character.isWhitespace(c) && c != '\u0000' && c != '\uFEFF') sb.append(c);
        }
        String token = sb.toString();
        if (token.regionMatches(true, 0, "Bearer", 0, 6)) {
            token = token.substring(6);
            sb.setLength(0);
            for (int i = 0; i < token.length(); i++) {
                char c = token.charAt(i);
                if (!Character.isWhitespace(c)) sb.append(c);
            }
            token = sb.toString();
        }
        if (token.length() > MAX_TOKEN_LENGTH) return "";
        return token;
    }

    static ViewerResult checkViewerBlocking(String rawToken) {
        String token = cleanToken(rawToken);
        if (token.length() == 0) {
            return new ViewerResult(false, "", "Paste the AniList token first.", true);
        }
        try {
            JSONObject viewer = AniListClient.viewer(token);
            String name = viewer == null ? "" : viewer.optString("name", "");
            name = name == null ? "" : name.trim();
            if (name.length() == 0) name = "AniList user";
            return new ViewerResult(true, name, "", false);
        } catch (AniListClient.AniListException e) {
            boolean invalid = e.kind == AniListClient.KIND_AUTH;
            String msg;
            if (invalid) {
                msg = "AniList did not accept this token. It may be invalid or expired.";
            } else if (e.kind == AniListClient.KIND_NETWORK) {
                msg = "Could not reach AniList. Check Wi-Fi and try again.";
            } else if (e.kind == AniListClient.KIND_RATE) {
                msg = "AniList is busy. Wait a minute and try again.";
            } else {
                msg = e.getMessage() == null || e.getMessage().length() == 0
                        ? "AniList returned an error." : e.getMessage();
            }
            Log.w(TAG, "AniList viewer check failed: " + msg);
            return new ViewerResult(false, "", msg, invalid);
        }
    }

    static void checkViewerAsync(final String rawToken, final ViewerCallback cb) {
        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                final ViewerResult result = checkViewerBlocking(rawToken);
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        if (cb != null) cb.onResult(result);
                    }
                });
            }
        }, "AniListViewerCheck");
        t.setDaemon(true);
        t.start();
    }

    static String localIpAddress(Context context) {
        try {
            if (context != null) {
                WifiManager wm = (WifiManager) context.getApplicationContext()
                        .getSystemService(Context.WIFI_SERVICE);
                if (wm != null && wm.isWifiEnabled()) {
                    WifiInfo info = wm.getConnectionInfo();
                    if (info != null) {
                        int ip = info.getIpAddress();
                        if (ip != 0) {
                            return String.format(Locale.US, "%d.%d.%d.%d",
                                    ip & 0xff, (ip >> 8) & 0xff,
                                    (ip >> 16) & 0xff, (ip >> 24) & 0xff);
                        }
                    }
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "Wi-Fi IP lookup failed: " + t);
        }
        try {
            Enumeration<NetworkInterface> nis = NetworkInterface.getNetworkInterfaces();
            while (nis != null && nis.hasMoreElements()) {
                NetworkInterface ni = nis.nextElement();
                if (ni == null || !ni.isUp() || ni.isLoopback()) continue;
                Enumeration<InetAddress> addrs = ni.getInetAddresses();
                while (addrs != null && addrs.hasMoreElements()) {
                    InetAddress a = addrs.nextElement();
                    if (a instanceof Inet4Address && !a.isLoopbackAddress()
                            && a.isSiteLocalAddress()) {
                        String ip = a.getHostAddress();
                        if (ip != null && ip.length() > 0) return ip;
                    }
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "Network interface IP lookup failed: " + t);
        }
        return "";
    }

    /** Starts the one-time local token page. Returns null when setup is missing. */
    static Session startLogin(final Context context, final LoginListener listener) {
        final String cid = clientId();
        if (cid.length() == 0) {
            postError(listener, "AniList Client ID is not set.\n\n"
                    + "Add your public Client ID to anilist_config.json as client_id "
                    + "or set PUBLIC_CLIENT_ID in the app.");
            return null;
        }
        final Context app = context == null ? null : context.getApplicationContext();
        AniListStore.init(app);
        final Session session = new Session(app, cid, listener);
        session.start();
        return session;
    }

    private static void postError(final LoginListener listener, final String message) {
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                if (listener != null) listener.onError(message);
            }
        });
    }

    static final class Session {
        private final Context app;
        private final String clientId;
        private final LoginListener listener;
        private final String secret;
        private volatile boolean running = true;
        private volatile boolean connected = false;
        private ServerSocket server;
        private Thread thread;

        Session(Context app, String clientId, LoginListener listener) {
            this.app = app;
            this.clientId = clientId;
            this.listener = listener;
            this.secret = randomSecret();
        }

        void start() {
            thread = new Thread(new Runnable() {
                @Override
                public void run() {
                    serve();
                }
            }, "AniListLoginPage");
            thread.setDaemon(true);
            thread.start();
        }

        void stop() {
            running = false;
            closeServer();
        }

        private void closeServer() {
            ServerSocket ss = server;
            server = null;
            if (ss != null) {
                try {
                    ss.close();
                } catch (Throwable ignored) {
                }
            }
        }

        private void serve() {
            boolean started = false;
            try {
                String ip = localIpAddress(app);
                if (ip.length() == 0) {
                    postError(listener, "Connect the Tolino to Wi-Fi first.\n\n"
                            + "The phone and the Tolino must use the same Wi-Fi network.");
                    running = false;
                    return;
                }
                ServerSocket ss = new ServerSocket(0, 4, InetAddress.getByName(ip));
                server = ss;
                if (!running) {
                    closeServer();
                    return;
                }
                ss.setSoTimeout(500);
                final String url = "http://" + ip + ":" + ss.getLocalPort() + "/" + secret;
                started = true;
                Log.i(TAG, "AniList phone token page started on port " + ss.getLocalPort());
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        if (listener != null && !connected) listener.onStarted(url);
                    }
                });
                long deadline = System.currentTimeMillis() + PAGE_LIFETIME_MS;
                while (running) {
                    if (System.currentTimeMillis() > deadline) {
                        MAIN.post(new Runnable() {
                            @Override
                            public void run() {
                                if (listener != null) listener.onExpired();
                            }
                        });
                        running = false;
                        break;
                    }
                    Socket socket;
                    try {
                        socket = ss.accept();
                    } catch (SocketTimeoutException ste) {
                        continue;
                    } catch (Throwable t) {
                        if (running) Log.w(TAG, "AniList phone page accept failed: " + t);
                        break;
                    }
                    if (socket == null) continue;
                    try {
                        handleClient(socket);
                    } catch (Throwable t) {
                        Log.w(TAG, "AniList phone page request failed: " + t);
                    } finally {
                        try {
                            socket.close();
                        } catch (Throwable ignored) {
                        }
                    }
                    if (connected) break;
                }
            } catch (Throwable t) {
                if (running) {
                    Log.w(TAG, "AniList phone page failed: " + t);
                    postError(listener, "Could not start the phone page.\n\n"
                            + "Check Wi-Fi and try again.");
                }
            } finally {
                running = false;
                closeServer();
                if (started) Log.i(TAG, "AniList phone token page stopped");
            }
        }

        private void handleClient(Socket socket) throws Exception {
            socket.setSoTimeout(8000);
            Request req = readRequest(socket.getInputStream());
            OutputStream out = socket.getOutputStream();
            if (req == null) {
                sendResponse(out, 400, htmlPage("Bad request.", null, false));
                return;
            }
            String expectedPath = "/" + secret;
            if (!expectedPath.equals(req.path)) {
                sendResponse(out, 404, htmlPage("Page not found.", null, false));
                return;
            }
            if ("GET".equalsIgnoreCase(req.method)) {
                sendResponse(out, 200, htmlPage("", null, false));
                return;
            }
            if (!"POST".equalsIgnoreCase(req.method)) {
                sendResponse(out, 405, htmlPage("Method not allowed.", null, false));
                return;
            }
            String token = formValue(req.body, "token");
            MAIN.post(new Runnable() {
                @Override
                public void run() {
                    if (listener != null) listener.onChecking();
                }
            });
            ViewerResult result = checkViewerBlocking(token);
            if (!running) {
                Log.i(TAG, "AniList login page closed during token check");
                return;
            }
            if (result.ok) {
                if (!AniListStore.saveToken(cleanToken(token), result.name)) {
                    String msg = "Could not save the token on the Tolino.";
                    sendResponse(out, 200, htmlPage(msg, null, false));
                    postRejected(msg);
                    return;
                }
                String name = result.name;
                Log.i(TAG, "AniList connected as " + name);
                sendResponse(out, 200, htmlPage("", name, true));
                connected = true;
                running = false;
                closeServer();
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        if (listener != null) listener.onConnected(result.name);
                    }
                });
                return;
            }
            sendResponse(out, 200, htmlPage(result.message, null, false));
            postRejected(result.message);
        }

        private void postRejected(final String message) {
            MAIN.post(new Runnable() {
                @Override
                public void run() {
                    if (listener != null) listener.onRejected(message);
                }
            });
        }

        private String randomSecret() {
            SecureRandom rnd = new SecureRandom();
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < 10; i++) {
                sb.append(SECRET_CHARS.charAt(rnd.nextInt(SECRET_CHARS.length())));
            }
            return sb.toString();
        }

        private String htmlPage(String error, String successName, boolean success) {
            StringBuilder b = new StringBuilder();
            b.append("<!doctype html><html><head><meta charset=\"utf-8\">")
                    .append("<meta name=\"viewport\" content=\"width=device-width,initial-scale=1\">")
                    .append("<title>AniList login</title><style>")
                    .append("body{font-family:system-ui,Arial,sans-serif;margin:0;padding:24px;background:#fff;color:#111;}")
                    .append("main{max-width:620px;margin:0 auto;}")
                    .append("h1{font-size:28px;margin:0 0 14px;}")
                    .append("p{font-size:19px;line-height:1.45;}")
                    .append("a.btn,button{display:block;box-sizing:border-box;width:100%;padding:15px 16px;margin:14px 0;")
                    .append("font-size:21px;font-weight:700;text-align:center;border:2px solid #111;")
                    .append("border-radius:0;background:#111;color:#fff;text-decoration:none;cursor:pointer;}")
                    .append("a.btn.secondary{background:#fff;color:#111;}")
                    .append("textarea{box-sizing:border-box;width:100%;height:170px;padding:12px;font-size:17px;")
                    .append("border:2px solid #111;border-radius:0;}")
                    .append(".error{border:2px solid #111;padding:12px;font-size:18px;font-weight:700;margin:12px 0;}")
                    .append(".ok{font-size:24px;font-weight:700;margin:20px 0;}")
                    .append("small{font-size:16px;color:#444;line-height:1.4;display:block;}")
                    .append("</style></head><body><main>");
            if (success) {
                b.append("<h1>Connected to AniList</h1><p class=\"ok\">Connected as ")
                        .append(esc(successName)).append("</p>")
                        .append("<p>You can close this page and return to the Tolino.</p>");
            } else {
                b.append("<h1>Connect AniList</h1>");
                if (error != null && error.length() > 0) {
                    b.append("<div class=\"error\">").append(esc(error)).append("</div>");
                }
                String url = AUTH_ENDPOINT + "?client_id=" + clientId + "&response_type=token";
                b.append("<p><strong>Step 1.</strong> Open the AniList login page on this phone or PC.</p>")
                        .append("<a class=\"btn\" href=\"").append(esc(url))
                        .append("\" target=\"_blank\" rel=\"noopener\">Open AniList login</a>")
                        .append("<p><strong>Step 2.</strong> Sign in and tap <strong>Authorize</strong>. ")
                        .append("AniList will show your personal token.</p>")
                        .append("<p><strong>Step 3.</strong> Copy the token, paste it below, and tap Save.</p>")
                        .append("<form method=\"post\" action=\"/").append(secret).append("\">")
                        .append("<textarea name=\"token\" autocomplete=\"off\" autocapitalize=\"off\" ")
                        .append("autocorrect=\"off\" spellcheck=\"false\" placeholder=\"Paste AniList token here\"></textarea>")
                        .append("<button type=\"submit\">Save token</button></form>")
                        .append("<small>Keep this page open. This address stops working after 5 minutes. ")
                        .append("The token is saved only on your Tolino.</small>");
            }
            b.append("</main></body></html>");
            return b.toString();
        }

        private static String esc(String s) {
            if (s == null) return "";
            StringBuilder b = new StringBuilder();
            for (int i = 0; i < s.length(); i++) {
                char c = s.charAt(i);
                if (c == '&') b.append("&amp;");
                else if (c == '<') b.append("&lt;");
                else if (c == '>') b.append("&gt;");
                else if (c == '"') b.append("&quot;");
                else if (c == '\'') b.append("&#39;");
                else b.append(c);
            }
            return b.toString();
        }

        private static void sendResponse(OutputStream out, int code, String html) {
            try {
                byte[] body = html.getBytes("UTF-8");
                String head = "HTTP/1.1 " + code + (code == 200 ? " OK" : " Error") + "\r\n"
                        + "Content-Type: text/html; charset=utf-8\r\n"
                        + "Cache-Control: no-store\r\n"
                        + "Connection: close\r\n"
                        + "Content-Length: " + body.length + "\r\n\r\n";
                out.write(head.getBytes("UTF-8"));
                out.write(body);
                out.flush();
            } catch (Throwable ignored) {
            }
        }

        private static final class Request {
            final String method;
            final String path;
            final String body;

            Request(String method, String path, String body) {
                this.method = method;
                this.path = path;
                this.body = body;
            }
        }

        private static Request readRequest(InputStream in) {
            try {
                ByteArrayOutputStream headerBuf = new ByteArrayOutputStream();
                int state = 0;
                while (headerBuf.size() < MAX_REQUEST_BYTES) {
                    int c = in.read();
                    if (c < 0) return null;
                    headerBuf.write(c);
                    if ((state == 0 || state == 2) && c == '\r') state++;
                    else if ((state == 1 || state == 3) && c == '\n') state++;
                    else state = (c == '\r') ? 1 : 0;
                    if (state == 4) break;
                }
                if (state != 4) return null;
                String headers = new String(headerBuf.toByteArray(), "UTF-8");
                String[] lines = headers.split("\r\n");
                if (lines.length == 0) return null;
                String[] first = lines[0].split(" ");
                if (first.length < 2) return null;
                String method = first[0];
                String path = first[1];
                int query = path.indexOf('?');
                if (query >= 0) path = path.substring(0, query);
                int contentLength = 0;
                for (int i = 1; i < lines.length; i++) {
                    String line = lines[i];
                    int colon = line.indexOf(':');
                    if (colon <= 0) continue;
                    String name = line.substring(0, colon).trim();
                    if ("Content-Length".equalsIgnoreCase(name)) {
                        try {
                            contentLength = Integer.parseInt(line.substring(colon + 1).trim());
                        } catch (Throwable ignored) {
                        }
                    }
                }
                if (contentLength < 0 || contentLength > MAX_REQUEST_BYTES) return null;
                byte[] body = new byte[contentLength];
                int got = 0;
                while (got < contentLength) {
                    int n = in.read(body, got, contentLength - got);
                    if (n <= 0) break;
                    got += n;
                }
                return new Request(method, path, new String(body, 0, got, "UTF-8"));
            } catch (Throwable t) {
                return null;
            }
        }

        private static String formValue(String body, String key) {
            if (body == null || body.length() == 0) return "";
            String[] parts = body.split("&");
            for (int i = 0; i < parts.length; i++) {
                int eq = parts[i].indexOf('=');
                String k = eq >= 0 ? parts[i].substring(0, eq) : parts[i];
                if (!key.equals(k)) continue;
                String v = eq >= 0 ? parts[i].substring(eq + 1) : "";
                try {
                    return URLDecoder.decode(v, "UTF-8");
                } catch (Throwable ignored) {
                    return v;
                }
            }
            return "";
        }
    }
}
