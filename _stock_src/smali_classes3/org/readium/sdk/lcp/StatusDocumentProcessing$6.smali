.class Lorg/readium/sdk/lcp/StatusDocumentProcessing$6;
.super Ljava/lang/Object;
.source "StatusDocumentProcessing.java"

# interfaces
.implements Lcom/koushikdutta/async/future/FutureCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/readium/sdk/lcp/StatusDocumentProcessing;->fetchAndInjectUpdatedLicense(Lorg/readium/sdk/lcp/DoneCallback;)V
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
.field final synthetic this$0:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

.field final synthetic val$doneCallback_fetchAndInjectUpdatedLicense:Lorg/readium/sdk/lcp/DoneCallback;


# direct methods
.method constructor <init>(Lorg/readium/sdk/lcp/StatusDocumentProcessing;Lorg/readium/sdk/lcp/DoneCallback;)V
    .locals 0

    .line 572
    iput-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$6;->this$0:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    iput-object p2, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$6;->val$doneCallback_fetchAndInjectUpdatedLicense:Lorg/readium/sdk/lcp/DoneCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompleted(Ljava/lang/Exception;Lcom/koushikdutta/ion/Response;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Exception;",
            "Lcom/koushikdutta/ion/Response<",
            "Ljava/io/InputStream;",
            ">;)V"
        }
    .end annotation

    const-string v0, "wingwing"

    if-eqz p2, :cond_0

    .line 578
    invoke-virtual {p2}, Lcom/koushikdutta/ion/Response;->getResult()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/InputStream;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x0

    if-eqz p2, :cond_1

    .line 579
    invoke-virtual {p2}, Lcom/koushikdutta/ion/Response;->getHeaders()Lcom/koushikdutta/ion/HeadersResponse;

    move-result-object p2

    invoke-virtual {p2}, Lcom/koushikdutta/ion/HeadersResponse;->code()I

    move-result p2

    goto :goto_1

    :cond_1
    const/4 p2, 0x0

    :goto_1
    if-nez p1, :cond_3

    if-eqz v1, :cond_3

    const/16 p1, 0xc8

    if-lt p2, p1, :cond_3

    const/16 p1, 0x12c

    if-lt p2, p1, :cond_2

    goto/16 :goto_5

    .line 589
    :cond_2
    :try_start_0
    new-instance p1, Ljava/io/StringWriter;

    invoke-direct {p1}, Ljava/io/StringWriter;-><init>()V

    const-string p2, "UTF-8"

    .line 590
    invoke-static {v1, p1, p2}, Lorg/apache/commons/io/IOUtils;->copy(Ljava/io/InputStream;Ljava/io/Writer;Ljava/lang/String;)V

    .line 591
    invoke-virtual {p1}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string p2, "before mLcpService.injectLicense in StatusDocumentProcessing.java ! ? ! "

    .line 593
    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 594
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "before mLcpService.injectLicense("

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$6;->this$0:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    invoke-static {v3}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->access$700(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", "

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 597
    iget-object p2, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$6;->this$0:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    invoke-static {p2}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->access$800(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)Lorg/readium/sdk/lcp/Service;

    move-result-object p2

    iget-object v3, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$6;->this$0:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    invoke-static {v3}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->access$700(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3, p1}, Lorg/readium/sdk/lcp/Service;->injectLicense(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "after mLcpService.injectLicense in StatusDocumentProcessing.java ! ? ! "

    .line 599
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 603
    iget-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$6;->this$0:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    invoke-static {p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->access$900(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)Lorg/readium/sdk/lcp/License;

    move-result-object p1

    invoke-virtual {p1, v2}, Lorg/readium/sdk/lcp/License;->setStatusDocumentProcessingFlag(Z)V

    .line 605
    iget-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$6;->val$doneCallback_fetchAndInjectUpdatedLicense:Lorg/readium/sdk/lcp/DoneCallback;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lorg/readium/sdk/lcp/DoneCallback;->Done(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 612
    :try_start_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catchall_0
    move-exception p1

    goto :goto_3

    :catch_0
    move-exception p1

    .line 608
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 609
    iget-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$6;->val$doneCallback_fetchAndInjectUpdatedLicense:Lorg/readium/sdk/lcp/DoneCallback;

    invoke-virtual {p1, v2}, Lorg/readium/sdk/lcp/DoneCallback;->Done(Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 612
    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_2

    :catch_1
    move-exception p1

    .line 614
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_2
    return-void

    .line 612
    :goto_3
    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_4

    :catch_2
    move-exception p2

    .line 614
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    .line 616
    :goto_4
    throw p1

    .line 583
    :cond_3
    :goto_5
    iget-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$6;->val$doneCallback_fetchAndInjectUpdatedLicense:Lorg/readium/sdk/lcp/DoneCallback;

    invoke-virtual {p1, v2}, Lorg/readium/sdk/lcp/DoneCallback;->Done(Z)V

    return-void
.end method

.method public bridge synthetic onCompleted(Ljava/lang/Exception;Ljava/lang/Object;)V
    .locals 0

    .line 572
    check-cast p2, Lcom/koushikdutta/ion/Response;

    invoke-virtual {p0, p1, p2}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$6;->onCompleted(Ljava/lang/Exception;Lcom/koushikdutta/ion/Response;)V

    return-void
.end method
