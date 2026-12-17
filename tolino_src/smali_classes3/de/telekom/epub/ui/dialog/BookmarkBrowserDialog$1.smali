.class Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$1;
.super Ljava/lang/Object;
.source "BookmarkBrowserDialog.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->initInputFields()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)V
    .locals 0

    .line 213
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$1;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 218
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$1;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$400(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Landroid/view/View;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 219
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$1;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$500(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Landroid/widget/EditText;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$1;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {p2}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$500(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Landroid/widget/EditText;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/EditText;->length()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setSelection(I)V

    goto :goto_0

    .line 221
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$1;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$400(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Landroid/view/View;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method
