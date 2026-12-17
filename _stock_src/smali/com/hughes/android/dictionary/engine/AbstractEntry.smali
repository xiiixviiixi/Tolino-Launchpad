.class public abstract Lcom/hughes/android/dictionary/engine/AbstractEntry;
.super Lcom/hughes/util/IndexedObject;
.source "AbstractEntry.java"


# instance fields
.field public final entrySource:Lcom/hughes/android/dictionary/engine/EntrySource;


# direct methods
.method public constructor <init>(Lcom/hughes/android/dictionary/engine/Dictionary;Ljava/io/RandomAccessFile;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 33
    invoke-direct {p0, p3}, Lcom/hughes/util/IndexedObject;-><init>(I)V

    .line 34
    iget p3, p1, Lcom/hughes/android/dictionary/engine/Dictionary;->dictFileVersion:I

    const/4 v0, 0x1

    if-lt p3, v0, :cond_0

    .line 35
    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->readShort()S

    move-result p2

    .line 36
    iget-object p1, p1, Lcom/hughes/android/dictionary/engine/Dictionary;->sources:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hughes/android/dictionary/engine/EntrySource;

    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/AbstractEntry;->entrySource:Lcom/hughes/android/dictionary/engine/EntrySource;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 38
    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/AbstractEntry;->entrySource:Lcom/hughes/android/dictionary/engine/EntrySource;

    :goto_0
    return-void
.end method

.method protected constructor <init>(Lcom/hughes/android/dictionary/engine/EntrySource;)V
    .locals 1

    const/4 v0, -0x1

    .line 28
    invoke-direct {p0, v0}, Lcom/hughes/util/IndexedObject;-><init>(I)V

    .line 29
    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/AbstractEntry;->entrySource:Lcom/hughes/android/dictionary/engine/EntrySource;

    return-void
.end method


# virtual methods
.method public abstract CreateRow(ILcom/hughes/android/dictionary/engine/Index;)Lcom/hughes/android/dictionary/engine/RowBase;
.end method

.method public abstract addToDictionary(Lcom/hughes/android/dictionary/engine/Dictionary;)V
.end method

.method public write(Ljava/io/RandomAccessFile;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/AbstractEntry;->entrySource:Lcom/hughes/android/dictionary/engine/EntrySource;

    invoke-virtual {v0}, Lcom/hughes/android/dictionary/engine/EntrySource;->index()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->writeShort(I)V

    return-void
.end method
