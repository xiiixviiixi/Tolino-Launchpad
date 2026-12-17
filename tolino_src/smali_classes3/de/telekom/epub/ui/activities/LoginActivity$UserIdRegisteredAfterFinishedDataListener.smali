.class Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedDataListener;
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
    name = "UserIdRegisteredAfterFinishedDataListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/LoginActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/LoginActivity;)V
    .locals 0

    .line 466
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedDataListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/LoginActivity;Lde/telekom/epub/ui/activities/LoginActivity$1;)V
    .locals 0

    .line 466
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedDataListener;-><init>(Lde/telekom/epub/ui/activities/LoginActivity;)V

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 470
    invoke-static {}, Lde/telekom/epub/ui/activities/LoginActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UserIdRegisteredAfterFinishedDataListener::onCallFailed"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 471
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedDataListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/LoginActivity;->access$100(Lde/telekom/epub/ui/activities/LoginActivity;Ljava/lang/Throwable;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 2

    .line 477
    invoke-static {}, Lde/telekom/epub/ui/activities/LoginActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UserIdRegisteredAfterFinishedDataListener::onCallFinished"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 478
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedDataListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedDataListener$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedDataListener$1;-><init>(Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedDataListener;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/LoginActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
