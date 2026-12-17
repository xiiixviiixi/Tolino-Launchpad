.class Lde/telekom/epub/ui/activities/UpdateActivity$4$1$1;
.super Ljava/lang/Object;
.source "UpdateActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/UpdateActivity$4$1;->onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lde/telekom/epub/ui/activities/UpdateActivity$4$1;

.field final synthetic val$exception:Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/UpdateActivity$4$1;Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 0

    .line 496
    iput-object p1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$4$1$1;->this$2:Lde/telekom/epub/ui/activities/UpdateActivity$4$1;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/UpdateActivity$4$1$1;->val$exception:Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 500
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity$4$1$1;->this$2:Lde/telekom/epub/ui/activities/UpdateActivity$4$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/UpdateActivity$4$1;->this$1:Lde/telekom/epub/ui/activities/UpdateActivity$4;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/UpdateActivity$4;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/UpdateActivity;->hideProgressDialog()V

    .line 501
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity$4$1$1;->this$2:Lde/telekom/epub/ui/activities/UpdateActivity$4$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/UpdateActivity$4$1;->this$1:Lde/telekom/epub/ui/activities/UpdateActivity$4;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/UpdateActivity$4;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/UpdateActivity;->access$502(Lde/telekom/epub/ui/activities/UpdateActivity;Z)Z

    .line 502
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity$4$1$1;->this$2:Lde/telekom/epub/ui/activities/UpdateActivity$4$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/UpdateActivity$4$1;->this$1:Lde/telekom/epub/ui/activities/UpdateActivity$4;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/UpdateActivity$4;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$4$1$1;->val$exception:Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/UpdateActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    return-void
.end method
