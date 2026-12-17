.class Lde/telekom/epub/ui/views/KeyboardView$3;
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

    .line 198
    iput-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView$3;->this$0:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 202
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView$3;->this$0:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/KeyboardView;->access$000(Lde/telekom/epub/ui/views/KeyboardView;)Landroid/widget/EditText;

    move-result-object p1

    if-nez p1, :cond_0

    .line 204
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView$3;->this$0:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/KeyboardView;->access$100(Lde/telekom/epub/ui/views/KeyboardView;)Landroid/widget/EditText;

    move-result-object p1

    .line 206
    :cond_0
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1

    .line 207
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 208
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 207
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 209
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setSelection(I)V

    .line 211
    :cond_1
    invoke-virtual {p1}, Landroid/widget/EditText;->length()I

    move-result p1

    if-nez p1, :cond_2

    .line 212
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView$3;->this$0:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/KeyboardView;->access$400(Lde/telekom/epub/ui/views/KeyboardView;)Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    return-void
.end method
