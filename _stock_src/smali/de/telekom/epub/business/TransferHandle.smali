.class public final Lde/telekom/epub/business/TransferHandle;
.super Ljava/lang/Object;
.source "DeliverableTransferManager.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/TransferHandle$WhenMappings;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000N\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0010\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B+\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u0006\u0010\t\u001a\u00020\n\u00a2\u0006\u0002\u0010\u000bJ\u0006\u0010\u001e\u001a\u00020\u001fJ\t\u0010 \u001a\u00020\u0003H\u00c6\u0003J\u000f\u0010!\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005H\u00c6\u0003J\t\u0010\"\u001a\u00020\u0008H\u00c6\u0003J\t\u0010#\u001a\u00020\nH\u00c6\u0003J7\u0010$\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u000e\u0008\u0002\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u00052\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00082\u0008\u0008\u0002\u0010\t\u001a\u00020\nH\u00c6\u0001J\u0013\u0010%\u001a\u00020\u00082\u0008\u0010&\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\'\u001a\u00020(H\u00d6\u0001J\u0006\u0010)\u001a\u00020\u0008J\u0006\u0010*\u001a\u00020\u0008J\t\u0010+\u001a\u00020,H\u00d6\u0001R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u001c\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013\"\u0004\u0008\u0014\u0010\u0015R\u001a\u0010\u0007\u001a\u00020\u0008X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017\"\u0004\u0008\u0018\u0010\u0019R\u0017\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u001bR\u0011\u0010\t\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u001d\u00a8\u0006-"
    }
    d2 = {
        "Lde/telekom/epub/business/TransferHandle;",
        "",
        "deliverable",
        "Lde/telekom/epub/business/beans/BeanDeliverable;",
        "subject",
        "Lio/reactivex/rxjava3/subjects/ReplaySubject;",
        "Lde/telekom/epub/business/DeliverableTransferProgress;",
        "priority",
        "",
        "type",
        "Lde/telekom/epub/business/TransferType;",
        "(Lde/telekom/epub/business/beans/BeanDeliverable;Lio/reactivex/rxjava3/subjects/ReplaySubject;ZLde/telekom/epub/business/TransferType;)V",
        "aborted",
        "Ljava/util/concurrent/atomic/AtomicBoolean;",
        "getDeliverable",
        "()Lde/telekom/epub/business/beans/BeanDeliverable;",
        "latch",
        "Ljava/util/concurrent/CountDownLatch;",
        "getLatch",
        "()Ljava/util/concurrent/CountDownLatch;",
        "setLatch",
        "(Ljava/util/concurrent/CountDownLatch;)V",
        "getPriority",
        "()Z",
        "setPriority",
        "(Z)V",
        "getSubject",
        "()Lio/reactivex/rxjava3/subjects/ReplaySubject;",
        "getType",
        "()Lde/telekom/epub/business/TransferType;",
        "abort",
        "",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "equals",
        "other",
        "hashCode",
        "",
        "isAborted",
        "needsTransfer",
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
.field private final aborted:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field private latch:Ljava/util/concurrent/CountDownLatch;

.field private priority:Z

.field private final subject:Lio/reactivex/rxjava3/subjects/ReplaySubject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/rxjava3/subjects/ReplaySubject<",
            "Lde/telekom/epub/business/DeliverableTransferProgress;",
            ">;"
        }
    .end annotation
.end field

.field private final type:Lde/telekom/epub/business/TransferType;


