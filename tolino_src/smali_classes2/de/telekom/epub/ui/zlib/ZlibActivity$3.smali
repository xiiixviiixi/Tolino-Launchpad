.class Lde/telekom/epub/ui/zlib/ZlibActivity$3;
.super Ljava/lang/Object;
.source "ZlibActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 134
    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$3;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 137
    iget-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$3;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # invokes: Lde/telekom/epub/ui/zlib/ZlibActivity;->hideKeyboard()V
    invoke-static {p1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$000(Lde/telekom/epub/ui/zlib/ZlibActivity;)V

    .line 138
    iget-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$3;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    new-instance v0, Lde/telekom/epub/ui/zlib/ZlibActivity$3$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/zlib/ZlibActivity$3$1;-><init>(Lde/telekom/epub/ui/zlib/ZlibActivity$3;)V

    invoke-static {p1, v0}, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->show(Landroid/app/Activity;Ljava/lang/Runnable;)V

    .line 152
    return-void
.end method
