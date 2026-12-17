.class public Lcom/hughes/util/raf/RAFList;
.super Ljava/util/AbstractList;
.source "RAFList.java"

# interfaces
.implements Ljava/util/RandomAccess;
.implements Lj$/util/List;
.implements Lj$/util/Collection;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/util/AbstractList<",
        "TT;>;",
        "Ljava/util/RandomAccess;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final LONG_BYTES:I = 0x8


# instance fields
.field final endOffset:J

.field final raf:Ljava/io/RandomAccessFile;

.field final serializer:Lcom/hughes/util/raf/RAFListSerializer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/hughes/util/raf/RAFListSerializer<",
            "TT;>;"
        }
    .end annotation
.end field

.field final size:I

.field final tocOffset:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/io/RandomAccessFile;Lcom/hughes/util/raf/RAFListSerializer;J)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/RandomAccessFile;",
            "Lcom/hughes/util/raf/RAFListSerializer<",
            "TT;>;J)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 35
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 36
    monitor-enter p1

    .line 37
    :try_start_0
    iput-object p1, p0, Lcom/hughes/util/raf/RAFList;->raf:Ljava/io/RandomAccessFile;

    .line 38
    iput-object p2, p0, Lcom/hughes/util/raf/RAFList;->serializer:Lcom/hughes/util/raf/RAFListSerializer;

    .line 39
    invoke-virtual {p1, p3, p4}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 40
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readInt()I

    move-result p2

    iput p2, p0, Lcom/hughes/util/raf/RAFList;->size:I

    .line 41
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide p2

    iput-wide p2, p0, Lcom/hughes/util/raf/RAFList;->tocOffset:J

    .line 43
    iget p4, p0, Lcom/hughes/util/raf/RAFList;->size:I

    mul-int/lit8 p4, p4, 0x8

    int-to-long v0, p4

    add-long/2addr p2, v0

    invoke-virtual {p1, p2, p3}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 44
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readLong()J

    move-result-wide p2

    iput-wide p2, p0, Lcom/hughes/util/raf/RAFList;->endOffset:J

    .line 45
    invoke-virtual {p1, p2, p3}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 46
    monitor-exit p1

    return-void

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2
.end method

.method public static create(Ljava/io/RandomAccessFile;Lcom/hughes/util/raf/RAFListSerializer;J)Lcom/hughes/util/raf/RAFList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/io/RandomAccessFile;",
            "Lcom/hughes/util/raf/RAFListSerializer<",
            "TT;>;J)",
            "Lcom/hughes/util/raf/RAFList<",
            "TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    new-instance v0, Lcom/hughes/util/raf/RAFList;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/hughes/util/raf/RAFList;-><init>(Ljava/io/RandomAccessFile;Lcom/hughes/util/raf/RAFListSerializer;J)V

    return-object v0
.end method

.method public static create(Ljava/io/RandomAccessFile;Lcom/hughes/util/raf/RAFSerializer;J)Lcom/hughes/util/raf/RAFList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/io/RandomAccessFile;",
            "Lcom/hughes/util/raf/RAFSerializer<",
            "TT;>;J)",
            "Lcom/hughes/util/raf/RAFList<",
            "TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 87
    new-instance v0, Lcom/hughes/util/raf/RAFList;

    invoke-static {p1}, Lcom/hughes/util/raf/RAFList;->getWrapper(Lcom/hughes/util/raf/RAFSerializer;)Lcom/hughes/util/raf/RAFListSerializer;

    move-result-object p1

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/hughes/util/raf/RAFList;-><init>(Ljava/io/RandomAccessFile;Lcom/hughes/util/raf/RAFListSerializer;J)V

    return-object v0
.end method

.method public static getWrapper(Lcom/hughes/util/raf/RAFSerializer;)Lcom/hughes/util/raf/RAFListSerializer;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/hughes/util/raf/RAFSerializer<",
            "TT;>;)",
            "Lcom/hughes/util/raf/RAFListSerializer<",
            "TT;>;"
        }
    .end annotation

    .line 121
    new-instance v0, Lcom/hughes/util/raf/RAFListSerializer$Wrapper;

    invoke-direct {v0, p0}, Lcom/hughes/util/raf/RAFListSerializer$Wrapper;-><init>(Lcom/hughes/util/raf/RAFSerializer;)V

    return-object v0
.end method

