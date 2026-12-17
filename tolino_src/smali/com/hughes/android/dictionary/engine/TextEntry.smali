.class public Lcom/hughes/android/dictionary/engine/TextEntry;
.super Lcom/hughes/android/dictionary/engine/AbstractEntry;
.source "TextEntry.java"

# interfaces
.implements Lcom/hughes/util/raf/RAFSerializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hughes/android/dictionary/engine/TextEntry$Row;,
        Lcom/hughes/android/dictionary/engine/TextEntry$Serializer;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/hughes/android/dictionary/engine/AbstractEntry;",
        "Lcom/hughes/util/raf/RAFSerializable<",
        "Lcom/hughes/android/dictionary/engine/TextEntry;",
        ">;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field final text:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/hughes/android/dictionary/engine/Dictionary;Ljava/io/RandomAccessFile;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    invoke-direct {p0, p1, p2, p3}, Lcom/hughes/android/dictionary/engine/AbstractEntry;-><init>(Lcom/hughes/android/dictionary/engine/Dictionary;Ljava/io/RandomAccessFile;I)V

    .line 33
    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->readUTF()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/TextEntry;->text:Ljava/lang/String;

    .line 34
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1
.end method


# virtual methods
.method public CreateRow(ILcom/hughes/android/dictionary/engine/Index;)Lcom/hughes/android/dictionary/engine/RowBase;
    .locals 0

    .line 71
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "TextEntry\'s don\'t really exist."

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addToDictionary(Lcom/hughes/android/dictionary/engine/Dictionary;)V
    .locals 1

    .line 65
    iget-object v0, p1, Lcom/hughes/android/dictionary/engine/Dictionary;->textEntries:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 66
    iget-object p1, p1, Lcom/hughes/android/dictionary/engine/Dictionary;->textEntries:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/hughes/android/dictionary/engine/TextEntry;->index:I

    return-void
.end method

.method public write(Ljava/io/RandomAccessFile;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    invoke-super {p0, p1}, Lcom/hughes/android/dictionary/engine/AbstractEntry;->write(Ljava/io/RandomAccessFile;)V

    .line 39
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/TextEntry;->text:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->writeUTF(Ljava/lang/String;)V

    return-void
.end method
