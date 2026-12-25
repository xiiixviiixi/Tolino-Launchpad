.class Lde/telekom/epub/ui/zlib/ZlibActivity$5;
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

    .line 164
    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$5;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 4

    .line 167
    const/4 p1, 0x6

    if-eq p2, p1, :cond_9

    const/4 p1, 0x2

    if-ne p2, p1, :cond_7

    goto :goto_9

    .line 172
    :cond_7
    const/4 p1, 0x0

    return p1

    .line 169
    :cond_9
    :goto_9
    iget-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$5;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # invokes: Lde/telekom/epub/ui/zlib/ZlibActivity;->doLogin()V
    invoke-static {p1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$800(Lde/telekom/epub/ui/zlib/ZlibActivity;)V

    .line 170
    const/4 p1, 0x1

    return p1
.end method
