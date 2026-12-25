package de.telekom.epub.ui.news;

import android.text.Html;
import android.util.Xml;
import java.io.InputStream;
import java.net.URI;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.Locale;
import java.util.TimeZone;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.xmlpull.v1.XmlPullParser;

/** Lightweight RSS 2.0 / Atom parser built on XmlPullParser. */
public final class RssParser {
    private static final String[] DATE_PATTERNS = {
            "EEE, dd MMM yyyy HH:mm:ss Z",
            "EEE, dd MMM yyyy HH:mm:ss zzz",
            "EEE, dd MMM yyyy HH:mm Z",
            "dd MMM yyyy HH:mm:ss Z",
            "yyyy-MM-dd'T'HH:mm:ss'Z'",
            "yyyy-MM-dd'T'HH:mm:ssZ",
            "yyyy-MM-dd'T'HH:mm:ss.SSSZ",
            "yyyy-MM-dd HH:mm:ss Z"
    };
    private static final ThreadLocal<SimpleDateFormat[]> DATE_FORMATS =
            new ThreadLocal<SimpleDateFormat[]>() {
                @Override
                protected SimpleDateFormat[] initialValue() {
                    SimpleDateFormat[] out = new SimpleDateFormat[DATE_PATTERNS.length];
                    for (int i = 0; i < DATE_PATTERNS.length; i++) {
                        SimpleDateFormat f = new SimpleDateFormat(DATE_PATTERNS[i], Locale.US);
                        f.setLenient(true);
                        if (DATE_PATTERNS[i].startsWith("yyyy")) {
                            f.setTimeZone(TimeZone.getTimeZone("UTC"));
                        }
                        out[i] = f;
                    }
                    return out;
                }
            };
    private static final Pattern LI_PATTERN =
            Pattern.compile("(?is)<li[^>]*>(.*?)</li>");
    private static final Pattern IMG_PATTERN =
            Pattern.compile("(?is)<img[^>]+src\\s*=\\s*['\"]([^'\"]+)['\"]");

    private RssParser() {}

    public static ArrayList<NewsItem> parse(InputStream in, Feed feed) throws Exception {
        XmlPullParser p = Xml.newPullParser();
        p.setFeature(XmlPullParser.FEATURE_PROCESS_NAMESPACES, false);
        p.setInput(in, null);
        ArrayList<NewsItem> out = new ArrayList<NewsItem>();
        NewsItem cur = null;
        String capture = null;
        StringBuilder sb = null;
        int event = p.getEventType();
        while (event != XmlPullParser.END_DOCUMENT) {
            if (event == XmlPullParser.START_TAG) {
                String raw = p.getName();
                String tag = raw == null ? "" : raw.toLowerCase(Locale.US);
                if (cur == null) {
                    if ("item".equals(tag) || "entry".equals(tag)) {
                        cur = new NewsItem();
                        cur.category = feed.category;
                        cur.feedTitle = feed.title;
                    }
                } else if ("enclosure".equals(tag)) {
                    String u = attr(p, "url");
                    String type = attr(p, "type");
                    if (u != null && u.length() > 0 && cur.imageUrl.length() == 0) {
                        String lt = type == null ? "" : type.toLowerCase(Locale.US);
                        if (lt.length() == 0 || lt.startsWith("image") || looksLikeImage(u)) {
                            cur.imageUrl = u.trim();
                        }
                    }
                } else if ("media:content".equals(tag) || "media:thumbnail".equals(tag)) {
                    String u = attr(p, "url");
                    if (u != null && u.length() > 0 && cur.imageUrl.length() == 0) {
                        String type = attr(p, "type");
                        String medium = attr(p, "medium");
                        String lt = type == null ? "" : type.toLowerCase(Locale.US);
                        String lm = medium == null ? "" : medium.toLowerCase(Locale.US);
                        boolean image = "media:thumbnail".equals(tag)
                                || lt.startsWith("image")
                                || "image".equals(lm)
                                || (lt.length() == 0 && lm.length() == 0)
                                || looksLikeImage(u);
                        if (image) cur.imageUrl = u.trim();
                    }
                } else if ("link".equals(tag)) {
                    String href = attr(p, "href");
                    if (href != null && href.length() > 0 && cur.link.length() == 0) {
                        cur.link = href.trim();
                    }
                    if (capture == null) {
                        capture = tag;
                        sb = new StringBuilder();
                    }
                } else if (isCapture(tag) && capture == null) {
                    capture = tag;
                    sb = new StringBuilder();
                }
            } else if (event == XmlPullParser.TEXT || event == XmlPullParser.CDSECT) {
                if (cur != null && sb != null) sb.append(p.getText());
            } else if (event == XmlPullParser.END_TAG) {
                String raw = p.getName();
                String tag = raw == null ? "" : raw.toLowerCase(Locale.US);
                if (cur != null) {
                    if (sb != null && capture != null && tag.equals(capture)) {
                        assign(cur, capture, sb.toString());
                        capture = null;
                        sb = null;
                    }
                    if ("item".equals(tag) || "entry".equals(tag)) {
                        if (finish(cur)) out.add(cur);
                        cur = null;
                        capture = null;
                        sb = null;
                    }
                }
            }
            event = p.next();
        }
        return out;
    }

