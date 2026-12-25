.class final Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "OnlineChapter"
.end annotation


# instance fields
.field final ch:Lorg/json/JSONObject;

.field final id:Ljava/lang/String;

.field final title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 134
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;->ch:Lorg/json/JSONObject;

    .line 135
    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;->id:Ljava/lang/String;

    .line 136
    iput-object p3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;->title:Ljava/lang/String;

    .line 137
    return-void
.end method
