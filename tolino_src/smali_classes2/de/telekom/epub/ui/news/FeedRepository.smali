.class public final Lde/telekom/epub/ui/news/FeedRepository;
.super Ljava/lang/Object;
.source "FeedRepository.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/news/FeedRepository$LoadCallback;
    }
.end annotation


# static fields
.field public static final CATEGORY_ALL:Ljava/lang/String; = "ALL"

.field public static final CATEGORY_TODAY:Ljava/lang/String; = "Today in History"

.field private static final DEFAULT_CATEGORY:[Ljava/lang/String;

.field private static final DEFAULT_TITLE:[Ljava/lang/String;

.field private static final DEFAULT_URL:[Ljava/lang/String;

.field private static final EXEC:Ljava/util/concurrent/ExecutorService;

.field private static final FETCH:Ljava/util/concurrent/ExecutorService;

.field private static final KEY_FEEDS:Ljava/lang/String; = "custom_feeds"

.field private static final KEY_FONT:Ljava/lang/String; = "reader_font"

.field private static final MAIN:Landroid/os/Handler;

.field public static final PREFS:Ljava/lang/String; = "tolino_news"

.field public static final TAG:Ljava/lang/String; = "TOLINO_NEWS"


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .line 41
    const-string v0, "World"

    const-string v1, "Business"

    const-string v2, "Technology"

    const-string v3, "Science"

    const-string v4, "Sport"

    const-string v5, "Gaming"

    const-string v6, "Today in History"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/news/FeedRepository;->DEFAULT_CATEGORY:[Ljava/lang/String;

    .line 45
    const-string v1, "Kagi World"

    const-string v2, "Kagi Business"

    const-string v3, "Kagi Technology"

    const-string v4, "Kagi Science"

    const-string v5, "Kagi Sport"

    const-string v6, "Kagi Gaming"

    const-string v7, "Kagi Today in History"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/news/FeedRepository;->DEFAULT_TITLE:[Ljava/lang/String;

    .line 49
    const-string v1, "https://news.kagi.com/world.xml"

    const-string v2, "https://news.kagi.com/business.xml"

    const-string v3, "https://news.kagi.com/tech.xml"

    const-string v4, "https://news.kagi.com/science.xml"

    const-string v5, "https://news.kagi.com/sports.xml"

    const-string v6, "https://news.kagi.com/gaming.xml"

    const-string v7, "https://news.kagi.com/onthisday.xml"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/news/FeedRepository;->DEFAULT_URL:[Ljava/lang/String;

    .line 59
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/news/FeedRepository;->EXEC:Ljava/util/concurrent/ExecutorService;

    .line 60
    const/4 v0, 0x3

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/news/FeedRepository;->FETCH:Ljava/util/concurrent/ExecutorService;

    .line 61
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lde/telekom/epub/ui/news/FeedRepository;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;)Z
    .registers 1

    .line 33
    invoke-static {p0}, Lde/telekom/epub/ui/news/FeedRepository;->isOnline(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Landroid/content/Context;Lde/telekom/epub/ui/news/Feed;Z[Z)Ljava/util/ArrayList;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 33
    invoke-static {p0, p1, p2, p3}, Lde/telekom/epub/ui/news/FeedRepository;->loadFeed(Landroid/content/Context;Lde/telekom/epub/ui/news/Feed;Z[Z)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200()Ljava/util/concurrent/ExecutorService;
    .registers 1

    .line 33
    sget-object v0, Lde/telekom/epub/ui/news/FeedRepository;->FETCH:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method static synthetic access$300()Landroid/os/Handler;
    .registers 1

    .line 33
    sget-object v0, Lde/telekom/epub/ui/news/FeedRepository;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method public static addCustom(Landroid/content/Context;Lde/telekom/epub/ui/news/Feed;)V
    .registers 3

    .line 168
    invoke-static {p0}, Lde/telekom/epub/ui/news/FeedRepository;->customFeeds(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v0

    .line 169
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 170
    invoke-static {p0, v0}, Lde/telekom/epub/ui/news/FeedRepository;->saveCustom(Landroid/content/Context;Ljava/util/List;)V

    .line 171
    return-void
.end method

.method public static allFeeds(Landroid/content/Context;)Ljava/util/ArrayList;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/news/Feed;",
            ">;"
        }
    .end annotation

    .line 104
    invoke-static {}, Lde/telekom/epub/ui/news/FeedRepository;->defaultFeeds()Ljava/util/ArrayList;

    move-result-object v0

    .line 105
    invoke-static {p0}, Lde/telekom/epub/ui/news/FeedRepository;->customFeeds(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 106
    return-object v0
.end method

.method public static canonicalCategory(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 133
    invoke-static {p0}, Lde/telekom/epub/ui/news/FeedRepository;->customFeeds(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object p0

    invoke-static {p1, p0}, Lde/telekom/epub/ui/news/FeedRepository;->canonicalCategory(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static canonicalCategory(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/news/Feed;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 137
    invoke-static {p0}, Lde/telekom/epub/ui/news/FeedRepository;->normalizeCategory(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 138
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_d

    const-string p0, ""

    return-object p0

    .line 139
    :cond_d
    const-string v0, "Today in History"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    return-object v0

    .line 140
    :cond_16
    sget-object v0, Lde/telekom/epub/ui/news/FeedRepository;->DEFAULT_CATEGORY:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_1a
    if-ge v2, v1, :cond_28

    aget-object v3, v0, v2

    .line 141
    invoke-virtual {v3, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_25

    return-object v3

    .line 140
    :cond_25
    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    .line 143
    :cond_28
    if-eqz p1, :cond_4a

    .line 144
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/news/Feed;

    .line 145
    iget-object v1, v0, Lde/telekom/epub/ui/news/Feed;->category:Ljava/lang/String;

    invoke-static {v1}, Lde/telekom/epub/ui/news/FeedRepository;->normalizeCategory(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_49

    iget-object p0, v0, Lde/telekom/epub/ui/news/Feed;->category:Ljava/lang/String;

    return-object p0

    .line 146
    :cond_49
    goto :goto_2e

    .line 148
    :cond_4a
    return-object p0
.end method

.method public static categories(Landroid/content/Context;)Ljava/util/ArrayList;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 110
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 111
    sget-object v1, Lde/telekom/epub/ui/news/FeedRepository;->DEFAULT_CATEGORY:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_9
    if-ge v3, v2, :cond_13

    aget-object v4, v1, v3

    invoke-virtual {v0, v4}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 112
    :cond_13
    invoke-static {p0}, Lde/telekom/epub/ui/news/FeedRepository;->customFeeds(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object p0

    .line 113
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_37

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/news/Feed;

    .line 114
    iget-object v2, v2, Lde/telekom/epub/ui/news/Feed;->category:Ljava/lang/String;

    invoke-static {v2, p0}, Lde/telekom/epub/ui/news/FeedRepository;->canonicalCategory(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    .line 115
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_36

    invoke-virtual {v0, v2}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 116
    :cond_36
    goto :goto_1b

    .line 117
    :cond_37
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method public static customFeeds(Landroid/content/Context;)Ljava/util/ArrayList;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/news/Feed;",
            ">;"
        }
    .end annotation

    .line 82
    const-string v0, ""

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 84
    :try_start_7
    invoke-static {p0}, Lde/telekom/epub/ui/news/FeedRepository;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v2, "custom_feeds"

    const/4 v3, 0x0

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 85
    if-eqz p0, :cond_6c

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1b

    goto :goto_6c

    .line 86
    :cond_1b
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 87
    const/4 p0, 0x0

    :goto_21
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge p0, v3, :cond_6b

    .line 88
    invoke-virtual {v2, p0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 89
    if-nez v3, :cond_2e

    goto :goto_68

    .line 90
    :cond_2e
    const-string v4, "url"

    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 91
    const-string v5, "category"

    invoke-virtual {v3, v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 92
    const-string v6, "title"

    invoke-virtual {v3, v6, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 93
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-eqz v6, :cond_68

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_59

    goto :goto_68

    .line 94
    :cond_59
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_60

    move-object v3, v5

    .line 95
    :cond_60
    new-instance v6, Lde/telekom/epub/ui/news/Feed;

    invoke-direct {v6, v5, v3, v4}, Lde/telekom/epub/ui/news/Feed;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_68
    .catchall {:try_start_7 .. :try_end_68} :catchall_6d

    .line 87
    :cond_68
    :goto_68
    add-int/lit8 p0, p0, 0x1

    goto :goto_21

    .line 99
    :cond_6b
    goto :goto_86

    .line 85
    :cond_6c
    :goto_6c
    return-object v1

    .line 97
    :catchall_6d
    move-exception p0

    .line 98
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "custom feeds read failed: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "TOLINO_NEWS"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    :goto_86
    return-object v1
.end method

.method public static defaultFeeds()Ljava/util/ArrayList;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/news/Feed;",
            ">;"
        }
    .end annotation

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 75
    const/4 v1, 0x0

    :goto_6
    sget-object v2, Lde/telekom/epub/ui/news/FeedRepository;->DEFAULT_URL:[Ljava/lang/String;

    array-length v3, v2

    if-ge v1, v3, :cond_20

    .line 76
    new-instance v3, Lde/telekom/epub/ui/news/Feed;

    sget-object v4, Lde/telekom/epub/ui/news/FeedRepository;->DEFAULT_CATEGORY:[Ljava/lang/String;

    aget-object v4, v4, v1

    sget-object v5, Lde/telekom/epub/ui/news/FeedRepository;->DEFAULT_TITLE:[Ljava/lang/String;

    aget-object v5, v5, v1

    aget-object v2, v2, v1

    invoke-direct {v3, v4, v5, v2}, Lde/telekom/epub/ui/news/Feed;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 75
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 78
    :cond_20
    return-object v0
.end method

.method public static deleteCustom(Landroid/content/Context;I)V
    .registers 4

    .line 181
    invoke-static {p0}, Lde/telekom/epub/ui/news/FeedRepository;->customFeeds(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v0

    .line 182
    if-ltz p1, :cond_14

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt p1, v1, :cond_d

    goto :goto_14

    .line 183
    :cond_d
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 184
    invoke-static {p0, v0}, Lde/telekom/epub/ui/news/FeedRepository;->saveCustom(Landroid/content/Context;Ljava/util/List;)V

    .line 185
    return-void

    .line 182
    :cond_14
    :goto_14
    return-void
.end method

.method private static feedCacheFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .registers 5

    .line 349
    if-nez p1, :cond_4

    const/4 p1, 0x0

    goto :goto_8

    :cond_4
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    :goto_8
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    .line 350
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lde/telekom/epub/ui/news/FeedRepository;->newsCacheDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "feed_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ".xml"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static fontIndex(Landroid/content/Context;)I
    .registers 3

    .line 192
    invoke-static {p0}, Lde/telekom/epub/ui/news/FeedRepository;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "reader_font"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private static isOnline(Landroid/content/Context;)Z
    .registers 3

    .line 332
    const/4 v0, 0x1

    :try_start_1
    const-string v1, "connectivity"

    .line 333
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    .line 334
    if-nez p0, :cond_c

    return v0

    .line 335
    :cond_c
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p0

    .line 336
    if-eqz p0, :cond_19

    invoke-virtual {p0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result p0
    :try_end_16
    .catchall {:try_start_1 .. :try_end_16} :catchall_1b

    if-eqz p0, :cond_19

    goto :goto_1a

    :cond_19
    const/4 v0, 0x0

    :goto_1a
    return v0

    .line 337
    :catchall_1b
    move-exception p0

    .line 338
    return v0
.end method

.method public static load(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/ui/news/FeedRepository$LoadCallback;)V
    .registers 5

    .line 203
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 204
    sget-object v0, Lde/telekom/epub/ui/news/FeedRepository;->EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lde/telekom/epub/ui/news/FeedRepository$1;

    invoke-direct {v1, p0, p1, p2}, Lde/telekom/epub/ui/news/FeedRepository$1;-><init>(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/ui/news/FeedRepository$LoadCallback;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 304
    return-void
.end method

.method private static loadFeed(Landroid/content/Context;Lde/telekom/epub/ui/news/Feed;Z[Z)Ljava/util/ArrayList;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lde/telekom/epub/ui/news/Feed;",
            "Z[Z)",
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

    .line 308
    nop

    .line 309
    iget-object v0, p1, Lde/telekom/epub/ui/news/Feed;->url:Ljava/lang/String;

    invoke-static {p0, v0}, Lde/telekom/epub/ui/news/FeedRepository;->feedCacheFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 310
    const-string v0, "TOLINO_NEWS"

    const/high16 v1, 0x200000

    const/4 v2, 0x0

    if-eqz p2, :cond_3d

    .line 312
    :try_start_e
    iget-object p2, p1, Lde/telekom/epub/ui/news/Feed;->url:Ljava/lang/String;

    invoke-static {p2, v1}, Lde/telekom/epub/ui/news/NewsHttp;->fetch(Ljava/lang/String;I)[B

    move-result-object p2

    .line 313
    invoke-static {p0, p2}, Lde/telekom/epub/ui/news/FeedRepository;->writeFile(Ljava/io/File;[B)V
    :try_end_17
    .catchall {:try_start_e .. :try_end_17} :catchall_19

    .line 317
    move-object v2, p2

    goto :goto_3d

    .line 314
    :catchall_19
    move-exception p2

    .line 315
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "fetch failed "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p1, Lde/telekom/epub/ui/news/Feed;->url:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 316
    nop

    .line 319
    :cond_3d
    :goto_3d
    const/4 p2, 0x0

    if-nez v2, :cond_4f

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_4f

    .line 320
    invoke-static {p0, v1}, Lde/telekom/epub/ui/news/FeedRepository;->readFile(Ljava/io/File;I)[B

    move-result-object v2

    .line 321
    if-eqz p3, :cond_4f

    const/4 p0, 0x1

    aput-boolean p0, p3, p2

    .line 323
    :cond_4f
    if-eqz v2, :cond_90

    .line 324
    new-instance p0, Ljava/io/ByteArrayInputStream;

    invoke-direct {p0, v2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/RssParser;->parse(Ljava/io/InputStream;Lde/telekom/epub/ui/news/Feed;)Ljava/util/ArrayList;

    move-result-object p0

    .line 325
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "feed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p1, p1, Lde/telekom/epub/ui/news/Feed;->category:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " items="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 326
    if-eqz p3, :cond_82

    aget-boolean p2, p3, p2

    if-eqz p2, :cond_82

    const-string p2, " (cache)"

    goto :goto_84

    :cond_82
    const-string p2, ""

    :goto_84
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 325
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 327
    return-object p0

    .line 323
    :cond_90
    new-instance p0, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "No feed data: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p1, p1, Lde/telekom/epub/ui/news/Feed;->url:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static newsCacheDir(Landroid/content/Context;)Ljava/io/File;
    .registers 3

    .line 343
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "news"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 344
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_14

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 345
    :cond_14
    return-object v0
.end method

.method public static normalizeCategory(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 122
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 123
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 124
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_10

    return-object v0

    .line 125
    :cond_10
    const-string v0, "History"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "Today in History"

    if-nez v0, :cond_22

    invoke-virtual {p0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    goto :goto_22

    .line 128
    :cond_21
    return-object p0

    .line 126
    :cond_22
    :goto_22
    return-object v1
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 70
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "tolino_news"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static readFile(Ljava/io/File;I)[B
    .registers 8

    .line 373
    nop

    .line 375
    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_7
    .catchall {:try_start_2 .. :try_end_7} :catchall_2e

    .line 376
    :try_start_7
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 377
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 379
    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 380
    :goto_12
    invoke-virtual {v1, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_20

    .line 381
    add-int/2addr v4, v5

    .line 382
    if-le v4, p1, :cond_1c

    goto :goto_20

    .line 383
    :cond_1c
    invoke-virtual {p0, v2, v3, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_12

    .line 385
    :cond_20
    :goto_20
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_24
    .catchall {:try_start_7 .. :try_end_24} :catchall_2c

    .line 389
    nop

    .line 391
    :try_start_25
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_29

    .line 392
    :goto_28
    goto :goto_2b

    :catchall_29
    move-exception p1

    goto :goto_28

    .line 385
    :goto_2b
    return-object p0

    .line 386
    :catchall_2c
    move-exception p0

    goto :goto_30

    :catchall_2e
    move-exception p0

    move-object v1, v0

    .line 387
    :goto_30
    nop

    .line 389
    if-eqz v1, :cond_39

    .line 391
    :try_start_33
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_36
    .catchall {:try_start_33 .. :try_end_36} :catchall_37

    .line 392
    :goto_36
    goto :goto_39

    :catchall_37
    move-exception p0

    goto :goto_36

    .line 387
    :cond_39
    :goto_39
    return-object v0
.end method

.method public static resetCustom(Landroid/content/Context;)V
    .registers 2

    .line 188
    invoke-static {p0}, Lde/telekom/epub/ui/news/FeedRepository;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "custom_feeds"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 189
    return-void
.end method

.method private static saveCustom(Landroid/content/Context;Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/news/Feed;",
            ">;)V"
        }
    .end annotation

    .line 153
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 154
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/news/Feed;

    .line 155
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 156
    const-string v3, "category"

    iget-object v4, v1, Lde/telekom/epub/ui/news/Feed;->category:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 157
    const-string v3, "title"

    iget-object v4, v1, Lde/telekom/epub/ui/news/Feed;->title:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 158
    const-string v3, "url"

    iget-object v1, v1, Lde/telekom/epub/ui/news/Feed;->url:Ljava/lang/String;

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 159
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 160
    goto :goto_9

    .line 161
    :cond_33
    invoke-static {p0}, Lde/telekom/epub/ui/news/FeedRepository;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "custom_feeds"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_48
    .catchall {:try_start_0 .. :try_end_48} :catchall_49

    .line 164
    goto :goto_62

    .line 162
    :catchall_49
    move-exception p0

    .line 163
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "custom feeds save failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_NEWS"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    :goto_62
    return-void
.end method

.method public static setFontIndex(Landroid/content/Context;I)V
    .registers 3

    .line 196
    invoke-static {p0}, Lde/telekom/epub/ui/news/FeedRepository;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "reader_font"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 197
    return-void
.end method

.method public static updateCustom(Landroid/content/Context;ILde/telekom/epub/ui/news/Feed;)V
    .registers 5

    .line 174
    invoke-static {p0}, Lde/telekom/epub/ui/news/FeedRepository;->customFeeds(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v0

    .line 175
    if-ltz p1, :cond_14

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt p1, v1, :cond_d

    goto :goto_14

    .line 176
    :cond_d
    invoke-virtual {v0, p1, p2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 177
    invoke-static {p0, v0}, Lde/telekom/epub/ui/news/FeedRepository;->saveCustom(Landroid/content/Context;Ljava/util/List;)V

    .line 178
    return-void

    .line 175
    :cond_14
    :goto_14
    return-void
.end method

.method static writeFile(Ljava/io/File;[B)V
    .registers 6

    .line 354
    nop

    .line 356
    const/4 v0, 0x0

    :try_start_2
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 357
    if-eqz v1, :cond_11

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_11

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 358
    :cond_11
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_16
    .catchall {:try_start_2 .. :try_end_16} :catchall_26

    .line 359
    :try_start_16
    invoke-virtual {v1, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 360
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->flush()V
    :try_end_1c
    .catchall {:try_start_16 .. :try_end_1c} :catchall_23

    .line 364
    nop

    .line 366
    :try_start_1d
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_20
    .catchall {:try_start_1d .. :try_end_20} :catchall_21

    .line 367
    :goto_20
    goto :goto_53

    :catchall_21
    move-exception p0

    goto :goto_20

    .line 361
    :catchall_23
    move-exception p1

    move-object v0, v1

    goto :goto_27

    :catchall_26
    move-exception p1

    .line 362
    :goto_27
    :try_start_27
    const-string v1, "TOLINO_NEWS"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cache write failed "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, ": "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4d
    .catchall {:try_start_27 .. :try_end_4d} :catchall_54

    .line 364
    if-eqz v0, :cond_53

    .line 366
    :try_start_4f
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_52
    .catchall {:try_start_4f .. :try_end_52} :catchall_21

    goto :goto_20

    .line 370
    :cond_53
    :goto_53
    return-void

    .line 364
    :catchall_54
    move-exception p0

    if-eqz v0, :cond_5d

    .line 366
    :try_start_57
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_5a
    .catchall {:try_start_57 .. :try_end_5a} :catchall_5b

    .line 367
    :goto_5a
    goto :goto_5d

    :catchall_5b
    move-exception p1

    goto :goto_5a

    .line 369
    :cond_5d
    :goto_5d
    goto :goto_5f

    :goto_5e
    throw p0

    :goto_5f
    goto :goto_5e
.end method
