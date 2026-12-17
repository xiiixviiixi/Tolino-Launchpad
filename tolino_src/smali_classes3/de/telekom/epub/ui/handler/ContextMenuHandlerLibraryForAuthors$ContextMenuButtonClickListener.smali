.class Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$ContextMenuButtonClickListener;
.super Ljava/lang/Object;
.source "ContextMenuHandlerLibraryForAuthors.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ContextMenuButtonClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;)V
    .locals 0

    .line 26
    iput-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$1;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$ContextMenuButtonClickListener;-><init>(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;)V

    return-void
.end method


# virtual methods
.method private onPressedHideFromHomeButton()V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;)Lde/telekom/epub/business/beans/BeanAuthor;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->toggleAuthor(Lde/telekom/epub/business/beans/BeanAuthor;)Z

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 29
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;

    invoke-virtual {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->hideMenu()Z

    .line 30
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;)Lde/telekom/epub/business/beans/BeanAuthor;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 31
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->access$100(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 32
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;)Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$ContextMenuButtonListenerAuthors;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;)Lde/telekom/epub/business/beans/BeanAuthor;

    move-result-object v0

    invoke-interface {p1, v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$ContextMenuButtonListenerAuthors;->onPressedButtonContextMenuDownloadAll(Lde/telekom/epub/business/beans/BeanAuthor;)V

    goto :goto_0

    .line 33
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->access$300(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 34
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;)Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$ContextMenuButtonListenerAuthors;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;)Lde/telekom/epub/business/beans/BeanAuthor;

    move-result-object v0

    invoke-interface {p1, v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$ContextMenuButtonListenerAuthors;->onPressedButtonContextMenuUploadAll(Lde/telekom/epub/business/beans/BeanAuthor;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;->access$400(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :cond_2

    invoke-direct {p0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$ContextMenuButtonClickListener;->onPressedHideFromHomeButton()V

    :cond_2
    :goto_0
    return-void
.end method
