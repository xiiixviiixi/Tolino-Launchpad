.class final Lde/telekom/epub/ui/manga/MangaPages$PdfPage;
.super Ljava/lang/Object;
.source "MangaPages.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/manga/MangaPages;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PdfPage"
.end annotation


# instance fields
.field final dataLen:I

.field final dataOff:J

.field final height:I

.field final width:I


# direct methods
.method constructor <init>(JIII)V
    .registers 6

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    iput-wide p1, p0, Lde/telekom/epub/ui/manga/MangaPages$PdfPage;->dataOff:J

    .line 90
    iput p3, p0, Lde/telekom/epub/ui/manga/MangaPages$PdfPage;->dataLen:I

    .line 91
    iput p4, p0, Lde/telekom/epub/ui/manga/MangaPages$PdfPage;->width:I

    .line 92
    iput p5, p0, Lde/telekom/epub/ui/manga/MangaPages$PdfPage;->height:I

    .line 93
    return-void
.end method