.method public static write(Ljava/io/RandomAccessFile;Ljava/util/Collection;Lcom/hughes/util/raf/RAFListSerializer;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/io/RandomAccessFile;",
            "Ljava/util/Collection<",
            "TT;>;",
            "Lcom/hughes/util/raf/RAFListSerializer<",
            "TT;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 93
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/io/RandomAccessFile;->writeInt(I)V

    .line 94
    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v0

    .line 95
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    mul-int/lit8 v2, v2, 0x8

    int-to-long v2, v2

    add-long/2addr v2, v0

    invoke-virtual {p0, v2, v3}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 97
    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->getFilePointer()J

    .line 98
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 99
    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v3

    .line 100
    invoke-virtual {p0, v0, v1}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 101
    invoke-virtual {p0, v3, v4}, Ljava/io/RandomAccessFile;->writeLong(J)V

    .line 102
    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v0

    .line 103
    invoke-virtual {p0, v3, v4}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 104
    invoke-interface {p2, p0, v2}, Lcom/hughes/util/raf/RAFListSerializer;->write(Ljava/io/RandomAccessFile;Ljava/lang/Object;)V

    goto :goto_0

    .line 107
    :cond_0
    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide p1

    .line 108
    invoke-virtual {p0, v0, v1}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 109
    invoke-virtual {p0, p1, p2}, Ljava/io/RandomAccessFile;->writeLong(J)V

    .line 111
    invoke-virtual {p0, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    return-void
.end method

.method public static write(Ljava/io/RandomAccessFile;Ljava/util/Collection;Lcom/hughes/util/raf/RAFSerializer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/io/RandomAccessFile;",
            "Ljava/util/Collection<",
            "TT;>;",
            "Lcom/hughes/util/raf/RAFSerializer<",
            "TT;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 117
    invoke-static {p2}, Lcom/hughes/util/raf/RAFList;->getWrapper(Lcom/hughes/util/raf/RAFSerializer;)Lcom/hughes/util/raf/RAFListSerializer;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lcom/hughes/util/raf/RAFList;->write(Ljava/io/RandomAccessFile;Ljava/util/Collection;Lcom/hughes/util/raf/RAFListSerializer;)V

    return-void
.end method


# virtual methods
.method public synthetic forEach(Lj$/util/function/Consumer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "-TT;>;)V"
        }
    .end annotation

    invoke-static {p0, p1}, Lj$/lang/Iterable$-CC;->$default$forEach(Ljava/lang/Iterable;Lj$/util/function/Consumer;)V

    return-void
.end method

.method public synthetic forEach(Ljava/util/function/Consumer;)V
    .locals 0

    invoke-static {p1}, L$r8$wrapper$java$util$function$Consumer$-V-WRP;->convert(Ljava/util/function/Consumer;)Lj$/util/function/Consumer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/hughes/util/raf/RAFList;->forEach(Lj$/util/function/Consumer;)V

    return-void
.end method

.method public get(I)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    if-ltz p1, :cond_0

    .line 55
    iget v0, p0, Lcom/hughes/util/raf/RAFList;->size:I

    if-ge p1, v0, :cond_0

    .line 59
    :try_start_0
    iget-object v0, p0, Lcom/hughes/util/raf/RAFList;->raf:Ljava/io/RandomAccessFile;

    monitor-enter v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 60
    :try_start_1
    iget-object v1, p0, Lcom/hughes/util/raf/RAFList;->raf:Ljava/io/RandomAccessFile;

    iget-wide v2, p0, Lcom/hughes/util/raf/RAFList;->tocOffset:J

    mul-int/lit8 v4, p1, 0x8

    int-to-long v4, v4

    add-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 61
    iget-object v1, p0, Lcom/hughes/util/raf/RAFList;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->readLong()J

    move-result-wide v1

    .line 62
    iget-object v3, p0, Lcom/hughes/util/raf/RAFList;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v3, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 63
    iget-object v1, p0, Lcom/hughes/util/raf/RAFList;->serializer:Lcom/hughes/util/raf/RAFListSerializer;

    iget-object v2, p0, Lcom/hughes/util/raf/RAFList;->raf:Ljava/io/RandomAccessFile;

    invoke-interface {v1, v2, p1}, Lcom/hughes/util/raf/RAFListSerializer;->read(Ljava/io/RandomAccessFile;I)Ljava/lang/Object;

    move-result-object p1

    monitor-exit v0

    return-object p1

    :catchall_0
    move-exception p1

    .line 64
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception p1

    .line 66
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 56
    :cond_0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", size="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/hughes/util/raf/RAFList;->size:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getEndOffset()J
    .locals 2

    .line 50
    iget-wide v0, p0, Lcom/hughes/util/raf/RAFList;->endOffset:J

    return-wide v0
.end method

.method public synthetic parallelStream()Lj$/util/stream/Stream;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/Stream<",
            "TE;>;"
        }
    .end annotation

    invoke-static {p0}, Lj$/util/Collection$-CC;->$default$parallelStream(Ljava/util/Collection;)Lj$/util/stream/Stream;

    move-result-object v0

    return-object v0
.end method

.method public synthetic parallelStream()Ljava/util/stream/Stream;
    .locals 1

    invoke-virtual {p0}, Lcom/hughes/util/raf/RAFList;->parallelStream()Lj$/util/stream/Stream;

    move-result-object v0

    invoke-static {v0}, L$r8$wrapper$java$util$stream$Stream$-WRP;->convert(Lj$/util/stream/Stream;)Ljava/util/stream/Stream;

    move-result-object v0

    return-object v0
.end method

.method public synthetic removeIf(Lj$/util/function/Predicate;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-TE;>;)Z"
        }
    .end annotation

    invoke-static {p0, p1}, Lj$/util/Collection$-CC;->$default$removeIf(Ljava/util/Collection;Lj$/util/function/Predicate;)Z

    move-result p1

    return p1
.end method

.method public synthetic removeIf(Ljava/util/function/Predicate;)Z
    .locals 0

    invoke-static {p1}, L$r8$wrapper$java$util$function$Predicate$-V-WRP;->convert(Ljava/util/function/Predicate;)Lj$/util/function/Predicate;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/hughes/util/raf/RAFList;->removeIf(Lj$/util/function/Predicate;)Z

    move-result p1

    return p1
.end method

.method public synthetic replaceAll(Lj$/util/function/UnaryOperator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/UnaryOperator<",
            "TE;>;)V"
        }
    .end annotation

    invoke-static {p0, p1}, Lj$/util/List$-CC;->$default$replaceAll(Ljava/util/List;Lj$/util/function/UnaryOperator;)V

    return-void
.end method

.method public synthetic replaceAll(Ljava/util/function/UnaryOperator;)V
    .locals 0

    invoke-static {p1}, L$r8$wrapper$java$util$function$UnaryOperator$-V-WRP;->convert(Ljava/util/function/UnaryOperator;)Lj$/util/function/UnaryOperator;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/hughes/util/raf/RAFList;->replaceAll(Lj$/util/function/UnaryOperator;)V

    return-void
.end method

.method public size()I
    .locals 1

    .line 72
    iget v0, p0, Lcom/hughes/util/raf/RAFList;->size:I

    return v0
.end method

.method public synthetic sort(Ljava/util/Comparator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-TE;>;)V"
        }
    .end annotation

    invoke-static {p0, p1}, Lj$/util/List$-CC;->$default$sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-void
