.class public final Lde/telekom/epub/business/MultiTransferHandle;
.super Ljava/lang/Object;
.source "DeliverableTransferManager.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B)\u0012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00010\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0002\u0010\tJ\u0006\u0010\u0010\u001a\u00020\u0011J\u000f\u0010\u0012\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003H\u00c6\u0003J\u000f\u0010\u0013\u001a\u0008\u0012\u0004\u0012\u00020\u00010\u0006H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0008H\u00c6\u0003J3\u0010\u0015\u001a\u00020\u00002\u000e\u0008\u0002\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u00032\u000e\u0008\u0002\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00010\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008H\u00c6\u0001J\u0013\u0010\u0016\u001a\u00020\u00172\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0019\u001a\u00020\u001aH\u00d6\u0001J\t\u0010\u001b\u001a\u00020\u001cH\u00d6\u0001R\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0017\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0017\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00010\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u001d"
    }
    d2 = {
        "Lde/telekom/epub/business/MultiTransferHandle;",
        "",
        "handles",
        "",
        "Lde/telekom/epub/business/TransferHandle;",
        "subject",
        "Lio/reactivex/rxjava3/subjects/ReplaySubject;",
        "disposable",
        "Lio/reactivex/rxjava3/disposables/CompositeDisposable;",
        "(Ljava/util/List;Lio/reactivex/rxjava3/subjects/ReplaySubject;Lio/reactivex/rxjava3/disposables/CompositeDisposable;)V",
        "getDisposable",
        "()Lio/reactivex/rxjava3/disposables/CompositeDisposable;",
        "getHandles",
        "()Ljava/util/List;",
        "getSubject",
        "()Lio/reactivex/rxjava3/subjects/ReplaySubject;",
        "abort",
        "",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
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
.field private final disposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

.field private final handles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/TransferHandle;",
            ">;"
        }
    .end annotation
.end field

.field private final subject:Lio/reactivex/rxjava3/subjects/ReplaySubject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/rxjava3/subjects/ReplaySubject<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;Lio/reactivex/rxjava3/subjects/ReplaySubject;Lio/reactivex/rxjava3/disposables/CompositeDisposable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/TransferHandle;",
            ">;",
            "Lio/reactivex/rxjava3/subjects/ReplaySubject<",
            "Ljava/lang/Object;",
            ">;",
            "Lio/reactivex/rxjava3/disposables/CompositeDisposable;",
            ")V"
        }
    .end annotation

    const-string v0, "handles"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "subject"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "disposable"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 916
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 917
    iput-object p1, p0, Lde/telekom/epub/business/MultiTransferHandle;->handles:Ljava/util/List;

    .line 918
    iput-object p2, p0, Lde/telekom/epub/business/MultiTransferHandle;->subject:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    .line 919
    iput-object p3, p0, Lde/telekom/epub/business/MultiTransferHandle;->disposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    return-void
.end method

.method public static synthetic copy$default(Lde/telekom/epub/business/MultiTransferHandle;Ljava/util/List;Lio/reactivex/rxjava3/subjects/ReplaySubject;Lio/reactivex/rxjava3/disposables/CompositeDisposable;ILjava/lang/Object;)Lde/telekom/epub/business/MultiTransferHandle;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lde/telekom/epub/business/MultiTransferHandle;->handles:Ljava/util/List;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-object p2, p0, Lde/telekom/epub/business/MultiTransferHandle;->subject:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-object p3, p0, Lde/telekom/epub/business/MultiTransferHandle;->disposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lde/telekom/epub/business/MultiTransferHandle;->copy(Ljava/util/List;Lio/reactivex/rxjava3/subjects/ReplaySubject;Lio/reactivex/rxjava3/disposables/CompositeDisposable;)Lde/telekom/epub/business/MultiTransferHandle;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final abort()V
    .locals 2

    .line 922
    iget-object v0, p0, Lde/telekom/epub/business/MultiTransferHandle;->handles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/TransferHandle;

    .line 923
    invoke-virtual {v1}, Lde/telekom/epub/business/TransferHandle;->abort()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final component1()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/TransferHandle;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lde/telekom/epub/business/MultiTransferHandle;->handles:Ljava/util/List;

    return-object v0
.end method

.method public final component2()Lio/reactivex/rxjava3/subjects/ReplaySubject;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/rxjava3/subjects/ReplaySubject<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lde/telekom/epub/business/MultiTransferHandle;->subject:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    return-object v0
.end method

.method public final component3()Lio/reactivex/rxjava3/disposables/CompositeDisposable;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/MultiTransferHandle;->disposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    return-object v0
.end method

.method public final copy(Ljava/util/List;Lio/reactivex/rxjava3/subjects/ReplaySubject;Lio/reactivex/rxjava3/disposables/CompositeDisposable;)Lde/telekom/epub/business/MultiTransferHandle;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/TransferHandle;",
            ">;",
            "Lio/reactivex/rxjava3/subjects/ReplaySubject<",
            "Ljava/lang/Object;",
            ">;",
            "Lio/reactivex/rxjava3/disposables/CompositeDisposable;",
            ")",
            "Lde/telekom/epub/business/MultiTransferHandle;"
        }
    .end annotation

    const-string v0, "handles"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "subject"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "disposable"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lde/telekom/epub/business/MultiTransferHandle;

    invoke-direct {v0, p1, p2, p3}, Lde/telekom/epub/business/MultiTransferHandle;-><init>(Ljava/util/List;Lio/reactivex/rxjava3/subjects/ReplaySubject;Lio/reactivex/rxjava3/disposables/CompositeDisposable;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lde/telekom/epub/business/MultiTransferHandle;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lde/telekom/epub/business/MultiTransferHandle;

    iget-object v1, p0, Lde/telekom/epub/business/MultiTransferHandle;->handles:Ljava/util/List;

    iget-object v3, p1, Lde/telekom/epub/business/MultiTransferHandle;->handles:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lde/telekom/epub/business/MultiTransferHandle;->subject:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    iget-object v3, p1, Lde/telekom/epub/business/MultiTransferHandle;->subject:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lde/telekom/epub/business/MultiTransferHandle;->disposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    iget-object p1, p1, Lde/telekom/epub/business/MultiTransferHandle;->disposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getDisposable()Lio/reactivex/rxjava3/disposables/CompositeDisposable;
    .locals 1

    .line 919
    iget-object v0, p0, Lde/telekom/epub/business/MultiTransferHandle;->disposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    return-object v0
.end method

.method public final getHandles()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/TransferHandle;",
            ">;"
        }
    .end annotation

    .line 917
    iget-object v0, p0, Lde/telekom/epub/business/MultiTransferHandle;->handles:Ljava/util/List;

    return-object v0
.end method

.method public final getSubject()Lio/reactivex/rxjava3/subjects/ReplaySubject;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/rxjava3/subjects/ReplaySubject<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 918
    iget-object v0, p0, Lde/telekom/epub/business/MultiTransferHandle;->subject:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/business/MultiTransferHandle;->handles:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lde/telekom/epub/business/MultiTransferHandle;->subject:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    invoke-virtual {v1}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lde/telekom/epub/business/MultiTransferHandle;->disposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MultiTransferHandle(handles="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/business/MultiTransferHandle;->handles:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", subject="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/business/MultiTransferHandle;->subject:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", disposable="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/business/MultiTransferHandle;->disposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
