.class final Lde/telekom/epub/ui/manga/MangaPages$Archive;
.super Ljava/lang/Object;
.source "MangaPages.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/manga/MangaPages;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Archive"
.end annotation


# instance fields
.field final coverEntry:Ljava/lang/String;

.field final entries:[Ljava/lang/String;

.field final pdfCover:Lde/telekom/epub/ui/manga/MangaPages$PdfPage;

.field final pdfCtx:Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;

.field final pdfPages:[Lde/telekom/epub/ui/manga/MangaPages$PdfPage;

.field final zip:Ljava/util/zip/ZipFile;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;[Lde/telekom/epub/ui/manga/MangaPages$PdfPage;Lde/telekom/epub/ui/manga/MangaPages$PdfPage;)V
    .registers 6

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->zip:Ljava/util/zip/ZipFile;

    .line 57
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    iput-object v1, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->entries:[Ljava/lang/String;

    .line 58
    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->coverEntry:Ljava/lang/String;

    .line 59
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->pdfCtx:Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;

    .line 60
    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->pdfPages:[Lde/telekom/epub/ui/manga/MangaPages$PdfPage;

    .line 61
    iput-object p3, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->pdfCover:Lde/telekom/epub/ui/manga/MangaPages$PdfPage;

    .line 62
    return-void
.end method

.method constructor <init>(Ljava/util/zip/ZipFile;[Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->zip:Ljava/util/zip/ZipFile;

    .line 48
    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->entries:[Ljava/lang/String;

    .line 49
    iput-object p3, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->coverEntry:Ljava/lang/String;

    .line 50
    const/4 p1, 0x0

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->pdfCtx:Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;

    .line 51
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->pdfPages:[Lde/telekom/epub/ui/manga/MangaPages$PdfPage;

    .line 52
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->pdfCover:Lde/telekom/epub/ui/manga/MangaPages$PdfPage;

    .line 53
    return-void
.end method


# virtual methods
.method close()V
    .registers 2

    .line 73
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->pdfCtx:Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;

    if-eqz v0, :cond_c

    .line 74
    :try_start_4
    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_9
    .catchall {:try_start_4 .. :try_end_9} :catchall_a

    goto :goto_b

    :catchall_a
    move-exception v0

    .line 75
    :goto_b
    return-void

    .line 77
    :cond_c
    :try_start_c
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->zip:Ljava/util/zip/ZipFile;

    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_11
    .catchall {:try_start_c .. :try_end_11} :catchall_12

    goto :goto_13

    :catchall_12
    move-exception v0

    .line 78
    :goto_13
    return-void
.end method

.method isPdf()Z
    .registers 2

    .line 65
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->pdfCtx:Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method pageCount()I
    .registers 2

    .line 69
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->isPdf()Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->pdfPages:[Lde/telekom/epub/ui/manga/MangaPages$PdfPage;

    array-length v0, v0

    goto :goto_d

    :cond_a
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->entries:[Ljava/lang/String;

    array-length v0, v0

    :goto_d
    return v0
.end method
