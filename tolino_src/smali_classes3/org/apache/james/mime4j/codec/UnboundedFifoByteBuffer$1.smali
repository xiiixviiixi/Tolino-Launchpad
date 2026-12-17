.class Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;
.super Ljava/lang/Object;
.source "UnboundedFifoByteBuffer.java"

# interfaces
.implements Ljava/util/Iterator;
.implements Lj$/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljava/lang/Byte;",
        ">;"
    }
.end annotation


# instance fields
.field private index:I

.field private lastReturnedIndex:I

.field final synthetic this$0:Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;


# direct methods
.method constructor <init>(Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;)V
    .locals 0

    .line 213
    iput-object p1, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->this$0:Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 215
    iget-object p1, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->this$0:Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;

    iget p1, p1, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;->head:I

    iput p1, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->index:I

    const/4 p1, -0x1

    .line 216
    iput p1, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->lastReturnedIndex:I

    return-void
.end method


# virtual methods
.method public synthetic forEachRemaining(Lj$/util/function/Consumer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "-TE;>;)V"
        }
    .end annotation

    invoke-static {p0, p1}, Lj$/util/Iterator$-CC;->$default$forEachRemaining(Ljava/util/Iterator;Lj$/util/function/Consumer;)V

    return-void
.end method

.method public synthetic forEachRemaining(Ljava/util/function/Consumer;)V
    .locals 0

    invoke-static {p1}, L$r8$wrapper$java$util$function$Consumer$-V-WRP;->convert(Ljava/util/function/Consumer;)Lj$/util/function/Consumer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->forEachRemaining(Lj$/util/function/Consumer;)V

    return-void
.end method

.method public hasNext()Z
    .locals 2

    .line 219
    iget v0, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->index:I

    iget-object v1, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->this$0:Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;

    iget v1, v1, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;->tail:I

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public next()Ljava/lang/Byte;
    .locals 3

    .line 224
    invoke-virtual {p0}, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 227
    iget v0, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->index:I

    iput v0, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->lastReturnedIndex:I

    .line 228
    iget-object v1, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->this$0:Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;

    invoke-static {v1, v0}, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;->access$000(Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;I)I

    move-result v0

    iput v0, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->index:I

    .line 229
    new-instance v0, Ljava/lang/Byte;

    iget-object v1, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->this$0:Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;

    iget-object v1, v1, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;->buffer:[B

    iget v2, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->lastReturnedIndex:I

    aget-byte v1, v1, v2

    invoke-direct {v0, v1}, Ljava/lang/Byte;-><init>(B)V

    return-object v0

    .line 225
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 1

    .line 213
    invoke-virtual {p0}, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->next()Ljava/lang/Byte;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .locals 6

    .line 233
    iget v0, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->lastReturnedIndex:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_3

    .line 238
    iget-object v2, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->this$0:Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;

    iget v2, v2, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;->head:I

    if-ne v0, v2, :cond_0

    .line 239
    iget-object v0, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->this$0:Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;

    invoke-virtual {v0}, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;->remove()B

    .line 240
    iput v1, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->lastReturnedIndex:I

    return-void

    .line 245
    :cond_0
    iget v0, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->lastReturnedIndex:I

    add-int/lit8 v0, v0, 0x1

    const/4 v2, 0x0

    .line 246
    :goto_0
    iget-object v3, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->this$0:Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;

    iget v3, v3, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;->tail:I

    if-eq v0, v3, :cond_2

    .line 247
    iget-object v3, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->this$0:Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;

    iget-object v3, v3, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;->buffer:[B

    array-length v3, v3

    if-lt v0, v3, :cond_1

    .line 248
    iget-object v3, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->this$0:Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;

    iget-object v3, v3, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;->buffer:[B

    add-int/lit8 v0, v0, -0x1

    iget-object v4, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->this$0:Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;

    iget-object v4, v4, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;->buffer:[B

    aget-byte v4, v4, v2

    aput-byte v4, v3, v0

    const/4 v0, 0x0

    goto :goto_0

    .line 251
    :cond_1
    iget-object v3, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->this$0:Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;

    iget-object v3, v3, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;->buffer:[B

    add-int/lit8 v4, v0, -0x1

    iget-object v5, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->this$0:Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;

    iget-object v5, v5, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;->buffer:[B

    aget-byte v5, v5, v0

    aput-byte v5, v3, v4

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 256
    :cond_2
    iput v1, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->lastReturnedIndex:I

    .line 257
    iget-object v0, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->this$0:Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;

    iget v1, v0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;->tail:I

    invoke-static {v0, v1}, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;->access$100(Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;I)I

    move-result v1

    iput v1, v0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;->tail:I

    .line 258
    iget-object v0, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->this$0:Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;

    iget-object v0, v0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;->buffer:[B

    iget-object v1, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->this$0:Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;

    iget v1, v1, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;->tail:I

    aput-byte v2, v0, v1

    .line 259
    iget-object v0, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->this$0:Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;

    iget v1, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->index:I

    invoke-static {v0, v1}, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;->access$100(Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer;I)I

    move-result v0

    iput v0, p0, Lorg/apache/james/mime4j/codec/UnboundedFifoByteBuffer$1;->index:I

    return-void

    .line 234
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method
