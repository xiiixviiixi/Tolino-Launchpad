.class Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$HighlightButtonListener;
.super Ljava/lang/Object;
.source "ContextMenuHandlerHighlight.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "HighlightButtonListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$HighlightButtonListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$1;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$HighlightButtonListener;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 33
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$HighlightButtonListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

    invoke-static {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->access$000(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    .line 34
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$HighlightButtonListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->access$100(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 35
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$HighlightButtonListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->access$200(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;Ljava/lang/String;)V

    .line 36
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$HighlightButtonListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

    const/4 v0, 0x1

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->hideMenu(ZZ)V

    .line 37
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$HighlightButtonListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->access$300(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;)Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$OnHightlightChangeListener;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 38
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$HighlightButtonListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->access$300(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;)Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$OnHightlightChangeListener;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$OnHightlightChangeListener;->onChanged()V

    goto :goto_0

    .line 40
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$HighlightButtonListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

    invoke-static {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->access$400(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;)Landroid/widget/Button;

    move-result-object v0

    if-eq p1, v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$HighlightButtonListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

    invoke-static {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->access$500(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_2

    .line 41
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$HighlightButtonListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->access$600(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;)Z

    move-result v0

    invoke-virtual {p1, v1, v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->hideMenu(ZZ)V

    .line 42
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$HighlightButtonListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->access$300(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;)Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$OnHightlightChangeListener;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 43
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$HighlightButtonListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->access$300(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;)Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$OnHightlightChangeListener;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$OnHightlightChangeListener;->onCancle()V

    :cond_2
    :goto_0
    return-void
.end method
