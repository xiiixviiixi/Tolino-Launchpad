.class Lde/telekom/epub/ui/activities/UsbStorageActivity$1;
.super Ljava/lang/Object;
.source "UsbStorageActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/UsbStorageActivity;->switchUsbMassStorage(ZI)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/UsbStorageActivity;

.field final synthetic val$on:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/UsbStorageActivity;Z)V
    .locals 0

    .line 492
    iput-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$1;->this$0:Lde/telekom/epub/ui/activities/UsbStorageActivity;

    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$1;->val$on:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 496
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$1;->val$on:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 497
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "switchUsbMassStorage enabledUsbMassStorage "

    .line 498
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 500
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$1;->this$0:Lde/telekom/epub/ui/activities/UsbStorageActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->access$900(Lde/telekom/epub/ui/activities/UsbStorageActivity;)Lde/telekom/epub/utils/reflection/ProxyStorageManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/utils/reflection/ProxyStorageManager;->enableUsbMassStorage()V

    goto :goto_2

    .line 502
    :cond_1
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_2

    new-array v0, v1, [Ljava/lang/Object;

    const-string v2, "switchUsbMassStorage disabledUsbMassStorage "

    .line 503
    invoke-static {v2, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 506
    :cond_2
    :goto_0
    invoke-static {}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->environment_getExternalExtSDStorageState()Ljava/lang/String;

    move-result-object v0

    const-string v2, "checking"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    new-array v0, v1, [Ljava/lang/Object;

    const-string v2, "external sd card is checking!!!"

    .line 507
    invoke-static {v2, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const-wide/16 v2, 0x3e8

    .line 509
    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 511
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    .line 515
    :cond_3
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 516
    invoke-static {}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->environment_getExternalExtSDStorageState()Ljava/lang/String;

    move-result-object v0

    .line 517
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v2

    .line 518
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "current internal state is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " current external state is "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 521
    :cond_4
    :try_start_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$1;->this$0:Lde/telekom/epub/ui/activities/UsbStorageActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->access$900(Lde/telekom/epub/ui/activities/UsbStorageActivity;)Lde/telekom/epub/utils/reflection/ProxyStorageManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/utils/reflection/ProxyStorageManager;->disableUsbMassStorage()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "disableUsbMassStorage error!!! "

    .line 523
    invoke-static {v0, v2, v1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 526
    :goto_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$1;->this$0:Lde/telekom/epub/ui/activities/UsbStorageActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/UsbStorageActivity$1$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/UsbStorageActivity$1$1;-><init>(Lde/telekom/epub/ui/activities/UsbStorageActivity$1;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_2
    return-void
.end method
