.class final Lde/telekom/epub/business/HttpTransferManager$QueueEntry;
.super Ljava/lang/Object;
.source "HttpTransferManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/HttpTransferManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "QueueEntry"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0019\n\u0002\u0010\u0008\n\u0002\u0008\u0003\u0008\u0082\u0008\u0018\u00002\u00020\u0001B5\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\t\u0012\u0006\u0010\n\u001a\u00020\u000b\u0012\u0006\u0010\u000c\u001a\u00020\r\u00a2\u0006\u0002\u0010\u000eJ\t\u0010\u001d\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001e\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u001f\u001a\u00020\u0007H\u00c6\u0003J\t\u0010 \u001a\u00020\tH\u00c6\u0003J\t\u0010!\u001a\u00020\u000bH\u00c6\u0003J\t\u0010\"\u001a\u00020\rH\u00c6\u0003JE\u0010#\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\n\u001a\u00020\u000b2\u0008\u0008\u0002\u0010\u000c\u001a\u00020\rH\u00c6\u0001J\u0013\u0010$\u001a\u00020\r2\u0008\u0010%\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010&\u001a\u00020\'H\u00d6\u0001J\u001e\u0010(\u001a\u00020\r2\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tJ\t\u0010)\u001a\u00020\u0007H\u00d6\u0001R\u0011\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R\u001a\u0010\u000c\u001a\u00020\rX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016\"\u0004\u0008\u0017\u0010\u0018R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u001aR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u001c\u00a8\u0006*"
    }
    d2 = {
        "Lde/telekom/epub/business/HttpTransferManager$QueueEntry;",
        "",
        "job",
        "Lde/telekom/epub/business/Job;",
        "type",
        "Lde/telekom/epub/business/TransferType;",
        "url",
        "",
        "path",
        "Ljava/io/File;",
        "handle",
        "Lde/telekom/epub/business/HttpTransferHandle;",
        "priority",
        "",
        "(Lde/telekom/epub/business/Job;Lde/telekom/epub/business/TransferType;Ljava/lang/String;Ljava/io/File;Lde/telekom/epub/business/HttpTransferHandle;Z)V",
        "getHandle",
        "()Lde/telekom/epub/business/HttpTransferHandle;",
        "getJob",
        "()Lde/telekom/epub/business/Job;",
        "getPath",
        "()Ljava/io/File;",
        "getPriority",
        "()Z",
        "setPriority",
        "(Z)V",
        "getType",
        "()Lde/telekom/epub/business/TransferType;",
        "getUrl",
        "()Ljava/lang/String;",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "copy",
        "equals",
        "other",
        "hashCode",
        "",
        "isSame",
        "toString",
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
.field private final handle:Lde/telekom/epub/business/HttpTransferHandle;

.field private final job:Lde/telekom/epub/business/Job;

.field private final path:Ljava/io/File;

.field private priority:Z

.field private final type:Lde/telekom/epub/business/TransferType;

.field private final url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lde/telekom/epub/business/Job;Lde/telekom/epub/business/TransferType;Ljava/lang/String;Ljava/io/File;Lde/telekom/epub/business/HttpTransferHandle;Z)V
    .locals 1

    const-string v0, "job"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "type"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "url"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "path"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "handle"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 182
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 183
    iput-object p1, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->job:Lde/telekom/epub/business/Job;

    .line 184
    iput-object p2, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->type:Lde/telekom/epub/business/TransferType;

    .line 185
    iput-object p3, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->url:Ljava/lang/String;

    .line 186
    iput-object p4, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->path:Ljava/io/File;

    .line 187
    iput-object p5, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->handle:Lde/telekom/epub/business/HttpTransferHandle;

    .line 188
    iput-boolean p6, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->priority:Z

    return-void
.end method

.method public static synthetic copy$default(Lde/telekom/epub/business/HttpTransferManager$QueueEntry;Lde/telekom/epub/business/Job;Lde/telekom/epub/business/TransferType;Ljava/lang/String;Ljava/io/File;Lde/telekom/epub/business/HttpTransferHandle;ZILjava/lang/Object;)Lde/telekom/epub/business/HttpTransferManager$QueueEntry;
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-object p1, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->job:Lde/telekom/epub/business/Job;

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget-object p2, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->type:Lde/telekom/epub/business/TransferType;

    :cond_1
    move-object p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    iget-object p3, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->url:Ljava/lang/String;

    :cond_2
    move-object v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    iget-object p4, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->path:Ljava/io/File;

    :cond_3
    move-object v1, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_4

    iget-object p5, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->handle:Lde/telekom/epub/business/HttpTransferHandle;

    :cond_4
    move-object v2, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_5

    iget-boolean p6, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->priority:Z

    :cond_5
    move v3, p6

    move-object p2, p0

    move-object p3, p1

    move-object p4, p8

    move-object p5, v0

    move-object p6, v1

    move-object p7, v2

    move p8, v3

    invoke-virtual/range {p2 .. p8}, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->copy(Lde/telekom/epub/business/Job;Lde/telekom/epub/business/TransferType;Ljava/lang/String;Ljava/io/File;Lde/telekom/epub/business/HttpTransferHandle;Z)Lde/telekom/epub/business/HttpTransferManager$QueueEntry;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lde/telekom/epub/business/Job;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->job:Lde/telekom/epub/business/Job;

    return-object v0
