.class final Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;
.super Ljava/lang/Object;
.source "MangaPages.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/manga/MangaPages;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PdfCtx"
.end annotation


# instance fields
.field final offsets:[J

.field final raf:Ljava/io/RandomAccessFile;

.field final root:I


# direct methods
.method constructor <init>(Ljava/io/RandomAccessFile;[JI)V
    .registers 4

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;->raf:Ljava/io/RandomAccessFile;

    .line 103
    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;->offsets:[J

    .line 104
    iput p3, p0, Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;->root:I

    .line 105
    return-void
.end method
