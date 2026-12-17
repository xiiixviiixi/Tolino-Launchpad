.class Lde/telekom/epub/ui/activities/OpenExternalFileActivity$1;
.super Ljava/lang/Object;
.source "OpenExternalFileActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->handleAcsmFile(Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

.field final synthetic val$deleteLocalFile:Z

.field final synthetic val$path:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;Ljava/lang/String;Z)V
    .locals 0

    .line 579
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$1;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$1;->val$path:Ljava/lang/String;

    iput-boolean p3, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$1;->val$deleteLocalFile:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 582
    new-instance v5, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$1$1;

    invoke-direct {v5, p0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$1$1;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$1;)V

    .line 591
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$1;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    const v1, 0x7f0e0363

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 592
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$1;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    const v2, 0x7f0e0364

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 594
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$1;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v6, 0x0

    .line 595
    invoke-static/range {v0 .. v6}, Lde/telekom/epub/ui/dialog/DialogFactory;->createCustomProgressDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZLandroid/content/DialogInterface$OnCancelListener;Lde/telekom/epub/business/beans/BeanDeliverable;)Landroid/app/Dialog;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    const/4 v1, 0x1

    .line 597
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setMessageGravity(I)V

    .line 598
    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->show()V

    .line 600
    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$1;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$1;->val$path:Ljava/lang/String;

    iget-boolean v3, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$1;->val$deleteLocalFile:Z

    new-instance v4, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    invoke-direct {v4, v1, v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;Lde/telekom/epub/ui/dialog/TelekomProgressDialog;)V

    invoke-static {v2, v3, v4}, Lde/telekom/epub/business/ContentFacade;->fullfillLocalAcsm(Ljava/lang/String;ZLde/telekom/epub/business/commands/backend/CommandDownloadAcsmDocument$OnDownloadAcsmDocumentListener;)Lde/telekom/epub/business/CommandCallBean;

    move-result-object v0

    invoke-static {v1, v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->access$202(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;Lde/telekom/epub/business/CommandCallBean;)Lde/telekom/epub/business/CommandCallBean;

    return-void
.end method
