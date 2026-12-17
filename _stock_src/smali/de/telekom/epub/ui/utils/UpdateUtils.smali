.class public Lde/telekom/epub/ui/utils/UpdateUtils;
.super Ljava/lang/Object;
.source "UpdateUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;,
        Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 282
    const-class v0, Lde/telekom/epub/ui/utils/UpdateUtils;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/utils/UpdateUtils;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 42
    sget-object v0, Lde/telekom/epub/ui/utils/UpdateUtils;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method public static checkForUpdate(Lde/telekom/epub/ui/activities/BaseActivity;ZZZ)V
    .locals 2

    if-nez p1, :cond_0

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 299
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->showProgressDialog(ZZ)V

    .line 301
    :cond_0
    new-instance v0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p3, v1}, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;ZZLde/telekom/epub/ui/utils/UpdateUtils$1;)V

    .line 302
    invoke-static {v0, v0, p2}, Lde/telekom/epub/business/DataFacade;->getApplicationUpdateInformation(Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck$OnUpdateResultListener;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)Lde/telekom/epub/business/BusinessCall;

    return-void
.end method

.method public static deleteUpdateRemoteStrings()V
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    .line 307
    sget-object v1, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;->UPDATE_CHANGE_LOG:Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;

    .line 308
    invoke-virtual {v1}, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;->getStringValue()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;->UPDATE_RESET_MESSAGE:Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;

    .line 309
    invoke-virtual {v1}, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;->getStringValue()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 311
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    invoke-virtual {v1, v0}, Lde/telekom/epub/persistence/db/DbHelper;->deleteRemoteStrings([Ljava/lang/String;)V

    return-void
.end method

.method public static downloadSystemUpdate(Lde/telekom/epub/ui/activities/BaseActivity;Z)Lde/telekom/epub/business/CommandCallBean;
    .locals 9

    .line 323
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    .line 324
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefUpdateUrl()Ljava/lang/String;

    move-result-object v1

    .line 325
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefUpdateVersionName()Ljava/lang/String;

    move-result-object v0

    const v2, 0x7f0e05dc

    .line 326
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/BaseActivity;->getString(I)Ljava/lang/String;

    move-result-object v7

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const v0, 0x7f0e05db

    .line 327
    invoke-virtual {p0, v0, v2}, Lde/telekom/epub/ui/activities/BaseActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object v3, p0

    move v5, p1

    .line 328
    invoke-virtual/range {v3 .. v8}, Lde/telekom/epub/ui/activities/BaseActivity;->showProgressDialog(ZZLde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Ljava/lang/String;)V

    .line 329
    new-instance p1, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;)V

    invoke-static {v1, p1, p0}, Lde/telekom/epub/business/ContentFacade;->downloadSystemUpdate(Ljava/lang/String;Lde/telekom/epub/business/listener/BusinessBaseProgressListener;Landroid/content/Context;)Lde/telekom/epub/business/CommandCallBean;

    move-result-object p0

    return-object p0
.end method

.method public static reboot(Landroid/app/Activity;)V
    .locals 2

    :try_start_0
    const-string v0, "power"

    .line 46
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/PowerManager;

    .line 47
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "recovery-update"

    .line 48
    invoke-virtual {p0, v0}, Landroid/os/PowerManager;->reboot(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 50
    invoke-virtual {p0, v0}, Landroid/os/PowerManager;->reboot(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 53
    sget-object v0, Lde/telekom/epub/ui/utils/UpdateUtils;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Could not reboot to recovery mode"

    invoke-static {v0, v1, p0}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public static removeUpdateInformation()V
    .locals 1

    .line 337
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    .line 338
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefUpdateType()V

    .line 339
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefUpdateMd5()V

    .line 340
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefUpdateUrl()V

    .line 341
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefUpdateVersionName()V

    .line 342
    invoke-static {}, Lde/telekom/epub/ui/utils/UpdateUtils;->deleteUpdateRemoteStrings()V

    return-void
.end method

.method public static showUpadteScreen(Landroid/app/Activity;)Z
    .locals 2

    .line 353
    new-instance v0, Landroid/content/Intent;

    const-string v1, "de.telekom.epub.intent.BROADCAST_ACTION_UPDATE_AVAILABLE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 354
    invoke-virtual {p0, v0}, Landroid/app/Activity;->sendBroadcast(Landroid/content/Intent;)V

    const/4 p0, 0x1

    return p0
.end method
