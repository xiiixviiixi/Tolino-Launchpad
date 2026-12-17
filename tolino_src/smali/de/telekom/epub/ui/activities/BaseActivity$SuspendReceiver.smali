.class final Lde/telekom/epub/ui/activities/BaseActivity$SuspendReceiver;
.super Landroid/content/BroadcastReceiver;
.source "BaseActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BaseActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "SuspendReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BaseActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;)V
    .locals 0

    .line 339
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$SuspendReceiver;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;Lde/telekom/epub/ui/activities/BaseActivity$1;)V
    .locals 0

    .line 339
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity$SuspendReceiver;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    .line 343
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    .line 344
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$SuspendReceiver;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BaseActivity;->access$000(Lde/telekom/epub/ui/activities/BaseActivity;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "susepndreceiver context"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " intent "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 346
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "epub.2stepssuspend.enable"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 347
    invoke-static {p1}, Lde/telekom/epub/utils/ScreenHelper;->enable2Stepssuspend(Landroid/content/Context;)V

    goto :goto_0

    .line 348
    :cond_1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "epub.2stepssuspend.disable"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 349
    invoke-static {p1}, Lde/telekom/epub/utils/ScreenHelper;->disable2Stepssuspend(Landroid/content/Context;)V

    goto :goto_0

    .line 350
    :cond_2
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "epub.2stepssuspend.wakelock.acquire"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 351
    invoke-static {}, Lde/telekom/epub/utils/WakeLockManager;->getInstance()Lde/telekom/epub/utils/WakeLockManager;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/ui/activities/BaseActivity$SuspendReceiver;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/BaseActivity;->access$000(Lde/telekom/epub/ui/activities/BaseActivity;)Ljava/lang/String;

    move-result-object p2

    const/16 v0, 0x1a

    invoke-virtual {p1, p2, v0}, Lde/telekom/epub/utils/WakeLockManager;->acquireWakelock(Ljava/lang/String;I)V

    goto :goto_0

    .line 352
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "epub.2stepssuspend.wakelock.release"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 353
    invoke-static {}, Lde/telekom/epub/utils/WakeLockManager;->getInstance()Lde/telekom/epub/utils/WakeLockManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/utils/WakeLockManager;->releaseWakelock()V

    :cond_4
    :goto_0
    return-void
.end method
