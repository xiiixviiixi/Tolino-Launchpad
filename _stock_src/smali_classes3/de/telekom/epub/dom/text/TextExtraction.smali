.class public Lde/telekom/epub/dom/text/TextExtraction;
.super Ljava/lang/Object;
.source "TextExtraction.java"


# instance fields
.field private extractedText:Ljava/lang/StringBuffer;

.field private pEnd:I

.field private pStart:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 20
    iput v0, p0, Lde/telekom/epub/dom/text/TextExtraction;->pStart:I

    .line 25
    iput v0, p0, Lde/telekom/epub/dom/text/TextExtraction;->pEnd:I

    .line 32
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/dom/text/TextExtraction;->extractedText:Ljava/lang/StringBuffer;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 20
    iput v0, p0, Lde/telekom/epub/dom/text/TextExtraction;->pStart:I

    .line 25
    iput v0, p0, Lde/telekom/epub/dom/text/TextExtraction;->pEnd:I

    .line 43
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, p1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lde/telekom/epub/dom/text/TextExtraction;->extractedText:Ljava/lang/StringBuffer;

    return-void
.end method


# virtual methods
.method public appendText(Ljava/lang/String;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 110
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/dom/text/TextExtraction;->extractedText:Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    return-void
.end method

.method public getEnd()I
    .locals 1

    .line 172
    iget v0, p0, Lde/telekom/epub/dom/text/TextExtraction;->pEnd:I

    return v0
.end method

.method public getStart()I
    .locals 1

    .line 155
    iget v0, p0, Lde/telekom/epub/dom/text/TextExtraction;->pStart:I

    return v0
.end method

.method public getText()Ljava/lang/String;
    .locals 1

    .line 223
    iget-object v0, p0, Lde/telekom/epub/dom/text/TextExtraction;->extractedText:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getText(II)Ljava/lang/String;
    .locals 1

    if-gez p1, :cond_0

    .line 196
    iget-object p1, p0, Lde/telekom/epub/dom/text/TextExtraction;->extractedText:Ljava/lang/StringBuffer;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p2}, Ljava/lang/StringBuffer;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 197
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/dom/text/TextExtraction;->extractedText:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    if-le p2, v0, :cond_1

    .line 198
    iget-object p2, p0, Lde/telekom/epub/dom/text/TextExtraction;->extractedText:Ljava/lang/StringBuffer;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->substring(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 199
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/dom/text/TextExtraction;->extractedText:Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuffer;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getTextBetweenPointers()Ljava/lang/String;
    .locals 2

    .line 207
    iget v0, p0, Lde/telekom/epub/dom/text/TextExtraction;->pStart:I

    iget v1, p0, Lde/telekom/epub/dom/text/TextExtraction;->pEnd:I

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/dom/text/TextExtraction;->getText(II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTextBuffer()Ljava/lang/StringBuffer;
    .locals 1

    .line 215
    iget-object v0, p0, Lde/telekom/epub/dom/text/TextExtraction;->extractedText:Ljava/lang/StringBuffer;

    return-object v0
.end method

.method public pointersSet()Z
    .locals 2

    .line 231
    iget v0, p0, Lde/telekom/epub/dom/text/TextExtraction;->pStart:I

    const/4 v1, -0x1

    if-le v0, v1, :cond_0

    iget v0, p0, Lde/telekom/epub/dom/text/TextExtraction;->pEnd:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public release()V
    .locals 1

    .line 146
    invoke-virtual {p0}, Lde/telekom/epub/dom/text/TextExtraction;->reset()V

    const/4 v0, 0x0

    .line 147
    iput-object v0, p0, Lde/telekom/epub/dom/text/TextExtraction;->extractedText:Ljava/lang/StringBuffer;

    return-void
.end method

.method public reset()V
    .locals 2

    .line 136
    iget-object v0, p0, Lde/telekom/epub/dom/text/TextExtraction;->extractedText:Ljava/lang/StringBuffer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->setLength(I)V

    const/4 v0, -0x1

    .line 137
    iput v0, p0, Lde/telekom/epub/dom/text/TextExtraction;->pStart:I

    .line 138
    iput v0, p0, Lde/telekom/epub/dom/text/TextExtraction;->pEnd:I

    return-void
.end method

.method public setEnd(I)V
    .locals 0

    .line 181
    iput p1, p0, Lde/telekom/epub/dom/text/TextExtraction;->pEnd:I

    return-void
.end method

.method public setStart(I)V
    .locals 0

    if-gez p1, :cond_0

    const/4 p1, 0x0

    .line 164
    :cond_0
    iput p1, p0, Lde/telekom/epub/dom/text/TextExtraction;->pStart:I

    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 2

    .line 92
    iget-object v0, p0, Lde/telekom/epub/dom/text/TextExtraction;->extractedText:Ljava/lang/StringBuffer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->setLength(I)V

    if-nez p1, :cond_0

    return-void

    .line 95
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/dom/text/TextExtraction;->extractedText:Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 96
    iput v1, p0, Lde/telekom/epub/dom/text/TextExtraction;->pStart:I

    .line 97
    iput v1, p0, Lde/telekom/epub/dom/text/TextExtraction;->pEnd:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 240
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "size: "

    .line 241
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lde/telekom/epub/dom/text/TextExtraction;->extractedText:Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string v1, " | "

    .line 242
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "start: "

    .line 243
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v2, p0, Lde/telekom/epub/dom/text/TextExtraction;->pStart:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 244
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "end: "

    .line 245
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v2, p0, Lde/telekom/epub/dom/text/TextExtraction;->pEnd:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 246
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 247
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public updatePointers(II)Z
    .locals 1

    if-ltz p1, :cond_1

    .line 57
    iget-object v0, p0, Lde/telekom/epub/dom/text/TextExtraction;->extractedText:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    if-le p2, v0, :cond_0

    goto :goto_0

    .line 60
    :cond_0
    iput p1, p0, Lde/telekom/epub/dom/text/TextExtraction;->pStart:I

    .line 61
    iput p2, p0, Lde/telekom/epub/dom/text/TextExtraction;->pEnd:I

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public updatePointers(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 74
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 77
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/dom/text/TextExtraction;->extractedText:Ljava/lang/StringBuffer;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_1

    .line 79
    iput v1, p0, Lde/telekom/epub/dom/text/TextExtraction;->pStart:I

    .line 80
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr v1, p1

    iput v1, p0, Lde/telekom/epub/dom/text/TextExtraction;->pEnd:I

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    return v0
.end method
