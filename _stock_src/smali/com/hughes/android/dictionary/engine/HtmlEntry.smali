.class public Lcom/hughes/android/dictionary/engine/HtmlEntry;
.super Lcom/hughes/android/dictionary/engine/AbstractEntry;
.source "HtmlEntry.java"

# interfaces
.implements Lcom/hughes/util/raf/RAFSerializable;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hughes/android/dictionary/engine/HtmlEntry$LazyHtmlLoader;,
        Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;,
        Lcom/hughes/android/dictionary/engine/HtmlEntry$Serializer;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/hughes/android/dictionary/engine/AbstractEntry;",
        "Lcom/hughes/util/raf/RAFSerializable<",
        "Lcom/hughes/android/dictionary/engine/HtmlEntry;",
        ">;",
        "Ljava/lang/Comparable<",
        "Lcom/hughes/android/dictionary/engine/HtmlEntry;",
        ">;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field public html:Ljava/lang/String;

.field public final lazyHtmlLoader:Lcom/hughes/android/dictionary/engine/HtmlEntry$LazyHtmlLoader;

.field public final title:Ljava/lang/String;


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

    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry;->title:Ljava/lang/String;

    .line 34
    new-instance p1, Lcom/hughes/android/dictionary/engine/HtmlEntry$LazyHtmlLoader;

    const/4 p3, 0x0

    invoke-direct {p1, p2, p3}, Lcom/hughes/android/dictionary/engine/HtmlEntry$LazyHtmlLoader;-><init>(Ljava/io/RandomAccessFile;Lcom/hughes/android/dictionary/engine/HtmlEntry$1;)V

    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry;->lazyHtmlLoader:Lcom/hughes/android/dictionary/engine/HtmlEntry$LazyHtmlLoader;

    .line 35
    iput-object p3, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry;->html:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/hughes/android/dictionary/engine/EntrySource;Ljava/lang/String;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lcom/hughes/android/dictionary/engine/AbstractEntry;-><init>(Lcom/hughes/android/dictionary/engine/EntrySource;)V

    .line 27
    iput-object p2, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry;->title:Ljava/lang/String;

    const/4 p1, 0x0

    .line 28
    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry;->lazyHtmlLoader:Lcom/hughes/android/dictionary/engine/HtmlEntry$LazyHtmlLoader;

    return-void
.end method

.method public static formatQuickdicUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const/4 p0, 0x1

    .line 171
    invoke-static {p1}, Lcom/hughes/util/StringUtil;->encodeForUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, p0

    const-string p0, "q://d?%s&%s"

    invoke-static {p0, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static htmlBody(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/hughes/android/dictionary/engine/HtmlEntry;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 158
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 159
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hughes/android/dictionary/engine/HtmlEntry;

    .line 160
    iget-object v2, v1, Lcom/hughes/android/dictionary/engine/HtmlEntry;->title:Ljava/lang/String;

    invoke-static {v2}, Lcom/hughes/util/StringUtil;->escapeUnicodeToPureHtml(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    .line 162
    invoke-static {p1, v2}, Lcom/hughes/android/dictionary/engine/HtmlEntry;->formatQuickdicUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    aput-object v2, v3, v4

    const/4 v2, 0x2

    .line 163
    invoke-virtual {v1}, Lcom/hughes/android/dictionary/engine/HtmlEntry;->getHtml()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v3, v2

    const-string v1, "<h1><a href=\"%s\">%s</a></h1>\n<p>%s\n"

    .line 161
    invoke-static {v1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 165
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static isQuickdicUrl(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "q://d?"

    .line 175
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static quickdicUrlToIntent(Ljava/lang/String;Landroid/content/Intent;)V
    .locals 3

    const-string v0, "?"

    .line 179
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    add-int/lit8 v0, v0, 0x1

    const-string v2, "&"

    .line 181
    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v1, :cond_1

    return-void

    :cond_1
    add-int/lit8 v0, v0, 0x1

    .line 183
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/hughes/util/StringUtil;->decodeFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "searchToken"

    invoke-virtual {p1, v0, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public CreateRow(ILcom/hughes/android/dictionary/engine/Index;)Lcom/hughes/android/dictionary/engine/RowBase;
    .locals 2

    .line 63
    new-instance v0, Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;

    iget v1, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry;->index:I

    invoke-direct {v0, v1, p1, p2}, Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;-><init>(IILcom/hughes/android/dictionary/engine/Index;)V

    return-object v0
.end method

.method public addToDictionary(Lcom/hughes/android/dictionary/engine/Dictionary;)V
    .locals 1

    .line 57
    iget-object v0, p1, Lcom/hughes/android/dictionary/engine/Dictionary;->htmlEntries:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 58
    iget-object p1, p1, Lcom/hughes/android/dictionary/engine/Dictionary;->htmlEntries:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry;->index:I

    return-void
.end method

.method public compareTo(Lcom/hughes/android/dictionary/engine/HtmlEntry;)I
    .locals 2

    .line 92
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry;->title:Ljava/lang/String;

    iget-object v1, p1, Lcom/hughes/android/dictionary/engine/HtmlEntry;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    .line 93
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry;->title:Ljava/lang/String;

    iget-object p1, p1, Lcom/hughes/android/dictionary/engine/HtmlEntry;->title:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1

    .line 95
    :cond_0
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/engine/HtmlEntry;->getHtml()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/hughes/android/dictionary/engine/HtmlEntry;->getHtml()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 18
    check-cast p1, Lcom/hughes/android/dictionary/engine/HtmlEntry;

    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/engine/HtmlEntry;->compareTo(Lcom/hughes/android/dictionary/engine/HtmlEntry;)I

    move-result p1

    return p1
.end method

.method getHtml()Ljava/lang/String;
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry;->html:Ljava/lang/String;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry;->lazyHtmlLoader:Lcom/hughes/android/dictionary/engine/HtmlEntry$LazyHtmlLoader;

    invoke-virtual {v0}, Lcom/hughes/android/dictionary/engine/HtmlEntry$LazyHtmlLoader;->getHtml()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public getRawText(Z)Ljava/lang/String;
    .locals 1

    .line 86
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry;->title:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/hughes/android/dictionary/engine/HtmlEntry;->getHtml()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 100
    invoke-virtual {p0, v0}, Lcom/hughes/android/dictionary/engine/HtmlEntry;->getRawText(Z)Ljava/lang/String;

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

    .line 40
    invoke-super {p0, p1}, Lcom/hughes/android/dictionary/engine/AbstractEntry;->write(Ljava/io/RandomAccessFile;)V

    .line 41
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry;->title:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->writeUTF(Ljava/lang/String;)V

    .line 43
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/engine/HtmlEntry;->getHtml()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    .line 44
    invoke-static {v0}, Lcom/hughes/util/StringUtil;->zipBytes([B)[B

    move-result-object v1

    .line 45
    array-length v0, v0

    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->writeInt(I)V

    .line 46
    array-length v0, v1

    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->writeInt(I)V

    .line 47
    invoke-virtual {p1, v1}, Ljava/io/RandomAccessFile;->write([B)V

    return-void
.end method
