.class final Lcom/hughes/util/raf/RAFSerializer$1;
.super Ljava/lang/Object;
.source "RAFSerializer.java"

# interfaces
.implements Lcom/hughes/util/raf/RAFSerializer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hughes/util/raf/RAFSerializer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/hughes/util/raf/RAFSerializer<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic read(Ljava/io/RandomAccessFile;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    invoke-virtual {p0, p1}, Lcom/hughes/util/raf/RAFSerializer$1;->read(Ljava/io/RandomAccessFile;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public read(Ljava/io/RandomAccessFile;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 35
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readUTF()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic write(Ljava/io/RandomAccessFile;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/hughes/util/raf/RAFSerializer$1;->write(Ljava/io/RandomAccessFile;Ljava/lang/String;)V

    return-void
.end method

.method public write(Ljava/io/RandomAccessFile;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 30
    invoke-virtual {p1, p2}, Ljava/io/RandomAccessFile;->writeUTF(Ljava/lang/String;)V

    return-void
.end method
