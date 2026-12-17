.class public Lde/telekom/epub/business/beans/BeanDeliverable;
.super Ljava/lang/Object;
.source "BeanDeliverable.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static hasLocalContentCache:Ljava/util/Map; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final serialVersionUID:J = -0x274bad2ff5d62e14L


# instance fields
.field private abstractText:Ljava/lang/String;

.field private adobeDrmStatus:I

.field private authors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanAuthor;",
            ">;"
        }
    .end annotation
.end field

.field private authorsAsString:Ljava/lang/String;

.field private authorsAsStringWesternOrder:Ljava/lang/String;

.field private bookmarkId:J

.field private bookmarkPosition:Ljava/lang/String;

.field private bookmarkRevision:Ljava/lang/String;

.field private configRenderingEngine:I

.field private contentChecksum:Ljava/lang/String;

.field private contentPath:Ljava/lang/String;

.field private contentPreviewUrl:Ljava/lang/String;

.field private contentRemovalDate:J

.field private contentSourceTypes:I

.field private coverLastModified:J

.field private coverNeedsSync:Z

.field private currenReading:Z

.field private currentDisplayedPageNumber:I

.field private deliverableId:Ljava/lang/String;

.field private dogears:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDogear;",
            ">;"
        }
    .end annotation
.end field

.field private familyShareRelation:Ljava/lang/String;

.field private familyShareable:Z

.field private foreignKeyPublishing:J

.field private frontcoverUrl:Ljava/lang/String;

.field handshakeResellers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanHandshakeReseller;",
            ">;"
        }
    .end annotation
.end field

.field private isAsterixContent:Z

.field private isContentKoboEncrypted:Z

.field private isContentPreview:Z

.field private isContentTolinoEncrypted:Z

.field private isDefaultCover:Z

.field private isDirty:Z

.field private isFinishedReading:Z

.field private isHidden:Z

.field private isSkotiContent:Z

.field private lastReadDate:J

.field private lastScreenOrientation:I

.field private loanExpirationDate:J

.field private loanId:Ljava/lang/String;

.field private numberOfPublishingElements:I

.field private pageCount:I

.field private pkOfflineEdata:J

.field private preferredFontSize:I

.field private preferredFontType:Lde/telekom/epub/ui/types/FontType;

.field private preferredFrameSize:Lde/telekom/epub/ui/types/FrameSizeType;

.field private preferredLineHeightMultiplier:Lde/telekom/epub/ui/types/LineHeightMultiplier;

.field private preferredTextAlignType:Lde/telekom/epub/ui/types/TextAlignType;

.field private primaryKey:J

.field private progress:F

.field private publicationDate:J

.field private publishingId:Ljava/lang/String;

.field private publishingType:Lde/telekom/epub/business/types/PublishingType;

.field private purchaseDate:J

.field private removedContentId:J

.field private revision:Ljava/lang/String;

.field private scaledcoverUrl:Ljava/lang/String;

.field private showEpub3Warning:I

.field private skotiChapterData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/skoti/persistence/SkotiChapterData;",
            ">;"
        }
    .end annotation
.end field

.field private skotiOfflineDurationDays:J

.field private skotiOpenUntil:Ljava/lang/String;

.field private skotiReasonOpenUntil:Ljava/lang/String;

.field private skotiStableBookId:Ljava/lang/String;

.field private title:Ljava/lang/String;

.field private transactionId:Ljava/lang/String;

.field private type:Lde/telekom/epub/business/types/DocumentType;

.field private uuid:Ljava/lang/String;

.field private viewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 84
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContentCache:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .locals 10

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 43
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->title:Ljava/lang/String;

    const-wide/16 v1, 0x0

    .line 44
    iput-wide v1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->publicationDate:J

    .line 45
    iput-wide v1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->purchaseDate:J

    .line 46
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->deliverableId:Ljava/lang/String;

    .line 47
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->transactionId:Ljava/lang/String;

    .line 48
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->uuid:Ljava/lang/String;

    const/4 v3, -0x1

    .line 53
    iput v3, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->contentSourceTypes:I

    const/4 v4, 0x0

    .line 61
    iput-object v4, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->publishingId:Ljava/lang/String;

    const-wide/16 v5, -0x1

    .line 62
    iput-wide v5, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->primaryKey:J

    .line 63
    iput-wide v5, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->foreignKeyPublishing:J

    const-wide/16 v7, -0x2

    .line 64
    iput-wide v7, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->pkOfflineEdata:J

    .line 65
    iput-object v4, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->publishingType:Lde/telekom/epub/business/types/PublishingType;

    const/4 v9, 0x1

    .line 66
    iput v9, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->numberOfPublishingElements:I

    .line 67
    iput v3, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->preferredFontSize:I

    .line 72
    iput v3, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->pageCount:I

    .line 73
    iput v3, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->currentDisplayedPageNumber:I

    const/4 v9, 0x0

    .line 74
    iput-boolean v9, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isHidden:Z

    .line 75
    iput-object v4, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->contentChecksum:Ljava/lang/String;

    .line 76
    iput-wide v7, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->contentRemovalDate:J

    .line 77
    iput-wide v7, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->removedContentId:J

    .line 78
    iput-object v4, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->authorsAsString:Ljava/lang/String;

    .line 79
    iput-object v4, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->authorsAsStringWesternOrder:Ljava/lang/String;

    .line 81
    iput-boolean v9, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isDefaultCover:Z

    .line 82
    iput-boolean v9, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->coverNeedsSync:Z

    .line 85
    iput-wide v1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->coverLastModified:J

    .line 86
    iput v3, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->lastScreenOrientation:I

    .line 87
    iput v3, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->showEpub3Warning:I

    .line 88
    iput-boolean v9, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isFinishedReading:Z

    .line 89
    iput-object v4, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->loanId:Ljava/lang/String;

    .line 90
    iput-wide v5, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->loanExpirationDate:J

    .line 91
    iput-object v4, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->revision:Ljava/lang/String;

    .line 92
    iput-object v4, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->bookmarkRevision:Ljava/lang/String;

    .line 93
    iput-wide v5, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->bookmarkId:J

    const/4 v1, 0x0

    .line 94
    iput v1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->progress:F

    .line 95
    iput-boolean v9, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isDirty:Z

    .line 96
    iput-boolean v9, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isAsterixContent:Z

    .line 97
    iput v3, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->configRenderingEngine:I

    .line 98
    iput v3, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->adobeDrmStatus:I

    .line 99
    iput-boolean v9, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->familyShareable:Z

    .line 100
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->familyShareRelation:Ljava/lang/String;

    .line 101
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->abstractText:Ljava/lang/String;

    .line 103
    iput-boolean v9, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isSkotiContent:Z

    .line 104
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->skotiStableBookId:Ljava/lang/String;

    .line 105
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->skotiOpenUntil:Ljava/lang/String;

    .line 106
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->skotiReasonOpenUntil:Ljava/lang/String;

    .line 107
    iput-wide v5, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->skotiOfflineDurationDays:J

    .line 108
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->skotiChapterData:Ljava/util/List;

    .line 1270
    invoke-static {}, Lde/telekom/epub/reader/menu/FontSettings;->getCurrentDefaultSettings()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->viewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    return-void
