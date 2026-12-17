.class public abstract Lcom/hughes/android/dictionary/engine/RowBase;
.super Lcom/hughes/util/IndexedObject;
.source "RowBase.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hughes/android/dictionary/engine/RowBase$LengthComparator;,
        Lcom/hughes/android/dictionary/engine/RowBase$Serializer;,
        Lcom/hughes/android/dictionary/engine/RowBase$RowKey;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field public final index:Lcom/hughes/android/dictionary/engine/Index;

.field public final referenceIndex:I

.field private tokenRow:Lcom/hughes/android/dictionary/engine/TokenRow;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(IILcom/hughes/android/dictionary/engine/Index;)V
    .locals 0

    .line 51
    invoke-direct {p0, p2}, Lcom/hughes/util/IndexedObject;-><init>(I)V

    const/4 p2, 0x0

    .line 42
    iput-object p2, p0, Lcom/hughes/android/dictionary/engine/RowBase;->tokenRow:Lcom/hughes/android/dictionary/engine/TokenRow;

    .line 52
    iput-object p3, p0, Lcom/hughes/android/dictionary/engine/RowBase;->index:Lcom/hughes/android/dictionary/engine/Index;

    .line 53
    iput p1, p0, Lcom/hughes/android/dictionary/engine/RowBase;->referenceIndex:I

    return-void
.end method

