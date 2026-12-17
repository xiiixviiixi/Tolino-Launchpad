.class Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonClickListener;
.super Ljava/lang/Object;
.source "ContextMenuHandlerLibraryForCollections.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ContextMenuButtonClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$1;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonClickListener;-><init>(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;)V

    return-void
.end method


# virtual methods
.method private onPressedHideFromHomeButton()V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->toggleCollection(J)Z

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 33
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;

    invoke-virtual {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->hideMenu()Z

    .line 34
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 35
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->access$100(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 36
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;)Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonListenerCollections;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v0

    invoke-interface {p1, v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonListenerCollections;->onPressedButtonContextMenuDownloadAll(Lde/telekom/epub/business/beans/BeanCollections;)V

    goto :goto_0

    .line 37
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->access$300(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 38
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;)Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonListenerCollections;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v0

    invoke-interface {p1, v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonListenerCollections;->onPressedButtonContextMenuUploadAll(Lde/telekom/epub/business/beans/BeanCollections;)V

    goto :goto_0

    .line 39
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->access$400(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :cond_2

    .line 40
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;)Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonListenerCollections;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v0

    invoke-interface {p1, v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonListenerCollections;->onPressedButtonContextMenuAddTitles(Lde/telekom/epub/business/beans/BeanCollections;)V

    goto :goto_0

    .line 41
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->access$500(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :cond_3

    .line 42
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;)Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonListenerCollections;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v0

    invoke-interface {p1, v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonListenerCollections;->onPressedButtonContextMenuRename(Lde/telekom/epub/business/beans/BeanCollections;)V

    goto :goto_0

    .line 43
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->access$600(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :cond_4

    .line 44
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;)Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonListenerCollections;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v0

    invoke-interface {p1, v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonListenerCollections;->onPressedButtonContextMenuDelete(Lde/telekom/epub/business/beans/BeanCollections;)V

    goto :goto_0

    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;->access$700(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :cond_5

    invoke-direct {p0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonClickListener;->onPressedHideFromHomeButton()V

    :cond_5
    :goto_0
    return-void
.end method
