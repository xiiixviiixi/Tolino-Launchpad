.class public Lde/telekom/epub/application/EPubApplication;
.super Landroidx/multidex/MultiDexApplication;
.source "EPubApplication.java"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/application/EPubApplication$OnLowMemListener;,
        Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;
    }
.end annotation


# static fields
.field private static final ACTION_MTP_STORAGE_ADD:Ljava/lang/String; = "android.intent.action.mtp_storage_add"

.field private static final ACTION_SLEEP_MODE_START_TAG:Ljava/lang/String; = "ACTION_SLEEP_MODE_START"

.field public static final HTTPD_PORT:I = 0x1f91

.field public static activateUmsConnectedEventWhenInitReady:Z = false

.field private static bookFileTracker:Lde/telekom/epub/business/BookFileTracker; = null

.field private static ePubApplication:Lde/telekom/epub/application/EPubApplication; = null

.field private static httpServer:Lfi/iki/elonen/NanoHTTPD; = null

.field public static isAppCompletelyInitialized:Z = false

.field public static volatile isGoingToSleep:Z = false

.field public static volatile isReadyToPull:Z = false

.field private static mediaFileTracker:Lde/telekom/epub/business/MediaFileTracker;

.field private static postImportActionHandler:Lde/telekom/epub/business/PostImportActionHandler;


# instance fields
.field private applicationReceiver:Landroid/content/BroadcastReceiver;

.field public autoSyncManager:Lde/telekom/epub/business/AutoSyncManager;

.field public autoSyncNotificator:Lde/telekom/epub/business/AutoSyncNotificator;

.field public deliverableTransferManager:Lde/telekom/epub/business/DeliverableTransferManager;

.field private eventBus:Lde/telekom/epub/utils/RxBus;

.field private isApplicationReceiverRegistered:Z

.field public mCurrentActivity:Lde/telekom/epub/ui/activities/BaseActivity;

.field private mtpDialog:Landroid/app/Dialog;

.field private mtpEnabled:Z

.field private onLowMemListener:Lde/telekom/epub/application/EPubApplication$OnLowMemListener;

.field private storageStateManager:Lde/telekom/epub/utils/storage/StorageStateManager;

.field public transferManager:Lde/telekom/epub/business/HttpTransferManager;

.field private uncaughtExceptionHandler:Ljava/lang/Thread$UncaughtExceptionHandler;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 97
    invoke-direct {p0}, Landroidx/multidex/MultiDexApplication;-><init>()V

    const/4 v0, 0x0

    .line 111
    iput-boolean v0, p0, Lde/telekom/epub/application/EPubApplication;->isApplicationReceiverRegistered:Z

    const/4 v0, 0x0

    .line 117
    iput-object v0, p0, Lde/telekom/epub/application/EPubApplication;->mCurrentActivity:Lde/telekom/epub/ui/activities/BaseActivity;

    .line 134
    new-instance v1, Lde/telekom/epub/business/HttpTransferManager;

    invoke-direct {v1}, Lde/telekom/epub/business/HttpTransferManager;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/application/EPubApplication;->transferManager:Lde/telekom/epub/business/HttpTransferManager;

    .line 135
    new-instance v2, Lde/telekom/epub/business/DeliverableTransferManager;

    invoke-direct {v2, v1}, Lde/telekom/epub/business/DeliverableTransferManager;-><init>(Lde/telekom/epub/business/HttpTransferManager;)V

    iput-object v2, p0, Lde/telekom/epub/application/EPubApplication;->deliverableTransferManager:Lde/telekom/epub/business/DeliverableTransferManager;

    .line 136
    iput-object v0, p0, Lde/telekom/epub/application/EPubApplication;->autoSyncManager:Lde/telekom/epub/business/AutoSyncManager;

    .line 137
    iput-object v0, p0, Lde/telekom/epub/application/EPubApplication;->autoSyncNotificator:Lde/telekom/epub/business/AutoSyncNotificator;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/application/EPubApplication;Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 97
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/application/EPubApplication;->receiverMTP(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/application/EPubApplication;Landroid/content/Intent;)V
    .locals 0

    .line 97
    invoke-direct {p0, p1}, Lde/telekom/epub/application/EPubApplication;->receiverSDCardRefresh(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/application/EPubApplication;)V
    .locals 0

    .line 97
    invoke-direct {p0}, Lde/telekom/epub/application/EPubApplication;->registerApplicationReceiver()V

    return-void
