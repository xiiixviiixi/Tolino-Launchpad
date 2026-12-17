.class Lde/telekom/epub/ui/activities/LoginActivity$HardwareRegisteredListener;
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
    name = "HardwareRegisteredListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/LoginActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/LoginActivity;)V
    .locals 0

    .line 131
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$HardwareRegisteredListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/LoginActivity;Lde/telekom/epub/ui/activities/LoginActivity$1;)V
    .locals 0

    .line 131
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/LoginActivity$HardwareRegisteredListener;-><init>(Lde/telekom/epub/ui/activities/LoginActivity;)V

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 135
    invoke-static {}, Lde/telekom/epub/ui/activities/LoginActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HardwareRegisteredListener::onCallFailed() "

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$HardwareRegisteredListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/LoginActivity;->access$100(Lde/telekom/epub/ui/activities/LoginActivity;Ljava/lang/Throwable;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 3

    .line 142
    invoke-static {}, Lde/telekom/epub/ui/activities/LoginActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HardwareRegisteredListener::onCallFinished() "

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->resetBookshelfRevision()V

    .line 145
    new-instance v0, Lde/telekom/epub/ui/activities/LoginActivity$ListenerDeleteUserData;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/LoginActivity$HardwareRegisteredListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/ui/activities/LoginActivity$ListenerDeleteUserData;-><init>(Lde/telekom/epub/ui/activities/LoginActivity;Lde/telekom/epub/ui/activities/LoginActivity$1;)V

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->deleteAllLocalUserData(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    return-void
.end method
