.class Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4;
.super Ljava/lang/Object;
.source "OpenExternalFileActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->showContinueBrowsingOrOpenDialog(Lde/telekom/epub/business/beans/BeanDeliverable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

.field final synthetic val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    .line 408
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 14

    .line 411
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    iget-object v1, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    const v2, 0x7f0e03d1

    .line 413
    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    const v3, 0x7f0e03ce

    .line 414
    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    const v4, 0x7f0e03d0

    .line 417
    invoke-virtual {v0, v4}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    const v4, 0x7f0e03cf

    .line 418
    invoke-virtual {v0, v4}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->getString(I)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4$1;

    invoke-direct {v8, p0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4$1;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4;)V

    new-instance v9, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4$2;

    invoke-direct {v9, p0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4$2;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    .line 411
    invoke-static/range {v1 .. v13}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 445
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method
