.class public Lcom/hughes/android/dictionary/engine/TokenRow;
.super Lcom/hughes/android/dictionary/engine/RowBase;
.source "TokenRow.java"


# instance fields
.field public final hasMainEntry:Z


# direct methods
.method constructor <init>(IILcom/hughes/android/dictionary/engine/Index;Z)V
    .locals 0

    .line 36
    invoke-direct {p0, p1, p2, p3}, Lcom/hughes/android/dictionary/engine/RowBase;-><init>(IILcom/hughes/android/dictionary/engine/Index;)V

    .line 37
    iput-boolean p4, p0, Lcom/hughes/android/dictionary/engine/TokenRow;->hasMainEntry:Z

    return-void
.end method

.method constructor <init>(Ljava/io/RandomAccessFile;ILcom/hughes/android/dictionary/engine/Index;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 31
    invoke-direct {p0, p1, p2, p3}, Lcom/hughes/android/dictionary/engine/RowBase;-><init>(Ljava/io/RandomAccessFile;ILcom/hughes/android/dictionary/engine/Index;)V

    .line 32
    iput-boolean p4, p0, Lcom/hughes/android/dictionary/engine/TokenRow;->hasMainEntry:Z

    return-void
.end method


# virtual methods
.method public getIndexEntry()Lcom/hughes/android/dictionary/engine/Index$IndexEntry;
    .locals 2

    .line 59
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/TokenRow;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-object v0, v0, Lcom/hughes/android/dictionary/engine/Index;->sortedIndexEntries:Ljava/util/List;

    iget v1, p0, Lcom/hughes/android/dictionary/engine/TokenRow;->referenceIndex:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    return-object v0
.end method

.method public getRawText(Z)Ljava/lang/String;
    .locals 0

    .line 73
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/engine/TokenRow;->getToken()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getToken()Ljava/lang/String;
    .locals 1

    .line 55
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/engine/TokenRow;->getIndexEntry()Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    move-result-object v0

    iget-object v0, v0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->token:Ljava/lang/String;

    return-object v0
.end method

.method public getTokenRow(Z)Lcom/hughes/android/dictionary/engine/TokenRow;
    .locals 0

    return-object p0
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

    .line 78
    sget-object p1, Lcom/hughes/android/dictionary/engine/RowMatchType;->NO_MATCH:Lcom/hughes/android/dictionary/engine/RowMatchType;

    return-object p1
.end method

.method public print(Ljava/io/PrintStream;)V
    .locals 4

    .line 64
    iget-boolean v0, p0, Lcom/hughes/android/dictionary/engine/TokenRow;->hasMainEntry:Z

    if-eqz v0, :cond_0

    const-string v0, "***"

    goto :goto_0

    :cond_0
    const-string v0, "==="

    .line 65
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/hughes/android/dictionary/engine/TokenRow;->getToken()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 66
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/TokenRow;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-object v0, v0, Lcom/hughes/android/dictionary/engine/Index;->sortedIndexEntries:Ljava/util/List;

    iget v1, p0, Lcom/hughes/android/dictionary/engine/TokenRow;->referenceIndex:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    iget-object v0, v0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->htmlEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hughes/android/dictionary/engine/HtmlEntry;

    .line 67
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "HtmlEntry: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/hughes/android/dictionary/engine/HtmlEntry;->title:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " <<<"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/hughes/android/dictionary/engine/HtmlEntry;->getHtml()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ">>>"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method public setTokenRow(Lcom/hughes/android/dictionary/engine/TokenRow;)V
    .locals 1

    .line 51
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Shouldn\'t be setting TokenRow\'s TokenRow!"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/hughes/android/dictionary/engine/TokenRow;->getToken()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hughes/android/dictionary/engine/TokenRow;->referenceIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