.end method

.method public final component2()Lde/telekom/epub/business/TransferType;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->type:Lde/telekom/epub/business/TransferType;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->url:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/io/File;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->path:Ljava/io/File;

    return-object v0
.end method

.method public final component5()Lde/telekom/epub/business/HttpTransferHandle;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->handle:Lde/telekom/epub/business/HttpTransferHandle;

    return-object v0
.end method

.method public final component6()Z
    .locals 1

    iget-boolean v0, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->priority:Z

    return v0
.end method

.method public final copy(Lde/telekom/epub/business/Job;Lde/telekom/epub/business/TransferType;Ljava/lang/String;Ljava/io/File;Lde/telekom/epub/business/HttpTransferHandle;Z)Lde/telekom/epub/business/HttpTransferManager$QueueEntry;
    .locals 8

    const-string v0, "job"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "type"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "url"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "path"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "handle"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move v7, p6

    invoke-direct/range {v1 .. v7}, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;-><init>(Lde/telekom/epub/business/Job;Lde/telekom/epub/business/TransferType;Ljava/lang/String;Ljava/io/File;Lde/telekom/epub/business/HttpTransferHandle;Z)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;

    iget-object v1, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->job:Lde/telekom/epub/business/Job;

    iget-object v3, p1, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->job:Lde/telekom/epub/business/Job;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->type:Lde/telekom/epub/business/TransferType;

    iget-object v3, p1, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->type:Lde/telekom/epub/business/TransferType;

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->url:Ljava/lang/String;

    iget-object v3, p1, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->url:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->path:Ljava/io/File;

    iget-object v3, p1, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->path:Ljava/io/File;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->handle:Lde/telekom/epub/business/HttpTransferHandle;

    iget-object v3, p1, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->handle:Lde/telekom/epub/business/HttpTransferHandle;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget-boolean v1, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->priority:Z

    iget-boolean p1, p1, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->priority:Z

    if-eq v1, p1, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getHandle()Lde/telekom/epub/business/HttpTransferHandle;
    .locals 1

    .line 187
    iget-object v0, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->handle:Lde/telekom/epub/business/HttpTransferHandle;

    return-object v0
.end method

.method public final getJob()Lde/telekom/epub/business/Job;
    .locals 1

    .line 183
    iget-object v0, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->job:Lde/telekom/epub/business/Job;

    return-object v0
.end method

.method public final getPath()Ljava/io/File;
    .locals 1

    .line 186
    iget-object v0, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->path:Ljava/io/File;

    return-object v0
.end method

.method public final getPriority()Z
    .locals 1

    .line 188
    iget-boolean v0, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->priority:Z

    return v0
.end method

.method public final getType()Lde/telekom/epub/business/TransferType;
    .locals 1

    .line 184
    iget-object v0, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->type:Lde/telekom/epub/business/TransferType;

    return-object v0
.end method

.method public final getUrl()Ljava/lang/String;
    .locals 1

    .line 185
    iget-object v0, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->url:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->job:Lde/telekom/epub/business/Job;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->type:Lde/telekom/epub/business/TransferType;

    invoke-virtual {v1}, Lde/telekom/epub/business/TransferType;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->url:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->path:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->handle:Lde/telekom/epub/business/HttpTransferHandle;

    invoke-virtual {v1}, Lde/telekom/epub/business/HttpTransferHandle;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->priority:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    :cond_0
    add-int/2addr v0, v1

    return v0
.end method

.method public final isSame(Lde/telekom/epub/business/TransferType;Ljava/lang/String;Ljava/io/File;)Z
    .locals 1

    const-string/jumbo v0, "type"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "url"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "path"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 191
    iget-object v0, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->type:Lde/telekom/epub/business/TransferType;

    if-ne v0, p1, :cond_0

    iget-object p1, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->url:Ljava/lang/String;

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->path:Ljava/io/File;

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final setPriority(Z)V
    .locals 0

    .line 188
    iput-boolean p1, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->priority:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "QueueEntry(job="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->job:Lde/telekom/epub/business/Job;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->type:Lde/telekom/epub/business/TransferType;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", url="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", path="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->path:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", handle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->handle:Lde/telekom/epub/business/HttpTransferHandle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", priority="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->priority:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
