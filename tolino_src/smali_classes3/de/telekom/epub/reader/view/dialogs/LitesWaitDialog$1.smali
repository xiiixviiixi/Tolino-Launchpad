.class Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog$1;
.super Ljava/lang/Object;
.source "LitesWaitDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->handleLongWaitDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog$1;->this$0:Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 61
    iget-object v0, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog$1;->this$0:Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;

    invoke-static {v0}, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->access$000(Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 62
    iget-object v0, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog$1;->this$0:Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;

    invoke-static {v0}, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->access$000(Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog$1;->this$0:Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;

    invoke-static {v2}, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->access$200(Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;)Landroid/content/DialogInterface$OnClickListener;

    move-result-object v2

    new-instance v3, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog$1$1;

    invoke-direct {v3, p0}, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog$1$1;-><init>(Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog$1;)V

    invoke-static {v1, v2, v3}, Lde/telekom/epub/reader/view/dialogs/DialogUtil;->getWaitingLongDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->access$102(Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 69
    iget-object v0, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog$1;->this$0:Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;

    invoke-static {v0}, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->access$100(Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_0
    return-void
.end method
