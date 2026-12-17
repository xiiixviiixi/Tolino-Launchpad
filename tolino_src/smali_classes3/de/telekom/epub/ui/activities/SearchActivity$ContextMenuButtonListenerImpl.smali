.class Lde/telekom/epub/ui/activities/SearchActivity$ContextMenuButtonListenerImpl;
.super Ljava/lang/Object;
.source "SearchActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/SearchActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ContextMenuButtonListenerImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/SearchActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/SearchActivity;)V
    .locals 0

    .line 496
    iput-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/SearchActivity;Lde/telekom/epub/ui/activities/SearchActivity$1;)V
    .locals 0

    .line 496
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/SearchActivity$ContextMenuButtonListenerImpl;-><init>(Lde/telekom/epub/ui/activities/SearchActivity;)V

    return-void
.end method


# virtual methods
.method public onContentToBeRefreshed()V
    .locals 1

    .line 500
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/SearchActivity;->refreshContentList()V

    return-void
.end method

.method public onPressedButtonContextMenuDetails(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 5

    .line 535
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    iput-object p1, v0, Lde/telekom/epub/ui/activities/SearchActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 536
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/SearchActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    const-class v2, Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 537
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefSortingOption()Lde/telekom/epub/utils/OrderBy;

    move-result-object v1

    .line 538
    invoke-virtual {v1}, Lde/telekom/epub/utils/OrderBy;->getId()I

    move-result v1

    const-string v2, "de.telekom.epub.intent.EXTRA_PRODUCT_DETAIL_ORDER_BY"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 539
    iget-object v1, p0, Lde/telekom/epub/ui/activities/SearchActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    iget-boolean v1, v1, Lde/telekom/epub/ui/activities/SearchActivity;->currentShowFinishedReadings:Z

    const-string v2, "de.telekom.epub.intent.EXTRA_PRODUCT_DETAIL_SHOW_FINISHED_READINGS"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    if-eqz p1, :cond_0

    .line 543
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    const-string v3, "de.telekom.epub.intent.EXTRA_PRODUCT_DETAIL_START_DELIVERABLE_ID"

    .line 542
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 544
    invoke-static {}, Lde/telekom/epub/ui/activities/SearchActivity;->access$000()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "contextmenu getPrimaryKey:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 546
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/SearchActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onPressedButtonContextMenuDownload(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 4

    .line 510
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    iput-object p1, v0, Lde/telekom/epub/ui/activities/SearchActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 511
    invoke-static {}, Lde/telekom/epub/ui/activities/SearchActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "contextmenu getPrimaryKey:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 512
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/SearchActivity;->startDownload(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method public onPressedButtonContextMenuRenew(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 530
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/SearchActivity;->startLCPRenew(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method public onPressedButtonContextMenuReturn(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 518
    :try_start_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->isLcpContent(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 519
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/SearchActivity;->startLCPReturn(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 523
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 525
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/SearchActivity;->startReturn(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method public onPressedButtonContextMenuUpload(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 505
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/SearchActivity;->startUpload(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method
