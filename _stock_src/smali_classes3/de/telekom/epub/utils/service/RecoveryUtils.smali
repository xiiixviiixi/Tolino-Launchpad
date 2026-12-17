.class public Lde/telekom/epub/utils/service/RecoveryUtils;
.super Ljava/lang/Object;
.source "RecoveryUtils.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 13
    const-class v0, Lde/telekom/epub/utils/service/RecoveryUtils;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/utils/service/RecoveryUtils;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static isServiceRunning(Ljava/lang/Class;Landroid/content/Context;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Landroid/content/Context;",
            ")Z"
        }
    .end annotation

    const-string v0, "activity"

    .line 39
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/ActivityManager;

    if-eqz p1, :cond_1

    const v0, 0x7fffffff

    .line 41
    invoke-virtual {p1, v0}, Landroid/app/ActivityManager;->getRunningServices(I)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager$RunningServiceInfo;

    .line 42
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    iget-object v0, v0, Landroid/app/ActivityManager$RunningServiceInfo;->service:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private static logRecoverySkipped(ZZZZ)V
    .locals 2

    .line 52
    sget-object v0, Lde/telekom/epub/utils/service/RecoveryUtils;->LOG_TAG:Ljava/lang/String;

    const-string v1, "== Skipping data recovery =="

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p0, :cond_0

    .line 53
    sget-object p0, Lde/telekom/epub/utils/service/RecoveryUtils;->LOG_TAG:Ljava/lang/String;

    const-string v0, "== Is disabled =="

    invoke-static {p0, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-eqz p1, :cond_1

    .line 54
    sget-object p0, Lde/telekom/epub/utils/service/RecoveryUtils;->LOG_TAG:Ljava/lang/String;

    const-string p1, "== Already finished successfully =="

    invoke-static {p0, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    if-eqz p2, :cond_2

    .line 55
    sget-object p0, Lde/telekom/epub/utils/service/RecoveryUtils;->LOG_TAG:Ljava/lang/String;

    const-string p1, "== Service is already running =="

    invoke-static {p0, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    if-nez p3, :cond_3

    .line 56
    sget-object p0, Lde/telekom/epub/utils/service/RecoveryUtils;->LOG_TAG:Ljava/lang/String;

    const-string p1, "== App NOT Fully Initialized =="

    invoke-static {p0, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public static triggerDataRecoveryService(Landroid/content/Context;)V
    .locals 5

    .line 16
    sget-object v0, Lde/telekom/epub/utils/service/RecoveryUtils;->LOG_TAG:Ljava/lang/String;

    const-string v1, "== Data recovery Init =="

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p0, :cond_2

    .line 19
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDataRecoveryActive()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 20
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isPrefDataRecoverySuccessfullyCompleted()Z

    move-result v1

    .line 21
    const-class v2, Lde/telekom/epub/utils/service/DataRecoveryService;

    invoke-static {v2, p0}, Lde/telekom/epub/utils/service/RecoveryUtils;->isServiceRunning(Ljava/lang/Class;Landroid/content/Context;)Z

    move-result v2

    .line 22
    sget-boolean v3, Lde/telekom/epub/application/EPubApplication;->isAppCompletelyInitialized:Z

    if-eqz v0, :cond_0

    if-nez v1, :cond_0

    if-nez v2, :cond_0

    if-eqz v3, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    if-eqz v4, :cond_1

    .line 26
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/utils/service/DataRecoveryService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 27
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_1

    .line 30
    :cond_1
    invoke-static {v0, v1, v2, v3}, Lde/telekom/epub/utils/service/RecoveryUtils;->logRecoverySkipped(ZZZZ)V

    goto :goto_1

    .line 34
    :cond_2
    sget-object p0, Lde/telekom/epub/utils/service/RecoveryUtils;->LOG_TAG:Ljava/lang/String;

    const-string v0, "== Context is null, data recovery skipped =="

    invoke-static {p0, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void
.end method
