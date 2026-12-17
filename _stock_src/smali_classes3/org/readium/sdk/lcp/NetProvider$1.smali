.class Lorg/readium/sdk/lcp/NetProvider$1;
.super Ljava/lang/Object;
.source "NetProvider.java"

# interfaces
.implements Lcom/koushikdutta/async/future/FutureCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/readium/sdk/lcp/NetProvider;->download(Ljava/lang/String;Ljava/lang/String;JJ)V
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
.field final synthetic this$0:Lorg/readium/sdk/lcp/NetProvider;

.field final synthetic val$callback:Lorg/readium/sdk/lcp/NetProviderCallback;

.field final synthetic val$destPath:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/readium/sdk/lcp/NetProvider;Lorg/readium/sdk/lcp/NetProviderCallback;Ljava/lang/String;)V
    .locals 0

    .line 148
    iput-object p1, p0, Lorg/readium/sdk/lcp/NetProvider$1;->this$0:Lorg/readium/sdk/lcp/NetProvider;

    iput-object p2, p0, Lorg/readium/sdk/lcp/NetProvider$1;->val$callback:Lorg/readium/sdk/lcp/NetProviderCallback;

    iput-object p3, p0, Lorg/readium/sdk/lcp/NetProvider$1;->val$destPath:Ljava/lang/String;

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

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    .line 152
    invoke-virtual {p2}, Lcom/koushikdutta/ion/Response;->getResult()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/InputStream;

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    const/4 v2, 0x0

    if-eqz p2, :cond_1

    .line 153
    invoke-virtual {p2}, Lcom/koushikdutta/ion/Response;->getHeaders()Lcom/koushikdutta/ion/HeadersResponse;

    move-result-object p2

    invoke-virtual {p2}, Lcom/koushikdutta/ion/HeadersResponse;->code()I

    move-result p2

    goto :goto_1

    :cond_1
    const/4 p2, 0x0

    :goto_1
    if-nez p1, :cond_4

    if-eqz v1, :cond_4

    const/16 v3, 0xc8

    if-lt p2, v3, :cond_4

    const/16 v3, 0x12c

    if-lt p2, v3, :cond_2

    goto :goto_6

    .line 161
    :cond_2
    new-instance p1, Ljava/io/File;

    iget-object p2, p0, Lorg/readium/sdk/lcp/NetProvider$1;->val$destPath:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 163
    :try_start_0
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 v3, 0x1000

    new-array v3, v3, [B

    .line 169
    :goto_2
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_3

    .line 171
    invoke-virtual {p2, v3, v2, v4}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_2

    .line 173
    :cond_3
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V

    .line 175
    iget-object p2, p0, Lorg/readium/sdk/lcp/NetProvider$1;->val$callback:Lorg/readium/sdk/lcp/NetProviderCallback;

    invoke-virtual {p2, v0, p1}, Lorg/readium/sdk/lcp/NetProviderCallback;->onCompleted(Ljava/lang/Exception;Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 182
    :try_start_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catchall_0
    move-exception p1

    goto :goto_4

    :catch_0
    move-exception p1

    .line 178
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 179
    iget-object p2, p0, Lorg/readium/sdk/lcp/NetProvider$1;->val$callback:Lorg/readium/sdk/lcp/NetProviderCallback;

    invoke-virtual {p2, p1, v0}, Lorg/readium/sdk/lcp/NetProviderCallback;->onCompleted(Ljava/lang/Exception;Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 182
    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_3

    :catch_1
    move-exception p1

    .line 184
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_3
    return-void

    .line 182
    :goto_4
    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_5

    :catch_2
    move-exception p2

    .line 184
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    .line 186
    :goto_5
    throw p1

    .line 157
    :cond_4
    :goto_6
    iget-object p2, p0, Lorg/readium/sdk/lcp/NetProvider$1;->val$callback:Lorg/readium/sdk/lcp/NetProviderCallback;

    invoke-virtual {p2, p1, v0}, Lorg/readium/sdk/lcp/NetProviderCallback;->onCompleted(Ljava/lang/Exception;Ljava/io/File;)V

    return-void
.end method

.method public bridge synthetic onCompleted(Ljava/lang/Exception;Ljava/lang/Object;)V
    .locals 0

    .line 148
    check-cast p2, Lcom/koushikdutta/ion/Response;

    invoke-virtual {p0, p1, p2}, Lorg/readium/sdk/lcp/NetProvider$1;->onCompleted(Ljava/lang/Exception;Lcom/koushikdutta/ion/Response;)V

    return-void
.end method
