package de.telekom.epub.ui.chess;

import java.util.ArrayList;

/**
 * Pure offline chess rules engine: legal move generation, castling, en passant,
 * promotion, check, checkmate, stalemate and simple draw detection.
 */
public final class ChessEngine {
    public static final int WHITE = 1;
    public static final int BLACK = -1;
    public static final int EMPTY = 0;
    public static final int PAWN = 1;
    public static final int KNIGHT = 2;
    public static final int BISHOP = 3;
    public static final int ROOK = 4;
    public static final int QUEEN = 5;
    public static final int KING = 6;

    public static final class Move {
        public int from;
        public int to;
        public int promo;
        public boolean capture;
        public boolean enPassant;
        public boolean castleKing;
        public boolean castleQueen;
        public boolean doublePawn;

        public Move(int from, int to) {
            this.from = from;
            this.to = to;
        }
    }

    private static final class Snapshot {
        final int[] board;
        final int side;
        final boolean wk;
        final boolean wq;
        final boolean bk;
        final boolean bq;
        final int ep;
        final int halfMove;
        final int fullMove;
        final Move move;

        Snapshot(ChessEngine e, Move m) {
            board = e.board.clone();
            side = e.side;
            wk = e.wk;
            wq = e.wq;
            bk = e.bk;
            bq = e.bq;
            ep = e.ep;
            halfMove = e.halfMove;
            fullMove = e.fullMove;
            move = m;
        }
    }

    private final int[] board = new int[64];
    private int side = WHITE;
    private boolean wk = true;
    private boolean wq = true;
    private boolean bk = true;
    private boolean bq = true;
    private int ep = -1;
    private int halfMove = 0;
    private int fullMove = 1;
    private final ArrayList<Snapshot> stack = new ArrayList<Snapshot>();

    public ChessEngine() {
        reset();
    }

    /** Sets up the standard starting position. */
    public void reset() {
        for (int i = 0; i < 64; i++) board[i] = EMPTY;
        int[] back = {ROOK, KNIGHT, BISHOP, QUEEN, KING, BISHOP, KNIGHT, ROOK};
        for (int c = 0; c < 8; c++) {
            board[c] = -back[c];
            board[8 + c] = -PAWN;
            board[48 + c] = PAWN;
            board[56 + c] = back[c];
        }
        side = WHITE;
        wk = true;
        wq = true;
        bk = true;
        bq = true;
        ep = -1;
        halfMove = 0;
        fullMove = 1;
        stack.clear();
    }

    public int[] getBoard() {
        return board;
    }

    public int getSide() {
        return side;
    }

    public int getMoveCount() {
        return stack.size();
    }

    public Move getLastMove() {
        if (stack.isEmpty()) return null;
        return stack.get(stack.size() - 1).move;
    }

    public boolean isFiftyMoveDraw() {
        return halfMove >= 100;
    }

    public boolean isInsufficientMaterial() {
        int pieces = 0;
        for (int i = 0; i < 64; i++) {
            int p = board[i];
            if (p == EMPTY) continue;
            int t = Math.abs(p);
            if (t == KING) continue;
            if (t == PAWN || t == ROOK || t == QUEEN) return false;
            pieces++;
        }
        return pieces <= 1;
    }

    /** Positive means White is ahead in material, negative means Black. */
    public int materialScore() {
        int score = 0;
        for (int i = 0; i < 64; i++) {
            int p = board[i];
            if (p == EMPTY) continue;
            int v = pieceValue(Math.abs(p));
            if (p > 0) score += v;
            else score -= v;
        }
        return score;
    }

    public static int pieceValue(int type) {
        switch (type) {
            case PAWN:
                return 100;
            case KNIGHT:
                return 320;
            case BISHOP:
                return 330;
            case ROOK:
                return 500;
            case QUEEN:
                return 900;
            default:
                return 0;
        }
    }

    public boolean isCheck() {
        return isInCheck(side);
    }

    public boolean isInCheck(int color) {
        int kingSq = -1;
        int target = color == WHITE ? KING : -KING;
        for (int i = 0; i < 64; i++) {
            if (board[i] == target) {
                kingSq = i;
                break;
            }
        }
        if (kingSq < 0) return false;
        return isSquareAttacked(kingSq, -color);
    }

