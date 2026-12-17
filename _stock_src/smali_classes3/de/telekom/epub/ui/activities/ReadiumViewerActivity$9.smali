.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$9;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"

# interfaces
.implements Lcom/koushikdutta/async/future/FutureCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->downloadLcpBook(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/koushikdutta/async/future/FutureCallback<",
        "Lcom/koushikdutta/ion/Response<",
        "Ljava/io/InputStream;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

.field final synthetic val$lcplFile:Ljava/io/File;

.field final synthetic val$liense:Lorg/readium/sdk/lcp/License;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/io/File;Lorg/readium/sdk/lcp/License;)V
    .locals 0

    .line 619
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$9;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$9;->val$lcplFile:Ljava/io/File;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$9;->val$liense:Lorg/readium/sdk/lcp/License;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompleted(Ljava/lang/Exception;Lcom/koushikdutta/ion/Response;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Exception;",
            "Lcom/koushikdutta/ion/Response<",
            "Ljava/io/InputStream;",
            ">;)V"
        }
    .end annotation

    .line 623
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$9;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$900(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lcom/koushikdutta/async/future/Future;

    move-result-object v0

    if-eqz v0, :cond_2

    if-nez p1, :cond_2

    if-nez p2, :cond_0

    goto/16 :goto_3

    .line 631
    :cond_0
    :try_start_0
    new-instance p1, Ljava/io/File;

    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_EPUBDIR:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$9;->val$lcplFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, ".lcpl"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".epub"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 632
    invoke-virtual {p2}, Lcom/koushikdutta/ion/Response;->getResult()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/InputStream;

    .line 633
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 634
    invoke-virtual {p2}, Lcom/koushikdutta/ion/Response;->getHeaders()Lcom/koushikdutta/ion/HeadersResponse;

    move-result-object p2

    invoke-virtual {p2}, Lcom/koushikdutta/ion/HeadersResponse;->getHeaders()Lcom/koushikdutta/async/http/Headers;

    move-result-object p2

    const-string v2, "Content-Length"

    invoke-virtual {p2, v2}, Lcom/koushikdutta/async/http/Headers;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    const/16 p2, 0x4000

    new-array p2, p2, [B

    .line 638
    :goto_0
    invoke-virtual {v0, p2}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_1

    const/4 v3, 0x0

    .line 639
    invoke-virtual {v1, p2, v3, v2}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    .line 642
    :cond_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 643
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->flush()V

    .line 644
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 645
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$9;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$602(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 646
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$9;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$700(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    move-result-object p2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$9;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$600(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->setBookPath(Ljava/lang/String;)V

    .line 647
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$9;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$700(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    move-result-object p2

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$9;->val$liense:Lorg/readium/sdk/lcp/License;

    invoke-virtual {p2, p1, v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->setDownloadedBookInfromation(Ljava/lang/String;Lorg/readium/sdk/lcp/License;)V

    .line 648
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$9;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$9;->val$lcplFile:Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1000(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)V

    .line 650
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance p2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$9$1;

    invoke-direct {p2, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$9$1;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$9;)V

    const-wide/16 v0, 0x320

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 658
    :goto_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 659
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$9;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->finish()V

    :goto_2
    return-void

    .line 624
    :cond_2
    :goto_3
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 625
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$9;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->finish()V

    return-void
.end method

.method public bridge synthetic onCompleted(Ljava/lang/Exception;Ljava/lang/Object;)V
    .locals 0

    .line 619
    check-cast p2, Lcom/koushikdutta/ion/Response;

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$9;->onCompleted(Ljava/lang/Exception;Lcom/koushikdutta/ion/Response;)V

    return-void
.end method
