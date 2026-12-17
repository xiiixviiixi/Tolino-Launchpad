.class Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$4;
.super Ljava/lang/Object;
.source "OpenExternalFileActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->onDownloadAcsmDocumentFinished(Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

.field final synthetic val$resultAcsmDataImport:Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;)V
    .locals 0

    .line 156
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$4;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$4;->val$resultAcsmDataImport:Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 160
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$4;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->access$100(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 161
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$4;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->access$100(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->dismiss()V

    goto :goto_0

    .line 163
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$4;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->hideProgressDialog()V

    .line 165
    :goto_0
    invoke-static {}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "acsm download finished: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$4;->val$resultAcsmDataImport:Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;->getLocalPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$4;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$4;->val$resultAcsmDataImport:Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;->getLocalPath()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->access$300(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;Ljava/lang/String;Z)V

    return-void
.end method
