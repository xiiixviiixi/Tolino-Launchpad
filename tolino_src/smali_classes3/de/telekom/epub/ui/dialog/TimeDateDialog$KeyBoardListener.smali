.class Lde/telekom/epub/ui/dialog/TimeDateDialog$KeyBoardListener;
.super Ljava/lang/Object;
.source "TimeDateDialog.java"

# interfaces
.implements Lde/telekom/epub/ui/views/KeyboardView$PagingKeyboardEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/dialog/TimeDateDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "KeyBoardListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/dialog/TimeDateDialog;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$KeyBoardListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/dialog/TimeDateDialog;Lde/telekom/epub/ui/dialog/TimeDateDialog$1;)V
    .locals 0

    .line 136
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/TimeDateDialog$KeyBoardListener;-><init>(Lde/telekom/epub/ui/dialog/TimeDateDialog;)V

    return-void
.end method


# virtual methods
.method public onPagingKeyboardCanceled()V
    .locals 2

    .line 140
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$KeyBoardListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    const/4 v1, 0x1

    invoke-static {v0, v1, v1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$100(Lde/telekom/epub/ui/dialog/TimeDateDialog;ZZ)V

    return-void
.end method

.method public onPagingKeyboardInputEntered(I)V
    .locals 3

    const/4 p1, 0x1

    .line 148
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$KeyBoardListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$700(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$KeyBoardListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$300(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object v1

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$KeyBoardListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$700(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$KeyBoardListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$200(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object v1

    if-ne v0, v1, :cond_1

    .line 149
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$KeyBoardListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$300(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 150
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$KeyBoardListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$200(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 151
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$KeyBoardListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v2, v0, v1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$900(Lde/telekom/epub/ui/dialog/TimeDateDialog;II)I

    move-result v0

    .line 152
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$KeyBoardListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$400(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 153
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$KeyBoardListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$400(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 155
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$KeyBoardListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$100(Lde/telekom/epub/ui/dialog/TimeDateDialog;ZZ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 157
    :catch_0
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$KeyBoardListener;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v0, p1, p1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$100(Lde/telekom/epub/ui/dialog/TimeDateDialog;ZZ)V

    :goto_0
    return-void
.end method
