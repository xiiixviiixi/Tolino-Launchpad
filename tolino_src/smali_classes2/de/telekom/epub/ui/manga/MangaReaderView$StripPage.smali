.class final Lde/telekom/epub/ui/manga/MangaReaderView$StripPage;
.super Ljava/lang/Object;
.source "MangaReaderView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/manga/MangaReaderView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "StripPage"
.end annotation


# instance fields
.field final bmp:Landroid/graphics/Bitmap;

.field final page0:I


# direct methods
.method constructor <init>(ILandroid/graphics/Bitmap;)V
    .registers 3

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView$StripPage;->page0:I

    .line 33
    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaReaderView$StripPage;->bmp:Landroid/graphics/Bitmap;

    .line 34
    return-void
.end method
