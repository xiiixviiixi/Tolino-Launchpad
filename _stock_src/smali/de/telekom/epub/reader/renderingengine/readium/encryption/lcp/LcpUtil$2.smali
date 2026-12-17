.class final Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$2;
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
        "Ljava/lang/Throwable;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$status:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;)V
    .locals 0

    .line 510
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$2;->val$status:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;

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

    .line 510
    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {p0, p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$2;->accept(Ljava/lang/Throwable;)V

    return-void
.end method

.method public accept(Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 513
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 514
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$2;->val$status:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;

    invoke-interface {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;->checkFailed()V

    return-void
.end method
