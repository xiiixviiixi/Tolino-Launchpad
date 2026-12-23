package de.telekom.epub.ui.chess;

import java.util.ArrayList;
import java.util.Random;

/** Three offline CPU levels: random (Easy), 1-ply material (Med), 2-ply minimax (Hard). */
final class ChessAi {
    private ChessAi() {}

    static ChessEngine.Move choose(ChessEngine engine, String difficulty) {
        ArrayList<ChessEngine.Move> moves = engine.legalMoves();
        if (moves.isEmpty()) return null;
        if ("easy".equals(difficulty)) {
            Random rnd = new Random();
            return moves.get(rnd.nextInt(moves.size()));
        }
        if ("hard".equals(difficulty)) {
            return chooseHard(engine, moves);
        }
        return chooseMedium(engine, moves);
    }

    private static ChessEngine.Move chooseMedium(ChessEngine engine,
            ArrayList<ChessEngine.Move> moves) {
        int ai = engine.getSide();
        Random rnd = new Random();
        ChessEngine.Move best = moves.get(0);
        int bestScore = Integer.MIN_VALUE;
        for (int i = 0; i < moves.size(); i++) {
            ChessEngine.Move m = moves.get(i);
            engine.makeMove(m);
            int score = engine.materialScore() * ai;
            if (engine.isCheck()) {
                if (engine.legalMoves().isEmpty()) {
                    score = 500000;
                } else {
                    score += 35;
                }
            } else if (score < 400000) {
                score += rnd.nextInt(3);
            }
            if (m.capture) score += 10;
            engine.unmakeMove();
            if (score > bestScore) {
                bestScore = score;
                best = m;
            }
        }
        return best;
    }

    private static ChessEngine.Move chooseHard(ChessEngine engine,
            ArrayList<ChessEngine.Move> moves) {
        int ai = engine.getSide();
        ChessEngine.Move best = moves.get(0);
        int bestScore = Integer.MIN_VALUE;
        for (int i = 0; i < moves.size(); i++) {
            ChessEngine.Move m = moves.get(i);
            engine.makeMove(m);
            ArrayList<ChessEngine.Move> replies = engine.legalMoves();
            int score;
            if (replies.isEmpty()) {
                score = engine.isCheck() ? 1000000 : 0;
            } else {
                int worst = Integer.MAX_VALUE;
                for (int j = 0; j < replies.size(); j++) {
                    ChessEngine.Move r = replies.get(j);
                    engine.makeMove(r);
                    int val = engine.materialScore() * ai;
                    if (engine.isCheck()) {
                        if (engine.legalMoves().isEmpty()) {
                            val = -1000000;
                        } else {
                            val -= 20;
                        }
                    }
                    engine.unmakeMove();
                    if (val < worst) worst = val;
                    if (worst <= bestScore) break;
                }
                score = worst;
            }
            engine.unmakeMove();
            if (score > bestScore) {
                bestScore = score;
                best = m;
            }
        }
        return best;
    }
}
