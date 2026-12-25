.class final Lde/telekom/epub/ui/manga/MangaSleepCover$LastManga;
.super Ljava/lang/Object;
.source "MangaSleepCover.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/manga/MangaSleepCover;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LastManga"
.end annotation


# instance fields
.field final marker:Ljava/lang/String;

.field final seriesId:Ljava/lang/String;

.field final time:J


# direct methods
.method constructor <init>(Ljava/lang/String;JLjava/lang/String;)V
    .registers 5

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSleepCover$LastManga;->seriesId:Ljava/lang/String;

    .line 28
    iput-wide p2, p0, Lde/telekom/epub/ui/manga/MangaSleepCover$LastManga;->time:J

    .line 29
    iput-object p4, p0, Lde/telekom/epub/ui/manga/MangaSleepCover$LastManga;->marker:Ljava/lang/String;

    .line 30
    return-void
.end method
