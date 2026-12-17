.class Lde/telekom/epub/ui/activities/AddLocalFilesActivity$1;
.super Landroid/os/AsyncTask;
.source "AddLocalFilesActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->deleteFiles(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

.field final synthetic val$fileList:Ljava/util/List;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;Ljava/util/List;)V
    .locals 0

    .line 592
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$1;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$1;->val$fileList:Ljava/util/List;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 592
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$1;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 1

    .line 596
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 597
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$1;->val$fileList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 598
    invoke-static {v0}, Lde/telekom/epub/utils/Utils;->deleteFile(Ljava/lang/String;)Z

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 592
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$1;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 0

    .line 606
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 607
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$1;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->hideProgressDialog()V

    .line 608
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$1;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$200(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 3

    .line 614
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$1;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->showProgressDialog(ZZ)V

    return-void
.end method
