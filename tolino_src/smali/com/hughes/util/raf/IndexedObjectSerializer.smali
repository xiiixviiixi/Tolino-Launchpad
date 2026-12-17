.class public Lcom/hughes/util/raf/IndexedObjectSerializer;
.super Ljava/lang/Object;
.source "IndexedObjectSerializer.java"

# interfaces
.implements Lcom/hughes/util/raf/RAFSerializer;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/hughes/util/IndexedObject;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/hughes/util/raf/RAFSerializer<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/hughes/util/raf/IndexedObjectSerializer;->list:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public read(Ljava/io/RandomAccessFile;)Lcom/hughes/util/IndexedObject;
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

    .line 33
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readInt()I

    move-result p1

    .line 34
    iget-object v0, p0, Lcom/hughes/util/raf/IndexedObjectSerializer;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hughes/util/IndexedObject;

    return-object p1
.end method

.method public bridge synthetic read(Ljava/io/RandomAccessFile;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 23
    invoke-virtual {p0, p1}, Lcom/hughes/util/raf/IndexedObjectSerializer;->read(Ljava/io/RandomAccessFile;)Lcom/hughes/util/IndexedObject;

    move-result-object p1

    return-object p1
.end method

.method public write(Ljava/io/RandomAccessFile;Lcom/hughes/util/IndexedObject;)V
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

    .line 39
    invoke-virtual {p2}, Lcom/hughes/util/IndexedObject;->index()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/io/RandomAccessFile;->writeInt(I)V

    return-void
.end method

.method public bridge synthetic write(Ljava/io/RandomAccessFile;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 23
    check-cast p2, Lcom/hughes/util/IndexedObject;

    invoke-virtual {p0, p1, p2}, Lcom/hughes/util/raf/IndexedObjectSerializer;->write(Ljava/io/RandomAccessFile;Lcom/hughes/util/IndexedObject;)V

    return-void
.end method
