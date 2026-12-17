.class Lde/telekom/epub/lcp/care/CareLoginDialog$1;
.super Ljava/lang/Object;
.source "CareLoginDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/lcp/care/CareLoginDialog;->initViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/lcp/care/CareLoginDialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/lcp/care/CareLoginDialog;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lde/telekom/epub/lcp/care/CareLoginDialog$1;->this$0:Lde/telekom/epub/lcp/care/CareLoginDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 65
    iget-object v0, p0, Lde/telekom/epub/lcp/care/CareLoginDialog$1;->this$0:Lde/telekom/epub/lcp/care/CareLoginDialog;

    invoke-static {v0}, Lde/telekom/epub/lcp/care/CareLoginDialog;->access$000(Lde/telekom/epub/lcp/care/CareLoginDialog;)Landroid/widget/EditText;

    move-result-object v0

    check-cast p1, Landroid/widget/CheckBox;

    .line 66
    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x90

    goto :goto_0

    :cond_0
    const/16 p1, 0x80

    :goto_0
    or-int/lit8 p1, p1, 0x1

    .line 65
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setInputType(I)V

    .line 68
    iget-object p1, p0, Lde/telekom/epub/lcp/care/CareLoginDialog$1;->this$0:Lde/telekom/epub/lcp/care/CareLoginDialog;

    invoke-static {p1}, Lde/telekom/epub/lcp/care/CareLoginDialog;->access$000(Lde/telekom/epub/lcp/care/CareLoginDialog;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result p1

    .line 69
    iget-object v0, p0, Lde/telekom/epub/lcp/care/CareLoginDialog$1;->this$0:Lde/telekom/epub/lcp/care/CareLoginDialog;

    invoke-static {v0}, Lde/telekom/epub/lcp/care/CareLoginDialog;->access$000(Lde/telekom/epub/lcp/care/CareLoginDialog;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSelection(I)V

    return-void
.end method
