package de.telekom.epub.ui.news;

import android.util.Log;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.net.InetAddress;
import java.net.Socket;
import java.security.KeyStore;
import java.security.cert.CertificateException;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;
import java.util.ArrayList;
import java.util.List;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLSocket;
import javax.net.ssl.SSLSocketFactory;
import javax.net.ssl.TrustManager;
import javax.net.ssl.TrustManagerFactory;
import javax.net.ssl.X509TrustManager;

/**
 * TLS 1.2 socket factory for Android 4.4.2.
 * Android 4.4 disables TLS 1.2 by default, and its system trust store has no
 * ISRG Root X1 (Let's Encrypt). This factory enables TLS 1.2 and trusts the
 * system roots plus a bundled ISRG Root X1 certificate.
 */
public final class Tls12SocketFactory extends SSLSocketFactory {
    private static final String TAG = "TOLINO_NEWS";
    private static SSLSocketFactory factory;

    private static final String SECTIGO_ROOT_E46 =
            "-----BEGIN CERTIFICATE-----\n"
            + "MIIDRjCCAsugAwIBAgIQGp6v7G3o4ZtcGTFBto2Q3TAKBggqhkjOPQQDAzCBiDEL\n"
            + "MAkGA1UEBhMCVVMxEzARBgNVBAgTCk5ldyBKZXJzZXkxFDASBgNVBAcTC0plcnNl\n"
            + "eSBDaXR5MR4wHAYDVQQKExVUaGUgVVNFUlRSVVNUIE5ldHdvcmsxLjAsBgNVBAMT\n"
            + "JVVTRVJUcnVzdCBFQ0MgQ2VydGlmaWNhdGlvbiBBdXRob3JpdHkwHhcNMjEwMzIy\n"
            + "MDAwMDAwWhcNMzgwMTE4MjM1OTU5WjBfMQswCQYDVQQGEwJHQjEYMBYGA1UEChMP\n"
            + "U2VjdGlnbyBMaW1pdGVkMTYwNAYDVQQDEy1TZWN0aWdvIFB1YmxpYyBTZXJ2ZXIg\n"
            + "QXV0aGVudGljYXRpb24gUm9vdCBFNDYwdjAQBgcqhkjOPQIBBgUrgQQAIgNiAAR2\n"
            + "+pmpbiDt+dd34wc7qNs9Xzjoq1WmVk/WSOrsfy2qw7LFeeyZYX8QeccCWvkEN/U0\n"
            + "NSt3zn8gj1KjAIns1aeibVvjS5KToID1AZTc8GgHHs3u/iVStSBDHBv+6xnOQ6Oj\n"
            + "ggEgMIIBHDAfBgNVHSMEGDAWgBQ64QmG1M8ZwpZ2dEl23OA1xmNjmjAdBgNVHQ4E\n"
            + "FgQU0SLaTFnxS18mOKqd1u7rDcP7qWEwDgYDVR0PAQH/BAQDAgGGMA8GA1UdEwEB\n"
            + "/wQFMAMBAf8wHQYDVR0lBBYwFAYIKwYBBQUHAwEGCCsGAQUFBwMCMBEGA1UdIAQK\n"
            + "MAgwBgYEVR0gADBQBgNVHR8ESTBHMEWgQ6BBhj9odHRwOi8vY3JsLnVzZXJ0cnVz\n"
            + "dC5jb20vVVNFUlRydXN0RUNDQ2VydGlmaWNhdGlvbkF1dGhvcml0eS5jcmwwNQYI\n"
            + "KwYBBQUHAQEEKTAnMCUGCCsGAQUFBzABhhlodHRwOi8vb2NzcC51c2VydHJ1c3Qu\n"
            + "Y29tMAoGCCqGSM49BAMDA2kAMGYCMQCMCyBit99vX2ba6xEkDe+YO7vC0twjbkv9\n"
            + "PKpqGGuZ61JZryjFsp+DFpEclCVy4noCMQCwvZDXD/m2Ko1HA5Bkmz7YQOFAiNDD\n"
            + "49IWa2wdT7R3DtODaSXH/BiXv8fwB9su4tU=\n"
            + "-----END CERTIFICATE-----\n";

