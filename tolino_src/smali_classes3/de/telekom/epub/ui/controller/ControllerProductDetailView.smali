.class public Lde/telekom/epub/ui/controller/ControllerProductDetailView;
.super Lde/telekom/epub/ui/controller/AbstractControllerContentView;
.source "ControllerProductDetailView.java"


# instance fields
.field private productDetailViewAdapter:Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;


# direct methods
.method public constructor <init>(Lde/telekom/epub/reader/ReaderOpeningActivity;Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;)V
    .locals 1

    .line 34
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/controller/AbstractControllerContentView;-><init>(Lde/telekom/epub/reader/ReaderOpeningActivity;Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;)V

    .line 35
    new-instance p2, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;

    const/4 v0, 0x0

    invoke-direct {p2, p1, v0, p0}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;-><init>(Landroid/app/Activity;Ljava/util/List;Lde/telekom/epub/ui/controller/ControllerProductDetailView;)V

    iput-object p2, p0, Lde/telekom/epub/ui/controller/ControllerProductDetailView;->productDetailViewAdapter:Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;

    return-void
.end method


# virtual methods
.method public cleanUp()V
    .locals 1

    .line 41
    invoke-super {p0}, Lde/telekom/epub/ui/controller/AbstractControllerContentView;->cleanUp()V

    .line 42
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerProductDetailView;->productDetailViewAdapter:Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;

    invoke-virtual {v0}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->cleanUp()V

    const/4 v0, 0x0

    .line 43
    iput-object v0, p0, Lde/telekom/epub/ui/controller/ControllerProductDetailView;->productDetailViewAdapter:Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;

    return-void
.end method

.method public getAsterixName(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;
    .locals 3

    if-eqz p1, :cond_0

    .line 70
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isAsterixContent()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 71
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 72
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/persistence/db/DbHelper;->getAsterixId(J)J

    move-result-wide v1

    .line 73
    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/persistence/db/DbHelper;->getAsterixName(J)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    return-object p1
.end method

.method public getAuthorText(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/types/PublishingType;)Ljava/lang/String;
    .locals 3

    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    .line 50
    sget-object v0, Lde/telekom/epub/business/types/PublishingType;->BOOK:Lde/telekom/epub/business/types/PublishingType;

    if-eq p2, v0, :cond_1

    sget-object v0, Lde/telekom/epub/business/types/PublishingType;->EDATA:Lde/telekom/epub/business/types/PublishingType;

    if-eq p2, v0, :cond_1

    sget-object v0, Lde/telekom/epub/business/types/PublishingType;->EXTRACT:Lde/telekom/epub/business/types/PublishingType;

    if-ne p2, v0, :cond_0

    goto :goto_0

    .line 54
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublicationDate()J

    move-result-wide p1

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-eqz v2, :cond_2

    .line 56
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerProductDetailView;->activity:Lde/telekom/epub/reader/ReaderOpeningActivity;

    const v1, 0x7f0e03ea

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1, p2}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object p1

    .line 57
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 52
    :cond_1
    :goto_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthorStringWesternOrder()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    :goto_1
    if-nez p1, :cond_3

    const-string p1, ""

    :cond_3
    return-object p1
.end method

