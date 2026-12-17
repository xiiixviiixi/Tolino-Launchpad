.class Lde/telekom/epub/ui/views/KeyboardView$2;
.super Ljava/lang/Object;
.source "KeyboardView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/views/KeyboardView;->initListener(Lde/telekom/epub/ui/views/KeyboardView$OnNumberKeyPressedClickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/views/KeyboardView;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/views/KeyboardView;)V
    .locals 0

    .line 173
    iput-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView$2;->this$0:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 177
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView$2;->this$0:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/KeyboardView;->checkAndSetRightValues()V

    .line 178
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView$2;->this$0:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/KeyboardView;->access$000(Lde/telekom/epub/ui/views/KeyboardView;)Landroid/widget/EditText;

    move-result-object p1

    if-nez p1, :cond_0

    .line 180
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView$2;->this$0:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/KeyboardView;->access$100(Lde/telekom/epub/ui/views/KeyboardView;)Landroid/widget/EditText;

    move-result-object p1

    .line 182
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/KeyboardView$2;->this$0:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/KeyboardView;->access$600(Lde/telekom/epub/ui/views/KeyboardView;)Lde/telekom/epub/ui/views/KeyboardView$PagingKeyboardEventListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 183
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 184
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 186
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 187
    iget-object v0, p0, Lde/telekom/epub/ui/views/KeyboardView$2;->this$0:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/KeyboardView;->access$600(Lde/telekom/epub/ui/views/KeyboardView;)Lde/telekom/epub/ui/views/KeyboardView$PagingKeyboardEventListener;

    move-result-object v0

    invoke-interface {v0, p1}, Lde/telekom/epub/ui/views/KeyboardView$PagingKeyboardEventListener;->onPagingKeyboardInputEntered(I)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 189
    invoke-virtual {p1}, Ljava/lang/NumberFormatException;->getMessage()Ljava/lang/String;

    move-result-object p1

    const-string v0, "KeyboardView"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView$2;->this$0:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/KeyboardView;->access$100(Lde/telekom/epub/ui/views/KeyboardView;)Landroid/widget/EditText;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 192
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView$2;->this$0:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/KeyboardView;->access$400(Lde/telekom/epub/ui/views/KeyboardView;)Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    return-void
.end method
