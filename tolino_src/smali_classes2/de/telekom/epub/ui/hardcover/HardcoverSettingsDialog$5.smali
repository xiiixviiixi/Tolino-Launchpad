.class Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$5;
.super Ljava/lang/Object;
.source "HardcoverSettingsDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->open()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)V
    .registers 2

    .line 104
    iput-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$5;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 107
    iget-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$5;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;

    # invokes: Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->startSync()V
    invoke-static {p1}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->access$300(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)V

    .line 108
    return-void
.end method
