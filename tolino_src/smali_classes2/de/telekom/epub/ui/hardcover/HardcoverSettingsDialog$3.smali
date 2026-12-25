.class Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$3;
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

    .line 84
    iput-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$3;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 87
    iget-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$3;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;

    # getter for: Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->activity:Landroid/app/Activity;
    invoke-static {p1}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->access$100(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)Landroid/app/Activity;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$3;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;

    # getter for: Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->activity:Landroid/app/Activity;
    invoke-static {v0}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->access$100(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->syncUnread(Landroid/content/Context;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p1, v0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->setSyncUnread(Landroid/content/Context;Z)V

    .line 88
    iget-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$3;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;

    # invokes: Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->updateUi()V
    invoke-static {p1}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->access$200(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)V

    .line 89
    return-void
.end method
