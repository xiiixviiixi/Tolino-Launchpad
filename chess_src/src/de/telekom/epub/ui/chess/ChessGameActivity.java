package de.telekom.epub.ui.chess;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/** Active chess game: status, player rows, board, Undo/New Game/Flip, game over modal. */
public final class ChessGameActivity extends Activity {
    private static final String TAG = "TOLINO_CHESS";

    private View rootView;
    private ChessHeader header;
    private ChessBoardView boardView;
    private TextView statusView;
    private TextView topLabel;
    private TextView topDetail;
    private TextView bottomLabel;
    private TextView bottomDetail;
    private TextView undoButton;
    private TextView newGameButton;
    private TextView flipButton;
    private View gameOverOverlay;
    private TextView gameOverHeadline;
    private TextView gameOverSub;
    private TextView playAgainButton;
    private TextView mainMenuButton;

    private final ChessEngine engine = new ChessEngine();
    private final ArrayList<ChessEngine.Move> selectedMoves = new ArrayList<ChessEngine.Move>();
    private boolean vsCpu = true;
    private String difficulty = "med";
    private int playerColor = ChessEngine.WHITE;
    private boolean initialFlipped = false;
    private boolean flipped = false;
    private int selected = -1;
    private boolean gameOver = false;
    private boolean savedResult = false;
    private boolean cpuThinking = false;
    private Runnable pendingCpu;
    private final Handler mainHandler = new Handler(Looper.getMainLooper());
    private final ExecutorService cpuExecutor = Executors.newSingleThreadExecutor();
    private int cpuGeneration = 0;
    private boolean destroyed = false;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        int layout = ChessUi.res(this, "activity_chess_game", "layout");
        if (layout == 0) {
            Log.e(TAG, "activity_chess_game layout missing");
            finish();
            return;
        }
        setContentView(layout);

        rootView = findViewById(ChessUi.id(this, "chess_root"));
        boardView = (ChessBoardView) findViewById(ChessUi.id(this, "chess_board"));
        statusView = (TextView) findViewById(ChessUi.id(this, "chess_header_status"));
        if (statusView != null) statusView.setVisibility(View.VISIBLE);
        topLabel = (TextView) findViewById(ChessUi.id(this, "chess_top_label"));
        topDetail = (TextView) findViewById(ChessUi.id(this, "chess_top_detail"));
        bottomLabel = (TextView) findViewById(ChessUi.id(this, "chess_bottom_label"));
        bottomDetail = (TextView) findViewById(ChessUi.id(this, "chess_bottom_detail"));
        undoButton = (TextView) findViewById(ChessUi.id(this, "chess_undo"));
        newGameButton = (TextView) findViewById(ChessUi.id(this, "chess_new_game"));
        flipButton = (TextView) findViewById(ChessUi.id(this, "chess_flip"));
        gameOverOverlay = findViewById(ChessUi.id(this, "chess_gameover_overlay"));
        gameOverHeadline = (TextView) findViewById(ChessUi.id(this, "chess_go_headline"));
        gameOverSub = (TextView) findViewById(ChessUi.id(this, "chess_go_sub"));
        playAgainButton = (TextView) findViewById(ChessUi.id(this, "chess_go_play_again"));
        mainMenuButton = (TextView) findViewById(ChessUi.id(this, "chess_go_menu"));

        Intent intent = getIntent();
        vsCpu = !"2p".equals(intent.getStringExtra(ChessActivity.EXTRA_MODE));
        String diff = intent.getStringExtra(ChessActivity.EXTRA_DIFFICULTY);
        if ("easy".equals(diff) || "hard".equals(diff) || "med".equals(diff)) {
            difficulty = diff;
        }
        String col = intent.getStringExtra(ChessActivity.EXTRA_COLOR);
        playerColor = "black".equals(col) ? ChessEngine.BLACK : ChessEngine.WHITE;
        initialFlipped = vsCpu && playerColor == ChessEngine.BLACK;
        flipped = initialFlipped;

        ChessUi.applyCrispText(rootView);

        header = new ChessHeader(this);
        header.bind();