.end method

.method private retrievePkOfflineEdata()J
    .locals 2

    .line 820
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->primaryKey:J

    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->getOfflineEdataPrimaryKey(J)J

    move-result-wide v0

    return-wide v0
.end method


# virtual methods
.method public addAuthor(Lde/telekom/epub/business/beans/BeanAuthor;)V
    .locals 1

    .line 166
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->authors:Ljava/util/List;

    if-nez v0, :cond_0

    .line 167
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->authors:Ljava/util/List;

    .line 169
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->authors:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addDogear(Lde/telekom/epub/business/beans/BeanDogear;)V
    .locals 1

    .line 177
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->dogears:Ljava/util/List;

    if-nez v0, :cond_0

    .line 178
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->dogears:Ljava/util/List;

    .line 180
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->dogears:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addDogearWithPosition(Ljava/lang/String;I)Lde/telekom/epub/business/beans/BeanDogear;
    .locals 15

    move-object v0, p0

    .line 194
    iget-object v1, v0, Lde/telekom/epub/business/beans/BeanDeliverable;->dogears:Ljava/util/List;

    if-nez v1, :cond_0

    .line 195
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lde/telekom/epub/business/beans/BeanDeliverable;->dogears:Ljava/util/List;

    .line 198
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0e0402

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 199
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v1, p2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 200
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->getDeltaTime()J

    move-result-wide v3

    add-long v10, v1, v3

    .line 201
    new-instance v1, Lde/telekom/epub/business/beans/BeanDogear;

    iget-object v4, v0, Lde/telekom/epub/business/beans/BeanDeliverable;->deliverableId:Ljava/lang/String;

    iget-object v5, v0, Lde/telekom/epub/business/beans/BeanDeliverable;->uuid:Ljava/lang/String;

    iget-wide v8, v0, Lde/telekom/epub/business/beans/BeanDeliverable;->primaryKey:J

    const/4 v12, 0x1

    const/4 v13, 0x0

    const/4 v14, -0x1

    move-object v3, v1

    move-object/from16 v7, p1

    invoke-direct/range {v3 .. v14}, Lde/telekom/epub/business/beans/BeanDogear;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLjava/lang/String;I)V

    .line 202
    iget-object v2, v0, Lde/telekom/epub/business/beans/BeanDeliverable;->dogears:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    .line 218
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v1

    .line 221
    :cond_2
    check-cast p1, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 222
    iget-object v2, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->deliverableId:Ljava/lang/String;

    if-nez v2, :cond_3

    .line 223
    iget-object p1, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->deliverableId:Ljava/lang/String;

    if-eqz p1, :cond_4

    return v1

    .line 226
    :cond_3
    iget-object p1, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->deliverableId:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    return v1

    :cond_4
    return v0
.end method

.method public getAbstract()Ljava/lang/String;
    .locals 1

    .line 1300
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->abstractText:Ljava/lang/String;

    return-object v0
.end method

.method public getAdobeDrmStatus()I
    .locals 1

    .line 115
    iget v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->adobeDrmStatus:I

    return v0
.end method

