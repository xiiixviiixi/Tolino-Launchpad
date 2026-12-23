package de.telekom.epub.ui.activities;

import android.app.Activity;
import de.telekom.epub.business.beans.BeanDeliverable;
import de.telekom.epub.ui.utils.DocumentFontSettings;

/** Compile-time stub of the stock base reader activity. Not packaged. */
public abstract class BasicViewerActivity extends Activity {
    protected BeanDeliverable deliverable;
    protected DocumentFontSettings currentFontSettings;
    protected boolean isMenuVisible;
    protected String filePath;
    protected boolean leftHandModeActivated;
    protected boolean isRecommendationScreenShown;
    public boolean touchEnabled = true;

    protected void makeMenuVisible() {}
    protected void makeMenuInvisible() {}
    protected void toggleMenusVisibility() {}
    protected void handleTOCButtonClick() {}
    protected void showFontDialog() {}
    protected void showInBookLightDialog() {}
    protected void closeReader(boolean flag) {}
    protected void finishReader(boolean flag) {}
    protected void updateChapterPosition() {}
    protected void initPageSlider() {}
    protected void initDogearController() {}
    protected boolean isTapEnabled() { return true; }
    protected void showRecommendations() {}
    public String getCurrentPageLocation() { return null; }
    public boolean isInSearchMode() { return false; }
    public void onFontChanged(String fontName, DocumentFontSettings settings, boolean flag) {}
    public void onFontSizeChanged(de.telekom.epub.ui.types.FontSizeCategory category) {}
}
