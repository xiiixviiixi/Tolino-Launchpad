.class public final Lde/telekom/epub/business/HttpTransferHandle;
.super Ljava/lang/Object;
.source "HttpTransferManager.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\u0018\u00002\u00020\u0001B\u000f\u0008\u0000\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0006\u0010\u000e\u001a\u00020\u000fR\u0011\u0010\u0005\u001a\u00020\u00068F\u00a2\u0006\u0006\u001a\u0004\u0008\u0007\u0010\u0008R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0017\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\n8F\u00a2\u0006\u0006\u001a\u0004\u0008\u000c\u0010\r\u00a8\u0006\u0010"
    }
    d2 = {
        "Lde/telekom/epub/business/HttpTransferHandle;",
        "",
        "job",
        "Lde/telekom/epub/business/Job;",
        "(Lde/telekom/epub/business/Job;)V",
        "aborted",
        "",
        "getAborted",
        "()Z",
        "progress",
        "Lio/reactivex/rxjava3/subjects/ReplaySubject;",
        "Lde/telekom/epub/business/TransferProgress;",
        "getProgress",
        "()Lio/reactivex/rxjava3/subjects/ReplaySubject;",
        "abort",
        "",
        "ePub_V200_eInk_api19Release"
    }
    k = 0x1
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# instance fields
.field private final job:Lde/telekom/epub/business/Job;


# direct methods
.method public constructor <init>(Lde/telekom/epub/business/Job;)V
    .locals 1

    const-string v0, "job"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/HttpTransferHandle;->job:Lde/telekom/epub/business/Job;

    return-void
.end method


# virtual methods
.method public final abort()V
    .locals 1

    .line 38
    iget-object v0, p0, Lde/telekom/epub/business/HttpTransferHandle;->job:Lde/telekom/epub/business/Job;

    invoke-interface {v0}, Lde/telekom/epub/business/Job;->abort()V

    return-void
.end method

.method public final getAborted()Z
    .locals 1

    .line 35
    iget-object v0, p0, Lde/telekom/epub/business/HttpTransferHandle;->job:Lde/telekom/epub/business/Job;

    invoke-interface {v0}, Lde/telekom/epub/business/Job;->isAborted()Z

    move-result v0

    return v0
.end method

.method public final getProgress()Lio/reactivex/rxjava3/subjects/ReplaySubject;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/rxjava3/subjects/ReplaySubject<",
            "Lde/telekom/epub/business/TransferProgress;",
            ">;"
        }
    .end annotation

    .line 34
    iget-object v0, p0, Lde/telekom/epub/business/HttpTransferHandle;->job:Lde/telekom/epub/business/Job;

    invoke-interface {v0}, Lde/telekom/epub/business/Job;->progress()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object v0

    return-object v0
.end method
