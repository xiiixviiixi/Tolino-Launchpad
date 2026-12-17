.class Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener$1;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener;->onCallFinished()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener;)V
    .locals 0

    .line 511
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener$1;->this$1:Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 515
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener$1;->this$1:Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/LoginActivity;->hideProgressDialog()V

    .line 516
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener$1;->this$1:Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/LoginActivity;->access$600(Lde/telekom/epub/ui/activities/LoginActivity;I)V

    .line 517
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener$1;->this$1:Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener;->access$1300(Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener;)Lde/telekom/epub/business/listener/BusinessServiceListener;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->synchronizeAllMetaData(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    return-void
.end method