    public ArrayList<Move> legalMoves() {
        ArrayList<Move> pseudo = new ArrayList<Move>();
        generatePseudo(side, pseudo);
        ArrayList<Move> legal = new ArrayList<Move>();
        int mover = side;
        for (int i = 0; i < pseudo.size(); i++) {
            Move m = pseudo.get(i);
            makeMove(m);
            boolean safe = !isInCheck(mover);
            unmakeMove();
            if (safe) legal.add(m);
        }
        return legal;
    }

    public void makeMove(Move m) {
        stack.add(new Snapshot(this, m));
        apply(m);
    }

    public void unmakeMove() {
        if (stack.isEmpty()) return;
        Snapshot s = stack.remove(stack.size() - 1);
        System.arraycopy(s.board, 0, board, 0, 64);
        side = s.side;
        wk = s.wk;
        wq = s.wq;
        bk = s.bk;
        bq = s.bq;
        ep = s.ep;
        halfMove = s.halfMove;
        fullMove = s.fullMove;
    }

    public boolean undo() {
        if (stack.isEmpty()) return false;
        unmakeMove();
        return true;
    }

    private void apply(Move m) {
        int mover = side;
        int piece = board[m.from];
        int ptype = Math.abs(piece);
        int target = board[m.to];
        boolean isCapture = target != EMPTY || m.enPassant;
        boolean isPawn = ptype == PAWN;

        board[m.from] = EMPTY;
        if (m.enPassant) {
            int dir = mover == WHITE ? -8 : 8;
            int capSq = m.to - dir;
            if (capSq >= 0 && capSq < 64) board[capSq] = EMPTY;
        }
        if (m.promo != 0) {
            board[m.to] = mover * m.promo;
        } else {
            board[m.to] = piece;
        }

        if (m.castleKing) {
            if (mover == WHITE) {
                board[63] = EMPTY;
                board[61] = WHITE * ROOK;
            } else {
                board[7] = EMPTY;
                board[5] = BLACK * ROOK;
            }
        } else if (m.castleQueen) {
            if (mover == WHITE) {
                board[56] = EMPTY;
                board[59] = WHITE * ROOK;
            } else {
                board[0] = EMPTY;
                board[3] = BLACK * ROOK;
            }
        }

        if (m.from == 60 || m.to == 60) {
            wk = false;
            wq = false;
        }
        if (m.from == 63 || m.to == 63) wk = false;
        if (m.from == 56 || m.to == 56) wq = false;
        if (m.from == 4 || m.to == 4) {
            bk = false;
            bq = false;
        }
        if (m.from == 7 || m.to == 7) bk = false;
        if (m.from == 0 || m.to == 0) bq = false;

        if (isPawn && Math.abs(m.to - m.from) == 16) {
            ep = (m.from + m.to) / 2;
        } else {
            ep = -1;
        }

        if (isPawn || isCapture) halfMove = 0;
        else halfMove++;

        if (mover == BLACK) fullMove++;
        side = -mover;
    }

    private void generatePseudo(int forSide, ArrayList<Move> out) {
        for (int sq = 0; sq < 64; sq++) {
            int piece = board[sq];
            if (piece == EMPTY) continue;
            int color = piece > 0 ? WHITE : BLACK;
            if (color != forSide) continue;
            int type = Math.abs(piece);
            int r = sq / 8;
            int c = sq % 8;
            if (type == PAWN) {
                generatePawn(sq, r, c, forSide, out);
            } else if (type == KNIGHT) {
                generateKnight(sq, r, c, forSide, out);
            } else if (type == BISHOP) {
                generateSliding(sq, r, c, forSide, out, true, false);
            } else if (type == ROOK) {
                generateSliding(sq, r, c, forSide, out, false, true);
            } else if (type == QUEEN) {
                generateSliding(sq, r, c, forSide, out, true, true);
            } else if (type == KING) {
                generateKing(sq, r, c, forSide, out);
            }
        }
    }

