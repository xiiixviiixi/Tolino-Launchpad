.class Lde/telekom/epub/ui/news/FeedRepository$1$2;
.super Ljava/lang/Object;
.source "FeedRepository.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/news/FeedRepository$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lde/telekom/epub/ui/news/NewsItem;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/news/FeedRepository$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/news/FeedRepository$1;)V
    .registers 2

    .line 278
    iput-object p1, p0, Lde/telekom/epub/ui/news/FeedRepository$1$2;->this$0:Lde/telekom/epub/ui/news/FeedRepository$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lde/telekom/epub/ui/news/NewsItem;Lde/telekom/epub/ui/news/NewsItem;)I
    .registers 8

    .line 281
    iget-wide v0, p1, Lde/telekom/epub/ui/news/NewsItem;->pubDate:J

    iget-wide v2, p2, Lde/telekom/epub/ui/news/NewsItem;->pubDate:J

    cmp-long v4, v0, v2

    if-nez v4, :cond_a

    const/4 p1, 0x0

    return p1

    .line 282
    :cond_a
    iget-wide v0, p1, Lde/telekom/epub/ui/news/NewsItem;->pubDate:J

    iget-wide p1, p2, Lde/telekom/epub/ui/news/NewsItem;->pubDate:J

    cmp-long v2, v0, p1

    if-gez v2, :cond_14

    const/4 p1, 0x1

    goto :goto_15

    :cond_14
    const/4 p1, -0x1

    :goto_15
    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 278
    check-cast p1, Lde/telekom/epub/ui/news/NewsItem;

    check-cast p2, Lde/telekom/epub/ui/news/NewsItem;

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/news/FeedRepository$1$2;->compare(Lde/telekom/epub/ui/news/NewsItem;Lde/telekom/epub/ui/news/NewsItem;)I

    move-result p1

    return p1
.end method
