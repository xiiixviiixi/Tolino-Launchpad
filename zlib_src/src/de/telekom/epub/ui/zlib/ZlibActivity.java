package de.telekom.epub.ui.zlib;

import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.InputType;
import android.util.Log;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import org.json.JSONArray;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;

/**
 * Z-Library app: sign in with a Z-Library account, search books and download
 * them directly into /storage/sdcard1/Books.
 */
public final class ZlibActivity extends Activity {
    private static final String TAG = "TOLINO_ZLIB";
    private static final int PAGE_SIZE = 5;
    private static final int REFRESH_EVERY_TURNS = 4;

    private final Handler handler = new Handler(Looper.getMainLooper());
    private final ExecutorService executor = Executors.newFixedThreadPool(2, new ThreadFactory() {
        @Override
        public Thread newThread(Runnable r) {
            Thread t = new Thread(r, "ZlibWorker");
            t.setDaemon(true);
            return t;
        }
    });
    private View rootView;
    private View loginPanel;
    private View searchPanel;
    private EditText emailInput;
    private EditText passwordInput;
    private TextView loginButton;
    private TextView loginStatus;
    private EditText searchInput;
    private TextView searchButton;
    private TextView searchStatus;
    private LinearLayout listView;
    private View bottomBar;
    private View prevButton;
    private View nextButton;
    private TextView pageLabel;
    private ImageView wifiIcon;
    private ImageView batteryIcon;
    private BroadcastReceiver statusReceiver;

    private final ArrayList<JSONObject> books = new ArrayList<JSONObject>();
    private final HashMap<String, String> actions = new HashMap<String, String>();
    private final HashSet<String> downloading = new HashSet<String>();
    private final HashSet<String> saved = new HashSet<String>();
    private String lastQuery = "";
    private int page = 0;
    private int turns = 0;
    private boolean destroyed = false;
    private boolean busyLogin = false;
    private boolean busySearch = false;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        int layout = ZlibUi.res(this, "activity_zlib", "layout");
        if (layout == 0) {
            Log.e(TAG, "activity_zlib layout missing");
            finish();
            return;
        }
        setContentView(layout);

        rootView = findViewById(ZlibUi.id(this, "zlib_root"));
        loginPanel = findViewById(ZlibUi.id(this, "zlib_login_panel"));
        searchPanel = findViewById(ZlibUi.id(this, "zlib_search_panel"));
        emailInput = (EditText) findViewById(ZlibUi.id(this, "zlib_login_email"));
        passwordInput = (EditText) findViewById(ZlibUi.id(this, "zlib_login_password"));
        loginButton = (TextView) findViewById(ZlibUi.id(this, "zlib_login_button"));
        loginStatus = (TextView) findViewById(ZlibUi.id(this, "zlib_login_status"));
        searchInput = (EditText) findViewById(ZlibUi.id(this, "zlib_search_input"));
        searchButton = (TextView) findViewById(ZlibUi.id(this, "zlib_search_button"));
        searchStatus = (TextView) findViewById(ZlibUi.id(this, "zlib_search_status"));
        listView = (LinearLayout) findViewById(ZlibUi.id(this, "zlib_list"));
        bottomBar = findViewById(ZlibUi.id(this, "zlib_bottom"));
        prevButton = findViewById(ZlibUi.id(this, "zlib_prev"));
        nextButton = findViewById(ZlibUi.id(this, "zlib_next"));
        pageLabel = (TextView) findViewById(ZlibUi.id(this, "zlib_page"));
        wifiIcon = (ImageView) findViewById(ZlibUi.id(this, "zlib_wifi"));
        batteryIcon = (ImageView) findViewById(ZlibUi.id(this, "zlib_battery"));

        if (passwordInput != null) {
            passwordInput.setInputType(InputType.TYPE_CLASS_TEXT
                    | InputType.TYPE_TEXT_VARIATION_PASSWORD);
        }
        if (emailInput != null) {
            emailInput.setInputType(InputType.TYPE_CLASS_TEXT
                    | InputType.TYPE_TEXT_VARIATION_EMAIL_ADDRESS);
        }
        String savedEmail = ZlibPrefs.email(this);
        if (emailInput != null && savedEmail.length() > 0) emailInput.setText(savedEmail);