        boardView.setListener(new ChessBoardView.OnSquareTapListener() {
            @Override
            public void onSquareTap(int square) {
                handleTap(square);
            }
        });
        ChessUi.bind(undoButton, new Runnable() {
            @Override
            public void run() {
                undoMove();
            }
        });
        ChessUi.bind(newGameButton, new Runnable() {
            @Override
            public void run() {
                Log.i(TAG, "new game button");
                startNewGame();
            }
        });
        ChessUi.bind(flipButton, new Runnable() {
            @Override
            public void run() {
                flipped = !flipped;
                Log.i(TAG, "flip=" + flipped);
                renderAll();
            }
        });
        ChessUi.bind(playAgainButton, new Runnable() {
            @Override
            public void run() {
                Log.i(TAG, "play again");
                startNewGame();
            }
        });
        ChessUi.bind(mainMenuButton, new Runnable() {
            @Override
            public void run() {
                Log.i(TAG, "main menu");
                finish();
            }
        });

        Log.i(TAG, "game open mode=" + (vsCpu ? "cpu" : "2p")
                + " difficulty=" + difficulty
                + " color=" + (playerColor == ChessEngine.BLACK ? "black" : "white"));
        startNewGame();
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

    @Override
    protected void onDestroy() {
        destroyed = true;
        cpuGeneration++;
        cpuThinking = false;
        if (pendingCpu != null && boardView != null) {
            boardView.removeCallbacks(pendingCpu);
        }
        pendingCpu = null;
        mainHandler.removeCallbacksAndMessages(null);
        cpuExecutor.shutdownNow();
        super.onDestroy();
    }

    private void startNewGame() {
        cpuGeneration++;
        engine.reset();
        gameOver = false;
        savedResult = false;
        cpuThinking = false;
        selected = -1;
        selectedMoves.clear();
        flipped = initialFlipped;
        if (gameOverOverlay != null) gameOverOverlay.setVisibility(View.GONE);
        if (boardView != null) boardView.setFlipped(flipped);
        renderAll();
        if (vsCpu && engine.getSide() != playerColor) {
            scheduleCpuMove();
        }
    }

    private void renderAll() {
        if (boardView != null) {
            boardView.setState(engine.getBoard(), selected, selectedMoves, flipped);
        }
        updateStatus();
        updatePlayers();
        updateButtons();
    }

    private void updateStatus() {
        if (statusView == null) return;
        if (gameOver) {
            statusView.setText("Game Over");
            return;
        }
        String s = engine.getSide() == ChessEngine.WHITE ? "White to Move" : "Black to Move";
        if (engine.isCheck()) s = "CHECK!  " + s;
        statusView.setText(s);
    }

    private void updatePlayers() {
        int whiteMaterial = 0;
        int blackMaterial = 0;
        int whitePieces = 0;
        int blackPieces = 0;
        int[] b = engine.getBoard();
        for (int i = 0; i < 64; i++) {
            int p = b[i];
            if (p == 0) continue;
            int t = Math.abs(p);
            if (t == ChessEngine.KING) continue;
            int v = displayValue(t);
            if (p > 0) {
                whiteMaterial += v;
                whitePieces++;
            } else {
                blackMaterial += v;
                blackPieces++;
            }
        }
        int topColor = flipped ? ChessEngine.WHITE : ChessEngine.BLACK;
        int bottomColor = -topColor;
        if (topLabel != null) topLabel.setText(labelForColor(topColor));
        if (bottomLabel != null) bottomLabel.setText(labelForColor(bottomColor));
        if (topDetail != null) {
            topDetail.setText(detailForColor(topColor, whiteMaterial, blackMaterial,
                    whitePieces, blackPieces));
        }
        if (bottomDetail != null) {
            bottomDetail.setText(detailForColor(bottomColor, whiteMaterial, blackMaterial,
                    whitePieces, blackPieces));
        }
    }

    private static int displayValue(int type) {
        switch (type) {
            case ChessEngine.PAWN:
                return 1;
            case ChessEngine.KNIGHT:
            case ChessEngine.BISHOP:
                return 3;
            case ChessEngine.ROOK:
                return 5;
            case ChessEngine.QUEEN:
                return 9;
            default:
                return 0;
        }
    }

    private String labelForColor(int color) {
        String cname = color == ChessEngine.WHITE ? "White" : "Black";
        if (vsCpu) {
            return (color == playerColor ? "You (" : "CPU (") + cname + ")";
        }
        return cname + " Player";
    }

