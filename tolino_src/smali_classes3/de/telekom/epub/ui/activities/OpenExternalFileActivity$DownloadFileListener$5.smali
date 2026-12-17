.class Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$5;
.super Ljava/lang/Object;
.source "OpenExternalFileActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->showDownloadFailedDialog(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

.field final synthetic val$t:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;Ljava/lang/Throwable;)V
    .locals 0

    .line 452
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$5;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$5;->val$t:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 455
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$5;->val$t:Ljava/lang/Throwable;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$5;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/dialog/DialogFactory;->createExceptionDialog(Ljava/lang/Throwable;Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method
