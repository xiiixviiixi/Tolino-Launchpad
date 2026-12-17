.class Lorg/readium/sdk/lcp/StatusDocumentProcessing$8;
.super Ljava/lang/Object;
.source "StatusDocumentProcessing.java"

# interfaces
.implements Lcom/koushikdutta/async/future/FutureCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/readium/sdk/lcp/StatusDocumentProcessing;->doReturn(Lorg/readium/sdk/lcp/DoneCallback;)V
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

.field final synthetic val$doneCallback_checkLink_RETURN:Lorg/readium/sdk/lcp/DoneCallback;


# direct methods
.method constructor <init>(Lorg/readium/sdk/lcp/StatusDocumentProcessing;Lorg/readium/sdk/lcp/DoneCallback;)V
    .locals 0

    .line 767
    iput-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$8;->this$0:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    iput-object p2, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$8;->val$doneCallback_checkLink_RETURN:Lorg/readium/sdk/lcp/DoneCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompleted(Ljava/lang/Exception;Lcom/koushikdutta/ion/Response;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Exception;",
            "Lcom/koushikdutta/ion/Response<",
            "Ljava/io/InputStream;",
            ">;)V"
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 771
    invoke-virtual {p2}, Lcom/koushikdutta/ion/Response;->getResult()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/InputStream;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x0

    if-eqz p2, :cond_1

    .line 772
    invoke-virtual {p2}, Lcom/koushikdutta/ion/Response;->getHeaders()Lcom/koushikdutta/ion/HeadersResponse;

    move-result-object p2

    invoke-virtual {p2}, Lcom/koushikdutta/ion/HeadersResponse;->code()I

    move-result p2

    goto :goto_1

    :cond_1
    const/4 p2, 0x0

    :goto_1
    if-nez p1, :cond_3

    if-eqz v0, :cond_3

    const/16 p1, 0xc8

    if-lt p2, p1, :cond_3

    const/16 p1, 0x12c

    if-lt p2, p1, :cond_2

    goto :goto_5

    .line 782
    :cond_2
    :try_start_0
    iget-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$8;->this$0:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    invoke-static {p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->access$900(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)Lorg/readium/sdk/lcp/License;

    move-result-object p1

    invoke-virtual {p1, v1}, Lorg/readium/sdk/lcp/License;->setStatusDocumentProcessingFlag(Z)V

    .line 784
    iget-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$8;->val$doneCallback_checkLink_RETURN:Lorg/readium/sdk/lcp/DoneCallback;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lorg/readium/sdk/lcp/DoneCallback;->Done(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 791
    :try_start_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catchall_0
    move-exception p1

    goto :goto_3

    :catch_0
    move-exception p1

    .line 787
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 788
    iget-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$8;->val$doneCallback_checkLink_RETURN:Lorg/readium/sdk/lcp/DoneCallback;

    invoke-virtual {p1, v1}, Lorg/readium/sdk/lcp/DoneCallback;->Done(Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 791
    :try_start_3
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_2

    :catch_1
    move-exception p1

    .line 793
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_2
    return-void

    .line 791
    :goto_3
    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_4

    :catch_2
    move-exception p2

    .line 793
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    .line 795
    :goto_4
    throw p1

    .line 776
    :cond_3
    :goto_5
    iget-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$8;->val$doneCallback_checkLink_RETURN:Lorg/readium/sdk/lcp/DoneCallback;

    invoke-virtual {p1, v1}, Lorg/readium/sdk/lcp/DoneCallback;->Done(Z)V

    return-void
.end method

.method public bridge synthetic onCompleted(Ljava/lang/Exception;Ljava/lang/Object;)V
    .locals 0

    .line 767
    check-cast p2, Lcom/koushikdutta/ion/Response;

    invoke-virtual {p0, p1, p2}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$8;->onCompleted(Ljava/lang/Exception;Lcom/koushikdutta/ion/Response;)V

    return-void
.end method
