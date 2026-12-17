.class Lde/telekom/epub/ui/activities/LoginActivity$2;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/LoginActivity;->handleErrors(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/LoginActivity;

.field final synthetic val$fail:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/LoginActivity;Ljava/lang/Throwable;)V
    .locals 0

    .line 666
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$2;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/LoginActivity$2;->val$fail:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 670
    new-instance v0, Lde/telekom/epub/ui/activities/LoginActivity$2$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/LoginActivity$2$1;-><init>(Lde/telekom/epub/ui/activities/LoginActivity$2;)V

    .line 682
    iget-object v1, p0, Lde/telekom/epub/ui/activities/LoginActivity$2;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/LoginActivity;->hideProgressDialog()V

    .line 684
    iget-object v1, p0, Lde/telekom/epub/ui/activities/LoginActivity$2;->val$fail:Ljava/lang/Throwable;

    instance-of v2, v1, Lde/telekom/epub/business/exceptions/BackendWrongUserException;

    if-eqz v2, :cond_0

    .line 685
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$2;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/LoginActivity$WrongUserDialogListener;

    const/4 v2, 0x1

    invoke-direct {v1, v0, v2}, Lde/telekom/epub/ui/activities/LoginActivity$WrongUserDialogListener;-><init>(Lde/telekom/epub/ui/activities/LoginActivity;Z)V

    new-instance v2, Lde/telekom/epub/ui/activities/LoginActivity$WrongUserDialogListener;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/LoginActivity$2;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4}, Lde/telekom/epub/ui/activities/LoginActivity$WrongUserDialogListener;-><init>(Lde/telekom/epub/ui/activities/LoginActivity;Z)V

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/dialog/DialogFactory;->createBackendWrongUserExceptionDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    goto :goto_0

    .line 687
    :cond_0
    instance-of v2, v1, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    if-eqz v2, :cond_1

    .line 688
    iget-object v2, p0, Lde/telekom/epub/ui/activities/LoginActivity$2;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    const/4 v3, 0x0

    invoke-static {v1, v2, v3, v0}, Lde/telekom/epub/ui/dialog/DialogFactory;->createExceptionTwoButtonDialog(Ljava/lang/Throwable;Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    goto :goto_0

    .line 691
    :cond_1
    iget-object v2, p0, Lde/telekom/epub/ui/activities/LoginActivity$2;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v1, v2, v0}, Lde/telekom/epub/ui/dialog/DialogFactory;->createExceptionDialog(Ljava/lang/Throwable;Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 693
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/LoginActivity$2;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/LoginActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_2

    .line 694
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_2
    return-void
.end method
