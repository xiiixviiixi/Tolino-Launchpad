package de.telekom.epub.ui.activities;

import android.content.Context;
import android.content.SharedPreferences;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.Locale;

/** Tracks reading time between opening a book and returning to Home. Small, prefs-backed. */
public final class ReadingStats {
    public static final int GOAL_MIN = 30;
    private static final String PREFS = "tolino_home_stats";
    private static final String SESSION = "session_start";
    private static final long MAX_SESSION_MS = 4L * 3600L * 1000L;

    private static final ThreadLocal<SimpleDateFormat> DAY_FORMAT =
            new ThreadLocal<SimpleDateFormat>() {
                @Override
                protected SimpleDateFormat initialValue() {
                    return new SimpleDateFormat("yyyyMMdd", Locale.US);
                }
            };

    private ReadingStats() {}

    private static String dayKey(long millis) {
        return "d_" + DAY_FORMAT.get().format(new Date(millis));
    }

    public static void beginSession(Context context) {
        try {
            context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                    .edit().putLong(SESSION, System.currentTimeMillis()).apply();
        } catch (Throwable t) {
            // ignore
        }
    }

    public static void endSession(Context context) {
        try {
            SharedPreferences p = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
            long start = p.getLong(SESSION, 0L);
            if (start <= 0L) return;
            long now = System.currentTimeMillis();
            long delta = now - start;
            SharedPreferences.Editor ed = p.edit();
            if (delta > 0L && delta < MAX_SESSION_MS) {
                int addSec = (int) (delta / 1000L);
                if (addSec > 0) {
                    String key = dayKey(now);
                    ed.putInt(key, p.getInt(key, 0) + addSec);
                }
            }
            ed.putLong(SESSION, 0L).apply();
        } catch (Throwable t) {
            // ignore
        }
    }

    public static int todaySeconds(Context context) {
        return context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                .getInt(dayKey(System.currentTimeMillis()), 0);
    }

    public static int[] weekSeconds(Context context) {
        int[] out = new int[7];
        SharedPreferences p = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
        Calendar cal = Calendar.getInstance();
        long now = System.currentTimeMillis();
        for (int i = 6; i >= 0; i--) {
            cal.setTimeInMillis(now);
            cal.add(Calendar.DAY_OF_YEAR, -(6 - i));
            out[i] = p.getInt(dayKey(cal.getTimeInMillis()), 0);
        }
        return out;
    }

    public static long weekTotal(Context context) {
        int[] w = weekSeconds(context);
        long sum = 0;
        for (int i = 0; i < 7; i++) sum += w[i];
        return sum;
    }

    public static int streakDays(Context context) {
        SharedPreferences p = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
        Calendar cal = Calendar.getInstance();
        long now = System.currentTimeMillis();
        int streak = 0;
        for (int i = 0; i < 400; i++) {
            cal.setTimeInMillis(now);
            cal.add(Calendar.DAY_OF_YEAR, -i);
            int sec = p.getInt(dayKey(cal.getTimeInMillis()), 0);
            if (sec > 0) {
                streak++;
            } else if (i > 0) {
                break;
            }
        }
        return streak;
    }
}
