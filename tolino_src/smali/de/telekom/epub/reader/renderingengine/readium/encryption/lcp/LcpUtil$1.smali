.class final Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$1;
.super Ljava/lang/Object;
.source "LcpUtil.java"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->checkStatusBeingOk(Ljava/lang/String;Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;)Lio/reactivex/rxjava3/disposables/Disposable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/rxjava3/functions/Consumer<",
        "Lretrofit2/Response<",
        "Lokhttp3/ResponseBody;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic val$status:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;)V
    .locals 0

    .line 467
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$1;->val$status:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic accept(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 467
    check-cast p1, Lretrofit2/Response;

    invoke-virtual {p0, p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$1;->accept(Lretrofit2/Response;)V

    return-void
.end method

.method public accept(Lretrofit2/Response;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lretrofit2/Response<",
            "Lokhttp3/ResponseBody;",
            ">;)V"
        }
    .end annotation

    .line 471
    invoke-virtual {p1}, Lretrofit2/Response;->code()I

    move-result v0

    const/16 v1, 0xc8

    if-lt v0, v1, :cond_9

    invoke-virtual {p1}, Lretrofit2/Response;->code()I

    move-result v0

    const/16 v1, 0x12c

    if-lt v0, v1, :cond_0

    goto/16 :goto_3

    .line 477
    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p1}, Lretrofit2/Response;->body()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lokhttp3/ResponseBody;

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string/jumbo p1, "status"

    .line 478
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 479
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "register"

    invoke-static {v1, v2}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 480
    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->access$100(Lorg/json/JSONObject;)Z

    move-result v0

    if-eqz p1, :cond_8

    const/4 v2, -0x1

    .line 482
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/4 v4, 0x5

    const/4 v5, 0x4

    const/4 v6, 0x3

    const/4 v7, 0x2

    const/4 v8, 0x1

    sparse-switch v3, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v3, "revoked"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v2, 0x2

    goto :goto_0

    :sswitch_1
    const-string v3, "cancelled"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v2, 0x4

    goto :goto_0

    :sswitch_2
    const-string v3, "ready"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :sswitch_3
    const-string v3, "returned"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v2, 0x3

    goto :goto_0

    :sswitch_4
    const-string v3, "expired"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v2, 0x5

    goto :goto_0

    :sswitch_5
    const-string v3, "active"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v2, 0x0

    :cond_1
    :goto_0
    if-eqz v2, :cond_7

    if-eq v2, v8, :cond_6

    if-eq v2, v7, :cond_5

    if-eq v2, v6, :cond_4

    if-eq v2, v5, :cond_3

    if-eq v2, v4, :cond_2

    goto :goto_2

    .line 499
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$1;->val$status:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;

    invoke-interface {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;->expired()V

    goto :goto_2

    .line 496
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$1;->val$status:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;

    invoke-interface {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;->cancelled()V

    goto :goto_2

    .line 493
    :cond_4
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$1;->val$status:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;

    invoke-interface {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;->returned()V

    goto :goto_2

    .line 490
    :cond_5
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$1;->val$status:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;

    invoke-interface {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;->revoked()V

    goto :goto_2

    .line 487
    :cond_6
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$1;->val$status:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;

    invoke-interface {p1, v1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;->ready(Ljava/lang/String;)V

    goto :goto_2

    .line 484
    :cond_7
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$1;->val$status:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;

    invoke-interface {p1, v0, v1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;->ok(ZLjava/lang/String;)V

    goto :goto_2

    .line 503
    :cond_8
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$1;->val$status:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;

    invoke-interface {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;->checkFailed()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 506
    :goto_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 507
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$1;->val$status:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;

    invoke-interface {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;->checkFailed()V

    :goto_2
    return-void

    .line 472
    :cond_9
    :goto_3
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$1;->val$status:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;

    invoke-interface {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;->checkFailed()V

    return-void

    :sswitch_data_0
    .sparse-switch
        -0x54d080fa -> :sswitch_5
        -0x4e0958db -> :sswitch_4
        -0x124c4231 -> :sswitch_3
        0x675d9a3 -> :sswitch_2
        0x1c682951 -> :sswitch_1
        0x4192c29e -> :sswitch_0
    .end sparse-switch
.end method
