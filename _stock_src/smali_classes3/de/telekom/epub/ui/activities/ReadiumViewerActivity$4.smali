.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$4;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handleDeliverable()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    .line 461
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$4;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNetworkConnection()V
    .locals 5

    .line 465
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$4;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$4;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "IsRenew"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$4;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v4, "IsReturn"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$200(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;ZZ)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 467
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 3

    .line 473
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$4;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    const v0, 0x7f0e01f9

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 475
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "${PRODUCT_NAME}"

    .line 473
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$300(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)V

    return-void
.end method
