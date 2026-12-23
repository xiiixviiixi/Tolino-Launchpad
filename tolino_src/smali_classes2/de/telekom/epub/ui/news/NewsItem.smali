.class public final Lde/telekom/epub/ui/news/NewsItem;
.super Ljava/lang/Object;
.source "NewsItem.java"


# instance fields
.field public body:Ljava/lang/String;

.field public category:Ljava/lang/String;

.field contentHtml:Ljava/lang/String;

.field descriptionHtml:Ljava/lang/String;

.field public feedTitle:Ljava/lang/String;

.field public html:Ljava/lang/String;

.field public imageUrl:Ljava/lang/String;

.field public link:Ljava/lang/String;

.field public pubDate:J

.field public source:Ljava/lang/String;

.field public takeaways:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public title:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    const-string v0, ""

    iput-object v0, p0, Lde/telekom/epub/ui/news/NewsItem;->title:Ljava/lang/String;

    .line 8
    iput-object v0, p0, Lde/telekom/epub/ui/news/NewsItem;->link:Ljava/lang/String;

    .line 9
    iput-object v0, p0, Lde/telekom/epub/ui/news/NewsItem;->source:Ljava/lang/String;

    .line 10
    iput-object v0, p0, Lde/telekom/epub/ui/news/NewsItem;->category:Ljava/lang/String;

    .line 11
    iput-object v0, p0, Lde/telekom/epub/ui/news/NewsItem;->feedTitle:Ljava/lang/String;

    .line 12
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lde/telekom/epub/ui/news/NewsItem;->pubDate:J

    .line 13
    iput-object v0, p0, Lde/telekom/epub/ui/news/NewsItem;->imageUrl:Ljava/lang/String;

    .line 14
    iput-object v0, p0, Lde/telekom/epub/ui/news/NewsItem;->html:Ljava/lang/String;

    .line 15
    iput-object v0, p0, Lde/telekom/epub/ui/news/NewsItem;->body:Ljava/lang/String;

    .line 16
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/news/NewsItem;->takeaways:Ljava/util/ArrayList;

    .line 19
    iput-object v0, p0, Lde/telekom/epub/ui/news/NewsItem;->descriptionHtml:Ljava/lang/String;

    .line 20
    iput-object v0, p0, Lde/telekom/epub/ui/news/NewsItem;->contentHtml:Ljava/lang/String;

    return-void
.end method
