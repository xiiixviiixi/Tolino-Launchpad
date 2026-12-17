.class Lde/telekom/epub/ui/views/KeyboardView$1;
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

    .line 158
    iput-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView$1;->this$0:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 163
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView$1;->this$0:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/KeyboardView;->access$000(Lde/telekom/epub/ui/views/KeyboardView;)Landroid/widget/EditText;

    move-result-object p1

    const-string v0, ""

    if-nez p1, :cond_0

    .line 164
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView$1;->this$0:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/KeyboardView;->access$100(Lde/telekom/epub/ui/views/KeyboardView;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 166
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView$1;->this$0:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/KeyboardView;->access$000(Lde/telekom/epub/ui/views/KeyboardView;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 168
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView$1;->this$0:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/KeyboardView;->access$400(Lde/telekom/epub/ui/views/KeyboardView;)Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
