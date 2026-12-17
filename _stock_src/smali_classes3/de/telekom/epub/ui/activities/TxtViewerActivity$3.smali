.class Lde/telekom/epub/ui/activities/TxtViewerActivity$3;
.super Landroid/os/AsyncTask;
.source "TxtViewerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/TxtViewerActivity;->openDocumentAsync(Ljava/lang/String;)V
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
.field final synthetic this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

.field final synthetic val$fileToOpen:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/TxtViewerActivity;Ljava/lang/String;)V
    .locals 0

    .line 730
    iput-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$3;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$3;->val$fileToOpen:Ljava/lang/String;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 730
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity$3;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 4

    .line 734
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 735
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$3;->val$fileToOpen:Ljava/lang/String;

    invoke-static {p1}, Lde/telekom/epub/utils/Utils;->detectEncoding(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 738
    :try_start_0
    invoke-static {}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->access$500()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "reading txt file: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$3;->val$fileToOpen:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 741
    new-instance v1, Ljava/io/BufferedInputStream;

    new-instance v2, Ljava/io/FileInputStream;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$3;->val$fileToOpen:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x1

    .line 742
    :try_start_1
    invoke-static {v1, v2, p1}, Lde/telekom/epub/utils/Utils;->convertInputStreamToString(Ljava/io/InputStream;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 743
    iget-object v2, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$3;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    new-instance v3, Lde/telekom/epub/dom/text/TextExtraction;

    invoke-direct {v3, p1}, Lde/telekom/epub/dom/text/TextExtraction;-><init>(Ljava/lang/String;)V

    invoke-static {v2, v3}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->access$702(Lde/telekom/epub/ui/activities/TxtViewerActivity;Lde/telekom/epub/dom/text/TextExtraction;)Lde/telekom/epub/dom/text/TextExtraction;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 749
    :goto_0
    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_0
    move-exception p1

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_3

    :catch_1
    move-exception p1

    move-object v1, v0

    .line 745
    :goto_1
    :try_start_3
    invoke-static {}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->access$500()Ljava/lang/String;

    move-result-object v2

    const-string v3, "failed reading text file"

    invoke-static {v2, v3, p1}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v1, :cond_0

    goto :goto_0

    :catch_2
    :cond_0
    :goto_2
    return-object v0

    :catchall_1
    move-exception p1

    move-object v0, v1

    :goto_3
    if-eqz v0, :cond_1

    .line 749
    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    .line 753
    :catch_3
    :cond_1
    goto :goto_5

    :goto_4
    throw p1

    :goto_5
    goto :goto_4
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 730
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity$3;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 2

    .line 760
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$3;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->hideProgressDialog()V

    .line 761
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$3;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->access$700(Lde/telekom/epub/ui/activities/TxtViewerActivity;)Lde/telekom/epub/dom/text/TextExtraction;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 762
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$3;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->access$000(Lde/telekom/epub/ui/activities/TxtViewerActivity;)Lde/telekom/epub/ui/views/TxtView;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$3;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->access$700(Lde/telekom/epub/ui/activities/TxtViewerActivity;)Lde/telekom/epub/dom/text/TextExtraction;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/text/TextExtraction;->getTextBuffer()Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$3;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->access$800(Lde/telekom/epub/ui/activities/TxtViewerActivity;)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/ui/views/TxtView;->initializeTxtView(Ljava/lang/StringBuffer;I)V

    .line 764
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$3;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->onDocumentLoadingComplete()V

    .line 765
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$3;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    iget-boolean p1, p1, Lde/telekom/epub/ui/activities/TxtViewerActivity;->showFontDialog:Z

    if-eqz p1, :cond_1

    .line 766
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$3;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lde/telekom/epub/ui/activities/TxtViewerActivity;->showFontDialog:Z

    .line 767
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$3;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->showFontDialog()V

    :cond_1
    return-void
.end method

.method protected onPreExecute()V
    .locals 3

    .line 774
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$3;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->showProgressDialog(ZZ)V

    return-void
.end method
