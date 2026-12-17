.class Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonClickListener;
.super Ljava/lang/Object;
.source "OverflowMenuHandlerLibraryForDeliverables.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OverflowMenuButtonClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$1;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonClickListener;-><init>(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 44
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;

    invoke-virtual {v0}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->hideMenu()Z

    .line 45
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->access$000(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 46
    iget-object p1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->access$100(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;->onPressedOverflowMenuButtonDownload()V

    goto/16 :goto_0

    .line 47
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->access$200(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 48
    iget-object p1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->access$100(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;->onPressedOverflowMenuButtonUpload()V

    goto :goto_0

    .line 49
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->access$300(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_2

    .line 50
    iget-object p1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->access$100(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;->onPressedOverflowMenuButtonShare()V

    goto :goto_0

    .line 51
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->access$400(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_3

    .line 52
    iget-object p1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->access$100(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;->onPressedOverflowMenuButtonDelete()V

    goto :goto_0

    .line 53
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->access$500(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_4

    .line 54
    iget-object p1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->access$100(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;->onPressedOverflowMenuButtonAddToCollection()V

    goto :goto_0

    .line 55
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->access$600(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_5

    .line 56
    iget-object p1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->access$100(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;->onPressedOverflowMenuButtonRemoveFromCollection()V

    goto :goto_0

    .line 57
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->access$700(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_6

    .line 58
    iget-object p1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->access$100(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;->onPressedOverflowMenuButtonAddToCollectionFinishedReading()V

    goto :goto_0

    .line 59
    :cond_6
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->access$800(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_7

    .line 60
    iget-object p1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->access$100(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;->onPressedOverflowMenuButtonRemoveFromCollectionFinishedReading()V

    :cond_7
    :goto_0
    return-void
.end method