    private String detailForColor(int color, int whiteMaterial, int blackMaterial,
            int whitePieces, int blackPieces) {
        int captured = color == ChessEngine.WHITE ? 15 - blackPieces : 15 - whitePieces;
        int balance = color == ChessEngine.WHITE
                ? whiteMaterial - blackMaterial : blackMaterial - whiteMaterial;
        String bal = balance > 0 ? "+" + balance : String.valueOf(balance);
        if (balance == 0) bal = "Even";
        return "Captured: " + captured + "  |  " + bal;
    }

    private void updateButtons() {
        if (undoButton != null) {
            boolean canUndo = !gameOver && !cpuThinking
                    && (vsCpu ? engine.getMoveCount() >= 2 : engine.getMoveCount() >= 1);
            undoButton.setEnabled(canUndo);
        }
        if (newGameButton != null) newGameButton.setEnabled(!cpuThinking);
        if (flipButton != null) flipButton.setEnabled(!cpuThinking);
    }

    private void handleTap(int sq) {
        if (gameOver || cpuThinking) return;
        if (vsCpu && engine.getSide() != playerColor) return;
        int[] b = engine.getBoard();
        int piece = b[sq];

        if (selected >= 0) {
            if (sq == selected) {
                selected = -1;
                selectedMoves.clear();
                renderAll();
                return;
            }
            final ArrayList<ChessEngine.Move> matches = new ArrayList<ChessEngine.Move>();
            for (int i = 0; i < selectedMoves.size(); i++) {
                ChessEngine.Move m = selectedMoves.get(i);
                if (m.to == sq) matches.add(m);
            }
            if (!matches.isEmpty()) {
                if (matches.size() > 1) {
                    Log.i(TAG, "promotion picker from=" + sqName(selected) + " to=" + sqName(sq));
                    ChessDialogs.showPromotion(this, new ChessDialogs.PromotionListener() {
                        @Override
                        public void onPromote(int pieceType) {
                            for (int i = 0; i < matches.size(); i++) {
                                ChessEngine.Move m = matches.get(i);
                                if (m.promo == pieceType) {
                                    applyMove(m);
                                    return;
                                }
                            }
                        }
                    });
                } else {
                    applyMove(matches.get(0));
                }
                return;
            }
        }

        if (piece != 0 && (piece > 0 ? ChessEngine.WHITE : ChessEngine.BLACK) == engine.getSide()) {
            selected = sq;
            selectedMoves.clear();
            ArrayList<ChessEngine.Move> legal = engine.legalMoves();
            for (int i = 0; i < legal.size(); i++) {
                ChessEngine.Move m = legal.get(i);
                if (m.from == sq) selectedMoves.add(m);
            }
            renderAll();
            Log.i(TAG, "select " + sqName(sq) + " moves=" + selectedMoves.size());
        } else if (selected >= 0) {
            selected = -1;
            selectedMoves.clear();
            renderAll();
        }
    }

    private void applyMove(ChessEngine.Move m) {
        if (m == null || gameOver) return;
        int mover = engine.getSide();
        engine.makeMove(m);
        selected = -1;
        selectedMoves.clear();
        Log.i(TAG, "move " + (mover == ChessEngine.WHITE ? "W" : "B")
                + " " + sqName(m.from) + "-" + sqName(m.to)
                + (m.promo != 0 ? "=" + promoLetter(m.promo) : ""));
        renderAll();
        checkGameOver();
        if (!gameOver && vsCpu && engine.getSide() != playerColor) {
            scheduleCpuMove();
        }
    }

