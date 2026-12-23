package de.telekom.epub.ui.manga;

import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import android.util.Log;
import android.widget.Toast;
import java.io.File;
import java.util.Locale;

/** Reader handoff for manga volumes. Keep all reader launch logic in this one method. */
final class MangaOpen {
    private MangaOpen() {}

    static void openMangaVolume(Activity activity, File file, int lastPage) {
        if (activity == null || file == null) return;
        MangaStore.markOpened(activity, file, lastPage);
        try {
            Intent intent = new Intent();
            intent.setClassName(activity, "de.telekom.epub.ui.manga.MangaReaderActivity");
            intent.putExtra("path", file.getAbsolutePath());
            intent.putExtra("page", lastPage > 0 ? lastPage : 1);
            Log.i("TOLINO_MANGA", "open " + file.getAbsolutePath() + " at " + lastPage);
            activity.startActivity(intent);
        } catch (Throwable t) {
            Log.w("TOLINO_MANGA", "open failed: " + t);
            try {
                Toast.makeText(activity, "Cannot open the manga reader", Toast.LENGTH_SHORT).show();
            } catch (Throwable ignored) {}
        }
    }
}
