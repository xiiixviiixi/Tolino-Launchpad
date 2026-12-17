.class Lde/telekom/epub/ui/activities/ContentActivity$ContextMenuButtonListenerImpl;
.super Ljava/lang/Object;
.source "ContentActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ContentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ContextMenuButtonListenerImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ContentActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/ContentActivity;)V
    .locals 0

    .line 338
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/ContentActivity;Lde/telekom/epub/ui/activities/ContentActivity$1;)V
    .locals 0

    .line 338
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ContentActivity$ContextMenuButtonListenerImpl;-><init>(Lde/telekom/epub/ui/activities/ContentActivity;)V

    return-void
.end method


# virtual methods
.method public onContentToBeRefreshed()V
    .locals 1

    .line 342
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ContentActivity;->refreshContentList()V

    return-void
.end method

.method public onPressedButtonContextMenuDetails(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 375
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ContentActivity;->access$300(Lde/telekom/epub/ui/activities/ContentActivity;)Lde/telekom/epub/ui/controller/ControllerContentView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 376
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    iput-object p1, v0, Lde/telekom/epub/ui/activities/ContentActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 377
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ContentActivity;->access$300(Lde/telekom/epub/ui/activities/ContentActivity;)Lde/telekom/epub/ui/controller/ControllerContentView;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerContentView;->showProductDetail(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    :cond_0
    return-void
.end method

.method public onPressedButtonContextMenuDownload(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 352
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/ContentActivity;->startDownload(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method public onPressedButtonContextMenuRenew(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 370
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/ContentActivity;->startLCPRenew(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method public onPressedButtonContextMenuReturn(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 358
    :try_start_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->isLcpContent(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 359
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/ContentActivity;->startLCPReturn(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 363
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 365
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/ContentActivity;->startReturn(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method public onPressedButtonContextMenuUpload(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 347
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/ContentActivity;->startUpload(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method
