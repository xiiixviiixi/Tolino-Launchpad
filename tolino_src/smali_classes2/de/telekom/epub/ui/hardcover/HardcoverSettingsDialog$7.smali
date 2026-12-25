.class Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$7;
.super Ljava/lang/Object;
.source "HardcoverSettingsDialog.java"

# interfaces
.implements Lde/telekom/epub/ui/hardcover/HardcoverSync$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->startSync()V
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

    .line 193
    iput-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$7;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDone(Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;)V
    .registers 4

    .line 196
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$7;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->busy:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->access$502(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;Z)Z

    .line 197
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$7;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;

    # getter for: Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->access$400(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_5a

    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$7;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;

    # getter for: Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->activity:Landroid/app/Activity;
    invoke-static {v0}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->access$100(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_1b

    goto :goto_5a

    .line 198
    :cond_1b
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$7;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;

    # getter for: Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->syncNowButton:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->access$600(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/hardcover/HardcoverUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 199
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$7;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;

    # getter for: Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->syncNowButton:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->access$600(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_38

    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$7;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;

    # getter for: Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->syncNowButton:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->access$600(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "SYNC NOW"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 200
    :cond_38
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$7;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;

    # getter for: Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->syncDesc:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->access$700(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_54

    if-eqz p1, :cond_54

    .line 201
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$7;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;

    # getter for: Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->syncDesc:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->access$700(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p1, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;->summary:Ljava/lang/String;

    if-nez v1, :cond_4f

    const-string p1, ""

    goto :goto_51

    :cond_4f
    iget-object p1, p1, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;->summary:Ljava/lang/String;

    :goto_51
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 203
    :cond_54
    iget-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$7;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;

    # invokes: Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->updateUi()V
    invoke-static {p1}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->access$200(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)V

    .line 204
    return-void

    .line 197
    :cond_5a
    :goto_5a
    return-void
.end method
