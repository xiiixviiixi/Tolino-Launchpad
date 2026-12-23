package de.telekom.epub.ui.calc;

import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Typeface;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.os.Bundle;
import android.util.Log;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.Locale;

/**
 * E-Ink calculator with Calc and History modes. Calc mode: display, memory row
 * and 4x5 keypad. History mode: 5 entries per page, pagination, tap to load,
 * and a two-step CLEAR confirmation.
 */
public final class CalcActivity extends Activity {
    private static final String TAG = "TOLINO_CALC";
    private static final int PAGE_SIZE = 5;
    private static final int MAX_HISTORY = 200;

    private View rootView;
    private View calcPage;
    private View historyPage;
    private TextView tabCalc;
    private TextView tabHistory;
    private TextView exprView;
    private TextView resultView;
    private View displayBox;
    private View memoryRow;
    private TextView memTag;
    private TextView memBadge;
    private LinearLayout historyList;
    private TextView pageLabel;
    private View prevButton;
    private View nextButton;
    private TextView clearButton;
    private TextView histCount;
    private ImageView wifiIcon;
    private ImageView batteryIcon;
    private BroadcastReceiver statusReceiver;

    private final CalcEngine engine = new CalcEngine();
    private final ArrayList<CalcStore.Entry> history = new ArrayList<CalcStore.Entry>();
    private boolean historyMode = false;
    private int histPage = 0;
    private boolean confirmClear = false;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        int layout = CalcUi.res(this, "activity_calc", "layout");
        if (layout == 0) {
            Log.e(TAG, "activity_calc layout missing");
            finish();
            return;
        }
        setContentView(layout);

        rootView = findViewById(CalcUi.id(this, "calc_root"));
        calcPage = findViewById(CalcUi.id(this, "calc_page"));
        historyPage = findViewById(CalcUi.id(this, "calc_history_page"));
        tabCalc = (TextView) findViewById(CalcUi.id(this, "calc_tab_calc"));
        tabHistory = (TextView) findViewById(CalcUi.id(this, "calc_tab_history"));
        exprView = (TextView) findViewById(CalcUi.id(this, "calc_expr"));
        resultView = (TextView) findViewById(CalcUi.id(this, "calc_result"));
        displayBox = findViewById(CalcUi.id(this, "calc_display"));
        memoryRow = findViewById(CalcUi.id(this, "calc_mem_row"));
        memTag = (TextView) findViewById(CalcUi.id(this, "calc_mem_tag"));
        memBadge = (TextView) findViewById(CalcUi.id(this, "calc_mem_badge"));
        historyList = (LinearLayout) findViewById(CalcUi.id(this, "calc_history_list"));
        pageLabel = (TextView) findViewById(CalcUi.id(this, "calc_page_label"));
        prevButton = findViewById(CalcUi.id(this, "calc_prev"));
        nextButton = findViewById(CalcUi.id(this, "calc_next"));
        clearButton = (TextView) findViewById(CalcUi.id(this, "calc_clear"));
        histCount = (TextView) findViewById(CalcUi.id(this, "calc_hist_count"));
        wifiIcon = (ImageView) findViewById(CalcUi.id(this, "calc_wifi"));
        batteryIcon = (ImageView) findViewById(CalcUi.id(this, "calc_battery"));

        if (resultView != null) {
            resultView.setTypeface(Typeface.create(Typeface.MONOSPACE, Typeface.BOLD));
            resultView.setIncludeFontPadding(false);
        }
        if (exprView != null) {
            exprView.setTypeface(Typeface.MONOSPACE);
        }
        CalcUi.applyCrispText(rootView);

        engine.setMemory(CalcStore.loadMemory(this));
        history.addAll(CalcStore.loadHistory(this));
        while (history.size() > MAX_HISTORY) {
            history.remove(history.size() - 1);
        }

        if (displayBox != null) {
            displayBox.addOnLayoutChangeListener(new View.OnLayoutChangeListener() {
                @Override
                public void onLayoutChange(View v, int left, int top, int right, int bottom,
                        int oldLeft, int oldTop, int oldRight, int oldBottom) {
                    fitReadout();
                }
            });
        }

