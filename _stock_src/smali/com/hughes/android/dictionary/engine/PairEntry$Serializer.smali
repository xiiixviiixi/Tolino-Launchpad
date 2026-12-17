.class final Lcom/hughes/android/dictionary/engine/PairEntry$Serializer;
.super Ljava/lang/Object;
.source "PairEntry.java"

# interfaces
.implements Lcom/hughes/util/raf/RAFListSerializer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hughes/android/dictionary/engine/PairEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Serializer"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/hughes/util/raf/RAFListSerializer<",
        "Lcom/hughes/android/dictionary/engine/PairEntry;",
        ">;"
    }
.end annotation


# instance fields
.field final dictionary:Lcom/hughes/android/dictionary/engine/Dictionary;


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/engine/Dictionary;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/PairEntry$Serializer;->dictionary:Lcom/hughes/android/dictionary/engine/Dictionary;

    return-void
.end method


# virtual methods
.method public read(Ljava/io/RandomAccessFile;I)Lcom/hughes/android/dictionary/engine/PairEntry;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 72
    new-instance v0, Lcom/hughes/android/dictionary/engine/PairEntry;

    iget-object v1, p0, Lcom/hughes/android/dictionary/engine/PairEntry$Serializer;->dictionary:Lcom/hughes/android/dictionary/engine/Dictionary;

    invoke-direct {v0, v1, p1, p2}, Lcom/hughes/android/dictionary/engine/PairEntry;-><init>(Lcom/hughes/android/dictionary/engine/Dictionary;Ljava/io/RandomAccessFile;I)V

    return-object v0
.end method

.method public bridge synthetic read(Ljava/io/RandomAccessFile;I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 62
    invoke-virtual {p0, p1, p2}, Lcom/hughes/android/dictionary/engine/PairEntry$Serializer;->read(Ljava/io/RandomAccessFile;I)Lcom/hughes/android/dictionary/engine/PairEntry;

    move-result-object p1

    return-object p1
.end method

.method public write(Ljava/io/RandomAccessFile;Lcom/hughes/android/dictionary/engine/PairEntry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    invoke-virtual {p2, p1}, Lcom/hughes/android/dictionary/engine/PairEntry;->write(Ljava/io/RandomAccessFile;)V

    return-void
.end method

.method public bridge synthetic write(Ljava/io/RandomAccessFile;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 62
    check-cast p2, Lcom/hughes/android/dictionary/engine/PairEntry;

    invoke-virtual {p0, p1, p2}, Lcom/hughes/android/dictionary/engine/PairEntry$Serializer;->write(Ljava/io/RandomAccessFile;Lcom/hughes/android/dictionary/engine/PairEntry;)V

    return-void
.end method