        View back = findViewById(ZlibUi.id(this, "zlib_back"));
        if (back != null) {
            back.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    finish();
                }
            });
        }
        View settings = findViewById(ZlibUi.id(this, "zlib_settings"));
        if (settings != null) {
            settings.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    hideKeyboard();
                    ZlibSettingsDialog.show(ZlibActivity.this, new Runnable() {
                        @Override
                        public void run() {
                            if (destroyed) return;
                            if (!ZlibPrefs.isSignedIn(ZlibActivity.this)) {
                                books.clear();
                                actions.clear();
                                page = 0;
                                if (searchStatus != null) searchStatus.setText("");
                                if (emailInput != null) emailInput.setText(ZlibPrefs.email(ZlibActivity.this));
                            }
                            refreshPanel();
                        }
                    });
                }
            });
        }
        if (loginButton != null) {
            loginButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    doLogin();
                }
            });
        }
        if (passwordInput != null) {
            passwordInput.setOnEditorActionListener(new TextView.OnEditorActionListener() {
                @Override
                public boolean onEditorAction(TextView v, int actionId, KeyEvent event) {
                    if (actionId == EditorInfo.IME_ACTION_DONE
                            || actionId == EditorInfo.IME_ACTION_GO) {
                        doLogin();
                        return true;
                    }
                    return false;
                }
            });
        }
        if (searchButton != null) {
            searchButton.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    doSearch();
                }
            });
        }
        if (searchInput != null) {
            searchInput.setOnEditorActionListener(new TextView.OnEditorActionListener() {
                @Override
                public boolean onEditorAction(TextView v, int actionId, KeyEvent event) {
                    if (actionId == EditorInfo.IME_ACTION_SEARCH
                            || actionId == EditorInfo.IME_ACTION_DONE) {
                        doSearch();
                        return true;
                    }
                    return false;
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
        refreshPanel();
    }

    @Override
    protected void onResume() {
        super.onResume();
        applyLightButton();
        registerStatus();
        updateStatusIcons();
        refreshPanel();
    }

    @Override
    protected void onPause() {
        super.onPause();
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
        executor.shutdownNow();
        handler.removeCallbacksAndMessages(null);
        super.onDestroy();
    }

    private boolean submit(Runnable work) {
        if (destroyed) return false;
        try {
            executor.execute(work);
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    private void refreshPanel() {
        boolean signedIn = ZlibPrefs.isSignedIn(this);
        if (loginPanel != null) loginPanel.setVisibility(signedIn ? View.GONE : View.VISIBLE);
        if (searchPanel != null) searchPanel.setVisibility(signedIn ? View.VISIBLE : View.GONE);
        if (signedIn) {
            if (books.isEmpty() && searchStatus != null && searchStatus.getText().length() == 0) {
                searchStatus.setText("Search for a book to download to /storage/sdcard1/Books.");
            }
        } else if (loginStatus != null && loginStatus.getText().length() == 0) {
            loginStatus.setText("Use your own Z-Library account. Wi-Fi is needed.");
        }
    }

    private void doLogin() {
        if (busyLogin || destroyed) return;
        final String email = emailInput == null ? "" : emailInput.getText().toString().trim();
        final String password = passwordInput == null ? "" : passwordInput.getText().toString();
        if (email.length() == 0 || password.length() == 0) {
            if (loginStatus != null) loginStatus.setText("Enter your email and password.");
            return;
        }
        hideKeyboard();
        busyLogin = true;
        ZlibUi.setEnabledLook(loginButton, false);
        if (loginStatus != null) loginStatus.setText("Signing in...");
        final Context app = getApplicationContext();
        boolean started = submit(new Runnable() {
            @Override
            public void run() {
                ZlibClient.LoginResult loginRes;
                try {
                    loginRes = ZlibClient.login(app, email, password);
                } catch (Throwable t) {
                    Log.w(TAG, "login failed: " + t);
                    loginRes = new ZlibClient.LoginResult();
                    loginRes.error = "Login failed: " + (t.getMessage() == null ? t.toString() : t.getMessage());
                }
                final ZlibClient.LoginResult res = loginRes;
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        busyLogin = false;
                        if (destroyed) return;
                        ZlibUi.setEnabledLook(loginButton, true);
                        if (res.error == null || res.error.length() == 0) {
                            ZlibPrefs.saveSession(app, res.userId, res.userKey, email);
                            if (res.base != null && res.base.length() > 0) {
                                ZlibPrefs.setBase(app, res.base);
                            }
                            if (passwordInput != null) passwordInput.setText("");
                            if (loginStatus != null) loginStatus.setText("");
                            if (searchStatus != null) {
                                searchStatus.setText("Signed in. Search for a book to download to "
                                        + ZlibClient.BOOKS_DIR + ".");
                            }
                            refreshPanel();
                            if (rootView != null) ZlibUi.fullRefresh(rootView, false);
                        } else {
                            if (loginStatus != null) loginStatus.setText(res.error);
                            if (rootView != null) ZlibUi.fullRefresh(rootView, false);
                        }
                    }
                });
            }
        });
        if (!started) {
            busyLogin = false;
            ZlibUi.setEnabledLook(loginButton, true);
        }
    }

    private void doSearch() {
        if (busySearch || destroyed || !ZlibPrefs.isSignedIn(this)) return;
        final String query = searchInput == null ? "" : searchInput.getText().toString().trim();
        if (query.length() == 0) {
            if (searchStatus != null) searchStatus.setText("Enter a title or author.");
            return;
        }
        hideKeyboard();
        busySearch = true;
        lastQuery = query;
        if (searchStatus != null) searchStatus.setText("Searching...");
        if (listView != null) listView.setVisibility(View.GONE);
        if (bottomBar != null) bottomBar.setVisibility(View.GONE);
        ZlibUi.setEnabledLook(searchButton, false);
        final Context app = getApplicationContext();
        boolean started = submit(new Runnable() {
            @Override
            public void run() {
                ZlibClient.SearchResult searchRes;
                try {
                    searchRes = ZlibClient.search(app, query, 1);
                } catch (Throwable t) {
                    Log.w(TAG, "search failed: " + t);
                    searchRes = new ZlibClient.SearchResult();
                    searchRes.error = "Search failed: " + (t.getMessage() == null ? t.toString() : t.getMessage());
                }
                final ZlibClient.SearchResult res = searchRes;
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        busySearch = false;
                        if (destroyed) return;
                        ZlibUi.setEnabledLook(searchButton, true);
                        books.clear();
                        actions.clear();
                        page = 0;
                        if (res.error != null && res.error.length() > 0) {
                            if (searchStatus != null) searchStatus.setText(res.error);
                            if (listView != null) listView.setVisibility(View.GONE);
                            if (bottomBar != null) bottomBar.setVisibility(View.GONE);
                            if (rootView != null) ZlibUi.fullRefresh(rootView, false);
                            return;
                        }
                        JSONArray arr = res.books;
                        if (arr != null) {
                            for (int i = 0; i < arr.length(); i++) {
                                JSONObject o = arr.optJSONObject(i);
                                if (o != null && o.optString("id", "").length() > 0) {
                                    books.add(o);
                                }
                            }
                        }
                        if (books.isEmpty()) {
                            if (searchStatus != null) {
                                searchStatus.setText("No books found for \"" + query + "\".");
                            }
                            if (listView != null) listView.setVisibility(View.GONE);
                            if (bottomBar != null) bottomBar.setVisibility(View.GONE);
                        } else {
                            if (searchStatus != null) {
                                searchStatus.setText(books.size() + " results for \"" + query
                                        + "\". Tap a book to download.");
                            }
                            renderPage();
                        }
                        if (rootView != null) ZlibUi.fullRefresh(rootView, false);
                    }
                });
            }
        });
        if (!started) {
            busySearch = false;
            ZlibUi.setEnabledLook(searchButton, true);
        }
    }

    private int pageCount() {
        return Math.max(1, (books.size() + PAGE_SIZE - 1) / PAGE_SIZE);
    }

    private void turn(int delta) {
        int pages = pageCount();
        int next = page + delta;
        if (next < 0 || next >= pages) return;
        page = next;
        turns++;
        renderPage();
        ZlibUi.fullRefresh(rootView, turns % REFRESH_EVERY_TURNS == 0);
    }

    private void renderPage() {
        if (listView == null) return;
        int size = books.size();
        if (size == 0) {
            listView.setVisibility(View.GONE);
            if (bottomBar != null) bottomBar.setVisibility(View.GONE);
            return;
        }
        int pages = pageCount();
        if (page >= pages) page = pages - 1;
        if (page < 0) page = 0;
        listView.setVisibility(View.VISIBLE);
        listView.removeAllViews();
        if (bottomBar != null) bottomBar.setVisibility(View.VISIBLE);
        if (pageLabel != null) pageLabel.setText((page + 1) + " of " + pages);
        ZlibUi.setEnabledLook(prevButton, page > 0);
        ZlibUi.setEnabledLook(nextButton, page < pages - 1);
        int rowLayout = ZlibUi.res(this, "zlib_book_row", "layout");
        if (rowLayout == 0) return;
        LayoutInflater inflater = LayoutInflater.from(this);
        int start = page * PAGE_SIZE;
        int end = Math.min(size, start + PAGE_SIZE);
        for (int i = start; i < end; i++) {
            JSONObject book = books.get(i);
            View row = inflater.inflate(rowLayout, listView, false);
            TextView title = (TextView) row.findViewById(ZlibUi.id(this, "zlib_row_title"));
            TextView author = (TextView) row.findViewById(ZlibUi.id(this, "zlib_row_author"));
            TextView action = (TextView) row.findViewById(ZlibUi.id(this, "zlib_row_action"));
            if (title != null) title.setText(book.optString("title", "Unknown Title"));
            if (author != null) {
                String a = book.optString("author", "Unknown Author");
                String format = book.optString("extension", "");
                if (format.equalsIgnoreCase("N/A")) format = "";
                String sz = book.optString("filesizeString", "");
                if (sz.equalsIgnoreCase("N/A")) sz = "";
                StringBuilder sb = new StringBuilder(a);
                if (format.length() > 0) sb.append("  ·  ").append(format.toUpperCase());
                if (sz.length() > 0) sb.append("  ·  ").append(sz);
                author.setText(sb.toString());
            }
            final String id = book.optString("id", "");
            String act = actions.get(id);
            if (act == null) act = saved.contains(id) ? "SAVED" : "DOWNLOAD";
            if (action != null) {
                action.setText(act);
                action.setTag(id);
            }
            row.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    downloadBook(book);
                }
            });
            listView.addView(row);
        }
    }

    private void updateAction(String id, final String text) {
        if (listView == null) return;
        View v = listView.findViewWithTag(id);
        if (v instanceof TextView) ((TextView) v).setText(text);
    }

    private void downloadBook(final JSONObject book) {
        if (destroyed) return;
        final String id = book.optString("id", "");
        if (id.length() == 0 || downloading.contains(id)) return;
        downloading.add(id);
        actions.put(id, "0%");
        updateAction(id, "0%");
        final String title = book.optString("title", "book");
        if (searchStatus != null) searchStatus.setText("Fetching download link...");
        final Context app = getApplicationContext();
        boolean started = submit(new Runnable() {
            @Override
            public void run() {
                ZlibClient.DownloadResult dlRes;
                try {
                    dlRes = ZlibClient.download(app, book,
                        new ZlibClient.Progress() {
                            @Override
                            public void onProgress(final int percent, long bytes) {
                                handler.post(new Runnable() {
                                    @Override
                                    public void run() {
                                        if (destroyed) return;
                                        String label = percent >= 0 ? (percent + "%") : "WAIT";
                                        actions.put(id, label);
                                        updateAction(id, label);
                                        if (searchStatus != null) {
                                            searchStatus.setText(percent >= 0
                                                    ? "Downloading " + title + " " + percent + "%"
                                                    : "Downloading " + title + "...");
                                        }
                                        if (percent >= 0 && percent % 25 == 0) {
                                            ZlibUi.fullRefresh(rootView, false);
                                        }
                                    }
                                });
                            }
                        });
                } catch (Throwable t) {
                    Log.w(TAG, "download failed: " + t);
                    dlRes = new ZlibClient.DownloadResult();
                    dlRes.error = "Download failed: " + (t.getMessage() == null ? t.toString() : t.getMessage());
                }
                final ZlibClient.DownloadResult fin = dlRes;
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        downloading.remove(id);
                        if (destroyed) return;
                        if (fin.error == null || fin.error.length() == 0) {
                            saved.add(id);
                            actions.put(id, "SAVED");
                            updateAction(id, "SAVED");
                            if (searchStatus != null) {
                                searchStatus.setText("Saved: " + fin.filename + "\n"
                                        + ZlibClient.BOOKS_DIR);
                            }
                        } else {
                            actions.remove(id);
                            updateAction(id, "DOWNLOAD");
                            if (searchStatus != null) searchStatus.setText("Download failed: " + fin.error);
                        }
                        if (rootView != null) ZlibUi.fullRefresh(rootView, false);
                    }
                });
            }
        });
        if (!started) {
            downloading.remove(id);
            actions.remove(id);
            updateAction(id, "DOWNLOAD");
        }
    }

    private void hideKeyboard() {
        try {
            View focus = getCurrentFocus();
            if (focus == null) return;
            InputMethodManager imm = (InputMethodManager) getSystemService(Context.INPUT_METHOD_SERVICE);
            if (imm != null) imm.hideSoftInputFromWindow(focus.getWindowToken(), 0);
        } catch (Throwable ignored) {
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
        if (wifiIcon != null) {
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
            int res = ZlibUi.res(this, name, "drawable");
            if (res != 0) wifiIcon.setImageResource(res);
        }
        if (batteryIcon != null) {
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
            int res = ZlibUi.res(this, name, "drawable");
            if (res != 0) batteryIcon.setImageResource(res);
        }
    }
}
