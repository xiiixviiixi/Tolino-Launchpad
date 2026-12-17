.class public final Lcom/hughes/android/dictionary/engine/EntrySource$Serializer;
.super Ljava/lang/Object;
.source "EntrySource.java"

# interfaces
.implements Lcom/hughes/util/raf/RAFListSerializer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hughes/android/dictionary/engine/EntrySource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Serializer"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/hughes/util/raf/RAFListSerializer<",
        "Lcom/hughes/android/dictionary/engine/EntrySource;",
        ">;"
    }
.end annotation


# instance fields
.field final dictionary:Lcom/hughes/android/dictionary/engine/Dictionary;


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/engine/Dictionary;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/EntrySource$Serializer;->dictionary:Lcom/hughes/android/dictionary/engine/Dictionary;

    return-void
.end method


# virtual methods
.method public read(Ljava/io/RandomAccessFile;I)Lcom/hughes/android/dictionary/engine/EntrySource;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readUTF()Ljava/lang/String;

    move-result-object v0

    .line 66
    iget-object v1, p0, Lcom/hughes/android/dictionary/engine/EntrySource$Serializer;->dictionary:Lcom/hughes/android/dictionary/engine/Dictionary;

    iget v1, v1, Lcom/hughes/android/dictionary/engine/Dictionary;->dictFileVersion:I

    const/4 v2, 0x3

    if-lt v1, v2, :cond_0

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readInt()I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 67
    :goto_0
    new-instance v1, Lcom/hughes/android/dictionary/engine/EntrySource;

    invoke-direct {v1, p2, v0, p1}, Lcom/hughes/android/dictionary/engine/EntrySource;-><init>(ILjava/lang/String;I)V

    return-object v1
.end method

.method public bridge synthetic read(Ljava/io/RandomAccessFile;I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    invoke-virtual {p0, p1, p2}, Lcom/hughes/android/dictionary/engine/EntrySource$Serializer;->read(Ljava/io/RandomAccessFile;I)Lcom/hughes/android/dictionary/engine/EntrySource;

    move-result-object p1

    return-object p1
.end method

.method public write(Ljava/io/RandomAccessFile;Lcom/hughes/android/dictionary/engine/EntrySource;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 72
    iget-object v0, p2, Lcom/hughes/android/dictionary/engine/EntrySource;->name:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->writeUTF(Ljava/lang/String;)V

    .line 73
    iget p2, p2, Lcom/hughes/android/dictionary/engine/EntrySource;->numEntries:I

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

    .line 54
    check-cast p2, Lcom/hughes/android/dictionary/engine/EntrySource;

    invoke-virtual {p0, p1, p2}, Lcom/hughes/android/dictionary/engine/EntrySource$Serializer;->write(Ljava/io/RandomAccessFile;Lcom/hughes/android/dictionary/engine/EntrySource;)V

    return-void
.end method
