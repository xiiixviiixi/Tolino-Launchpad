.class final Lde/telekom/epub/business/BookFileTracker$Event;
.super Ljava/lang/Object;
.source "BookFileTracker.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/BookFileTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Event"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J\t\u0010\u000b\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000c\u001a\u00020\u0005H\u00c6\u0003J\u001d\u0010\r\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u000e\u001a\u00020\u000f2\u0008\u0010\u0010\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0011\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u0012\u001a\u00020\u0013H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\n\u00a8\u0006\u0014"
    }
    d2 = {
        "Lde/telekom/epub/business/BookFileTracker$Event;",
        "",
        "event",
        "",
        "path",
        "Ljava/io/File;",
        "(ILjava/io/File;)V",
        "getEvent",
        "()I",
        "getPath",
        "()Ljava/io/File;",
        "component1",
        "component2",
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
.field private final event:I

.field private final path:Ljava/io/File;


# direct methods
.method public constructor <init>(ILjava/io/File;)V
    .locals 1

    const-string v0, "path"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lde/telekom/epub/business/BookFileTracker$Event;->event:I

    iput-object p2, p0, Lde/telekom/epub/business/BookFileTracker$Event;->path:Ljava/io/File;

    return-void
.end method

.method public static synthetic copy$default(Lde/telekom/epub/business/BookFileTracker$Event;ILjava/io/File;ILjava/lang/Object;)Lde/telekom/epub/business/BookFileTracker$Event;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget p1, p0, Lde/telekom/epub/business/BookFileTracker$Event;->event:I

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-object p2, p0, Lde/telekom/epub/business/BookFileTracker$Event;->path:Ljava/io/File;

    :cond_1
    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/business/BookFileTracker$Event;->copy(ILjava/io/File;)Lde/telekom/epub/business/BookFileTracker$Event;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lde/telekom/epub/business/BookFileTracker$Event;->event:I

    return v0
.end method

.method public final component2()Ljava/io/File;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/BookFileTracker$Event;->path:Ljava/io/File;

    return-object v0
.end method

.method public final copy(ILjava/io/File;)Lde/telekom/epub/business/BookFileTracker$Event;
    .locals 1

    const-string v0, "path"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lde/telekom/epub/business/BookFileTracker$Event;

    invoke-direct {v0, p1, p2}, Lde/telekom/epub/business/BookFileTracker$Event;-><init>(ILjava/io/File;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lde/telekom/epub/business/BookFileTracker$Event;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lde/telekom/epub/business/BookFileTracker$Event;

    iget v1, p0, Lde/telekom/epub/business/BookFileTracker$Event;->event:I

    iget v3, p1, Lde/telekom/epub/business/BookFileTracker$Event;->event:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lde/telekom/epub/business/BookFileTracker$Event;->path:Ljava/io/File;

    iget-object p1, p1, Lde/telekom/epub/business/BookFileTracker$Event;->path:Ljava/io/File;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getEvent()I
    .locals 1

    .line 131
    iget v0, p0, Lde/telekom/epub/business/BookFileTracker$Event;->event:I

    return v0
.end method

.method public final getPath()Ljava/io/File;
    .locals 1

    .line 131
    iget-object v0, p0, Lde/telekom/epub/business/BookFileTracker$Event;->path:Ljava/io/File;

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    iget v0, p0, Lde/telekom/epub/business/BookFileTracker$Event;->event:I

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lde/telekom/epub/business/BookFileTracker$Event;->path:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Event(event="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/business/BookFileTracker$Event;->event:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", path="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/business/BookFileTracker$Event;->path:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
