.class public Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;
.super Lcom/hughes/android/dictionary/engine/RowBase;
.source "HtmlEntry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hughes/android/dictionary/engine/HtmlEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Row"
.end annotation


# instance fields
.field isExpanded:Z


# direct methods
.method constructor <init>(IILcom/hughes/android/dictionary/engine/Index;)V
    .locals 0

    .line 117
    invoke-direct {p0, p1, p2, p3}, Lcom/hughes/android/dictionary/engine/RowBase;-><init>(IILcom/hughes/android/dictionary/engine/Index;)V

    const/4 p1, 0x0

    .line 108
    iput-boolean p1, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;->isExpanded:Z

    return-void
.end method

.method constructor <init>(Ljava/io/RandomAccessFile;ILcom/hughes/android/dictionary/engine/Index;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 112
    invoke-direct {p0, p1, p2, p3}, Lcom/hughes/android/dictionary/engine/RowBase;-><init>(Ljava/io/RandomAccessFile;ILcom/hughes/android/dictionary/engine/Index;)V

    const/4 p1, 0x0

    .line 108
    iput-boolean p1, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;->isExpanded:Z

    return-void
.end method


# virtual methods
.method public getEntry()Lcom/hughes/android/dictionary/engine/HtmlEntry;
    .locals 2

    .line 126
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-object v0, v0, Lcom/hughes/android/dictionary/engine/Index;->dict:Lcom/hughes/android/dictionary/engine/Dictionary;

    iget-object v0, v0, Lcom/hughes/android/dictionary/engine/Dictionary;->htmlEntries:Ljava/util/List;

    iget v1, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;->referenceIndex:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hughes/android/dictionary/engine/HtmlEntry;

    return-object v0
.end method

.method public getRawText(Z)Ljava/lang/String;
    .locals 1

    .line 137
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;->getEntry()Lcom/hughes/android/dictionary/engine/HtmlEntry;

    move-result-object v0

    .line 138
    invoke-virtual {v0, p1}, Lcom/hughes/android/dictionary/engine/HtmlEntry;->getRawText(Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public matches(Ljava/util/List;Ljava/util/regex/Pattern;Lcom/ibm/icu/text/Transliterator;Z)Lcom/hughes/android/dictionary/engine/RowMatchType;
    .locals 0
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

    const/4 p4, 0x0

    .line 143
    invoke-virtual {p0, p4}, Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;->getRawText(Z)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Lcom/ibm/icu/text/Transliterator;->transform(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 144
    invoke-virtual {p2, p3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/regex/Matcher;->find()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 145
    sget-object p1, Lcom/hughes/android/dictionary/engine/RowMatchType;->ORDERED_MATCH:Lcom/hughes/android/dictionary/engine/RowMatchType;

    return-object p1

    .line 147
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    :goto_0
    if-ltz p2, :cond_2

    .line 148
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/String;

    .line 149
    invoke-virtual {p3, p4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p4

    if-nez p4, :cond_1

    .line 150
    sget-object p1, Lcom/hughes/android/dictionary/engine/RowMatchType;->NO_MATCH:Lcom/hughes/android/dictionary/engine/RowMatchType;

    return-object p1

    :cond_1
    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    .line 153
    :cond_2
    sget-object p1, Lcom/hughes/android/dictionary/engine/RowMatchType;->BAG_OF_WORDS_MATCH:Lcom/hughes/android/dictionary/engine/RowMatchType;

    return-object p1
.end method

.method public print(Ljava/io/PrintStream;)V
    .locals 3

    .line 131
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;->getEntry()Lcom/hughes/android/dictionary/engine/HtmlEntry;

    move-result-object v0

    .line 132
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "See also HtmlEntry:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lcom/hughes/android/dictionary/engine/HtmlEntry;->title:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 122
    invoke-virtual {p0, v0}, Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;->getRawText(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