        ImageView back = (ImageView) findViewById(CalcUi.id(this, "calc_back"));
        CalcUi.bindIcon(back, new Runnable() {
            @Override
            public void run() {
                finish();
            }
        });
        ImageView refresh = (ImageView) findViewById(CalcUi.id(this, "calc_refresh"));
        CalcUi.bindIcon(refresh, new Runnable() {
            @Override
            public void run() {
                Log.i(TAG, "refresh button");
                CalcEink.fullRefresh(rootView, true);
            }
        });

        CalcUi.bind(tabCalc, new Runnable() {
            @Override
            public void run() {
                if (historyMode) setMode(false);
            }
        });
        CalcUi.bind(tabHistory, new Runnable() {
            @Override
            public void run() {
                if (!historyMode) setMode(true);
            }
        });

        bindKey("calc_key_c", "C");
        TextView delKey = (TextView) findViewById(CalcUi.id(this, "calc_key_del"));
        if (delKey != null) {
            try {
                delKey.setTypeface(Typeface.createFromAsset(getAssets(), "fonts/calc_backspace.ttf"));
                delKey.getPaint().setFakeBoldText(true);
                delKey.getPaint().setAntiAlias(false);
            } catch (Throwable t) {
                Log.w(TAG, "backspace font missing: " + t.getMessage());
            }
        }
        bindKey("calc_key_del", "\u232B");
        bindKey("calc_key_pct", "%");
        bindKey("calc_key_div", "\u00F7");
        bindKey("calc_key_7", "7");
        bindKey("calc_key_8", "8");
        bindKey("calc_key_9", "9");
        bindKey("calc_key_mul", "\u00D7");
        bindKey("calc_key_4", "4");
        bindKey("calc_key_5", "5");
        bindKey("calc_key_6", "6");
        bindKey("calc_key_sub", "\u2212");
        bindKey("calc_key_1", "1");
        bindKey("calc_key_2", "2");
        bindKey("calc_key_3", "3");
        bindKey("calc_key_add", "+");
        bindKey("calc_key_sign", "\u00B1");
        bindKey("calc_key_0", "0");
        bindKey("calc_key_dot", ".");
        bindKey("calc_key_eq", "=");

        bindMem("calc_mc", "mc");
        bindMem("calc_mr", "mr");
        bindMem("calc_mminus", "m-");
        bindMem("calc_mplus", "m+");

        CalcUi.bind(clearButton, new Runnable() {
            @Override
            public void run() {
                if (!historyMode) return;
                if (!confirmClear) {
                    confirmClear = true;
                    updateClearButton();
                    Log.i(TAG, "clear confirm");
                    return;
                }
                confirmClear = false;
                history.clear();
                histPage = 0;
                CalcStore.clearHistory(CalcActivity.this);
                updateClearButton();
                renderHistory();
                Log.i(TAG, "history cleared");
            }
        });
        CalcUi.bind(prevButton, new Runnable() {
            @Override
            public void run() {
                if (!historyMode || histPage <= 0) return;
                histPage--;
                confirmClear = false;
                updateClearButton();
                renderHistory();
                Log.i(TAG, "history page " + (histPage + 1));
            }
        });
        CalcUi.bind(nextButton, new Runnable() {
            @Override
            public void run() {
                if (!historyMode) return;
                int total = pageCount();
                if (histPage >= total - 1) return;
                histPage++;
                confirmClear = false;
                updateClearButton();
                renderHistory();
                Log.i(TAG, "history page " + (histPage + 1));
            }
        });

