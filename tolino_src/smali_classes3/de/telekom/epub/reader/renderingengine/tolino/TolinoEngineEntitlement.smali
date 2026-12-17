.class public Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;
.super Ljava/lang/Object;
.source "TolinoEngineEntitlement.java"


# instance fields
.field private authorName:Ljava/lang/String;

.field private bookmark:Ljava/lang/String;

.field private borrowingInfo:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private cf1:Ljava/lang/String;

.field private cf2:Ljava/lang/String;

.field private comments:Ljava/lang/String;

.field private coverURI:Ljava/lang/String;

.field private description:Ljava/lang/String;

.field private dogears:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private fileSize:J

.field private hasUnsupportedFeat:Z

.field private id:Ljava/lang/String;

.field private infoCopyPath:Ljava/lang/String;

.field private infoId:Ljava/lang/String;

.field private infoIsSideload:Z

.field private infoServePath:Ljava/lang/String;

.field private infoStorePath:Ljava/lang/String;

.field private isAvailableOffline:Z

.field private isExtern:Z

.field private isFinished:Z

.field private isSample:Z

.field private isSharable:Z

.field private isSideload:Z

.field private isTTSEnabled:Z

.field private isbn:Ljava/lang/String;

.field private issueDate:J

.field private key:[I

.field private keywords:Z

.field private localCover:Ljava/lang/String;

.field private md5:Ljava/lang/String;

.field private md5Sum:Ljava/lang/String;

.field private pending:Z

.field private protectionType:Ljava/lang/String;

.field private publisher:Ljava/lang/String;

.field private punblicationId:Ljava/lang/String;

.field private purchaseDate:J

.field private purchaseUrl:Ljava/lang/String;

.field private resellerId:I

.field private resellerName:Ljava/lang/String;

.field private rmsdkOpenPosition:Ljava/lang/String;

.field private seriesEpisodeNo:I

.field private seriesTitle:Ljava/lang/String;

.field private sideloadSourcePath:Ljava/lang/String;

.field private source:Ljava/lang/String;

.field private subscriptionId:Ljava/lang/String;

.field private tags:Ljava/lang/String;

.field private title:Ljava/lang/String;

.field private transactionId:Ljava/lang/String;

.field private typeCategory:Ljava/lang/String;

.field private typeFileType:Ljava/lang/String;

.field private vector:[I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 233
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 235
    iput-object p4, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->rmsdkOpenPosition:Ljava/lang/String;

    .line 236
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->sideloadSourcePath:Ljava/lang/String;

    .line 237
    iput-object p5, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->borrowingInfo:Ljava/util/Map;

    .line 238
    iput-object p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->cf1:Ljava/lang/String;

    .line 239
    iput-object p3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->cf2:Ljava/lang/String;

    .line 240
    iput-object p6, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->dogears:Ljava/util/List;

    return-void
.end method

.method private getBookmarkString()Ljava/lang/String;
    .locals 2

    .line 270
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->rmsdkOpenPosition:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 273
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{\"rmsdkPosition\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->rmsdkOpenPosition:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\"}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1
    :goto_0
    const-string v0, "null"

    return-object v0
.end method

.method private getBorrowingInfoJson()Ljava/lang/String;
    .locals 6

    .line 309
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->borrowingInfo:Ljava/util/Map;

    if-eqz v0, :cond_2

    .line 310
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->sortBorrowingInfoMap()V

    .line 311
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\"borrowingInfo\": {"

    .line 312
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\"chapters\": ["

    .line 313
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    .line 316
    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->borrowingInfo:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    if-nez v1, :cond_0

    const-string v1, ","

    .line 318
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 321
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "{\"chapterNo\": "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", \"wordCount\": "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "}"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    const-string v1, "]"

    .line 324
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "},"

    .line 325
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 326
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v1, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 327
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2
    const-string v0, ""

    return-object v0
.end method

.method private getCrypto()Ljava/lang/String;
    .locals 2

    .line 278
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->cf1:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->cf2:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 279
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ",\"crypto\":{\"key\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",\"vector\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->getVector()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",\"devKey\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/business/TokenManager;->getDeviceKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\"}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    return-object v0
.end method

.method private sortBorrowingInfoMap()V
    .locals 4

    .line 333
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->borrowingInfo:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 334
    new-instance v1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement$1;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 346
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 347
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 348
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 351
    :cond_0
    iput-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->borrowingInfo:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public getAuthorName()Ljava/lang/String;
    .locals 1

    .line 359
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->authorName:Ljava/lang/String;

    return-object v0
.end method

.method public getBookmark()Ljava/lang/String;
    .locals 1

    .line 367
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->bookmark:Ljava/lang/String;

    return-object v0
.end method

.method public getComments()Ljava/lang/String;
    .locals 1

    .line 439
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->comments:Ljava/lang/String;

    return-object v0
.end method

.method public getCoverURI()Ljava/lang/String;
    .locals 1

    .line 447
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->coverURI:Ljava/lang/String;

    return-object v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    .line 455
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getDogears()Ljava/lang/String;
    .locals 6

    .line 463
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->dogears:Ljava/util/List;

    if-eqz v0, :cond_2

    .line 464
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\"dogEars\":["

    .line 465
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    .line 468
    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->dogears:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-nez v1, :cond_0

    const-string v1, ","

    .line 470
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 473
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "{\"rmsdkPosition\": \""

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\"}"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    const-string v1, "],"

    .line 476
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 477
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v1, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 478
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2
    const-string v0, ""

    return-object v0
.end method

.method public getFileSize()J
    .locals 2

    .line 704
    iget-wide v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->fileSize:J

    return-wide v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 488
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getInfoCopyPath()Ljava/lang/String;
    .locals 1

    .line 680
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->infoCopyPath:Ljava/lang/String;

    return-object v0
.end method

.method public getInfoId()Ljava/lang/String;
    .locals 1

    .line 712
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->infoId:Ljava/lang/String;

    return-object v0
.end method

.method public getInfoServePath()Ljava/lang/String;
    .locals 1

    .line 688
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->infoServePath:Ljava/lang/String;

    return-object v0
.end method

.method public getInfoStorePath()Ljava/lang/String;
    .locals 1

    .line 696
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->infoStorePath:Ljava/lang/String;

    return-object v0
.end method

.method public getIsbn()Ljava/lang/String;
    .locals 1

    .line 496
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->isbn:Ljava/lang/String;

    return-object v0
.end method

.method public getIssueDate()J
    .locals 2

    .line 528
    iget-wide v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->issueDate:J

    return-wide v0
.end method

.method public getJsonSetter()Ljava/lang/String;
    .locals 2

    .line 244
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{\"action\":\"setEntitlement\",\"params\":{\"author\":[{\"name\":\"_\",\"firstName\":null,\"lastName\":\"_\"}],\"audioInfos\":null,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 247
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->getBorrowingInfoJson()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\"bookmark\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 248
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->getBookmarkString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",\"clientData\":{\"isAvailableOffline\":true,\"isFinished\":false,\"isSynced\":false,\"hasUnsupportedFeat\":false,\"localCover\":\"null\"},\"comments\":[],\"coverURI\":\"\",\"description\":\"_\","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 252
    invoke-virtual {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->getDogears()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\"isSharable\":false,\"id\":\"edata_1617106368834\",\"isbn\":\"\",\"pending\":false,\"protectionType\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->cf1:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->cf2:Ljava/lang/String;

    if-eqz v1, :cond_0

    const-string v1, "DRM"

    goto :goto_0

    :cond_0
    const-string v1, "Unprotected"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\",\"publicationId\":\"edata_1617106368834\",\"publisher\":\"publisher\",\"purchaseDate\":null,\"reseller\":{\"id\":\"10\",\"name\":\"\"},\"series\":{\"title\":\"_\",\"episodeNo\":null},\"subscriptionId\":null,\"subscriptionInfo\":null,\"subtitle\":\"_\",\"tags\":[{\"id\":\"1362663462000\",\"revision\":\"\",\"modified\":null,\"name\":\"null\",\"category\":\"collection\"}],\"title\":\"_\",\"transactionId\":\"\",\"type\":{\"category\":\"EBOOK\",\"fileType\":\"application/epub+zip\",\"specVersion\":\"\",\"sources\":[\"PURCHASED\"]},\"info\":{\"id\":\"edata_1617106368834\",\"servePath\":\"null\",\"storePath\":\"null\",\"contentUrl\":\"\",\"cf1\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->cf1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\",\"cf2\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->cf2:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\",\"fileSize\":null,\"location\":\"null\",\"format\":\"application/epub+zip\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 264
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->getCrypto()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}}}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getKey()Ljava/lang/String;
    .locals 2

    .line 299
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->key:[I

    if-eqz v0, :cond_0

    array-length v0, v0

    if-nez v0, :cond_1

    .line 300
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->cf2:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 301
    new-instance v0, Lde/telekom/epub/utils/DecryptHelper;

    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/business/TokenManager;->getDeviceKey()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lde/telekom/epub/utils/DecryptHelper;-><init>(Ljava/lang/String;)V

    .line 302
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->cf1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lde/telekom/epub/utils/DecryptHelper;->decodeUrlSafeB64(Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/utils/ByteIntUtil;->byteArrayToIntArray([B)[I

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->key:[I

    .line 305
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->key:[I

    invoke-static {v0}, Lde/telekom/epub/utils/ByteIntUtil;->intArrayToJsonString([I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getLocalCover()Ljava/lang/String;
    .locals 1

    .line 407
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->localCover:Ljava/lang/String;

    return-object v0
.end method

.method public getMd5()Ljava/lang/String;
    .locals 1

    .line 423
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->md5:Ljava/lang/String;

    return-object v0
.end method

.method public getMd5Sum()Ljava/lang/String;
    .locals 1

    .line 728
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->md5Sum:Ljava/lang/String;

    return-object v0
.end method

.method public getProtectionType()Ljava/lang/String;
    .locals 1

    .line 560
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->protectionType:Ljava/lang/String;

    return-object v0
.end method

.method public getPublisher()Ljava/lang/String;
    .locals 1

    .line 576
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->publisher:Ljava/lang/String;

    return-object v0
.end method

.method public getPunblicationId()Ljava/lang/String;
    .locals 1

    .line 568
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->punblicationId:Ljava/lang/String;

    return-object v0
.end method

.method public getPurchaseDate()J
    .locals 2

    .line 584
    iget-wide v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->purchaseDate:J

    return-wide v0
.end method

.method public getPurchaseUrl()Ljava/lang/String;
    .locals 1

    .line 520
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->purchaseUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getResellerId()I
    .locals 1

    .line 592
    iget v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->resellerId:I

    return v0
.end method

.method public getResellerName()Ljava/lang/String;
    .locals 1

    .line 600
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->resellerName:Ljava/lang/String;

    return-object v0
.end method

.method public getSeriesEpisodeNo()I
    .locals 1

    .line 616
    iget v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->seriesEpisodeNo:I

    return v0
.end method

.method public getSeriesTitle()Ljava/lang/String;
    .locals 1

    .line 608
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->seriesTitle:Ljava/lang/String;

    return-object v0
.end method

.method public getSideloadSourcePath()Ljava/lang/String;
    .locals 1

    .line 431
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->sideloadSourcePath:Ljava/lang/String;

    return-object v0
.end method

.method public getSource()Ljava/lang/String;
    .locals 1

    .line 672
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->source:Ljava/lang/String;

    return-object v0
.end method

.method public getSubscriptionId()Ljava/lang/String;
    .locals 1

    .line 624
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->subscriptionId:Ljava/lang/String;

    return-object v0
.end method

.method public getTags()Ljava/lang/String;
    .locals 1

    .line 632
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->tags:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 640
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getTransactionId()Ljava/lang/String;
    .locals 1

    .line 648
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->transactionId:Ljava/lang/String;

    return-object v0
.end method

.method public getTypeCategory()Ljava/lang/String;
    .locals 1

    .line 656
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->typeCategory:Ljava/lang/String;

    return-object v0
.end method

.method public getTypeFileType()Ljava/lang/String;
    .locals 1

    .line 664
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->typeFileType:Ljava/lang/String;

    return-object v0
.end method

.method public getVector()Ljava/lang/String;
    .locals 2

    .line 285
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->vector:[I

    if-eqz v0, :cond_0

    array-length v0, v0

    if-nez v0, :cond_1

    .line 286
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->cf2:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 287
    new-instance v0, Lde/telekom/epub/utils/DecryptHelper;

    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/business/TokenManager;->getDeviceKey()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lde/telekom/epub/utils/DecryptHelper;-><init>(Ljava/lang/String;)V

    .line 288
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->cf2:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lde/telekom/epub/utils/DecryptHelper;->decodeUrlSafeB64(Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/utils/ByteIntUtil;->byteArrayToIntArray([B)[I

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->vector:[I

    .line 291
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->vector:[I

    invoke-static {v0}, Lde/telekom/epub/utils/ByteIntUtil;->intArrayToJsonString([I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isAvailableOffline()Z
    .locals 1

    .line 375
    iget-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->isAvailableOffline:Z

    return v0
.end method

.method public isExtern()Z
    .locals 1

    .line 399
    iget-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->isExtern:Z

    return v0
.end method

.method public isFinished()Z
    .locals 1

    .line 383
    iget-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->isFinished:Z

    return v0
.end method

.method public isHasUnsupportedFeat()Z
    .locals 1

    .line 391
    iget-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->hasUnsupportedFeat:Z

    return v0
.end method

.method public isInfoIsSideload()Z
    .locals 1

    .line 720
    iget-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->infoIsSideload:Z

    return v0
.end method

.method public isKeywords()Z
    .locals 1

    .line 544
    iget-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->keywords:Z

    return v0
.end method

.method public isPending()Z
    .locals 1

    .line 552
    iget-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->pending:Z

    return v0
.end method

.method public isSample()Z
    .locals 1

    .line 512
    iget-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->isSample:Z

    return v0
.end method

.method public isSharable()Z
    .locals 1

    .line 504
    iget-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->isSharable:Z

    return v0
.end method

.method public isSideload()Z
    .locals 1

    .line 415
    iget-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->isSideload:Z

    return v0
.end method

.method public isTTSEnabled()Z
    .locals 1

    .line 536
    iget-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->isTTSEnabled:Z

    return v0
.end method

.method public setAuthorName(Ljava/lang/String;)V
    .locals 0

    .line 363
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->authorName:Ljava/lang/String;

    return-void
.end method

.method public setAvailableOffline(Z)V
    .locals 0

    .line 379
    iput-boolean p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->isAvailableOffline:Z

    return-void
.end method

.method public setBookmark(Ljava/lang/String;)V
    .locals 0

    .line 371
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->bookmark:Ljava/lang/String;

    return-void
.end method

.method public setComments(Ljava/lang/String;)V
    .locals 0

    .line 443
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->comments:Ljava/lang/String;

    return-void
.end method

.method public setCoverURI(Ljava/lang/String;)V
    .locals 0

    .line 451
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->coverURI:Ljava/lang/String;

    return-void
.end method

.method public setDescription(Ljava/lang/String;)V
    .locals 0

    .line 459
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->description:Ljava/lang/String;

    return-void
.end method

.method public setDogears(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 484
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->dogears:Ljava/util/List;

    return-void
.end method

.method public setExtern(Z)V
    .locals 0

    .line 403
    iput-boolean p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->isExtern:Z

    return-void
.end method

.method public setFileSize(J)V
    .locals 0

    .line 708
    iput-wide p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->fileSize:J

    return-void
.end method

.method public setFinished(Z)V
    .locals 0

    .line 387
    iput-boolean p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->isFinished:Z

    return-void
.end method

.method public setHasUnsupportedFeat(Z)V
    .locals 0

    .line 395
    iput-boolean p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->hasUnsupportedFeat:Z

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 492
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->id:Ljava/lang/String;

    return-void
.end method

.method public setInfoCopyPath(Ljava/lang/String;)V
    .locals 0

    .line 684
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->infoCopyPath:Ljava/lang/String;

    return-void
.end method

.method public setInfoId(Ljava/lang/String;)V
    .locals 0

    .line 716
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->infoId:Ljava/lang/String;

    return-void
.end method

.method public setInfoIsSideload(Z)V
    .locals 0

    .line 724
    iput-boolean p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->infoIsSideload:Z

    return-void
.end method

.method public setInfoServePath(Ljava/lang/String;)V
    .locals 0

    .line 692
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->infoServePath:Ljava/lang/String;

    return-void
.end method

.method public setInfoStorePath(Ljava/lang/String;)V
    .locals 0

    .line 700
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->infoStorePath:Ljava/lang/String;

    return-void
.end method

.method public setIsbn(Ljava/lang/String;)V
    .locals 0

    .line 500
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->isbn:Ljava/lang/String;

    return-void
.end method

.method public setIssueDate(J)V
    .locals 0

    .line 532
    iput-wide p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->issueDate:J

    return-void
.end method

.method public setKey([I)V
    .locals 0

    .line 355
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->key:[I

    return-void
.end method

.method public setKeywords(Z)V
    .locals 0

    .line 548
    iput-boolean p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->keywords:Z

    return-void
.end method

.method public setLocalCover(Ljava/lang/String;)V
    .locals 0

    .line 411
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->localCover:Ljava/lang/String;

    return-void
.end method

.method public setMd5(Ljava/lang/String;)V
    .locals 0

    .line 427
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->md5:Ljava/lang/String;

    return-void
.end method

.method public setMd5Sum(Ljava/lang/String;)V
    .locals 0

    .line 732
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->md5Sum:Ljava/lang/String;

    return-void
.end method

.method public setPending(Z)V
    .locals 0

    .line 556
    iput-boolean p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->pending:Z

    return-void
.end method

.method public setProtectionType(Ljava/lang/String;)V
    .locals 0

    .line 564
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->protectionType:Ljava/lang/String;

    return-void
.end method

.method public setPublisher(Ljava/lang/String;)V
    .locals 0

    .line 580
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->publisher:Ljava/lang/String;

    return-void
.end method

.method public setPunblicationId(Ljava/lang/String;)V
    .locals 0

    .line 572
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->punblicationId:Ljava/lang/String;

    return-void
.end method

.method public setPurchaseDate(J)V
    .locals 0

    .line 588
    iput-wide p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->purchaseDate:J

    return-void
.end method

.method public setPurchaseUrl(Ljava/lang/String;)V
    .locals 0

    .line 524
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->purchaseUrl:Ljava/lang/String;

    return-void
.end method

.method public setResellerId(I)V
    .locals 0

    .line 596
    iput p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->resellerId:I

    return-void
.end method

.method public setResellerName(Ljava/lang/String;)V
    .locals 0

    .line 604
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->resellerName:Ljava/lang/String;

    return-void
.end method

.method public setSample(Z)V
    .locals 0

    .line 516
    iput-boolean p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->isSample:Z

    return-void
.end method

.method public setSeriesEpisodeNo(I)V
    .locals 0

    .line 620
    iput p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->seriesEpisodeNo:I

    return-void
.end method

.method public setSeriesTitle(Ljava/lang/String;)V
    .locals 0

    .line 612
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->seriesTitle:Ljava/lang/String;

    return-void
.end method

.method public setSharable(Z)V
    .locals 0

    .line 508
    iput-boolean p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->isSharable:Z

    return-void
.end method

.method public setSideload(Z)V
    .locals 0

    .line 419
    iput-boolean p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->isSideload:Z

    return-void
.end method

.method public setSideloadSourcePath(Ljava/lang/String;)V
    .locals 0

    .line 435
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->sideloadSourcePath:Ljava/lang/String;

    return-void
.end method

.method public setSource(Ljava/lang/String;)V
    .locals 0

    .line 676
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->source:Ljava/lang/String;

    return-void
.end method

.method public setSubscriptionId(Ljava/lang/String;)V
    .locals 0

    .line 628
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->subscriptionId:Ljava/lang/String;

    return-void
.end method

.method public setTTSEnabled(Z)V
    .locals 0

    .line 540
    iput-boolean p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->isTTSEnabled:Z

    return-void
.end method

.method public setTags(Ljava/lang/String;)V
    .locals 0

    .line 636
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->tags:Ljava/lang/String;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 644
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->title:Ljava/lang/String;

    return-void
.end method

.method public setTransactionId(Ljava/lang/String;)V
    .locals 0

    .line 652
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->transactionId:Ljava/lang/String;

    return-void
.end method

.method public setTypeCategory(Ljava/lang/String;)V
    .locals 0

    .line 660
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->typeCategory:Ljava/lang/String;

    return-void
.end method

.method public setTypeFileType(Ljava/lang/String;)V
    .locals 0

    .line 668
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->typeFileType:Ljava/lang/String;

    return-void
.end method

.method public setVector([I)V
    .locals 0

    .line 295
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;->vector:[I

    return-void
.end method
