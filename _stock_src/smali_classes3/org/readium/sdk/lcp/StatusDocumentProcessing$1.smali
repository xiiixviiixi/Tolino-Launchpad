.class Lorg/readium/sdk/lcp/StatusDocumentProcessing$1;
.super Ljava/lang/Object;
.source "StatusDocumentProcessing.java"

# interfaces
.implements Lcom/koushikdutta/async/future/FutureCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/readium/sdk/lcp/StatusDocumentProcessing;->start(Lorg/readium/sdk/lcp/StatusDocumentProcessing$IListener;)V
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


# direct methods
.method constructor <init>(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)V
    .locals 0

    .line 165
    iput-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$1;->this$0:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompleted(Ljava/lang/Exception;Lcom/koushikdutta/ion/Response;)V
    .locals 1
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

    .line 170
    invoke-virtual {p2}, Lcom/koushikdutta/ion/Response;->getResult()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/InputStream;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz p2, :cond_1

    .line 171
    invoke-virtual {p2}, Lcom/koushikdutta/ion/Response;->getHeaders()Lcom/koushikdutta/ion/HeadersResponse;

    move-result-object p2

    invoke-virtual {p2}, Lcom/koushikdutta/ion/HeadersResponse;->code()I

    move-result p2

    goto :goto_1

    :cond_1
    const/4 p2, 0x0

    :goto_1
    if-nez p1, :cond_6

    if-eqz v0, :cond_6

    const/16 p1, 0xc8

    if-lt p2, p1, :cond_6

    const/16 p1, 0x12c

    if-lt p2, p1, :cond_2

    goto :goto_6

    .line 213
    :cond_2
    :try_start_0
    new-instance p1, Ljava/io/StringWriter;

    invoke-direct {p1}, Ljava/io/StringWriter;-><init>()V

    const-string p2, "UTF-8"

    .line 214
    invoke-static {v0, p1, p2}, Lorg/apache/commons/io/IOUtils;->copy(Ljava/io/InputStream;Ljava/io/Writer;Ljava/lang/String;)V

    .line 215
    invoke-virtual {p1}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 217
    iget-object p2, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$1;->this$0:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    invoke-static {p2, p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->access$200(Lorg/readium/sdk/lcp/StatusDocumentProcessing;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 220
    iget-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$1;->this$0:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    invoke-static {p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->access$300(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)V

    goto :goto_2

    .line 222
    :cond_3
    iget-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$1;->this$0:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    invoke-static {p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->access$000(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 223
    iget-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$1;->this$0:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    invoke-static {p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->access$100(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)Lorg/readium/sdk/lcp/StatusDocumentProcessing$IListener;

    move-result-object p1

    invoke-interface {p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$IListener;->onStatusDocumentProcessingComplete()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 235
    :cond_4
    :goto_2
    :try_start_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catchall_0
    move-exception p1

    goto :goto_4

    :catch_0
    move-exception p1

    .line 228
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 230
    iget-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$1;->this$0:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    invoke-static {p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->access$000(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 231
    iget-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$1;->this$0:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    invoke-static {p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->access$100(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)Lorg/readium/sdk/lcp/StatusDocumentProcessing$IListener;

    move-result-object p1

    invoke-interface {p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$IListener;->onStatusDocumentProcessingComplete()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 235
    :cond_5
    :try_start_3
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_3

    :catch_1
    move-exception p1

    .line 237
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_3
    return-void

    .line 235
    :goto_4
    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_5

    :catch_2
    move-exception p2

    .line 237
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    .line 239
    :goto_5
    throw p1

    .line 175
    :cond_6
    :goto_6
    iget-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$1;->this$0:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    invoke-static {p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->access$000(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)Z

    move-result p1

    if-nez p1, :cond_7

    .line 176
    iget-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$1;->this$0:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    invoke-static {p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->access$100(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)Lorg/readium/sdk/lcp/StatusDocumentProcessing$IListener;

    move-result-object p1

    invoke-interface {p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$IListener;->onStatusDocumentProcessingComplete()V

    :cond_7
    return-void
.end method

.method public bridge synthetic onCompleted(Ljava/lang/Exception;Ljava/lang/Object;)V
    .locals 0

    .line 165
    check-cast p2, Lcom/koushikdutta/ion/Response;

    invoke-virtual {p0, p1, p2}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$1;->onCompleted(Ljava/lang/Exception;Lcom/koushikdutta/ion/Response;)V

    return-void
.end method