.method constructor <init>(Ljava/io/RandomAccessFile;ILcom/hughes/android/dictionary/engine/Index;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    invoke-direct {p0, p2}, Lcom/hughes/util/IndexedObject;-><init>(I)V

    const/4 p2, 0x0

    .line 42
    iput-object p2, p0, Lcom/hughes/android/dictionary/engine/RowBase;->tokenRow:Lcom/hughes/android/dictionary/engine/TokenRow;

    .line 46
    iput-object p3, p0, Lcom/hughes/android/dictionary/engine/RowBase;->index:Lcom/hughes/android/dictionary/engine/Index;

    .line 47
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readInt()I

    move-result p1

    iput p1, p0, Lcom/hughes/android/dictionary/engine/RowBase;->referenceIndex:I

    return-void
.end method


# virtual methods
.method public abstract getRawText(Z)Ljava/lang/String;
.end method

.method public getRowKey()Lcom/hughes/android/dictionary/engine/RowBase$RowKey;
    .locals 4

    .line 81
    new-instance v0, Lcom/hughes/android/dictionary/engine/RowBase$RowKey;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    iget v2, p0, Lcom/hughes/android/dictionary/engine/RowBase;->referenceIndex:I

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lcom/hughes/android/dictionary/engine/RowBase$RowKey;-><init>(Ljava/lang/Class;ILcom/hughes/android/dictionary/engine/RowBase$1;)V

    return-object v0
.end method

.method public getSideLength(Z)I
    .locals 0

    const/4 p1, 0x0

    .line 193
    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/engine/RowBase;->getRawText(Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    return p1
.end method

.method public getTokenRow(Z)Lcom/hughes/android/dictionary/engine/TokenRow;
    .locals 3

    .line 88
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/RowBase;->tokenRow:Lcom/hughes/android/dictionary/engine/TokenRow;

    if-nez v0, :cond_4

    if-eqz p1, :cond_4

    .line 89
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/engine/RowBase;->index()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    .line 90
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/engine/RowBase;->index()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    :goto_0
    if-ltz p1, :cond_4

    .line 92
    iget-object v1, p0, Lcom/hughes/android/dictionary/engine/RowBase;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-object v1, v1, Lcom/hughes/android/dictionary/engine/Index;->rows:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hughes/android/dictionary/engine/RowBase;

    const/4 v2, 0x0

    .line 93
    invoke-virtual {v1, v2}, Lcom/hughes/android/dictionary/engine/RowBase;->getTokenRow(Z)Lcom/hughes/android/dictionary/engine/TokenRow;

    move-result-object v1

    if-eqz v1, :cond_0

    :goto_1
    add-int/lit8 p1, p1, 0x1

    .line 95
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/engine/RowBase;->index()I

    move-result v0

    if-gt p1, v0, :cond_4

    .line 96
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/RowBase;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-object v0, v0, Lcom/hughes/android/dictionary/engine/Index;->rows:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hughes/android/dictionary/engine/RowBase;

    invoke-virtual {v0, v1}, Lcom/hughes/android/dictionary/engine/RowBase;->setTokenRow(Lcom/hughes/android/dictionary/engine/TokenRow;)V

    goto :goto_1

    .line 100
    :cond_0
    iget-object v1, p0, Lcom/hughes/android/dictionary/engine/RowBase;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-object v1, v1, Lcom/hughes/android/dictionary/engine/Index;->rows:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 101
    iget-object v1, p0, Lcom/hughes/android/dictionary/engine/RowBase;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-object v1, v1, Lcom/hughes/android/dictionary/engine/Index;->rows:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hughes/android/dictionary/engine/RowBase;

    .line 102
    invoke-virtual {v1, v2}, Lcom/hughes/android/dictionary/engine/RowBase;->getTokenRow(Z)Lcom/hughes/android/dictionary/engine/TokenRow;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 105
    invoke-virtual {v1}, Lcom/hughes/android/dictionary/engine/TokenRow;->index()I

    move-result p1

    invoke-virtual {p0}, Lcom/hughes/android/dictionary/engine/RowBase;->index()I

    move-result v2

    if-le p1, v2, :cond_1

    .line 106
    iget-object p1, p0, Lcom/hughes/android/dictionary/engine/RowBase;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-object p1, p1, Lcom/hughes/android/dictionary/engine/Index;->sortedIndexEntries:Ljava/util/List;

    iget v1, v1, Lcom/hughes/android/dictionary/engine/TokenRow;->referenceIndex:I

    add-int/lit8 v1, v1, -0x1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    iget p1, p1, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->startRow:I

    .line 107
    iget-object v1, p0, Lcom/hughes/android/dictionary/engine/RowBase;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-object v1, v1, Lcom/hughes/android/dictionary/engine/Index;->rows:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Lcom/hughes/android/dictionary/engine/TokenRow;

    :cond_1
    :goto_2
    add-int/lit8 v0, v0, -0x1

    .line 109
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/engine/RowBase;->index()I

    move-result p1

    if-lt v0, p1, :cond_4

    .line 110
    iget-object p1, p0, Lcom/hughes/android/dictionary/engine/RowBase;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-object p1, p1, Lcom/hughes/android/dictionary/engine/Index;->rows:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hughes/android/dictionary/engine/RowBase;

    invoke-virtual {p1, v1}, Lcom/hughes/android/dictionary/engine/RowBase;->setTokenRow(Lcom/hughes/android/dictionary/engine/TokenRow;)V

    goto :goto_2

    :cond_2
    add-int/lit8 v0, v0, 0x1

    :cond_3
    add-int/lit8 p1, p1, -0x1

    goto/16 :goto_0

    .line 120
    :cond_4
    iget-object p1, p0, Lcom/hughes/android/dictionary/engine/RowBase;->tokenRow:Lcom/hughes/android/dictionary/engine/TokenRow;

    return-object p1
.end method

.method public abstract matches(Ljava/util/List;Ljava/util/regex/Pattern;Lcom/ibm/icu/text/Transliterator;Z)Lcom/hughes/android/dictionary/engine/RowMatchType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/regex/Pattern;",
            "Lcom/ibm/icu/text/Transliterator;",
            "Z)",
            "Lcom/hughes/android/dictionary/engine/RowMatchType;"
        }
    .end annotation
.end method

.method public abstract print(Ljava/io/PrintStream;)V
.end method

.method public setTokenRow(Lcom/hughes/android/dictionary/engine/TokenRow;)V
    .locals 0

    .line 126
    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/RowBase;->tokenRow:Lcom/hughes/android/dictionary/engine/TokenRow;

    return-void
.end method
