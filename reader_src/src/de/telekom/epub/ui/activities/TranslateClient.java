package de.telekom.epub.ui.activities;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.InetAddress;
import java.net.Socket;
import java.net.URL;
import java.net.URLEncoder;
import java.security.KeyManagementException;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLSocket;
import javax.net.ssl.SSLSocketFactory;

import org.json.JSONArray;

/** Small client for Google Translate (the same service KOReader uses). */
final class TranslateClient {
    private static final int MAX_CACHE = 32;
    private static final LinkedHashMap<String, String> CACHE = new LinkedHashMap<String, String>(16, 0.75f, true) {
        @Override
        protected boolean removeEldestEntry(Map.Entry<String, String> eldest) {
            return size() > MAX_CACHE;
        }
    };
    private static SSLSocketFactory tlsFactory;

    private TranslateClient() {}

    static synchronized void clearCache() {
        CACHE.clear();
    }

    static String translate(String text, String targetLang) throws IOException {
        if (text == null || text.trim().isEmpty()) throw new IOException("empty text");
        if (targetLang == null || targetLang.isEmpty()) targetLang = "en";
        String key = targetLang + "\n" + text;
        synchronized (TranslateClient.class) {
            String hit = CACHE.get(key);
            if (hit != null) return hit;
        }
        String q = text;
        if (q.length() > 2000) q = q.substring(0, 2000);
        String urlStr = "https://translate.googleapis.com/translate_a/single?client=gtx&sl=auto&tl="
                + URLEncoder.encode(targetLang, "UTF-8")
                + "&dt=t&q=" + URLEncoder.encode(q, "UTF-8");
        HttpURLConnection conn = null;
        try {
            URL url = new URL(urlStr);
            conn = (HttpURLConnection) url.openConnection();
            if (conn instanceof HttpsURLConnection) {
                ((HttpsURLConnection) conn).setSSLSocketFactory(tls12Factory());
            }
            conn.setConnectTimeout(9000);
            conn.setReadTimeout(9000);
            conn.setRequestProperty("User-Agent", "Mozilla/5.0 (Linux; Android 4.4.2)");
            int code = conn.getResponseCode();
            InputStream in = (code >= 200 && code < 300) ? conn.getInputStream() : conn.getErrorStream();
            String body = new String(readAll(in), "UTF-8");
            if (code < 200 || code >= 300) throw new IOException("HTTP " + code);
            String out = parseResponse(body);
            if (out == null || out.isEmpty()) throw new IOException("empty translation");
            synchronized (TranslateClient.class) {
                CACHE.put(key, out);
            }
            return out;
        } finally {
            if (conn != null) try { conn.disconnect(); } catch (Throwable ignored) {}
        }
    }

    private static String parseResponse(String body) {
        try {
            JSONArray root = new JSONArray(body);
            JSONArray segs = root.optJSONArray(0);
            if (segs == null) return null;
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < segs.length(); i++) {
                JSONArray seg = segs.optJSONArray(i);
                if (seg == null || seg.length() == 0) continue;
                String s = seg.optString(0, "");
                if (s != null) sb.append(s);
            }
            return sb.toString();
        } catch (Throwable t) {
            return null;
        }
    }

    private static byte[] readAll(InputStream in) throws IOException {
        if (in == null) return new byte[0];
        try {
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] buf = new byte[4096];
            int n;
            while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
            return out.toByteArray();
        } finally {
            try { in.close(); } catch (IOException ignored) {}
        }
    }

    static synchronized SSLSocketFactory tls12Factory() throws IOException {
        if (tlsFactory != null) return tlsFactory;
        try {
            SSLContext ctx = SSLContext.getInstance("TLS");
            ctx.init(null, null, null);
            tlsFactory = new TlsEnabledFactory(ctx.getSocketFactory());
            return tlsFactory;
        } catch (NoSuchAlgorithmException e) {
            throw new IOException("TLS not available");
        } catch (KeyManagementException e) {
            throw new IOException("TLS init failed");
        }
    }

    /** Enables TLS 1.2 on Android 4.4, where it is off by default. */
    private static final class TlsEnabledFactory extends SSLSocketFactory {
        private final SSLSocketFactory delegate;

        TlsEnabledFactory(SSLSocketFactory delegate) {
            this.delegate = delegate;
        }

        private Socket enable(Socket s) {
            if (s instanceof SSLSocket) {
                SSLSocket ssl = (SSLSocket) s;
                try {
                    String[] supported = ssl.getSupportedProtocols();
                    List<String> use = new ArrayList<String>();
                    for (int i = 0; i < supported.length; i++) {
                        String p = supported[i];
                        if ("TLSv1.2".equals(p) || "TLSv1.1".equals(p) || "TLSv1".equals(p)) use.add(p);
                    }
                    if (!use.isEmpty()) ssl.setEnabledProtocols(use.toArray(new String[use.size()]));
                } catch (Throwable ignored) {}
            }
            return s;
        }

        @Override
        public String[] getDefaultCipherSuites() {
            return delegate.getDefaultCipherSuites();
        }

        @Override
        public String[] getSupportedCipherSuites() {
            return delegate.getSupportedCipherSuites();
        }

        @Override
        public Socket createSocket() throws IOException {
            return enable(delegate.createSocket());
        }

        @Override
        public Socket createSocket(Socket s, String host, int port, boolean autoClose) throws IOException {
            return enable(delegate.createSocket(s, host, port, autoClose));
        }

        @Override
        public Socket createSocket(String host, int port) throws IOException {
            return enable(delegate.createSocket(host, port));
        }

        @Override
        public Socket createSocket(String host, int port, InetAddress localHost, int localPort) throws IOException {
            return enable(delegate.createSocket(host, port, localHost, localPort));
        }

        @Override
        public Socket createSocket(InetAddress host, int port) throws IOException {
            return enable(delegate.createSocket(host, port));
        }

        @Override
        public Socket createSocket(InetAddress address, int port, InetAddress localAddress, int localPort) throws IOException {
            return enable(delegate.createSocket(address, port, localAddress, localPort));
        }
    }
}
