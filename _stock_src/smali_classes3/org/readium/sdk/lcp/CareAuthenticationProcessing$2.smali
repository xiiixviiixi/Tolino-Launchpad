.class Lorg/readium/sdk/lcp/CareAuthenticationProcessing$2;
.super Ljava/lang/Object;
.source "CareAuthenticationProcessing.java"

# interfaces
.implements Lcom/koushikdutta/async/future/FutureCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->newResourceRequest(Ljava/lang/String;Ljava/lang/String;)V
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
.field final synthetic this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;


# direct methods
.method constructor <init>(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;)V
    .locals 0

    .line 255
    iput-object p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$2;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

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

    if-eqz p2, :cond_0

    .line 260
    invoke-virtual {p2}, Lcom/koushikdutta/ion/Response;->getResult()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/InputStream;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x0

    if-eqz p2, :cond_1

    .line 261
    invoke-virtual {p2}, Lcom/koushikdutta/ion/Response;->getHeaders()Lcom/koushikdutta/ion/HeadersResponse;

    move-result-object p2

    invoke-virtual {p2}, Lcom/koushikdutta/ion/HeadersResponse;->code()I

    move-result p2

    goto :goto_1

    :cond_1
    const/4 p2, 0x0

    :goto_1
    const/4 v2, 0x1

    const-string v3, "CareAuthProcessing"

    if-nez p1, :cond_4

    if-eqz v0, :cond_4

    const/16 p1, 0xc8

    if-lt p2, p1, :cond_4

    const/16 p1, 0x12c

    if-lt p2, p1, :cond_2

    goto/16 :goto_6

    .line 281
    :cond_2
    :try_start_0
    new-instance p1, Ljava/io/StringWriter;

    invoke-direct {p1}, Ljava/io/StringWriter;-><init>()V

    const-string p2, "UTF-8"

    .line 282
    invoke-static {v0, p1, p2}, Lorg/apache/commons/io/IOUtils;->copy(Ljava/io/InputStream;Ljava/io/Writer;Ljava/lang/String;)V

    .line 283
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "resource HTTP request result: "

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    invoke-virtual {p1}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 288
    :try_start_1
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "user_key"

    .line 289
    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 291
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "resource get response: user_key="

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 292
    iget-object p2, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$2;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    invoke-static {p2, p1}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$802(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Ljava/lang/String;)Ljava/lang/String;

    .line 294
    iget-object p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$2;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    invoke-static {p1}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$400(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;)Lorg/readium/sdk/lcp/DoneCallback;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 295
    iget-object p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$2;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    invoke-static {p1, v1}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$102(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Z)Z

    .line 296
    iget-object p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$2;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    const-string p2, ""

    invoke-static {p1, p2}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$202(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Ljava/lang/String;)Ljava/lang/String;

    .line 297
    iget-object p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$2;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    invoke-static {p1}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$400(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;)Lorg/readium/sdk/lcp/DoneCallback;

    move-result-object p1

    invoke-virtual {p1, v2}, Lorg/readium/sdk/lcp/DoneCallback;->Done(Z)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catch_0
    move-exception p1

    .line 301
    :try_start_2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JSONException while parsing resource request result: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 308
    :cond_3
    :goto_2
    :try_start_3
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_3

    :catchall_0
    move-exception p1

    goto :goto_4

    :catch_1
    move-exception p1

    .line 305
    :try_start_4
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 308
    :try_start_5
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_3

    :catch_2
    move-exception p1

    .line 310
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_3
    return-void

    .line 308
    :goto_4
    :try_start_6
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_3

    goto :goto_5

    :catch_3
    move-exception p2

    .line 310
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    .line 312
    :goto_5
    throw p1

    .line 264
    :cond_4
    :goto_6
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Error in resource HTTP request: httpResponseCode="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p1, 0x191

    if-ne p2, p1, :cond_5

    .line 267
    iget-object p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$2;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    invoke-static {p1, v2}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$102(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Z)Z

    .line 268
    iget-object p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$2;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    const-string p2, "Authentication failed"

    invoke-static {p1, p2}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$202(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Ljava/lang/String;)Ljava/lang/String;

    .line 269
    iget-object p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$2;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    invoke-static {p1, v2}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$302(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Z)Z

    goto :goto_7

    .line 272
    :cond_5
    iget-object p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$2;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    invoke-static {p1, v2}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$102(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Z)Z

    .line 273
    iget-object p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$2;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$202(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Ljava/lang/String;)Ljava/lang/String;

    .line 274
    iget-object p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$2;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    invoke-static {p1, v1}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$302(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Z)Z

    .line 276
    :goto_7
    iget-object p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$2;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    invoke-static {p1}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$400(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;)Lorg/readium/sdk/lcp/DoneCallback;

    move-result-object p1

    invoke-virtual {p1, v1}, Lorg/readium/sdk/lcp/DoneCallback;->Done(Z)V

    return-void
.end method

.method public bridge synthetic onCompleted(Ljava/lang/Exception;Ljava/lang/Object;)V
    .locals 0

    .line 255
    check-cast p2, Lcom/koushikdutta/ion/Response;

    invoke-virtual {p0, p1, p2}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$2;->onCompleted(Ljava/lang/Exception;Lcom/koushikdutta/ion/Response;)V

    return-void
.end method
