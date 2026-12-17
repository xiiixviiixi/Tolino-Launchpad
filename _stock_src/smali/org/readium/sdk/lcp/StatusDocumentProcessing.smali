.class public Lorg/readium/sdk/lcp/StatusDocumentProcessing;
.super Ljava/lang/Object;
.source "StatusDocumentProcessing.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;,
        Lorg/readium/sdk/lcp/StatusDocumentProcessing$Listener;,
        Lorg/readium/sdk/lcp/StatusDocumentProcessing$IListener;,
        Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;
    }
.end annotation


# instance fields
.field private mBookPath:Ljava/lang/String;

.field private mLcpService:Lorg/readium/sdk/lcp/Service;

.field private mLicense:Lorg/readium/sdk/lcp/License;

.field private m_context:Landroid/content/Context;

.field private m_deviceIDManager:Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;

.field private m_isInitialized:Z

.field private m_statusDocumentProcessingListener:Lorg/readium/sdk/lcp/StatusDocumentProcessing$IListener;

.field private m_statusDocument_ID:Ljava/lang/String;

.field private m_statusDocument_LINK_LICENSE:Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;

.field private m_statusDocument_LINK_REGISTER:Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;

.field private m_statusDocument_LINK_RENEW:Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;

.field private m_statusDocument_LINK_RETURN:Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;

.field private m_statusDocument_MESSAGE:Ljava/lang/String;

.field private m_statusDocument_POTENTIAL_RIGHTS_END:Ljava/lang/String;

.field private m_statusDocument_STATUS:Ljava/lang/String;

.field private m_statusDocument_UPDATED_LICENSE:Ljava/lang/String;

.field private m_statusDocument_UPDATED_STATUS:Ljava/lang/String;

.field private m_wasCancelled:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lorg/readium/sdk/lcp/Service;Ljava/lang/String;Lorg/readium/sdk/lcp/License;Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;)V
    .locals 3

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 67
    iput-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->mLcpService:Lorg/readium/sdk/lcp/Service;

    .line 68
    iput-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->mBookPath:Ljava/lang/String;

    .line 69
    iput-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->mLicense:Lorg/readium/sdk/lcp/License;

    .line 70
    iput-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_deviceIDManager:Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;

    const/4 v1, 0x0

    .line 98
    iput-boolean v1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_wasCancelled:Z

    .line 124
    iput-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocumentProcessingListener:Lorg/readium/sdk/lcp/StatusDocumentProcessing$IListener;

    const-string v2, ""

    .line 264
    iput-object v2, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_ID:Ljava/lang/String;

    .line 265
    iput-object v2, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_STATUS:Ljava/lang/String;

    .line 266
    iput-object v2, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_MESSAGE:Ljava/lang/String;

    .line 267
    iput-object v2, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_UPDATED_LICENSE:Ljava/lang/String;

    .line 268
    iput-object v2, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_UPDATED_STATUS:Ljava/lang/String;

    .line 269
    iput-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_LINK_LICENSE:Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;

    .line 270
    iput-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_LINK_REGISTER:Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;

    .line 271
    iput-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_LINK_RETURN:Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;

    .line 272
    iput-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_LINK_RENEW:Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;

    .line 273
    iput-object v2, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_POTENTIAL_RIGHTS_END:Ljava/lang/String;

    .line 275
    iput-boolean v1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_isInitialized:Z

    .line 73
    iput-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_context:Landroid/content/Context;

    .line 74
    iput-object p2, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->mLcpService:Lorg/readium/sdk/lcp/Service;

    .line 75
    iput-object p3, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->mBookPath:Ljava/lang/String;

    .line 76
    iput-object p4, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->mLicense:Lorg/readium/sdk/lcp/License;

    .line 77
    iput-object p5, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_deviceIDManager:Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;

    return-void
.end method

.method static synthetic access$000(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)Z
    .locals 0

    .line 50
    iget-boolean p0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_wasCancelled:Z

    return p0
.end method

.method static synthetic access$100(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)Lorg/readium/sdk/lcp/StatusDocumentProcessing$IListener;
    .locals 0

    .line 50
    iget-object p0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocumentProcessingListener:Lorg/readium/sdk/lcp/StatusDocumentProcessing$IListener;

    return-object p0
