.class Lde/telekom/epub/ui/activities/BasicViewerActivity$33;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;->openExternalLinkInBrowser(Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Landroid/net/Uri;)V
    .locals 0

    .line 3800
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$33;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$33;->val$uri:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNetworkConnection()V
    .locals 3

    .line 3804
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$33;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const-class v2, Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "android.intent.action.VIEW"

    .line 3805
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 3806
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$33;->val$uri:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 3807
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$33;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 2

    .line 3813
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$33;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$33;->val$uri:Landroid/net/Uri;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$8302(Lde/telekom/epub/ui/activities/BasicViewerActivity;Landroid/net/Uri;)Landroid/net/Uri;

    .line 3814
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$33;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    return-void
.end method
