.class final Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$5;
.super Ljava/lang/Object;
.source "LcpUtil.java"

# interfaces
.implements Lcom/koushikdutta/async/future/FutureCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->handleRenewReturnRequest(Landroid/content/Context;ZLjava/lang/String;Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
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
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$isReturn:Z

.field final synthetic val$onLicenseUpdateFinished:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;ZLandroid/content/Context;)V
    .locals 0

    .line 669
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$5;->val$onLicenseUpdateFinished:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;

    iput-boolean p2, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$5;->val$isReturn:Z

    iput-object p3, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$5;->val$context:Landroid/content/Context;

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

    .line 672
    invoke-static {p1, p2}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->access$300(Ljava/lang/Exception;Lcom/koushikdutta/ion/Response;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 674
    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$5;->val$onLicenseUpdateFinished:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;

    invoke-interface {p2, p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;->licenseUpdateFailed(Ljava/lang/String;)V

    return-void

    .line 679
    :cond_0
    :try_start_0
    invoke-virtual {p2}, Lcom/koushikdutta/ion/Response;->getResult()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/InputStream;

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->access$400(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p1

    iget-boolean p2, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$5;->val$isReturn:Z

    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$5;->val$onLicenseUpdateFinished:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;

    invoke-static {p1, p2, v0}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->access$500(Ljava/lang/String;ZLde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 681
    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$5;->val$context:Landroid/content/Context;

    iget-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$5;->val$isReturn:Z

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$5;->val$onLicenseUpdateFinished:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;

    invoke-static {p2, p1, v0, v1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->access$600(Landroid/content/Context;Ljava/lang/String;ZLde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 684
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 685
    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$5;->val$onLicenseUpdateFinished:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;->licenseUpdateFailed(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public bridge synthetic onCompleted(Ljava/lang/Exception;Ljava/lang/Object;)V
    .locals 0

    .line 669
    check-cast p2, Lcom/koushikdutta/ion/Response;

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$5;->onCompleted(Ljava/lang/Exception;Lcom/koushikdutta/ion/Response;)V

    return-void
.end method
