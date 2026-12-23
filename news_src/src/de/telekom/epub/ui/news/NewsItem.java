package de.telekom.epub.ui.news;

import java.util.ArrayList;

/** One parsed news article. */
public final class NewsItem {
    public String title = "";
    public String link = "";
    public String source = "";
    public String category = "";
    public String feedTitle = "";
    public long pubDate = 0L;
    public String imageUrl = "";
    public String html = "";
    public String body = "";
    public ArrayList<String> takeaways = new ArrayList<String>();

    // Parser scratch fields.
    String descriptionHtml = "";
    String contentHtml = "";
}
