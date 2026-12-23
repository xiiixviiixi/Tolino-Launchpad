.class public final Lde/telekom/epub/ui/news/Feed;
.super Ljava/lang/Object;
.source "Feed.java"


# instance fields
.field public category:Ljava/lang/String;

.field public title:Ljava/lang/String;

.field public url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput-object p1, p0, Lde/telekom/epub/ui/news/Feed;->category:Ljava/lang/String;

    .line 11
    iput-object p2, p0, Lde/telekom/epub/ui/news/Feed;->title:Ljava/lang/String;

    .line 12
    iput-object p3, p0, Lde/telekom/epub/ui/news/Feed;->url:Ljava/lang/String;

    .line 13
    return-void
.end method
