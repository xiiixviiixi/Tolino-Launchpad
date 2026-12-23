.class public final Lde/telekom/epub/ui/news/RssParser;
.super Ljava/lang/Object;
.source "RssParser.java"


# static fields
.field private static final DATE_PATTERNS:[Ljava/lang/String;

.field private static final IMG_PATTERN:Ljava/util/regex/Pattern;

.field private static final LI_PATTERN:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .line 18
    const-string v0, "EEE, dd MMM yyyy HH:mm:ss Z"

    const-string v1, "EEE, dd MMM yyyy HH:mm:ss zzz"

    const-string v2, "EEE, dd MMM yyyy HH:mm Z"

    const-string v3, "dd MMM yyyy HH:mm:ss Z"

    const-string v4, "yyyy-MM-dd\'T\'HH:mm:ss\'Z\'"

    const-string v5, "yyyy-MM-dd\'T\'HH:mm:ssZ"

    const-string v6, "yyyy-MM-dd\'T\'HH:mm:ss.SSSZ"

    const-string v7, "yyyy-MM-dd HH:mm:ss Z"

    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/news/RssParser;->DATE_PATTERNS:[Ljava/lang/String;

    .line 28
    nop

    .line 29
    const-string v0, "(?is)<li[^>]*>(.*?)</li>"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/news/RssParser;->LI_PATTERN:Ljava/util/regex/Pattern;

    .line 30
    nop

    .line 31
    const-string v0, "(?is)<img[^>]+src\\s*=\\s*[\'\"]([^\'\"]+)[\'\"]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/news/RssParser;->IMG_PATTERN:Ljava/util/regex/Pattern;

    .line 30
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static absoluteUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 213
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 214
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 215
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_10

    return-object v0

    .line 216
    :cond_10
    const-string v1, "//"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2c

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "https:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 217
    :cond_2c
    const-string v1, "http://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_56

    const-string v1, "https://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3d

    goto :goto_56

    .line 218
    :cond_3d
    const-string v1, "data:"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_46

    return-object v0

    .line 220
    :cond_46
    :try_start_46
    new-instance v1, Ljava/net/URI;

    invoke-direct {v1, p1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/net/URI;->resolve(Ljava/lang/String;)Ljava/net/URI;

    move-result-object p0

    invoke-virtual {p0}, Ljava/net/URI;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_53
    .catchall {:try_start_46 .. :try_end_53} :catchall_54

    return-object p0

    .line 221
    :catchall_54
    move-exception p0

    .line 222
    return-object v0

    .line 217
    :cond_56
    :goto_56
    return-object p0
.end method

.method private static assign(Lde/telekom/epub/ui/news/NewsItem;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 141
    if-nez p2, :cond_3

    return-void

    .line 142
    :cond_3
    const-string v0, "title"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 143
    iput-object p2, p0, Lde/telekom/epub/ui/news/NewsItem;->title:Ljava/lang/String;

    goto/16 :goto_a7

    .line 144
    :cond_f
    const-string v0, "link"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 145
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 146
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_2b

    iget-object p2, p0, Lde/telekom/epub/ui/news/NewsItem;->link:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    if-nez p2, :cond_2b

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsItem;->link:Ljava/lang/String;

    .line 147
    :cond_2b
    goto/16 :goto_a7

    :cond_2d
    const-string v0, "description"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_39

    .line 148
    iput-object p2, p0, Lde/telekom/epub/ui/news/NewsItem;->descriptionHtml:Ljava/lang/String;

    goto/16 :goto_a7

    .line 149
    :cond_39
    const-string v0, "content:encoded"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a5

    const-string v0, "encoded"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4a

    goto :goto_a5

    .line 151
    :cond_4a
    const-string v0, "content"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9a

    const-string v0, "summary"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5b

    goto :goto_9a

    .line 153
    :cond_5b
    const-string v0, "pubdate"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_87

    const-string v0, "dc:date"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_87

    .line 154
    const-string v0, "published"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_87

    const-string v0, "updated"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7c

    goto :goto_87

    .line 159
    :cond_7c
    const-string v0, "source"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a7

    .line 160
    iput-object p2, p0, Lde/telekom/epub/ui/news/NewsItem;->source:Ljava/lang/String;

    goto :goto_a7

    .line 155
    :cond_87
    :goto_87
    iget-wide v0, p0, Lde/telekom/epub/ui/news/NewsItem;->pubDate:J

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-nez p1, :cond_a7

    .line 156
    invoke-static {p2}, Lde/telekom/epub/ui/news/RssParser;->parseDate(Ljava/lang/String;)J

    move-result-wide p1

    .line 157
    cmp-long v0, p1, v2

    if-lez v0, :cond_99

    iput-wide p1, p0, Lde/telekom/epub/ui/news/NewsItem;->pubDate:J

    .line 158
    :cond_99
    goto :goto_a7

    .line 152
    :cond_9a
    :goto_9a
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsItem;->contentHtml:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_a7

    iput-object p2, p0, Lde/telekom/epub/ui/news/NewsItem;->contentHtml:Ljava/lang/String;

    goto :goto_a7

    .line 150
    :cond_a5
    :goto_a5
    iput-object p2, p0, Lde/telekom/epub/ui/news/NewsItem;->contentHtml:Ljava/lang/String;

    .line 162
    :cond_a7
    :goto_a7
    return-void
.end method

.method private static attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 130
    const/4 v0, 0x0

    invoke-interface {p0, v0, p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 131
    if-eqz v1, :cond_8

    return-object v1

    .line 132
    :cond_8
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v1

    .line 133
    const/4 v2, 0x0

    :goto_d
    if-ge v2, v1, :cond_23

    .line 134
    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    .line 135
    if-eqz v3, :cond_20

    invoke-virtual {v3, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_20

    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 133
    :cond_20
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    .line 137
    :cond_23
    return-object v0
.end method

.method private static clean(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 304
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 305
    :cond_5
    const/16 v0, 0xa

    const/16 v1, 0x20

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xd

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x9

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 306
    const/16 v0, 0x26

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_2d

    const/16 v0, 0x3c

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_31

    :cond_2d
    invoke-static {p0}, Lde/telekom/epub/ui/news/RssParser;->plainText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 307
    :cond_31
    const-string v0, "\\s+"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static contains(Ljava/util/ArrayList;Ljava/lang/String;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    .line 264
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 265
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 p0, 0x1

    return p0

    .line 266
    :cond_18
    goto :goto_4

    .line 267
    :cond_19
    const/4 p0, 0x0

    return p0
.end method

.method private static extractTakeaways(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 241
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 242
    const/16 v1, 0xc8

    const/4 v2, 0x3

    if-eqz p0, :cond_4b

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_4b

    .line 244
    :try_start_10
    sget-object v3, Lde/telekom/epub/ui/news/RssParser;->LI_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v3, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 245
    :goto_16
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_4a

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v3, v2, :cond_4a

    .line 246
    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lde/telekom/epub/ui/news/RssParser;->plainText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xa

    const/16 v5, 0x20

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v3

    .line 247
    invoke-static {v3, v1}, Lde/telekom/epub/ui/news/RssParser;->limit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    .line 248
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0xc

    if-lt v4, v5, :cond_48

    invoke-static {v0, v3}, Lde/telekom/epub/ui/news/RssParser;->contains(Ljava/util/ArrayList;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_48

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_48
    .catchall {:try_start_10 .. :try_end_48} :catchall_49

    .line 249
    :cond_48
    goto :goto_16

    .line 250
    :catchall_49
    move-exception p0

    :cond_4a
    nop

    .line 252
    :cond_4b
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-ge p0, v2, :cond_8b

    if-eqz p1, :cond_8b

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_8b

    .line 253
    const/4 p0, 0x4

    invoke-static {p1, p0}, Lde/telekom/epub/ui/news/RssParser;->firstSentences(Ljava/lang/String;I)Ljava/util/ArrayList;

    move-result-object p0

    .line 254
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_62
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_8b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 255
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lt v3, v2, :cond_75

    goto :goto_8b

    .line 256
    :cond_75
    invoke-static {p1, v1}, Lde/telekom/epub/ui/news/RssParser;->limit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 257
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x14

    if-lt v3, v4, :cond_8a

    invoke-static {v0, p1}, Lde/telekom/epub/ui/news/RssParser;->contains(Ljava/util/ArrayList;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_8a

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 258
    :cond_8a
    goto :goto_62

    .line 260
    :cond_8b
    :goto_8b
    return-object v0
.end method

.method private static finish(Lde/telekom/epub/ui/news/NewsItem;)Z
    .registers 7

    .line 165
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsItem;->title:Ljava/lang/String;

    invoke-static {v0}, Lde/telekom/epub/ui/news/RssParser;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/news/NewsItem;->title:Ljava/lang/String;

    .line 166
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsItem;->link:Ljava/lang/String;

    const-string v1, ""

    if-nez v0, :cond_10

    move-object v0, v1

    goto :goto_16

    :cond_10
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsItem;->link:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_16
    iput-object v0, p0, Lde/telekom/epub/ui/news/NewsItem;->link:Ljava/lang/String;

    .line 167
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsItem;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_9e

    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsItem;->link:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_2a

    goto/16 :goto_9e

    .line 169
    :cond_2a
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsItem;->descriptionHtml:Ljava/lang/String;

    if-nez v0, :cond_30

    move-object v0, v1

    goto :goto_32

    :cond_30
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsItem;->descriptionHtml:Ljava/lang/String;

    .line 170
    :goto_32
    iget-object v2, p0, Lde/telekom/epub/ui/news/NewsItem;->contentHtml:Ljava/lang/String;

    if-nez v2, :cond_37

    goto :goto_39

    :cond_37
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsItem;->contentHtml:Ljava/lang/String;

    .line 171
    :goto_39
    invoke-static {v0}, Lde/telekom/epub/ui/news/RssParser;->plainText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 172
    invoke-static {v1}, Lde/telekom/epub/ui/news/RssParser;->plainText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 173
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    if-le v4, v5, :cond_50

    .line 174
    iput-object v1, p0, Lde/telekom/epub/ui/news/NewsItem;->html:Ljava/lang/String;

    .line 175
    iput-object v3, p0, Lde/telekom/epub/ui/news/NewsItem;->body:Ljava/lang/String;

    goto :goto_54

    .line 177
    :cond_50
    iput-object v0, p0, Lde/telekom/epub/ui/news/NewsItem;->html:Ljava/lang/String;

    .line 178
    iput-object v2, p0, Lde/telekom/epub/ui/news/NewsItem;->body:Ljava/lang/String;

    .line 181
    :goto_54
    iget-object v4, p0, Lde/telekom/epub/ui/news/NewsItem;->imageUrl:Ljava/lang/String;

    .line 182
    if-eqz v4, :cond_5e

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_6c

    .line 183
    :cond_5e
    invoke-static {v0}, Lde/telekom/epub/ui/news/RssParser;->firstImage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 184
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_6c

    invoke-static {v1}, Lde/telekom/epub/ui/news/RssParser;->firstImage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 186
    :cond_6c
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsItem;->link:Ljava/lang/String;

    invoke-static {v4, v1}, Lde/telekom/epub/ui/news/RssParser;->absoluteUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/news/NewsItem;->imageUrl:Ljava/lang/String;

    .line 188
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsItem;->source:Ljava/lang/String;

    invoke-static {v1}, Lde/telekom/epub/ui/news/RssParser;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/news/NewsItem;->source:Ljava/lang/String;

    .line 189
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsItem;->source:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_8e

    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsItem;->link:Ljava/lang/String;

    iget-object v4, p0, Lde/telekom/epub/ui/news/NewsItem;->feedTitle:Ljava/lang/String;

    invoke-static {v1, v4}, Lde/telekom/epub/ui/news/RssParser;->sourceFromLink(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/news/NewsItem;->source:Ljava/lang/String;

    .line 191
    :cond_8e
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_95

    goto :goto_96

    :cond_95
    move-object v2, v3

    :goto_96
    invoke-static {v0, v2}, Lde/telekom/epub/ui/news/RssParser;->extractTakeaways(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/news/NewsItem;->takeaways:Ljava/util/ArrayList;

    .line 192
    const/4 p0, 0x1

    return p0

    .line 167
    :cond_9e
    :goto_9e
    const/4 p0, 0x0

    return p0
.end method

.method private static firstImage(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 196
    const-string v0, ""

    if-eqz p0, :cond_24

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_b

    goto :goto_24

    .line 198
    :cond_b
    :try_start_b
    sget-object v1, Lde/telekom/epub/ui/news/RssParser;->IMG_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 199
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_22

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_b .. :try_end_20} :catchall_21

    return-object p0

    .line 200
    :catchall_21
    move-exception p0

    :cond_22
    nop

    .line 201
    return-object v0

    .line 196
    :cond_24
    :goto_24
    return-object v0
.end method

.method private static firstSentences(Ljava/lang/String;I)Ljava/util/ArrayList;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 271
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 272
    const/16 v1, 0xa

    const/16 v2, 0x20

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\\s+"

    const-string v2, " "

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 273
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    .line 274
    nop

    .line 275
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_21
    const/16 v5, 0x14

    if-ge v3, v1, :cond_65

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v6, p1, :cond_65

    .line 276
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    .line 277
    const/16 v7, 0x2e

    if-eq v6, v7, :cond_3b

    const/16 v7, 0x21

    if-eq v6, v7, :cond_3b

    const/16 v7, 0x3f

    if-ne v6, v7, :cond_62

    .line 278
    :cond_3b
    add-int/lit8 v6, v3, 0x1

    if-ge v6, v1, :cond_4c

    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-static {v7}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v7

    if-eqz v7, :cond_4a

    goto :goto_4c

    :cond_4a
    const/4 v7, 0x0

    goto :goto_4d

    :cond_4c
    :goto_4c
    const/4 v7, 0x1

    .line 279
    :goto_4d
    if-nez v7, :cond_50

    goto :goto_62

    .line 280
    :cond_50
    invoke-virtual {p0, v4, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 281
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-lt v8, v5, :cond_62

    .line 282
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 283
    move v4, v6

    .line 275
    :cond_62
    :goto_62
    add-int/lit8 v3, v3, 0x1

    goto :goto_21

    .line 287
    :cond_65
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v2, p1, :cond_7e

    if-ge v4, v1, :cond_7e

    .line 288
    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 289
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-lt p1, v5, :cond_7e

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 291
    :cond_7e
    return-object v0
.end method

.method private static isCapture(Ljava/lang/String;)Z
    .registers 2

    .line 115
    const-string v0, "title"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_63

    .line 116
    const-string v0, "link"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_63

    .line 117
    const-string v0, "description"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_63

    .line 118
    const-string v0, "content:encoded"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_63

    .line 119
    const-string v0, "encoded"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_63

    .line 120
    const-string v0, "content"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_63

    .line 121
    const-string v0, "summary"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_63

    .line 122
    const-string v0, "pubdate"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_63

    .line 123
    const-string v0, "dc:date"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_63

    .line 124
    const-string v0, "published"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_63

    .line 125
    const-string v0, "updated"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_63

    .line 126
    const-string v0, "source"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_61

    goto :goto_63

    :cond_61
    const/4 p0, 0x0

    goto :goto_64

    :cond_63
    :goto_63
    const/4 p0, 0x1

    .line 115
    :goto_64
    return p0
.end method

.method private static limit(Ljava/lang/String;I)Ljava/lang/String;
    .registers 4

    .line 295
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 296
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 297
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, p1, :cond_10

    return-object p0

    .line 298
    :cond_10
    add-int/lit8 v0, p1, -0x1

    const/16 v1, 0x20

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v1

    .line 299
    div-int/lit8 p1, p1, 0x2

    if-ge v1, p1, :cond_1d

    goto :goto_1e

    :cond_1d
    move v0, v1

    .line 300
    :goto_1e
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "..."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static looksLikeImage(Ljava/lang/String;)Z
    .registers 3

    .line 205
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 206
    :cond_4
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 207
    const-string v1, ".jpg"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_42

    const-string v1, ".jpeg"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_42

    const-string v1, ".png"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_42

    .line 208
    const-string v1, ".webp"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_42

    const-string v1, ".gif"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_42

    const-string v1, "img/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_42

    .line 209
    const-string v1, "image"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_43

    :cond_42
    const/4 v0, 0x1

    .line 207
    :cond_43
    return v0
.end method

.method public static parse(Ljava/io/InputStream;Lde/telekom/epub/ui/news/Feed;)Ljava/util/ArrayList;
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            "Lde/telekom/epub/ui/news/Feed;",
            ")",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/news/NewsItem;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 36
    move-object/from16 v0, p1

    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v1

    .line 37
    const-string v2, "http://xmlpull.org/v1/doc/features.html#process-namespaces"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Lorg/xmlpull/v1/XmlPullParser;->setFeature(Ljava/lang/String;Z)V

    .line 38
    const/4 v2, 0x0

    move-object/from16 v4, p0

    invoke-interface {v1, v4, v2}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 39
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 40
    nop

    .line 41
    nop

    .line 42
    nop

    .line 43
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v5

    move-object v6, v2

    move-object v7, v6

    move-object v8, v7

    .line 44
    :goto_21
    const/4 v9, 0x1

    if-eq v5, v9, :cond_1af

    .line 45
    const/4 v10, 0x2

    const-string v11, "entry"

    const-string v12, "item"

    const-string v13, ""

    if-ne v5, v10, :cond_155

    .line 46
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    .line 47
    if-nez v5, :cond_35

    move-object v5, v13

    goto :goto_3b

    :cond_35
    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v5, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 48
    :goto_3b
    if-nez v6, :cond_59

    .line 49
    invoke-virtual {v12, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_49

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_154

    .line 50
    :cond_49
    new-instance v5, Lde/telekom/epub/ui/news/NewsItem;

    invoke-direct {v5}, Lde/telekom/epub/ui/news/NewsItem;-><init>()V

    .line 51
    iget-object v6, v0, Lde/telekom/epub/ui/news/Feed;->category:Ljava/lang/String;

    iput-object v6, v5, Lde/telekom/epub/ui/news/NewsItem;->category:Ljava/lang/String;

    .line 52
    iget-object v6, v0, Lde/telekom/epub/ui/news/Feed;->title:Ljava/lang/String;

    iput-object v6, v5, Lde/telekom/epub/ui/news/NewsItem;->feedTitle:Ljava/lang/String;

    move-object v6, v5

    goto/16 :goto_154

    .line 54
    :cond_59
    const-string v10, "enclosure"

    invoke-virtual {v10, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    const-string v11, "type"

    const-string v12, "url"

    const-string v14, "image"

    if-eqz v10, :cond_a2

    .line 55
    invoke-static {v1, v12}, Lde/telekom/epub/ui/news/RssParser;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 56
    invoke-static {v1, v11}, Lde/telekom/epub/ui/news/RssParser;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 57
    if-eqz v5, :cond_a0

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_a0

    iget-object v10, v6, Lde/telekom/epub/ui/news/NewsItem;->imageUrl:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_a0

    .line 58
    if-nez v9, :cond_82

    goto :goto_88

    :cond_82
    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    .line 59
    :goto_88
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v9

    if-eqz v9, :cond_9a

    invoke-virtual {v13, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_9a

    invoke-static {v5}, Lde/telekom/epub/ui/news/RssParser;->looksLikeImage(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_a0

    .line 60
    :cond_9a
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v6, Lde/telekom/epub/ui/news/NewsItem;->imageUrl:Ljava/lang/String;

    .line 63
    :cond_a0
    goto/16 :goto_154

    :cond_a2
    const-string v10, "media:content"

    invoke-virtual {v10, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    const-string v15, "media:thumbnail"

    if-nez v10, :cond_f2

    invoke-virtual {v15, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_b3

    goto :goto_f2

    .line 77
    :cond_b3
    const-string v9, "link"

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_e2

    .line 78
    const-string v9, "href"

    invoke-static {v1, v9}, Lde/telekom/epub/ui/news/RssParser;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 79
    if-eqz v9, :cond_d7

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_d7

    iget-object v10, v6, Lde/telekom/epub/ui/news/NewsItem;->link:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_d7

    .line 80
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    iput-object v9, v6, Lde/telekom/epub/ui/news/NewsItem;->link:Ljava/lang/String;

    .line 82
    :cond_d7
    if-nez v8, :cond_e0

    .line 83
    nop

    .line 84
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object v8, v5

    .line 86
    :cond_e0
    goto/16 :goto_154

    :cond_e2
    invoke-static {v5}, Lde/telekom/epub/ui/news/RssParser;->isCapture(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_e0

    if-nez v8, :cond_e0

    .line 87
    nop

    .line 88
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object v8, v5

    goto :goto_154

    .line 64
    :cond_f2
    :goto_f2
    invoke-static {v1, v12}, Lde/telekom/epub/ui/news/RssParser;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 65
    if-eqz v10, :cond_153

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_153

    iget-object v12, v6, Lde/telekom/epub/ui/news/NewsItem;->imageUrl:Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    if-nez v12, :cond_153

    .line 66
    invoke-static {v1, v11}, Lde/telekom/epub/ui/news/RssParser;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 67
    const-string v12, "medium"

    invoke-static {v1, v12}, Lde/telekom/epub/ui/news/RssParser;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 68
    if-nez v11, :cond_114

    move-object v2, v13

    goto :goto_11a

    :cond_114
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v11, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 69
    :goto_11a
    if-nez v12, :cond_11d

    goto :goto_123

    :cond_11d
    sget-object v11, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v12, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    .line 70
    :goto_123
    invoke-virtual {v15, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_14a

    .line 71
    invoke-virtual {v2, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_14a

    .line 72
    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_14a

    .line 73
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_141

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_14a

    .line 74
    :cond_141
    invoke-static {v10}, Lde/telekom/epub/ui/news/RssParser;->looksLikeImage(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_148

    goto :goto_14a

    :cond_148
    const/4 v9, 0x0

    goto :goto_14b

    :cond_14a
    :goto_14a
    nop

    .line 75
    :goto_14b
    if-eqz v9, :cond_153

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v6, Lde/telekom/epub/ui/news/NewsItem;->imageUrl:Ljava/lang/String;

    .line 77
    :cond_153
    nop

    .line 90
    :cond_154
    :goto_154
    goto :goto_1a8

    :cond_155
    const/4 v2, 0x4

    if-eq v5, v2, :cond_19d

    const/4 v2, 0x5

    if-ne v5, v2, :cond_15c

    goto :goto_19d

    .line 92
    :cond_15c
    const/4 v2, 0x3

    if-ne v5, v2, :cond_1a8

    .line 93
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    .line 94
    if-nez v2, :cond_166

    goto :goto_16c

    :cond_166
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    .line 95
    :goto_16c
    if-eqz v6, :cond_1a8

    .line 96
    if-eqz v7, :cond_182

    if-eqz v8, :cond_182

    invoke-virtual {v13, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_182

    .line 97
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v8, v2}, Lde/telekom/epub/ui/news/RssParser;->assign(Lde/telekom/epub/ui/news/NewsItem;Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    nop

    .line 99
    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 101
    :cond_182
    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_18e

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a8

    .line 102
    :cond_18e
    invoke-static {v6}, Lde/telekom/epub/ui/news/RssParser;->finish(Lde/telekom/epub/ui/news/NewsItem;)Z

    move-result v2

    if-eqz v2, :cond_197

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 103
    :cond_197
    nop

    .line 104
    nop

    .line 105
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    goto :goto_1a8

    .line 91
    :cond_19d
    :goto_19d
    if-eqz v6, :cond_1a8

    if-eqz v7, :cond_1a8

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 109
    :cond_1a8
    :goto_1a8
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v5

    const/4 v2, 0x0

    goto/16 :goto_21

    .line 111
    :cond_1af
    return-object v4
.end method

.method static parseDate(Ljava/lang/String;)J
    .registers 9

    .line 338
    const-wide/16 v0, 0x0

    if-nez p0, :cond_5

    return-wide v0

    .line 339
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 340
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_10

    return-wide v0

    .line 341
    :cond_10
    sget-object v2, Lde/telekom/epub/ui/news/RssParser;->DATE_PATTERNS:[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_14
    if-ge v4, v3, :cond_44

    aget-object v5, v2, v4

    .line 343
    :try_start_18
    new-instance v6, Ljava/text/SimpleDateFormat;

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v6, v5, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 344
    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Ljava/text/SimpleDateFormat;->setLenient(Z)V

    .line 345
    const-string v7, "yyyy"

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_34

    const-string v5, "UTC"

    invoke-static {v5}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 346
    :cond_34
    invoke-virtual {v6, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v5

    .line 347
    if-eqz v5, :cond_40

    invoke-virtual {v5}, Ljava/util/Date;->getTime()J

    move-result-wide v0
    :try_end_3e
    .catchall {:try_start_18 .. :try_end_3e} :catchall_3f

    return-wide v0

    .line 348
    :catchall_3f
    move-exception v5

    :cond_40
    nop

    .line 341
    add-int/lit8 v4, v4, 0x1

    goto :goto_14

    .line 350
    :cond_44
    return-wide v0
.end method

.method static plainText(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 312
    const-string v0, "\n"

    const-string v1, " "

    if-nez p0, :cond_9

    const-string p0, ""

    return-object p0

    .line 313
    :cond_9
    nop

    .line 315
    :try_start_a
    const-string v2, "(?is)<(script|style)[^>]*>.*?</\\1>"

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 316
    const-string v2, "(?i)<br\\s*/?>"

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 317
    const-string v2, "(?i)</(p|div|h[1-6]|li|tr|blockquote)>"

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 318
    const-string v0, "(?is)<[^>]+>"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 319
    const/16 v0, 0x26

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0
    :try_end_28
    .catchall {:try_start_a .. :try_end_28} :catchall_35

    if-ltz v0, :cond_36

    .line 321
    :try_start_2a
    invoke-static {p0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_32
    .catchall {:try_start_2a .. :try_end_32} :catchall_33

    .line 322
    :goto_32
    goto :goto_36

    :catchall_33
    move-exception v0

    goto :goto_32

    .line 324
    :catchall_35
    move-exception v0

    :cond_36
    :goto_36
    nop

    .line 325
    const/16 v0, 0xa0

    const/16 v2, 0x20

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 326
    const-string v0, "\\r?\\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 327
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 328
    array-length v2, p0

    const/4 v3, 0x0

    :goto_4c
    if-ge v3, v2, :cond_72

    aget-object v4, p0, v3

    .line 329
    const-string v5, "[ \\t\\x0B\\f\\r]+"

    invoke-virtual {v4, v5, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 330
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_61

    goto :goto_6f

    .line 331
    :cond_61
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_6c

    const/16 v5, 0xa

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 332
    :cond_6c
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 328
    :goto_6f
    add-int/lit8 v3, v3, 0x1

    goto :goto_4c

    .line 334
    :cond_72
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static sourceFromLink(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 228
    :try_start_0
    new-instance v0, Ljava/net/URI;

    invoke-direct {v0, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object p0

    .line 229
    if-eqz p0, :cond_3a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_3a

    .line 230
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 231
    const-string v0, "www."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_24

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 232
    :cond_24
    const-string v0, "kagi.com"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_36

    const-string v0, ".kagi.com"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_35

    goto :goto_36

    .line 233
    :cond_35
    return-object p0

    .line 232
    :cond_36
    :goto_36
    const-string p0, "Kagi News"
    :try_end_38
    .catchall {:try_start_0 .. :try_end_38} :catchall_39

    return-object p0

    .line 235
    :catchall_39
    move-exception p0

    :cond_3a
    nop

    .line 236
    if-eqz p1, :cond_4c

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_4c

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 237
    :cond_4c
    const-string p0, "News"

    return-object p0
.end method
