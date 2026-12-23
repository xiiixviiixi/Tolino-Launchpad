package de.telekom.epub.ui.news;

/** One RSS feed: category label, display title and URL. */
public final class Feed {
    public String category;
    public String title;
    public String url;

    public Feed(String category, String title, String url) {
        this.category = category;
        this.title = title;
        this.url = url;
    }
}
