.class Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$4;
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

    .line 93
    iput-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$4;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 96
    iget-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$4;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;

    # getter for: Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->activity:Landroid/app/Activity;
    invoke-static {p1}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->access$100(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)Landroid/app/Activity;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->privacy(Landroid/content/Context;)I

    move-result p1

    const/4 v0, 0x1

    add-int/2addr p1, v0

    .line 97
    const/4 v1, 0x3

    if-le p1, v1, :cond_10

    goto :goto_11

    :cond_10
    move v0, p1

    .line 98
    :goto_11
    iget-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$4;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;

    # getter for: Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->activity:Landroid/app/Activity;
    invoke-static {p1}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->access$100(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)Landroid/app/Activity;

    move-result-object p1

    invoke-static {p1, v0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->setPrivacy(Landroid/content/Context;I)V

    .line 99
    iget-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$4;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;

    # invokes: Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->updateUi()V
    invoke-static {p1}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->access$200(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)V

    .line 100
    return-void
.end method