    private static final String ISRG_ROOT_X1 =
            "-----BEGIN CERTIFICATE-----\n"
            + "MIIFazCCA1OgAwIBAgIRAIIQz7DSQONZRGPgu2OCiwAwDQYJKoZIhvcNAQELBQAw\n"
            + "TzELMAkGA1UEBhMCVVMxKTAnBgNVBAoTIEludGVybmV0IFNlY3VyaXR5IFJlc2Vh\n"
            + "cmNoIEdyb3VwMRUwEwYDVQQDEwxJU1JHIFJvb3QgWDEwHhcNMTUwNjA0MTEwNDM4\n"
            + "WhcNMzUwNjA0MTEwNDM4WjBPMQswCQYDVQQGEwJVUzEpMCcGA1UEChMgSW50ZXJu\n"
            + "ZXQgU2VjdXJpdHkgUmVzZWFyY2ggR3JvdXAxFTATBgNVBAMTDElTUkcgUm9vdCBY\n"
            + "MTCCAiIwDQYJKoZIhvcNAQEBBQADggIPADCCAgoCggIBAK3oJHP0FDfzm54rVygc\n"
            + "h77ct984kIxuPOZXoHj3dcKi/vVqbvYATyjb3miGbESTtrFj/RQSa78f0uoxmyF+\n"
            + "0TM8ukj13Xnfs7j/EvEhmkvBioZxaUpmZmyPfjxwv60pIgbz5MDmgK7iS4+3mX6U\n"
            + "A5/TR5d8mUgjU+g4rk8Kb4Mu0UlXjIB0ttov0DiNewNwIRt18jA8+o+u3dpjq+sW\n"
            + "T8KOEUt+zwvo/7V3LvSye0rgTBIlDHCNAymg4VMk7BPZ7hm/ELNKjD+Jo2FR3qyH\n"
            + "B5T0Y3HsLuJvW5iB4YlcNHlsdu87kGJ55tukmi8mxdAQ4Q7e2RCOFvu396j3x+UC\n"
            + "B5iPNgiV5+I3lg02dZ77DnKxHZu8A/lJBdiB3QW0KtZB6awBdpUKD9jf1b0SHzUv\n"
            + "KBds0pjBqAlkd25HN7rOrFleaJ1/ctaJxQZBKT5ZPt0m9STJEadao0xAH0ahmbWn\n"
            + "OlFuhjuefXKnEgV4We0+UXgVCwOPjdAvBbI+e0ocS3MFEvzG6uBQE3xDk3SzynTn\n"
            + "jh8BCNAw1FtxNrQHusEwMFxIt4I7mKZ9YIqioymCzLq9gwQbooMDQaHWBfEbwrbw\n"
            + "qHyGO0aoSCqI3Haadr8faqU9GY/rOPNk3sgrDQoo//fb4hVC1CLQJ13hef4Y53CI\n"
            + "rU7m2Ys6xt0nUW7/vGT1M0NPAgMBAAGjQjBAMA4GA1UdDwEB/wQEAwIBBjAPBgNV\n"
            + "HRMBAf8EBTADAQH/MB0GA1UdDgQWBBR5tFnme7bl5AFzgAiIyBpY9umbbjANBgkq\n"
            + "hkiG9w0BAQsFAAOCAgEAVR9YqbyyqFDQDLHYGmkgJykIrGF1XIpu+ILlaS/V9lZL\n"
            + "ubhzEFnTIZd+50xx+7LSYK05qAvqFyFWhfFQDlnrzuBZ6brJFe+GnY+EgPbk6ZGQ\n"
            + "3BebYhtF8GaV0nxvwuo77x/Py9auJ/GpsMiu/X1+mvoiBOv/2X/qkSsisRcOj/KK\n"
            + "NFtY2PwByVS5uCbMiogziUwthDyC3+6WVwW6LLv3xLfHTjuCvjHIInNzktHCgKQ5\n"
            + "ORAzI4JMPJ+GslWYHb4phowim57iaztXOoJwTdwJx4nLCgdNbOhdjsnvzqvHu7Ur\n"
            + "TkXWStAmzOVyyghqpZXjFaH3pO3JLF+l+/+sKAIuvtd7u+Nxe5AW0wdeRlN8NwdC\n"
            + "jNPElpzVmbUq4JUagEiuTDkHzsxHpFKVK7q4+63SM1N95R1NbdWhscdCb+ZAJzVc\n"
            + "oyi3B43njTOQ5yOf+1CceWxG1bQVs5ZufpsMljq4Ui0/1lvh+wjChP4kqKOJ2qxq\n"
            + "4RgqsahDYVvTH9w7jXbyLeiNdd8XM2w9U/t7y0Ff/9yi0GE44Za4rF2LN9d11TPA\n"
            + "mRGunUHBcnWEvgJBQl9nJEiU0Zsnvgc/ubhPgXRR4Xq37Z0j4r7g1SgEEzwxA57d\n"
            + "emyPxgcYxn/eR44/KJ4EBs+lVDR3veyJm+kXQ99b21/+jh5Xos1AnX5iItreGCc=\n"
            + "-----END CERTIFICATE-----\n";

