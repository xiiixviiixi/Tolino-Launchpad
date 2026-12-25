.class Lde/telekom/epub/ui/zlib/ZlibSettingsDialog$2;
.super Ljava/lang/Object;
.source "ZlibSettingsDialog.java"

# interfaces
.implements Landroid/widget/PopupWindow$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->open()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;)V
    .registers 2

    .line 79
    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog$2;->this$0:Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss()V
    .registers 4

    .line 82
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog$2;->this$0:Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->rootView:Landroid/view/View;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->access$202(Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;Landroid/view/View;)Landroid/view/View;

    .line 83
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog$2;->this$0:Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->onChanged:Ljava/lang/Runnable;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->access$300(Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;)Ljava/lang/Runnable;

    move-result-object v0

    if-eqz v0, :cond_22

    .line 84
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog$2;->this$0:Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->onChanged:Ljava/lang/Runnable;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->access$300(Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;)Ljava/lang/Runnable;

    move-result-object v0

    .line 85
    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog$2;->this$0:Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->activity:Landroid/app/Activity;
    invoke-static {v1}, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->access$000(Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;)Landroid/app/Activity;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog$2$1;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog$2$1;-><init>(Lde/telekom/epub/ui/zlib/ZlibSettingsDialog$2;Ljava/lang/Runnable;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 92
    :cond_22
    return-void
.end method
