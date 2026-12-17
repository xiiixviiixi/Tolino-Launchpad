.class public Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;
.super Ljava/lang/Object;
.source "DateTimePatternGenerator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/text/DateTimePatternGenerator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FormatParser"
.end annotation


# instance fields
.field private items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private transient tokenizer:Lcom/ibm/icu/impl/PatternTokenizer;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 1180
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1168
    new-instance v0, Lcom/ibm/icu/impl/PatternTokenizer;

    invoke-direct {v0}, Lcom/ibm/icu/impl/PatternTokenizer;-><init>()V

    new-instance v1, Lcom/ibm/icu/text/UnicodeSet;

    const-string v2, "[a-zA-Z]"

    invoke-direct {v1, v2}, Lcom/ibm/icu/text/UnicodeSet;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/ibm/icu/impl/PatternTokenizer;->setSyntaxCharacters(Lcom/ibm/icu/text/UnicodeSet;)Lcom/ibm/icu/impl/PatternTokenizer;

    move-result-object v0

    new-instance v1, Lcom/ibm/icu/text/UnicodeSet;

    const-string v2, "[[[:script=Latn:][:script=Cyrl:]]&[[:L:][:M:]]]"

    invoke-direct {v1, v2}, Lcom/ibm/icu/text/UnicodeSet;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/ibm/icu/impl/PatternTokenizer;->setExtraQuotingCharacters(Lcom/ibm/icu/text/UnicodeSet;)Lcom/ibm/icu/impl/PatternTokenizer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/ibm/icu/impl/PatternTokenizer;->setUsingQuote(Z)Lcom/ibm/icu/impl/PatternTokenizer;

    move-result-object v0

    iput-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->tokenizer:Lcom/ibm/icu/impl/PatternTokenizer;

    .line 1173
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->items:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;)Ljava/util/List;
    .locals 0

    .line 1167
    iget-object p0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->items:Ljava/util/List;

    return-object p0
.end method

.method private addVariable(Ljava/lang/StringBuffer;Z)V
    .locals 3

    .line 1227
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    if-eqz v0, :cond_0

    .line 1228
    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->items:Ljava/util/List;

    new-instance v1, Lcom/ibm/icu/text/DateTimePatternGenerator$VariableField;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, p2}, Lcom/ibm/icu/text/DateTimePatternGenerator$VariableField;-><init>(Ljava/lang/String;Z)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p2, 0x0

    .line 1229
    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->setLength(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public getItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 1284
    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->items:Ljava/util/List;

    return-object v0
.end method

.method public hasDateAndTimeFields()Z
    .locals 6

    .line 1326
    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 1327
    instance-of v5, v3, Lcom/ibm/icu/text/DateTimePatternGenerator$VariableField;

    if-eqz v5, :cond_0

    .line 1328
    check-cast v3, Lcom/ibm/icu/text/DateTimePatternGenerator$VariableField;

    invoke-virtual {v3}, Lcom/ibm/icu/text/DateTimePatternGenerator$VariableField;->getType()I

    move-result v3

    shl-int v3, v4, v3

    or-int/2addr v2, v3

    goto :goto_0

    :cond_1
    and-int/lit16 v0, v2, 0x3ff

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    const v3, 0xfc00

    and-int/2addr v2, v3

    if-eqz v2, :cond_3

    const/4 v2, 0x1

    goto :goto_2

    :cond_3
    const/4 v2, 0x0

    :goto_2
    if-eqz v0, :cond_4

    if-eqz v2, :cond_4

    const/4 v1, 0x1

    :cond_4
    return v1
.end method

.method public quoteLiteral(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 1438
    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->tokenizer:Lcom/ibm/icu/impl/PatternTokenizer;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/PatternTokenizer;->quoteLiteral(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final set(Ljava/lang/String;)Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;
    .locals 1

    const/4 v0, 0x0

    .line 1191
    invoke-virtual {p0, p1, v0}, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->set(Ljava/lang/String;Z)Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    move-result-object p1

    return-object p1
.end method

.method public set(Ljava/lang/String;Z)Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;
    .locals 3

    .line 1203
    iget-object p2, p0, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->items:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->clear()V

    .line 1204
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-nez p2, :cond_0

    return-object p0

    .line 1205
    :cond_0
    iget-object p2, p0, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->tokenizer:Lcom/ibm/icu/impl/PatternTokenizer;

    invoke-virtual {p2, p1}, Lcom/ibm/icu/impl/PatternTokenizer;->setPattern(Ljava/lang/String;)Lcom/ibm/icu/impl/PatternTokenizer;

    .line 1206
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    .line 1207
    new-instance p2, Ljava/lang/StringBuffer;

    invoke-direct {p2}, Ljava/lang/StringBuffer;-><init>()V

    :goto_0
    const/4 v0, 0x0

    .line 1209
    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 1210
    iget-object v1, p0, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->tokenizer:Lcom/ibm/icu/impl/PatternTokenizer;

    invoke-virtual {v1, p1}, Lcom/ibm/icu/impl/PatternTokenizer;->next(Ljava/lang/StringBuffer;)I

    move-result v1

    if-nez v1, :cond_1

    .line 1222
    invoke-direct {p0, p2, v0}, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->addVariable(Ljava/lang/StringBuffer;Z)V

    return-object p0

    :cond_1
    const/4 v2, 0x1

    if-ne v1, v2, :cond_3

    .line 1213
    invoke-virtual {p2}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v1

    invoke-virtual {p2, v0}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v2

    if-eq v1, v2, :cond_2

    .line 1214
    invoke-direct {p0, p2, v0}, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->addVariable(Ljava/lang/StringBuffer;Z)V

    .line 1216
    :cond_2
    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 1218
    :cond_3
    invoke-direct {p0, p2, v0}, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->addVariable(Ljava/lang/StringBuffer;Z)V

    .line 1219
    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->items:Ljava/util/List;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1293
    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->toString(II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString(II)Ljava/lang/String;
    .locals 3

    .line 1305
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    :goto_0
    if-ge p1, p2, :cond_1

    .line 1307
    iget-object v1, p0, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->items:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 1308
    instance-of v2, v1, Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 1309
    check-cast v1, Ljava/lang/String;

    .line 1310
    iget-object v2, p0, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->tokenizer:Lcom/ibm/icu/impl/PatternTokenizer;

    invoke-virtual {v2, v1}, Lcom/ibm/icu/impl/PatternTokenizer;->quoteLiteral(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 1312
    :cond_0
    iget-object v1, p0, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->items:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 1315
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
