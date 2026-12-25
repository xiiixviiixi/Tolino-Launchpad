package de.telekom.epub.ui.game2048;

import android.app.Activity;
import android.os.Bundle;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.widget.TextView;

/**
 * Offline E-Ink 2048: swipe-only board, Undo/New Game, win and game-over modals,
 * persistence in SharedPreferences, and GC16 full refresh every 15 moves.
 */
public final class Game2048Activity extends Activity {
    private static final String TAG = "TOLINO_2048";
    private static final int FLASH_EVERY_MOVES = 15;

    private View rootView;
    private Game2048Header header;
    private Game2048BoardView boardView;
    private TextView scoreView;
    private TextView bestView;
    private TextView undoButton;
    private View winOverlay;
    private TextView winScore;
    private TextView winKeepButton;
    private TextView winNewButton;
    private View overOverlay;
    private TextView overScore;
    private TextView overBestBadge;
    private TextView playAgainButton;

    private final Game2048Engine engine = new Game2048Engine();
    private int bestScore = 0;
    private boolean hasWon = false;
    private boolean beatBest = false;
    private int moveCount = 0;
    private int[] prevBoard = new int[Game2048Engine.CELLS];
    private int[] moveBefore = new int[Game2048Engine.CELLS];
    private int prevScore = 0;
    private boolean hasPrev = false;
    private boolean gameOver = false;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        int layout = Game2048Ui.res(this, "activity_game2048", "layout");
        if (layout == 0) {
            Log.e(TAG, "activity_game2048 layout missing");
            finish();
            return;
        }
        setContentView(layout);

        rootView = findViewById(Game2048Ui.id(this, "game2048_root"));
        boardView = (Game2048BoardView) findViewById(Game2048Ui.id(this, "game2048_board"));
        scoreView = (TextView) findViewById(Game2048Ui.id(this, "game2048_score"));
        bestView = (TextView) findViewById(Game2048Ui.id(this, "game2048_best"));
        undoButton = (TextView) findViewById(Game2048Ui.id(this, "game2048_undo"));
        winOverlay = findViewById(Game2048Ui.id(this, "game2048_win_overlay"));
        winScore = (TextView) findViewById(Game2048Ui.id(this, "game2048_win_score"));
        winKeepButton = (TextView) findViewById(Game2048Ui.id(this, "game2048_win_keep"));
        winNewButton = (TextView) findViewById(Game2048Ui.id(this, "game2048_win_new"));
        overOverlay = findViewById(Game2048Ui.id(this, "game2048_gameover_overlay"));
        overScore = (TextView) findViewById(Game2048Ui.id(this, "game2048_over_score"));
        overBestBadge = (TextView) findViewById(Game2048Ui.id(this, "game2048_over_best"));
        playAgainButton = (TextView) findViewById(Game2048Ui.id(this, "game2048_over_play_again"));

        Game2048Ui.applyCrispText(rootView);

        header = new Game2048Header(this);
        header.bind();

        Game2048Ui.bind(undoButton, new Runnable() {
            @Override
            public void run() {
                undoMove();
            }
        });
        TextView newGameButton = (TextView) findViewById(Game2048Ui.id(this, "game2048_new_game"));
        Game2048Ui.bind(newGameButton, new Runnable() {
            @Override
            public void run() {
                Log.i(TAG, "new game button");
                startNewGame();
            }
        });
        Game2048Ui.bind(winKeepButton, new Runnable() {
            @Override
            public void run() {
                Log.i(TAG, "keep playing");
                if (winOverlay != null) winOverlay.setVisibility(View.GONE);
                checkGameOver();
            }
        });
        Game2048Ui.bind(winNewButton, new Runnable() {
            @Override
            public void run() {
                Log.i(TAG, "win new game");
                startNewGame();
            }
        });
        Game2048Ui.bind(playAgainButton, new Runnable() {
            @Override
            public void run() {
                Log.i(TAG, "play again");
                startNewGame();
            }
        });

        setupSwipe();

