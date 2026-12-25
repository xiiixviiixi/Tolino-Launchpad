.class Lde/telekom/epub/ui/zlib/ZlibActivity$7;
.super Ljava/lang/Object;
.source "ZlibActivity.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/zlib/ZlibActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/zlib/ZlibActivity;)V
    .registers 2

    .line 185
    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$7;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 4

    .line 188
    const/4 p1, 0x3

    if-eq p2, p1, :cond_9

    const/4 p1, 0x6

    if-ne p2, p1, :cond_7

    goto :goto_9

    .line 193
    :cond_7
    const/4 p1, 0x0

    return p1

    .line 190
    :cond_9
    :goto_9
    iget-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$7;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # invokes: Lde/telekom/epub/ui/zlib/ZlibActivity;->doSearch()V
    invoke-static {p1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$900(Lde/telekom/epub/ui/zlib/ZlibActivity;)V

    .line 191
    const/4 p1, 0x1

    return p1
.end method
