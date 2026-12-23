package de.telekom.epub.ui.chess;

import android.app.Dialog;
import android.content.Context;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;

/** Simple monochrome dialogs: confirmation and pawn promotion picker. */
final class ChessDialogs {
    interface PromotionListener {
        void onPromote(int pieceType);
    }

    private ChessDialogs() {}

    private static Dialog createDialog(Context ctx, LinearLayout card, boolean cancelable) {
        final Dialog d = new Dialog(ctx);
        d.requestWindowFeature(Window.FEATURE_NO_TITLE);
        if (d.getWindow() != null) {
            d.getWindow().setBackgroundDrawable(new ColorDrawable(0x00000000));
        }
        FrameLayout outer = new FrameLayout(ctx);
        int pad = ChessUi.dp(ctx, 18f);
        outer.setPadding(pad, pad, pad, pad);
        outer.addView(card, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        d.setContentView(outer);
        d.setCancelable(cancelable);
        d.setCanceledOnTouchOutside(cancelable);
        return d;
    }

    private static void showWide(Dialog d) {
        d.show();
        if (d.getWindow() != null) {
            d.getWindow().setLayout(android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                    android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
        }
    }

    private static LinearLayout buildCard(Context ctx) {
        LinearLayout card = new LinearLayout(ctx);
        card.setOrientation(LinearLayout.VERTICAL);
        int bg = ChessUi.res(ctx, "chess_dialog_bg", "drawable");
        if (bg != 0) card.setBackgroundResource(bg);
        card.setPadding(ChessUi.dp(ctx, 18f), ChessUi.dp(ctx, 18f),
                ChessUi.dp(ctx, 22f), ChessUi.dp(ctx, 22f));
        return card;
    }

    private static TextView makeText(Context ctx, String text, float sp, boolean bold, int color) {
        TextView tv = new TextView(ctx);
        tv.setText(text);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, sp);
        if (bold) tv.setTypeface(Typeface.DEFAULT_BOLD);
        tv.setTextColor(color);
        tv.getPaint().setAntiAlias(false);
        return tv;
    }

    private static TextView makeButton(Context ctx, String text, boolean primary) {
        TextView tv = new TextView(ctx);
        tv.setText(text);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f);
        tv.setTypeface(Typeface.DEFAULT_BOLD);
        tv.setGravity(Gravity.CENTER);
        tv.setSingleLine(true);
        tv.setPadding(ChessUi.dp(ctx, 8f), 0, ChessUi.dp(ctx, 8f), 0);
        int bg = ChessUi.res(ctx, primary ? "chess_primary_bg" : "chess_button_bg", "drawable");
        if (bg != 0) tv.setBackgroundResource(bg);
        int tc = ChessUi.res(ctx, primary ? "chess_primary_text" : "chess_button_text", "color");
        if (tc != 0) tv.setTextColor(ctx.getResources().getColorStateList(tc));
        tv.getPaint().setAntiAlias(false);
        return tv;
    }

    static void showConfirm(Context ctx, String title, String message,
            String confirmLabel, String cancelLabel, final Runnable onConfirm) {
        final LinearLayout card = buildCard(ctx);
        card.addView(makeText(ctx, title, 20f, true, 0xFF000000));

        TextView msg = makeText(ctx, message, 14f, false, 0xFF444444);
        LinearLayout.LayoutParams msgLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        msgLp.topMargin = ChessUi.dp(ctx, 6f);
        card.addView(msg, msgLp);

        LinearLayout row = new LinearLayout(ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        LinearLayout.LayoutParams rowLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        rowLp.topMargin = ChessUi.dp(ctx, 14f);
        card.addView(row, rowLp);

        final Dialog d = createDialog(ctx, card, true);
        int btnH = Math.max(64, ChessUi.dp(ctx, 48f));

        TextView cancel = makeButton(ctx, cancelLabel, false);
        LinearLayout.LayoutParams cLp = new LinearLayout.LayoutParams(0, btnH, 1f);
        cLp.rightMargin = ChessUi.dp(ctx, 4f);
        row.addView(cancel, cLp);
        ChessUi.bind(cancel, new Runnable() {
            @Override
            public void run() {
                d.dismiss();
            }
        });

        TextView confirm = makeButton(ctx, confirmLabel, true);
        LinearLayout.LayoutParams oLp = new LinearLayout.LayoutParams(0, btnH, 1f);
        oLp.leftMargin = ChessUi.dp(ctx, 4f);
        row.addView(confirm, oLp);
        ChessUi.bind(confirm, new Runnable() {
            @Override
            public void run() {
                d.dismiss();
                if (onConfirm != null) onConfirm.run();
            }
        });

        showWide(d);
    }

    static void showPromotion(Context ctx, final PromotionListener listener) {
        final LinearLayout card = buildCard(ctx);
        card.addView(makeText(ctx, "Promote pawn to", 18f, true, 0xFF000000));

        LinearLayout row = new LinearLayout(ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        LinearLayout.LayoutParams rowLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        rowLp.topMargin = ChessUi.dp(ctx, 12f);
        card.addView(row, rowLp);

        final Dialog d = createDialog(ctx, card, false);
        int btnH = Math.max(64, ChessUi.dp(ctx, 48f));
        final String[] labels = {"Queen", "Rook", "Bishop", "Knight"};
        final int[] types = {ChessEngine.QUEEN, ChessEngine.ROOK,
                ChessEngine.BISHOP, ChessEngine.KNIGHT};
        for (int i = 0; i < 4; i++) {
            final int type = types[i];
            TextView btn = makeButton(ctx, labels[i], false);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, btnH, 1f);
            lp.leftMargin = ChessUi.dp(ctx, 2f);
            lp.rightMargin = ChessUi.dp(ctx, 2f);
            row.addView(btn, lp);
            ChessUi.bind(btn, new Runnable() {
                @Override
                public void run() {
                    d.dismiss();
                    if (listener != null) listener.onPromote(type);
                }
            });
        }
        showWide(d);
    }
}
