.class Lde/telekom/epub/ui/activities/LoginActivity$LoginListener;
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
    name = "LoginListener"
.end annotation


# instance fields
.field private clientListener:Lde/telekom/epub/business/listener/BusinessServiceListener;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/LoginActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/LoginActivity;Lde/telekom/epub/business/listener/BusinessServiceListener;)V
    .locals 1

    .line 181
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$LoginListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 178
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$LoginListener;->clientListener:Lde/telekom/epub/business/listener/BusinessServiceListener;

    .line 182
    invoke-static {}, Lde/telekom/epub/ui/activities/LoginActivity;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string v0, "LoginListener::LoginListener() "

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 183
    iput-object p2, p0, Lde/telekom/epub/ui/activities/LoginActivity$LoginListener;->clientListener:Lde/telekom/epub/business/listener/BusinessServiceListener;

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 189
    invoke-static {}, Lde/telekom/epub/ui/activities/LoginActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LoginListener::onCallFailed() "

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 190
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$LoginListener;->clientListener:Lde/telekom/epub/business/listener/BusinessServiceListener;

    invoke-interface {v0, p1}, Lde/telekom/epub/business/listener/BusinessServiceListener;->onCallFailed(Ljava/lang/Throwable;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 3

    .line 196
    invoke-static {}, Lde/telekom/epub/ui/activities/LoginActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LoginListener::onCallFinished "

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 197
    new-instance v0, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/LoginActivity$LoginListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/LoginActivity$LoginListener;->clientListener:Lde/telekom/epub/business/listener/BusinessServiceListener;

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener;-><init>(Lde/telekom/epub/ui/activities/LoginActivity;Lde/telekom/epub/business/listener/BusinessServiceListener;)V

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->registerUser(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    return-void
.end method
