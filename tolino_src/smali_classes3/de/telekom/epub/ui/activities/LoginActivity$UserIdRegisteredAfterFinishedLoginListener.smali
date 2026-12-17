.class Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/LoginActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "UserIdRegisteredAfterFinishedLoginListener"
.end annotation


# instance fields
.field private final listener:Lde/telekom/epub/business/listener/BusinessServiceListener;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/LoginActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/LoginActivity;Lde/telekom/epub/business/listener/BusinessServiceListener;)V
    .locals 0

    .line 493
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 494
    iput-object p2, p0, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener;->listener:Lde/telekom/epub/business/listener/BusinessServiceListener;

    .line 495
    invoke-static {}, Lde/telekom/epub/ui/activities/LoginActivity;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string p2, "UserIdRegisteredAfterFinishedLoginListener::UserIdRegisteredAfterFinishedLoginListener"

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener;)Lde/telekom/epub/business/listener/BusinessServiceListener;
    .locals 0

    .line 488
    iget-object p0, p0, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener;->listener:Lde/telekom/epub/business/listener/BusinessServiceListener;

    return-object p0
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 502
    invoke-static {}, Lde/telekom/epub/ui/activities/LoginActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UserIdRegisteredAfterFinishedLoginListener::onCallFailed"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 503
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/LoginActivity;->access$100(Lde/telekom/epub/ui/activities/LoginActivity;Ljava/lang/Throwable;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 3

    .line 509
    invoke-static {}, Lde/telekom/epub/ui/activities/LoginActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UserIdRegisteredAfterFinishedLoginListener::onCallFinished"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 510
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.EINK_REFRESH"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/LoginActivity;->sendBroadcast(Landroid/content/Intent;)V

    .line 511
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener$1;-><init>(Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/LoginActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 520
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/LoginActivity;->access$700(Lde/telekom/epub/ui/activities/LoginActivity;)V

    return-void
.end method
