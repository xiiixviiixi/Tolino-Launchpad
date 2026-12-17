.class Lde/telekom/epub/ui/activities/AuthorContentActivity$ContextMenuButtonListenerImpl;
.super Ljava/lang/Object;
.source "AuthorContentActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/AuthorContentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ContextMenuButtonListenerImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/AuthorContentActivity;)V
    .locals 0

    .line 130
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/AuthorContentActivity;Lde/telekom/epub/ui/activities/AuthorContentActivity$1;)V
    .locals 0

    .line 130
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/AuthorContentActivity$ContextMenuButtonListenerImpl;-><init>(Lde/telekom/epub/ui/activities/AuthorContentActivity;)V

    return-void
.end method


# virtual methods
.method public onContentToBeRefreshed()V
    .locals 1

    .line 134
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->refreshContentList()V

    return-void
.end method

.method public onPressedButtonContextMenuDetails(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 2

    .line 167
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    iput-object p1, v0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 168
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->access$100(Lde/telekom/epub/ui/activities/AuthorContentActivity;)Lde/telekom/epub/ui/controller/ControllerContentView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 169
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->access$100(Lde/telekom/epub/ui/activities/AuthorContentActivity;)Lde/telekom/epub/ui/controller/ControllerContentView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->access$200(Lde/telekom/epub/ui/activities/AuthorContentActivity;)Lde/telekom/epub/business/beans/BeanAuthor;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lde/telekom/epub/ui/controller/ControllerContentView;->showProductDetailFromAuthorGroup(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/beans/BeanAuthor;)V

    :cond_0
    return-void
.end method

.method public onPressedButtonContextMenuDownload(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 144
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->startDownload(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method public onPressedButtonContextMenuRenew(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 162
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->startLCPRenew(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method public onPressedButtonContextMenuReturn(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 150
    :try_start_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->isLcpContent(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 151
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->startLCPReturn(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 155
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 157
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->startReturn(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method public onPressedButtonContextMenuUpload(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 139
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$ContextMenuButtonListenerImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->startUpload(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method
