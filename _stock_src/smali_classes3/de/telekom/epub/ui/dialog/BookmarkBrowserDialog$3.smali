.class Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$3;
.super Ljava/lang/Object;
.source "BookmarkBrowserDialog.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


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

    .line 267
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$3;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x6

    if-ne p2, p1, :cond_0

    .line 272
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$3;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$1300(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->access$1400(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;)V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
