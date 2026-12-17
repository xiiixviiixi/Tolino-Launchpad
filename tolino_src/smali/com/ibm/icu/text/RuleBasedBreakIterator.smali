.class public Lcom/ibm/icu/text/RuleBasedBreakIterator;
.super Lcom/ibm/icu/text/BreakIterator;
.source "RuleBasedBreakIterator.java"


# static fields
.field private static CI_DONE32:I = 0x0

.field private static final RBBI_DEBUG_ARG:Ljava/lang/String; = "rbbi"

.field private static final RBBI_END:I = 0x2

.field private static final RBBI_RUN:I = 0x1

.field private static final RBBI_START:I = 0x0

.field private static final START_STATE:I = 0x1

.field private static final STOP_STATE:I = 0x0

.field public static final WORD_IDEO:I = 0x190

.field public static final WORD_IDEO_LIMIT:I = 0x1f4

.field public static final WORD_KANA:I = 0x12c

.field public static final WORD_KANA_LIMIT:I = 0x190

.field public static final WORD_LETTER:I = 0xc8

.field public static final WORD_LETTER_LIMIT:I = 0x12c

.field public static final WORD_NONE:I = 0x0

.field public static final WORD_NONE_LIMIT:I = 0x64

.field public static final WORD_NUMBER:I = 0x64

.field public static final WORD_NUMBER_LIMIT:I = 0xc8

.field private static debugInitDone:Z = false

.field protected static fDebugEnv:Ljava/lang/String;

.field public static fTrace:Z


# instance fields
.field protected fDictionaryCharCount:I

.field private fLastRuleStatusIndex:I

.field private fLastStatusIndexValid:Z

.field protected fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

