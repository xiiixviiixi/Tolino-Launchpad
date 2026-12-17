.class Lde/telekom/epub/ui/activities/HomeActivity$ContextMenuButtonListenerImpl;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/HomeActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ContextMenuButtonListenerImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/HomeActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/HomeActivity;)V
    .locals 0

    .line 383
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/HomeActivity;Lde/telekom/epub/ui/activities/HomeActivity$1;)V
    .locals 0

    .line 383
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/HomeActivity$ContextMenuButtonListenerImpl;-><init>(Lde/telekom/epub/ui/activities/HomeActivity;)V

    return-void
.end method


# virtual methods
.method public onContentToBeRefreshed()V
    .locals 1

    .line 387
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/HomeActivity;->refreshContentList()V

    return-void
.end method

.method public onPressedButtonContextMenuDetails(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 3

    .line 420
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    iput-object p1, v0, Lde/telekom/epub/ui/activities/HomeActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 421
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    const-class v2, Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 422
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefSortingOption()Lde/telekom/epub/utils/OrderBy;

    move-result-object v1

    .line 423
    invoke-virtual {v1}, Lde/telekom/epub/utils/OrderBy;->getId()I

    move-result v1

    const-string v2, "de.telekom.epub.intent.EXTRA_PRODUCT_DETAIL_ORDER_BY"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 424
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    iget-boolean v1, v1, Lde/telekom/epub/ui/activities/HomeActivity;->currentShowFinishedReadings:Z

    const-string v2, "de.telekom.epub.intent.EXTRA_PRODUCT_DETAIL_SHOW_FINISHED_READINGS"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    if-eqz p1, :cond_0

    .line 428
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    const-string p1, "de.telekom.epub.intent.EXTRA_PRODUCT_DETAIL_START_DELIVERABLE_ID"

    .line 427
    invoke-virtual {v0, p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 430
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onPressedButtonContextMenuDownload(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 397
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/HomeActivity;->startDownload(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method public onPressedButtonContextMenuRenew(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 415
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/HomeActivity;->startLCPRenew(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method public onPressedButtonContextMenuReturn(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 403
    :try_start_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->isLcpContent(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 404
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/HomeActivity;->startLCPReturn(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 408
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 410
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/HomeActivity;->startReturn(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method public onPressedButtonContextMenuUpload(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 392
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/HomeActivity;->startUpload(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method