    private final SSLSocketFactory delegate;

    private Tls12SocketFactory(SSLSocketFactory delegate) {
        this.delegate = delegate;
    }

    /** Returns the shared TLS factory. Uses Conscrypt so modern GCM suites work. */
    public static synchronized SSLSocketFactory get() {
        if (factory != null) return factory;
        try {
            Class<?> conscrypt = Class.forName("org.conscrypt.Conscrypt");
            Object provider = conscrypt.getMethod("newProvider").invoke(null);
            SSLContext ctx = SSLContext.getInstance("TLS",
                    (java.security.Provider) provider);
            ctx.init(null, buildTrustManagers(), null);
            // Conscrypt enables TLS 1.2 and GCM ciphers itself.
            factory = ctx.getSocketFactory();
            Log.i(TAG, "TLS via Conscrypt ready");
            return factory;
        } catch (Throwable t) {
            Log.w(TAG, "Conscrypt unavailable: " + t);
        }
        try {
            SSLContext ctx = SSLContext.getInstance("TLSv1.2");
            ctx.init(null, buildTrustManagers(), null);
            factory = new Tls12SocketFactory(ctx.getSocketFactory());
        } catch (Throwable t) {
            Log.w(TAG, "TLS 1.2 context failed: " + t);
            try {
                SSLContext ctx = SSLContext.getInstance("TLS");
                ctx.init(null, buildTrustManagers(), null);
                factory = new Tls12SocketFactory(ctx.getSocketFactory());
            } catch (Throwable t2) {
                Log.w(TAG, "TLS trust setup failed: " + t2);
                factory = new Tls12SocketFactory((SSLSocketFactory) SSLSocketFactory.getDefault());
            }
        }
        return factory;
    }

    public static void apply(HttpsURLConnection connection) {
        if (connection != null) connection.setSSLSocketFactory(get());
    }

    private static TrustManager[] buildTrustManagers() throws Exception {
        List<X509TrustManager> managers = new ArrayList<X509TrustManager>();

        TrustManagerFactory systemTmf =
                TrustManagerFactory.getInstance(TrustManagerFactory.getDefaultAlgorithm());
        systemTmf.init((KeyStore) null);
        addX509(managers, systemTmf.getTrustManagers());

        try {
            KeyStore extra = KeyStore.getInstance(KeyStore.getDefaultType());
            extra.load(null, null);
            CertificateFactory cf = CertificateFactory.getInstance("X.509");
            X509Certificate root = (X509Certificate) cf.generateCertificate(
                    new ByteArrayInputStream(ISRG_ROOT_X1.getBytes("UTF-8")));
            extra.setCertificateEntry("isrg_root_x1", root);
            X509Certificate sectigo = (X509Certificate) cf.generateCertificate(
                    new ByteArrayInputStream(SECTIGO_ROOT_E46.getBytes("UTF-8")));
            extra.setCertificateEntry("sectigo_root_e46", sectigo);
            TrustManagerFactory extraTmf =
                    TrustManagerFactory.getInstance(TrustManagerFactory.getDefaultAlgorithm());
            extraTmf.init(extra);
            addX509(managers, extraTmf.getTrustManagers());
        } catch (Throwable t) {
            Log.w(TAG, "bundled root failed: " + t);
        }

        X509TrustManager[] array = managers.toArray(new X509TrustManager[managers.size()]);
        return new TrustManager[]{new CompositeTrustManager(array)};
    }