        loadState();
        render();
        Log.i(TAG, "open score=" + engine.score + " best=" + bestScore
                + " moves=" + moveCount + " won=" + hasWon);
        checkGameOver();
    }

    @Override
    protected void onResume() {
        super.onResume();
        if (header != null) header.resume();
    }

    @Override
    protected void onPause() {
        super.onPause();
        saveState();
        if (header != null) header.pause();
    }

    private void setupSwipe() {
        if (boardView == null) return;
        final int slop = ViewConfiguration.get(this).getScaledTouchSlop();
        final int minSwipe = Math.max(Game2048Ui.dp(this, 40f), slop * 2);
        boardView.setOnTouchListener(new View.OnTouchListener() {
            private float downX;
            private float downY;
            private boolean tracking = false;

            @Override
            public boolean onTouch(View v, MotionEvent ev) {
                int action = ev.getActionMasked();
                if (action == MotionEvent.ACTION_DOWN) {
                    downX = ev.getX();
                    downY = ev.getY();
                    tracking = true;
                    return true;
                }
                if (action == MotionEvent.ACTION_CANCEL) {
                    tracking = false;
                    return true;
                }
                if (action == MotionEvent.ACTION_UP) {
                    if (tracking) {
                        tracking = false;
                        float dx = ev.getX() - downX;
                        float dy = ev.getY() - downY;
                        float ax = Math.abs(dx);
                        float ay = Math.abs(dy);
                        if (Math.max(ax, ay) >= minSwipe) {
                            int dir;
                            if (ax >= ay) {
                                dir = dx > 0f ? Game2048Engine.RIGHT : Game2048Engine.LEFT;
                            } else {
                                dir = dy > 0f ? Game2048Engine.DOWN : Game2048Engine.UP;
                            }
                            handleSwipe(dir);
                        }
                    }
                    return true;
                }
                return true;
            }
        });
    }

    private void loadState() {
        Game2048Store.State s = Game2048Store.load(this);
        bestScore = s.best;
        if (s.board != null && engineHasTile(s.board)) {
            engine.load(s.board, s.score);
            hasWon = s.hasWon;
            beatBest = s.beatBest;
            moveCount = s.moves;
            prevBoard = s.prevBoard.clone();
            prevScore = s.prevScore;
            hasPrev = s.hasPrev;
        } else {
            engine.reset();
            hasWon = false;
            beatBest = false;
            moveCount = 0;
            prevBoard = new int[Game2048Engine.CELLS];
            prevScore = 0;
            hasPrev = false;
            saveState();
        }
        gameOver = false;
    }

    private static boolean engineHasTile(int[] board) {
        for (int i = 0; i < board.length; i++) {
            if (board[i] != 0) return true;
        }
        return false;
    }

    private void saveState() {
        Game2048Store.State s = new Game2048Store.State();
        s.board = engine.board.clone();
        s.score = engine.score;
        s.best = bestScore;
        s.hasWon = hasWon;
        s.beatBest = beatBest;
        s.moves = moveCount;
        s.prevBoard = prevBoard.clone();
        s.prevScore = prevScore;
        s.hasPrev = hasPrev;
        Game2048Store.save(this, s);
    }

    private void handleSwipe(int dir) {
        if (isOverlayVisible(winOverlay) || isOverlayVisible(overOverlay)) return;
        int beforeScore = engine.score;
        if (!engine.move(dir, moveBefore)) return;

        int[] oldPrev = prevBoard;
        prevBoard = moveBefore;
        moveBefore = oldPrev;
        prevScore = beforeScore;
        hasPrev = true;
        moveCount++;
        if (engine.score > bestScore) {
            beatBest = true;
            bestScore = engine.score;
        }

        boolean justWon = false;
        if (!hasWon && engine.maxTile() >= Game2048Engine.WIN_VALUE) {
            hasWon = true;
            justWon = true;
        }
        boolean over = !engine.canMove();
        gameOver = over;

        render();

        if (justWon) {
            Log.i(TAG, "win reached score=" + engine.score + " moves=" + moveCount);
            showWin();
            saveState();
            Game2048Eink.fullRefresh(rootView, true);
            if (over && overOverlay != null) {
                // Let "Keep Playing" lead straight to the game-over card.
                updateGameOverViews();
            }
            return;
        }
        if (over) {
            Log.i(TAG, "game over score=" + engine.score + " moves=" + moveCount);
            showGameOver();
            saveState();
            Game2048Eink.fullRefresh(rootView, true);
            return;
        }
        saveState();
        if (moveCount % FLASH_EVERY_MOVES == 0) {
            Log.i(TAG, "auto gc16 flash moves=" + moveCount);
            Game2048Eink.fullRefresh(rootView, true);
        }
    }

    private void undoMove() {
        if (!hasPrev) return;
        engine.load(prevBoard, prevScore);
        int[] oldPrev = prevBoard;
        prevBoard = moveBefore;
        moveBefore = oldPrev;
        prevScore = 0;
        hasPrev = false;
        gameOver = false;
        if (winOverlay != null) winOverlay.setVisibility(View.GONE);
        if (overOverlay != null) overOverlay.setVisibility(View.GONE);
        render();
        saveState();
        Log.i(TAG, "undo score=" + engine.score + " moves=" + moveCount);
    }

    private void startNewGame() {
        engine.reset();
        hasWon = false;
        beatBest = false;
        moveCount = 0;
        prevBoard = new int[Game2048Engine.CELLS];
        prevScore = 0;
        hasPrev = false;
        gameOver = false;
        if (winOverlay != null) winOverlay.setVisibility(View.GONE);
        if (overOverlay != null) overOverlay.setVisibility(View.GONE);
        render();
        saveState();
        Log.i(TAG, "new game best=" + bestScore);
    }

    private void render() {
        if (boardView != null) boardView.setBoard(engine.board);
        if (scoreView != null) scoreView.setText(String.valueOf(engine.score));
        if (bestView != null) bestView.setText(String.valueOf(bestScore));
        if (undoButton != null) {
            undoButton.setEnabled(hasPrev);
        }
    }

    private void showWin() {
        if (winScore != null) winScore.setText("Score " + engine.score);
        if (winOverlay != null) winOverlay.setVisibility(View.VISIBLE);
        if (overOverlay != null) overOverlay.setVisibility(View.GONE);
    }

    private void showGameOver() {
        updateGameOverViews();
        if (winOverlay != null) winOverlay.setVisibility(View.GONE);
        if (overOverlay != null) overOverlay.setVisibility(View.VISIBLE);
    }

    private void updateGameOverViews() {
        if (overScore != null) overScore.setText("Score " + engine.score);
        if (overBestBadge != null) {
            if (beatBest) {
                overBestBadge.setText("NEW BEST " + bestScore);
                overBestBadge.setVisibility(View.VISIBLE);
            } else {
                overBestBadge.setVisibility(View.GONE);
            }
        }
    }

    private void checkGameOver() {
        if (gameOver && isOverlayVisible(winOverlay)) {
            // Win modal is showing; keep playing may reveal game over.
            return;
        }
        if (!gameOver && !engine.canMove()) {
            gameOver = true;
            showGameOver();
            saveState();
            Game2048Eink.fullRefresh(rootView, true);
            Log.i(TAG, "game over on load score=" + engine.score);
        } else if (gameOver) {
            showGameOver();
        }
    }

    private boolean isOverlayVisible(View overlay) {
        return overlay != null && overlay.getVisibility() == View.VISIBLE;
    }
}
