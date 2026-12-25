package de.telekom.epub.ui.manga;

import android.content.Context;
import android.view.MotionEvent;

/**
 * Small horizontal swipe detector for paginated manga pages.
 * Swipe left = next page (+1), swipe right = previous page (-1).
 */
final class MangaSwipe {
    interface Listener {
        void onSwipe(int direction);
    }

    private final int threshold;
    private final Listener listener;
    private float downX;
    private float downY;
    private boolean horizontal;

    MangaSwipe(Context context, Listener listener) {
        float density = context == null ? 1f : context.getResources().getDisplayMetrics().density;
        this.threshold = Math.max(64, (int) (56f * density));
        this.listener = listener;
    }

    /** Returns true when the event was consumed as a swipe release. */
    boolean handle(MotionEvent ev) {
        if (ev == null) return false;
        int action = ev.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            downX = ev.getX();
            downY = ev.getY();
            horizontal = false;
            return false;
        }
        if (action == MotionEvent.ACTION_MOVE) {
            if (!horizontal) {
                float dx = ev.getX() - downX;
                float dy = ev.getY() - downY;
                if (Math.abs(dx) >= threshold && Math.abs(dx) > Math.abs(dy) * 1.5f) {
                    horizontal = true;
                }
            }
            return false;
        }
        if (action == MotionEvent.ACTION_UP) {
            float dx = ev.getX() - downX;
            float dy = ev.getY() - downY;
            boolean isSwipe = horizontal
                    || (Math.abs(dx) >= threshold && Math.abs(dx) > Math.abs(dy) * 1.5f);
            horizontal = false;
            if (isSwipe && listener != null) {
                listener.onSwipe(dx < 0 ? 1 : -1);
                return true;
            }
            return false;
        }
        if (action == MotionEvent.ACTION_CANCEL) {
            horizontal = false;
        }
        return false;
    }
}
