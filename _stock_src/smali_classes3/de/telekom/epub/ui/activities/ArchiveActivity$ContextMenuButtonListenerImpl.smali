.class Lde/telekom/epub/ui/activities/ArchiveActivity$ContextMenuButtonListenerImpl;
.super Ljava/lang/Object;
.source "ArchiveActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ArchiveActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ContextMenuButtonListenerImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/ArchiveActivity;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/ArchiveActivity;Lde/telekom/epub/ui/activities/ArchiveActivity$1;)V
    .locals 0

    .line 84
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ArchiveActivity$ContextMenuButtonListenerImpl;-><init>(Lde/telekom/epub/ui/activities/ArchiveActivity;)V

    return-void
.end method


# virtual methods
.method public onContentToBeRefreshed()V
    .locals 1

    .line 88
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->refreshContentList()V

    return-void
.end method

.method public onPressedButtonContextMenuDetails(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 121
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->access$400(Lde/telekom/epub/ui/activities/ArchiveActivity;)Lde/telekom/epub/ui/controller/ControllerContentView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 122
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    iput-object p1, v0, Lde/telekom/epub/ui/activities/ArchiveActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 123
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->access$400(Lde/telekom/epub/ui/activities/ArchiveActivity;)Lde/telekom/epub/ui/controller/ControllerContentView;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerContentView;->showProductDetail(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    :cond_0
    return-void
.end method

.method public onPressedButtonContextMenuDownload(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 98
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/ArchiveActivity;->startDownload(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method public onPressedButtonContextMenuRenew(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 116
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/ArchiveActivity;->startLCPRenew(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method public onPressedButtonContextMenuReturn(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 104
    :try_start_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->isLcpContent(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 105
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/ArchiveActivity;->startLCPReturn(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 109
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 111
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/ArchiveActivity;->startReturn(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method public onPressedButtonContextMenuUpload(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 93
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/ArchiveActivity;->startUpload(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method
