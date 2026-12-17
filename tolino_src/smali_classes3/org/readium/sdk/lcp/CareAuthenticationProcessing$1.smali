.class Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;
.super Ljava/lang/Object;
.source "CareAuthenticationProcessing.java"

# interfaces
.implements Lcom/koushikdutta/async/future/FutureCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->newTokenRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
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

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Ljava/lang/String;)V
    .locals 0

    .line 143
    iput-object p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    iput-object p2, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;->val$url:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompleted(Ljava/lang/Exception;Lcom/koushikdutta/ion/Response;)V
    .locals 9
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

    .line 148
    invoke-virtual {p2}, Lcom/koushikdutta/ion/Response;->getResult()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/InputStream;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x0

    if-eqz p2, :cond_1

    .line 149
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

    goto/16 :goto_7

    .line 169
    :cond_2
    :try_start_0
    new-instance p1, Ljava/io/StringWriter;

    invoke-direct {p1}, Ljava/io/StringWriter;-><init>()V

    const-string p2, "UTF-8"

    .line 170
    invoke-static {v0, p1, p2}, Lorg/apache/commons/io/IOUtils;->copy(Ljava/io/InputStream;Ljava/io/Writer;Ljava/lang/String;)V

    .line 171
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "result: "

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    invoke-virtual {p1}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 176
    :try_start_1
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v4, "access_token"

    .line 177
    invoke-virtual {p2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "refresh_token"

    .line 178
    invoke-virtual {p2, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "expires_in"

    .line 179
    invoke-virtual {p2, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    const-string v7, "token_type"

    .line 180
    invoke-virtual {p2, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 182
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "get response: access_token="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " refresh_token="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " expires_in="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " token_type="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    iget-object p2, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    iget-object v7, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;->val$url:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {p2, v7, v4, v5, v6}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$500(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 185
    iget-object p2, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    invoke-static {p2}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$600(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;)Lorg/readium/sdk/lcp/License;

    move-result-object p2

    invoke-virtual {p2}, Lorg/readium/sdk/lcp/License;->getLink_Resource()Ljava/lang/String;

    move-result-object p2

    .line 186
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_3

    const-string p2, "no resource link in license"

    .line 187
    invoke-static {v3, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    iget-object p2, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    invoke-static {p2, v1}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$102(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Z)Z

    .line 189
    iget-object p2, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    const-string v4, "No resource link in license"

    invoke-static {p2, v4}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$202(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Ljava/lang/String;)Ljava/lang/String;

    .line 190
    iget-object p2, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    invoke-static {p2, v1}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$302(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Z)Z

    .line 191
    iget-object p2, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    invoke-static {p2}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$400(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;)Lorg/readium/sdk/lcp/DoneCallback;

    move-result-object p2

    invoke-virtual {p2, v1}, Lorg/readium/sdk/lcp/DoneCallback;->Done(Z)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 213
    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    .line 215
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_2
    return-void

    .line 195
    :cond_3
    :try_start_3
    iget-object v5, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    invoke-static {v5, p2, v4}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$700(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_3

    :catch_1
    move-exception p2

    .line 198
    :try_start_4
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "JSONException while parsing token request result: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    iget-object p2, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    invoke-static {p2, v2}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$102(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Z)Z

    .line 200
    iget-object p2, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Exception while parsing token request "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$202(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Ljava/lang/String;)Ljava/lang/String;

    .line 201
    iget-object p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    invoke-static {p1, v1}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$302(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Z)Z

    .line 202
    iget-object p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    invoke-static {p1}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$400(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;)Lorg/readium/sdk/lcp/DoneCallback;

    move-result-object p1

    invoke-virtual {p1, v1}, Lorg/readium/sdk/lcp/DoneCallback;->Done(Z)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 213
    :goto_3
    :try_start_5
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_4

    :catchall_0
    move-exception p1

    goto :goto_5

    :catch_2
    move-exception p1

    .line 206
    :try_start_6
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 207
    iget-object p2, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    invoke-static {p2, v2}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$102(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Z)Z

    .line 208
    iget-object p2, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Exception "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$202(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Ljava/lang/String;)Ljava/lang/String;

    .line 209
    iget-object p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    invoke-static {p1, v1}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$302(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Z)Z

    .line 210
    iget-object p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    invoke-static {p1}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$400(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;)Lorg/readium/sdk/lcp/DoneCallback;

    move-result-object p1

    invoke-virtual {p1, v1}, Lorg/readium/sdk/lcp/DoneCallback;->Done(Z)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 213
    :try_start_7
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3

    goto :goto_4

    :catch_3
    move-exception p1

    .line 215
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_4
    return-void

    .line 213
    :goto_5
    :try_start_8
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_4

    goto :goto_6

    :catch_4
    move-exception p2

    .line 215
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    .line 217
    :goto_6
    throw p1

    .line 152
    :cond_4
    :goto_7
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Error in HTTP request: httpResponseCode="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p1, 0x191

    if-ne p2, p1, :cond_5

    .line 155
    iget-object p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    invoke-static {p1, v2}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$102(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Z)Z

    .line 156
    iget-object p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    const-string p2, "Authentication failed"

    invoke-static {p1, p2}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$202(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Ljava/lang/String;)Ljava/lang/String;

    .line 157
    iget-object p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    invoke-static {p1, v2}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$302(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Z)Z

    goto :goto_8

    .line 160
    :cond_5
    iget-object p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    invoke-static {p1, v2}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$102(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Z)Z

    .line 161
    iget-object p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "On token request, HTTP response code "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$202(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Ljava/lang/String;)Ljava/lang/String;

    .line 162
    iget-object p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    invoke-static {p1, v1}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$302(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Z)Z

    .line 164
    :goto_8
    iget-object p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    invoke-static {p1}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->access$400(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;)Lorg/readium/sdk/lcp/DoneCallback;

    move-result-object p1

    invoke-virtual {p1, v1}, Lorg/readium/sdk/lcp/DoneCallback;->Done(Z)V

    return-void
.end method

.method public bridge synthetic onCompleted(Ljava/lang/Exception;Ljava/lang/Object;)V
    .locals 0

    .line 143
    check-cast p2, Lcom/koushikdutta/ion/Response;

    invoke-virtual {p0, p1, p2}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;->onCompleted(Ljava/lang/Exception;Lcom/koushikdutta/ion/Response;)V

    return-void
.end method
