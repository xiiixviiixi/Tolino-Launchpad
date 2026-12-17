.class Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$UrlInputFieldTextWatcher;
.super Ljava/lang/Object;
.source "BookmarkBrowserDialog.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "UrlInputFieldTextWatcher"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)V
    .locals 0

    .line 105
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$UrlInputFieldTextWatcher;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$1;)V
    .locals 0

    .line 105
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$UrlInputFieldTextWatcher;-><init>(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)V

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

    .line 119
    iget-object p2, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$UrlInputFieldTextWatcher;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {p2}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$800(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Z

    move-result p2

    const/4 p3, 0x0

    if-eqz p2, :cond_0

    .line 120
    iget-object p2, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$UrlInputFieldTextWatcher;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {p2, p3}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$802(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;Z)Z

    .line 121
    iget-object p2, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$UrlInputFieldTextWatcher;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {p2}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$1100(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Landroid/widget/LinearLayout;

    move-result-object p2

    const/16 p4, 0x8

    invoke-virtual {p2, p4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 123
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_1

    .line 124
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$UrlInputFieldTextWatcher;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$300(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Landroid/widget/Button;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setEnabled(Z)V

    goto :goto_0

    .line 126
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$UrlInputFieldTextWatcher;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$300(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Landroid/widget/Button;

    move-result-object p1

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setEnabled(Z)V

    :goto_0
    return-void
.end method
