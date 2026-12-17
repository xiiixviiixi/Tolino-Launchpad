.class final Lcom/hughes/util/raf/UniformRAFList$1;
.super Ljava/lang/Object;
.source "UniformRAFList.java"

# interfaces
.implements Lcom/hughes/util/raf/RAFListSerializer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hughes/util/raf/UniformRAFList;->write(Ljava/io/RandomAccessFile;Ljava/util/Collection;Lcom/hughes/util/raf/RAFSerializer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/hughes/util/raf/RAFListSerializer<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic val$serializer:Lcom/hughes/util/raf/RAFSerializer;


# direct methods
.method constructor <init>(Lcom/hughes/util/raf/RAFSerializer;)V
    .locals 0

    .line 108
    iput-object p1, p0, Lcom/hughes/util/raf/UniformRAFList$1;->val$serializer:Lcom/hughes/util/raf/RAFSerializer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public read(Ljava/io/RandomAccessFile;I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/RandomAccessFile;",
            "I)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 112
    iget-object p2, p0, Lcom/hughes/util/raf/UniformRAFList$1;->val$serializer:Lcom/hughes/util/raf/RAFSerializer;

    invoke-interface {p2, p1}, Lcom/hughes/util/raf/RAFSerializer;->read(Ljava/io/RandomAccessFile;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public write(Ljava/io/RandomAccessFile;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/RandomAccessFile;",
            "TT;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    iget-object v0, p0, Lcom/hughes/util/raf/UniformRAFList$1;->val$serializer:Lcom/hughes/util/raf/RAFSerializer;

    invoke-interface {v0, p1, p2}, Lcom/hughes/util/raf/RAFSerializer;->write(Ljava/io/RandomAccessFile;Ljava/lang/Object;)V

    return-void
.end method