.end method

.method private catchRxErrors()V
    .locals 1

    .line 633
    sget-object v0, Lde/telekom/epub/application/-$$Lambda$EPubApplication$g5ngfe7ZZ0Hh0vDJ2RS43Dn-ODg;->INSTANCE:Lde/telekom/epub/application/-$$Lambda$EPubApplication$g5ngfe7ZZ0Hh0vDJ2RS43Dn-ODg;

    invoke-static {v0}, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->setErrorHandler(Lio/reactivex/rxjava3/functions/Consumer;)V

    return-void
.end method

.method private createMtpDialog(Landroid/app/Activity;)Landroid/app/Dialog;
    .locals 12

    const v0, 0x7f0e03ab

    .line 410
    invoke-virtual {p1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v7, Lde/telekom/epub/application/-$$Lambda$EPubApplication$liAhEzd-Xo2zuOhVecz8Yn0mcUs;->INSTANCE:Lde/telekom/epub/application/-$$Lambda$EPubApplication$liAhEzd-Xo2zuOhVecz8Yn0mcUs;

    sget-object v10, Lde/telekom/epub/application/-$$Lambda$EPubApplication$i5xWF3_4aanhYPegJ_xHtNpkryg;->INSTANCE:Lde/telekom/epub/application/-$$Lambda$EPubApplication$i5xWF3_4aanhYPegJ_xHtNpkryg;

    new-instance v11, Landroid/text/SpannableString;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const v1, 0x7f0e03a8

    .line 412
    invoke-virtual {p1, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v1, 0x7f0e03a9

    .line 413
    invoke-virtual {p1, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v11, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    move-object v1, p1

    .line 409
    invoke-static/range {v1 .. v11}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;Landroid/text/SpannableString;)Landroid/app/Dialog;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    const v1, 0x7f0e0604

    .line 414
    invoke-virtual {p1, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lde/telekom/epub/application/-$$Lambda$EPubApplication$zqbHYVGG203h2jgeKNj0hno3brw;->INSTANCE:Lde/telekom/epub/application/-$$Lambda$EPubApplication$zqbHYVGG203h2jgeKNj0hno3brw;

    invoke-virtual {v0, p1, v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->showCheckboxArea(Ljava/lang/String;Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-object v0
.end method

.method public static getInstance()Lde/telekom/epub/application/EPubApplication;
    .locals 1

    .line 150
    sget-object v0, Lde/telekom/epub/application/EPubApplication;->ePubApplication:Lde/telekom/epub/application/EPubApplication;

    return-object v0
.end method

.method public static hackkWebView()V
    .locals 9

    const-string v0, "sProviderInstance"

    .line 839
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-string v1, "android.webkit.WebViewFactory"

    .line 843
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 844
    invoke-virtual {v1, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x1

    .line 845
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const/4 v4, 0x0

    .line 846
    invoke-virtual {v2, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_1

    return-void

    :cond_1
    const-string v5, "getProviderClass"

    const/4 v6, 0x0

    new-array v7, v6, [Ljava/lang/Class;

    .line 851
    invoke-virtual {v1, v5, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 852
    invoke-virtual {v5, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v7, v6, [Ljava/lang/Object;

    .line 853
    invoke-virtual {v5, v1, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Class;

    const-string v5, "android.webkit.WebViewDelegate"

    .line 854
    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const-string v7, "create"

    new-array v8, v3, [Ljava/lang/Class;

    aput-object v5, v8, v6

    .line 856
    invoke-virtual {v1, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v7, v6, [Ljava/lang/Class;

    .line 857
    invoke-virtual {v5, v7}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v5

    .line 858
    invoke-virtual {v5, v3}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    new-array v3, v3, [Ljava/lang/Object;

    new-array v7, v6, [Ljava/lang/Object;

    .line 859
    invoke-virtual {v5, v7}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    aput-object v5, v3, v6

    invoke-virtual {v1, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 860
    invoke-virtual {v2, v0, v1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v0, "b300SecurityHack -> Hook done!"

    new-array v1, v6, [Ljava/lang/Object;

    .line 861
    invoke-static {v0, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 863
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static initDebugTools()V
    .locals 1

    .line 609
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->initTimberLogging()V

    .line 610
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/application/EPubApplication;->initStethoDebugger(Landroid/content/Context;)V

    return-void
.end method

.method private static initStethoDebugger(Landroid/content/Context;)V
    .locals 0

    return-void
.end method

.method private static initTimberLogging()V
    .locals 1

    .line 614
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    .line 615
    new-instance v0, Ltimber/log/Timber$DebugTree;

    invoke-direct {v0}, Ltimber/log/Timber$DebugTree;-><init>()V

    invoke-static {v0}, Ltimber/log/Timber;->plant(Ltimber/log/Timber$Tree;)V

    goto :goto_0

    .line 618
    :cond_0
    new-instance v0, Lde/telekom/epub/application/exception/LogUtils$ReleaseTree;

    invoke-direct {v0}, Lde/telekom/epub/application/exception/LogUtils$ReleaseTree;-><init>()V

    invoke-static {v0}, Ltimber/log/Timber;->plant(Ltimber/log/Timber$Tree;)V

    :goto_0
    return-void
.end method

.method public static isRCActive()Z
    .locals 1

    .line 830
    sget-object v0, Lde/telekom/epub/application/EPubApplication;->httpServer:Lfi/iki/elonen/NanoHTTPD;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lfi/iki/elonen/NanoHTTPD;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic lambda$catchRxErrors$3(Ljava/lang/Throwable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "#################### Undeliverable exception received ####################"

    .line 634
    invoke-static {p0, v1, v0}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 635
    instance-of v0, p0, Lio/reactivex/rxjava3/exceptions/UndeliverableException;

    if-eqz v0, :cond_0

    .line 636
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    .line 638
    :cond_0
    instance-of v0, p0, Ljava/io/IOException;

    if-nez v0, :cond_6

    instance-of v0, p0, Ljava/net/SocketException;

    if-eqz v0, :cond_1

    goto :goto_1

    .line 642
    :cond_1
    instance-of v0, p0, Ljava/lang/InterruptedException;

    if-eqz v0, :cond_2

    return-void

    .line 646
    :cond_2
    instance-of v0, p0, Ljava/lang/NullPointerException;

    if-nez v0, :cond_5

    instance-of v0, p0, Ljava/lang/IllegalArgumentException;

    if-eqz v0, :cond_3

    goto :goto_0

    .line 652
    :cond_3
    instance-of v0, p0, Ljava/lang/IllegalStateException;

    if-eqz v0, :cond_4

    .line 654
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    .line 655
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-interface {v0, v1, p0}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    :cond_4
    return-void

    .line 648
    :cond_5
    :goto_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    .line 649
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-interface {v0, v1, p0}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    :cond_6
    :goto_1
    return-void
.end method

.method static synthetic lambda$createMtpDialog$0(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 411
    invoke-interface {p0}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method static synthetic lambda$createMtpDialog$1(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 412
    invoke-interface {p0}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method static synthetic lambda$createMtpDialog$2(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 415
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p0

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefMtpInfo(Z)V

    return-void
.end method

.method private receiverMTP(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 8

    .line 376
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.mtp_storage_add"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    invoke-static {p1}, Lde/telekom/epub/ui/utils/UsbUtils;->isConnected(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 377
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefFirstTimeUsage()Z

    move-result p1

    if-nez p1, :cond_6

    .line 378
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefMtpInfo()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 379
    iget-object p1, p0, Lde/telekom/epub/application/EPubApplication;->mtpDialog:Landroid/app/Dialog;

    if-nez p1, :cond_0

    .line 380
    iget-object p1, p0, Lde/telekom/epub/application/EPubApplication;->mCurrentActivity:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-direct {p0, p1}, Lde/telekom/epub/application/EPubApplication;->createMtpDialog(Landroid/app/Activity;)Landroid/app/Dialog;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/application/EPubApplication;->mtpDialog:Landroid/app/Dialog;

    .line 382
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/application/EPubApplication;->mtpDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    move-result p1

    if-nez p1, :cond_1

    .line 383
    iget-object p1, p0, Lde/telekom/epub/application/EPubApplication;->mtpDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    :cond_1
    const v2, 0x7f0700fd

    const p1, 0x7f0e03a8

    .line 386
    invoke-virtual {p0, p1}, Lde/telekom/epub/application/EPubApplication;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 387
    invoke-virtual {p0}, Lde/telekom/epub/application/EPubApplication;->getCurrentActivity()Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v6

    const/4 v7, 0x1

    const-string v4, ""

    const-string v5, ""

    .line 386
    invoke-static/range {v2 .. v7}, Lde/telekom/epub/utils/StatusNotificationHelper;->statusNotify(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;I)Landroid/app/Notification;

    .line 388
    iput-boolean v1, p0, Lde/telekom/epub/application/EPubApplication;->mtpEnabled:Z

    .line 389
    invoke-virtual {p0}, Lde/telekom/epub/application/EPubApplication;->bus()Lde/telekom/epub/utils/RxBus;

    move-result-object p1

    new-instance p2, Lde/telekom/epub/utils/RxBus$MtpConnected;

    invoke-direct {p2}, Lde/telekom/epub/utils/RxBus$MtpConnected;-><init>()V

    invoke-virtual {p1, p2}, Lde/telekom/epub/utils/RxBus;->send(Ljava/lang/Object;)V

    goto :goto_1

    .line 391
    :cond_2
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p1, "plugged"

    const/4 v0, 0x0

    .line 392
    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const/4 p2, 0x2

    if-eq p1, p2, :cond_3

    if-eq p1, v1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_6

    .line 395
    iget-boolean p1, p0, Lde/telekom/epub/application/EPubApplication;->mtpEnabled:Z

    if-eqz p1, :cond_6

    .line 396
    iget-object p1, p0, Lde/telekom/epub/application/EPubApplication;->mtpDialog:Landroid/app/Dialog;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 397
    iget-object p1, p0, Lde/telekom/epub/application/EPubApplication;->mtpDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 399
    :cond_4
    iget-object p1, p0, Lde/telekom/epub/application/EPubApplication;->mtpDialog:Landroid/app/Dialog;

    if-eqz p1, :cond_5

    const/4 p1, 0x0

    .line 400
    iput-object p1, p0, Lde/telekom/epub/application/EPubApplication;->mtpDialog:Landroid/app/Dialog;

    .line 402
    :cond_5
    iput-boolean v0, p0, Lde/telekom/epub/application/EPubApplication;->mtpEnabled:Z

    .line 403
    invoke-virtual {p0}, Lde/telekom/epub/application/EPubApplication;->bus()Lde/telekom/epub/utils/RxBus;

    move-result-object p1

    new-instance p2, Lde/telekom/epub/utils/RxBus$UsbDisconnected;

    invoke-direct {p2}, Lde/telekom/epub/utils/RxBus$UsbDisconnected;-><init>()V

    invoke-virtual {p1, p2}, Lde/telekom/epub/utils/RxBus;->send(Ljava/lang/Object;)V

    :cond_6
    :goto_1
    return-void
.end method

.method private receiverSDCardRefresh(Landroid/content/Intent;)V
    .locals 10

    .line 420
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v0

    const/16 v1, 0x15

    if-eq v0, v1, :cond_0

    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v0

    const/16 v1, 0x17

    if-ne v0, v1, :cond_1

    :cond_0
    const/4 v0, -0x1

    const-string/jumbo v1, "status"

    .line 421
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const/4 v0, 0x5

    if-ne p1, v0, :cond_1

    const/4 p1, 0x0

    new-array v0, p1, [Ljava/lang/Object;

    const-string v1, "receiverSDCardRefresh BATTERY_STATUS_FULL"

    .line 423
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v0, "power"

    .line 424
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/EPubApplication;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    if-eqz v0, :cond_1

    .line 425
    invoke-virtual {v0}, Landroid/os/PowerManager;->isScreenOn()Z

    move-result v1

    if-nez v1, :cond_1

    .line 426
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 427
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v3

    .line 428
    invoke-virtual {v3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getLastOTAMillis()J

    move-result-wide v4

    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/Object;

    .line 430
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    aput-object v7, v6, p1

    const/4 p1, 0x1

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    aput-object v7, v6, p1

    const/4 p1, 0x2

    const-wide v7, 0x3abd89600L

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    aput-object v9, v6, p1

    const-string p1, "receiverSDCardRefresh %d - %d >= %d ?"

    invoke-static {p1, v6}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    sub-long/2addr v1, v4

    cmp-long p1, v1, v7

    if-ltz p1, :cond_1

    .line 433
    new-instance p1, Ljava/lang/Thread;

    new-instance v1, Lde/telekom/epub/application/EPubApplication$1;

    invoke-direct {v1, p0, v3, v0}, Lde/telekom/epub/application/EPubApplication$1;-><init>(Lde/telekom/epub/application/EPubApplication;Lde/telekom/epub/application/ApplicationPreferencesManager;Landroid/os/PowerManager;)V

    invoke-direct {p1, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 445
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    :cond_1
    return-void
.end method

.method private registerApplicationReceiver()V
    .locals 2

    .line 453
    iget-object v0, p0, Lde/telekom/epub/application/EPubApplication;->applicationReceiver:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_0

    .line 454
    new-instance v0, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;-><init>(Lde/telekom/epub/application/EPubApplication;Lde/telekom/epub/application/EPubApplication$1;)V

    iput-object v0, p0, Lde/telekom/epub/application/EPubApplication;->applicationReceiver:Landroid/content/BroadcastReceiver;

    .line 456
    :cond_0
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.TIME_TICK"

    .line 457
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.TIME_SET"

    .line 458
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.TIMEZONE_CHANGED"

    .line 459
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.SCREEN_OFF"

    .line 460
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.SCREEN_ON"

    .line 461
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "ACTION_SLEEP_MODE_START"

    .line 462
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.net.wifi.supplicant.CONNECTION_CHANGE"

    .line 463
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    .line 464
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.EINK_APPLICATION_REFRESH"

    .line 465
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.SCREENSHOT"

    .line 466
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.POWER_MENU_OPENED"

    .line 467
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.mtp_storage_add"

    .line 468
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    .line 469
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 470
    iget-object v1, p0, Lde/telekom/epub/application/EPubApplication;->applicationReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/application/EPubApplication;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const/4 v0, 0x1

    .line 471
    iput-boolean v0, p0, Lde/telekom/epub/application/EPubApplication;->isApplicationReceiverRegistered:Z

    return-void
.end method

.method private restoreLastFlightModeState()V
    .locals 1

    .line 662
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsWifiActive()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 663
    invoke-static {v0, p0}, Lde/telekom/epub/utils/Utils;->switchFlightMode(ZLandroid/content/Context;)V

    return-void
.end method

.method private setAppVersionCodeForFirstUsageOfDevice()V
    .locals 3

    .line 715
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationVersionCode()I

    move-result v0

    .line 716
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    .line 717
    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefEPubApplicationVersionCodeStore()I

    move-result v2

    if-nez v2, :cond_0

    .line 719
    invoke-virtual {v1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefEPubApplicationVersionCodeStore(I)V

    :cond_0
    return-void
.end method

.method public static startRC()V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string/jumbo v1, "startRC()"

    .line 763
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 764
    sget-object v0, Lde/telekom/epub/application/EPubApplication;->httpServer:Lfi/iki/elonen/NanoHTTPD;

    if-nez v0, :cond_0

    new-instance v0, Lde/telekom/epub/application/EPubApplication$3;

    const/16 v1, 0x1f91

    invoke-direct {v0, v1}, Lde/telekom/epub/application/EPubApplication$3;-><init>(I)V

    sput-object v0, Lde/telekom/epub/application/EPubApplication;->httpServer:Lfi/iki/elonen/NanoHTTPD;

    .line 818
    :cond_0
    :try_start_0
    sget-object v0, Lde/telekom/epub/application/EPubApplication;->httpServer:Lfi/iki/elonen/NanoHTTPD;

    invoke-virtual {v0}, Lfi/iki/elonen/NanoHTTPD;->start()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 820
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static stopRC()V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 825
    sget-object v1, Lde/telekom/epub/application/EPubApplication;->httpServer:Lfi/iki/elonen/NanoHTTPD;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string/jumbo v1, "stopRC() httpServer=%s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 826
    sget-object v0, Lde/telekom/epub/application/EPubApplication;->httpServer:Lfi/iki/elonen/NanoHTTPD;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lfi/iki/elonen/NanoHTTPD;->stop()V

    :cond_0
    return-void
.end method


# virtual methods
.method public bus()Lde/telekom/epub/utils/RxBus;
    .locals 1

    .line 834
    iget-object v0, p0, Lde/telekom/epub/application/EPubApplication;->eventBus:Lde/telekom/epub/utils/RxBus;

    return-object v0
.end method

.method public getBookFileTracker()Lde/telekom/epub/business/BookFileTracker;
    .locals 1

    .line 869
    sget-object v0, Lde/telekom/epub/application/EPubApplication;->bookFileTracker:Lde/telekom/epub/business/BookFileTracker;

    return-object v0
.end method

.method public getCurrentActivity()Lde/telekom/epub/ui/activities/BaseActivity;
    .locals 1

    .line 141
    iget-object v0, p0, Lde/telekom/epub/application/EPubApplication;->mCurrentActivity:Lde/telekom/epub/ui/activities/BaseActivity;

    return-object v0
.end method

.method public final onCreate()V
    .locals 5

    .line 492
    invoke-super {p0}, Landroidx/multidex/MultiDexApplication;->onCreate()V

    .line 502
    sput-object p0, Lde/telekom/epub/application/EPubApplication;->ePubApplication:Lde/telekom/epub/application/EPubApplication;

    .line 503
    invoke-virtual {p0}, Lde/telekom/epub/application/EPubApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/utils/storage/StorageStateManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/utils/storage/StorageStateManager;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/application/EPubApplication;->storageStateManager:Lde/telekom/epub/utils/storage/StorageStateManager;

    .line 504
    invoke-virtual {v0}, Lde/telekom/epub/utils/storage/StorageStateManager;->registerReceiver()V

    const/4 v0, 0x0

    .line 506
    sput-boolean v0, Lde/telekom/epub/application/EPubApplication;->isAppCompletelyInitialized:Z

    .line 507
    invoke-static {p0}, Lde/telekom/epub/application/Globals;->setApplicationContext(Landroid/content/Context;)V

    .line 508
    sput v0, Lde/telekom/epub/application/Globals;->handleUpdateRetryCounter:I

    .line 509
    invoke-direct {p0}, Lde/telekom/epub/application/EPubApplication;->setAppVersionCodeForFirstUsageOfDevice()V

    .line 511
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/application/EPubApplication;->uncaughtExceptionHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 513
    invoke-static {p0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 516
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    .line 517
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->initDebugTools()V

    .line 518
    invoke-virtual {p0}, Lde/telekom/epub/application/EPubApplication;->setStatusBarTitle()V

    .line 521
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isMagnModeEnabled()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 522
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v3, "android.intent.action.DOCK_EVENT"

    .line 523
    invoke-virtual {v1, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v3, "android.intent.extra.DOCK_STATE"

    .line 524
    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/high16 v3, 0x10000000

    .line 525
    invoke-virtual {v1, v3}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 526
    invoke-virtual {p0, v1}, Lde/telekom/epub/application/EPubApplication;->sendBroadcast(Landroid/content/Intent;)V

    .line 530
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->evaluateHardwareConfigProperties()V

    new-array v1, v0, [Ljava/lang/Object;

    const-string v3, "=============== EPub Application is starting =========================="

    .line 532
    invoke-static {v3, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 534
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsBatteryLogEnabled()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBatteryLogEnabledByCustomer()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 535
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBatteryLogEnabledByCustomer(Z)V

    .line 536
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsBatteryLogEnabled(Z)V

    .line 539
    :cond_1
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    .line 542
    :try_start_0
    invoke-virtual {v1}, Lde/telekom/epub/persistence/db/DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    .line 543
    invoke-virtual {v1}, Lde/telekom/epub/persistence/db/DbHelper;->close()V

    .line 545
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 547
    invoke-static {v1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 551
    :goto_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsServerTimeRequested(Z)V

    .line 552
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    const-wide/16 v3, 0x0

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefLastServerTimeRequested(J)V

    .line 554
    invoke-static {}, Lde/telekom/epub/application/EpubApplicationInitializer;->getInstance()Lde/telekom/epub/application/EpubApplicationInitializer;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/application/EPubApplication$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/application/EPubApplication$2;-><init>(Lde/telekom/epub/application/EPubApplication;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/EpubApplicationInitializer;->addListener(Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;)V

    .line 562
    invoke-static {}, Lde/telekom/epub/application/EpubApplicationInitializer;->getInstance()Lde/telekom/epub/application/EpubApplicationInitializer;

    move-result-object v0

    invoke-virtual {v0, p0}, Lde/telekom/epub/application/EpubApplicationInitializer;->initAsync(Landroid/content/Context;)V

    .line 564
    invoke-direct {p0}, Lde/telekom/epub/application/EPubApplication;->restoreLastFlightModeState()V

    const-string v0, "/system/fonts/tolino-iconfont.otf"

    const-string v1, "/system/fonts/TolinoIllustrations-Regular.otf"

    .line 567
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/utils/IconFontUtils;->init([Ljava/lang/String;)V

    .line 574
    invoke-static {v2}, Lde/telekom/epub/application/Globals;->isHotelMode(Z)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 576
    new-instance v0, Ljava/io/File;

    const-string v1, "/sdcard/DCIM/branding.png"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 577
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    const/4 v2, 0x2

    .line 578
    invoke-virtual {v0, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefSleepScreenSetting(I)V

    .line 579
    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefSleepScreenSettingCustomPicPath(Ljava/lang/String;)V

    .line 582
    :cond_2
    invoke-virtual {p0}, Lde/telekom/epub/application/EPubApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->onSleepScreenChanged(Landroid/content/Context;)V

    .line 583
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v0

    const/16 v1, 0x9

    if-ne v0, v1, :cond_3

    .line 584
    invoke-virtual {p0}, Lde/telekom/epub/application/EPubApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->setSleepScreenBlankTiming(Landroid/content/Context;)V

    .line 588
    :cond_3
    new-instance v0, Lde/telekom/epub/utils/RxBus;

    invoke-direct {v0}, Lde/telekom/epub/utils/RxBus;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/application/EPubApplication;->eventBus:Lde/telekom/epub/utils/RxBus;

    .line 591
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 592
    new-instance v0, Lde/telekom/epub/business/BookFileTracker;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/BookFileTracker;-><init>(Lde/telekom/epub/application/EPubApplication;)V

    sput-object v0, Lde/telekom/epub/application/EPubApplication;->bookFileTracker:Lde/telekom/epub/business/BookFileTracker;

    .line 593
    invoke-virtual {v0}, Lde/telekom/epub/business/BookFileTracker;->start()V

    .line 594
    new-instance v0, Lde/telekom/epub/business/PostImportActionHandler;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/PostImportActionHandler;-><init>(Lde/telekom/epub/application/EPubApplication;)V

    sput-object v0, Lde/telekom/epub/application/EPubApplication;->postImportActionHandler:Lde/telekom/epub/business/PostImportActionHandler;

    .line 596
    new-instance v0, Lde/telekom/epub/business/MediaFileTracker;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/MediaFileTracker;-><init>(Lde/telekom/epub/application/EPubApplication;)V

    sput-object v0, Lde/telekom/epub/application/EPubApplication;->mediaFileTracker:Lde/telekom/epub/business/MediaFileTracker;

    .line 599
    :cond_4
    new-instance v0, Lde/telekom/epub/business/AutoSyncManager;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/AutoSyncManager;-><init>(Lde/telekom/epub/application/EPubApplication;)V

    iput-object v0, p0, Lde/telekom/epub/application/EPubApplication;->autoSyncManager:Lde/telekom/epub/business/AutoSyncManager;

    .line 600
    new-instance v0, Lde/telekom/epub/business/AutoSyncNotificator;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/AutoSyncNotificator;-><init>(Lde/telekom/epub/application/EPubApplication;)V

    iput-object v0, p0, Lde/telekom/epub/application/EPubApplication;->autoSyncNotificator:Lde/telekom/epub/business/AutoSyncNotificator;

    .line 602
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->hackkWebView()V

    .line 603
    invoke-direct {p0}, Lde/telekom/epub/application/EPubApplication;->catchRxErrors()V

    .line 604
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 605
    invoke-virtual {p0}, Lde/telekom/epub/application/EPubApplication;->getCurrentActivity()Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/debug/BatteryLogger;->getRegisterScreenOnOffReceiver(Landroid/app/Activity;)Landroid/content/BroadcastReceiver;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/application/EPubApplication;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method public onLowMemory()V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "===============WARNING: LOW MEMORY=========================="

    .line 684
    invoke-static {v1, v0}, Ltimber/log/Timber;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 685
    iget-object v0, p0, Lde/telekom/epub/application/EPubApplication;->onLowMemListener:Lde/telekom/epub/application/EPubApplication$OnLowMemListener;

    if-eqz v0, :cond_0

    .line 686
    invoke-interface {v0}, Lde/telekom/epub/application/EPubApplication$OnLowMemListener;->onLowMem()V

    .line 688
    :cond_0
    invoke-super {p0}, Landroidx/multidex/MultiDexApplication;->onLowMemory()V

    .line 689
    invoke-static {}, Lde/telekom/epub/provider/cache/BitmapCache;->getInstance()Lde/telekom/epub/provider/cache/BitmapCache;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/provider/cache/BitmapCache;->clear()V

    .line 690
    invoke-static {}, Ljava/lang/System;->gc()V

    return-void
.end method

.method public final onTerminate()V
    .locals 3

    .line 699
    iget-object v0, p0, Lde/telekom/epub/application/EPubApplication;->storageStateManager:Lde/telekom/epub/utils/storage/StorageStateManager;

    invoke-virtual {v0}, Lde/telekom/epub/utils/storage/StorageStateManager;->unregisterReceiver()V

    .line 700
    iget-object v0, p0, Lde/telekom/epub/application/EPubApplication;->applicationReceiver:Landroid/content/BroadcastReceiver;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-boolean v2, p0, Lde/telekom/epub/application/EPubApplication;->isApplicationReceiverRegistered:Z

    if-eqz v2, :cond_0

    .line 701
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/EPubApplication;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 702
    iput-boolean v1, p0, Lde/telekom/epub/application/EPubApplication;->isApplicationReceiverRegistered:Z

    :cond_0
    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "=============== EPub Application is terminating ======================="

    .line 704
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 705
    invoke-super {p0}, Landroidx/multidex/MultiDexApplication;->onTerminate()V

    return-void
.end method

.method public setCurrentActivity(Lde/telekom/epub/ui/activities/BaseActivity;)V
    .locals 0

    .line 145
    iput-object p1, p0, Lde/telekom/epub/application/EPubApplication;->mCurrentActivity:Lde/telekom/epub/ui/activities/BaseActivity;

    .line 146
    invoke-static {p1}, Lde/telekom/epub/debug/BatteryLogger;->write(Landroid/app/Activity;)V

    return-void
.end method

.method public setOnLowMemListener(Lde/telekom/epub/application/EPubApplication$OnLowMemListener;)V
    .locals 0

    .line 673
    iput-object p1, p0, Lde/telekom/epub/application/EPubApplication;->onLowMemListener:Lde/telekom/epub/application/EPubApplication$OnLowMemListener;

    return-void
.end method

.method public setStatusBarTitle()V
    .locals 3

    .line 725
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f0e00c7

    .line 726
    invoke-virtual {p0, v1}, Lde/telekom/epub/application/EPubApplication;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "${PRODUCT_NAME}"

    .line 727
    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 728
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/EPubApplication;->setStatusBarTitle(Ljava/lang/String;)V

    return-void
.end method

.method public setStatusBarTitle(Ljava/lang/String;)V
    .locals 2

    .line 733
    new-instance v0, Landroid/content/Intent;

    const-string v1, "de.telekom.epub.StatusbarTitleChange"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string/jumbo v1, "text"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 734
    invoke-virtual {p0, p1}, Lde/telekom/epub/application/EPubApplication;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 3

    .line 745
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    .line 746
    invoke-static {p2}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_CRASH"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/utils/CrashLogging;->LAST_CRASH:Ljava/io/File;

    sget-object v2, Lde/telekom/epub/utils/CrashLogging;->SECOND_LAST_CRASH:Ljava/io/File;

    invoke-static {v0, p2, v1, v2}, Lde/telekom/epub/utils/CrashLogging;->dumpStackToFile(Ljava/lang/String;Ljava/lang/Throwable;Ljava/io/File;Ljava/io/File;)V

    .line 749
    :try_start_0
    invoke-static {}, Lde/telekom/epub/debug/EnvironmentConstants;->isADebugEnv()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 750
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "_heapDump.hprof"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Debug;->dumpHprofData(Ljava/lang/String;)V

    goto :goto_0

    .line 752
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/prod_heapDump.hprof"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Debug;->dumpHprofData(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 755
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 759
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/application/EPubApplication;->uncaughtExceptionHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    return-void
.end method
