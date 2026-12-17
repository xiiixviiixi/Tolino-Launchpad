.class Lde/telekom/epub/ui/activities/UpdateActivity$4$1;
.super Ljava/lang/Object;
.source "UpdateActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/UpdateActivity$4;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/UpdateActivity$4;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/UpdateActivity$4;)V
    .locals 0

    .line 484
    iput-object p1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$4$1;->this$1:Lde/telekom/epub/ui/activities/UpdateActivity$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNetworkConnection()V
    .locals 2

    .line 488
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity$4$1;->this$1:Lde/telekom/epub/ui/activities/UpdateActivity$4;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/UpdateActivity$4;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/UpdateActivity;->hideProgressDialog()V

    .line 489
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity$4$1;->this$1:Lde/telekom/epub/ui/activities/UpdateActivity$4;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/UpdateActivity$4;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/UpdateActivity;->access$502(Lde/telekom/epub/ui/activities/UpdateActivity;Z)Z

    .line 490
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity$4$1;->this$1:Lde/telekom/epub/ui/activities/UpdateActivity$4;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/UpdateActivity$4;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/UpdateActivity;->access$600(Lde/telekom/epub/ui/activities/UpdateActivity;)V

    return-void
.end method

.method public onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 2

    .line 496
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity$4$1;->this$1:Lde/telekom/epub/ui/activities/UpdateActivity$4;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/UpdateActivity$4;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/UpdateActivity$4$1$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/UpdateActivity$4$1$1;-><init>(Lde/telekom/epub/ui/activities/UpdateActivity$4$1;Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/UpdateActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