    private static boolean isCapture(String tag) {
        return "title".equals(tag)
                || "link".equals(tag)
                || "description".equals(tag)
                || "content:encoded".equals(tag)
                || "encoded".equals(tag)
                || "content".equals(tag)
                || "summary".equals(tag)
                || "pubdate".equals(tag)
                || "dc:date".equals(tag)
                || "published".equals(tag)
                || "updated".equals(tag)
                || "source".equals(tag);
    }

    private static String attr(XmlPullParser p, String name) {
        String v = p.getAttributeValue(null, name);
        if (v != null) return v;
        int count = p.getAttributeCount();
        for (int i = 0; i < count; i++) {
            String an = p.getAttributeName(i);
            if (an != null && an.equalsIgnoreCase(name)) return p.getAttributeValue(i);
        }
        return null;
    }

    private static void assign(NewsItem it, String tag, String value) {
        if (value == null) return;
        if ("title".equals(tag)) {
            it.title = value;
        } else if ("link".equals(tag)) {
            String v = value.trim();
            if (v.length() > 0 && it.link.length() == 0) it.link = v;
        } else if ("description".equals(tag)) {
            it.descriptionHtml = value;
        } else if ("content:encoded".equals(tag) || "encoded".equals(tag)) {
            it.contentHtml = value;
        } else if ("content".equals(tag) || "summary".equals(tag)) {
            if (it.contentHtml.length() == 0) it.contentHtml = value;
        } else if ("pubdate".equals(tag) || "dc:date".equals(tag)
                || "published".equals(tag) || "updated".equals(tag)) {
            if (it.pubDate == 0L) {
                long d = parseDate(value);
                if (d > 0L) it.pubDate = d;
            }
        } else if ("source".equals(tag)) {
            it.source = value;
        }
    }

    private static boolean finish(NewsItem it) {
        it.title = clean(it.title);
        it.link = it.link == null ? "" : it.link.trim();
        if (it.title.length() == 0 || it.link.length() == 0) return false;

        String desc = it.descriptionHtml == null ? "" : it.descriptionHtml;
        String content = it.contentHtml == null ? "" : it.contentHtml;
        String descPlain = plainText(desc);
        String contentPlain = plainText(content);
        if (contentPlain.length() > descPlain.length()) {
            it.html = content;
            it.body = contentPlain;
        } else {
            it.html = desc;
            it.body = descPlain;
        }

        String img = it.imageUrl;
        if (img == null || img.length() == 0) {
            img = firstImage(desc);
            if (img.length() == 0) img = firstImage(content);
        }
        it.imageUrl = absoluteUrl(img, it.link);

        it.source = clean(it.source);
        if (it.source.length() == 0) it.source = sourceFromLink(it.link, it.feedTitle);

        it.takeaways = extractTakeaways(desc, descPlain.length() > 0 ? descPlain : contentPlain);
        return true;
    }

    private static String firstImage(String html) {
        if (html == null || html.length() == 0) return "";
        try {
            Matcher m = IMG_PATTERN.matcher(html);
            if (m.find()) return m.group(1).trim();
        } catch (Throwable ignored) {}
        return "";
    }

    private static boolean looksLikeImage(String u) {
        if (u == null) return false;
        String s = u.toLowerCase(Locale.US);
        return s.contains(".jpg") || s.contains(".jpeg") || s.contains(".png")
                || s.contains(".webp") || s.contains(".gif") || s.contains("img/")
                || s.contains("image");
    }

    private static String absoluteUrl(String img, String base) {
        if (img == null) return "";
        img = img.trim();
        if (img.length() == 0) return "";
        if (img.startsWith("//")) return "https:" + img;
        if (img.startsWith("http://") || img.startsWith("https://")) return img;
        if (img.startsWith("data:")) return "";
        try {
            return new URI(base).resolve(img).toString();
        } catch (Throwable t) {
            return "";
        }
    }

