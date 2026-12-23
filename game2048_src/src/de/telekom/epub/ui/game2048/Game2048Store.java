package de.telekom.epub.ui.game2048;

import android.content.Context;
import android.content.SharedPreferences;
import android.util.Log;

/** SharedPreferences persistence for board, score, undo snapshot, best score and win flag. */
final class Game2048Store {
    static final String PREFS = "tolino_game2048";
    private static final String TAG = "TOLINO_2048";
    private static final String KEY_BOARD = "board";
    private static final String KEY_SCORE = "score";
    private static final String KEY_PREV_BOARD = "previousBoard";
    private static final String KEY_PREV_SCORE = "previousScore";
    private static final String KEY_HAS_PREV = "hasPrevious";
    private static final String KEY_BEST = "bestScore";
    private static final String KEY_WON = "hasWon";
    private static final String KEY_BEAT = "beatBest";
    private static final String KEY_MOVES = "moves";

    static final class State {
        int[] board;
        int score;
        int[] prevBoard = new int[Game2048Engine.CELLS];
        int prevScore;
        boolean hasPrev;
        int best;
        boolean hasWon;
        boolean beatBest;
        int moves;
    }

    private Game2048Store() {}

    private static SharedPreferences prefs(Context context) {
        return context.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    static State load(Context context) {
        State s = new State();
        try {
            SharedPreferences p = prefs(context);
            s.best = Math.max(0, p.getInt(KEY_BEST, 0));
            s.score = Math.max(0, p.getInt(KEY_SCORE, 0));
            s.prevScore = Math.max(0, p.getInt(KEY_PREV_SCORE, 0));
            s.hasPrev = p.getBoolean(KEY_HAS_PREV, false);
            s.hasWon = p.getBoolean(KEY_WON, false);
            s.beatBest = p.getBoolean(KEY_BEAT, false);
            s.moves = Math.max(0, p.getInt(KEY_MOVES, 0));
            int[] board = parseInts(p.getString(KEY_BOARD, null));
            s.board = Game2048Engine.isValidBoard(board) ? board : null;
            int[] prev = parseInts(p.getString(KEY_PREV_BOARD, null));
            if (Game2048Engine.isValidBoard(prev)) {
                s.prevBoard = prev;
            } else {
                s.hasPrev = false;
            }
        } catch (Throwable t) {
            Log.w(TAG, "load failed: " + t);
            s.board = null;
        }
        return s;
    }

    static void save(Context context, State s) {
        try {
            SharedPreferences.Editor e = prefs(context).edit();
            e.putString(KEY_BOARD, join(s.board));
            e.putInt(KEY_SCORE, s.score);
            e.putString(KEY_PREV_BOARD, join(s.prevBoard));
            e.putInt(KEY_PREV_SCORE, s.prevScore);
            e.putBoolean(KEY_HAS_PREV, s.hasPrev);
            e.putInt(KEY_BEST, s.best);
            e.putBoolean(KEY_WON, s.hasWon);
            e.putBoolean(KEY_BEAT, s.beatBest);
            e.putInt(KEY_MOVES, s.moves);
            e.apply();
        } catch (Throwable t) {
            Log.w(TAG, "save failed: " + t);
        }
    }

    private static String join(int[] values) {
        StringBuilder sb = new StringBuilder();
        if (values != null) {
            for (int i = 0; i < values.length; i++) {
                if (i > 0) sb.append(',');
                sb.append(values[i]);
            }
        }
        return sb.toString();
    }

    private static int[] parseInts(String value) {
        if (value == null || value.length() == 0) return null;
        String[] parts = value.split(",");
        if (parts.length != Game2048Engine.CELLS) return null;
        int[] out = new int[Game2048Engine.CELLS];
        try {
            for (int i = 0; i < out.length; i++) {
                out[i] = Integer.parseInt(parts[i].trim());
            }
        } catch (Throwable t) {
            return null;
        }
        return out;
    }
}
