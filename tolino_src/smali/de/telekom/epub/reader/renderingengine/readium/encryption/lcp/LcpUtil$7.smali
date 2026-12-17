.class final Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$7;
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
        "Ljava/lang/Throwable;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$onLicenseUpdateFinished:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;)V
    .locals 0

    .line 729
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$7;->val$onLicenseUpdateFinished:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;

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

    .line 729
    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {p0, p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$7;->accept(Ljava/lang/Throwable;)V

    return-void
.end method

.method public accept(Ljava/lang/Throwable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "lcp doLcplLicenseUpdateRequest -> failed"

    .line 732
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 733
    invoke-static {}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->access$800()Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->access$800()Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    invoke-interface {v0}, Lio/reactivex/rxjava3/disposables/Disposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 734
    invoke-static {}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->access$800()Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    invoke-interface {v0}, Lio/reactivex/rxjava3/disposables/Disposable;->dispose()V

    .line 736
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 737
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$7;->val$onLicenseUpdateFinished:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;->licenseUpdateFailed(Ljava/lang/String;)V

    return-void
.end method