# direct methods
.method public constructor <init>(Lde/telekom/epub/business/beans/BeanDeliverable;Lio/reactivex/rxjava3/subjects/ReplaySubject;ZLde/telekom/epub/business/TransferType;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            "Lio/reactivex/rxjava3/subjects/ReplaySubject<",
            "Lde/telekom/epub/business/DeliverableTransferProgress;",
            ">;Z",
            "Lde/telekom/epub/business/TransferType;",
            ")V"
        }
    .end annotation

    const-string v0, "deliverable"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "subject"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "type"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 880
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 881
    iput-object p1, p0, Lde/telekom/epub/business/TransferHandle;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 882
    iput-object p2, p0, Lde/telekom/epub/business/TransferHandle;->subject:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    .line 883
    iput-boolean p3, p0, Lde/telekom/epub/business/TransferHandle;->priority:Z

    .line 884
    iput-object p4, p0, Lde/telekom/epub/business/TransferHandle;->type:Lde/telekom/epub/business/TransferType;

    .line 888
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lde/telekom/epub/business/TransferHandle;->aborted:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method public static synthetic copy$default(Lde/telekom/epub/business/TransferHandle;Lde/telekom/epub/business/beans/BeanDeliverable;Lio/reactivex/rxjava3/subjects/ReplaySubject;ZLde/telekom/epub/business/TransferType;ILjava/lang/Object;)Lde/telekom/epub/business/TransferHandle;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-object p1, p0, Lde/telekom/epub/business/TransferHandle;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget-object p2, p0, Lde/telekom/epub/business/TransferHandle;->subject:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget-boolean p3, p0, Lde/telekom/epub/business/TransferHandle;->priority:Z

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget-object p4, p0, Lde/telekom/epub/business/TransferHandle;->type:Lde/telekom/epub/business/TransferType;

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lde/telekom/epub/business/TransferHandle;->copy(Lde/telekom/epub/business/beans/BeanDeliverable;Lio/reactivex/rxjava3/subjects/ReplaySubject;ZLde/telekom/epub/business/TransferType;)Lde/telekom/epub/business/TransferHandle;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final abort()V
    .locals 2

    .line 895
    iget-object v0, p0, Lde/telekom/epub/business/TransferHandle;->aborted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 896
    iget-object v0, p0, Lde/telekom/epub/business/TransferHandle;->latch:Ljava/util/concurrent/CountDownLatch;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    :goto_0
    return-void
.end method

.method public final component1()Lde/telekom/epub/business/beans/BeanDeliverable;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/TransferHandle;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-object v0
.end method

.method public final component2()Lio/reactivex/rxjava3/subjects/ReplaySubject;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/rxjava3/subjects/ReplaySubject<",
            "Lde/telekom/epub/business/DeliverableTransferProgress;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lde/telekom/epub/business/TransferHandle;->subject:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    return-object v0
.end method

.method public final component3()Z
    .locals 1

    iget-boolean v0, p0, Lde/telekom/epub/business/TransferHandle;->priority:Z

    return v0
.end method

.method public final component4()Lde/telekom/epub/business/TransferType;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/TransferHandle;->type:Lde/telekom/epub/business/TransferType;

    return-object v0
.end method

.method public final copy(Lde/telekom/epub/business/beans/BeanDeliverable;Lio/reactivex/rxjava3/subjects/ReplaySubject;ZLde/telekom/epub/business/TransferType;)Lde/telekom/epub/business/TransferHandle;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            "Lio/reactivex/rxjava3/subjects/ReplaySubject<",
            "Lde/telekom/epub/business/DeliverableTransferProgress;",
            ">;Z",
            "Lde/telekom/epub/business/TransferType;",
            ")",
            "Lde/telekom/epub/business/TransferHandle;"
        }
    .end annotation

    const-string v0, "deliverable"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "subject"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "type"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lde/telekom/epub/business/TransferHandle;

    invoke-direct {v0, p1, p2, p3, p4}, Lde/telekom/epub/business/TransferHandle;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;Lio/reactivex/rxjava3/subjects/ReplaySubject;ZLde/telekom/epub/business/TransferType;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lde/telekom/epub/business/TransferHandle;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lde/telekom/epub/business/TransferHandle;

    iget-object v1, p0, Lde/telekom/epub/business/TransferHandle;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v3, p1, Lde/telekom/epub/business/TransferHandle;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lde/telekom/epub/business/TransferHandle;->subject:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    iget-object v3, p1, Lde/telekom/epub/business/TransferHandle;->subject:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-boolean v1, p0, Lde/telekom/epub/business/TransferHandle;->priority:Z

    iget-boolean v3, p1, Lde/telekom/epub/business/TransferHandle;->priority:Z

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lde/telekom/epub/business/TransferHandle;->type:Lde/telekom/epub/business/TransferType;

    iget-object p1, p1, Lde/telekom/epub/business/TransferHandle;->type:Lde/telekom/epub/business/TransferType;

    if-eq v1, p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getDeliverable()Lde/telekom/epub/business/beans/BeanDeliverable;
    .locals 1

    .line 881
    iget-object v0, p0, Lde/telekom/epub/business/TransferHandle;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-object v0