    private static void addX509(List<X509TrustManager> out, TrustManager[] managers) {
        if (managers == null) return;
        for (TrustManager tm : managers) {
            if (tm instanceof X509TrustManager) out.add((X509TrustManager) tm);
        }
    }

    private Socket enableTls12(Socket socket) {
        if (socket instanceof SSLSocket) {
            SSLSocket ssl = (SSLSocket) socket;
            try {
                String[] supported = ssl.getSupportedProtocols();
                List<String> chosen = new ArrayList<String>();
                if (supported != null) {
                    for (String p : supported) {
                        if ("TLSv1.2".equals(p)) chosen.add(p);
                    }
                }
                if (chosen.size() > 0) {
                    ssl.setEnabledProtocols(chosen.toArray(new String[chosen.size()]));
                }
                // GitHub and other modern hosts need AEAD (GCM) suites.
                // KitKat supports some GCM suites but does not enable them.
                String[] supportedCiphers = ssl.getSupportedCipherSuites();
                List<String> ciphers = new ArrayList<String>();
                String[] enabledCiphers = ssl.getEnabledCipherSuites();
                if (enabledCiphers != null) {
                    for (String c : enabledCiphers) {
                        if (c != null) ciphers.add(c);
                    }
                }
                int extra = 0;
                if (supportedCiphers != null) {
                    for (String c : supportedCiphers) {
                        if (c == null) continue;
                        if (c.contains("_GCM_") && !ciphers.contains(c)) {
                            ciphers.add(c);
                            extra++;
                        }
                    }
                }
                if (extra > 0) {
                    ssl.setEnabledCipherSuites(ciphers.toArray(new String[ciphers.size()]));
                }
                Log.i(TAG, "TLS 1.2 enabled, GCM suites added: " + extra);
            } catch (Throwable t) {
                Log.w(TAG, "TLS 1.2 enable failed: " + t);
            }
        }
        return socket;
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
        return enableTls12(delegate.createSocket());
    }

    @Override
    public Socket createSocket(Socket s, String host, int port, boolean autoClose)
            throws IOException {
        return enableTls12(delegate.createSocket(s, host, port, autoClose));
    }

    @Override
    public Socket createSocket(String host, int port) throws IOException {
        return enableTls12(delegate.createSocket(host, port));
    }

    @Override
    public Socket createSocket(String host, int port, InetAddress localHost, int localPort)
            throws IOException {
        return enableTls12(delegate.createSocket(host, port, localHost, localPort));
    }

    @Override
    public Socket createSocket(InetAddress host, int port) throws IOException {
        return enableTls12(delegate.createSocket(host, port));
    }

    @Override
    public Socket createSocket(InetAddress address, int port, InetAddress localAddress, int localPort)
            throws IOException {
        return enableTls12(delegate.createSocket(address, port, localAddress, localPort));
    }

    /** Tries each X509 trust manager in order and accepts if any one trusts the chain. */
    private static final class CompositeTrustManager implements X509TrustManager {
        private final X509TrustManager[] delegates;

        CompositeTrustManager(X509TrustManager[] delegates) {
            this.delegates = delegates;
        }

        @Override
        public void checkClientTrusted(X509Certificate[] chain, String authType)
                throws CertificateException {
            CertificateException last = null;
            for (X509TrustManager tm : delegates) {
                try {
                    tm.checkClientTrusted(chain, authType);
                    return;
                } catch (CertificateException e) {
                    last = e;
                }
            }
            throw last != null ? last : new CertificateException("No trust manager");
        }

        @Override
        public void checkServerTrusted(X509Certificate[] chain, String authType)
                throws CertificateException {
            CertificateException last = null;
            for (X509TrustManager tm : delegates) {
                try {
                    tm.checkServerTrusted(chain, authType);
                    return;
                } catch (CertificateException e) {
                    last = e;
                }
            }
            throw last != null ? last : new CertificateException("No trust manager");
        }

        @Override
        public X509Certificate[] getAcceptedIssuers() {
            List<X509Certificate> out = new ArrayList<X509Certificate>();
            for (X509TrustManager tm : delegates) {
                X509Certificate[] issuers = tm.getAcceptedIssuers();
                if (issuers == null) continue;
                for (X509Certificate c : issuers) {
                    if (c != null) out.add(c);
                }
            }
            return out.toArray(new X509Certificate[out.size()]);
        }
    }
}
