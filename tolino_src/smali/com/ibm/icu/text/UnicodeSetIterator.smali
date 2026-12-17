.class public Lcom/ibm/icu/text/UnicodeSetIterator;
.super Ljava/lang/Object;
.source "UnicodeSetIterator.java"


# static fields
.field public static IS_STRING:I = -0x1


# instance fields
.field public codepoint:I

.field public codepointEnd:I

.field protected endElement:I

.field private endRange:I

.field protected nextElement:I

.field private range:I

.field private set:Lcom/ibm/icu/text/UnicodeSet;

.field public string:Ljava/lang/String;

.field private stringIterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 231
    iput v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->endRange:I

    .line 232
    iput v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->range:I

    const/4 v0, 0x0

    .line 252
    iput-object v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->stringIterator:Ljava/util/Iterator;

    .line 90
    new-instance v0, Lcom/ibm/icu/text/UnicodeSet;

    invoke-direct {v0}, Lcom/ibm/icu/text/UnicodeSet;-><init>()V

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/UnicodeSetIterator;->reset(Lcom/ibm/icu/text/UnicodeSet;)V

    return-void
.end method

.method public constructor <init>(Lcom/ibm/icu/text/UnicodeSet;)V
    .locals 1

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 231
    iput v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->endRange:I

    .line 232
    iput v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->range:I

    const/4 v0, 0x0

    .line 252
    iput-object v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->stringIterator:Ljava/util/Iterator;

    .line 80
    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/UnicodeSetIterator;->reset(Lcom/ibm/icu/text/UnicodeSet;)V

    return-void
.end method


# virtual methods
.method public getSet()Lcom/ibm/icu/text/UnicodeSet;
    .locals 1

    .line 239
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->set:Lcom/ibm/icu/text/UnicodeSet;

    return-object v0
.end method

.method public getString()Ljava/lang/String;
    .locals 2

    .line 222
    iget v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->codepoint:I

    sget v1, Lcom/ibm/icu/text/UnicodeSetIterator;->IS_STRING:I

    if-eq v0, v1, :cond_0

    .line 223
    invoke-static {v0}, Lcom/ibm/icu/text/UTF16;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 225
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->string:Ljava/lang/String;

    return-object v0
.end method

.method protected loadRange(I)V
    .locals 1

    .line 263
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->set:Lcom/ibm/icu/text/UnicodeSet;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/text/UnicodeSet;->getRangeStart(I)I

    move-result v0

    iput v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->nextElement:I

    .line 264
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->set:Lcom/ibm/icu/text/UnicodeSet;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/text/UnicodeSet;->getRangeEnd(I)I

    move-result p1

    iput p1, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->endElement:I

    return-void
.end method

.method public next()Z
    .locals 3

    .line 113
    iget v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->nextElement:I

    iget v1, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->endElement:I

    const/4 v2, 0x1

    if-gt v0, v1, :cond_0

    add-int/lit8 v1, v0, 0x1

    .line 114
    iput v1, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->nextElement:I

    iput v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->codepointEnd:I

    iput v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->codepoint:I

    return v2

    .line 117
    :cond_0
    iget v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->range:I

    iget v1, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->endRange:I

    if-ge v0, v1, :cond_1

    add-int/2addr v0, v2

    .line 118
    iput v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->range:I

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/UnicodeSetIterator;->loadRange(I)V

    .line 119
    iget v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->nextElement:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->nextElement:I

    iput v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->codepointEnd:I

    iput v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->codepoint:I

    return v2

    .line 125
    :cond_1
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->stringIterator:Ljava/util/Iterator;

    if-nez v0, :cond_2

    const/4 v0, 0x0

    return v0

    .line 128
    :cond_2
    sget v1, Lcom/ibm/icu/text/UnicodeSetIterator;->IS_STRING:I

    iput v1, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->codepoint:I

    .line 129
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->string:Ljava/lang/String;

    .line 130
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->stringIterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_3

    const/4 v0, 0x0

    .line 131
    iput-object v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->stringIterator:Ljava/util/Iterator;

    :cond_3
    return v2
.end method

.method public nextRange()Z
    .locals 3

    .line 157
    iget v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->nextElement:I

    iget v1, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->endElement:I

    const/4 v2, 0x1

    if-gt v0, v1, :cond_0

    .line 158
    iput v1, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->codepointEnd:I

    .line 159
    iput v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->codepoint:I

    add-int/2addr v1, v2

    .line 160
    iput v1, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->nextElement:I

    return v2

    .line 163
    :cond_0
    iget v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->range:I

    iget v1, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->endRange:I

    if-ge v0, v1, :cond_1

    add-int/2addr v0, v2

    .line 164
    iput v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->range:I

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/UnicodeSetIterator;->loadRange(I)V

    .line 165
    iget v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->endElement:I

    iput v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->codepointEnd:I

    .line 166
    iget v1, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->nextElement:I

    iput v1, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->codepoint:I

    add-int/2addr v0, v2

    .line 167
    iput v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->nextElement:I

    return v2

    .line 173
    :cond_1
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->stringIterator:Ljava/util/Iterator;

    if-nez v0, :cond_2

    const/4 v0, 0x0

    return v0

    .line 176
    :cond_2
    sget v1, Lcom/ibm/icu/text/UnicodeSetIterator;->IS_STRING:I

    iput v1, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->codepoint:I

    .line 177
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->string:Ljava/lang/String;

    .line 178
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->stringIterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_3

    const/4 v0, 0x0

    .line 179
    iput-object v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->stringIterator:Ljava/util/Iterator;

    :cond_3
    return v2
.end method

.method public reset()V
    .locals 3

    .line 201
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->set:Lcom/ibm/icu/text/UnicodeSet;

    invoke-virtual {v0}, Lcom/ibm/icu/text/UnicodeSet;->getRangeCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->endRange:I

    const/4 v1, 0x0

    .line 202
    iput v1, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->range:I

    const/4 v2, -0x1

    .line 203
    iput v2, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->endElement:I

    .line 204
    iput v1, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->nextElement:I

    if-ltz v0, :cond_0

    .line 206
    invoke-virtual {p0, v1}, Lcom/ibm/icu/text/UnicodeSetIterator;->loadRange(I)V

    :cond_0
    const/4 v0, 0x0

    .line 208
    iput-object v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->stringIterator:Ljava/util/Iterator;

    .line 209
    iget-object v1, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->set:Lcom/ibm/icu/text/UnicodeSet;

    iget-object v1, v1, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    if-eqz v1, :cond_1

    .line 210
    iget-object v1, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->set:Lcom/ibm/icu/text/UnicodeSet;

    iget-object v1, v1, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v1}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    iput-object v1, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->stringIterator:Ljava/util/Iterator;

    .line 211
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    .line 212
    iput-object v0, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->stringIterator:Ljava/util/Iterator;

    :cond_1
    return-void
.end method

.method public reset(Lcom/ibm/icu/text/UnicodeSet;)V
    .locals 0

    .line 192
    iput-object p1, p0, Lcom/ibm/icu/text/UnicodeSetIterator;->set:Lcom/ibm/icu/text/UnicodeSet;

    .line 193
    invoke-virtual {p0}, Lcom/ibm/icu/text/UnicodeSetIterator;->reset()V

    return-void
.end method
