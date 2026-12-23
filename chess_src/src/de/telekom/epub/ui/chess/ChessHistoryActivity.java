package de.telekom.epub.ui.chess;

import android.app.Activity;
import android.graphics.Typeface;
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
import java.util.ArrayList;

/** Paginated chess history: 5 matches per page, clear confirmation, no scrolling. */
public final class ChessHistoryActivity extends Activity {
    private static final String TAG = "TOLINO_CHESS";
    private static final int PAGE_SIZE = 5;

    private LinearLayout historyList;
    private ChessHeader header;
    private TextView pageLabel;
    private TextView prevButton;
    private TextView nextButton;
    private final ArrayList<ChessStore.Entry> history = new ArrayList<ChessStore.Entry>();
    private int page = 0;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        int layout = ChessUi.res(this, "activity_chess_history", "layout");
        if (layout == 0) {
            Log.e(TAG, "activity_chess_history layout missing");
            finish();
            return;
        }
        setContentView(layout);

        View rootView = findViewById(ChessUi.id(this, "chess_root"));
        historyList = (LinearLayout) findViewById(ChessUi.id(this, "chess_history_list"));
        pageLabel = (TextView) findViewById(ChessUi.id(this, "chess_page_label"));
        prevButton = (TextView) findViewById(ChessUi.id(this, "chess_prev"));
        nextButton = (TextView) findViewById(ChessUi.id(this, "chess_next"));

        ChessUi.applyCrispText(rootView);

        header = new ChessHeader(this);
        header.bind();
        View clearButton = findViewById(ChessUi.id(this, "chess_clear"));
        ChessUi.bind(clearButton, new Runnable() {
            @Override
            public void run() {
                ChessDialogs.showConfirm(ChessHistoryActivity.this,
                        "Clear History", "Delete all saved games?",
                        "CLEAR", "CANCEL", new Runnable() {
                            @Override
                            public void run() {
                                ChessStore.clearHistory(ChessHistoryActivity.this);
                                history.clear();
                                page = 0;
                                render();
                                Log.i(TAG, "history cleared");
                            }
                        });
            }
        });
        ChessUi.bind(prevButton, new Runnable() {
            @Override
            public void run() {
                if (page <= 0) return;
                page--;
                render();
                Log.i(TAG, "history page " + (page + 1));
            }
        });
        ChessUi.bind(nextButton, new Runnable() {
            @Override
            public void run() {
                int total = pageCount();
                if (page >= total - 1) return;
                page++;
                render();
                Log.i(TAG, "history page " + (page + 1));
            }
        });

        history.addAll(ChessStore.loadHistory(this));
        render();
        Log.i(TAG, "history open count=" + history.size());
    }

    @Override
    protected void onResume() {
        super.onResume();
        if (header != null) header.resume();
    }

    @Override
    protected void onPause() {
        super.onPause();
        if (header != null) header.pause();
    }

    private int pageCount() {
        return Math.max(1, (history.size() + PAGE_SIZE - 1) / PAGE_SIZE);
    }

    private void render() {
        if (historyList == null) return;
        int total = pageCount();
        if (page >= total) page = total - 1;
        if (page < 0) page = 0;
        historyList.removeAllViews();

        if (history.isEmpty()) {
            TextView empty = new TextView(this);
            empty.setText("No games played yet.");
            empty.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16f);
            empty.setTextColor(0xFF444444);
            empty.setGravity(Gravity.CENTER);
            empty.getPaint().setAntiAlias(false);
            empty.setLayoutParams(new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
            historyList.addView(empty);
        } else {
            int cardLayout = ChessUi.res(this, "chess_history_card", "layout");
            LayoutInflater inflater = LayoutInflater.from(this);
            int start = page * PAGE_SIZE;
            for (int slot = 0; slot < PAGE_SIZE; slot++) {
                LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
                lp.bottomMargin = ChessUi.dp(this, 6f);
                int idx = start + slot;
                if (idx < history.size() && cardLayout != 0) {
                    View card = inflater.inflate(cardLayout, historyList, false);
                    card.setLayoutParams(lp);
                    ChessStore.Entry e = history.get(idx);
                    TextView mode = (TextView) card.findViewById(
                            ChessUi.id(this, "chess_card_mode"));
                    TextView result = (TextView) card.findViewById(
                            ChessUi.id(this, "chess_card_result"));
                    TextView color = (TextView) card.findViewById(
                            ChessUi.id(this, "chess_card_color"));
                    TextView moves = (TextView) card.findViewById(
                            ChessUi.id(this, "chess_card_moves"));
                    TextView date = (TextView) card.findViewById(
                            ChessUi.id(this, "chess_card_date"));
                    if (mode != null) mode.setText(e.modeLabel());
                    if (result != null) result.setText(e.resultLabel());
                    if (color != null) color.setText("Color: " + e.colorLabel());
                    if (moves != null) moves.setText(e.moves + " moves");
                    if (date != null) date.setText(e.dateLabel());
                    ChessUi.applyCrispText(card);
                    historyList.addView(card);
                } else {
                    View spacer = new View(this);
                    spacer.setLayoutParams(lp);
                    historyList.addView(spacer);
                }
            }
        }

        if (pageLabel != null) {
            pageLabel.setText("Page " + (page + 1) + " of " + total);
        }
        if (prevButton != null) prevButton.setEnabled(page > 0);
        if (nextButton != null) nextButton.setEnabled(page < total - 1);
    }
}