.end method

.method static synthetic access$200(Lorg/readium/sdk/lcp/StatusDocumentProcessing;Ljava/lang/String;)Z
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->parseStatusDocumentJson(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->processStatusDocument()V

    return-void
.end method

.method static synthetic access$400(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)Ljava/lang/String;
    .locals 0

    .line 50
    iget-object p0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_STATUS:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$500(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)Ljava/lang/String;
    .locals 0

    .line 50
    iget-object p0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_ID:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$600(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;
    .locals 0

    .line 50
    iget-object p0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_deviceIDManager:Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;

    return-object p0
.end method

.method static synthetic access$700(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)Ljava/lang/String;
    .locals 0

    .line 50
    iget-object p0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->mBookPath:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$800(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)Lorg/readium/sdk/lcp/Service;
    .locals 0

    .line 50
    iget-object p0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->mLcpService:Lorg/readium/sdk/lcp/Service;

    return-object p0
.end method

.method static synthetic access$900(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)Lorg/readium/sdk/lcp/License;
    .locals 0

    .line 50
    iget-object p0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->mLicense:Lorg/readium/sdk/lcp/License;

    return-object p0
.end method

.method private checkLink_REGISTER(Lorg/readium/sdk/lcp/DoneCallback;)V
    .locals 1

    .line 402
    new-instance v0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$4;

    invoke-direct {v0, p0, p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$4;-><init>(Lorg/readium/sdk/lcp/StatusDocumentProcessing;Lorg/readium/sdk/lcp/DoneCallback;)V

    invoke-direct {p0, v0}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->registerDevice(Lorg/readium/sdk/lcp/DoneCallback;)V

    return-void
.end method

.method private fetchAndInjectUpdatedLicense(Lorg/readium/sdk/lcp/DoneCallback;)V
    .locals 4

    .line 544
    iget-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_LINK_LICENSE:Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 545
    invoke-virtual {p1, v0}, Lorg/readium/sdk/lcp/DoneCallback;->Done(Z)V

    return-void

    .line 549
    :cond_0
    iget-object v0, v0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;->m_href:Ljava/lang/String;

    .line 551
    invoke-virtual {p0}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->getCurrentLocale()Ljava/util/Locale;

    move-result-object v1

    .line 552
    invoke-virtual {v1}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x5f

    const/16 v3, 0x2d

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    .line 553
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",en-US;q=0.7,en;q=0.5"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 555
    iget-object v2, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_context:Landroid/content/Context;

    invoke-static {v2}, Lcom/koushikdutta/ion/Ion;->with(Landroid/content/Context;)Lcom/koushikdutta/ion/builder/LoadBuilder;

    move-result-object v2

    const-string v3, "GET"

    .line 556
    invoke-interface {v2, v3, v0}, Lcom/koushikdutta/ion/builder/LoadBuilder;->load(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    const/4 v2, 0x2

    const-string v3, "Readium Ion"

    .line 557
    invoke-interface {v0, v3, v2}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->setLogging(Ljava/lang/String;I)Lcom/koushikdutta/ion/builder/RequestBuilder;

    move-result-object v0

    check-cast v0, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    const/16 v2, 0x1770

    .line 560
    invoke-interface {v0, v2}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->setTimeout(I)Lcom/koushikdutta/ion/builder/RequestBuilder;

    move-result-object v0

    check-cast v0, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    const-string v2, "Accept-Language"

    .line 566
    invoke-interface {v0, v2, v1}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->setHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/koushikdutta/ion/builder/RequestBuilder;

    move-result-object v0

    check-cast v0, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    .line 568
    invoke-interface {v0}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->asInputStream()Lcom/koushikdutta/ion/future/ResponseFuture;

    move-result-object v0

    .line 569
    invoke-interface {v0}, Lcom/koushikdutta/ion/future/ResponseFuture;->withResponse()Lcom/koushikdutta/async/future/Future;

    move-result-object v0

    new-instance v1, Lorg/readium/sdk/lcp/StatusDocumentProcessing$6;

    invoke-direct {v1, p0, p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$6;-><init>(Lorg/readium/sdk/lcp/StatusDocumentProcessing;Lorg/readium/sdk/lcp/DoneCallback;)V

    .line 572
    invoke-interface {v0, v1}, Lcom/koushikdutta/async/future/Future;->setCallback(Lcom/koushikdutta/async/future/FutureCallback;)Lcom/koushikdutta/async/future/Future;

    return-void
.end method

.method private parseStatusDocumentJson(Ljava/lang/String;)Z
    .locals 14

    const-string v0, "license"

    const-string/jumbo v1, "status"

    const/4 v2, 0x0

    .line 278
    iput-boolean v2, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_isInitialized:Z

    .line 280
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "id"

    .line 281
    invoke-virtual {v3, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_ID:Ljava/lang/String;

    .line 282
    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_STATUS:Ljava/lang/String;

    const-string p1, "StatusDocumentProcessin"

    .line 283
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Lcp license status is: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_STATUS:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string p1, "message"

    .line 285
    invoke-virtual {v3, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_MESSAGE:Ljava/lang/String;

    const-string/jumbo p1, "updated"

    .line 287
    invoke-virtual {v3, p1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 288
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_UPDATED_LICENSE:Ljava/lang/String;

    .line 289
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_UPDATED_STATUS:Ljava/lang/String;

    const-string p1, "links"

    .line 291
    invoke-virtual {v3, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_4

    const/4 v1, 0x0

    .line 293
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v1, v4, :cond_4

    .line 294
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "rel"

    .line 296
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "href"

    .line 297
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string/jumbo v6, "type"

    .line 298
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string/jumbo v6, "templated"

    .line 299
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string/jumbo v6, "title"

    .line 300
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v6, "profile"

    .line 301
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 303
    new-instance v4, Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;

    move-object v6, v4

    move-object v7, p0

    move-object v8, v5

    invoke-direct/range {v6 .. v13}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;-><init>(Lorg/readium/sdk/lcp/StatusDocumentProcessing;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 304
    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 305
    iput-object v4, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_LINK_LICENSE:Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;

    goto :goto_1

    :cond_0
    const-string v6, "register"

    .line 306
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 307
    iput-object v4, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_LINK_REGISTER:Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;

    goto :goto_1

    :cond_1
    const-string v6, "return"

    .line 308
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 309
    iput-object v4, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_LINK_RETURN:Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;

    goto :goto_1

    :cond_2
    const-string v6, "renew"

    .line 310
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 311
    iput-object v4, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_LINK_RENEW:Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;

    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    const-string p1, "potential_rights"

    .line 318
    invoke-virtual {v3, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_5

    const-string v0, "end"

    .line 320
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_POTENTIAL_RIGHTS_END:Ljava/lang/String;

    :cond_5
    const/4 p1, 0x1

    .line 335
    iput-boolean p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_isInitialized:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 339
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return v2
.end method

.method private processStatusDocument()V
    .locals 2

    .line 357
    invoke-virtual {p0}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->hasLicenseUpdatePending()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 358
    new-instance v0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$2;

    invoke-direct {v0, p0}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$2;-><init>(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)V

    invoke-direct {p0, v0}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->fetchAndInjectUpdatedLicense(Lorg/readium/sdk/lcp/DoneCallback;)V

    return-void

    .line 370
    :cond_0
    iget-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_STATUS:Ljava/lang/String;

    const-string v1, "revoked"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_STATUS:Ljava/lang/String;

    const-string v1, "returned"

    .line 371
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_STATUS:Ljava/lang/String;

    const-string v1, "cancelled"

    .line 372
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_STATUS:Ljava/lang/String;

    const-string v1, "expired"

    .line 373
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 383
    :cond_1
    new-instance v0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$3;

    invoke-direct {v0, p0}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$3;-><init>(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)V

    invoke-direct {p0, v0}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->checkLink_REGISTER(Lorg/readium/sdk/lcp/DoneCallback;)V

    return-void

    .line 377
    :cond_2
    :goto_0
    iget-boolean v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_wasCancelled:Z

    if-nez v0, :cond_3

    .line 378
    iget-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocumentProcessingListener:Lorg/readium/sdk/lcp/StatusDocumentProcessing$IListener;

    invoke-interface {v0}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$IListener;->onStatusDocumentProcessingComplete()V

    :cond_3
    return-void
.end method

.method private registerDevice(Lorg/readium/sdk/lcp/DoneCallback;)V
    .locals 6

    .line 430
    iget-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_deviceIDManager:Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;

    invoke-interface {v0}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;->getDeviceID()Ljava/lang/String;

    move-result-object v0

    .line 431
    iget-object v1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_deviceIDManager:Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;

    invoke-interface {v1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;->getDeviceNAME()Ljava/lang/String;

    move-result-object v1

    .line 434
    iget-object v2, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_LINK_REGISTER:Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v2, :cond_1

    :cond_0
    const/4 v3, 0x0

    goto :goto_0

    .line 436
    :cond_1
    iget-object v2, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_STATUS:Ljava/lang/String;

    const-string v5, "ready"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    .line 438
    :cond_2
    iget-object v2, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_STATUS:Ljava/lang/String;

    const-string v5, "active"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 440
    iget-object v2, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_deviceIDManager:Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;

    iget-object v5, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_ID:Ljava/lang/String;

    invoke-interface {v2, v5}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;->checkDeviceID(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_3

    goto :goto_0

    .line 444
    :cond_3
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    :goto_0
    if-nez v3, :cond_4

    .line 450
    invoke-virtual {p1, v4}, Lorg/readium/sdk/lcp/DoneCallback;->Done(Z)V

    return-void

    .line 455
    :cond_4
    iget-object v2, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_LINK_REGISTER:Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;

    iget-object v2, v2, Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;->m_href:Ljava/lang/String;

    .line 456
    iget-object v3, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_LINK_REGISTER:Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;

    iget-object v3, v3, Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;->m_templated:Ljava/lang/String;

    const-string/jumbo v4, "true"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    const-string/jumbo v3, "{?id,name}"

    const-string v4, ""

    .line 468
    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 469
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v2

    const-string v3, "id"

    .line 470
    invoke-virtual {v2, v3, v0}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v2, "name"

    .line 471
    invoke-virtual {v0, v2, v1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 472
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    .line 475
    :cond_5
    invoke-virtual {p0}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->getCurrentLocale()Ljava/util/Locale;

    move-result-object v0

    .line 476
    invoke-virtual {v0}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x5f

    const/16 v3, 0x2d

    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 477
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ",en-US;q=0.7,en;q=0.5"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 479
    iget-object v1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_context:Landroid/content/Context;

    invoke-static {v1}, Lcom/koushikdutta/ion/Ion;->with(Landroid/content/Context;)Lcom/koushikdutta/ion/builder/LoadBuilder;

    move-result-object v1

    const-string v3, "POST"

    .line 480
    invoke-interface {v1, v3, v2}, Lcom/koushikdutta/ion/builder/LoadBuilder;->load(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    const/4 v2, 0x2

    const-string v3, "Readium Ion"

    .line 481
    invoke-interface {v1, v3, v2}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->setLogging(Ljava/lang/String;I)Lcom/koushikdutta/ion/builder/RequestBuilder;

    move-result-object v1

    check-cast v1, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    const/16 v2, 0x1770

    .line 484
    invoke-interface {v1, v2}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->setTimeout(I)Lcom/koushikdutta/ion/builder/RequestBuilder;

    move-result-object v1

    check-cast v1, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    const-string v2, "Accept-Language"

    .line 490
    invoke-interface {v1, v2, v0}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->setHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/koushikdutta/ion/builder/RequestBuilder;

    move-result-object v0

    check-cast v0, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    .line 496
    invoke-interface {v0}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->asInputStream()Lcom/koushikdutta/ion/future/ResponseFuture;

    move-result-object v0

    .line 497
    invoke-interface {v0}, Lcom/koushikdutta/ion/future/ResponseFuture;->withResponse()Lcom/koushikdutta/async/future/Future;

    move-result-object v0

    new-instance v1, Lorg/readium/sdk/lcp/StatusDocumentProcessing$5;

    invoke-direct {v1, p0, p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$5;-><init>(Lorg/readium/sdk/lcp/StatusDocumentProcessing;Lorg/readium/sdk/lcp/DoneCallback;)V

    .line 500
    invoke-interface {v0, v1}, Lcom/koushikdutta/async/future/Future;->setCallback(Lcom/koushikdutta/async/future/FutureCallback;)Lcom/koushikdutta/async/future/Future;

    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 2

    .line 109
    iget-boolean v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_wasCancelled:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 112
    iput-boolean v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_wasCancelled:Z

    .line 117
    iget-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->mLicense:Lorg/readium/sdk/lcp/License;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/readium/sdk/lcp/License;->setStatusDocumentProcessingFlag(Z)V

    .line 119
    iget-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocumentProcessingListener:Lorg/readium/sdk/lcp/StatusDocumentProcessing$IListener;

    if-eqz v0, :cond_1

    .line 120
    invoke-interface {v0}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$IListener;->onStatusDocumentProcessingComplete()V

    :cond_1
    return-void
.end method

.method public doRenew(Lorg/readium/sdk/lcp/DoneCallback;)V
    .locals 5

    .line 624
    iget-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_LINK_RENEW:Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 625
    invoke-virtual {p1, v0}, Lorg/readium/sdk/lcp/DoneCallback;->Done(Z)V

    return-void

    .line 629
    :cond_0
    iget-object v0, v0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;->m_href:Ljava/lang/String;

    .line 630
    iget-object v1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_LINK_RENEW:Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;

    iget-object v1, v1, Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;->m_templated:Ljava/lang/String;

    const-string/jumbo v2, "true"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 632
    iget-object v1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_deviceIDManager:Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;

    invoke-interface {v1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;->getDeviceID()Ljava/lang/String;

    move-result-object v1

    .line 633
    iget-object v2, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_deviceIDManager:Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;

    invoke-interface {v2}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;->getDeviceNAME()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "{?end,id,name}"

    const-string v4, ""

    .line 645
    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 646
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v3, "id"

    .line 647
    invoke-virtual {v0, v3, v1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "name"

    .line 648
    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 649
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    .line 652
    :cond_1
    invoke-virtual {p0}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->getCurrentLocale()Ljava/util/Locale;

    move-result-object v1

    .line 653
    invoke-virtual {v1}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x5f

    const/16 v3, 0x2d

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    .line 654
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",en-US;q=0.7,en;q=0.5"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 656
    iget-object v2, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_context:Landroid/content/Context;

    invoke-static {v2}, Lcom/koushikdutta/ion/Ion;->with(Landroid/content/Context;)Lcom/koushikdutta/ion/builder/LoadBuilder;

    move-result-object v2

    const-string v3, "PUT"

    .line 657
    invoke-interface {v2, v3, v0}, Lcom/koushikdutta/ion/builder/LoadBuilder;->load(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    const/4 v2, 0x2

    const-string v3, "Readium Ion"

    .line 658
    invoke-interface {v0, v3, v2}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->setLogging(Ljava/lang/String;I)Lcom/koushikdutta/ion/builder/RequestBuilder;

    move-result-object v0

    check-cast v0, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    const/16 v2, 0x1770

    .line 661
    invoke-interface {v0, v2}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->setTimeout(I)Lcom/koushikdutta/ion/builder/RequestBuilder;

    move-result-object v0

    check-cast v0, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    const-string v2, "Accept-Language"

    .line 667
    invoke-interface {v0, v2, v1}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->setHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/koushikdutta/ion/builder/RequestBuilder;

    move-result-object v0

    check-cast v0, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    .line 674
    invoke-interface {v0}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->asInputStream()Lcom/koushikdutta/ion/future/ResponseFuture;

    move-result-object v0

    .line 675
    invoke-interface {v0}, Lcom/koushikdutta/ion/future/ResponseFuture;->withResponse()Lcom/koushikdutta/async/future/Future;

    move-result-object v0

    new-instance v1, Lorg/readium/sdk/lcp/StatusDocumentProcessing$7;

    invoke-direct {v1, p0, p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$7;-><init>(Lorg/readium/sdk/lcp/StatusDocumentProcessing;Lorg/readium/sdk/lcp/DoneCallback;)V

    .line 678
    invoke-interface {v0, v1}, Lcom/koushikdutta/async/future/Future;->setCallback(Lcom/koushikdutta/async/future/FutureCallback;)Lcom/koushikdutta/async/future/Future;

    return-void
.end method

.method public doReturn(Lorg/readium/sdk/lcp/DoneCallback;)V
    .locals 5

    .line 714
    iget-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_LINK_RETURN:Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 715
    invoke-virtual {p1, v0}, Lorg/readium/sdk/lcp/DoneCallback;->Done(Z)V

    return-void

    .line 719
    :cond_0
    iget-object v0, v0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;->m_href:Ljava/lang/String;

    .line 720
    iget-object v1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_LINK_RETURN:Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;

    iget-object v1, v1, Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;->m_templated:Ljava/lang/String;

    const-string/jumbo v2, "true"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 722
    iget-object v1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_deviceIDManager:Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;

    invoke-interface {v1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;->getDeviceID()Ljava/lang/String;

    move-result-object v1

    .line 723
    iget-object v2, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_deviceIDManager:Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;

    invoke-interface {v2}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;->getDeviceNAME()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "{?id,name}"

    const-string v4, ""

    .line 735
    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 736
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v3, "id"

    .line 737
    invoke-virtual {v0, v3, v1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "name"

    .line 738
    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 739
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    .line 742
    :cond_1
    invoke-virtual {p0}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->getCurrentLocale()Ljava/util/Locale;

    move-result-object v1

    .line 743
    invoke-virtual {v1}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x5f

    const/16 v3, 0x2d

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    .line 744
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",en-US;q=0.7,en;q=0.5"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 746
    iget-object v2, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_context:Landroid/content/Context;

    invoke-static {v2}, Lcom/koushikdutta/ion/Ion;->with(Landroid/content/Context;)Lcom/koushikdutta/ion/builder/LoadBuilder;

    move-result-object v2

    const-string v3, "PUT"

    .line 747
    invoke-interface {v2, v3, v0}, Lcom/koushikdutta/ion/builder/LoadBuilder;->load(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    const/4 v2, 0x2

    const-string v3, "Readium Ion"

    .line 748
    invoke-interface {v0, v3, v2}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->setLogging(Ljava/lang/String;I)Lcom/koushikdutta/ion/builder/RequestBuilder;

    move-result-object v0

    check-cast v0, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    const/16 v2, 0x1770

    .line 751
    invoke-interface {v0, v2}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->setTimeout(I)Lcom/koushikdutta/ion/builder/RequestBuilder;

    move-result-object v0

    check-cast v0, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    const-string v2, "Accept-Language"

    .line 757
    invoke-interface {v0, v2, v1}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->setHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/koushikdutta/ion/builder/RequestBuilder;

    move-result-object v0

    check-cast v0, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    .line 763
    invoke-interface {v0}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->asInputStream()Lcom/koushikdutta/ion/future/ResponseFuture;

    move-result-object v0

    .line 764
    invoke-interface {v0}, Lcom/koushikdutta/ion/future/ResponseFuture;->withResponse()Lcom/koushikdutta/async/future/Future;

    move-result-object v0

    new-instance v1, Lorg/readium/sdk/lcp/StatusDocumentProcessing$8;

    invoke-direct {v1, p0, p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$8;-><init>(Lorg/readium/sdk/lcp/StatusDocumentProcessing;Lorg/readium/sdk/lcp/DoneCallback;)V

    .line 767
    invoke-interface {v0, v1}, Lcom/koushikdutta/async/future/Future;->setCallback(Lcom/koushikdutta/async/future/FutureCallback;)Lcom/koushikdutta/async/future/Future;

    return-void
.end method

.method public getCurrentLocale()Ljava/util/Locale;
    .locals 1

    .line 53
    iget-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    return-object v0
.end method

.method public hasLicenseUpdatePending()Z
    .locals 2

    .line 349
    iget-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_UPDATED_LICENSE:Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 352
    :cond_0
    iget-object v1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->mLicense:Lorg/readium/sdk/lcp/License;

    invoke-virtual {v1, v0}, Lorg/readium/sdk/lcp/License;->isOlderThan(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public hasRenewLink()Z
    .locals 1

    .line 826
    iget-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_LINK_RENEW:Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public hasReturnLink()Z
    .locals 1

    .line 830
    iget-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_LINK_RETURN:Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isActive()Z
    .locals 2

    .line 806
    iget-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_STATUS:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v1, "active"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isCancelled()Z
    .locals 2

    .line 818
    iget-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_STATUS:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v1, "cancelled"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isEmpty()Z
    .locals 2

    .line 802
    iget-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_STATUS:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isInitialized()Z
    .locals 1

    .line 345
    iget-boolean v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_isInitialized:Z

    return v0
.end method

.method public isLicenseStatusUrlAvailable()Z
    .locals 2

    .line 105
    iget-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->mLicense:Lorg/readium/sdk/lcp/License;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/readium/sdk/lcp/License;->getLink_Status()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isReady()Z
    .locals 2

    .line 810
    iget-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_STATUS:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v1, "ready"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isReturned()Z
    .locals 2

    .line 822
    iget-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_STATUS:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v1, "returned"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isRevoked()Z
    .locals 2

    .line 814
    iget-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocument_STATUS:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v1, "revoked"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public start(Lorg/readium/sdk/lcp/StatusDocumentProcessing$IListener;)V
    .locals 3

    .line 128
    iput-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_statusDocumentProcessingListener:Lorg/readium/sdk/lcp/StatusDocumentProcessing$IListener;

    .line 130
    iget-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->mLicense:Lorg/readium/sdk/lcp/License;

    invoke-virtual {p1}, Lorg/readium/sdk/lcp/License;->getLink_Status()Ljava/lang/String;

    move-result-object p1

    .line 144
    invoke-virtual {p0}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->getCurrentLocale()Ljava/util/Locale;

    move-result-object v0

    .line 145
    invoke-virtual {v0}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x5f

    const/16 v2, 0x2d

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 146
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ",en-US;q=0.7,en;q=0.5"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 148
    iget-object v1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_context:Landroid/content/Context;

    invoke-static {v1}, Lcom/koushikdutta/ion/Ion;->with(Landroid/content/Context;)Lcom/koushikdutta/ion/builder/LoadBuilder;

    move-result-object v1

    const-string v2, "GET"

    .line 149
    invoke-interface {v1, v2, p1}, Lcom/koushikdutta/ion/builder/LoadBuilder;->load(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    const-string v1, "Readium Ion"

    const/4 v2, 0x2

    .line 150
    invoke-interface {p1, v1, v2}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->setLogging(Ljava/lang/String;I)Lcom/koushikdutta/ion/builder/RequestBuilder;

    move-result-object p1

    check-cast p1, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    const/16 v1, 0x1770

    .line 153
    invoke-interface {p1, v1}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->setTimeout(I)Lcom/koushikdutta/ion/builder/RequestBuilder;

    move-result-object p1

    check-cast p1, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    const-string v1, "Accept-Language"

    .line 159
    invoke-interface {p1, v1, v0}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->setHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/koushikdutta/ion/builder/RequestBuilder;

    move-result-object p1

    check-cast p1, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    .line 161
    invoke-interface {p1}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->asInputStream()Lcom/koushikdutta/ion/future/ResponseFuture;

    move-result-object p1

    .line 162
    invoke-interface {p1}, Lcom/koushikdutta/ion/future/ResponseFuture;->withResponse()Lcom/koushikdutta/async/future/Future;

    move-result-object p1

    new-instance v0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$1;

    invoke-direct {v0, p0}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$1;-><init>(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)V

    .line 165
    invoke-interface {p1, v0}, Lcom/koushikdutta/async/future/Future;->setCallback(Lcom/koushikdutta/async/future/FutureCallback;)Lcom/koushikdutta/async/future/Future;

    return-void
.end method

.method public wasCancelled()Z
    .locals 1

    .line 101
    iget-boolean v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->m_wasCancelled:Z

    return v0
.end method
