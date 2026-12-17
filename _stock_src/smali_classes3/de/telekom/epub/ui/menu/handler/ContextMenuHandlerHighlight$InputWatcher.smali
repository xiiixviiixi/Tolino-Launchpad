.class Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$InputWatcher;
.super Ljava/lang/Object;
.source "ContextMenuHandlerHighlight.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InputWatcher"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$InputWatcher;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$1;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$InputWatcher;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;)V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 65
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$InputWatcher;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->access$100(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 66
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$InputWatcher;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->access$000(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;)Landroid/widget/Button;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setEnabled(Z)V

    goto :goto_0

    .line 68
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$InputWatcher;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->access$000(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;)Landroid/widget/Button;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setEnabled(Z)V

    :goto_0
    return-void
.end method
