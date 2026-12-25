.class Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$6;
.super Ljava/lang/Object;
.source "HardcoverSettingsDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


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

    .line 116
    iput-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$6;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .registers 3

    .line 119
    iget-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$6;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;

    const/4 v0, 0x0

    # setter for: Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->rootView:Landroid/view/View;
    invoke-static {p1, v0}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->access$402(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;Landroid/view/View;)Landroid/view/View;

    .line 120
    return-void
.end method
