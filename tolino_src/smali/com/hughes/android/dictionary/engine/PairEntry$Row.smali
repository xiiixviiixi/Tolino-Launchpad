.class public Lcom/hughes/android/dictionary/engine/PairEntry$Row;
.super Lcom/hughes/android/dictionary/engine/RowBase;
.source "PairEntry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hughes/android/dictionary/engine/PairEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Row"
.end annotation


# direct methods
.method constructor <init>(IILcom/hughes/android/dictionary/engine/Index;)V
    .locals 0

    .line 106
    invoke-direct {p0, p1, p2, p3}, Lcom/hughes/android/dictionary/engine/RowBase;-><init>(IILcom/hughes/android/dictionary/engine/Index;)V

    return-void
.end method

.method constructor <init>(Ljava/io/RandomAccessFile;ILcom/hughes/android/dictionary/engine/Index;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 101
    invoke-direct {p0, p1, p2, p3}, Lcom/hughes/android/dictionary/engine/RowBase;-><init>(Ljava/io/RandomAccessFile;ILcom/hughes/android/dictionary/engine/Index;)V

    return-void
.end method


# virtual methods
.method public getEntry()Lcom/hughes/android/dictionary/engine/PairEntry;
    .locals 2

    .line 115
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/PairEntry$Row;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-object v0, v0, Lcom/hughes/android/dictionary/engine/Index;->dict:Lcom/hughes/android/dictionary/engine/Dictionary;

    iget-object v0, v0, Lcom/hughes/android/dictionary/engine/Dictionary;->pairEntries:Ljava/util/List;

    iget v1, p0, Lcom/hughes/android/dictionary/engine/PairEntry$Row;->referenceIndex:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hughes/android/dictionary/engine/PairEntry;

    return-object v0
.end method

.method public getRawText(Z)Ljava/lang/String;
    .locals 1

    .line 129
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/engine/PairEntry$Row;->getEntry()Lcom/hughes/android/dictionary/engine/PairEntry;

    move-result-object v0

    .line 130
    invoke-virtual {v0, p1}, Lcom/hughes/android/dictionary/engine/PairEntry;->getRawText(Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getSideLength(Z)I
    .locals 3

    .line 163
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/engine/PairEntry$Row;->getEntry()Lcom/hughes/android/dictionary/engine/PairEntry;

    move-result-object v0

    iget-object v0, v0, Lcom/hughes/android/dictionary/engine/PairEntry;->pairs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;

    .line 164
    invoke-virtual {v2, p1}, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;->get(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v1, v2

    goto :goto_0

    :cond_0
    return v1
.end method

.method public matches(Ljava/util/List;Ljava/util/regex/Pattern;Lcom/ibm/icu/text/Transliterator;Z)Lcom/hughes/android/dictionary/engine/RowMatchType;
    .locals 6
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

    .line 136
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/engine/PairEntry$Row;->getEntry()Lcom/hughes/android/dictionary/engine/PairEntry;

    move-result-object v0

    iget-object v0, v0, Lcom/hughes/android/dictionary/engine/PairEntry;->pairs:Ljava/util/List;

    .line 137
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 138
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_0

    .line 139
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;

    invoke-virtual {v5, p4}, Lcom/hughes/android/dictionary/engine/PairEntry$Pair;->get(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p3, v5}, Lcom/ibm/icu/text/Transliterator;->transform(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 141
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p3

    add-int/lit8 p3, p3, -0x1

    :goto_1
    if-ltz p3, :cond_3

    .line 142
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/String;

    const/4 v0, 0x0

    const/4 v4, 0x0

    :goto_2
    if-ge v0, v1, :cond_1

    .line 144
    aget-object v5, v2, v0

    .line 145
    invoke-virtual {v5, p4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    or-int/2addr v4, v5

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_1
    if-nez v4, :cond_2

    .line 148
    sget-object p1, Lcom/hughes/android/dictionary/engine/RowMatchType;->NO_MATCH:Lcom/hughes/android/dictionary/engine/RowMatchType;

    return-object p1

    :cond_2
    add-int/lit8 p3, p3, -0x1

    goto :goto_1

    :cond_3
    :goto_3
    if-ge v3, v1, :cond_5

    .line 151
    aget-object p1, v2, v3

    .line 152
    invoke-virtual {p2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 153
    sget-object p1, Lcom/hughes/android/dictionary/engine/RowMatchType;->ORDERED_MATCH:Lcom/hughes/android/dictionary/engine/RowMatchType;

    return-object p1

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 156
    :cond_5
    sget-object p1, Lcom/hughes/android/dictionary/engine/RowMatchType;->BAG_OF_WORDS_MATCH:Lcom/hughes/android/dictionary/engine/RowMatchType;

    return-object p1
.end method

.method public print(Ljava/io/PrintStream;)V
    .locals 4

    .line 120
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/engine/PairEntry$Row;->getEntry()Lcom/hughes/android/dictionary/engine/PairEntry;

    move-result-object v0

    const/4 v1, 0x0

    .line 121
    :goto_0
    iget-object v2, v0, Lcom/hughes/android/dictionary/engine/PairEntry;->pairs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 122
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v1, :cond_0

    const-string v3, "  "

    goto :goto_1

    :cond_0
    const-string v3, "    "

    :goto_1
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/hughes/android/dictionary/engine/PairEntry;->pairs:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 123
    invoke-virtual {p1}, Ljava/io/PrintStream;->println()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 111
    invoke-virtual {p0, v0}, Lcom/hughes/android/dictionary/engine/PairEntry$Row;->getRawText(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
