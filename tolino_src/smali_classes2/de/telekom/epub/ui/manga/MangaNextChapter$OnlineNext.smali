.class final Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;
.super Ljava/lang/Object;
.source "MangaNextChapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/manga/MangaNextChapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "OnlineNext"
.end annotation


# instance fields
.field final chapterCount:I

.field final chapterId:Ljava/lang/String;

.field final chapterIndex:I

.field final chapterNumber:D

.field final chapterTitle:Ljava/lang/String;

.field final mangaId:Ljava/lang/String;

.field final mangaTitle:Ljava/lang/String;

.field final sourceId:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DII)V
    .registers 10

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->sourceId:Ljava/lang/String;

    .line 31
    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->mangaId:Ljava/lang/String;

    .line 32
    iput-object p3, p0, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->mangaTitle:Ljava/lang/String;

    .line 33
    iput-object p4, p0, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->chapterId:Ljava/lang/String;

    .line 34
    iput-object p5, p0, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->chapterTitle:Ljava/lang/String;

    .line 35
    iput-wide p6, p0, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->chapterNumber:D

    .line 36
    iput p8, p0, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->chapterIndex:I

    .line 37
    iput p9, p0, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->chapterCount:I

    .line 38
    return-void
.end method
