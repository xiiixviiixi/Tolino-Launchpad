.class Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;
.super Ljava/lang/Object;
.source "AddLocalFilesActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->onCallFinished(Lde/telekom/epub/business/beans/BeanResultDataImport;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

.field final synthetic val$dialogMessage:Ljava/lang/StringBuilder;

.field final synthetic val$dialogTitle:Ljava/lang/String;

.field final synthetic val$finalDialogImage:I

.field final synthetic val$finalNegativeButtonListener:Landroid/content/DialogInterface$OnClickListener;

.field final synthetic val$finalNegativeButtonText:Ljava/lang/String;

.field final synthetic val$finalPositiveButtonListener:Landroid/content/DialogInterface$OnClickListener;

.field final synthetic val$finalPositiveButtonText:Ljava/lang/String;

.field final synthetic val$isTwoButtonDialog:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;ZLjava/lang/String;Ljava/lang/StringBuilder;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;I)V
    .locals 0

    .line 215
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->val$isTwoButtonDialog:Z

    iput-object p3, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->val$dialogTitle:Ljava/lang/String;

    iput-object p4, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->val$dialogMessage:Ljava/lang/StringBuilder;

    iput-object p5, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->val$finalPositiveButtonText:Ljava/lang/String;

    iput-object p6, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->val$finalPositiveButtonListener:Landroid/content/DialogInterface$OnClickListener;

    iput-object p7, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->val$finalNegativeButtonText:Ljava/lang/String;

    iput-object p8, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->val$finalNegativeButtonListener:Landroid/content/DialogInterface$OnClickListener;

    iput p9, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->val$finalDialogImage:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 14

    .line 219
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->hideProgressDialog()V

    .line 221
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->val$isTwoButtonDialog:Z

    if-nez v0, :cond_0

    .line 222
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v1, v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->val$dialogTitle:Ljava/lang/String;

    const/4 v3, 0x0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->val$dialogMessage:Ljava/lang/StringBuilder;

    .line 223
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    iget-object v6, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->val$finalPositiveButtonText:Ljava/lang/String;

    iget-object v7, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->val$finalPositiveButtonListener:Landroid/content/DialogInterface$OnClickListener;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 222
    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    goto :goto_0

    .line 226
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v1, v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->val$dialogTitle:Ljava/lang/String;

    const/4 v3, 0x0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->val$dialogMessage:Ljava/lang/StringBuilder;

    .line 227
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    iget-object v6, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->val$finalPositiveButtonText:Ljava/lang/String;

    iget-object v7, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->val$finalNegativeButtonText:Ljava/lang/String;

    iget-object v8, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->val$finalPositiveButtonListener:Landroid/content/DialogInterface$OnClickListener;

    iget-object v9, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->val$finalNegativeButtonListener:Landroid/content/DialogInterface$OnClickListener;

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    .line 226
    invoke-static/range {v1 .. v13}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 231
    :goto_0
    iget v1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->val$finalDialogImage:I

    if-eqz v1, :cond_1

    .line 232
    move-object v2, v0

    check-cast v2, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    invoke-virtual {v2, v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setDialogImage(I)V

    .line 234
    :cond_1
    move-object v1, v0

    check-cast v1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setSubmessageGravity(I)V

    .line 236
    new-instance v1, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5$1;-><init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 246
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_3

    const/4 v1, 0x0

    .line 247
    invoke-static {v1}, Lde/telekom/epub/application/Globals;->isHotelMode(Z)Z

    move-result v1

    if-nez v1, :cond_2

    .line 248
    invoke-static {}, Lde/telekom/epub/application/Globals;->unlockFileSystemEvents()V

    .line 250
    :cond_2
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_3
    return-void
.end method
