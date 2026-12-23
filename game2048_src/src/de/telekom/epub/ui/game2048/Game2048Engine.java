package de.telekom.epub.ui.game2048;

import java.util.Arrays;
import java.util.Random;

/** Pure 4x4 2048 rules: slide, merge once per tile, score, spawn, game-over check. */
final class Game2048Engine {
    static final int SIZE = 4;
    static final int CELLS = SIZE * SIZE;
    static final int UP = 0;
    static final int RIGHT = 1;
    static final int DOWN = 2;
    static final int LEFT = 3;
    static final int WIN_VALUE = 2048;

    final int[] board = new int[CELLS];
    int score;
    private final Random random = new Random();

    void reset() {
        Arrays.fill(board, 0);
        score = 0;
        spawn();
        spawn();
    }

    void load(int[] saved, int savedScore) {
        Arrays.fill(board, 0);
        if (saved != null) {
            int n = Math.min(CELLS, saved.length);
            for (int i = 0; i < n; i++) board[i] = saved[i];
        }
        score = Math.max(0, savedScore);
    }

    void restore(int[] saved, int savedScore) {
        load(saved, savedScore);
    }

    void spawn() {
        int empty = 0;
        for (int i = 0; i < CELLS; i++) {
            if (board[i] == 0) empty++;
        }
        if (empty == 0) return;
        int pick = random.nextInt(empty);
        int value = random.nextInt(10) == 0 ? 4 : 2;
        for (int i = 0; i < CELLS; i++) {
            if (board[i] != 0) continue;
            if (pick == 0) {
                board[i] = value;
                return;
            }
            pick--;
        }
    }

    /** Applies one move. Returns true if the board changed and a tile spawned. */
    boolean move(int dir) {
        int[] before = board.clone();
        int gained = 0;
        int[] line = new int[SIZE];
        int[] out = new int[SIZE];
        boolean[] merged = new boolean[SIZE];

        for (int lineIndex = 0; lineIndex < SIZE; lineIndex++) {
            for (int i = 0; i < SIZE; i++) {
                line[i] = valueAt(dir, lineIndex, i);
            }
            Arrays.fill(out, 0);
            Arrays.fill(merged, false);
            int count = 0;
            for (int i = 0; i < SIZE; i++) {
                int v = line[i];
                if (v == 0) continue;
                if (count > 0 && out[count - 1] == v && !merged[count - 1]) {
                    out[count - 1] = v * 2;
                    merged[count - 1] = true;
                    gained += v * 2;
                } else {
                    out[count++] = v;
                }
            }
            for (int i = 0; i < SIZE; i++) {
                setValueAt(dir, lineIndex, i, out[i]);
            }
        }

        boolean changed = !Arrays.equals(before, board);
        if (!changed) return false;
        score += gained;
        spawn();
        return true;
    }

    // Travel order is 0..3 from the destination edge toward the source edge.
    private int valueAt(int dir, int lineIndex, int pos) {
        switch (dir) {
            case LEFT:
                return board[lineIndex * SIZE + pos];
            case RIGHT:
                return board[lineIndex * SIZE + (SIZE - 1 - pos)];
            case UP:
                return board[pos * SIZE + lineIndex];
            case DOWN:
                return board[(SIZE - 1 - pos) * SIZE + lineIndex];
            default:
                return 0;
        }
    }

    private void setValueAt(int dir, int lineIndex, int pos, int value) {
        switch (dir) {
            case LEFT:
                board[lineIndex * SIZE + pos] = value;
                break;
            case RIGHT:
                board[lineIndex * SIZE + (SIZE - 1 - pos)] = value;
                break;
            case UP:
                board[pos * SIZE + lineIndex] = value;
                break;
            case DOWN:
                board[(SIZE - 1 - pos) * SIZE + lineIndex] = value;
                break;
            default:
                break;
        }
    }

    boolean canMove() {
        for (int i = 0; i < CELLS; i++) {
            if (board[i] == 0) return true;
        }
        for (int r = 0; r < SIZE; r++) {
            for (int c = 0; c < SIZE; c++) {
                int v = board[r * SIZE + c];
                if (c + 1 < SIZE && board[r * SIZE + c + 1] == v) return true;
                if (r + 1 < SIZE && board[(r + 1) * SIZE + c] == v) return true;
            }
        }
        return false;
    }

    int maxTile() {
        int max = 0;
        for (int i = 0; i < CELLS; i++) {
            if (board[i] > max) max = board[i];
        }
        return max;
    }

    static boolean isValidTile(int v) {
        if (v == 0) return true;
        if (v < 0 || v > (1 << 20)) return false;
        return (v & (v - 1)) == 0;
    }

    static boolean isValidBoard(int[] saved) {
        if (saved == null || saved.length != CELLS) return false;
        for (int i = 0; i < CELLS; i++) {
            if (!isValidTile(saved[i])) return false;
        }
        return true;
    }
}