.method public getAllDogearsByPosition(Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDogear;",
            ">;"
        }
    .end annotation

    .line 810
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 811
    iget-object v1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->dogears:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanDogear;

    .line 812
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDogear;->getPosition()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 813
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public getAuthorString()Ljava/lang/String;
    .locals 1

    .line 265
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->authorsAsString:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-object v0

    .line 268
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->authors:Ljava/util/List;

    if-nez v0, :cond_1

    .line 269
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthors()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->authors:Ljava/util/List;

    .line 271
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->authors:Ljava/util/List;

    invoke-static {v0}, Lde/telekom/epub/utils/Utils;->getAuthorsString(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->authorsAsString:Ljava/lang/String;

    return-object v0
.end method

.method public getAuthorStringWesternOrder()Ljava/lang/String;
    .locals 1

    .line 286
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->authorsAsStringWesternOrder:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-object v0

    .line 289
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->authors:Ljava/util/List;

    if-nez v0, :cond_1

    .line 290
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthors()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->authors:Ljava/util/List;

    .line 292
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->authors:Ljava/util/List;

    invoke-static {v0}, Lde/telekom/epub/utils/Utils;->getAuthorsStringWesternOrder(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->authorsAsStringWesternOrder:Ljava/lang/String;

    return-object v0
.end method

.method public getAuthors()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanAuthor;",
            ">;"
        }
    .end annotation

    .line 238
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->authors:Ljava/util/List;

    if-nez v0, :cond_0

    .line 239
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->foreignKeyPublishing:J

    iget-wide v2, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->primaryKey:J

    invoke-static {v0, v1, v2, v3}, Lde/telekom/epub/business/DataFacade;->getAuthorsByDeliverable(JJ)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->authors:Ljava/util/List;

    .line 241
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->authors:Ljava/util/List;

    return-object v0
.end method

.method public getBookmarkId()J
    .locals 2

    .line 1189
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->bookmarkId:J

    return-wide v0
.end method

.method public getBookmarkPosition()Ljava/lang/String;
    .locals 1

    .line 301
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->bookmarkPosition:Ljava/lang/String;

    return-object v0
.end method

.method public getBookmarkRevision()Ljava/lang/String;
    .locals 1

    .line 1181
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->bookmarkRevision:Ljava/lang/String;

    return-object v0
.end method

.method public getConfigRenderingEngine()I
    .locals 1

    .line 123
    iget v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->configRenderingEngine:I

    return v0
.end method

.method public getContentChecksum()Ljava/lang/String;
    .locals 1

    .line 306
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->contentChecksum:Ljava/lang/String;

    return-object v0
.end method

.method public getContentPath()Ljava/lang/String;
    .locals 1

    .line 316
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->contentPath:Ljava/lang/String;

    return-object v0
.end method

.method public getContentPreviewUrl()Ljava/lang/String;
    .locals 1

    .line 416
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->contentPreviewUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getContentRemovalDate()J
    .locals 2

    .line 325
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->contentRemovalDate:J

    return-wide v0
.end method

.method public getContentSourceTypes()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/types/ContentSourceType;",
            ">;"
        }
    .end annotation

    .line 1252
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1253
    iget v1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->contentSourceTypes:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    .line 1254
    invoke-static {}, Lde/telekom/epub/business/types/ContentSourceType;->values()[Lde/telekom/epub/business/types/ContentSourceType;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 1255
    invoke-virtual {v4}, Lde/telekom/epub/business/types/ContentSourceType;->getType()I

    move-result v5

    iget v6, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->contentSourceTypes:I

    and-int/2addr v5, v6

    if-lez v5, :cond_0

    .line 1256
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public getContentSourceTypesRaw()I
    .locals 1

    .line 1248
    iget v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->contentSourceTypes:I

    return v0
.end method

.method public getCoverLastModified()J
    .locals 2

    .line 330
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->coverLastModified:J

    return-wide v0
.end method

.method public getCurrentDisplayedPageNumber()I
    .locals 1

    .line 338
    iget v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->currentDisplayedPageNumber:I

    return v0
.end method

.method public getDate()J
    .locals 2

    .line 346
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->publicationDate:J

    return-wide v0
.end method

.method public getDeliverableId()Ljava/lang/String;
    .locals 1

    .line 356
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->deliverableId:Ljava/lang/String;

    return-object v0
.end method

.method public getDeliverableIdSanitized()Ljava/lang/String;
    .locals 3

    .line 383
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->deliverableId:Ljava/lang/String;

    const-string v1, "[^\\w-]"

    const-string v2, "_"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDogearByPosition(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDogear;
    .locals 3

    .line 795
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->dogears:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanDogear;

    .line 796
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDogear;->getPosition()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public getDogears()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDogear;",
            ">;"
        }
    .end annotation

    .line 391
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->dogears:Ljava/util/List;

    if-nez v0, :cond_0

    .line 392
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->dogears:Ljava/util/List;

    .line 394
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->dogears:Ljava/util/List;

    return-object v0
.end method

.method public getFKeyPublishing()J
    .locals 2

    .line 402
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->foreignKeyPublishing:J

    return-wide v0
.end method

.method public getFamilyShareRelation()Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;"
        }
    .end annotation

    .line 1225
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1226
    iget-object v1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->familyShareRelation:Ljava/lang/String;

    if-eqz v1, :cond_1

    const-string v2, ":"

    .line 1227
    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 1228
    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    .line 1229
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_0

    const-string v6, "="

    .line 1230
    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 1231
    aget-object v6, v5, v3

    const/4 v7, 0x1

    .line 1232
    aget-object v5, v5, v7

    .line 1233
    invoke-static {v6}, Lde/telekom/epub/familysharing/FamilySharing;->getMemberNameFromId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_0

    .line 1235
    new-instance v8, Lde/telekom/epub/business/models/familysharing/MemberData;

    invoke-direct {v8, v6, v7, v5}, Lde/telekom/epub/business/models/familysharing/MemberData;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public getFamilyShareRelationString()Ljava/lang/String;
    .locals 1

    .line 1221
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->familyShareRelation:Ljava/lang/String;

    return-object v0
.end method

.method public getFrontcoverUrl()Ljava/lang/String;
    .locals 1

    .line 412
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->frontcoverUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getLastReadDate()J
    .locals 2

    .line 421
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->lastReadDate:J

    return-wide v0
.end method

.method public getLastScreenOrientation()I
    .locals 1

    .line 718
    iget v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->lastScreenOrientation:I

    return v0
.end method

.method public getLitesViewingConfig()Lde/telekom/epub/reader/model/ViewingConfig;
    .locals 1

    .line 1292
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->viewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    return-object v0
.end method

.method public getLoanExpirationDate()J
    .locals 2

    .line 145
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->loanExpirationDate:J

    return-wide v0
.end method

.method public getLoanId()Ljava/lang/String;
    .locals 1

    .line 131
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->loanId:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    .line 132
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->loanId:Ljava/lang/String;

    .line 134
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->loanId:Ljava/lang/String;

    return-object v0
.end method

.method public getNumberOfPublishingElements()I
    .locals 1

    .line 426
    iget v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->numberOfPublishingElements:I

    return v0
.end method