    private void generatePawn(int sq, int r, int c, int forSide, ArrayList<Move> out) {
        int dir = forSide == WHITE ? -8 : 8;
        int startRow = forSide == WHITE ? 6 : 1;
        int promoRow = forSide == WHITE ? 0 : 7;
        int one = sq + dir;
        if (one >= 0 && one < 64) {
            int oneR = one / 8;
            if (board[one] == EMPTY) {
                if (oneR == promoRow) {
                    addPromotions(sq, one, false, false, out);
                } else {
                    Move m = new Move(sq, one);
                    out.add(m);
                    int two = sq + dir * 2;
                    if (r == startRow && board[two] == EMPTY) {
                        Move dm = new Move(sq, two);
                        dm.doublePawn = true;
                        out.add(dm);
                    }
                }
            }
            int[] dc = {-1, 1};
            for (int k = 0; k < 2; k++) {
                int tc = c + dc[k];
                if (tc < 0 || tc > 7) continue;
                int t = one + dc[k];
                if (t < 0 || t >= 64) continue;
                int tp = board[t];
                if (tp != EMPTY && (tp > 0 ? WHITE : BLACK) != forSide) {
                    if (oneR == promoRow) {
                        addPromotions(sq, t, true, false, out);
                    } else {
                        Move m = new Move(sq, t);
                        m.capture = true;
                        out.add(m);
                    }
                } else if (tp == EMPTY && t == ep) {
                    int capSq = t - dir;
                    if (capSq >= 0 && capSq < 64 && board[capSq] == -forSide * PAWN) {
                        Move m = new Move(sq, t);
                        m.capture = true;
                        m.enPassant = true;
                        out.add(m);
                    }
                }
            }
        }
    }

    private void addPromotions(int from, int to, boolean capture, boolean enPassant,
            ArrayList<Move> out) {
        int[] types = {QUEEN, ROOK, BISHOP, KNIGHT};
        for (int i = 0; i < types.length; i++) {
            Move m = new Move(from, to);
            m.promo = types[i];
            m.capture = capture;
            m.enPassant = enPassant;
            out.add(m);
        }
    }

    private void generateKnight(int sq, int r, int c, int forSide, ArrayList<Move> out) {
        int[] dr = {-2, -2, -1, -1, 1, 1, 2, 2};
        int[] dc = {-1, 1, -2, 2, -2, 2, -1, 1};
        for (int i = 0; i < 8; i++) {
            int nr = r + dr[i];
            int nc = c + dc[i];
            if (nr < 0 || nr > 7 || nc < 0 || nc > 7) continue;
            int t = nr * 8 + nc;
            int tp = board[t];
            if (tp != EMPTY && (tp > 0 ? WHITE : BLACK) == forSide) continue;
            Move m = new Move(sq, t);
            m.capture = tp != EMPTY;
            out.add(m);
        }
    }

    private void generateSliding(int sq, int r, int c, int forSide, ArrayList<Move> out,
            boolean diag, boolean straight) {
        int[] drs;
        int[] dcs;
        if (diag && straight) {
            drs = new int[] {-1, -1, 0, 0, 1, 1, -1, 1};
            dcs = new int[] {-1, 1, -1, 1, -1, 1, 0, 0};
        } else if (diag) {
            drs = new int[] {-1, -1, 1, 1};
            dcs = new int[] {-1, 1, -1, 1};
        } else {
            drs = new int[] {-1, 1, 0, 0};
            dcs = new int[] {0, 0, -1, 1};
        }
        for (int d = 0; d < drs.length; d++) {
            int nr = r + drs[d];
            int nc = c + dcs[d];
            while (nr >= 0 && nr < 8 && nc >= 0 && nc < 8) {
                int t = nr * 8 + nc;
                int tp = board[t];
                if (tp == EMPTY) {
                    out.add(new Move(sq, t));
                } else {
                    if ((tp > 0 ? WHITE : BLACK) != forSide) {
                        Move m = new Move(sq, t);
                        m.capture = true;
                        out.add(m);
                    }
                    break;
                }
                nr += drs[d];
                nc += dcs[d];
            }
        }
    }