.field private fText:Ljava/text/CharacterIterator;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "rbbi"

    .line 826
    invoke-static {v0}, Lcom/ibm/icu/impl/ICUDebug;->enabled(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {v0}, Lcom/ibm/icu/impl/ICUDebug;->value(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    sput-object v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fDebugEnv:Ljava/lang/String;

    const v0, 0x7fffffff

    .line 833
    sput v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->CI_DONE32:I

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 37
    invoke-direct {p0}, Lcom/ibm/icu/text/BreakIterator;-><init>()V

    .line 253
    new-instance v0, Ljava/text/StringCharacterIterator;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/text/StringCharacterIterator;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 3

    .line 74
    invoke-direct {p0}, Lcom/ibm/icu/text/BreakIterator;-><init>()V

    .line 253
    new-instance v0, Ljava/text/StringCharacterIterator;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/text/StringCharacterIterator;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    .line 75
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->init()V

    .line 77
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 78
    invoke-static {p1, v0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->compileRules(Ljava/lang/String;Ljava/io/OutputStream;)V

    .line 79
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    .line 80
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 81
    invoke-static {v0}, Lcom/ibm/icu/text/RBBIDataWrapper;->get(Ljava/io/InputStream;)Lcom/ibm/icu/text/RBBIDataWrapper;

    move-result-object p1

    iput-object p1, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 86
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RuleBasedBreakIterator rule compilation internal error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 88
    throw v0
.end method

.method static CICurrent32(Ljava/text/CharacterIterator;)I
    .locals 3

    .line 917
    invoke-interface {p0}, Ljava/text/CharacterIterator;->current()C

    move-result v0

    const v1, 0xd800

    if-ge v0, v1, :cond_0

    return v0

    .line 922
    :cond_0
    invoke-static {v0}, Lcom/ibm/icu/text/UTF16;->isLeadSurrogate(C)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 923
    invoke-interface {p0}, Ljava/text/CharacterIterator;->next()C

    move-result v2

    .line 924
    invoke-interface {p0}, Ljava/text/CharacterIterator;->previous()C

    int-to-char p0, v2

    .line 925
    invoke-static {p0}, Lcom/ibm/icu/text/UTF16;->isTrailSurrogate(C)Z

    move-result p0

    if-eqz p0, :cond_2

    sub-int/2addr v0, v1

    shl-int/lit8 p0, v0, 0xa

    const v0, 0xdc00

    sub-int/2addr v2, v0

    add-int/2addr p0, v2

    const/high16 v0, 0x10000

    add-int/2addr v0, p0

    goto :goto_0

    :cond_1
    const v1, 0xffff

    if-ne v0, v1, :cond_2

    .line 932
    invoke-interface {p0}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v1

    invoke-interface {p0}, Ljava/text/CharacterIterator;->getEndIndex()I

    move-result p0

    if-lt v1, p0, :cond_2

    .line 933
    sget v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->CI_DONE32:I

    :cond_2
    :goto_0
    return v0
.end method

.method static CINext32(Ljava/text/CharacterIterator;)I
    .locals 3

    .line 845
    invoke-interface {p0}, Ljava/text/CharacterIterator;->current()C

    move-result v0

    const v1, 0xd800

    if-lt v0, v1, :cond_1

    const v2, 0xdbff

    if-gt v0, v2, :cond_1

    .line 847
    invoke-interface {p0}, Ljava/text/CharacterIterator;->next()C

    move-result v0

    const v2, 0xdc00

    if-lt v0, v2, :cond_0

    const v2, 0xdfff

    if-le v0, v2, :cond_1

    .line 849
    :cond_0
    invoke-interface {p0}, Ljava/text/CharacterIterator;->previous()C

    .line 854
    :cond_1
    invoke-interface {p0}, Ljava/text/CharacterIterator;->next()C

    move-result v0

    if-lt v0, v1, :cond_2

    .line 859
    invoke-static {p0, v0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->CINextTrail32(Ljava/text/CharacterIterator;I)I

    move-result v0

    :cond_2
    const/high16 v1, 0x10000

    if-lt v0, v1, :cond_3

    .line 862
    sget v1, Lcom/ibm/icu/text/RuleBasedBreakIterator;->CI_DONE32:I

    if-eq v0, v1, :cond_3

    .line 865
    invoke-interface {p0}, Ljava/text/CharacterIterator;->previous()C

    :cond_3
    return v0
.end method

.method private static CINextTrail32(Ljava/text/CharacterIterator;I)I
    .locals 2

    const v0, 0xdbff

    if-gt p1, v0, :cond_1

    .line 881
    invoke-interface {p0}, Ljava/text/CharacterIterator;->next()C

    move-result v0

    .line 882
    invoke-static {v0}, Lcom/ibm/icu/text/UTF16;->isTrailSurrogate(C)Z

    move-result v1

    if-eqz v1, :cond_0

    const p0, 0xd800

    sub-int/2addr p1, p0

    shl-int/lit8 p0, p1, 0xa

    const p1, 0xdc00

    sub-int/2addr v0, p1

    add-int/2addr p0, v0

    const/high16 p1, 0x10000

    add-int/2addr p1, p0

    goto :goto_0

    .line 887
    :cond_0
    invoke-interface {p0}, Ljava/text/CharacterIterator;->previous()C

    goto :goto_0

    :cond_1
    const v0, 0xffff

    if-ne p1, v0, :cond_2

    .line 890
    invoke-interface {p0}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v0

    invoke-interface {p0}, Ljava/text/CharacterIterator;->getEndIndex()I

    move-result p0

    if-lt v0, p0, :cond_2

    .line 891
    sget p1, Lcom/ibm/icu/text/RuleBasedBreakIterator;->CI_DONE32:I

    :cond_2
    :goto_0
    return p1
.end method

.method private static CIPrevious32(Ljava/text/CharacterIterator;)I
    .locals 3

    .line 898
    invoke-interface {p0}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v0

    invoke-interface {p0}, Ljava/text/CharacterIterator;->getBeginIndex()I

    move-result v1

    if-gt v0, v1, :cond_0

    .line 899
    sget p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->CI_DONE32:I

    return p0

    .line 901
    :cond_0
    invoke-interface {p0}, Ljava/text/CharacterIterator;->previous()C

    move-result v0

    .line 903
    invoke-static {v0}, Lcom/ibm/icu/text/UTF16;->isTrailSurrogate(C)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v1

    invoke-interface {p0}, Ljava/text/CharacterIterator;->getBeginIndex()I

    move-result v2

    if-le v1, v2, :cond_2

    .line 904
    invoke-interface {p0}, Ljava/text/CharacterIterator;->previous()C

    move-result v1

    .line 905
    invoke-static {v1}, Lcom/ibm/icu/text/UTF16;->isLeadSurrogate(C)Z

    move-result v2

    if-eqz v2, :cond_1

    const p0, 0xd800

    sub-int/2addr v1, p0

    shl-int/lit8 p0, v1, 0xa

    const v1, 0xdc00

    sub-int/2addr v0, v1

    add-int/2addr p0, v0

    const/high16 v0, 0x10000

    add-int/2addr v0, p0

    goto :goto_0

    .line 910
    :cond_1
    invoke-interface {p0}, Ljava/text/CharacterIterator;->next()C

    :cond_2
    :goto_0
    return v0
.end method

.method protected static final checkOffset(ILjava/text/CharacterIterator;)V
    .locals 1

    .line 648
    invoke-interface {p1}, Ljava/text/CharacterIterator;->getBeginIndex()I

    move-result v0

    if-lt p0, v0, :cond_0

    invoke-interface {p1}, Ljava/text/CharacterIterator;->getEndIndex()I

    move-result p1

    if-gt p0, p1, :cond_0

    return-void

    .line 649
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "offset out of bounds"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static compileRules(Ljava/lang/String;Ljava/io/OutputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 336
    invoke-static {p0, p1}, Lcom/ibm/icu/text/RBBIRuleBuilder;->compileRules(Ljava/lang/String;Ljava/io/OutputStream;)V

    return-void
.end method

.method public static getInstanceFromCompiledRules(Ljava/io/InputStream;)Lcom/ibm/icu/text/RuleBasedBreakIterator;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    new-instance v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;

    invoke-direct {v0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;-><init>()V

    .line 57
    invoke-static {p0}, Lcom/ibm/icu/text/RBBIDataWrapper;->get(Ljava/io/InputStream;)Lcom/ibm/icu/text/RBBIDataWrapper;

    move-result-object p0

    iput-object p0, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    return-object v0
.end method

.method private handleNext([S)I
    .locals 18

    move-object/from16 v0, p0

    const/4 v1, 0x5

    .line 981
    aget-short v2, p1, v1

    const/4 v3, 0x1

    and-int/2addr v2, v3

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 984
    :goto_0
    sget-boolean v5, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fTrace:Z

    if-eqz v5, :cond_1

    .line 985
    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v6, "Handle Next   pos      char  state category"

    invoke-virtual {v5, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 989
    :cond_1
    iput-boolean v3, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastStatusIndexValid:Z

    .line 990
    iput v4, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastRuleStatusIndex:I

    .line 993
    iget-object v5, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    const/4 v6, -0x1

    if-nez v5, :cond_2

    .line 994
    iput v4, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastRuleStatusIndex:I

    return v6

    .line 999
    :cond_2
    invoke-interface {v5}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v5

    .line 1001
    iget-object v7, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v7}, Ljava/text/CharacterIterator;->current()C

    move-result v7

    const v8, 0xd800

    if-lt v7, v8, :cond_3

    .line 1003
    iget-object v9, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-static {v9, v7}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->CINextTrail32(Ljava/text/CharacterIterator;I)I

    move-result v7

    .line 1004
    sget v9, Lcom/ibm/icu/text/RuleBasedBreakIterator;->CI_DONE32:I

    if-ne v7, v9, :cond_3

    .line 1005
    iput v4, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastRuleStatusIndex:I

    return v6

    .line 1012
    :cond_3
    iget-object v9, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    invoke-virtual {v9, v3}, Lcom/ibm/icu/text/RBBIDataWrapper;->getRowIndex(I)I

    move-result v9

    const/4 v10, 0x3

    .line 1015
    aget-short v11, p1, v1

    const/4 v12, 0x2

    and-int/2addr v11, v12

    move v15, v5

    if-eqz v11, :cond_4

    const/4 v10, 0x2

    const/4 v11, 0x1

    const/4 v13, 0x0

    goto :goto_1

    :cond_4
    const/4 v11, 0x1

    const/4 v13, 0x1

    :goto_1
    const/4 v14, 0x0

    :goto_2
    const/16 v16, 0x0

    :goto_3
    if-eqz v11, :cond_15

    .line 1023
    sget v6, Lcom/ibm/icu/text/RuleBasedBreakIterator;->CI_DONE32:I

    if-ne v7, v6, :cond_7

    if-ne v13, v12, :cond_6

    if-le v14, v15, :cond_5

    .line 1037
    iput v4, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastRuleStatusIndex:I

    goto/16 :goto_8

    :cond_5
    if-ne v15, v5, :cond_15

    .line 1042
    iget-object v1, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v1, v5}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 1043
    iget-object v1, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-static {v1}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->CINext32(Ljava/text/CharacterIterator;)I

    goto/16 :goto_7

    :cond_6
    const/4 v10, 0x1

    const/4 v13, 0x2

    :cond_7
    if-ne v13, v3, :cond_9

    .line 1060
    iget-object v6, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    iget-object v6, v6, Lcom/ibm/icu/text/RBBIDataWrapper;->fTrie:Lcom/ibm/icu/impl/CharTrie;

    invoke-virtual {v6, v7}, Lcom/ibm/icu/impl/CharTrie;->getCodePointValue(I)C

    move-result v6

    int-to-short v6, v6

    and-int/lit16 v10, v6, 0x4000

    if-eqz v10, :cond_8

    .line 1068
    iget v10, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fDictionaryCharCount:I

    add-int/2addr v10, v3

    iput v10, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fDictionaryCharCount:I

    and-int/lit16 v6, v6, -0x4001

    int-to-short v6, v6

    :cond_8
    move v10, v6

    .line 1074
    :cond_9
    sget-boolean v6, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fTrace:Z

    if-eqz v6, :cond_a

    .line 1075
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "            "

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v8}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v8

    invoke-static {v8, v1}, Lcom/ibm/icu/text/RBBIDataWrapper;->intToString(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 1076
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const/16 v8, 0xa

    invoke-static {v7, v8}, Lcom/ibm/icu/text/RBBIDataWrapper;->intToHexString(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 1077
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v12, 0x7

    invoke-static {v11, v12}, Lcom/ibm/icu/text/RBBIDataWrapper;->intToString(II)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v11, 0x6

    invoke-static {v10, v11}, Lcom/ibm/icu/text/RBBIDataWrapper;->intToString(II)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_a
    add-int/lit8 v9, v9, 0x4

    add-int/2addr v9, v10

    .line 1082
    aget-short v11, p1, v9

    .line 1083
    iget-object v6, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    invoke-virtual {v6, v11}, Lcom/ibm/icu/text/RBBIDataWrapper;->getRowIndex(I)I

    move-result v9

    if-ne v13, v3, :cond_c

    .line 1089
    iget-object v6, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v6}, Ljava/text/CharacterIterator;->next()C

    move-result v6

    const v8, 0xd800

    if-lt v6, v8, :cond_b

    .line 1091
    iget-object v7, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-static {v7, v6}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->CINextTrail32(Ljava/text/CharacterIterator;I)I

    move-result v6

    :cond_b
    move v7, v6

    goto :goto_4

    :cond_c
    const v8, 0xd800

    if-nez v13, :cond_d

    const/4 v13, 0x1

    :cond_d
    :goto_4
    add-int/lit8 v6, v9, 0x0

    .line 1099
    aget-short v12, p1, v6

    const/high16 v1, 0x10000

    const/4 v3, -0x1

    if-ne v12, v3, :cond_f

    .line 1101
    iget-object v12, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v12}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v12

    if-lt v7, v1, :cond_e

    .line 1102
    sget v15, Lcom/ibm/icu/text/RuleBasedBreakIterator;->CI_DONE32:I

    if-eq v7, v15, :cond_e

    add-int/lit8 v12, v12, -0x1

    :cond_e
    move v15, v12

    add-int/lit8 v12, v9, 0x2

    .line 1109
    aget-short v12, p1, v12

    iput v12, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastRuleStatusIndex:I

    :cond_f
    add-int/lit8 v12, v9, 0x1

    .line 1112
    aget-short v17, p1, v12

    if-eqz v17, :cond_13

    move/from16 v3, v16

    if-eqz v3, :cond_11

    .line 1113
    aget-short v6, p1, v6

    if-ne v6, v3, :cond_11

    .line 1118
    iput v4, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastRuleStatusIndex:I

    if-eqz v2, :cond_10

    return v14

    :cond_10
    move v15, v14

    goto :goto_5

    .line 1129
    :cond_11
    iget-object v3, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v3}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v3

    if-lt v7, v1, :cond_12

    .line 1130
    sget v1, Lcom/ibm/icu/text/RuleBasedBreakIterator;->CI_DONE32:I

    if-eq v7, v1, :cond_12

    add-int/lit8 v3, v3, -0x1

    :cond_12
    move v14, v3

    .line 1135
    aget-short v16, p1, v12

    add-int/lit8 v1, v9, 0x2

    .line 1136
    aget-short v4, p1, v1

    goto :goto_6

    :cond_13
    move/from16 v3, v16

    .line 1141
    aget-short v1, p1, v6

    if-eqz v1, :cond_14

    :goto_5
    const/4 v1, 0x5

    const/4 v3, 0x1

    const/4 v6, -0x1

    const/4 v12, 0x2

    goto/16 :goto_2

    :cond_14
    move/from16 v16, v3

    :goto_6
    const/4 v1, 0x5

    const/4 v3, 0x1

    const/4 v6, -0x1

    const/4 v12, 0x2

    goto/16 :goto_3

    :cond_15
    :goto_7
    move v14, v15

    :goto_8
    if-ne v14, v5, :cond_16

    .line 1155
    iget-object v1, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v1, v5}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 1156
    iget-object v1, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-static {v1}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->CINext32(Ljava/text/CharacterIterator;)I

    .line 1157
    iget-object v1, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v1}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v14

    .line 1163
    :cond_16
    iget-object v1, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v1, v14}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 1164
    sget-boolean v1, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fTrace:Z

    if-eqz v1, :cond_17

    .line 1165
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "result = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_17
    return v14
.end method

.method private handlePrevious([S)I
    .locals 16

    move-object/from16 v0, p0

    const/4 v1, 0x5

    .line 1182
    aget-short v2, p1, v1

    const/4 v3, 0x1

    and-int/2addr v2, v3

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 1186
    :goto_0
    iget-object v5, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    if-eqz v5, :cond_16

    if-nez p1, :cond_1

    goto/16 :goto_b

    .line 1193
    :cond_1
    iput-boolean v4, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastStatusIndexValid:Z

    .line 1194
    iput v4, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastRuleStatusIndex:I

    .line 1197
    invoke-interface {v5}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v5

    .line 1199
    iget-object v6, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-static {v6}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->CIPrevious32(Ljava/text/CharacterIterator;)I

    move-result v6

    .line 1203
    iget-object v7, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    invoke-virtual {v7, v3}, Lcom/ibm/icu/text/RBBIDataWrapper;->getRowIndex(I)I

    move-result v7

    const/4 v8, 0x3

    .line 1206
    aget-short v1, p1, v1

    const/4 v9, 0x2

    and-int/2addr v1, v9

    if-eqz v1, :cond_2

    const/4 v1, 0x0

    const/4 v8, 0x2

    goto :goto_1

    :cond_2
    const/4 v1, 0x1

    .line 1211
    :goto_1
    sget-boolean v10, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fTrace:Z

    if-eqz v10, :cond_3

    .line 1212
    sget-object v10, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v11, "Handle Prev   pos   char  state category "

    invoke-virtual {v10, v11}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_3
    move v10, v5

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x1

    .line 1219
    :goto_2
    sget v14, Lcom/ibm/icu/text/RuleBasedBreakIterator;->CI_DONE32:I

    if-ne v6, v14, :cond_7

    if-eq v1, v9, :cond_5

    .line 1221
    iget-object v1, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    iget-object v1, v1, Lcom/ibm/icu/text/RBBIDataWrapper;->fHeader:Lcom/ibm/icu/text/RBBIDataWrapper$RBBIDataHeader;

    iget v1, v1, Lcom/ibm/icu/text/RBBIDataWrapper$RBBIDataHeader;->fVersion:I

    if-ne v1, v3, :cond_4

    goto :goto_3

    :cond_4
    const/4 v1, 0x2

    const/4 v8, 0x1

    goto :goto_4

    :cond_5
    :goto_3
    if-ge v11, v10, :cond_6

    goto/16 :goto_6

    :cond_6
    if-ne v10, v5, :cond_10

    .line 1235
    iget-object v1, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v1, v5}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 1236
    iget-object v1, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-static {v1}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->CIPrevious32(Ljava/text/CharacterIterator;)I

    goto/16 :goto_9

    :cond_7
    :goto_4
    if-ne v1, v3, :cond_8

    .line 1248
    iget-object v8, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    iget-object v8, v8, Lcom/ibm/icu/text/RBBIDataWrapper;->fTrie:Lcom/ibm/icu/impl/CharTrie;

    invoke-virtual {v8, v6}, Lcom/ibm/icu/impl/CharTrie;->getCodePointValue(I)C

    move-result v8

    int-to-short v8, v8

    and-int/lit16 v14, v8, 0x4000

    if-eqz v14, :cond_8

    .line 1256
    iget v14, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fDictionaryCharCount:I

    add-int/2addr v14, v3

    iput v14, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fDictionaryCharCount:I

    and-int/lit16 v8, v8, -0x4001

    .line 1263
    :cond_8
    sget-boolean v14, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fTrace:Z

    if-eqz v14, :cond_a

    .line 1264
    sget-object v14, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "             "

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v9}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v9

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, "   "

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v14, v9}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    const/16 v9, 0x20

    const-string v14, "  "

    const-string v15, " "

    if-gt v9, v6, :cond_9

    const/16 v9, 0x7f

    if-ge v6, v9, :cond_9

    .line 1266
    sget-object v9, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v9, v4}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    goto :goto_5

    .line 1268
    :cond_9
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 1270
    :goto_5
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_a
    add-int/lit8 v7, v7, 0x4

    add-int/2addr v7, v8

    .line 1275
    aget-short v13, p1, v7

    .line 1276
    iget-object v3, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    invoke-virtual {v3, v13}, Lcom/ibm/icu/text/RBBIDataWrapper;->getRowIndex(I)I

    move-result v7

    add-int/lit8 v3, v7, 0x0

    .line 1278
    aget-short v4, p1, v3

    const/4 v9, -0x1

    if-ne v4, v9, :cond_b

    .line 1281
    iget-object v4, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v4}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v10

    :cond_b
    add-int/lit8 v4, v7, 0x1

    .line 1284
    aget-short v9, p1, v4

    if-eqz v9, :cond_e

    if-eqz v12, :cond_d

    .line 1285
    aget-short v3, p1, v3

    if-ne v3, v12, :cond_d

    if-eqz v2, :cond_c

    :goto_6
    move v10, v11

    goto :goto_9

    :cond_c
    move v10, v11

    goto :goto_7

    .line 1305
    :cond_d
    iget-object v3, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v3}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v11

    .line 1306
    aget-short v12, p1, v4

    goto :goto_8

    .line 1311
    :cond_e
    aget-short v3, p1, v3

    if-eqz v3, :cond_f

    if-nez v2, :cond_f

    :goto_7
    const/4 v12, 0x0

    :cond_f
    :goto_8
    if-nez v13, :cond_13

    :cond_10
    :goto_9
    if-ne v10, v5, :cond_11

    .line 1352
    iget-object v1, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v1, v5}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 1353
    iget-object v1, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-static {v1}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->CIPrevious32(Ljava/text/CharacterIterator;)I

    .line 1354
    iget-object v1, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v1}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v10

    .line 1357
    :cond_11
    iget-object v1, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v1, v10}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 1358
    sget-boolean v1, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fTrace:Z

    if-eqz v1, :cond_12

    .line 1359
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Result = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_12
    return v10

    :cond_13
    const/4 v3, 0x1

    if-ne v1, v3, :cond_14

    .line 1336
    iget-object v4, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-static {v4}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->CIPrevious32(Ljava/text/CharacterIterator;)I

    move-result v6

    goto :goto_a

    :cond_14
    if-nez v1, :cond_15

    const/4 v1, 0x1

    :cond_15
    :goto_a
    const/4 v4, 0x0

    const/4 v9, 0x2

    goto/16 :goto_2

    :cond_16
    :goto_b
    const/4 v1, 0x0

    return v1
