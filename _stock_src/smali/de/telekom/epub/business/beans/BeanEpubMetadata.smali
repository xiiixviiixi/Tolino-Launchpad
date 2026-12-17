.class public Lde/telekom/epub/business/beans/BeanEpubMetadata;
.super Ljava/lang/Object;
.source "BeanEpubMetadata.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private adobeEncryptionStatus:I

.field private authorName:Ljava/lang/String;

.field private coverScreenshotBitmap:Landroid/graphics/Bitmap;

.field private epubCoverFilePath:Ljava/lang/String;

.field private filePathCoverOriginalSize:Ljava/lang/String;

.field private isCoverExtracted:Z

.field private isDefaultCover:Z

.field private loanExpirationDate:J

.field private loanId:Ljava/lang/String;

.field private pageCount:I

.field private title:Ljava/lang/String;

.field private toc:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanTocEntry;",
            ">;"
        }
    .end annotation
.end field

.field private tocFilePath:Ljava/lang/String;

.field private version:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 18
    const-class v0, Lde/telekom/epub/business/beans/BeanEpubMetadata;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 19
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->title:Ljava/lang/String;

    .line 20
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->authorName:Ljava/lang/String;

    const/4 v1, -0x1

    .line 21
    iput v1, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->pageCount:I

    .line 22
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->toc:Ljava/util/List;

    const/4 v2, 0x0

    .line 23
    iput-boolean v2, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->isDefaultCover:Z

    .line 24
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->coverScreenshotBitmap:Landroid/graphics/Bitmap;

    .line 25
    iput-boolean v2, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->isCoverExtracted:Z

    .line 26
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->version:Ljava/lang/String;

    .line 27
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->epubCoverFilePath:Ljava/lang/String;

    .line 28
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->tocFilePath:Ljava/lang/String;

    .line 32
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->filePathCoverOriginalSize:Ljava/lang/String;

    .line 33
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->loanId:Ljava/lang/String;

    const-wide/16 v2, -0x1

    .line 34
    iput-wide v2, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->loanExpirationDate:J

    .line 66
    iput v1, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->adobeEncryptionStatus:I

    return-void
.end method


# virtual methods
.method public getAdobeEncryptionStatus()I
    .locals 1

    .line 205
    iget v0, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->adobeEncryptionStatus:I

    return v0
.end method

.method public getAuthorName()Ljava/lang/String;
    .locals 1

    .line 166
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->authorName:Ljava/lang/String;

    return-object v0
.end method

.method public getCoverScreenshotBitmap()Landroid/graphics/Bitmap;
    .locals 2

    .line 128
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->isCoverExtracted:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->filePathCoverOriginalSize:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 131
    :try_start_0
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "OutOfMemory while loading bitmap, loading with smaller resolution"

    .line 134
    invoke-static {v1, v0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 135
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x4

    .line 136
    iput v1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 137
    iget-object v1, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->filePathCoverOriginalSize:Ljava/lang/String;

    invoke-static {v1, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_0
    return-object v0

    .line 141
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->coverScreenshotBitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getEpubCoverFilePath()Ljava/lang/String;
    .locals 1

    .line 197
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->epubCoverFilePath:Ljava/lang/String;

    return-object v0
.end method

.method public getLoanExpirationDate()J
    .locals 2

    .line 51
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->loanExpirationDate:J

    return-wide v0
.end method

.method public getLoanId()Ljava/lang/String;
    .locals 1

    .line 37
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->loanId:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    .line 38
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->loanId:Ljava/lang/String;

    .line 40
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->loanId:Ljava/lang/String;

    return-object v0
.end method

.method public getPageCount()I
    .locals 1

    .line 177
    iget v0, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->pageCount:I

    return v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 158
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getToc()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanTocEntry;",
            ">;"
        }
    .end annotation

    .line 185
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->toc:Ljava/util/List;

    return-object v0
.end method

.method public getTocFilePath()Ljava/lang/String;
    .locals 1

    .line 78
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->tocFilePath:Ljava/lang/String;

    return-object v0
.end method

.method public getVersion()Ljava/lang/String;
    .locals 1

    .line 90
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->version:Ljava/lang/String;

    return-object v0
.end method

.method public gotAllData(Z)Z
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    .line 106
    iget-boolean p1, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->isCoverExtracted:Z

    if-nez p1, :cond_0

    iget p1, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->adobeEncryptionStatus:I

    if-eq p1, v1, :cond_0

    .line 108
    sget-object p1, Lde/telekom/epub/business/beans/BeanEpubMetadata;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Couldn\'t extract cover from epub file."

    invoke-static {p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    .line 110
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->title:Ljava/lang/String;

    if-nez p1, :cond_1

    .line 112
    sget-object p1, Lde/telekom/epub/business/beans/BeanEpubMetadata;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Couldn\'t extract title from epub file."

    invoke-static {p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    move v0, v1

    .line 114
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->authorName:Ljava/lang/String;

    if-nez p1, :cond_2

    .line 116
    sget-object p1, Lde/telekom/epub/business/beans/BeanEpubMetadata;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Couldn\'t extract author name from epub file."

    invoke-static {p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return v0
.end method

.method public isCoverExtracted()Z
    .locals 1

    .line 94
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->isCoverExtracted:Z

    return v0
.end method

.method public isDefaultCover()Z
    .locals 1

    .line 150
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->isDefaultCover:Z

    return v0
.end method

.method public setAdobeEncryptionStatus(I)V
    .locals 0

    .line 201
    iput p1, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->adobeEncryptionStatus:I

    return-void
.end method

.method public setAuthorName(Ljava/lang/String;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 171
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 173
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->authorName:Ljava/lang/String;

    return-void
.end method

.method public setCoverScreenshotBitmap(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 146
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->coverScreenshotBitmap:Landroid/graphics/Bitmap;

    return-void
.end method

.method public setEpubCoverFilePath(Ljava/lang/String;)V
    .locals 0

    .line 193
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->epubCoverFilePath:Ljava/lang/String;

    return-void
.end method

.method public setIsDefaultCover(Z)V
    .locals 0

    .line 154
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->isDefaultCover:Z

    return-void
.end method

.method public setIsExtractedCover(ZLjava/lang/String;)V
    .locals 0

    .line 123
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->isCoverExtracted:Z

    .line 124
    iput-object p2, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->filePathCoverOriginalSize:Ljava/lang/String;

    return-void
.end method

.method public setLoanExpirationDate(J)V
    .locals 0

    .line 55
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->loanExpirationDate:J

    return-void
.end method

.method public setLoanId(Ljava/lang/String;)V
    .locals 0

    if-nez p1, :cond_0

    const-string p1, ""

    .line 47
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->loanId:Ljava/lang/String;

    return-void
.end method

.method public setPageCount(I)V
    .locals 0

    .line 181
    iput p1, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->pageCount:I

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 162
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->title:Ljava/lang/String;

    return-void
.end method

.method public setToc(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanTocEntry;",
            ">;)V"
        }
    .end annotation

    .line 189
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->toc:Ljava/util/List;

    return-void
.end method

.method public setTocFilePath(Ljava/lang/String;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->tocFilePath:Ljava/lang/String;

    return-void
.end method

.method public setVersion(Ljava/lang/String;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanEpubMetadata;->version:Ljava/lang/String;

    return-void
.end method
