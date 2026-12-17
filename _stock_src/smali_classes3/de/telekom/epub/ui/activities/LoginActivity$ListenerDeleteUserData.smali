.class final Lde/telekom/epub/ui/activities/LoginActivity$ListenerDeleteUserData;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/LoginActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ListenerDeleteUserData"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/LoginActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/LoginActivity;)V
    .locals 0

    .line 149
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$ListenerDeleteUserData;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/LoginActivity;Lde/telekom/epub/ui/activities/LoginActivity$1;)V
    .locals 0

    .line 149
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/LoginActivity$ListenerDeleteUserData;-><init>(Lde/telekom/epub/ui/activities/LoginActivity;)V

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 153
    invoke-static {}, Lde/telekom/epub/ui/activities/LoginActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ListenerDeleteUserData::onCallFailed() "

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$ListenerDeleteUserData;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/LoginActivity;->access$100(Lde/telekom/epub/ui/activities/LoginActivity;Ljava/lang/Throwable;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 2

    .line 161
    invoke-static {}, Lde/telekom/epub/ui/activities/LoginActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ListenerDeleteUserData::onCallFinished() "

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$ListenerDeleteUserData;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/LoginActivity;->access$502(Lde/telekom/epub/ui/activities/LoginActivity;Z)Z

    .line 163
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$ListenerDeleteUserData;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/LoginActivity$ListenerDeleteUserData$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/LoginActivity$ListenerDeleteUserData$1;-><init>(Lde/telekom/epub/ui/activities/LoginActivity$ListenerDeleteUserData;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/LoginActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 172
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$ListenerDeleteUserData;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/LoginActivity;->access$700(Lde/telekom/epub/ui/activities/LoginActivity;)V

    return-void
.end method