.end method

.method public final getLatch()Ljava/util/concurrent/CountDownLatch;
    .locals 1

    .line 886
    iget-object v0, p0, Lde/telekom/epub/business/TransferHandle;->latch:Ljava/util/concurrent/CountDownLatch;

    return-object v0
.end method

.method public final getPriority()Z
    .locals 1

    .line 883
    iget-boolean v0, p0, Lde/telekom/epub/business/TransferHandle;->priority:Z

    return v0
.end method

.method public final getSubject()Lio/reactivex/rxjava3/subjects/ReplaySubject;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/rxjava3/subjects/ReplaySubject<",
            "Lde/telekom/epub/business/DeliverableTransferProgress;",
            ">;"
        }
    .end annotation

    .line 882
    iget-object v0, p0, Lde/telekom/epub/business/TransferHandle;->subject:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    return-object v0
.end method

.method public final getType()Lde/telekom/epub/business/TransferType;
    .locals 1

    .line 884
    iget-object v0, p0, Lde/telekom/epub/business/TransferHandle;->type:Lde/telekom/epub/business/TransferType;

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/business/TransferHandle;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lde/telekom/epub/business/TransferHandle;->subject:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    invoke-virtual {v1}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lde/telekom/epub/business/TransferHandle;->priority:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    :cond_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lde/telekom/epub/business/TransferHandle;->type:Lde/telekom/epub/business/TransferType;

    invoke-virtual {v1}, Lde/telekom/epub/business/TransferType;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public final isAborted()Z
    .locals 1

    .line 891
    iget-object v0, p0, Lde/telekom/epub/business/TransferHandle;->aborted:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method public final needsTransfer()Z
    .locals 4

    .line 900
    iget-object v0, p0, Lde/telekom/epub/business/TransferHandle;->type:Lde/telekom/epub/business/TransferType;

    sget-object v1, Lde/telekom/epub/business/TransferHandle$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Lde/telekom/epub/business/TransferType;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    const/4 v3, 0x2

    if-ne v0, v3, :cond_1

    .line 902
    iget-object v0, p0, Lde/telekom/epub/business/TransferHandle;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContent()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/business/TransferHandle;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isInCloud()Z

    move-result v0

    if-nez v0, :cond_3

    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/TransferHandle;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v0

    sget-object v3, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    if-ne v0, v3, :cond_4

    goto :goto_0

    :cond_1
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 901
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/business/TransferHandle;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContent()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lde/telekom/epub/business/TransferHandle;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isInCloud()Z

    move-result v0

    if-nez v0, :cond_4

    :cond_3
    :goto_0
    const/4 v1, 0x1

    :cond_4
    return v1
.end method

.method public final setLatch(Ljava/util/concurrent/CountDownLatch;)V
    .locals 0

    .line 886
    iput-object p1, p0, Lde/telekom/epub/business/TransferHandle;->latch:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method

.method public final setPriority(Z)V
    .locals 0

    .line 883
    iput-boolean p1, p0, Lde/telekom/epub/business/TransferHandle;->priority:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "TransferHandle(deliverable="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/business/TransferHandle;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", subject="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/business/TransferHandle;->subject:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", priority="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lde/telekom/epub/business/TransferHandle;->priority:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/business/TransferHandle;->type:Lde/telekom/epub/business/TransferType;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
