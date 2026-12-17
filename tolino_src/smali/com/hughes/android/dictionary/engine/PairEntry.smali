.class public Lcom/hughes/android/dictionary/engine/PairEntry;
.super Lcom/hughes/android/dictionary/engine/AbstractEntry;
.source "PairEntry.java"

# interfaces
.implements Lcom/hughes/util/raf/RAFSerializable;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hughes/android/dictionary/engine/PairEntry$Pair;,
        Lcom/hughes/android/dictionary/engine/PairEntry$Row;,
        Lcom/hughes/android/dictionary/engine/PairEntry$Serializer;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/hughes/android/dictionary/engine/AbstractEntry;",
        "Lcom/hughes/util/raf/RAFSerializable<",
        "Lcom/hughes/android/dictionary/engine/PairEntry;",
        ">;",
        "Ljava/lang/Comparable<",
        "Lcom/hughes/android/dictionary/engine/PairEntry;",
        ">;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field public final pairs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hughes/android/dictionary/engine/PairEntry$Pair;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/hughes/android/dictionary/engine/Dictionary;Ljava/io/RandomAccessFile;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    invoke-direct {p0, p1, p2, p3}, Lcom/hughes/android/dictionary/engine/AbstractEntry;-><init>(Lcom/hughes/android/dictionary/engine/Dictionary;Ljava/io/RandomAccessFile;I)V

    .line 44
    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->readInt()I

    move-result p1

    .line 45
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3, p1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p3, p0, Lcom/hughes/android/dictionary/engine/PairEntry;->pairs:Ljava/util/List;

    const/4 p3, 0x0

    :goto_0
    if-ge p3, p1, :cond_0

    .line 47
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/PairEntry;->pairs:Ljava/util/List;

    new-instance v1, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;

    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->readUTF()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->readUTF()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public constructor <init>(Lcom/hughes/android/dictionary/engine/EntrySource;)V
    .locals 1

    .line 33
    invoke-direct {p0, p1}, Lcom/hughes/android/dictionary/engine/AbstractEntry;-><init>(Lcom/hughes/android/dictionary/engine/EntrySource;)V

    .line 34
    new-instance p1, Ljava/util/ArrayList;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/PairEntry;->pairs:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Lcom/hughes/android/dictionary/engine/EntrySource;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 38
    invoke-direct {p0, p1}, Lcom/hughes/android/dictionary/engine/PairEntry;-><init>(Lcom/hughes/android/dictionary/engine/EntrySource;)V

    .line 39
    iget-object p1, p0, Lcom/hughes/android/dictionary/engine/PairEntry;->pairs:Ljava/util/List;

    new-instance v0, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;

    invoke-direct {v0, p2, p3}, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public CreateRow(ILcom/hughes/android/dictionary/engine/Index;)Lcom/hughes/android/dictionary/engine/RowBase;
    .locals 2

    .line 90
    new-instance v0, Lcom/hughes/android/dictionary/engine/PairEntry$Row;

    iget v1, p0, Lcom/hughes/android/dictionary/engine/PairEntry;->index:I

    invoke-direct {v0, v1, p1, p2}, Lcom/hughes/android/dictionary/engine/PairEntry$Row;-><init>(IILcom/hughes/android/dictionary/engine/Index;)V

    return-object v0
.end method

.method public addToDictionary(Lcom/hughes/android/dictionary/engine/Dictionary;)V
    .locals 1

    .line 84
    iget-object v0, p1, Lcom/hughes/android/dictionary/engine/Dictionary;->pairEntries:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 85
    iget-object p1, p1, Lcom/hughes/android/dictionary/engine/Dictionary;->pairEntries:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/hughes/android/dictionary/engine/PairEntry;->index:I

    return-void
.end method

.method public compareTo(Lcom/hughes/android/dictionary/engine/PairEntry;)I
    .locals 2

    const/4 v0, 0x0

    .line 194
    invoke-virtual {p0, v0}, Lcom/hughes/android/dictionary/engine/PairEntry;->getRawText(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0}, Lcom/hughes/android/dictionary/engine/PairEntry;->getRawText(Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 28
    check-cast p1, Lcom/hughes/android/dictionary/engine/PairEntry;

    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/engine/PairEntry;->compareTo(Lcom/hughes/android/dictionary/engine/PairEntry;)I

    move-result p1

    return p1
.end method

.method public getRawText(Z)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 173
    iget-object p1, p0, Lcom/hughes/android/dictionary/engine/PairEntry;->pairs:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;

    invoke-virtual {p1}, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;->toStringTab()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 175
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 176
    :goto_0
    iget-object v2, p0, Lcom/hughes/android/dictionary/engine/PairEntry;->pairs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const-string v3, " | "

    if-ge v1, v2, :cond_2

    if-lez v1, :cond_1

    .line 178
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 180
    :cond_1
    iget-object v2, p0, Lcom/hughes/android/dictionary/engine/PairEntry;->pairs:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;

    iget-object v2, v2, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;->lang1:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const-string v1, "\t"

    .line 182
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 183
    :goto_1
    iget-object v1, p0, Lcom/hughes/android/dictionary/engine/PairEntry;->pairs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_4

    if-lez v0, :cond_3

    .line 185
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 187
    :cond_3
    iget-object v1, p0, Lcom/hughes/android/dictionary/engine/PairEntry;->pairs:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;

    iget-object v1, v1, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;->lang2:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 189
    :cond_4
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 199
    invoke-virtual {p0, v0}, Lcom/hughes/android/dictionary/engine/PairEntry;->getRawText(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public write(Ljava/io/RandomAccessFile;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    invoke-super {p0, p1}, Lcom/hughes/android/dictionary/engine/AbstractEntry;->write(Ljava/io/RandomAccessFile;)V

    .line 54
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/PairEntry;->pairs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->writeInt(I)V

    const/4 v0, 0x0

    .line 55
    :goto_0
    iget-object v1, p0, Lcom/hughes/android/dictionary/engine/PairEntry;->pairs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 57
    iget-object v1, p0, Lcom/hughes/android/dictionary/engine/PairEntry;->pairs:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;

    iget-object v1, v1, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;->lang1:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/io/RandomAccessFile;->writeUTF(Ljava/lang/String;)V

    .line 58
    iget-object v1, p0, Lcom/hughes/android/dictionary/engine/PairEntry;->pairs:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;

    iget-object v1, v1, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;->lang2:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/io/RandomAccessFile;->writeUTF(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
