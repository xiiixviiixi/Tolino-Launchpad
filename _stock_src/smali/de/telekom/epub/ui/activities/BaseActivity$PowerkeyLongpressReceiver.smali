.class final Lde/telekom/epub/ui/activities/BaseActivity$PowerkeyLongpressReceiver;
.super Landroid/content/BroadcastReceiver;
.source "BaseActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BaseActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "PowerkeyLongpressReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BaseActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;)V
    .locals 0

    .line 165
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$PowerkeyLongpressReceiver;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;Lde/telekom/epub/ui/activities/BaseActivity$1;)V
    .locals 0

    .line 165
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity$PowerkeyLongpressReceiver;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 169
    sget-boolean p1, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p1, :cond_0

    .line 170
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$PowerkeyLongpressReceiver;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BaseActivity;->access$000(Lde/telekom/epub/ui/activities/BaseActivity;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "intent "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "android.intent.action.POWERKEY_LONGPRESS"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 174
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$PowerkeyLongpressReceiver;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-static {p1}, Lde/telekom/epub/utils/ScreenHelper;->stopSuspendLeavePreloading(Landroid/app/Activity;)V

    const/4 p1, 0x1

    .line 175
    invoke-static {p1}, Lde/telekom/epub/utils/ScreenHelper;->setEpubDialogOpened(Z)V

    :cond_1
    return-void
.end method
