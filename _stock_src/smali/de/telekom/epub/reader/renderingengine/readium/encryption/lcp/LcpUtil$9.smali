.class final Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$9;
.super Ljava/lang/Object;
.source "LcpUtil.java"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->checkLcplForBeeingRevoked(Ljava/lang/String;Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseStatusRevokedCheck;)Lio/reactivex/rxjava3/disposables/Disposable;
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
.field final synthetic val$onLicenseStatus:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseStatusRevokedCheck;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseStatusRevokedCheck;)V
    .locals 0

    .line 774
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$9;->val$onLicenseStatus:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseStatusRevokedCheck;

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

    .line 774
    check-cast p1, Lretrofit2/Response;

    invoke-virtual {p0, p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$9;->accept(Lretrofit2/Response;)V

    return-void
.end method

.method public accept(Lretrofit2/Response;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lretrofit2/Response<",
            "Lokhttp3/ResponseBody;",
            ">;)V"
        }
    .end annotation

    .line 778
    invoke-virtual {p1}, Lretrofit2/Response;->code()I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0xc8

    if-lt v0, v2, :cond_2

    invoke-virtual {p1}, Lretrofit2/Response;->code()I

    move-result v0

    const/16 v2, 0x12c

    if-lt v0, v2, :cond_0

    goto :goto_2

    .line 784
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

    .line 785
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 787
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$9;->val$onLicenseStatus:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseStatusRevokedCheck;

    const-string v2, "revoked"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseStatusRevokedCheck;->isRevoked(Ljava/lang/Boolean;)V

    goto :goto_1

    .line 789
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$9;->val$onLicenseStatus:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseStatusRevokedCheck;

    invoke-interface {p1, v1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseStatusRevokedCheck;->isRevoked(Ljava/lang/Boolean;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 792
    :goto_0
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 793
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$9;->val$onLicenseStatus:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseStatusRevokedCheck;

    invoke-interface {p1, v1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseStatusRevokedCheck;->isRevoked(Ljava/lang/Boolean;)V

    :goto_1
    return-void

    .line 779
    :cond_2
    :goto_2
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$9;->val$onLicenseStatus:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseStatusRevokedCheck;

    invoke-interface {p1, v1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseStatusRevokedCheck;->isRevoked(Ljava/lang/Boolean;)V

    return-void
.end method