.method public getOfflineEdataPrimaryKey()J
    .locals 5

    .line 431
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->pkOfflineEdata:J

    const-wide/16 v2, -0x2

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 432
    invoke-direct {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->retrievePkOfflineEdata()J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->pkOfflineEdata:J

    .line 434
    :cond_0
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->pkOfflineEdata:J

    return-wide v0
.end method

.method public getPageCount()I
    .locals 1

    .line 443
    iget v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->pageCount:I

    return v0
.end method

.method public getPreferredFontSize()I
    .locals 1

    .line 448
    iget v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->preferredFontSize:I

    return v0
.end method

.method public getPreferredFontType()Lde/telekom/epub/ui/types/FontType;
    .locals 1

    .line 453
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->preferredFontType:Lde/telekom/epub/ui/types/FontType;

    return-object v0
.end method

.method public getPreferredFrameSize()Lde/telekom/epub/ui/types/FrameSizeType;
    .locals 1

    .line 458
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->preferredFrameSize:Lde/telekom/epub/ui/types/FrameSizeType;

    return-object v0
.end method

.method public getPreferredLineHeightMultiplier()Lde/telekom/epub/ui/types/LineHeightMultiplier;
    .locals 1

    .line 463
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->preferredLineHeightMultiplier:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    return-object v0
.end method

.method public getPreferredTextAlignType()Lde/telekom/epub/ui/types/TextAlignType;
    .locals 1

    .line 468
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->preferredTextAlignType:Lde/telekom/epub/ui/types/TextAlignType;

    return-object v0
.end method

.method public getPrimaryKey()J
    .locals 2

    .line 476
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->primaryKey:J

    return-wide v0
.end method

.method public getProgress()F
    .locals 1

    .line 1197
    iget v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->progress:F

    return v0
.end method

.method public getPublicationDate()J
    .locals 2

    .line 481
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->publicationDate:J

    return-wide v0
.end method

.method public getPublishingId()Ljava/lang/String;
    .locals 2

    .line 492
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->publishingId:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 493
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->foreignKeyPublishing:J

    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->getPublishingIdByPrimaryKey(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->publishingId:Ljava/lang/String;

    .line 495
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->publishingId:Ljava/lang/String;

    return-object v0
.end method

.method public getPublishingType()Lde/telekom/epub/business/types/PublishingType;
    .locals 1

    .line 504
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->publishingType:Lde/telekom/epub/business/types/PublishingType;

    return-object v0
.end method

.method public getPurchaseDate()J
    .locals 2

    .line 512
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->purchaseDate:J

    return-wide v0
.end method

.method public getRemovedContentId()J
    .locals 2

    .line 522
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->removedContentId:J

    return-wide v0
.end method

.method public getResellersHandshake()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanHandshakeReseller;",
            ">;"
        }
    .end annotation

    .line 532
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->handshakeResellers:Ljava/util/List;

    if-nez v0, :cond_0

    .line 533
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->primaryKey:J

    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->getResellersForDeliverable(J)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->handshakeResellers:Ljava/util/List;

    .line 535
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->handshakeResellers:Ljava/util/List;

    return-object v0
.end method

.method public getResellersHandshakeString()Ljava/lang/String;
    .locals 4

    .line 546
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getResellersHandshake()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-string v1, ""

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanHandshakeReseller;

    .line 547
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanHandshakeReseller;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 549
    :cond_0
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x2

    if-le v0, v2, :cond_1

    const/4 v0, 0x0

    .line 550
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v2

    invoke-virtual {v1, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    :cond_1
    return-object v1
.end method

.method public getRevision()Ljava/lang/String;
    .locals 1

    .line 1173
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->revision:Ljava/lang/String;

    return-object v0
.end method

.method public getScaledcoverUrl()Ljava/lang/String;
    .locals 1

    .line 562
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->scaledcoverUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getShowEpub3Warning()I
    .locals 1

    .line 153
    iget v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->showEpub3Warning:I

    return v0
.end method

.method public getSkotiChaptersData()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/skoti/persistence/SkotiChapterData;",
            ">;"
        }
    .end annotation

    .line 1362
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->skotiChapterData:Ljava/util/List;

    return-object v0
.end method

.method public getSkotiOfflineDurationDays()J
    .locals 2

    .line 1351
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->skotiOfflineDurationDays:J

    return-wide v0
.end method

.method public getSkotiOpenUntilTime()Ljava/lang/String;
    .locals 1

    .line 1329
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->skotiOpenUntil:Ljava/lang/String;

    return-object v0
.end method

.method public getSkotiReasonOpenUntilKey()Ljava/lang/String;
    .locals 1

    .line 1340
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->skotiReasonOpenUntil:Ljava/lang/String;

    return-object v0
.end method

.method public getSkotiStableBookId()Ljava/lang/String;
    .locals 1

    .line 1319
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->skotiStableBookId:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 572
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getTransactionId()Ljava/lang/String;
    .locals 1

    .line 365
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->transactionId:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Lde/telekom/epub/business/types/DocumentType;
    .locals 1

    .line 582
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->type:Lde/telekom/epub/business/types/DocumentType;

    return-object v0
.end method

.method public getUuid()Ljava/lang/String;
    .locals 1

    .line 374
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->uuid:Ljava/lang/String;

    return-object v0
.end method

.method public hasLocalContent()Z
    .locals 4

    .line 602
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->connectedToPC:Z

    if-eqz v0, :cond_0

    .line 605
    sget-object v0, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContentCache:Ljava/util/Map;

    iget-wide v1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->primaryKey:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 606
    sget-object v0, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContentCache:Ljava/util/Map;

    iget-wide v1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->primaryKey:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    .line 609
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->contentPath:Ljava/lang/String;

    if-eqz v0, :cond_2

    const-string v1, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 612
    :cond_1
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->contentPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 614
    sget-object v1, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContentCache:Ljava/util/Map;

    iget-wide v2, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->primaryKey:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 615
    sget-object v0, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContentCache:Ljava/util/Map;

    iget-wide v1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->primaryKey:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_2
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public hashCode()I
    .locals 2

    .line 593
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->deliverableId:Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_0
    const/16 v1, 0x1f

    add-int/2addr v1, v0

    return v1
.end method

.method public isAsterixContent()Z
    .locals 1

    .line 710
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isAsterixContent:Z

    return v0
.end method

.method public isBookmarked()Z
    .locals 1

    .line 626
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->bookmarkPosition:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isContentKoboEncrypted()Z
    .locals 1

    .line 640
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentKoboEncrypted:Z

    return v0
.end method

.method public isContentPreview()Z
    .locals 1

    .line 644
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentPreview:Z

    return v0
.end method

.method public isContentTolinoEncrypted()Z
    .locals 1

    .line 636
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentTolinoEncrypted:Z

    return v0
.end method

.method public isCoverNeedsSync()Z
    .locals 1

    .line 648
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->coverNeedsSync:Z

    return v0
.end method

.method public isCurrenReading()Z
    .locals 1

    .line 658
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->currenReading:Z

    return v0
.end method

.method public isDefaultCover()Z
    .locals 1

    .line 663
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isDefaultCover:Z

    return v0
.end method

.method public isDirty()Z
    .locals 1

    .line 1205
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isDirty:Z

    return v0
.end method

.method public isFinishedReading()Z
    .locals 1

    .line 706
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isFinishedReading:Z

    return v0
.end method

.method public isFlaggedFamilyShareable()Z
    .locals 1

    .line 1213
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->familyShareable:Z

    return v0
.end method

.method public isFromReseller()Z
    .locals 1

    .line 668
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getResellersHandshake()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isHidden()Z
    .locals 1

    .line 673
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isHidden:Z

    return v0
.end method

.method public isInCloud()Z
    .locals 1

    .line 681
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isOfflineEdata()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public isInCloudAtHomeActivity()Z
    .locals 3

    .line 689
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->connectedToPC:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 690
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContent()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isInCloud()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1

    .line 693
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->contentPath:Ljava/lang/String;

    if-eqz v0, :cond_3

    const-string v2, ""

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    return v1

    .line 694
    :cond_3
    :goto_0
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isInCloud()Z

    move-result v0

    return v0
.end method

.method public isLoanExpired()Z
    .locals 5

    .line 1130
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isLoanedDocument()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->loanExpirationDate:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isLoanedDocument()Z
    .locals 5

    .line 1169
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->loanExpirationDate:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isNew()Z
    .locals 5

    .line 729
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->lastReadDate:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_1

    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->bookmarkPosition:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public isOfflineEdata()Z
    .locals 5

    .line 740
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->pkOfflineEdata:J

    const-wide/16 v2, -0x2

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 741
    invoke-direct {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->retrievePkOfflineEdata()J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->pkOfflineEdata:J

    .line 743
    :cond_0
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->pkOfflineEdata:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isSkotiContent()Z
    .locals 1

    .line 1310
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isSkotiContent:Z

    return v0
.end method

.method public isStoredOnExternalSdCard()Z
    .locals 2

    .line 752
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContent()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->contentPath:Ljava/lang/String;

    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardExtRoot()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public needsDownload()Z
    .locals 2

    .line 619
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    if-eq v0, v1, :cond_1

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContent()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isInCloud()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public removeDogear(Lde/telekom/epub/business/beans/BeanDogear;)V
    .locals 1

    .line 763
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->dogears:Ljava/util/List;

    if-nez v0, :cond_0

    .line 764
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->dogears:Ljava/util/List;

    .line 766
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->dogears:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public removeDogearByPosition(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDogear;
    .locals 4

    .line 778
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->dogears:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanDogear;

    .line 779
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDogear;->getPosition()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 780
    iget-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->dogears:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    return-object v1

    :cond_1
    return-object v2
.end method

.method public setAbstract(Ljava/lang/String;)V
    .locals 0

    .line 1296
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->abstractText:Ljava/lang/String;

    return-void
.end method

.method public setAdobeDrmStatus(I)V
    .locals 0

    .line 119
    iput p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->adobeDrmStatus:I

    return-void
.end method

.method public setAsterixContent(Z)V
    .locals 0

    .line 975
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isAsterixContent:Z

    return-void
.end method

.method public setAuthors(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanAuthor;",
            ">;)V"
        }
    .end annotation

    .line 835
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->authors:Ljava/util/List;

    return-void
.end method

.method public setBookmarkId(J)V
    .locals 0

    .line 1193
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->bookmarkId:J

    return-void
.end method

.method public setBookmarkPosition(Ljava/lang/String;)V
    .locals 0

    .line 843
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->bookmarkPosition:Ljava/lang/String;

    return-void
.end method

.method public setBookmarkRevision(Ljava/lang/String;)V
    .locals 0

    .line 1185
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->bookmarkRevision:Ljava/lang/String;

    return-void
.end method

.method public setConfigRenderingEngine(I)V
    .locals 0

    .line 127
    iput p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->configRenderingEngine:I

    return-void
.end method

.method public setContentChecksum(Ljava/lang/String;)V
    .locals 0

    .line 853
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->contentChecksum:Ljava/lang/String;

    return-void
.end method

.method public setContentKoboEncrypted(Z)V
    .locals 0

    .line 862
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentKoboEncrypted:Z

    return-void
.end method

.method public setContentPath(Ljava/lang/String;)V
    .locals 0

    .line 873
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->contentPath:Ljava/lang/String;

    return-void
.end method

.method public setContentPreview(Z)V
    .locals 0

    .line 866
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentPreview:Z

    return-void
.end method

.method public setContentPreviewUrl(Ljava/lang/String;)V
    .locals 0

    .line 962
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->contentPreviewUrl:Ljava/lang/String;

    return-void
.end method

.method public setContentRemovalDate(J)V
    .locals 0

    .line 878
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->contentRemovalDate:J

    return-void
.end method

.method public setContentSourceTypesRaw(I)V
    .locals 0

    .line 1264
    iput p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->contentSourceTypes:I

    return-void
.end method

.method public setContentTolinoEncrypted(Z)V
    .locals 0

    .line 858
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentTolinoEncrypted:Z

    return-void
.end method

.method public setCoverLastModified(J)V
    .locals 0

    .line 883
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->coverLastModified:J

    return-void
.end method

.method public setCoverNeedsSync(Z)V
    .locals 0

    .line 888
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->coverNeedsSync:Z

    return-void
.end method

.method public setCurrenReading(Z)V
    .locals 0

    .line 897
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->currenReading:Z

    return-void
.end method

.method public setCurrentDisplayedPageNumber(I)V
    .locals 0

    .line 904
    iput p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->currentDisplayedPageNumber:I

    return-void
.end method

.method public setDefaultCover(Z)V
    .locals 0

    .line 909
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isDefaultCover:Z

    return-void
.end method

.method public setDeliverableId(Ljava/lang/String;)V
    .locals 0

    .line 917
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->deliverableId:Ljava/lang/String;

    return-void
.end method

.method public setDirty(Z)V
    .locals 0

    .line 1209
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isDirty:Z

    return-void
.end method

.method public setDogears(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDogear;",
            ">;)V"
        }
    .end annotation

    .line 939
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->dogears:Ljava/util/List;

    return-void
.end method

.method public setFKeyPublishing(J)V
    .locals 0

    .line 947
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->foreignKeyPublishing:J

    return-void
.end method

.method public setFamilyShareRelation(Ljava/lang/String;)V
    .locals 0

    .line 1244
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->familyShareRelation:Ljava/lang/String;

    return-void
.end method

.method public setFinishedReading(Z)V
    .locals 0

    .line 972
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isFinishedReading:Z

    return-void
.end method

.method public setFlaggedFamilyShareable(Z)V
    .locals 0

    .line 1217
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->familyShareable:Z

    return-void
.end method

.method public setFrontcoverUrl(Ljava/lang/String;)V
    .locals 0

    .line 957
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->frontcoverUrl:Ljava/lang/String;

    return-void
.end method

.method public setHidden(Z)V
    .locals 0

    .line 967
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isHidden:Z

    return-void
.end method

.method public setIsSkotiContent(Z)V
    .locals 0

    .line 1313
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isSkotiContent:Z

    return-void
.end method

.method public setLastReadDate(J)V
    .locals 0

    .line 983
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->lastReadDate:J

    return-void
.end method

.method public setLastScreenOrientation(I)V
    .locals 0

    .line 978
    iput p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->lastScreenOrientation:I

    return-void
.end method

.method public setLitesViewingConfig(Lde/telekom/epub/reader/model/ViewingConfig;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 1274
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getTextAlign()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1275
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontType()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1276
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontSize()F

    move-result v0

    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_1

    .line 1277
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getLineHeight()F

    move-result v0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_1

    .line 1278
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontWeight()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 1279
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getLetterSpace()I

    move-result v0

    if-eq v0, v1, :cond_1

    .line 1280
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getWordSpace()I

    move-result v0

    if-eq v0, v1, :cond_1

    .line 1281
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getColumnGap()I

    move-result v0

    if-eq v0, v1, :cond_1

    .line 1282
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getOrientation()I

    move-result v0

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 1287
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->viewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    goto :goto_1

    .line 1284
    :cond_1
    :goto_0
    invoke-static {}, Lde/telekom/epub/reader/menu/FontSettings;->getCurrentDefaultSettings()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->viewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    :goto_1
    return-void
.end method

.method public setLoanExpirationDate(J)V
    .locals 0

    .line 149
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->loanExpirationDate:J

    return-void
.end method

.method public setLoanId(Ljava/lang/String;)V
    .locals 0

    if-nez p1, :cond_0

    const-string p1, ""

    .line 141
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->loanId:Ljava/lang/String;

    return-void
.end method

.method public setNumberOfPublishingElements(I)V
    .locals 0

    .line 988
    iput p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->numberOfPublishingElements:I

    return-void
.end method

.method public setOfflineEdataPrimaryKey(J)V
    .locals 0

    .line 997
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->pkOfflineEdata:J

    return-void
.end method

.method public setPageCount(I)V
    .locals 0

    .line 1007
    iput p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->pageCount:I

    return-void
.end method

.method public setPreferredFontSize(I)V
    .locals 0

    .line 1017
    iput p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->preferredFontSize:I

    return-void
.end method

.method public setPreferredFontType(Lde/telekom/epub/ui/types/FontType;)V
    .locals 0

    .line 1022
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->preferredFontType:Lde/telekom/epub/ui/types/FontType;

    return-void
.end method

.method public setPreferredFrameSize(Lde/telekom/epub/ui/types/FrameSizeType;)V
    .locals 0

    .line 1027
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->preferredFrameSize:Lde/telekom/epub/ui/types/FrameSizeType;

    return-void
.end method

.method public setPreferredLineHeightMultiplier(Lde/telekom/epub/ui/types/LineHeightMultiplier;)V
    .locals 0

    .line 1032
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->preferredLineHeightMultiplier:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    return-void
.end method

.method public setPreferredTextAlignType(Lde/telekom/epub/ui/types/TextAlignType;)V
    .locals 0

    .line 1037
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->preferredTextAlignType:Lde/telekom/epub/ui/types/TextAlignType;

    return-void
.end method

.method public setPrimaryKey(J)V
    .locals 0

    .line 1045
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->primaryKey:J

    return-void
.end method

.method public setProgress(F)V
    .locals 1

    const/4 v0, 0x0

    .line 1201
    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->progress:F

    return-void
.end method

.method public setPublicationDate(J)V
    .locals 0

    .line 1053
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->publicationDate:J

    return-void
.end method

.method public setPublishingId(Ljava/lang/String;)V
    .locals 0

    .line 1065
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->publishingId:Ljava/lang/String;

    return-void
.end method

.method public setPublishingType(Lde/telekom/epub/business/types/PublishingType;)V
    .locals 0

    .line 1075
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->publishingType:Lde/telekom/epub/business/types/PublishingType;

    return-void
.end method

.method public setPurchaseDate(J)V
    .locals 0

    .line 1086
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->purchaseDate:J

    return-void
.end method

.method public setRemovedContentId(J)V
    .locals 0

    .line 1091
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->removedContentId:J

    return-void
.end method

.method public setRevision(Ljava/lang/String;)V
    .locals 0

    .line 1177
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->revision:Ljava/lang/String;

    return-void
.end method

.method public setScaledcoverUrl(Ljava/lang/String;)V
    .locals 0

    .line 1101
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->scaledcoverUrl:Ljava/lang/String;

    return-void
.end method

.method public setShowEpub3Warning(I)V
    .locals 0

    .line 158
    iput p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->showEpub3Warning:I

    return-void
.end method

.method public setSkotiChaptersData(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/skoti/persistence/SkotiChapterData;",
            ">;)V"
        }
    .end annotation

    .line 1366
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->skotiChapterData:Ljava/util/List;

    return-void
.end method

.method public setSkotiOfflineDurationDays(J)V
    .locals 0

    .line 1355
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->skotiOfflineDurationDays:J

    return-void
.end method

.method public setSkotiOpenUntil(Ljava/lang/String;)V
    .locals 0

    .line 1333
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->skotiOpenUntil:Ljava/lang/String;

    return-void
.end method

.method public setSkotiReasonOpenUntil(Ljava/lang/String;)V
    .locals 0

    .line 1344
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->skotiReasonOpenUntil:Ljava/lang/String;

    return-void
.end method

.method public setSkotiStableBookId(Ljava/lang/String;)V
    .locals 0

    .line 1322
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->skotiStableBookId:Ljava/lang/String;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 1112
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->title:Ljava/lang/String;

    return-void
.end method

.method public setTransactionId(Ljava/lang/String;)V
    .locals 0

    .line 924
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->transactionId:Ljava/lang/String;

    return-void
.end method

.method public setType(I)V
    .locals 2

    .line 1122
    invoke-static {p1}, Lde/telekom/epub/business/types/DocumentType;->isSupported(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1126
    invoke-static {p1}, Lde/telekom/epub/business/types/DocumentType;->fromInt(I)Lde/telekom/epub/business/types/DocumentType;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->type:Lde/telekom/epub/business/types/DocumentType;

    return-void

    .line 1123
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid value for parameter <type>. valid values are: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1124
    invoke-static {}, Lde/telekom/epub/business/types/DocumentType;->supportedTypesInt()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setType(Lde/telekom/epub/business/types/DocumentType;)V
    .locals 0

    .line 1117
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->type:Lde/telekom/epub/business/types/DocumentType;

    return-void
.end method

.method public setUuid(Ljava/lang/String;)V
    .locals 0

    .line 931
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->uuid:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1139
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1140
    iget-object v1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " Format: "

    .line 1141
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1142
    iget-object v1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->type:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1143
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toStringVerbose()Ljava/lang/String;
    .locals 4

    .line 1151
    new-instance v0, Ljava/lang/StringBuffer;

    const-class v1, Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    const-string v1, "#"

    .line 1152
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "deliverableId="

    .line 1153
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->deliverableId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, " | "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "pkPublishingId="

    .line 1154
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-wide v2, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->foreignKeyPublishing:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "encrypted="

    .line 1156
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-boolean v2, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentTolinoEncrypted:Z

    if-nez v2, :cond_1

    iget-boolean v2, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentKoboEncrypted:Z

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v2, 0x1

    :goto_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Z)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "frontcoverurl="

    .line 1157
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->frontcoverUrl:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "purchaseDate="

    .line 1158
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-wide v2, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->purchaseDate:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "publicationDate="

    .line 1159
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-wide v2, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->publicationDate:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string/jumbo v2, "title="

    .line 1160
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->title:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1161
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthorString()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 1162
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    .line 1163
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "authors="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1165
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public updateValuesTo(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 2

    .line 1374
    iget-wide v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->lastReadDate:J

    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->lastReadDate:J

    .line 1375
    iget-boolean v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->currenReading:Z

    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->currenReading:Z

    .line 1376
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->type:Lde/telekom/epub/business/types/DocumentType;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->type:Lde/telekom/epub/business/types/DocumentType;

    .line 1377
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->title:Ljava/lang/String;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->title:Ljava/lang/String;

    .line 1378
    iget-wide v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->publicationDate:J

    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->publicationDate:J

    .line 1379
    iget-wide v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->purchaseDate:J

    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->purchaseDate:J

    .line 1380
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->deliverableId:Ljava/lang/String;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->deliverableId:Ljava/lang/String;

    .line 1381
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->transactionId:Ljava/lang/String;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->transactionId:Ljava/lang/String;

    .line 1382
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->uuid:Ljava/lang/String;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->uuid:Ljava/lang/String;

    .line 1383
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->scaledcoverUrl:Ljava/lang/String;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->scaledcoverUrl:Ljava/lang/String;

    .line 1384
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->frontcoverUrl:Ljava/lang/String;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->frontcoverUrl:Ljava/lang/String;

    .line 1385
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->contentPreviewUrl:Ljava/lang/String;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->contentPreviewUrl:Ljava/lang/String;

    .line 1386
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->contentPath:Ljava/lang/String;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->contentPath:Ljava/lang/String;

    .line 1387
    iget v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->contentSourceTypes:I

    iput v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->contentSourceTypes:I

    .line 1388
    iget-boolean v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentTolinoEncrypted:Z

    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentTolinoEncrypted:Z

    .line 1389
    iget-boolean v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentKoboEncrypted:Z

    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentKoboEncrypted:Z

    .line 1390
    iget-boolean v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentPreview:Z

    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentPreview:Z

    .line 1391
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->authors:Ljava/util/List;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->authors:Ljava/util/List;

    .line 1392
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->bookmarkPosition:Ljava/lang/String;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->bookmarkPosition:Ljava/lang/String;

    .line 1393
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->dogears:Ljava/util/List;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->dogears:Ljava/util/List;

    .line 1394
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->publishingId:Ljava/lang/String;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->publishingId:Ljava/lang/String;

    .line 1395
    iget-wide v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->primaryKey:J

    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->primaryKey:J

    .line 1396
    iget-wide v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->foreignKeyPublishing:J

    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->foreignKeyPublishing:J

    .line 1397
    iget-wide v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->pkOfflineEdata:J

    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->pkOfflineEdata:J

    .line 1398
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->publishingType:Lde/telekom/epub/business/types/PublishingType;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->publishingType:Lde/telekom/epub/business/types/PublishingType;

    .line 1399
    iget v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->numberOfPublishingElements:I

    iput v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->numberOfPublishingElements:I

    .line 1400
    iget v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->preferredFontSize:I

    iput v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->preferredFontSize:I

    .line 1401
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->preferredFontType:Lde/telekom/epub/ui/types/FontType;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->preferredFontType:Lde/telekom/epub/ui/types/FontType;

    .line 1402
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->preferredLineHeightMultiplier:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->preferredLineHeightMultiplier:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    .line 1403
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->preferredFrameSize:Lde/telekom/epub/ui/types/FrameSizeType;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->preferredFrameSize:Lde/telekom/epub/ui/types/FrameSizeType;

    .line 1404
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->preferredTextAlignType:Lde/telekom/epub/ui/types/TextAlignType;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->preferredTextAlignType:Lde/telekom/epub/ui/types/TextAlignType;

    .line 1405
    iget v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->pageCount:I

    iput v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->pageCount:I

    .line 1406
    iget v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->currentDisplayedPageNumber:I

    iput v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->currentDisplayedPageNumber:I

    .line 1407
    iget-boolean v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->isHidden:Z

    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isHidden:Z

    .line 1408
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->contentChecksum:Ljava/lang/String;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->contentChecksum:Ljava/lang/String;

    .line 1409
    iget-wide v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->contentRemovalDate:J

    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->contentRemovalDate:J

    .line 1410
    iget-wide v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->removedContentId:J

    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->removedContentId:J

    .line 1411
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->authorsAsString:Ljava/lang/String;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->authorsAsString:Ljava/lang/String;

    .line 1412
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->authorsAsStringWesternOrder:Ljava/lang/String;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->authorsAsStringWesternOrder:Ljava/lang/String;

    .line 1413
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->handshakeResellers:Ljava/util/List;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->handshakeResellers:Ljava/util/List;

    .line 1414
    iget-boolean v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->isDefaultCover:Z

    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isDefaultCover:Z

    .line 1415
    iget-boolean v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->coverNeedsSync:Z

    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->coverNeedsSync:Z

    .line 1416
    sget-object v0, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContentCache:Ljava/util/Map;

    sput-object v0, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContentCache:Ljava/util/Map;

    .line 1417
    iget-wide v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->coverLastModified:J

    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->coverLastModified:J

    .line 1418
    iget v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->lastScreenOrientation:I

    iput v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->lastScreenOrientation:I

    .line 1419
    iget v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->showEpub3Warning:I

    iput v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->showEpub3Warning:I

    .line 1420
    iget-boolean v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->isFinishedReading:Z

    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isFinishedReading:Z

    .line 1421
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->loanId:Ljava/lang/String;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->loanId:Ljava/lang/String;

    .line 1422
    iget-wide v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->loanExpirationDate:J

    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->loanExpirationDate:J

    .line 1423
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->revision:Ljava/lang/String;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->revision:Ljava/lang/String;

    .line 1424
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->bookmarkRevision:Ljava/lang/String;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->bookmarkRevision:Ljava/lang/String;

    .line 1425
    iget-wide v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->bookmarkId:J

    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->bookmarkId:J

    .line 1426
    iget v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->progress:F

    iput v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->progress:F

    .line 1427
    iget-boolean v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->isDirty:Z

    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isDirty:Z

    .line 1428
    iget-boolean v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->isAsterixContent:Z

    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isAsterixContent:Z

    .line 1429
    iget v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->configRenderingEngine:I

    iput v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->configRenderingEngine:I

    .line 1430
    iget v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->adobeDrmStatus:I

    iput v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->adobeDrmStatus:I

    .line 1431
    iget-boolean v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->familyShareable:Z

    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->familyShareable:Z

    .line 1432
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->familyShareRelation:Ljava/lang/String;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->familyShareRelation:Ljava/lang/String;

    .line 1433
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->abstractText:Ljava/lang/String;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->abstractText:Ljava/lang/String;

    .line 1434
    iget-boolean v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->isSkotiContent:Z

    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->isSkotiContent:Z

    .line 1435
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->skotiStableBookId:Ljava/lang/String;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->skotiStableBookId:Ljava/lang/String;

    .line 1436
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->skotiOpenUntil:Ljava/lang/String;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->skotiOpenUntil:Ljava/lang/String;

    .line 1437
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->skotiReasonOpenUntil:Ljava/lang/String;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->skotiReasonOpenUntil:Ljava/lang/String;

    .line 1438
    iget-wide v0, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->skotiOfflineDurationDays:J

    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->skotiOfflineDurationDays:J

    .line 1439
    iget-object p1, p1, Lde/telekom/epub/business/beans/BeanDeliverable;->skotiChapterData:Ljava/util/List;

    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDeliverable;->skotiChapterData:Ljava/util/List;

    return-void
.end method
