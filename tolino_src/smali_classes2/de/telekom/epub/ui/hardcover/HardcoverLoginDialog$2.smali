.class Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;
.super Ljava/lang/Object;
.source "HardcoverLoginDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->open()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;

.field final synthetic val$status:Landroid/widget/TextView;

.field final synthetic val$submit:Landroid/widget/TextView;

.field final synthetic val$tokenInput:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 69
    iput-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;

    iput-object p2, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;->val$tokenInput:Landroid/widget/EditText;

    iput-object p3, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;->val$status:Landroid/widget/TextView;

    iput-object p4, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;->val$submit:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .line 72
    iget-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;->val$tokenInput:Landroid/widget/EditText;

    if-nez p1, :cond_7

    const-string p1, ""

    goto :goto_13

    .line 73
    :cond_7
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 74
    :goto_13
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_23

    .line 75
    iget-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;->val$status:Landroid/widget/TextView;

    if-eqz p1, :cond_22

    const-string v0, "Paste your Hardcover API token first."

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 76
    :cond_22
    return-void

    .line 78
    :cond_23
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;

    # getter for: Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->busy:Z
    invoke-static {v0}, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->access$100(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;)Z

    move-result v0

    if-eqz v0, :cond_2c

    return-void

    .line 79
    :cond_2c
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;

    const/4 v1, 0x1

    # setter for: Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->busy:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->access$102(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;Z)Z

    .line 80
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;->val$submit:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lde/telekom/epub/ui/hardcover/HardcoverUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 81
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;->val$status:Landroid/widget/TextView;

    if-eqz v0, :cond_41

    const-string v3, "Checking token..."

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 83
    :cond_41
    :try_start_41
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;

    # getter for: Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->activity:Landroid/app/Activity;
    invoke-static {v0}, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->access$200(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;)Landroid/app/Activity;

    move-result-object v0

    const-string v3, "input_method"

    .line 84
    invoke-virtual {v0, v3}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 85
    if-eqz v0, :cond_5c

    iget-object v3, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;->val$tokenInput:Landroid/widget/EditText;

    if-eqz v3, :cond_5c

    .line 86
    invoke-virtual {v3}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_5c
    .catchall {:try_start_41 .. :try_end_5c} :catchall_5d

    .line 89
    :cond_5c
    goto :goto_5e

    .line 88
    :catchall_5d
    move-exception v0

    .line 90
    :goto_5e
    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;

    invoke-direct {v2, p0, p1}, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;-><init>(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;Ljava/lang/String;)V

    const-string p1, "HardcoverLogin"

    invoke-direct {v0, v2, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 128
    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 129
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 130
    return-void
.end method