    private static String sourceFromLink(String link, String feedTitle) {
        try {
            String host = new URI(link).getHost();
            if (host != null && host.length() > 0) {
                host = host.toLowerCase(Locale.US);
                if (host.startsWith("www.")) host = host.substring(4);
                if (host.equals("kagi.com") || host.endsWith(".kagi.com")) return "Kagi News";
                return host;
            }
        } catch (Throwable ignored) {}
        if (feedTitle != null && feedTitle.trim().length() > 0) return feedTitle.trim();
        return "News";
    }

    private static ArrayList<String> extractTakeaways(String html, String plain) {
        ArrayList<String> out = new ArrayList<String>();
        if (html != null && html.length() > 0) {
            try {
                Matcher m = LI_PATTERN.matcher(html);
                while (m.find() && out.size() < 3) {
                    String li = plainText(m.group(1)).replace('\n', ' ');
                    li = limit(li, 200);
                    if (li.length() >= 12 && !contains(out, li)) out.add(li);
                }
            } catch (Throwable ignored) {}
        }
        if (out.size() < 3 && plain != null && plain.length() > 0) {
            ArrayList<String> sentences = firstSentences(plain, 4);
            for (String s : sentences) {
                if (out.size() >= 3) break;
                String lim = limit(s, 200);
                if (lim.length() >= 20 && !contains(out, lim)) out.add(lim);
            }
        }
        return out;
    }

    private static boolean contains(ArrayList<String> list, String value) {
        for (String s : list) {
            if (s.equals(value)) return true;
        }
        return false;
    }

    private static ArrayList<String> firstSentences(String text, int max) {
        ArrayList<String> out = new ArrayList<String>();
        String s = text.replace('\n', ' ').replaceAll("\\s+", " ").trim();
        int len = s.length();
        int start = 0;
        for (int i = 0; i < len && out.size() < max; i++) {
            char c = s.charAt(i);
            if (c == '.' || c == '!' || c == '?') {
                boolean boundary = (i + 1 >= len) || Character.isWhitespace(s.charAt(i + 1));
                if (!boundary) continue;
                String seg = s.substring(start, i + 1).trim();
                if (seg.length() >= 20) {
                    out.add(seg);
                    start = i + 1;
                }
            }
        }
        if (out.size() < max && start < len) {
            String rem = s.substring(start).trim();
            if (rem.length() >= 20) out.add(rem);
        }
        return out;
    }

    private static String limit(String s, int max) {
        if (s == null) return "";
        s = s.trim();
        if (s.length() <= max) return s;
        int cut = s.lastIndexOf(' ', max - 1);
        if (cut < max / 2) cut = max - 1;
        return s.substring(0, cut).trim() + "...";
    }

    private static String clean(String value) {
        if (value == null) return "";
        String t = value.replace('\n', ' ').replace('\r', ' ').replace('\t', ' ').trim();
        if (t.indexOf('&') >= 0 || t.indexOf('<') >= 0) t = plainText(t);
        return t.replaceAll("\\s+", " ").trim();
    }

    /** Removes HTML tags and decodes entities; keeps one line per block. */
    static String plainText(String html) {
        if (html == null) return "";
        String s = html;
        try {
            s = s.replaceAll("(?is)<(script|style)[^>]*>.*?</\\1>", " ");
            s = s.replaceAll("(?i)<br\\s*/?>", "\n");
            s = s.replaceAll("(?i)</(p|div|h[1-6]|li|tr|blockquote)>", "\n");
            s = s.replaceAll("(?is)<[^>]+>", " ");
            if (s.indexOf('&') >= 0) {
                try {
                    s = Html.fromHtml(s).toString();
                } catch (Throwable ignored) {}
            }
        } catch (Throwable ignored) {}
        s = s.replace('\u00a0', ' ');
        String[] lines = s.split("\\r?\\n");
        StringBuilder out = new StringBuilder();
        for (String line : lines) {
            String t = line.replaceAll("[ \\t\\x0B\\f\\r]+", " ").trim();
            if (t.length() == 0) continue;
            if (out.length() > 0) out.append('\n');
            out.append(t);
        }
        return out.toString().trim();
    }

    static long parseDate(String value) {
        if (value == null) return 0L;
        String s = value.trim();
        if (s.length() == 0) return 0L;
        SimpleDateFormat[] formats = DATE_FORMATS.get();
        for (int i = 0; i < formats.length; i++) {
            try {
                Date d = formats[i].parse(s);
                if (d != null) return d.getTime();
            } catch (Throwable ignored) {}
        }
        return 0L;
    }
}
