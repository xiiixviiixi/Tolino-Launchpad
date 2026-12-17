.class Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "TimeDateDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/dialog/TimeDateDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InputClickGestureListener"
.end annotation


# instance fields
.field private currentInput:Landroid/widget/EditText;

.field final synthetic this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/dialog/TimeDateDialog;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/dialog/TimeDateDialog;Lde/telekom/epub/ui/dialog/TimeDateDialog$1;)V
    .locals 0

    .line 78
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;-><init>(Lde/telekom/epub/ui/dialog/TimeDateDialog;)V

    return-void
.end method


# virtual methods
.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 85
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$700(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$700(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->currentInput:Landroid/widget/EditText;

    if-eq p1, v0, :cond_0

    .line 86
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$000(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Lde/telekom/epub/ui/views/KeyboardView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/KeyboardView;->checkAndSetRightValues()V

    .line 88
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$700(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    .line 89
    invoke-static {p1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$700(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$700(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 90
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$700(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$800(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 93
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->currentInput:Landroid/widget/EditText;

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$400(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object v0

    if-eq p1, v0, :cond_4

    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    .line 94
    invoke-static {p1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$700(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$300(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object v0

    if-eq p1, v0, :cond_3

    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$700(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$200(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object v0

    if-ne p1, v0, :cond_4

    .line 95
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$300(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 96
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$200(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 97
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v1, p1, v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$900(Lde/telekom/epub/ui/dialog/TimeDateDialog;II)I

    move-result p1

    .line 98
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$400(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 99
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$400(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 102
    :cond_4
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->currentInput:Landroid/widget/EditText;

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$702(Lde/telekom/epub/ui/dialog/TimeDateDialog;Landroid/widget/EditText;)Landroid/widget/EditText;

    .line 103
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$700(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$802(Lde/telekom/epub/ui/dialog/TimeDateDialog;Ljava/lang/String;)Ljava/lang/String;

    const/4 p1, -0x1

    .line 107
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->currentInput:Landroid/widget/EditText;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$400(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_6

    .line 108
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$300(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    .line 109
    invoke-static {v1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$200(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 108
    invoke-static {p1, v0, v1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$900(Lde/telekom/epub/ui/dialog/TimeDateDialog;II)I

    move-result p1

    :cond_5
    :goto_0
    const/4 v0, 0x1

    goto :goto_2

    .line 110
    :cond_6
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->currentInput:Landroid/widget/EditText;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$300(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object v1

    if-ne v0, v1, :cond_7

    const/16 p1, 0xc

    goto :goto_0

    .line 112
    :cond_7
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->currentInput:Landroid/widget/EditText;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$200(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object v1

    if-ne v0, v1, :cond_8

    const/16 p1, 0x834

    const/16 v0, 0x7b2

    goto :goto_2

    .line 115
    :cond_8
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->currentInput:Landroid/widget/EditText;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$500(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object v1

    if-ne v0, v1, :cond_9

    const/16 p1, 0x17

    :goto_1
    const/4 v0, 0x0

    goto :goto_2

    .line 118
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->currentInput:Landroid/widget/EditText;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$600(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object v1

    if-ne v0, v1, :cond_5

    const/16 p1, 0x3b

    goto :goto_1

    .line 122
    :goto_2
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$000(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Lde/telekom/epub/ui/views/KeyboardView;

    move-result-object v1

    iget-object v4, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v4}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$700(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object v4

    invoke-virtual {v1, v4}, Lde/telekom/epub/ui/views/KeyboardView;->setExternalInput(Landroid/widget/EditText;)V

    .line 123
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$000(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Lde/telekom/epub/ui/views/KeyboardView;

    move-result-object v1

    invoke-virtual {v1, v3}, Lde/telekom/epub/ui/views/KeyboardView;->setVisibility(I)V

    .line 124
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$000(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Lde/telekom/epub/ui/views/KeyboardView;

    move-result-object v1

    invoke-virtual {v1, p1}, Lde/telekom/epub/ui/views/KeyboardView;->setMax(I)V

    .line 125
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$000(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Lde/telekom/epub/ui/views/KeyboardView;

    move-result-object p1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/KeyboardView;->setMin(I)V

    .line 126
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$700(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$1000(Lde/telekom/epub/ui/dialog/TimeDateDialog;Landroid/widget/EditText;)V

    return v2
.end method

.method public setInputView(Landroid/view/View;)V
    .locals 0

    .line 132
    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;->currentInput:Landroid/widget/EditText;

    return-void
.end method
