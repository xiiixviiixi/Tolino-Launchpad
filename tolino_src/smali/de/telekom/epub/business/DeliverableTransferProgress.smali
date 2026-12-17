.class public final Lde/telekom/epub/business/DeliverableTransferProgress;
.super Ljava/lang/Object;
.source "DeliverableTransferManager.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u000c\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0007J\t\u0010\r\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000e\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u000f\u001a\u00020\u0005H\u00c6\u0003J\'\u0010\u0010\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u0011\u001a\u00020\u00122\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0014\u001a\u00020\u0005H\u00d6\u0001J\t\u0010\u0015\u001a\u00020\u0016H\u00d6\u0001R\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\u00a8\u0006\u0017"
    }
    d2 = {
        "Lde/telekom/epub/business/DeliverableTransferProgress;",
        "",
        "deliverable",
        "Lde/telekom/epub/business/beans/BeanDeliverable;",
        "bytesTransferred",
        "",
        "bytesTotal",
        "(Lde/telekom/epub/business/beans/BeanDeliverable;II)V",
        "getBytesTotal",
        "()I",
        "getBytesTransferred",
        "getDeliverable",
        "()Lde/telekom/epub/business/beans/BeanDeliverable;",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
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
.field private final bytesTotal:I

.field private final bytesTransferred:I

.field private final deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;


# direct methods
.method public constructor <init>(Lde/telekom/epub/business/beans/BeanDeliverable;II)V
    .locals 1

    const-string v0, "deliverable"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 867
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 868
    iput-object p1, p0, Lde/telekom/epub/business/DeliverableTransferProgress;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 869
    iput p2, p0, Lde/telekom/epub/business/DeliverableTransferProgress;->bytesTransferred:I

    .line 870
    iput p3, p0, Lde/telekom/epub/business/DeliverableTransferProgress;->bytesTotal:I

    return-void
.end method

.method public static synthetic copy$default(Lde/telekom/epub/business/DeliverableTransferProgress;Lde/telekom/epub/business/beans/BeanDeliverable;IIILjava/lang/Object;)Lde/telekom/epub/business/DeliverableTransferProgress;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lde/telekom/epub/business/DeliverableTransferProgress;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget p2, p0, Lde/telekom/epub/business/DeliverableTransferProgress;->bytesTransferred:I

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget p3, p0, Lde/telekom/epub/business/DeliverableTransferProgress;->bytesTotal:I

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lde/telekom/epub/business/DeliverableTransferProgress;->copy(Lde/telekom/epub/business/beans/BeanDeliverable;II)Lde/telekom/epub/business/DeliverableTransferProgress;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lde/telekom/epub/business/beans/BeanDeliverable;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/DeliverableTransferProgress;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-object v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lde/telekom/epub/business/DeliverableTransferProgress;->bytesTransferred:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lde/telekom/epub/business/DeliverableTransferProgress;->bytesTotal:I

    return v0
.end method

.method public final copy(Lde/telekom/epub/business/beans/BeanDeliverable;II)Lde/telekom/epub/business/DeliverableTransferProgress;
    .locals 1

    const-string v0, "deliverable"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lde/telekom/epub/business/DeliverableTransferProgress;

    invoke-direct {v0, p1, p2, p3}, Lde/telekom/epub/business/DeliverableTransferProgress;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;II)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lde/telekom/epub/business/DeliverableTransferProgress;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lde/telekom/epub/business/DeliverableTransferProgress;

    iget-object v1, p0, Lde/telekom/epub/business/DeliverableTransferProgress;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v3, p1, Lde/telekom/epub/business/DeliverableTransferProgress;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lde/telekom/epub/business/DeliverableTransferProgress;->bytesTransferred:I

    iget v3, p1, Lde/telekom/epub/business/DeliverableTransferProgress;->bytesTransferred:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lde/telekom/epub/business/DeliverableTransferProgress;->bytesTotal:I

    iget p1, p1, Lde/telekom/epub/business/DeliverableTransferProgress;->bytesTotal:I

    if-eq v1, p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getBytesTotal()I
    .locals 1

    .line 870
    iget v0, p0, Lde/telekom/epub/business/DeliverableTransferProgress;->bytesTotal:I

    return v0
.end method

.method public final getBytesTransferred()I
    .locals 1

    .line 869
    iget v0, p0, Lde/telekom/epub/business/DeliverableTransferProgress;->bytesTransferred:I

    return v0
.end method

.method public final getDeliverable()Lde/telekom/epub/business/beans/BeanDeliverable;
    .locals 1

    .line 868
    iget-object v0, p0, Lde/telekom/epub/business/DeliverableTransferProgress;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/business/DeliverableTransferProgress;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lde/telekom/epub/business/DeliverableTransferProgress;->bytesTransferred:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lde/telekom/epub/business/DeliverableTransferProgress;->bytesTotal:I

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DeliverableTransferProgress(deliverable="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/business/DeliverableTransferProgress;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", bytesTransferred="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/business/DeliverableTransferProgress;->bytesTransferred:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", bytesTotal="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/business/DeliverableTransferProgress;->bytesTotal:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
