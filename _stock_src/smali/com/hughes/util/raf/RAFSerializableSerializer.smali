.class public Lcom/hughes/util/raf/RAFSerializableSerializer;
.super Ljava/lang/Object;
.source "RAFSerializableSerializer.java"

# interfaces
.implements Lcom/hughes/util/raf/RAFSerializer;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lcom/hughes/util/raf/RAFSerializable<",
        "TT;>;>",
        "Ljava/lang/Object;",
        "Lcom/hughes/util/raf/RAFSerializer<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final factory:Lcom/hughes/util/raf/RAFFactory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/hughes/util/raf/RAFFactory<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/hughes/util/raf/RAFFactory;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/hughes/util/raf/RAFFactory<",
            "TT;>;)V"
        }
    .end annotation

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/hughes/util/raf/RAFSerializableSerializer;->factory:Lcom/hughes/util/raf/RAFFactory;

    return-void
.end method


# virtual methods
.method public read(Ljava/io/RandomAccessFile;)Lcom/hughes/util/raf/RAFSerializable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/RandomAccessFile;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 36
    iget-object v0, p0, Lcom/hughes/util/raf/RAFSerializableSerializer;->factory:Lcom/hughes/util/raf/RAFFactory;

    invoke-interface {v0, p1}, Lcom/hughes/util/raf/RAFFactory;->create(Ljava/io/RandomAccessFile;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hughes/util/raf/RAFSerializable;

    return-object p1
.end method

.method public bridge synthetic read(Ljava/io/RandomAccessFile;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    invoke-virtual {p0, p1}, Lcom/hughes/util/raf/RAFSerializableSerializer;->read(Ljava/io/RandomAccessFile;)Lcom/hughes/util/raf/RAFSerializable;

    move-result-object p1

    return-object p1
.end method

.method public write(Ljava/io/RandomAccessFile;Lcom/hughes/util/raf/RAFSerializable;)V
    .locals 0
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

    .line 31
    invoke-interface {p2, p1}, Lcom/hughes/util/raf/RAFSerializable;->write(Ljava/io/RandomAccessFile;)V

    return-void
.end method

.method public bridge synthetic write(Ljava/io/RandomAccessFile;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    check-cast p2, Lcom/hughes/util/raf/RAFSerializable;

    invoke-virtual {p0, p1, p2}, Lcom/hughes/util/raf/RAFSerializableSerializer;->write(Ljava/io/RandomAccessFile;Lcom/hughes/util/raf/RAFSerializable;)V

    return-void
.end method
