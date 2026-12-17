.class Lde/telekom/epub/ui/activities/CollectionContentActivity$ContextMenuButtonListenerImpl;
.super Ljava/lang/Object;
.source "CollectionContentActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/CollectionContentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ContextMenuButtonListenerImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/CollectionContentActivity;)V
    .locals 0

    .line 166
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/CollectionContentActivity;Lde/telekom/epub/ui/activities/CollectionContentActivity$1;)V
    .locals 0

    .line 166
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/CollectionContentActivity$ContextMenuButtonListenerImpl;-><init>(Lde/telekom/epub/ui/activities/CollectionContentActivity;)V

    return-void
.end method


# virtual methods
.method public onContentToBeRefreshed()V
    .locals 1

    .line 170
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->refreshContentList()V

    return-void
.end method

.method public onPressedButtonContextMenuDetails(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 203
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->access$300(Lde/telekom/epub/ui/activities/CollectionContentActivity;)Lde/telekom/epub/ui/controller/ControllerContentView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 204
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    iput-object p1, v0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 205
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->access$300(Lde/telekom/epub/ui/activities/CollectionContentActivity;)Lde/telekom/epub/ui/controller/ControllerContentView;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerContentView;->showProductDetail(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    :cond_0
    return-void
.end method

.method public onPressedButtonContextMenuDownload(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 180
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->startDownload(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method public onPressedButtonContextMenuRenew(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 198
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->startLCPRenew(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method public onPressedButtonContextMenuReturn(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 186
    :try_start_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->isLcpContent(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 187
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->startLCPReturn(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 191
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 193
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->startReturn(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method public onPressedButtonContextMenuUpload(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 175
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->startUpload(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method