.end method

.method private init()V
    .locals 4

    const/4 v0, 0x1

    .line 309
    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastStatusIndexValid:Z

    const/4 v1, 0x0

    .line 310
    iput v1, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fDictionaryCharCount:I

    .line 313
    sget-boolean v2, Lcom/ibm/icu/text/RuleBasedBreakIterator;->debugInitDone:Z

    if-nez v2, :cond_1

    const-string v2, "rbbi"

    .line 314
    invoke-static {v2}, Lcom/ibm/icu/impl/ICUDebug;->enabled(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-static {v2}, Lcom/ibm/icu/impl/ICUDebug;->value(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "trace"

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    sput-boolean v1, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fTrace:Z

    .line 316
    sput-boolean v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->debugInitDone:Z

    :cond_1
    return-void
.end method

.method private makeRuleStatusValid()V
    .locals 4

    .line 702
    iget-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastStatusIndexValid:Z

    if-nez v0, :cond_5

    .line 704
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->current()I

    move-result v0

    iget-object v3, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v3}, Ljava/text/CharacterIterator;->getBeginIndex()I

    move-result v3

    if-ne v0, v3, :cond_0

    goto :goto_1

    .line 710
    :cond_0
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->current()I

    move-result v0

    .line 711
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->previous()I

    .line 712
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->next()I

    move-result v3

    if-ne v0, v3, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 713
    :goto_0
    invoke-static {v0}, Lcom/ibm/icu/impl/Assert;->assrt(Z)V

    goto :goto_2

    .line 706
    :cond_2
    :goto_1
    iput v1, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastRuleStatusIndex:I

    .line 707
    iput-boolean v2, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastStatusIndexValid:Z

    .line 715
    :goto_2
    iget-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastStatusIndexValid:Z

    if-ne v0, v2, :cond_3

    const/4 v0, 0x1

    goto :goto_3

    :cond_3
    const/4 v0, 0x0

    :goto_3
    invoke-static {v0}, Lcom/ibm/icu/impl/Assert;->assrt(Z)V

    .line 716
    iget v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastRuleStatusIndex:I

    if-ltz v0, :cond_4

    iget-object v3, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    iget-object v3, v3, Lcom/ibm/icu/text/RBBIDataWrapper;->fStatusTable:[I

    array-length v3, v3

    if-ge v0, v3, :cond_4

    const/4 v1, 0x1

    :cond_4
    invoke-static {v1}, Lcom/ibm/icu/impl/Assert;->assrt(Z)V

    :cond_5
    return-void
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 2

    .line 106
    invoke-super {p0}, Lcom/ibm/icu/text/BreakIterator;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;

    .line 107
    iget-object v1, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    if-eqz v1, :cond_0

    .line 108
    invoke-interface {v1}, Ljava/text/CharacterIterator;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/text/CharacterIterator;

    check-cast v1, Ljava/text/CharacterIterator;

    iput-object v1, v0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    :cond_0
    return-object v0
.end method

.method public current()I
    .locals 1

    .line 696
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    return v0
.end method

.method public dump()V
    .locals 1

    .line 303
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    invoke-virtual {v0}, Lcom/ibm/icu/text/RBBIDataWrapper;->dump()V

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x0

    .line 120
    :try_start_0
    check-cast p1, Lcom/ibm/icu/text/RuleBasedBreakIterator;

    .line 121
    iget-object v1, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    iget-object v2, p1, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    if-eq v1, v2, :cond_1

    iget-object v1, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    if-eqz v1, :cond_0

    iget-object v1, p1, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    if-nez v1, :cond_1

    :cond_0
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "GOT HERE"

    invoke-virtual {p1, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return v0

    .line 124
    :cond_1
    iget-object v1, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    if-eqz v1, :cond_2

    iget-object v1, p1, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    iget-object v1, v1, Lcom/ibm/icu/text/RBBIDataWrapper;->fRuleSource:Ljava/lang/String;

    iget-object v2, p1, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    iget-object v2, v2, Lcom/ibm/icu/text/RBBIDataWrapper;->fRuleSource:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v0

    .line 128
    :cond_2
    iget-object v1, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    if-nez v1, :cond_3

    iget-object v1, p1, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    if-nez v1, :cond_3

    const/4 p1, 0x1

    return p1

    .line 131
    :cond_3
    iget-object v1, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    if-eqz v1, :cond_5

    iget-object v1, p1, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    if-nez v1, :cond_4

    goto :goto_0

    .line 134
    :cond_4
    iget-object v1, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    iget-object p1, p1, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    :cond_5
    :goto_0
    return v0
.end method

.method public first()I
    .locals 1

    const/4 v0, 0x0

    .line 350
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastRuleStatusIndex:I

    const/4 v0, 0x1

    .line 351
    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastStatusIndexValid:Z

    .line 352
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    if-nez v0, :cond_0

    const/4 v0, -0x1

    return v0

    .line 355
    :cond_0
    invoke-interface {v0}, Ljava/text/CharacterIterator;->first()C

    .line 356
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v0}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v0

    return v0
.end method

.method public following(I)I
    .locals 2

    const/4 v0, 0x0

    .line 496
    iput v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastRuleStatusIndex:I

    const/4 v0, 0x1

    .line 497
    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastStatusIndexValid:Z

    .line 498
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    if-eqz v0, :cond_a

    invoke-interface {v0}, Ljava/text/CharacterIterator;->getEndIndex()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto/16 :goto_3

    .line 502
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v0}, Ljava/text/CharacterIterator;->getBeginIndex()I

    move-result v0

    if-ge p1, v0, :cond_1

    .line 503
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->first()I

    move-result p1

    return p1

    .line 512
    :cond_1
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIDataWrapper;->fSRTable:[S

    if-eqz v0, :cond_3

    .line 515
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v0, p1}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 519
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-static {v0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->CINext32(Ljava/text/CharacterIterator;)I

    .line 521
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIDataWrapper;->fSRTable:[S

    invoke-direct {p0, v0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->handlePrevious([S)I

    .line 522
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->next()I

    move-result v0

    :goto_0
    if-gt v0, p1, :cond_2

    .line 524
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->next()I

    move-result v0

    goto :goto_0

    :cond_2
    return v0

    .line 528
    :cond_3
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIDataWrapper;->fSFTable:[S

    if-eqz v0, :cond_7

    .line 531
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v0, p1}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 532
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-static {v0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->CIPrevious32(Ljava/text/CharacterIterator;)I

    .line 534
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIDataWrapper;->fSFTable:[S

    invoke-direct {p0, v0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->handleNext([S)I

    .line 538
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->previous()I

    move-result v0

    :goto_1
    if-le v0, p1, :cond_5

    .line 540
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->previous()I

    move-result v1

    if-gt v1, p1, :cond_4

    return v0

    :cond_4
    move v0, v1

    goto :goto_1

    .line 546
    :cond_5
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->next()I

    move-result v0

    if-gt v0, p1, :cond_6

    .line 548
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->next()I

    move-result p1

    return p1

    :cond_6
    return v0

    .line 561
    :cond_7
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v0, p1}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 562
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v0}, Ljava/text/CharacterIterator;->getBeginIndex()I

    move-result v0

    if-ne p1, v0, :cond_8

    .line 563
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->handleNext()I

    move-result p1

    return p1

    .line 565
    :cond_8
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->previous()I

    move-result v0

    :goto_2
    const/4 v1, -0x1

    if-eq v0, v1, :cond_9

    if-gt v0, p1, :cond_9

    .line 568
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->next()I

    move-result v0

    goto :goto_2

    :cond_9
    return v0

    .line 499
    :cond_a
    :goto_3
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->last()I

    .line 500
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->next()I

    move-result p1

    return p1
.end method

.method public getRuleStatus()I
    .locals 3

    .line 745
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->makeRuleStatusValid()V

    .line 754
    iget v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastRuleStatusIndex:I

    iget-object v1, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    iget-object v1, v1, Lcom/ibm/icu/text/RBBIDataWrapper;->fStatusTable:[I

    iget v2, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastRuleStatusIndex:I

    aget v1, v1, v2

    add-int/2addr v0, v1

    .line 755
    iget-object v1, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    iget-object v1, v1, Lcom/ibm/icu/text/RBBIDataWrapper;->fStatusTable:[I

    aget v0, v1, v0

    return v0
.end method

.method public getRuleStatusVec([I)I
    .locals 5

    .line 785
    invoke-direct {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->makeRuleStatusValid()V

    .line 786
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIDataWrapper;->fStatusTable:[I

    iget v1, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastRuleStatusIndex:I

    aget v0, v0, v1

    if-eqz p1, :cond_0

    .line 788
    array-length v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 790
    iget-object v3, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    iget-object v3, v3, Lcom/ibm/icu/text/RBBIDataWrapper;->fStatusTable:[I

    iget v4, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastRuleStatusIndex:I

    add-int/2addr v4, v2

    add-int/lit8 v4, v4, 0x1

    aget v3, v3, v4

    aput v3, p1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public getText()Ljava/text/CharacterIterator;
    .locals 1

    .line 806
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    return-object v0
.end method

.method handleNext()I
    .locals 1

    .line 952
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIDataWrapper;->fFTable:[S

    invoke-direct {p0, v0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->handleNext([S)I

    move-result v0

    return v0
.end method

.method public hashCode()I
    .locals 1

    .line 161
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIDataWrapper;->fRuleSource:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public isBoundary(I)Z
    .locals 2

    .line 663
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-static {p1, v0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->checkOffset(ILjava/text/CharacterIterator;)V

    .line 666
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v0}, Ljava/text/CharacterIterator;->getBeginIndex()I

    move-result v0

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    .line 667
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->first()I

    return v1

    .line 671
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v0}, Ljava/text/CharacterIterator;->getEndIndex()I

    move-result v0

    if-ne p1, v0, :cond_1

    .line 672
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->last()I

    return v1

    .line 683
    :cond_1
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v0, p1}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 684
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-static {v0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->CIPrevious32(Ljava/text/CharacterIterator;)I

    .line 685
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v0}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v0

    .line 686
    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->following(I)I

    move-result v0

    if-ne v0, p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method isDictionaryChar(I)Z
    .locals 1

    .line 1391
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIDataWrapper;->fTrie:Lcom/ibm/icu/impl/CharTrie;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/CharTrie;->getCodePointValue(I)C

    move-result p1

    int-to-short p1, p1

    and-int/lit16 p1, p1, 0x4000

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public last()I
    .locals 2

    .line 367
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 368
    iput v1, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastRuleStatusIndex:I

    const/4 v0, 0x1

    .line 369
    iput-boolean v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastStatusIndexValid:Z

    const/4 v0, -0x1

    return v0

    .line 380
    :cond_0
    iput-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastStatusIndexValid:Z

    .line 381
    invoke-interface {v0}, Ljava/text/CharacterIterator;->getEndIndex()I

    move-result v0

    .line 382
    iget-object v1, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v1, v0}, Ljava/text/CharacterIterator;->setIndex(I)C

    return v0
.end method

.method public next()I
    .locals 1

    .line 417
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->handleNext()I

    move-result v0

    return v0
.end method

.method public next(I)I
    .locals 1

    .line 398
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->current()I

    move-result v0

    :goto_0
    if-lez p1, :cond_0

    .line 400
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->handleNext()I

    move-result v0

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_0
    :goto_1
    if-gez p1, :cond_1

    .line 404
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->previous()I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_1
    return v0
.end method

.method public preceding(I)I
    .locals 2

    .line 585
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    if-eqz v0, :cond_8

    invoke-interface {v0}, Ljava/text/CharacterIterator;->getEndIndex()I

    move-result v0

    if-le p1, v0, :cond_0

    goto :goto_2

    .line 589
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v0}, Ljava/text/CharacterIterator;->getBeginIndex()I

    move-result v0

    if-ge p1, v0, :cond_1

    .line 590
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->first()I

    move-result p1

    return p1

    .line 598
    :cond_1
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIDataWrapper;->fSFTable:[S

    if-eqz v0, :cond_3

    .line 601
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v0, p1}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 605
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-static {v0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->CIPrevious32(Ljava/text/CharacterIterator;)I

    .line 606
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIDataWrapper;->fSFTable:[S

    invoke-direct {p0, v0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->handleNext([S)I

    .line 607
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->previous()I

    move-result v0

    :goto_0
    if-lt v0, p1, :cond_2

    .line 609
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->previous()I

    move-result v0

    goto :goto_0

    :cond_2
    return v0

    .line 613
    :cond_3
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIDataWrapper;->fSRTable:[S

    if-eqz v0, :cond_7

    .line 615
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v0, p1}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 616
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-static {v0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->CINext32(Ljava/text/CharacterIterator;)I

    .line 618
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIDataWrapper;->fSRTable:[S

    invoke-direct {p0, v0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->handlePrevious([S)I

    .line 623
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->next()I

    move-result v0

    :goto_1
    if-ge v0, p1, :cond_5

    .line 625
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->next()I

    move-result v1

    if-lt v1, p1, :cond_4

    return v0

    :cond_4
    move v0, v1

    goto :goto_1

    .line 631
    :cond_5
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->previous()I

    move-result v0

    if-lt v0, p1, :cond_6

    .line 633
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->previous()I

    move-result p1

    return p1

    :cond_6
    return v0

    .line 639
    :cond_7
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v0, p1}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 640
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->previous()I

    move-result p1

    return p1

    .line 587
    :cond_8
    :goto_2
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->last()I

    move-result p1

    return p1
.end method

.method public previous()I
    .locals 7

    .line 428
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    const/4 v1, 0x1

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->current()I

    move-result v0

    iget-object v4, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v4}, Ljava/text/CharacterIterator;->getBeginIndex()I

    move-result v4

    if-ne v0, v4, :cond_0

    goto :goto_3

    .line 434
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIDataWrapper;->fSRTable:[S

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIDataWrapper;->fSFTable:[S

    if-eqz v0, :cond_1

    goto :goto_2

    .line 445
    :cond_1
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->current()I

    move-result v0

    .line 447
    iget-object v4, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-static {v4}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->CIPrevious32(Ljava/text/CharacterIterator;)I

    .line 448
    iget-object v4, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    iget-object v4, v4, Lcom/ibm/icu/text/RBBIDataWrapper;->fRTable:[S

    invoke-direct {p0, v4}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->handlePrevious([S)I

    move-result v4

    if-ne v4, v2, :cond_2

    .line 450
    iget-object v4, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v4}, Ljava/text/CharacterIterator;->getBeginIndex()I

    move-result v4

    .line 451
    iget-object v5, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v5, v4}, Ljava/text/CharacterIterator;->setIndex(I)C

    :cond_2
    move v5, v4

    const/4 v4, 0x0

    .line 462
    :goto_0
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->handleNext()I

    move-result v6

    if-eq v6, v2, :cond_4

    if-lt v6, v0, :cond_3

    goto :goto_1

    .line 467
    :cond_3
    iget v3, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastRuleStatusIndex:I

    move v5, v6

    const/4 v4, 0x1

    goto :goto_0

    .line 480
    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    invoke-interface {v0, v5}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 481
    iput v3, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastRuleStatusIndex:I

    .line 482
    iput-boolean v4, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastStatusIndexValid:Z

    return v5

    .line 435
    :cond_5
    :goto_2
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIDataWrapper;->fRTable:[S

    invoke-direct {p0, v0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->handlePrevious([S)I

    move-result v0

    return v0

    .line 429
    :cond_6
    :goto_3
    iput v3, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastRuleStatusIndex:I

    .line 430
    iput-boolean v1, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fLastStatusIndexValid:Z

    return v2
.end method

.method public setText(Ljava/text/CharacterIterator;)V
    .locals 0

    .line 817
    iput-object p1, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fText:Ljava/text/CharacterIterator;

    .line 818
    invoke-virtual {p0}, Lcom/ibm/icu/text/RuleBasedBreakIterator;->first()I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 148
    iget-object v0, p0, Lcom/ibm/icu/text/RuleBasedBreakIterator;->fRData:Lcom/ibm/icu/text/RBBIDataWrapper;

    if-eqz v0, :cond_0

    .line 149
    iget-object v0, v0, Lcom/ibm/icu/text/RBBIDataWrapper;->fRuleSource:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method
