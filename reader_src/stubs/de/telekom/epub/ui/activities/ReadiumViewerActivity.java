package de.telekom.epub.ui.activities;

import android.os.Bundle;
import android.content.res.Configuration;
import android.view.KeyEvent;
import de.telekom.epub.ui.utils.DocumentFontSettings;
import de.telekom.epub.ui.types.FontSizeCategory;
import java.util.List;

/** Compile-time stub of the stock Readium activity. Not packaged. */
public class ReadiumViewerActivity extends BasicViewerActivity {
    protected void onCreate(Bundle savedInstanceState) {}
    protected void onResume() {}
    protected void onPause() {}
    protected void onDestroy() {}
    public void onConfigurationChanged(Configuration newConfig) {}
    public int getCurrentPageNumber() { return 0; }
    public double getPageCount() { return 0; }
    public void navigateToPage(double page) {}
    public void navigateToPage(double page, boolean flag) {}
    public void navigateToLocation(String location) {}
    public void navigateToLocation(String location, Runnable runnable) {}
    public void navigateToLocation(String location, boolean flag) {}
    public void onPageSelectedFromSeekbar(double page) {}
    public boolean isAfterLastPage() { return false; }
    protected boolean isOnDocumentEndPosition() { return false; }
    protected boolean isTapEnabled() { return true; }
    protected void nextPage() {}
    public void previousPage() {}
    protected void onTriggeredPageTurn(boolean forward) {}
    public List getTocList() { return null; }
    public int getSizeOfTocList() { return 0; }
    public String getCurrentChapterTitle() { return ""; }
    public int getCurrentChapterTocListIndex() { return 0; }
    public int getNextChapter() { return 0; }
    public int getPreviousChapter() { return 0; }
    public int getRemainingPages() { return 0; }
    public void onFontChanged(String fontName, DocumentFontSettings settings, boolean flag) {}
    public void onFontSizeChanged(FontSizeCategory category) {}
    protected void setBookmarkForDeliverable() {}
    protected void finishReader(boolean flag) {}
}
