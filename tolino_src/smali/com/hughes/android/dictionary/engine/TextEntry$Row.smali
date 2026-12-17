.class public Lcom/hughes/android/dictionary/engine/TextEntry$Row;
.super Lcom/hughes/android/dictionary/engine/RowBase;
.source "TextEntry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hughes/android/dictionary/engine/TextEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Row"
.end annotation


# direct methods
.method constructor <init>(Ljava/io/RandomAccessFile;ILcom/hughes/android/dictionary/engine/Index;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    invoke-direct {p0, p1, p2, p3}, Lcom/hughes/android/dictionary/engine/RowBase;-><init>(Ljava/io/RandomAccessFile;ILcom/hughes/android/dictionary/engine/Index;)V

    return-void
.end method


# virtual methods
.method public getEntry()Lcom/hughes/android/dictionary/engine/TextEntry;
    .locals 2

    .line 82
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/TextEntry$Row;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-object v0, v0, Lcom/hughes/android/dictionary/engine/Index;->dict:Lcom/hughes/android/dictionary/engine/Dictionary;

    iget-object v0, v0, Lcom/hughes/android/dictionary/engine/Dictionary;->textEntries:Ljava/util/List;

    iget v1, p0, Lcom/hughes/android/dictionary/engine/TextEntry$Row;->referenceIndex:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hughes/android/dictionary/engine/TextEntry;

    return-object v0
.end method

.method public getRawText(Z)Ljava/lang/String;
    .locals 0

    .line 92
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/engine/TextEntry$Row;->getEntry()Lcom/hughes/android/dictionary/engine/TextEntry;

    move-result-object p1

    iget-object p1, p1, Lcom/hughes/android/dictionary/engine/TextEntry;->text:Ljava/lang/String;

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

    const/4 p1, 0x0

    return-object p1
.end method

.method public print(Ljava/io/PrintStream;)V
    .locals 2

    .line 87
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/hughes/android/dictionary/engine/TextEntry$Row;->getEntry()Lcom/hughes/android/dictionary/engine/TextEntry;

    move-result-object v1

    iget-object v1, v1, Lcom/hughes/android/dictionary/engine/TextEntry;->text:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method
