.class Lde/telekom/epub/ui/news/RssParser$1;
.super Ljava/lang/ThreadLocal;
.source "RssParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/news/RssParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/ThreadLocal<",
        "[",
        "Ljava/text/SimpleDateFormat;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/ThreadLocal;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic initialValue()Ljava/lang/Object;
    .registers 2

    .line 29
    invoke-virtual {p0}, Lde/telekom/epub/ui/news/RssParser$1;->initialValue()[Ljava/text/SimpleDateFormat;

    move-result-object v0

    return-object v0
.end method

.method protected initialValue()[Ljava/text/SimpleDateFormat;
    .registers 6

    .line 32
    # getter for: Lde/telekom/epub/ui/news/RssParser;->DATE_PATTERNS:[Ljava/lang/String;
    invoke-static {}, Lde/telekom/epub/ui/news/RssParser;->access$000()[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [Ljava/text/SimpleDateFormat;

    .line 33
    const/4 v1, 0x0

    :goto_8
    # getter for: Lde/telekom/epub/ui/news/RssParser;->DATE_PATTERNS:[Ljava/lang/String;
    invoke-static {}, Lde/telekom/epub/ui/news/RssParser;->access$000()[Ljava/lang/String;

    move-result-object v2

    array-length v2, v2

    if-ge v1, v2, :cond_3c

    .line 34
    new-instance v2, Ljava/text/SimpleDateFormat;

    # getter for: Lde/telekom/epub/ui/news/RssParser;->DATE_PATTERNS:[Ljava/lang/String;
    invoke-static {}, Lde/telekom/epub/ui/news/RssParser;->access$000()[Ljava/lang/String;

    move-result-object v3

    aget-object v3, v3, v1

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 35
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->setLenient(Z)V

    .line 36
    # getter for: Lde/telekom/epub/ui/news/RssParser;->DATE_PATTERNS:[Ljava/lang/String;
    invoke-static {}, Lde/telekom/epub/ui/news/RssParser;->access$000()[Ljava/lang/String;

    move-result-object v3

    aget-object v3, v3, v1

    const-string v4, "yyyy"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_37

    .line 37
    const-string v3, "UTC"

    invoke-static {v3}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 39
    :cond_37
    aput-object v2, v0, v1

    .line 33
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 41
    :cond_3c
    return-object v0
.end method
