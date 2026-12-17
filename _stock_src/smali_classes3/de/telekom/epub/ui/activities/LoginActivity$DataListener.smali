.class Lde/telekom/epub/ui/activities/LoginActivity$DataListener;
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
    name = "DataListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/LoginActivity;

.field private final userIdRequired:Z


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/LoginActivity;Z)V
    .locals 0

    .line 100
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$DataListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 101
    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/LoginActivity$DataListener;->userIdRequired:Z

    .line 102
    invoke-static {}, Lde/telekom/epub/ui/activities/LoginActivity;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string p2, "DataListener::DataListener(): "

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 108
    invoke-static {}, Lde/telekom/epub/ui/activities/LoginActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DataListener::onCallFailed() "

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$DataListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/LoginActivity;->access$100(Lde/telekom/epub/ui/activities/LoginActivity;Ljava/lang/Throwable;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 3

    .line 115
    invoke-static {}, Lde/telekom/epub/ui/activities/LoginActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DataListener::onCallFinished(): userIdRequired="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lde/telekom/epub/ui/activities/LoginActivity$DataListener;->userIdRequired:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$DataListener;->userIdRequired:Z

    if-eqz v0, :cond_0

    .line 117
    new-instance v0, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedDataListener;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/LoginActivity$DataListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedDataListener;-><init>(Lde/telekom/epub/ui/activities/LoginActivity;Lde/telekom/epub/ui/activities/LoginActivity$1;)V

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->registerUser(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    goto :goto_0

    .line 119
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$DataListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.EINK_REFRESH"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/LoginActivity;->sendBroadcast(Landroid/content/Intent;)V

    .line 120
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$DataListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/LoginActivity$DataListener$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/LoginActivity$DataListener$1;-><init>(Lde/telekom/epub/ui/activities/LoginActivity$DataListener;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/LoginActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method
