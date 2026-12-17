.class public Lde/telekom/epub/reader/OpenReaderHandler;
.super Ljava/lang/Object;
.source "OpenReaderHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;
    }
.end annotation


# static fields
.field public static final EXTRA_ENGINE_ID:Ljava/lang/String; = "EXTRA_ENGINE_ID"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

.field static disposableLcp:Lio/reactivex/rxjava3/disposables/Disposable;

.field private static downloadedLcpFile:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 54
    const-class v0, Lde/telekom/epub/reader/OpenReaderHandler;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/reader/OpenReaderHandler;->LOG_TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 56
    sput-boolean v0, Lde/telekom/epub/reader/OpenReaderHandler;->downloadedLcpFile:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 52
    invoke-static {p0, p1, p2}, Lde/telekom/epub/reader/OpenReaderHandler;->downloadDeliverable(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;)V

    return-void
.end method

.method static synthetic access$100(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;)Landroid/content/Intent;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    invoke-static {p0, p1, p2}, Lde/telekom/epub/reader/OpenReaderHandler;->getOpeningIntent2(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method private static addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 335
    sget-object v0, Lde/telekom/epub/reader/OpenReaderHandler;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 336
    :cond_0
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    sput-object v0, Lde/telekom/epub/reader/OpenReaderHandler;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 338
    :cond_1
    sget-object v0, Lde/telekom/epub/reader/OpenReaderHandler;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0, p0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method

.method public static disposeAll()V
    .locals 1

    .line 342
    sget-object v0, Lde/telekom/epub/reader/OpenReaderHandler;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 343
    sget-object v0, Lde/telekom/epub/reader/OpenReaderHandler;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V

    :cond_0
    return-void
.end method

.method private static downloadDeliverable(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 192
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v0

    iget-object v0, v0, Lde/telekom/epub/application/EPubApplication;->deliverableTransferManager:Lde/telekom/epub/business/DeliverableTransferManager;

    const/4 v1, 0x1

    .line 193
    invoke-virtual {v0, p1, v1}, Lde/telekom/epub/business/DeliverableTransferManager;->addDownload(Lde/telekom/epub/business/beans/BeanDeliverable;Z)Lde/telekom/epub/business/TransferHandle;

    move-result-object v0

    .line 195
    invoke-static {p0, v0}, Lde/telekom/epub/ui/utils/TransferUI;->showDialog(Landroid/content/Context;Lde/telekom/epub/business/TransferHandle;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/reader/OpenReaderHandler;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    .line 196
    invoke-virtual {v0}, Lde/telekom/epub/business/TransferHandle;->getSubject()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$331FGgQO44fek8-OlaTjuGSm4BM;->INSTANCE:Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$331FGgQO44fek8-OlaTjuGSm4BM;

    new-instance v2, Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$goHOcxVr7KveffsNWkSiMFlrcEY;

    invoke-direct {v2, p0, p2}, Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$goHOcxVr7KveffsNWkSiMFlrcEY;-><init>(Landroid/content/Context;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;)V

    new-instance v3, Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$L_XYotXaLnNOQhFL7jx4HWjYB_w;

    invoke-direct {v3, p2, p0, p1}, Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$L_XYotXaLnNOQhFL7jx4HWjYB_w;-><init>(Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    invoke-virtual {v0, v1, v2, v3}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p0

    invoke-static {p0}, Lde/telekom/epub/reader/OpenReaderHandler;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method

.method private static getCheckLicenseHandler(Lde/telekom/epub/lcp/LcpErrorHandler;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;)Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;
    .locals 1

    .line 123
    new-instance v0, Lde/telekom/epub/reader/OpenReaderHandler$2;

    invoke-direct {v0, p3, p2, p1, p0}, Lde/telekom/epub/reader/OpenReaderHandler$2;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/content/Context;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;Lde/telekom/epub/lcp/LcpErrorHandler;)V

    return-object v0
.end method

.method public static getOpeningIntent(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/json/JSONException;
        }
    .end annotation

    if-nez p1, :cond_0

    .line 64
    sget-object v0, Lde/telekom/epub/reader/OpenReaderHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Deliverable is null"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 70
    :cond_0
    invoke-static {p1}, Lde/telekom/epub/utils/CrashLogging;->setLastOpenedBookInfo(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 73
    :goto_0
    new-instance v0, Lde/telekom/epub/lcp/LcpErrorHandler;

    new-instance v1, Lde/telekom/epub/reader/OpenReaderHandler$1;

    invoke-direct {v1, p2, p0}, Lde/telekom/epub/reader/OpenReaderHandler$1;-><init>(Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;Landroid/content/Context;)V

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/lcp/LcpErrorHandler;-><init>(Landroid/content/Context;Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;)V

    .line 87
    invoke-virtual {v0, p1}, Lde/telekom/epub/lcp/LcpErrorHandler;->checkForExpireAndNotStarted(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    const-string p2, "Deliverable is not valid."

    .line 88
    invoke-static {p0, p2, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 89
    sget-object p0, Lde/telekom/epub/reader/OpenReaderHandler;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p2}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    invoke-virtual {v0, p1}, Lde/telekom/epub/lcp/LcpErrorHandler;->checkForExpireAndNotStarted(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 91
    invoke-virtual {v0, p1}, Lde/telekom/epub/lcp/LcpErrorHandler;->handleIsExpiredError(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    goto :goto_1

    .line 93
    :cond_1
    invoke-virtual {v0}, Lde/telekom/epub/lcp/LcpErrorHandler;->handleNotStartedYetError()V

    :goto_1
    return-void

    .line 98
    :cond_2
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->needsDownload()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 99
    move-object v1, p0

    check-cast v1, Landroid/app/Activity;

    invoke-static {v1, v2}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnection(Landroid/app/Activity;Z)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$L66dv3qSWb7wIh_SOYdZdV4cKxw;

    invoke-direct {v2, p1, v0, p2, p0}, Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$L66dv3qSWb7wIh_SOYdZdV4cKxw;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/lcp/LcpErrorHandler;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;Landroid/content/Context;)V

    sget-object p0, Lde/telekom/epub/reader/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;->INSTANCE:Lde/telekom/epub/reader/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;

    .line 100
    invoke-virtual {v1, v2, p0}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p0

    .line 113
    invoke-static {p0}, Lde/telekom/epub/reader/OpenReaderHandler;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    goto :goto_2

    .line 114
    :cond_3
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->isLcpContent(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-static {}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->needsLSDCheck()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 115
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->getEpubLcpLicenseContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p2, p0, p1}, Lde/telekom/epub/reader/OpenReaderHandler;->getCheckLicenseHandler(Lde/telekom/epub/lcp/LcpErrorHandler;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;)Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;

    move-result-object p0

    invoke-static {v1, p0}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->checkStatusBeingOk(Ljava/lang/String;Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p0

    sput-object p0, Lde/telekom/epub/reader/OpenReaderHandler;->disposableLcp:Lio/reactivex/rxjava3/disposables/Disposable;

    goto :goto_2

    .line 118
    :cond_4
    invoke-static {p0, p1, p2}, Lde/telekom/epub/reader/OpenReaderHandler;->getOpeningIntent2(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;)Landroid/content/Intent;

    move-result-object p0

    invoke-interface {p2, p0}, Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;->onAcquire(Landroid/content/Intent;)V

    :goto_2
    return-void
.end method

.method private static getOpeningIntent2(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;)Landroid/content/Intent;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p1, :cond_0

    .line 216
    sget-object v0, Lde/telekom/epub/reader/OpenReaderHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Deliverable is null"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    .line 222
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/reader/ReaderActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v1, 0x0

    .line 224
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v2

    .line 227
    sget-boolean v3, Lde/telekom/epub/reader/OpenReaderHandler;->downloadedLcpFile:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    .line 228
    new-instance v1, Lde/telekom/epub/reader/model/DocumentInfo;

    sget-object v2, Lde/telekom/epub/application/Globals$ReaderEngines;->READIUM:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v2, v2, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    sget-object v3, Lde/telekom/epub/reader/model/EncryptionType;->LCP:Lde/telekom/epub/reader/model/EncryptionType;

    invoke-direct {v1, p1, v2, v3}, Lde/telekom/epub/reader/model/DocumentInfo;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;ILde/telekom/epub/reader/model/EncryptionType;)V

    .line 229
    sput-boolean v4, Lde/telekom/epub/reader/OpenReaderHandler;->downloadedLcpFile:Z

    goto :goto_1

    .line 230
    :cond_1
    sget-object v3, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    if-ne v2, v3, :cond_2

    .line 231
    invoke-static {p1}, Lde/telekom/epub/reader/OpenReaderHandler;->handleEpub(Lde/telekom/epub/business/beans/BeanDeliverable;)Lde/telekom/epub/reader/model/DocumentInfo;

    move-result-object v1

    goto :goto_1

    .line 232
    :cond_2
    sget-object v3, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    if-eq v2, v3, :cond_6

    sget-object v3, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    if-ne v2, v3, :cond_3

    goto :goto_0

    .line 234
    :cond_3
    sget-object v3, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    if-ne v2, v3, :cond_4

    .line 235
    new-instance v1, Lde/telekom/epub/reader/model/DocumentInfo;

    sget-object v2, Lde/telekom/epub/application/Globals$ReaderEngines;->READIUM:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v2, v2, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    sget-object v3, Lde/telekom/epub/reader/model/EncryptionType;->LCP:Lde/telekom/epub/reader/model/EncryptionType;

    invoke-direct {v1, p1, v2, v3}, Lde/telekom/epub/reader/model/DocumentInfo;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;ILde/telekom/epub/reader/model/EncryptionType;)V

    goto :goto_1

    .line 236
    :cond_4
    sget-object v3, Lde/telekom/epub/business/types/DocumentType;->acsm:Lde/telekom/epub/business/types/DocumentType;

    if-ne v2, v3, :cond_5

    new-array v2, v4, [Ljava/lang/Object;

    const-string v3, "Opening ACSM not implemented yet"

    .line 237
    invoke-static {v3, v2}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1

    .line 240
    :cond_5
    sget-object p0, Lde/telekom/epub/reader/OpenReaderHandler;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Unknown Document Type"

    invoke-static {p0, p1}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    .line 242
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    .line 233
    :cond_6
    :goto_0
    new-instance v1, Lde/telekom/epub/reader/model/DocumentInfo;

    sget-object v2, Lde/telekom/epub/application/Globals$ReaderEngines;->RMSDK:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v2, v2, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    sget-object v3, Lde/telekom/epub/reader/model/EncryptionType;->UNPROTECTED:Lde/telekom/epub/reader/model/EncryptionType;

    invoke-direct {v1, p1, v2, v3}, Lde/telekom/epub/reader/model/DocumentInfo;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;ILde/telekom/epub/reader/model/EncryptionType;)V

    .line 246
    :goto_1
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentTolinoEncrypted()Z

    move-result v2

    if-eqz v2, :cond_8

    .line 247
    invoke-static {p1}, Lde/telekom/epub/utils/DecryptHelper;->handleTolinoEncryption(Lde/telekom/epub/business/beans/BeanDeliverable;)Lde/telekom/epub/reader/model/Crypto;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 249
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Crypto;->getIv()[B

    move-result-object p0

    invoke-virtual {v1, p0}, Lde/telekom/epub/reader/model/DocumentInfo;->setIv([B)V

    .line 250
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Crypto;->getPw()[B

    move-result-object p0

    invoke-virtual {v1, p0}, Lde/telekom/epub/reader/model/DocumentInfo;->setPassword([B)V

    .line 251
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Crypto;->getCf1()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lde/telekom/epub/reader/model/DocumentInfo;->setCf1(Ljava/lang/String;)V

    .line 252
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Crypto;->getCf2()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lde/telekom/epub/reader/model/DocumentInfo;->setCf2(Ljava/lang/String;)V

    goto :goto_2

    .line 254
    :cond_7
    check-cast p0, Landroid/app/Activity;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTelekomEncryptionDialog(Landroid/app/Activity;Z)Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    move-result-object p0

    .line 255
    invoke-interface {p2, p0}, Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;->onNotifyCustomer(Landroid/app/Dialog;)V

    :cond_8
    :goto_2
    const-string p0, "documentInfo"

    .line 260
    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    if-eqz v1, :cond_9

    .line 262
    invoke-virtual {v1}, Lde/telekom/epub/reader/model/DocumentInfo;->getReaderEngine()I

    move-result p0

    const-string p1, "EXTRA_ENGINE_ID"

    invoke-virtual {v0, p1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    :cond_9
    return-object v0
.end method

.method private static handleAcsm(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;)Lde/telekom/epub/business/beans/BeanDeliverable;
    .locals 0

    .line 278
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0
.end method

.method private static handleEpub(Lde/telekom/epub/business/beans/BeanDeliverable;)Lde/telekom/epub/reader/model/DocumentInfo;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 284
    sget-object v0, Lde/telekom/epub/reader/model/EncryptionType;->UNPROTECTED:Lde/telekom/epub/reader/model/EncryptionType;

    .line 285
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->isLcpContent(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, -0x1

    if-eqz v1, :cond_0

    .line 286
    sget-object v0, Lde/telekom/epub/application/Globals$ReaderEngines;->READIUM:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v2, v0, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    .line 287
    sget-object v0, Lde/telekom/epub/reader/model/EncryptionType;->LCP:Lde/telekom/epub/reader/model/EncryptionType;

    goto :goto_1

    .line 288
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentKoboEncrypted()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 289
    sget-object v0, Lde/telekom/epub/reader/model/EncryptionType;->KOBO_ENCRYPTED:Lde/telekom/epub/reader/model/EncryptionType;

    .line 290
    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_TENG:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v2, v1, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    goto :goto_1

    .line 291
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAdobeDrmStatus()I

    move-result v1

    if-ne v1, v2, :cond_2

    goto :goto_1

    .line 293
    :cond_2
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAdobeDrmStatus()I

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_3

    .line 294
    sget-object v0, Lde/telekom/epub/reader/model/EncryptionType;->ADOBE_DRM:Lde/telekom/epub/reader/model/EncryptionType;

    .line 295
    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->RMSDK:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v2, v1, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    goto :goto_1

    .line 296
    :cond_3
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAdobeDrmStatus()I

    move-result v1

    if-nez v1, :cond_6

    .line 297
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefRenderingEngineSelection()I

    move-result v1

    .line 298
    sget-object v3, Lde/telekom/epub/application/Globals$ReaderEngines;->AUTO:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v3, v3, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    if-ne v1, v3, :cond_5

    .line 299
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getConfigRenderingEngine()I

    move-result v1

    if-ne v1, v2, :cond_4

    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->RMSDK:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v1, v1, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    goto :goto_0

    :cond_4
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getConfigRenderingEngine()I

    move-result v1

    :cond_5
    :goto_0
    move v2, v1

    .line 304
    :cond_6
    :goto_1
    new-instance v1, Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-direct {v1, p0, v2, v0}, Lde/telekom/epub/reader/model/DocumentInfo;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;ILde/telekom/epub/reader/model/EncryptionType;)V

    return-object v1
.end method

.method static synthetic lambda$downloadDeliverable$1(Lde/telekom/epub/business/DeliverableTransferProgress;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    return-void
.end method

.method static synthetic lambda$downloadDeliverable$2(Landroid/content/Context;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 198
    invoke-static {p0, p1, p2}, Lde/telekom/epub/reader/OpenReaderHandler;->showDownloadFailedDialog(Landroid/content/Context;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic lambda$downloadDeliverable$3(Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 200
    invoke-static {p1, p2, p0}, Lde/telekom/epub/reader/OpenReaderHandler;->getOpeningIntent2(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;)Landroid/content/Intent;

    move-result-object p1

    invoke-interface {p0, p1}, Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;->onAcquire(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic lambda$getOpeningIntent$0(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/lcp/LcpErrorHandler;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;Landroid/content/Context;Ljava/lang/Boolean;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 102
    :try_start_0
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isInCloud()Z

    move-result p4

    if-nez p4, :cond_0

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->isLcplFile(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p4

    if-eqz p4, :cond_0

    .line 103
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->getLcplLicenseContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-static {p1, p2, p3, p0}, Lde/telekom/epub/reader/OpenReaderHandler;->getCheckLicenseHandler(Lde/telekom/epub/lcp/LcpErrorHandler;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;)Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;

    move-result-object p0

    invoke-static {p4, p0}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->checkStatusBeingOk(Ljava/lang/String;Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p0

    sput-object p0, Lde/telekom/epub/reader/OpenReaderHandler;->disposableLcp:Lio/reactivex/rxjava3/disposables/Disposable;

    goto :goto_0

    .line 105
    :cond_0
    invoke-static {p3, p0, p2}, Lde/telekom/epub/reader/OpenReaderHandler;->downloadDeliverable(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 109
    invoke-static {p0}, Ltimber/log/Timber;->d(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public static onCloseBook(Lde/telekom/epub/reader/model/DocumentInfo;J)V
    .locals 2

    .line 318
    invoke-virtual {p0}, Lde/telekom/epub/reader/model/DocumentInfo;->getCurrentDisplayedPageNumber()I

    move-result v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_1

    invoke-virtual {p0}, Lde/telekom/epub/reader/model/DocumentInfo;->getPageCount()I

    move-result v0

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 322
    :cond_0
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Lde/telekom/epub/persistence/db/DbHelper;->updateDeliverable(Lde/telekom/epub/reader/model/DocumentInfo;J)V

    .line 323
    invoke-static {}, Lde/telekom/epub/reader/OpenReaderHandler;->disposeAll()V

    return-void

    .line 319
    :cond_1
    :goto_0
    sget-object p0, Lde/telekom/epub/reader/OpenReaderHandler;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Got invalid information from reader activity while closing book."

    invoke-static {p0, p1}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static showDownloadFailedDialog(Landroid/content/Context;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;Ljava/lang/Throwable;)V
    .locals 2

    .line 206
    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lde/telekom/epub/reader/OpenReaderHandler$3;

    invoke-direct {v1, p2, p0, p1}, Lde/telekom/epub/reader/OpenReaderHandler$3;-><init>(Ljava/lang/Throwable;Landroid/content/Context;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