        updateClearButton();
        setMode(false);
        Log.i(TAG, "open memory=" + CalcEngine.format(engine.memory())
                + " history=" + history.size());
    }

    @Override
    protected void onResume() {
        super.onResume();
        applyLightButton();
        registerStatus();
        updateStatusIcons();
    }

    @Override
    protected void onPause() {
        super.onPause();
        CalcStore.saveMemory(this, engine.memory());
        CalcStore.saveHistory(this, history);
        if (statusReceiver != null) {
            try {
                unregisterReceiver(statusReceiver);
            } catch (Throwable ignored) {}
            statusReceiver = null;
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
        } catch (Throwable ignored) {}
        setHeaderIcon(wifiIcon, name);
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
        } catch (Throwable ignored) {}
        setHeaderIcon(batteryIcon, name);
    }

    private void setHeaderIcon(ImageView view, String name) {
        int res = CalcUi.res(this, name, "drawable");
        if (res != 0) view.setImageResource(res);
    }

    private void bindKey(String idName, final String label) {
        View v = findViewById(CalcUi.id(this, idName));
        CalcUi.bind(v, new Runnable() {
            @Override
            public void run() {
                handleKey(label);
            }
        });
    }

    private void bindMem(String idName, final String which) {
        View v = findViewById(CalcUi.id(this, idName));
        CalcUi.bind(v, new Runnable() {
            @Override
            public void run() {
                handleMemory(which);
            }
        });
    }

    private void handleKey(String label) {
        if (label.length() == 1) {
            char c = label.charAt(0);
            if (c >= '0' && c <= '9') {
                engine.inputDigit(c - '0');
                Log.i(TAG, "key " + label);
                updateDisplay();
                return;
            }
        }
        if (label.equals(".")) {
            engine.inputDot();
            Log.i(TAG, "key .");
        } else if (label.equals("C")) {
            engine.clear();
            Log.i(TAG, "key C");
        } else if (label.equals("\u232B")) {
            engine.backspace();
            Log.i(TAG, "key backspace");
        } else if (label.equals("\u00B1")) {
            engine.toggleSign();
            Log.i(TAG, "key sign");
        } else if (label.equals("%")) {
            engine.percent();
            Log.i(TAG, "key percent");
        } else if (label.equals("\u00F7")) {
            engine.operator('/');
            Log.i(TAG, "key div");
        } else if (label.equals("\u00D7")) {
            engine.operator('*');
            Log.i(TAG, "key mul");
        } else if (label.equals("\u2212")) {
            engine.operator('-');
            Log.i(TAG, "key sub");
        } else if (label.equals("+")) {
            engine.operator('+');
            Log.i(TAG, "key add");
        } else if (label.equals("=")) {
            String expr = engine.equalsOp();
            if (expr != null) {
                CalcStore.Entry e = new CalcStore.Entry();
                e.expr = expr;
                e.result = engine.displayText();
                e.time = System.currentTimeMillis();
                e.index = CalcStore.nextIndex(this);
                history.add(0, e);
                while (history.size() > MAX_HISTORY) {
                    history.remove(history.size() - 1);
                }
                CalcStore.saveHistory(this, history);
                Log.i(TAG, "equals " + expr + " = " + e.result);
            } else {
                Log.i(TAG, "equals pending none error=" + engine.isError());
            }
        }
        updateDisplay();
    }

    private void handleMemory(String which) {
        if (which.equals("mc")) {
            engine.memoryClear();
        } else if (which.equals("mr")) {
            engine.memoryRecall();
        } else if (which.equals("m-")) {
            engine.memorySub();
        } else if (which.equals("m+")) {
            engine.memoryAdd();
        }
        CalcStore.saveMemory(this, engine.memory());
        Log.i(TAG, "memory " + which + " = " + CalcEngine.format(engine.memory()));
        updateDisplay();
    }

    private void updateDisplay() {
        if (exprView != null) exprView.setText(engine.expressionText());
        if (resultView != null) resultView.setText(engine.displayText());
        boolean hasMem = engine.hasMemory();
        if (memBadge != null) memBadge.setVisibility(hasMem ? View.VISIBLE : View.GONE);
        if (memTag != null) memTag.setVisibility(hasMem ? View.VISIBLE : View.GONE);
        fitReadout();
    }

    private void fitReadout() {
        if (resultView == null || displayBox == null) return;
        CalcUi.fitText(resultView, displayBox, 46f, 14f);
    }

    private void setMode(boolean wantHistory) {
        historyMode = wantHistory;
        confirmClear = false;
        updateClearButton();
        if (calcPage != null) calcPage.setVisibility(historyMode ? View.GONE : View.VISIBLE);
        if (historyPage != null) historyPage.setVisibility(historyMode ? View.VISIBLE : View.GONE);
        if (displayBox != null) displayBox.setVisibility(historyMode ? View.GONE : View.VISIBLE);
        if (memoryRow != null) memoryRow.setVisibility(historyMode ? View.GONE : View.VISIBLE);
        applyTabStyles();
        if (historyMode) {
            renderHistory();
            Log.i(TAG, "mode history");
        } else {
            updateDisplay();
            Log.i(TAG, "mode calc");
        }
        if (rootView != null) {
            rootView.invalidate();
            rootView.requestLayout();
        }
    }

    private void applyTabStyles() {
        // Tab drawable and text color selectors use state_selected for active
        // and state_pressed for instant press inversion.
        if (tabCalc != null) tabCalc.setSelected(!historyMode);
        if (tabHistory != null) tabHistory.setSelected(historyMode);
    }

    private void updateClearButton() {
        if (clearButton == null) return;
        if (confirmClear) {
            clearButton.setText("CONFIRM");
            int bg = CalcUi.res(this, "calc_clear_confirm_bg", "drawable");
            if (bg != 0) clearButton.setBackgroundResource(bg);
            int tc = CalcUi.res(this, "calc_clear_confirm_text", "color");
            if (tc != 0) clearButton.setTextColor(getResources().getColorStateList(tc));
        } else {
            clearButton.setText("CLEAR");
            int bg = CalcUi.res(this, "calc_clear_bg", "drawable");
            if (bg != 0) clearButton.setBackgroundResource(bg);
            int tc = CalcUi.res(this, "calc_key_text", "color");
            if (tc != 0) clearButton.setTextColor(getResources().getColorStateList(tc));
        }
    }

    private int pageCount() {
        return Math.max(1, (history.size() + PAGE_SIZE - 1) / PAGE_SIZE);
    }

    private void renderHistory() {
        if (historyList == null) return;
        int total = pageCount();
        if (histPage >= total) histPage = total - 1;
        if (histPage < 0) histPage = 0;
        historyList.removeAllViews();
        if (history.isEmpty()) {
            TextView empty = new TextView(this);
            empty.setText("No history yet.");
            empty.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16f);
            empty.setTypeface(Typeface.MONOSPACE);
            empty.setTextColor(0xFF444444);
            empty.setGravity(Gravity.CENTER);
            empty.getPaint().setAntiAlias(false);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
            historyList.addView(empty, lp);
        } else {
            int start = histPage * PAGE_SIZE;
            int end = Math.min(history.size(), start + PAGE_SIZE);
            LayoutInflater inflater = LayoutInflater.from(this);
            int cardLayout = CalcUi.res(this, "calc_history_card", "layout");
            for (int slot = 0; slot < PAGE_SIZE; slot++) {
                int idx = start + slot;
                LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
                lp.bottomMargin = CalcUi.dp(this, 6f);
                if (idx < end && cardLayout != 0) {
                    View card = inflater.inflate(cardLayout, historyList, false);
                    card.setLayoutParams(lp);
                    final CalcStore.Entry e = history.get(idx);
                    TextView expr = (TextView) card.findViewById(
                            CalcUi.id(this, "calc_card_expr"));
                    TextView res = (TextView) card.findViewById(
                            CalcUi.id(this, "calc_card_result"));
                    TextView meta = (TextView) card.findViewById(
                            CalcUi.id(this, "calc_card_meta"));
                    if (expr != null) expr.setText(e.expr);
                    if (res != null) res.setText(e.result);
                    if (meta != null) meta.setText("#" + e.index + "  " + stamp(e.time));
                    CalcUi.bind(card, new Runnable() {
                        @Override
                        public void run() {
                            openHistoryEntry(e);
                        }
                    });
                    historyList.addView(card);
                } else {
                    View spacer = new View(this);
                    spacer.setLayoutParams(lp);
                    historyList.addView(spacer);
                }
            }
        }
        if (pageLabel != null) {
            pageLabel.setText("Page " + (histPage + 1) + " of " + total);
        }
        if (prevButton != null) prevButton.setEnabled(histPage > 0);
        if (nextButton != null) nextButton.setEnabled(histPage < total - 1);
        if (histCount != null) {
            int n = history.size();
            histCount.setText(n == 0 ? "0 ENTRIES" : (n == 1 ? "1 ENTRY" : n + " ENTRIES"));
        }
    }

    private void openHistoryEntry(CalcStore.Entry e) {
        engine.loadHistoryResult(e.expr, e.result);
        setMode(false);
        Log.i(TAG, "history load #" + e.index + " " + e.expr + " = " + e.result);
    }

    private static String stamp(long time) {
        if (time <= 0L) return "";
        try {
            return new SimpleDateFormat("yyyy-MM-dd HH:mm", Locale.US).format(new Date(time));
        } catch (Throwable t) {
            return "";
        }
    }
}
