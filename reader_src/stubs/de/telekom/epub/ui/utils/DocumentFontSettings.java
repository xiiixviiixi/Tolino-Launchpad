package de.telekom.epub.ui.utils;

import de.telekom.epub.business.beans.BeanDeliverable;
import de.telekom.epub.ui.types.FontSizeCategory;
import de.telekom.epub.ui.types.FontType;
import de.telekom.epub.ui.types.FrameSizeType;
import de.telekom.epub.ui.types.LineHeightMultiplier;
import de.telekom.epub.ui.types.TextAlignType;

/** Compile-time stub of DocumentFontSettings. Not packaged. */
public class DocumentFontSettings {
    public static DocumentFontSettings getDefaultSettings() { return new DocumentFontSettings(); }
    public static DocumentFontSettings getDeliverableSettings(BeanDeliverable deliverable) { return new DocumentFontSettings(); }
    public FontType getFontType() { return null; }
    public FontSizeCategory getFontSizeCategory() { return null; }
    public LineHeightMultiplier getFontLineHeightMultiplier() { return null; }
    public FrameSizeType getFrameSizeType() { return null; }
    public TextAlignType getTextAlignType() { return null; }
    public void setFontSizeCategory(FontSizeCategory category) {}
    public void setFontType(FontType type) {}
    public void setDocumentFrameSize(FrameSizeType type) {}
    public void setTextAlignType(TextAlignType type) {}
    public void setFontLineHeightMultiplier(LineHeightMultiplier multiplier) {}
}
