.class Lde/telekom/epub/ui/manga/RakuActivity$8;
.super Ljava/lang/Object;
.source "RakuActivity.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuActivity;)V
    .registers 2

    .line 204
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$8;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 4

    .line 207
    const/4 p1, 0x3

    if-eq p2, p1, :cond_9

    const/4 p1, 0x6

    if-ne p2, p1, :cond_7

    goto :goto_9

    .line 212
    :cond_7
    const/4 p1, 0x0

    return p1

    .line 209
    :cond_9
    :goto_9
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$8;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuActivity;->doSearch()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/RakuActivity;->access$300(Lde/telekom/epub/ui/manga/RakuActivity;)V

    .line 210
    const/4 p1, 0x1

    return p1
.end method
