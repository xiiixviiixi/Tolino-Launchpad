.class Lde/telekom/epub/ui/zlib/ZlibSettingsDialog$1;
.super Ljava/lang/Object;
.source "ZlibSettingsDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 60
    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog$1;->this$0:Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 63
    iget-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog$1;->this$0:Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->activity:Landroid/app/Activity;
    invoke-static {p1}, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->access$000(Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;)Landroid/app/Activity;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/ui/zlib/ZlibPrefs;->signOut(Landroid/content/Context;)V

    .line 64
    iget-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog$1;->this$0:Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;

    # invokes: Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->dismiss()V
    invoke-static {p1}, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->access$100(Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;)V

    .line 65
    return-void
.end method