    private void scheduleCpuMove() {
        if (gameOver || cpuThinking) return;
        if (engine.getSide() == playerColor) return;
        cpuThinking = true;
        updateButtons();
        final int generation = ++cpuGeneration;
        pendingCpu = new Runnable() {
            @Override
            public void run() {
                pendingCpu = null;
                if (destroyed || isFinishing() || generation != cpuGeneration
                        || gameOver || !cpuThinking) return;
                if (engine.getSide() == playerColor) {
                    cpuThinking = false;
                    updateButtons();
                    return;
                }
                try {
                    cpuExecutor.execute(new Runnable() {
                        @Override
                        public void run() {
                            long t0 = System.currentTimeMillis();
                            final ChessEngine.Move m = ChessAi.choose(engine, difficulty);
                            final long ms = System.currentTimeMillis() - t0;
                            mainHandler.post(new Runnable() {
                                @Override
                                public void run() {
                                    if (destroyed || isFinishing() || generation != cpuGeneration
                                            || gameOver || !cpuThinking) return;
                                    cpuThinking = false;
                                    if (m == null) {
                                        Log.w(TAG, "cpu no move");
                                        checkGameOver();
                                        return;
                                    }
                                    Log.i(TAG, "cpu " + difficulty + " " + sqName(m.from) + "-" + sqName(m.to)
                                            + " ms=" + ms);
                                    applyMove(m);
                                }
                            });
                        }
                    });
                } catch (Throwable t) {
                    cpuThinking = false;
                    updateButtons();
                }
            }
        };
        boardView.postDelayed(pendingCpu, 100);
    }

    private void undoMove() {
        if (gameOver || cpuThinking) return;
        int count = engine.getMoveCount();
        if (vsCpu) {
            if (count < 2) return;
            engine.undo();
            engine.undo();
        } else {
            if (count < 1) return;
            engine.undo();
        }
        selected = -1;
        selectedMoves.clear();
        renderAll();
        Log.i(TAG, "undo from=" + count + " to=" + engine.getMoveCount());
    }

    private void checkGameOver() {
        ArrayList<ChessEngine.Move> legal = engine.legalMoves();
        boolean inCheck = engine.isCheck();
        String headline = null;
        String sub = null;
        String result = null;
        String colorField = "";
        int winner = 0;

        if (legal.isEmpty()) {
            if (inCheck) {
                winner = -engine.getSide();
                sub = "Checkmate";
                if (vsCpu) {
                    boolean win = winner == playerColor;
                    headline = win ? "You Win!" : "You Lose!";
                    result = win ? "WIN" : "LOSS";
                    colorField = colorKey(playerColor);
                } else {
                    headline = winner == ChessEngine.WHITE ? "White Wins!" : "Black Wins!";
                    result = "WIN";
                    colorField = colorKey(winner);
                }
            } else {
                headline = "Stalemate";
                sub = "No legal moves";
                result = "DRAW";
                colorField = vsCpu ? colorKey(playerColor) : "";
            }
        } else if (engine.isFiftyMoveDraw()) {
            headline = "Draw";
            sub = "50-move rule";
            result = "DRAW";
            colorField = vsCpu ? colorKey(playerColor) : "";
        } else if (engine.isInsufficientMaterial()) {
            headline = "Draw";
            sub = "Insufficient material";
            result = "DRAW";
            colorField = vsCpu ? colorKey(playerColor) : "";
        }
        if (headline == null) return;
        finishGame(headline, sub, result, colorField);
    }

    private void finishGame(String headline, String sub, String result, String colorField) {
        gameOver = true;
        cpuThinking = false;
        selected = -1;
        selectedMoves.clear();
        renderAll();

        if (gameOverHeadline != null) gameOverHeadline.setText(headline);
        if (gameOverSub != null) gameOverSub.setText(sub);
        if (gameOverOverlay != null) gameOverOverlay.setVisibility(View.VISIBLE);

        if (!savedResult) {
            savedResult = true;
            ChessStore.Entry e = new ChessStore.Entry();
            e.mode = vsCpu ? "cpu" : "2p";
            e.difficulty = difficulty;
            e.playerColor = colorField;
            e.result = result;
            e.moves = engine.getMoveCount();
            e.time = System.currentTimeMillis();
            ChessStore.addEntry(this, e);
        }
        Log.i(TAG, "game over headline=" + headline + " result=" + result
                + " moves=" + engine.getMoveCount());
    }

    private static String colorKey(int color) {
        return color == ChessEngine.WHITE ? "white" : "black";
    }

    private static String sqName(int sq) {
        char file = (char) ('a' + sq % 8);
        int rank = 8 - sq / 8;
        return "" + file + rank;
    }

    private static String promoLetter(int type) {
        if (type == ChessEngine.ROOK) return "R";
        if (type == ChessEngine.BISHOP) return "B";
        if (type == ChessEngine.KNIGHT) return "N";
        return "Q";
    }
}
