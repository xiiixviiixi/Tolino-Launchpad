.class Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$7;
.super Ljava/lang/Object;
.source "AddLocalFilesActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->onProgressChanged()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;)V
    .locals 0

    .line 298
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$7;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    .line 304
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$7;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->getTotalLength()J

    move-result-wide v0

    long-to-int v1, v0

    const/4 v0, 0x0

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 306
    iget-object v3, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$7;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    const v4, 0x7f0e007f

    invoke-virtual {v3, v4}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 307
    iget-object v4, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$7;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v4, v4, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    const v5, 0x7f0e007d

    invoke-virtual {v4, v5}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    .line 309
    :cond_0
    iget-object v3, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$7;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    const v4, 0x7f0e007e

    invoke-virtual {v3, v4}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 310
    iget-object v4, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$7;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v4, v4, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    const v5, 0x7f0e007c

    .line 311
    invoke-virtual {v4, v5}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-array v5, v2, [Ljava/lang/Object;

    .line 312
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v0

    .line 310
    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    :goto_0
    move-object v6, v3

    move-object v7, v4

    .line 314
    iget-object v3, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$7;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {v3}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$300(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    .line 315
    iget-object v3, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$7;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {v3}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$300(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->isIndeterminate()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 316
    iget-object v3, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$7;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {v3}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$300(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v3

    invoke-virtual {v3, v2}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setDeterminate(Z)V

    .line 317
    iget-object v3, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$7;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {v3}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$300(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v3

    invoke-virtual {v3, v4}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setProgressInformation(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 319
    :cond_1
    iget-object v3, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$7;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {v3}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$300(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v3

    invoke-virtual {v3, v6}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 320
    iget-object v3, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$7;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {v3}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$300(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v3

    invoke-virtual {v3, v7}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setDeterminateMessage(Ljava/lang/String;)V

    .line 321
    iget-object v3, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$7;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {v3}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$300(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v3

    invoke-virtual {v3, v2}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->showProgressText(Z)V

    .line 322
    iget-object v2, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$7;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$300(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v2

    invoke-virtual {v2, v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->showProgressAsFileSize(Z)V

    goto :goto_1

    .line 324
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$7;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$7;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v5, v2, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    const/4 v8, 0x0

    const/4 v9, 0x1

    new-instance v10, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddFilesDialogCancelListener;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$7;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-direct {v10, v2, v4}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddFilesDialogCancelListener;-><init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;Lde/telekom/epub/ui/activities/AddLocalFilesActivity$1;)V

    const/4 v11, 0x0

    invoke-static/range {v5 .. v11}, Lde/telekom/epub/ui/dialog/DialogFactory;->createCustomProgressDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZLandroid/content/DialogInterface$OnCancelListener;Lde/telekom/epub/business/beans/BeanDeliverable;)Landroid/app/Dialog;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    invoke-static {v0, v2}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$302(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;Lde/telekom/epub/ui/dialog/TelekomProgressDialog;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    .line 327
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$7;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$300(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->useProgressOnEachItemStepSize()V

    .line 328
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$7;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$300(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->show()V

    .line 330
    :goto_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$7;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$300(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setMax(I)V

    .line 331
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$7;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$300(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$7;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->getProgress()J

    move-result-wide v1

    long-to-int v2, v1

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setProgress(I)V

    return-void
.end method
