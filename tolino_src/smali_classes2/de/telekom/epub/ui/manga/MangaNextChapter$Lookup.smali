.class final Lde/telekom/epub/ui/manga/MangaNextChapter$Lookup;
.super Ljava/lang/Object;
.source "MangaNextChapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/manga/MangaNextChapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Lookup"
.end annotation


# instance fields
.field final next:Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;

.field final ok:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;Z)V
    .registers 3

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaNextChapter$Lookup;->next:Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;

    .line 50
    iput-boolean p2, p0, Lde/telekom/epub/ui/manga/MangaNextChapter$Lookup;->ok:Z

    .line 51
    return-void
.end method
