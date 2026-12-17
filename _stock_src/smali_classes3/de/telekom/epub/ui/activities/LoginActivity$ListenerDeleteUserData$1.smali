.class Lde/telekom/epub/ui/activities/LoginActivity$ListenerDeleteUserData$1;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/LoginActivity$ListenerDeleteUserData;->onCallFinished()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/LoginActivity$ListenerDeleteUserData;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/LoginActivity$ListenerDeleteUserData;)V
    .locals 0

    .line 163
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$ListenerDeleteUserData$1;->this$1:Lde/telekom/epub/ui/activities/LoginActivity$ListenerDeleteUserData;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 167
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$ListenerDeleteUserData$1;->this$1:Lde/telekom/epub/ui/activities/LoginActivity$ListenerDeleteUserData;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/LoginActivity$ListenerDeleteUserData;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/LoginActivity;->hideProgressDialog()V

    .line 168
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$ListenerDeleteUserData$1;->this$1:Lde/telekom/epub/ui/activities/LoginActivity$ListenerDeleteUserData;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/LoginActivity$ListenerDeleteUserData;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/LoginActivity;->access$600(Lde/telekom/epub/ui/activities/LoginActivity;I)V

    .line 169
    new-instance v0, Lde/telekom/epub/ui/activities/LoginActivity$DataListener;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/LoginActivity$ListenerDeleteUserData$1;->this$1:Lde/telekom/epub/ui/activities/LoginActivity$ListenerDeleteUserData;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/LoginActivity$ListenerDeleteUserData;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/ui/activities/LoginActivity$DataListener;-><init>(Lde/telekom/epub/ui/activities/LoginActivity;Z)V

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->synchronizeAllMetaData(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    return-void
.end method
