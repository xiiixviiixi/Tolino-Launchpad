package de.telekom.epub.ui.chess;

import android.app.Activity;
import android.content.Intent;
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

/** Chess main menu: mode, CPU options, start game, recent matches. */
public final class ChessActivity extends Activity {
    private static final String TAG = "TOLINO_CHESS";
    public static final String EXTRA_MODE = "mode";
    public static final String EXTRA_DIFFICULTY = "difficulty";
    public static final String EXTRA_COLOR = "color";

    private View rootView;
    private ChessHeader header;
    private View cpuOptions;
    private TextView modeCpu;
    private TextView modeTwo;
    private TextView diffEasy;
    private TextView diffMed;
    private TextView diffHard;
    private TextView colorWhite;
    private TextView colorBlack;
    private LinearLayout recentList;

    private boolean vsCpu = true;
    private String difficulty = "med";
    private int playerColor = ChessEngine.WHITE;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        int layout = ChessUi.res(this, "activity_chess", "layout");
        if (layout == 0) {
            Log.e(TAG, "activity_chess layout missing");
            finish();
            return;
        }
        setContentView(layout);

        rootView = findViewById(ChessUi.id(this, "chess_root"));
        cpuOptions = findViewById(ChessUi.id(this, "chess_cpu_options"));
        modeCpu = (TextView) findViewById(ChessUi.id(this, "chess_mode_cpu"));
        modeTwo = (TextView) findViewById(ChessUi.id(this, "chess_mode_2p"));
        diffEasy = (TextView) findViewById(ChessUi.id(this, "chess_diff_easy"));
        diffMed = (TextView) findViewById(ChessUi.id(this, "chess_diff_med"));
        diffHard = (TextView) findViewById(ChessUi.id(this, "chess_diff_hard"));
        colorWhite = (TextView) findViewById(ChessUi.id(this, "chess_color_white"));
        colorBlack = (TextView) findViewById(ChessUi.id(this, "chess_color_black"));
        recentList = (LinearLayout) findViewById(ChessUi.id(this, "chess_recent_list"));

        ChessUi.applyCrispText(rootView);

        header = new ChessHeader(this);
        header.bind();

        ChessUi.bind(modeCpu, new Runnable() {
            @Override
            public void run() {
                setMode(true);
            }
        });
        ChessUi.bind(modeTwo, new Runnable() {
            @Override
            public void run() {
                setMode(false);
            }
        });
        ChessUi.bind(diffEasy, new Runnable() {
            @Override
            public void run() {
                setDifficulty("easy");
            }
        });
        ChessUi.bind(diffMed, new Runnable() {
            @Override
            public void run() {
                setDifficulty("med");
            }
        });
        ChessUi.bind(diffHard, new Runnable() {
            @Override
            public void run() {
                setDifficulty("hard");
            }
        });
        ChessUi.bind(colorWhite, new Runnable() {
            @Override
            public void run() {
                setPlayerColor(ChessEngine.WHITE);
            }
        });
        ChessUi.bind(colorBlack, new Runnable() {
            @Override
            public void run() {
                setPlayerColor(ChessEngine.BLACK);
            }
        });

        View start = findViewById(ChessUi.id(this, "chess_start"));
        ChessUi.bind(start, new Runnable() {
            @Override
            public void run() {
                startGame();
            }
        });
        View viewAll = findViewById(ChessUi.id(this, "chess_view_all"));
        ChessUi.bind(viewAll, new Runnable() {
            @Override
            public void run() {
                Log.i(TAG, "open history");
                startActivity(new Intent(ChessActivity.this, ChessHistoryActivity.class));
            }
        });

        updateStyles();
        Log.i(TAG, "open");
    }

    @Override
    protected void onResume() {
        super.onResume();
        if (header != null) header.resume();
        renderRecent();
    }

    @Override
    protected void onPause() {
        super.onPause();
        if (header != null) header.pause();
    }

    private void setMode(boolean cpu) {
        if (vsCpu == cpu) return;
        vsCpu = cpu;
        updateStyles();
        Log.i(TAG, "mode=" + (cpu ? "cpu" : "2p"));
    }

    private void setDifficulty(String d) {
        if (difficulty.equals(d)) return;
        difficulty = d;
        updateStyles();
        Log.i(TAG, "difficulty=" + d);
    }

    private void setPlayerColor(int color) {
        if (playerColor == color) return;
        playerColor = color;
        updateStyles();
        Log.i(TAG, "color=" + (color == ChessEngine.WHITE ? "white" : "black"));
    }

    private void updateStyles() {
        if (modeCpu != null) modeCpu.setSelected(vsCpu);
        if (modeTwo != null) modeTwo.setSelected(!vsCpu);
        if (cpuOptions != null) {
            cpuOptions.setVisibility(vsCpu ? View.VISIBLE : View.GONE);
        }
        if (diffEasy != null) diffEasy.setSelected("easy".equals(difficulty));
        if (diffMed != null) diffMed.setSelected("med".equals(difficulty));
        if (diffHard != null) diffHard.setSelected("hard".equals(difficulty));
        if (colorWhite != null) colorWhite.setSelected(playerColor == ChessEngine.WHITE);
        if (colorBlack != null) colorBlack.setSelected(playerColor == ChessEngine.BLACK);
    }

    private void startGame() {
        Intent i = new Intent(this, ChessGameActivity.class);
        i.putExtra(EXTRA_MODE, vsCpu ? "cpu" : "2p");
        i.putExtra(EXTRA_DIFFICULTY, difficulty);
        i.putExtra(EXTRA_COLOR, playerColor == ChessEngine.BLACK ? "black" : "white");
        startActivity(i);
        Log.i(TAG, "start game mode=" + (vsCpu ? "cpu" : "2p")
                + " difficulty=" + difficulty
                + " color=" + (playerColor == ChessEngine.BLACK ? "black" : "white"));
    }

    private void renderRecent() {
        if (recentList == null) return;
        recentList.removeAllViews();
        ArrayList<ChessStore.Entry> all = ChessStore.loadHistory(this);
        if (all.isEmpty()) {
            TextView empty = new TextView(this);
            empty.setText("No finished games yet.");
            empty.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15f);
            empty.setTextColor(0xFF444444);
            empty.setGravity(Gravity.CENTER);
            empty.getPaint().setAntiAlias(false);
            empty.setLayoutParams(new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
            recentList.addView(empty);
            return;
        }
        int cardLayout = ChessUi.res(this, "chess_recent_card", "layout");
        LayoutInflater inflater = LayoutInflater.from(this);
        for (int slot = 0; slot < 3; slot++) {
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
            lp.bottomMargin = ChessUi.dp(this, 6f);
            if (slot < all.size() && cardLayout != 0) {
                View card = inflater.inflate(cardLayout, recentList, false);
                card.setLayoutParams(lp);
                ChessStore.Entry e = all.get(slot);
                TextView result = (TextView) card.findViewById(
                        ChessUi.id(this, "chess_recent_result"));
                TextView detail = (TextView) card.findViewById(
                        ChessUi.id(this, "chess_recent_detail"));
                if (result != null) result.setText(e.resultLabel());
                if (detail != null) {
                    detail.setText(e.modeLabel() + "  |  " + e.colorLabel()
                            + "  |  " + e.moves + " moves");
                }
                ChessUi.applyCrispText(card);
                recentList.addView(card);
            } else {
                View spacer = new View(this);
                spacer.setLayoutParams(lp);
                recentList.addView(spacer);
            }
        }
    }
}
