.class Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary$ContextMenuButtonClickListener;
.super Ljava/lang/Object;
.source "ContextMenuHandlerForSkotiLibrary.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ContextMenuButtonClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary$1;)V
    .locals 0

    .line 62
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary$ContextMenuButtonClickListener;-><init>(Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;)V

    return-void
.end method


# virtual methods
.method public synthetic lambda$onClick$0$ContextMenuHandlerForSkotiLibrary$ContextMenuButtonClickListener(Ljava/lang/Boolean;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 72
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->access$800(Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 66
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;

    invoke-virtual {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->hideMenu()Z

    .line 68
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 69
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->access$100(Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    goto :goto_0

    .line 70
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->access$300(Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 71
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->access$400(Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;)Landroid/app/Activity;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnection(Landroid/app/Activity;Z)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/ui/handler/-$$Lambda$ContextMenuHandlerForSkotiLibrary$ContextMenuButtonClickListener$zImapFiKyCH-pmKOQ_UlWaRidnc;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/handler/-$$Lambda$ContextMenuHandlerForSkotiLibrary$ContextMenuButtonClickListener$zImapFiKyCH-pmKOQ_UlWaRidnc;-><init>(Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary$ContextMenuButtonClickListener;)V

    sget-object v1, Lde/telekom/epub/ui/handler/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;->INSTANCE:Lde/telekom/epub/ui/handler/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;

    .line 72
    invoke-virtual {p1, v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    .line 73
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->access$500(Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;Lio/reactivex/rxjava3/disposables/Disposable;)V

    goto :goto_0

    .line 74
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->access$600(Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :cond_2

    .line 76
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->access$700(Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;)Lde/telekom/epub/skoti/library/SkotiPresenter;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->access$100(Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getSkotiStableBookId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->returnBook(Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method