.end method

.method public synthetic spliterator()Lj$/util/Spliterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Spliterator<",
            "TE;>;"
        }
    .end annotation

    invoke-static {p0}, Lj$/util/List$-CC;->$default$spliterator(Ljava/util/List;)Lj$/util/Spliterator;

    move-result-object v0

    return-object v0
.end method

.method public synthetic spliterator()Ljava/util/Spliterator;
    .locals 1

    invoke-virtual {p0}, Lcom/hughes/util/raf/RAFList;->spliterator()Lj$/util/Spliterator;

    move-result-object v0

    invoke-static {v0}, L$r8$wrapper$java$util$Spliterator$-WRP;->convert(Lj$/util/Spliterator;)Ljava/util/Spliterator;

    move-result-object v0

    return-object v0
.end method

.method public synthetic stream()Lj$/util/stream/Stream;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/Stream<",
            "TE;>;"
        }
    .end annotation

    invoke-static {p0}, Lj$/util/Collection$-CC;->$default$stream(Ljava/util/Collection;)Lj$/util/stream/Stream;

    move-result-object v0

    return-object v0
.end method

.method public synthetic stream()Ljava/util/stream/Stream;
    .locals 1

    invoke-virtual {p0}, Lcom/hughes/util/raf/RAFList;->stream()Lj$/util/stream/Stream;

    move-result-object v0

    invoke-static {v0}, L$r8$wrapper$java$util$stream$Stream$-WRP;->convert(Lj$/util/stream/Stream;)Ljava/util/stream/Stream;

    move-result-object v0

    return-object v0
.end method