    private void generateKing(int sq, int r, int c, int forSide, ArrayList<Move> out) {
        for (int dr = -1; dr <= 1; dr++) {
            for (int dc = -1; dc <= 1; dc++) {
                if (dr == 0 && dc == 0) continue;
                int nr = r + dr;
                int nc = c + dc;
                if (nr < 0 || nr > 7 || nc < 0 || nc > 7) continue;
                int t = nr * 8 + nc;
                int tp = board[t];
                if (tp != EMPTY && (tp > 0 ? WHITE : BLACK) == forSide) continue;
                Move m = new Move(sq, t);
                m.capture = tp != EMPTY;
                out.add(m);
            }
        }
        if (forSide == WHITE && sq == 60) {
            if (wk && board[63] == WHITE * ROOK && board[61] == EMPTY && board[62] == EMPTY
                    && !isSquareAttacked(60, BLACK) && !isSquareAttacked(61, BLACK)
                    && !isSquareAttacked(62, BLACK)) {
                Move m = new Move(60, 62);
                m.castleKing = true;
                out.add(m);
            }
            if (wq && board[56] == WHITE * ROOK && board[57] == EMPTY && board[58] == EMPTY
                    && board[59] == EMPTY && !isSquareAttacked(60, BLACK)
                    && !isSquareAttacked(59, BLACK) && !isSquareAttacked(58, BLACK)) {
                Move m = new Move(60, 58);
                m.castleQueen = true;
                out.add(m);
            }
        } else if (forSide == BLACK && sq == 4) {
            if (bk && board[7] == BLACK * ROOK && board[5] == EMPTY && board[6] == EMPTY
                    && !isSquareAttacked(4, WHITE) && !isSquareAttacked(5, WHITE)
                    && !isSquareAttacked(6, WHITE)) {
                Move m = new Move(4, 6);
                m.castleKing = true;
                out.add(m);
            }
            if (bq && board[0] == BLACK * ROOK && board[1] == EMPTY && board[2] == EMPTY
                    && board[3] == EMPTY && !isSquareAttacked(4, WHITE)
                    && !isSquareAttacked(3, WHITE) && !isSquareAttacked(2, WHITE)) {
                Move m = new Move(4, 2);
                m.castleQueen = true;
                out.add(m);
            }
        }
    }

    private boolean isSquareAttacked(int sq, int by) {
        int r = sq / 8;
        int c = sq % 8;

        int pr = r + (by == WHITE ? 1 : -1);
        if (pr >= 0 && pr < 8) {
            if (c > 0 && board[pr * 8 + c - 1] == by * PAWN) return true;
            if (c < 7 && board[pr * 8 + c + 1] == by * PAWN) return true;
        }

        int[] ndr = {-2, -2, -1, -1, 1, 1, 2, 2};
        int[] ndc = {-1, 1, -2, 2, -2, 2, -1, 1};
        for (int i = 0; i < 8; i++) {
            int nr = r + ndr[i];
            int nc = c + ndc[i];
            if (nr < 0 || nr > 7 || nc < 0 || nc > 7) continue;
            if (board[nr * 8 + nc] == by * KNIGHT) return true;
        }

        for (int dr = -1; dr <= 1; dr++) {
            for (int dc = -1; dc <= 1; dc++) {
                if (dr == 0 && dc == 0) continue;
                int nr = r + dr;
                int nc = c + dc;
                if (nr < 0 || nr > 7 || nc < 0 || nc > 7) continue;
                if (board[nr * 8 + nc] == by * KING) return true;
            }
        }

        int[] rdr = {-1, 1, 0, 0};
        int[] rdc = {0, 0, -1, 1};
        for (int d = 0; d < 4; d++) {
            int nr = r + rdr[d];
            int nc = c + rdc[d];
            while (nr >= 0 && nr < 8 && nc >= 0 && nc < 8) {
                int p = board[nr * 8 + nc];
                if (p != EMPTY) {
                    if (p == by * ROOK || p == by * QUEEN) return true;
                    break;
                }
                nr += rdr[d];
                nc += rdc[d];
            }
        }

        int[] bdr = {-1, -1, 1, 1};
        int[] bdc = {-1, 1, -1, 1};
        for (int d = 0; d < 4; d++) {
            int nr = r + bdr[d];
            int nc = c + bdc[d];
            while (nr >= 0 && nr < 8 && nc >= 0 && nc < 8) {
                int p = board[nr * 8 + nc];
                if (p != EMPTY) {
                    if (p == by * BISHOP || p == by * QUEEN) return true;
                    break;
                }
                nr += bdr[d];
                nc += bdc[d];
            }
        }
        return false;
    }
}
