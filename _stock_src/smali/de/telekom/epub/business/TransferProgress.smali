.class public final Lde/telekom/epub/business/TransferProgress;
.super Ljava/lang/Object;
.source "HttpTransferManager.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\u0008\t\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0005J\t\u0010\t\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\n\u001a\u00020\u0003H\u00c6\u0003J\u001d\u0010\u000b\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001J\t\u0010\u0011\u001a\u00020\u0012H\u00d6\u0001R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\u0007\u00a8\u0006\u0013"
    }
    d2 = {
        "Lde/telekom/epub/business/TransferProgress;",
        "",
        "bytesTransferred",
        "",
        "bytesTotal",
        "(JJ)V",
        "getBytesTotal",
        "()J",
        "getBytesTransferred",
        "component1",
        "component2",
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
.field private final bytesTotal:J

.field private final bytesTransferred:J


# direct methods
.method public constructor <init>(JJ)V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lde/telekom/epub/business/TransferProgress;->bytesTransferred:J

    iput-wide p3, p0, Lde/telekom/epub/business/TransferProgress;->bytesTotal:J

    return-void
.end method

.method public static synthetic copy$default(Lde/telekom/epub/business/TransferProgress;JJILjava/lang/Object;)Lde/telekom/epub/business/TransferProgress;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-wide p1, p0, Lde/telekom/epub/business/TransferProgress;->bytesTransferred:J

    :cond_0
    and-int/lit8 p5, p5, 0x2

    if-eqz p5, :cond_1

    iget-wide p3, p0, Lde/telekom/epub/business/TransferProgress;->bytesTotal:J

    :cond_1
    invoke-virtual {p0, p1, p2, p3, p4}, Lde/telekom/epub/business/TransferProgress;->copy(JJ)Lde/telekom/epub/business/TransferProgress;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lde/telekom/epub/business/TransferProgress;->bytesTransferred:J

    return-wide v0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lde/telekom/epub/business/TransferProgress;->bytesTotal:J

    return-wide v0
.end method

.method public final copy(JJ)Lde/telekom/epub/business/TransferProgress;
    .locals 1

    new-instance v0, Lde/telekom/epub/business/TransferProgress;

    invoke-direct {v0, p1, p2, p3, p4}, Lde/telekom/epub/business/TransferProgress;-><init>(JJ)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lde/telekom/epub/business/TransferProgress;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lde/telekom/epub/business/TransferProgress;

    iget-wide v3, p0, Lde/telekom/epub/business/TransferProgress;->bytesTransferred:J

    iget-wide v5, p1, Lde/telekom/epub/business/TransferProgress;->bytesTransferred:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lde/telekom/epub/business/TransferProgress;->bytesTotal:J

    iget-wide v5, p1, Lde/telekom/epub/business/TransferProgress;->bytesTotal:J

    cmp-long p1, v3, v5

    if-eqz p1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getBytesTotal()J
    .locals 2

    .line 22
    iget-wide v0, p0, Lde/telekom/epub/business/TransferProgress;->bytesTotal:J

    return-wide v0
.end method

.method public final getBytesTransferred()J
    .locals 2

    .line 22
    iget-wide v0, p0, Lde/telekom/epub/business/TransferProgress;->bytesTransferred:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 3

    iget-wide v0, p0, Lde/telekom/epub/business/TransferProgress;->bytesTransferred:J

    invoke-static {v0, v1}, L$r8$backportedMethods$utility$Long$1$hashCode;->hashCode(J)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lde/telekom/epub/business/TransferProgress;->bytesTotal:J

    invoke-static {v1, v2}, L$r8$backportedMethods$utility$Long$1$hashCode;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "TransferProgress(bytesTransferred="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lde/telekom/epub/business/TransferProgress;->bytesTransferred:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", bytesTotal="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lde/telekom/epub/business/TransferProgress;->bytesTotal:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