.method public getEncryptionInfo(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;
    .locals 3

    .line 154
    sget-object v0, Lde/telekom/epub/reader/model/EncryptionType;->UNPROTECTED:Lde/telekom/epub/reader/model/EncryptionType;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/EncryptionType;->toString()Ljava/lang/String;

    move-result-object v0

    .line 156
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentTolinoEncrypted()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAdobeDrmStatus()I

    move-result v1

    if-ne v1, v2, :cond_0

    .line 157
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lde/telekom/epub/reader/model/EncryptionType;->TOLINO_ENCRYPTION:Lde/telekom/epub/reader/model/EncryptionType;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/EncryptionType;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lde/telekom/epub/reader/model/EncryptionType;->ADOBE_DRM:Lde/telekom/epub/reader/model/EncryptionType;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/EncryptionType;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 158
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentTolinoEncrypted()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 159
    sget-object v0, Lde/telekom/epub/reader/model/EncryptionType;->TOLINO_ENCRYPTION:Lde/telekom/epub/reader/model/EncryptionType;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/EncryptionType;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 160
    :cond_1
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAdobeDrmStatus()I

    move-result v1

    if-ne v1, v2, :cond_2

    .line 161
    sget-object v0, Lde/telekom/epub/reader/model/EncryptionType;->ADOBE_DRM:Lde/telekom/epub/reader/model/EncryptionType;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/EncryptionType;->toString()Ljava/lang/String;

    move-result-object v0

    .line 164
    :cond_2
    :goto_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentKoboEncrypted()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 165
    sget-object p1, Lde/telekom/epub/reader/model/EncryptionType;->KOBO_ENCRYPTED:Lde/telekom/epub/reader/model/EncryptionType;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/EncryptionType;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_3
    return-object v0
.end method

.method public getFormatText(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;
    .locals 1

    .line 80
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object p1

    .line 81
    sget-object v0, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    if-ne p1, v0, :cond_0

    .line 82
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerProductDetailView;->activity:Lde/telekom/epub/reader/ReaderOpeningActivity;

    const v0, 0x7f0e00af

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 83
    :cond_0
    sget-object v0, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    if-ne p1, v0, :cond_1

    .line 84
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerProductDetailView;->activity:Lde/telekom/epub/reader/ReaderOpeningActivity;

    const v0, 0x7f0e00b1

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 85
    :cond_1
    sget-object v0, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    if-ne p1, v0, :cond_2

    .line 86
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerProductDetailView;->activity:Lde/telekom/epub/reader/ReaderOpeningActivity;

    const v0, 0x7f0e00b2

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 87
    :cond_2
    sget-object v0, Lde/telekom/epub/business/types/DocumentType;->acsm:Lde/telekom/epub/business/types/DocumentType;

    if-ne p1, v0, :cond_3

    .line 88
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerProductDetailView;->activity:Lde/telekom/epub/reader/ReaderOpeningActivity;

    const v0, 0x7f0e00ae

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_4

    const-string p1, ""

    :cond_4
    return-object p1
.end method

.method public getProductDetailViewAdapter()Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;
    .locals 1

    .line 98
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerProductDetailView;->productDetailViewAdapter:Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;

    return-object v0
.end method

.method public getSaveLocationString(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;
    .locals 2

    .line 104
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isOfflineEdata()Z

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_2

    .line 105
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContent()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 106
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isStoredOnExternalSdCard()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 107
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerProductDetailView;->activity:Lde/telekom/epub/reader/ReaderOpeningActivity;

    const v0, 0x7f0e03f7

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 109
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerProductDetailView;->activity:Lde/telekom/epub/reader/ReaderOpeningActivity;

    const v0, 0x7f0e03f8

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 112
    :cond_1
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerProductDetailView;->activity:Lde/telekom/epub/reader/ReaderOpeningActivity;

    const v1, 0x7f0e03f6

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 114
    :cond_2
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getSizeText(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;
    .locals 4

    .line 120
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContent()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 121
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 122
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-lez p1, :cond_0

    .line 124
    invoke-static {v0, v1}, Lde/telekom/epub/utils/Utils;->formatFileSize(J)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    return-object p1
.end method

.method public getSourcesString(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;
    .locals 2

    .line 133
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isOfflineEdata()Z

    move-result v0

    if-nez v0, :cond_2

    .line 134
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/types/PublishingType;->EDATA:Lde/telekom/epub/business/types/PublishingType;

    if-ne v0, v1, :cond_0

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContent()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 140
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isFromReseller()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 141
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getResellersHandshakeString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_1
    const-string p1, ""

    goto :goto_1

    .line 135
    :cond_2
    :goto_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isStoredOnExternalSdCard()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 136
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerProductDetailView;->activity:Lde/telekom/epub/reader/ReaderOpeningActivity;

    const v0, 0x7f0e03fd

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 138
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerProductDetailView;->activity:Lde/telekom/epub/reader/ReaderOpeningActivity;

    const v0, 0x7f0e03fe

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_1
    return-object p1
.end method

.method public updateContentList(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)V"
        }
    .end annotation

    .line 149
    invoke-super {p0, p1}, Lde/telekom/epub/ui/controller/AbstractControllerContentView;->updateContentList(Ljava/util/List;)V

    .line 150
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerProductDetailView;->productDetailViewAdapter:Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->updateContentList(Ljava/util/List;)V

    return-void
.end method
