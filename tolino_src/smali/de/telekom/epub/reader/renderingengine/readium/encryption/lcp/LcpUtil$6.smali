.class final Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$6;
.super Ljava/lang/Object;
.source "LcpUtil.java"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->doLcplLicenseUpdateRequest(Landroid/content/Context;Ljava/lang/String;ZLde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;)V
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
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$isReturn:Z

.field final synthetic val$onLicenseUpdateFinished:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;


# direct methods
.method constructor <init>(ZLde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;Landroid/content/Context;)V
    .locals 0

    .line 710
    iput-boolean p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$6;->val$isReturn:Z

    iput-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$6;->val$onLicenseUpdateFinished:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;

    iput-object p3, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$6;->val$context:Landroid/content/Context;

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

    .line 710
    check-cast p1, Lretrofit2/Response;

    invoke-virtual {p0, p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$6;->accept(Lretrofit2/Response;)V

    return-void
.end method

.method public accept(Lretrofit2/Response;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lretrofit2/Response<",
            "Lokhttp3/ResponseBody;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "lcp doLcplLicenseUpdateRequest -> success"

    .line 713
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 714
    iget-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$6;->val$isReturn:Z

    if-eqz v0, :cond_0

    .line 715
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$6;->val$onLicenseUpdateFinished:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;

    const-wide/16 v0, -0x1

    invoke-interface {p1, v0, v1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;->licenseUpdateSuccessful(J)V

    return-void

    .line 720
    :cond_0
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$6;->val$context:Landroid/content/Context;

    invoke-virtual {p1}, Lretrofit2/Response;->body()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lokhttp3/ResponseBody;

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object p1

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$6;->val$onLicenseUpdateFinished:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;

    invoke-static {v0, p1, v1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->access$700(Landroid/content/Context;Ljava/io/InputStream;Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 722
    :goto_0
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 723
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$6;->val$onLicenseUpdateFinished:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;->licenseUpdateFailed(Ljava/lang/String;)V

    .line 725
    :goto_1
    invoke-static {}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->access$800()Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-static {}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->access$800()Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    invoke-interface {p1}, Lio/reactivex/rxjava3/disposables/Disposable;->isDisposed()Z

    move-result p1

    if-nez p1, :cond_1

    .line 726
    invoke-static {}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->access$800()Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    invoke-interface {p1}, Lio/reactivex/rxjava3/disposables/Disposable;->dispose()V

    :cond_1
    return-void
.end method
