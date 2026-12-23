package de.telekom.epub.ui.news;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import javax.net.ssl.HttpsURLConnection;

/** Small HTTP helper shared by the feed loader and the image loader. */
final class NewsHttp {
    private NewsHttp() {}

    static byte[] fetch(String urlStr, int maxBytes) throws IOException {
        if (urlStr == null) throw new IOException("Empty URL");
        HttpURLConnection conn = null;
        try {
            URL u = new URL(urlStr);
            URLConnection raw = u.openConnection();
            if (!(raw instanceof HttpURLConnection)) throw new IOException("Not HTTP: " + urlStr);
            conn = (HttpURLConnection) raw;
            if (conn instanceof HttpsURLConnection) {
                Tls12SocketFactory.apply((HttpsURLConnection) conn);
            }
            conn.setConnectTimeout(12000);
            conn.setReadTimeout(18000);
            conn.setInstanceFollowRedirects(true);
            conn.setRequestProperty("User-Agent",
                    "Mozilla/5.0 (Linux; Android 4.4.2) TolinoLaunchpadNews/1.0");
            conn.setRequestProperty("Accept",
                    "application/rss+xml, application/xml, text/xml, image/*, */*");
            int code = conn.getResponseCode();
            if (code < 200 || code >= 300) throw new IOException("HTTP " + code);
            InputStream in = conn.getInputStream();
            try {
                ByteArrayOutputStream bos = new ByteArrayOutputStream();
                byte[] buf = new byte[8192];
                int n;
                int total = 0;
                while ((n = in.read(buf)) > 0) {
                    total += n;
                    if (total > maxBytes) throw new IOException("Response too large");
                    bos.write(buf, 0, n);
                }
                return bos.toByteArray();
            } finally {
                try {
                    in.close();
                } catch (Throwable ignored) {}
            }
        } finally {
            if (conn != null) {
                try {
                    conn.disconnect();
                } catch (Throwable ignored) {}
            }
        }
    }
}
