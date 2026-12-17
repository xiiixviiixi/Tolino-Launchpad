.class Lde/telekom/epub/ui/views/KeyboardView$OnNumberKeyPressedClickListener;
.super Ljava/lang/Object;
.source "KeyboardView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/views/KeyboardView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OnNumberKeyPressedClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/views/KeyboardView;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/views/KeyboardView;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView$OnNumberKeyPressedClickListener;->this$0:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/views/KeyboardView;Lde/telekom/epub/ui/views/KeyboardView$1;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/KeyboardView$OnNumberKeyPressedClickListener;-><init>(Lde/telekom/epub/ui/views/KeyboardView;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 31
    instance-of v0, p1, Landroid/widget/Button;

    if-eqz v0, :cond_5

    .line 32
    iget-object v0, p0, Lde/telekom/epub/ui/views/KeyboardView$OnNumberKeyPressedClickListener;->this$0:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/KeyboardView;->access$000(Lde/telekom/epub/ui/views/KeyboardView;)Landroid/widget/EditText;

    move-result-object v0

    if-nez v0, :cond_0

    .line 34
    iget-object v0, p0, Lde/telekom/epub/ui/views/KeyboardView$OnNumberKeyPressedClickListener;->this$0:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/KeyboardView;->access$100(Lde/telekom/epub/ui/views/KeyboardView;)Landroid/widget/EditText;

    move-result-object v0

    .line 36
    :cond_0
    check-cast p1, Landroid/widget/Button;

    .line 37
    invoke-virtual {p1}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 39
    iget-object v1, p0, Lde/telekom/epub/ui/views/KeyboardView$OnNumberKeyPressedClickListener;->this$0:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-static {v1}, Lde/telekom/epub/ui/views/KeyboardView;->access$200(Lde/telekom/epub/ui/views/KeyboardView;)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_2

    iget-object v1, p0, Lde/telekom/epub/ui/views/KeyboardView$OnNumberKeyPressedClickListener;->this$0:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-static {v1}, Lde/telekom/epub/ui/views/KeyboardView;->access$300(Lde/telekom/epub/ui/views/KeyboardView;)I

    move-result v1

    if-eq v1, v2, :cond_1

    goto :goto_0

    .line 45
    :cond_1
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->append(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 40
    :cond_2
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 41
    iget-object v2, p0, Lde/telekom/epub/ui/views/KeyboardView$OnNumberKeyPressedClickListener;->this$0:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-static {v2}, Lde/telekom/epub/ui/views/KeyboardView;->access$200(Lde/telekom/epub/ui/views/KeyboardView;)I

    move-result v2

    if-gt v1, v2, :cond_3

    .line 42
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->append(Ljava/lang/CharSequence;)V

    .line 48
    :cond_3
    :goto_1
    invoke-virtual {v0}, Landroid/widget/EditText;->length()I

    move-result p1

    if-nez p1, :cond_4

    .line 49
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView$OnNumberKeyPressedClickListener;->this$0:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/KeyboardView;->access$400(Lde/telekom/epub/ui/views/KeyboardView;)Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2

    .line 51
    :cond_4
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView$OnNumberKeyPressedClickListener;->this$0:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/KeyboardView;->access$400(Lde/telekom/epub/ui/views/KeyboardView;)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_5
    :goto_2
    return-void
.end method
