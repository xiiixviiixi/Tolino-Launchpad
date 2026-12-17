.class public Lcom/ibm/icu/text/UnicodeSet;
.super Lcom/ibm/icu/text/UnicodeFilter;
.source "UnicodeSet.java"

# interfaces
.implements Ljava/lang/Iterable;
.implements Ljava/lang/Comparable;
.implements Lcom/ibm/icu/util/Freezable;
.implements Lj$/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ibm/icu/text/UnicodeSet$SpanCondition;,
        Lcom/ibm/icu/text/UnicodeSet$ComparisonStyle;,
        Lcom/ibm/icu/text/UnicodeSet$UnicodeSetIterator2;,
        Lcom/ibm/icu/text/UnicodeSet$XSymbolTable;,
        Lcom/ibm/icu/text/UnicodeSet$VersionFilter;,
        Lcom/ibm/icu/text/UnicodeSet$ScriptExtensionsFilter;,
        Lcom/ibm/icu/text/UnicodeSet$IntPropertyFilter;,
        Lcom/ibm/icu/text/UnicodeSet$GeneralCategoryMaskFilter;,
        Lcom/ibm/icu/text/UnicodeSet$NumericValueFilter;,
        Lcom/ibm/icu/text/UnicodeSet$Filter;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/ibm/icu/text/UnicodeFilter;",
        "Ljava/lang/Iterable<",
        "Ljava/lang/String;",
        ">;",
        "Ljava/lang/Comparable<",
        "Lcom/ibm/icu/text/UnicodeSet;",
        ">;",
        "Lcom/ibm/icu/util/Freezable<",
        "Lcom/ibm/icu/text/UnicodeSet;",
        ">;"
    }
.end annotation


# static fields
.field public static final ADD_CASE_MAPPINGS:I = 0x4

.field public static final ALL_CODE_POINTS:Lcom/ibm/icu/text/UnicodeSet;

.field private static final ANY_ID:Ljava/lang/String; = "ANY"

.field private static final ASCII_ID:Ljava/lang/String; = "ASCII"

.field private static final ASSIGNED:Ljava/lang/String; = "Assigned"

.field public static final CASE:I = 0x2

.field public static final CASE_INSENSITIVE:I = 0x2

.field public static final EMPTY:Lcom/ibm/icu/text/UnicodeSet;

.field private static final GROW_EXTRA:I = 0x10

.field private static final HIGH:I = 0x110000

.field public static final IGNORE_SPACE:I = 0x1

.field private static INCLUSIONS:[Lcom/ibm/icu/text/UnicodeSet; = null

.field private static final LOW:I = 0x0

.field public static final MAX_VALUE:I = 0x10ffff

.field public static final MIN_VALUE:I = 0x0

.field private static final NO_VERSION:Lcom/ibm/icu/util/VersionInfo;

.field private static final START_EXTRA:I = 0x10


# instance fields
.field private bmpSet:Lcom/ibm/icu/impl/BMPSet;

.field private buffer:[I

.field private len:I

.field private list:[I

.field private pat:Ljava/lang/String;

.field private rangeList:[I

.field private stringSpan:Lcom/ibm/icu/impl/UnicodeSetStringSpan;

.field strings:Ljava/util/TreeSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 281
    new-instance v0, Lcom/ibm/icu/text/UnicodeSet;

    invoke-direct {v0}, Lcom/ibm/icu/text/UnicodeSet;-><init>()V

    invoke-virtual {v0}, Lcom/ibm/icu/text/UnicodeSet;->freeze()Lcom/ibm/icu/text/UnicodeSet;

    move-result-object v0

    sput-object v0, Lcom/ibm/icu/text/UnicodeSet;->EMPTY:Lcom/ibm/icu/text/UnicodeSet;

    .line 287
    new-instance v0, Lcom/ibm/icu/text/UnicodeSet;

    const/4 v1, 0x0

    const v2, 0x10ffff

    invoke-direct {v0, v1, v2}, Lcom/ibm/icu/text/UnicodeSet;-><init>(II)V

    invoke-virtual {v0}, Lcom/ibm/icu/text/UnicodeSet;->freeze()Lcom/ibm/icu/text/UnicodeSet;

    move-result-object v0

    sput-object v0, Lcom/ibm/icu/text/UnicodeSet;->ALL_CODE_POINTS:Lcom/ibm/icu/text/UnicodeSet;

    const/4 v0, 0x0

    .line 339
    sput-object v0, Lcom/ibm/icu/text/UnicodeSet;->INCLUSIONS:[Lcom/ibm/icu/text/UnicodeSet;

    .line 3082
    invoke-static {v1, v1, v1, v1}, Lcom/ibm/icu/util/VersionInfo;->getInstance(IIII)Lcom/ibm/icu/util/VersionInfo;

    move-result-object v0

    sput-object v0, Lcom/ibm/icu/text/UnicodeSet;->NO_VERSION:Lcom/ibm/icu/util/VersionInfo;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 351
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeFilter;-><init>()V

    .line 312
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    const/4 v0, 0x0

    .line 323
    iput-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    const/16 v0, 0x11

    new-array v0, v0, [I

    .line 352
    iput-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    .line 353
    iget v1, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    const/high16 v2, 0x110000

    aput v2, v0, v1

    return-void
.end method

.method public constructor <init>(II)V
    .locals 0

    .line 373
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;-><init>()V

    .line 374
    invoke-virtual {p0, p1, p2}, Lcom/ibm/icu/text/UnicodeSet;->complement(II)Lcom/ibm/icu/text/UnicodeSet;

    return-void
.end method

.method public constructor <init>(Lcom/ibm/icu/text/UnicodeSet;)V
    .locals 1

    .line 360
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeFilter;-><init>()V

    .line 312
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    const/4 v0, 0x0

    .line 323
    iput-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    .line 361
    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/UnicodeSet;->set(Lcom/ibm/icu/text/UnicodeSet;)Lcom/ibm/icu/text/UnicodeSet;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 420
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;-><init>()V

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 421
    invoke-virtual {p0, p1, v0, v0, v1}, Lcom/ibm/icu/text/UnicodeSet;->applyPattern(Ljava/lang/String;Ljava/text/ParsePosition;Lcom/ibm/icu/text/SymbolTable;I)Lcom/ibm/icu/text/UnicodeSet;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 1

    .line 449
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;-><init>()V

    const/4 v0, 0x0

    .line 450
    invoke-virtual {p0, p1, v0, v0, p2}, Lcom/ibm/icu/text/UnicodeSet;->applyPattern(Ljava/lang/String;Ljava/text/ParsePosition;Lcom/ibm/icu/text/SymbolTable;I)Lcom/ibm/icu/text/UnicodeSet;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/text/ParsePosition;Lcom/ibm/icu/text/SymbolTable;)V
    .locals 1

    .line 466
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;-><init>()V

    const/4 v0, 0x1

    .line 467
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/ibm/icu/text/UnicodeSet;->applyPattern(Ljava/lang/String;Ljava/text/ParsePosition;Lcom/ibm/icu/text/SymbolTable;I)Lcom/ibm/icu/text/UnicodeSet;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/text/ParsePosition;Lcom/ibm/icu/text/SymbolTable;I)V
    .locals 0

    .line 485
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;-><init>()V

    .line 486
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/ibm/icu/text/UnicodeSet;->applyPattern(Ljava/lang/String;Ljava/text/ParsePosition;Lcom/ibm/icu/text/SymbolTable;I)Lcom/ibm/icu/text/UnicodeSet;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 1

    .line 434
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;-><init>()V

    const/4 v0, 0x0

    .line 435
    invoke-virtual {p0, p1, v0, v0, p2}, Lcom/ibm/icu/text/UnicodeSet;->applyPattern(Ljava/lang/String;Ljava/text/ParsePosition;Lcom/ibm/icu/text/SymbolTable;I)Lcom/ibm/icu/text/UnicodeSet;

    return-void
.end method

.method public varargs constructor <init>([I)V
    .locals 5

    .line 386
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeFilter;-><init>()V

    .line 312
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    const/4 v0, 0x0

    .line 323
    iput-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    .line 387
    array-length v0, p1

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_3

    .line 390
    array-length v0, p1

    add-int/lit8 v0, v0, 0x1

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    .line 391
    array-length v0, v0

    iput v0, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    const/4 v0, -0x1

    const/4 v1, 0x0

    .line 394
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_2

    .line 396
    aget v2, p1, v1

    const-string v3, "Must be monotonically increasing."

    if-ge v0, v2, :cond_1

    .line 400
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v4, v1, 0x1

    aput v2, v0, v1

    .line 402
    aget v1, p1, v4

    add-int/lit8 v1, v1, 0x1

    if-ge v2, v1, :cond_0

    add-int/lit8 v2, v4, 0x1

    .line 406
    aput v1, v0, v4

    move v0, v1

    move v1, v2

    goto :goto_0

    .line 404
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 398
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 408
    :cond_2
    iget-object p1, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    const/high16 v0, 0x110000

    aput v0, p1, v1

    return-void

    .line 388
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Must have even number of integers"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method private static _appendToPat(Ljava/lang/StringBuffer;IZ)V
    .locals 1

    if-eqz p2, :cond_0

    .line 607
    invoke-static {p1}, Lcom/ibm/icu/impl/Utility;->isUnprintable(I)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 610
    invoke-static {p0, p1}, Lcom/ibm/icu/impl/Utility;->escapeUnprintable(Ljava/lang/Appendable;I)Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    :cond_0
    const/16 p2, 0x24

    const/16 v0, 0x5c

    if-eq p1, p2, :cond_1

    const/16 p2, 0x26

    if-eq p1, p2, :cond_1

    const/16 p2, 0x2d

    if-eq p1, p2, :cond_1

    const/16 p2, 0x3a

    if-eq p1, p2, :cond_1

    const/16 p2, 0x7b

    if-eq p1, p2, :cond_1

    const/16 p2, 0x7d

    if-eq p1, p2, :cond_1

    packed-switch p1, :pswitch_data_0

    .line 630
    invoke-static {p1}, Lcom/ibm/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 631
    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 626
    :cond_1
    :pswitch_0
    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 635
    :cond_2
    :goto_0
    invoke-static {p0, p1}, Lcom/ibm/icu/text/UTF16;->append(Ljava/lang/StringBuffer;I)Ljava/lang/StringBuffer;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x5b
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private static _appendToPat(Ljava/lang/StringBuffer;Ljava/lang/String;Z)V
    .locals 2

    const/4 v0, 0x0

    .line 594
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 595
    invoke-virtual {p1, v0}, Ljava/lang/String;->codePointAt(I)I

    move-result v1

    .line 596
    invoke-static {p0, v1, p2}, Lcom/ibm/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/StringBuffer;IZ)V

    .line 594
    invoke-static {v1}, Ljava/lang/Character;->charCount(I)I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private _toPattern(Ljava/lang/StringBuffer;Z)Ljava/lang/StringBuffer;
    .locals 6

    .line 656
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    const/4 v0, 0x0

    const/4 v2, 0x0

    :cond_0
    :goto_0
    const/4 v3, 0x0

    .line 659
    :goto_1
    iget-object v4, p0, Lcom/ibm/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v2, v4, :cond_3

    .line 660
    iget-object v4, p0, Lcom/ibm/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    invoke-static {v4, v2}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result v4

    .line 661
    invoke-static {v4}, Lcom/ibm/icu/text/UTF16;->getCharCount(I)I

    move-result v5

    add-int/2addr v2, v5

    if-eqz p2, :cond_2

    .line 662
    invoke-static {v4}, Lcom/ibm/icu/impl/Utility;->isUnprintable(I)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 667
    rem-int/lit8 v3, v3, 0x2

    if-ne v3, v1, :cond_1

    .line 668
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 670
    :cond_1
    invoke-static {p1, v4}, Lcom/ibm/icu/impl/Utility;->escapeUnprintable(Ljava/lang/Appendable;I)Z

    goto :goto_0

    .line 673
    :cond_2
    invoke-static {p1, v4}, Lcom/ibm/icu/text/UTF16;->append(Ljava/lang/StringBuffer;I)Ljava/lang/StringBuffer;

    const/16 v5, 0x5c

    if-ne v4, v5, :cond_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    return-object p1

    .line 684
    :cond_4
    invoke-virtual {p0, p1, p2, v1}, Lcom/ibm/icu/text/UnicodeSet;->_generatePattern(Ljava/lang/StringBuffer;ZZ)Ljava/lang/StringBuffer;

    move-result-object p1

    return-object p1
.end method

.method static synthetic access$000()Lcom/ibm/icu/util/VersionInfo;
    .locals 1

    .line 274
    sget-object v0, Lcom/ibm/icu/text/UnicodeSet;->NO_VERSION:Lcom/ibm/icu/util/VersionInfo;

    return-object v0
.end method

.method static synthetic access$100(Lcom/ibm/icu/text/UnicodeSet;)I
    .locals 0

    .line 274
    iget p0, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    return p0
.end method

.method static synthetic access$200(Lcom/ibm/icu/text/UnicodeSet;)[I
    .locals 0

    .line 274
    iget-object p0, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    return-object p0
.end method

.method private add([III)Lcom/ibm/icu/text/UnicodeSet;
    .locals 9

    .line 2870
    iget v0, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    add-int/2addr v0, p2

    invoke-direct {p0, v0}, Lcom/ibm/icu/text/UnicodeSet;->ensureBufferCapacity(I)V

    .line 2872
    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    const/4 v0, 0x0

    aget p2, p2, v0

    .line 2873
    aget v1, p1, v0

    const/4 v2, 0x1

    const/4 v3, 0x1

    const/4 v4, 0x1

    :goto_0
    const/high16 v5, 0x110000

    const/4 v6, 0x2

    if-eqz p3, :cond_c

    if-eq p3, v2, :cond_8

    if-eq p3, v6, :cond_4

    const/4 v7, 0x3

    if-eq p3, v7, :cond_0

    goto :goto_0

    :cond_0
    if-gt v1, p2, :cond_2

    if-ne p2, v5, :cond_1

    goto/16 :goto_7

    .line 2920
    :cond_1
    iget-object v1, p0, Lcom/ibm/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v5, v0, 0x1

    aput p2, v1, v0

    goto :goto_1

    :cond_2
    if-ne v1, v5, :cond_3

    goto/16 :goto_7

    .line 2923
    :cond_3
    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v5, v0, 0x1

    aput v1, p2, v0

    .line 2925
    :goto_1
    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v0, v3, 0x1

    aget p2, p2, v3

    xor-int/lit8 p3, p3, 0x1

    add-int/lit8 v1, v4, 0x1

    .line 2926
    aget v3, p1, v4

    xor-int/2addr p3, v6

    move v4, v1

    move v1, v3

    move v3, v0

    move v0, v5

    goto :goto_0

    :cond_4
    if-ge v1, p2, :cond_5

    .line 2941
    iget-object v5, p0, Lcom/ibm/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v6, v0, 0x1

    aput v1, v5, v0

    add-int/lit8 v0, v4, 0x1

    aget v1, p1, v4

    xor-int/lit8 p3, p3, 0x2

    move v4, v0

    goto :goto_2

    :cond_5
    if-ge p2, v1, :cond_6

    .line 2943
    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v5, v3, 0x1

    aget p2, p2, v3

    xor-int/lit8 p3, p3, 0x1

    move v3, v5

    goto :goto_0

    :cond_6
    if-ne p2, v5, :cond_7

    goto/16 :goto_7

    .line 2946
    :cond_7
    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v1, v3, 0x1

    aget p2, p2, v3

    xor-int/lit8 p3, p3, 0x1

    add-int/lit8 v3, v4, 0x1

    .line 2947
    aget v4, p1, v4

    goto :goto_4

    :cond_8
    if-ge p2, v1, :cond_9

    .line 2930
    iget-object v5, p0, Lcom/ibm/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v6, v0, 0x1

    aput p2, v5, v0

    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v0, v3, 0x1

    aget p2, p2, v3

    xor-int/lit8 p3, p3, 0x1

    move v3, v0

    :goto_2
    move v0, v6

    goto :goto_0

    :cond_9
    if-ge v1, p2, :cond_a

    add-int/lit8 v1, v4, 0x1

    .line 2932
    aget v4, p1, v4

    xor-int/lit8 p3, p3, 0x2

    :goto_3
    move v8, v4

    move v4, v1

    move v1, v8

    goto/16 :goto_0

    :cond_a
    if-ne p2, v5, :cond_b

    goto/16 :goto_7

    .line 2935
    :cond_b
    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v1, v3, 0x1

    aget p2, p2, v3

    xor-int/lit8 p3, p3, 0x1

    add-int/lit8 v3, v4, 0x1

    .line 2936
    aget v4, p1, v4

    :goto_4
    xor-int/2addr p3, v6

    move v8, v3

    move v3, v1

    move v1, v4

    move v4, v8

    goto/16 :goto_0

    :cond_c
    if-ge p2, v1, :cond_e

    if-lez v0, :cond_d

    .line 2882
    iget-object v5, p0, Lcom/ibm/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v6, v0, -0x1

    aget v6, v5, v6

    if-gt p2, v6, :cond_d

    .line 2884
    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    aget p2, p2, v3

    add-int/lit8 v0, v0, -0x1

    aget v5, v5, v0

    invoke-static {p2, v5}, Lcom/ibm/icu/text/UnicodeSet;->max(II)I

    move-result p2

    goto :goto_5

    .line 2887
    :cond_d
    iget-object v5, p0, Lcom/ibm/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v6, v0, 0x1

    aput p2, v5, v0

    .line 2888
    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    aget p2, p2, v3

    move v0, v6

    :goto_5
    add-int/lit8 v3, v3, 0x1

    xor-int/lit8 p3, p3, 0x1

    goto/16 :goto_0

    :cond_e
    if-ge v1, p2, :cond_10

    if-lez v0, :cond_f

    .line 2893
    iget-object v5, p0, Lcom/ibm/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v6, v0, -0x1

    aget v6, v5, v6

    if-gt v1, v6, :cond_f

    .line 2894
    aget v1, p1, v4

    add-int/lit8 v0, v0, -0x1

    aget v5, v5, v0

    invoke-static {v1, v5}, Lcom/ibm/icu/text/UnicodeSet;->max(II)I

    move-result v1

    goto :goto_6

    .line 2896
    :cond_f
    iget-object v5, p0, Lcom/ibm/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v6, v0, 0x1

    aput v1, v5, v0

    .line 2897
    aget v1, p1, v4

    move v0, v6

    :goto_6
    add-int/lit8 v4, v4, 0x1

    xor-int/lit8 p3, p3, 0x2

    goto/16 :goto_0

    :cond_10
    if-ne p2, v5, :cond_11

    .line 2952
    :goto_7
    iget-object p1, p0, Lcom/ibm/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 p2, v0, 0x1

    aput v5, p1, v0

    .line 2953
    iput p2, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    .line 2955
    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    .line 2956
    iput-object p1, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    .line 2957
    iput-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->buffer:[I

    const/4 p1, 0x0

    .line 2958
    iput-object p1, p0, Lcom/ibm/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    return-object p0

    :cond_11
    if-lez v0, :cond_12

    .line 2905
    iget-object v1, p0, Lcom/ibm/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v5, v0, -0x1

    aget v5, v1, v5

    if-gt p2, v5, :cond_12

    .line 2906
    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    aget p2, p2, v3

    add-int/lit8 v0, v0, -0x1

    aget v1, v1, v0

    invoke-static {p2, v1}, Lcom/ibm/icu/text/UnicodeSet;->max(II)I

    move-result p2

    goto :goto_8

    .line 2909
    :cond_12
    iget-object v1, p0, Lcom/ibm/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v5, v0, 0x1

    aput p2, v1, v0

    .line 2910
    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    aget p2, p2, v3

    move v0, v5

    :goto_8
    add-int/lit8 v3, v3, 0x1

    xor-int/lit8 p3, p3, 0x1

    add-int/lit8 v1, v4, 0x1

    .line 2914
    aget v4, p1, v4

    xor-int/2addr p3, v6

    goto/16 :goto_3
.end method

.method public static addAllTo(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "U::",
            "Ljava/util/Collection<",
            "TT;>;>(",
            "Ljava/lang/Iterable<",
            "TT;>;TU;)TU;"
        }
    .end annotation

    .line 4333
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 4334
    invoke-interface {p1, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method public static addAllTo(Ljava/lang/Iterable;[Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Iterable<",
            "TT;>;[TT;)[TT;"
        }
    .end annotation

    .line 4345
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v2, v0, 0x1

    .line 4346
    aput-object v1, p1, v0

    move v0, v2

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method private static final addCaseMapping(Lcom/ibm/icu/text/UnicodeSet;ILjava/lang/StringBuilder;)V
    .locals 1

    if-ltz p1, :cond_1

    const/16 v0, 0x1f

    if-le p1, v0, :cond_0

    .line 3668
    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/UnicodeSet;->add(I)Lcom/ibm/icu/text/UnicodeSet;

    goto :goto_0

    .line 3671
    :cond_0
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Lcom/ibm/icu/text/UnicodeSet;

    const/4 p0, 0x0

    .line 3672
    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->setLength(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private final add_unchecked(I)Lcom/ibm/icu/text/UnicodeSet;
    .locals 5

    if-ltz p1, :cond_7

    const v0, 0x10ffff

    if-gt p1, v0, :cond_7

    .line 1179
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/UnicodeSet;->findCodePoint(I)I

    move-result v1

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    return-object p0

    .line 1199
    :cond_0
    iget-object v2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    aget v3, v2, v1

    add-int/lit8 v3, v3, -0x1

    if-ne p1, v3, :cond_2

    .line 1201
    aput p1, v2, v1

    if-ne p1, v0, :cond_1

    .line 1204
    iget v0, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    add-int/lit8 v0, v0, 0x1

    invoke-direct {p0, v0}, Lcom/ibm/icu/text/UnicodeSet;->ensureCapacity(I)V

    .line 1205
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    iget v2, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    const/high16 v3, 0x110000

    aput v3, v0, v2

    :cond_1
    if-lez v1, :cond_6

    .line 1207
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v2, v1, -0x1

    aget v3, v0, v2

    if-ne p1, v3, :cond_6

    add-int/lit8 p1, v1, 0x1

    .line 1213
    iget v3, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    sub-int/2addr v3, v1

    add-int/lit8 v3, v3, -0x1

    invoke-static {v0, p1, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1214
    iget p1, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    add-int/lit8 p1, p1, -0x2

    iput p1, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    goto :goto_1

    :cond_2
    if-lez v1, :cond_3

    add-int/lit8 v0, v1, -0x1

    .line 1218
    aget v3, v2, v0

    if-ne p1, v3, :cond_3

    .line 1220
    aget p1, v2, v0

    add-int/lit8 p1, p1, 0x1

    aput p1, v2, v0

    goto :goto_1

    .line 1240
    :cond_3
    iget v0, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    add-int/lit8 v2, v0, 0x2

    iget-object v3, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    array-length v4, v3

    if-le v2, v4, :cond_5

    add-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0x10

    .line 1241
    new-array v0, v0, [I

    if-eqz v1, :cond_4

    const/4 v2, 0x0

    .line 1242
    invoke-static {v3, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1243
    :cond_4
    iget-object v2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v3, v1, 0x2

    iget v4, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    sub-int/2addr v4, v1

    invoke-static {v2, v1, v0, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1244
    iput-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    goto :goto_0

    :cond_5
    add-int/lit8 v2, v1, 0x2

    sub-int/2addr v0, v1

    .line 1246
    invoke-static {v3, v1, v3, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1249
    :goto_0
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    aput p1, v0, v1

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 p1, p1, 0x1

    .line 1250
    aput p1, v0, v1

    .line 1251
    iget p1, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    add-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    :cond_6
    :goto_1
    const/4 p1, 0x0

    .line 1254
    iput-object p1, p0, Lcom/ibm/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    return-object p0

    .line 1173
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid code point U+"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-long v2, p1

    const/4 p1, 0x6

    invoke-static {v2, v3, p1}, Lcom/ibm/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private add_unchecked(II)Lcom/ibm/icu/text/UnicodeSet;
    .locals 5

    const/4 v0, 0x6

    const-string v1, "Invalid code point U+"

    if-ltz p1, :cond_3

    const v2, 0x10ffff

    if-gt p1, v2, :cond_3

    if-ltz p2, :cond_2

    if-gt p2, v2, :cond_2

    if-ge p1, p2, :cond_0

    .line 1133
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/UnicodeSet;->range(II)[I

    move-result-object p1

    const/4 p2, 0x2

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/ibm/icu/text/UnicodeSet;->add([III)Lcom/ibm/icu/text/UnicodeSet;

    goto :goto_0

    :cond_0
    if-ne p1, p2, :cond_1

    .line 1135
    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/UnicodeSet;->add(I)Lcom/ibm/icu/text/UnicodeSet;

    :cond_1
    :goto_0
    return-object p0

    .line 1130
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-long v3, p2

    invoke-static {v3, v4, v0}, Lcom/ibm/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1127
    :cond_3
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-long v3, p1

    invoke-static {v3, v4, v0}, Lcom/ibm/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method private applyFilter(Lcom/ibm/icu/text/UnicodeSet$Filter;I)Lcom/ibm/icu/text/UnicodeSet;
    .locals 7

    .line 3157
    invoke-virtual {p0}, Lcom/ibm/icu/text/UnicodeSet;->clear()Lcom/ibm/icu/text/UnicodeSet;

    .line 3160
    invoke-static {p2}, Lcom/ibm/icu/text/UnicodeSet;->getInclusions(I)Lcom/ibm/icu/text/UnicodeSet;

    move-result-object p2

    .line 3161
    invoke-virtual {p2}, Lcom/ibm/icu/text/UnicodeSet;->getRangeCount()I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, -0x1

    :goto_0
    if-ge v2, v0, :cond_3

    .line 3165
    invoke-virtual {p2, v2}, Lcom/ibm/icu/text/UnicodeSet;->getRangeStart(I)I

    move-result v4

    .line 3166
    invoke-virtual {p2, v2}, Lcom/ibm/icu/text/UnicodeSet;->getRangeEnd(I)I

    move-result v5

    :goto_1
    if-gt v4, v5, :cond_2

    .line 3172
    invoke-interface {p1, v4}, Lcom/ibm/icu/text/UnicodeSet$Filter;->contains(I)Z

    move-result v6

    if-eqz v6, :cond_0

    if-gez v3, :cond_1

    move v3, v4

    goto :goto_2

    :cond_0
    if-ltz v3, :cond_1

    add-int/lit8 v6, v4, -0x1

    .line 3177
    invoke-direct {p0, v3, v6}, Lcom/ibm/icu/text/UnicodeSet;->add_unchecked(II)Lcom/ibm/icu/text/UnicodeSet;

    const/4 v3, -0x1

    :cond_1
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    if-ltz v3, :cond_4

    const p1, 0x10ffff

    .line 3183
    invoke-direct {p0, v3, p1}, Lcom/ibm/icu/text/UnicodeSet;->add_unchecked(II)Lcom/ibm/icu/text/UnicodeSet;

    :cond_4
    return-object p0
.end method

.method private applyPropertyPattern(Ljava/lang/String;Ljava/text/ParsePosition;Lcom/ibm/icu/text/SymbolTable;)Lcom/ibm/icu/text/UnicodeSet;
    .locals 12

    .line 3491
    invoke-virtual {p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v6

    add-int/lit8 v0, v6, 0x5

    .line 3496
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v7, 0x0

    if-le v0, v1, :cond_0

    return-object v7

    :cond_0
    const-string v0, "[:"

    const/4 v8, 0x0

    const/4 v9, 0x2

    .line 3505
    invoke-virtual {p1, v6, v0, v8, v9}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v0

    const/4 v10, 0x1

    if-eqz v0, :cond_2

    add-int/2addr v6, v9

    .line 3507
    invoke-static {p1, v6}, Lcom/ibm/icu/impl/PatternProps;->skipWhiteSpace(Ljava/lang/CharSequence;I)I

    move-result v0

    .line 3508
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x5e

    if-ne v1, v2, :cond_1

    add-int/lit8 v0, v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v8, 0x1

    goto :goto_4

    :cond_2
    const/4 v1, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x2

    const-string v3, "\\p"

    move-object v0, p1

    move v2, v6

    .line 3512
    invoke-virtual/range {v0 .. v5}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "\\N"

    invoke-virtual {p1, v6, v0, v8, v9}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    :cond_3
    return-object v7

    :cond_4
    :goto_1
    add-int/lit8 v0, v6, 0x1

    .line 3514
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x50

    if-ne v0, v1, :cond_5

    const/4 v1, 0x1

    goto :goto_2

    :cond_5
    const/4 v1, 0x0

    :goto_2
    const/16 v2, 0x4e

    if-ne v0, v2, :cond_6

    const/4 v0, 0x1

    goto :goto_3

    :cond_6
    const/4 v0, 0x0

    :goto_3
    add-int/2addr v6, v9

    .line 3517
    invoke-static {p1, v6}, Lcom/ibm/icu/impl/PatternProps;->skipWhiteSpace(Ljava/lang/CharSequence;I)I

    move-result v2

    .line 3518
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-eq v2, v3, :cond_e

    add-int/lit8 v3, v2, 0x1

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v4, 0x7b

    if-eq v2, v4, :cond_7

    goto :goto_8

    :cond_7
    move v2, v1

    move v1, v0

    move v0, v3

    :goto_4
    if-eqz v8, :cond_8

    const-string v3, ":]"

    goto :goto_5

    :cond_8
    const-string/jumbo v3, "}"

    .line 3528
    :goto_5
    invoke-virtual {p1, v3, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v3

    if-gez v3, :cond_9

    return-object v7

    :cond_9
    const/16 v4, 0x3d

    .line 3537
    invoke-virtual {p1, v4, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v4

    if-ltz v4, :cond_a

    if-ge v4, v3, :cond_a

    if-nez v1, :cond_a

    .line 3541
    invoke-virtual {p1, v0, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    add-int/2addr v4, v10

    .line 3542
    invoke-virtual {p1, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    goto :goto_6

    .line 3547
    :cond_a
    invoke-virtual {p1, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    if-eqz v1, :cond_b

    const-string p1, "na"

    move-object v11, v0

    move-object v0, p1

    move-object p1, v11

    goto :goto_6

    :cond_b
    const-string p1, ""

    .line 3562
    :goto_6
    invoke-virtual {p0, v0, p1, p3}, Lcom/ibm/icu/text/UnicodeSet;->applyPropertyAlias(Ljava/lang/String;Ljava/lang/String;Lcom/ibm/icu/text/SymbolTable;)Lcom/ibm/icu/text/UnicodeSet;

    if-eqz v2, :cond_c

    .line 3565
    invoke-virtual {p0}, Lcom/ibm/icu/text/UnicodeSet;->complement()Lcom/ibm/icu/text/UnicodeSet;

    :cond_c
    if-eqz v8, :cond_d

    goto :goto_7

    :cond_d
    const/4 v9, 0x1

    :goto_7
    add-int/2addr v3, v9

    .line 3569
    invoke-virtual {p2, v3}, Ljava/text/ParsePosition;->setIndex(I)V

    return-object p0

    :cond_e
    :goto_8
    return-object v7
.end method

.method private applyPropertyPattern(Lcom/ibm/icu/impl/RuleCharacterIterator;Ljava/lang/StringBuffer;Lcom/ibm/icu/text/SymbolTable;)V
    .locals 3

    .line 3586
    invoke-virtual {p1}, Lcom/ibm/icu/impl/RuleCharacterIterator;->lookahead()Ljava/lang/String;

    move-result-object v0

    .line 3587
    new-instance v1, Ljava/text/ParsePosition;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ljava/text/ParsePosition;-><init>(I)V

    .line 3588
    invoke-direct {p0, v0, v1, p3}, Lcom/ibm/icu/text/UnicodeSet;->applyPropertyPattern(Ljava/lang/String;Ljava/text/ParsePosition;Lcom/ibm/icu/text/SymbolTable;)Lcom/ibm/icu/text/UnicodeSet;

    .line 3589
    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result p3

    if-nez p3, :cond_0

    const-string p3, "Invalid property pattern"

    .line 3590
    invoke-static {p1, p3}, Lcom/ibm/icu/text/UnicodeSet;->syntaxError(Lcom/ibm/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    .line 3592
    :cond_0
    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/ibm/icu/impl/RuleCharacterIterator;->jumpahead(I)V

    .line 3593
    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result p1

    invoke-virtual {v0, v2, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    return-void
.end method

.method private checkFrozen()V
    .locals 2

    .line 4013
    invoke-virtual {p0}, Lcom/ibm/icu/text/UnicodeSet;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 4014
    :cond_0
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Attempt to modify frozen object"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static compare(ILjava/lang/String;)I
    .locals 0

    .line 4272
    invoke-static {p1, p0}, Lcom/ibm/icu/lang/CharSequences;->compare(Ljava/lang/CharSequence;I)I

    move-result p0

    neg-int p0, p0

    return p0
.end method

.method public static compare(Ljava/lang/Iterable;Ljava/lang/Iterable;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/Comparable<",
            "TT;>;>(",
            "Ljava/lang/Iterable<",
            "TT;>;",
            "Ljava/lang/Iterable<",
            "TT;>;)I"
        }
    .end annotation

    .line 4285
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/ibm/icu/text/UnicodeSet;->compare(Ljava/util/Iterator;Ljava/util/Iterator;)I

    move-result p0

    return p0
.end method

.method public static compare(Ljava/lang/String;I)I
    .locals 0

    .line 4261
    invoke-static {p0, p1}, Lcom/ibm/icu/lang/CharSequences;->compare(Ljava/lang/CharSequence;I)I

    move-result p0

    return p0
.end method

.method public static compare(Ljava/util/Collection;Ljava/util/Collection;Lcom/ibm/icu/text/UnicodeSet$ComparisonStyle;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/Comparable<",
            "TT;>;>(",
            "Ljava/util/Collection<",
            "TT;>;",
            "Ljava/util/Collection<",
            "TT;>;",
            "Lcom/ibm/icu/text/UnicodeSet$ComparisonStyle;",
            ")I"
        }
    .end annotation

    .line 4319
    sget-object v0, Lcom/ibm/icu/text/UnicodeSet$ComparisonStyle;->LEXICOGRAPHIC:Lcom/ibm/icu/text/UnicodeSet$ComparisonStyle;

    if-eq p2, v0, :cond_3

    .line 4320
    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v0

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v1

    sub-int/2addr v0, v1

    if-eqz v0, :cond_3

    const/4 p0, 0x0

    const/4 p1, 0x1

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 4322
    :goto_0
    sget-object v1, Lcom/ibm/icu/text/UnicodeSet$ComparisonStyle;->SHORTER_FIRST:Lcom/ibm/icu/text/UnicodeSet$ComparisonStyle;

    if-ne p2, v1, :cond_1

    const/4 p0, 0x1

    :cond_1
    if-ne v0, p0, :cond_2

    const/4 p1, -0x1

    :cond_2
    return p1

    .line 4325
    :cond_3
    invoke-static {p0, p1}, Lcom/ibm/icu/text/UnicodeSet;->compare(Ljava/lang/Iterable;Ljava/lang/Iterable;)I

    move-result p0

    return p0
.end method

.method public static compare(Ljava/util/Iterator;Ljava/util/Iterator;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/Comparable<",
            "TT;>;>(",
            "Ljava/util/Iterator<",
            "TT;>;",
            "Ljava/util/Iterator<",
            "TT;>;)I"
        }
    .end annotation

    .line 4299
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_2

    .line 4300
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, -0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0

    .line 4301
    :cond_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_3

    const/4 p0, 0x1

    return p0

    .line 4304
    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Comparable;

    .line 4305
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Comparable;

    .line 4306
    invoke-interface {v0, v1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v0

    if-eqz v0, :cond_0

    return v0
.end method

.method private containsAll(Ljava/lang/String;I)Z
    .locals 4

    .line 1922
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-lt p2, v0, :cond_0

    return v1

    .line 1925
    :cond_0
    invoke-static {p1, p2}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result v0

    .line 1926
    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/UnicodeSet;->contains(I)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v0}, Lcom/ibm/icu/text/UTF16;->getCharCount(I)I

    move-result v0

    add-int/2addr v0, p2

    invoke-direct {p0, p1, v0}, Lcom/ibm/icu/text/UnicodeSet;->containsAll(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 1929
    :cond_1
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v0}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1930
    invoke-virtual {p1, v2, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v2, p2

    invoke-direct {p0, p1, v2}, Lcom/ibm/icu/text/UnicodeSet;->containsAll(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_2

    return v1

    :cond_3
    const/4 p1, 0x0

    return p1
.end method

.method private ensureBufferCapacity(I)V
    .locals 1

    .line 2795
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->buffer:[I

    if-eqz v0, :cond_0

    array-length v0, v0

    if-gt p1, v0, :cond_0

    return-void

    :cond_0
    add-int/lit8 p1, p1, 0x10

    .line 2796
    new-array p1, p1, [I

    iput-object p1, p0, Lcom/ibm/icu/text/UnicodeSet;->buffer:[I

    return-void
.end method

.method private ensureCapacity(I)V
    .locals 3

    .line 2788
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    array-length v1, v0

    if-gt p1, v1, :cond_0

    return-void

    :cond_0
    add-int/lit8 p1, p1, 0x10

    .line 2789
    new-array p1, p1, [I

    .line 2790
    iget v1, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    const/4 v2, 0x0

    invoke-static {v0, v2, p1, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2791
    iput-object p1, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    return-void
.end method

.method private final findCodePoint(I)I
    .locals 4

    .line 1636
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    const/4 v1, 0x0

    aget v2, v0, v1

    if-ge p1, v2, :cond_0

    return v1

    .line 1639
    :cond_0
    iget v2, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    const/4 v3, 0x2

    if-lt v2, v3, :cond_1

    add-int/lit8 v3, v2, -0x2

    aget v0, v0, v3

    if-lt p1, v0, :cond_1

    add-int/lit8 v2, v2, -0x1

    return v2

    .line 1641
    :cond_1
    iget v0, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    add-int/lit8 v0, v0, -0x1

    :goto_0
    add-int v2, v1, v0

    ushr-int/lit8 v2, v2, 0x1

    if-ne v2, v1, :cond_2

    return v0

    .line 1647
    :cond_2
    iget-object v3, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    aget v3, v3, v2

    if-ge p1, v3, :cond_3

    move v0, v2

    goto :goto_0

    :cond_3
    move v1, v2

    goto :goto_0
.end method

.method public static from(Ljava/lang/String;)Lcom/ibm/icu/text/UnicodeSet;
    .locals 1

    .line 1372
    new-instance v0, Lcom/ibm/icu/text/UnicodeSet;

    invoke-direct {v0}, Lcom/ibm/icu/text/UnicodeSet;-><init>()V

    invoke-virtual {v0, p0}, Lcom/ibm/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Lcom/ibm/icu/text/UnicodeSet;

    move-result-object p0

    return-object p0
.end method

.method public static fromAll(Ljava/lang/String;)Lcom/ibm/icu/text/UnicodeSet;
    .locals 1

    .line 1383
    new-instance v0, Lcom/ibm/icu/text/UnicodeSet;

    invoke-direct {v0}, Lcom/ibm/icu/text/UnicodeSet;-><init>()V

    invoke-virtual {v0, p0}, Lcom/ibm/icu/text/UnicodeSet;->addAll(Ljava/lang/CharSequence;)Lcom/ibm/icu/text/UnicodeSet;

    move-result-object p0

    return-object p0
.end method

.method private static declared-synchronized getInclusions(I)Lcom/ibm/icu/text/UnicodeSet;
    .locals 4

    const-class v0, Lcom/ibm/icu/text/UnicodeSet;

    monitor-enter v0

    .line 3097
    :try_start_0
    sget-object v1, Lcom/ibm/icu/text/UnicodeSet;->INCLUSIONS:[Lcom/ibm/icu/text/UnicodeSet;

    if-nez v1, :cond_0

    const/16 v1, 0xc

    new-array v1, v1, [Lcom/ibm/icu/text/UnicodeSet;

    .line 3098
    sput-object v1, Lcom/ibm/icu/text/UnicodeSet;->INCLUSIONS:[Lcom/ibm/icu/text/UnicodeSet;

    .line 3100
    :cond_0
    sget-object v1, Lcom/ibm/icu/text/UnicodeSet;->INCLUSIONS:[Lcom/ibm/icu/text/UnicodeSet;

    aget-object v1, v1, p0

    if-nez v1, :cond_1

    .line 3101
    new-instance v1, Lcom/ibm/icu/text/UnicodeSet;

    invoke-direct {v1}, Lcom/ibm/icu/text/UnicodeSet;-><init>()V

    packed-switch p0, :pswitch_data_0

    .line 3136
    :pswitch_0
    new-instance v1, Ljava/lang/IllegalStateException;

    goto :goto_1

    .line 3127
    :pswitch_1
    invoke-static {}, Lcom/ibm/icu/impl/Norm2AllModes;->getNFCInstance()Lcom/ibm/icu/impl/Norm2AllModes;

    move-result-object v2

    iget-object v2, v2, Lcom/ibm/icu/impl/Norm2AllModes;->impl:Lcom/ibm/icu/impl/Normalizer2Impl;

    invoke-virtual {v2, v1}, Lcom/ibm/icu/impl/Normalizer2Impl;->addCanonIterPropertyStarts(Lcom/ibm/icu/text/UnicodeSet;)V

    goto :goto_0

    .line 3124
    :pswitch_2
    invoke-static {}, Lcom/ibm/icu/impl/Norm2AllModes;->getNFKC_CFInstance()Lcom/ibm/icu/impl/Norm2AllModes;

    move-result-object v2

    iget-object v2, v2, Lcom/ibm/icu/impl/Norm2AllModes;->impl:Lcom/ibm/icu/impl/Normalizer2Impl;

    invoke-virtual {v2, v1}, Lcom/ibm/icu/impl/Normalizer2Impl;->addPropertyStarts(Lcom/ibm/icu/text/UnicodeSet;)V

    goto :goto_0

    .line 3121
    :pswitch_3
    invoke-static {}, Lcom/ibm/icu/impl/Norm2AllModes;->getNFKCInstance()Lcom/ibm/icu/impl/Norm2AllModes;

    move-result-object v2

    iget-object v2, v2, Lcom/ibm/icu/impl/Norm2AllModes;->impl:Lcom/ibm/icu/impl/Normalizer2Impl;

    invoke-virtual {v2, v1}, Lcom/ibm/icu/impl/Normalizer2Impl;->addPropertyStarts(Lcom/ibm/icu/text/UnicodeSet;)V

    goto :goto_0

    .line 3118
    :pswitch_4
    invoke-static {}, Lcom/ibm/icu/impl/Norm2AllModes;->getNFCInstance()Lcom/ibm/icu/impl/Norm2AllModes;

    move-result-object v2

    iget-object v2, v2, Lcom/ibm/icu/impl/Norm2AllModes;->impl:Lcom/ibm/icu/impl/Normalizer2Impl;

    invoke-virtual {v2, v1}, Lcom/ibm/icu/impl/Normalizer2Impl;->addPropertyStarts(Lcom/ibm/icu/text/UnicodeSet;)V

    goto :goto_0

    .line 3114
    :pswitch_5
    invoke-static {}, Lcom/ibm/icu/impl/Norm2AllModes;->getNFCInstance()Lcom/ibm/icu/impl/Norm2AllModes;

    move-result-object v2

    iget-object v2, v2, Lcom/ibm/icu/impl/Norm2AllModes;->impl:Lcom/ibm/icu/impl/Normalizer2Impl;

    invoke-virtual {v2, v1}, Lcom/ibm/icu/impl/Normalizer2Impl;->addPropertyStarts(Lcom/ibm/icu/text/UnicodeSet;)V

    .line 3115
    sget-object v2, Lcom/ibm/icu/impl/UCaseProps;->INSTANCE:Lcom/ibm/icu/impl/UCaseProps;

    invoke-virtual {v2, v1}, Lcom/ibm/icu/impl/UCaseProps;->addPropertyStarts(Lcom/ibm/icu/text/UnicodeSet;)V

    goto :goto_0

    .line 3110
    :pswitch_6
    sget-object v2, Lcom/ibm/icu/impl/UCharacterProperty;->INSTANCE:Lcom/ibm/icu/impl/UCharacterProperty;

    invoke-virtual {v2, v1}, Lcom/ibm/icu/impl/UCharacterProperty;->addPropertyStarts(Lcom/ibm/icu/text/UnicodeSet;)Lcom/ibm/icu/text/UnicodeSet;

    .line 3111
    sget-object v2, Lcom/ibm/icu/impl/UCharacterProperty;->INSTANCE:Lcom/ibm/icu/impl/UCharacterProperty;

    invoke-virtual {v2, v1}, Lcom/ibm/icu/impl/UCharacterProperty;->upropsvec_addPropertyStarts(Lcom/ibm/icu/text/UnicodeSet;)V

    goto :goto_0

    .line 3133
    :pswitch_7
    sget-object v2, Lcom/ibm/icu/impl/UBiDiProps;->INSTANCE:Lcom/ibm/icu/impl/UBiDiProps;

    invoke-virtual {v2, v1}, Lcom/ibm/icu/impl/UBiDiProps;->addPropertyStarts(Lcom/ibm/icu/text/UnicodeSet;)V

    goto :goto_0

    .line 3130
    :pswitch_8
    sget-object v2, Lcom/ibm/icu/impl/UCaseProps;->INSTANCE:Lcom/ibm/icu/impl/UCaseProps;

    invoke-virtual {v2, v1}, Lcom/ibm/icu/impl/UCaseProps;->addPropertyStarts(Lcom/ibm/icu/text/UnicodeSet;)V

    goto :goto_0

    .line 3107
    :pswitch_9
    sget-object v2, Lcom/ibm/icu/impl/UCharacterProperty;->INSTANCE:Lcom/ibm/icu/impl/UCharacterProperty;

    invoke-virtual {v2, v1}, Lcom/ibm/icu/impl/UCharacterProperty;->upropsvec_addPropertyStarts(Lcom/ibm/icu/text/UnicodeSet;)V

    goto :goto_0

    .line 3104
    :pswitch_a
    sget-object v2, Lcom/ibm/icu/impl/UCharacterProperty;->INSTANCE:Lcom/ibm/icu/impl/UCharacterProperty;

    invoke-virtual {v2, v1}, Lcom/ibm/icu/impl/UCharacterProperty;->addPropertyStarts(Lcom/ibm/icu/text/UnicodeSet;)Lcom/ibm/icu/text/UnicodeSet;

    .line 3138
    :goto_0
    sget-object v2, Lcom/ibm/icu/text/UnicodeSet;->INCLUSIONS:[Lcom/ibm/icu/text/UnicodeSet;

    aput-object v1, v2, p0

    goto :goto_2

    .line 3136
    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "UnicodeSet.getInclusions(unknown src "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 3140
    :cond_1
    :goto_2
    sget-object v1, Lcom/ibm/icu/text/UnicodeSet;->INCLUSIONS:[Lcom/ibm/icu/text/UnicodeSet;

    aget-object p0, v1, p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_a
        :pswitch_9
        :pswitch_0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private static getSingleCP(Ljava/lang/CharSequence;)I
    .locals 4

    .line 1286
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_3

    .line 1289
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v2, 0x2

    const/4 v3, -0x1

    if-le v0, v2, :cond_0

    return v3

    .line 1290
    :cond_0
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1

    invoke-interface {p0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p0

    return p0

    .line 1293
    :cond_1
    invoke-static {p0, v2}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/CharSequence;I)I

    move-result p0

    const v0, 0xffff

    if-le p0, v0, :cond_2

    return p0

    :cond_2
    return v3

    .line 1287
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Can\'t use zero-length strings in UnicodeSet"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static getSingleCodePoint(Ljava/lang/CharSequence;)I
    .locals 0

    .line 4370
    invoke-static {p0}, Lcom/ibm/icu/lang/CharSequences;->getSingleCodePoint(Ljava/lang/CharSequence;)I

    move-result p0

    return p0
.end method

.method private static matchRest(Lcom/ibm/icu/text/Replaceable;IILjava/lang/String;)I
    .locals 5

    .line 951
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ge p1, p2, :cond_2

    sub-int/2addr p2, p1

    if-le p2, v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, p2

    :goto_0
    if-ge v2, v0, :cond_6

    add-int p2, p1, v2

    .line 956
    invoke-interface {p0, p2}, Lcom/ibm/icu/text/Replaceable;->charAt(I)C

    move-result p2

    invoke-virtual {p3, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq p2, v3, :cond_1

    return v1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    sub-int p2, p1, p2

    if-le p2, v0, :cond_3

    move p2, v0

    :cond_3
    add-int/lit8 v0, v0, -0x1

    :goto_1
    if-ge v2, p2, :cond_5

    sub-int v3, p1, v2

    .line 963
    invoke-interface {p0, v3}, Lcom/ibm/icu/text/Replaceable;->charAt(I)C

    move-result v3

    sub-int v4, v0, v2

    invoke-virtual {p3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v3, v4, :cond_4

    return v1

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_5
    move v0, p2

    :cond_6
    return v0
.end method

.method private static matchesAt(Ljava/lang/CharSequence;ILjava/lang/CharSequence;)I
    .locals 5

    .line 1016
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 1017
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    add-int/2addr v1, p1

    const/4 v2, -0x1

    if-le v1, v0, :cond_0

    return v2

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 1023
    invoke-interface {p2, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    .line 1024
    invoke-interface {p0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    if-eq v3, v4, :cond_1

    return v2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method private static final max(II)I
    .locals 0

    if-le p0, p1, :cond_0

    goto :goto_0

    :cond_0
    move p0, p1

    :goto_0
    return p0
.end method

.method private static mungeCharName(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 3195
    invoke-static {p0}, Lcom/ibm/icu/impl/PatternProps;->trimWhiteSpace(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 3197
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_4

    .line 3198
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 3199
    invoke-static {v3}, Lcom/ibm/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result v4

    const/16 v5, 0x20

    if-eqz v4, :cond_2

    if-nez v1, :cond_0

    .line 3201
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0, v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 3202
    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v3

    if-ne v3, v5, :cond_1

    goto :goto_2

    :cond_1
    :goto_1
    const/16 v3, 0x20

    :cond_2
    if-eqz v1, :cond_3

    .line 3208
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_3
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    if-nez v1, :cond_5

    goto :goto_3

    .line 3211
    :cond_5
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_3
    return-object p0
.end method

.method private range(II)[I
    .locals 3

    .line 2803
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->rangeList:[I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    const/4 v0, 0x3

    new-array v0, v0, [I

    aput p1, v0, v1

    add-int/2addr p2, v2

    aput p2, v0, v2

    const/4 p1, 0x2

    const/high16 p2, 0x110000

    aput p2, v0, p1

    .line 2804
    iput-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->rangeList:[I

    goto :goto_0

    .line 2806
    :cond_0
    aput p1, v0, v1

    add-int/2addr p2, v2

    .line 2807
    aput p2, v0, v2

    .line 2809
    :goto_0
    iget-object p1, p0, Lcom/ibm/icu/text/UnicodeSet;->rangeList:[I

    return-object p1
.end method

.method public static resemblesPattern(Ljava/lang/String;I)Z
    .locals 2

    add-int/lit8 v0, p1, 0x1

    .line 583
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x5b

    if-eq v0, v1, :cond_1

    :cond_0
    invoke-static {p0, p1}, Lcom/ibm/icu/text/UnicodeSet;->resemblesPropertyPattern(Ljava/lang/String;I)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static resemblesPropertyPattern(Lcom/ibm/icu/impl/RuleCharacterIterator;I)Z
    .locals 5

    and-int/lit8 p1, p1, -0x3

    const/4 v0, 0x0

    .line 3475
    invoke-virtual {p0, v0}, Lcom/ibm/icu/impl/RuleCharacterIterator;->getPos(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 3476
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/RuleCharacterIterator;->next(I)I

    move-result v1

    const/16 v2, 0x5b

    const/4 v3, 0x0

    if-eq v1, v2, :cond_0

    const/16 v4, 0x5c

    if-ne v1, v4, :cond_3

    :cond_0
    and-int/lit8 p1, p1, -0x5

    .line 3478
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/RuleCharacterIterator;->next(I)I

    move-result p1

    const/4 v4, 0x1

    if-ne v1, v2, :cond_1

    const/16 v1, 0x3a

    if-ne p1, v1, :cond_3

    goto :goto_0

    :cond_1
    const/16 v1, 0x4e

    if-eq p1, v1, :cond_2

    const/16 v1, 0x70

    if-eq p1, v1, :cond_2

    const/16 v1, 0x50

    if-ne p1, v1, :cond_3

    :cond_2
    :goto_0
    const/4 v3, 0x1

    .line 3482
    :cond_3
    invoke-virtual {p0, v0}, Lcom/ibm/icu/impl/RuleCharacterIterator;->setPos(Ljava/lang/Object;)V

    return v3
.end method

.method private static resemblesPropertyPattern(Ljava/lang/String;I)Z
    .locals 9

    add-int/lit8 v0, p1, 0x5

    .line 3453
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    if-le v0, v1, :cond_0

    return v2

    :cond_0
    const-string v0, "[:"

    const/4 v1, 0x2

    .line 3458
    invoke-virtual {p0, p1, v0, v2, v1}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v4, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x2

    const-string v6, "\\p"

    move-object v3, p0

    move v5, p1

    invoke-virtual/range {v3 .. v8}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "\\N"

    invoke-virtual {p0, p1, v0, v2, v1}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v2, 0x1

    :cond_2
    return v2
.end method

.method private retain([III)Lcom/ibm/icu/text/UnicodeSet;
    .locals 9

    .line 2968
    iget v0, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    add-int/2addr v0, p2

    invoke-direct {p0, v0}, Lcom/ibm/icu/text/UnicodeSet;->ensureBufferCapacity(I)V

    .line 2970
    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    const/4 v0, 0x0

    aget p2, p2, v0

    .line 2971
    aget v1, p1, v0

    const/4 v2, 0x1

    const/4 v3, 0x1

    const/4 v4, 0x1

    :goto_0
    const/high16 v5, 0x110000

    const/4 v6, 0x2

    if-eqz p3, :cond_c

    if-eq p3, v2, :cond_8

    if-eq p3, v6, :cond_4

    const/4 v7, 0x3

    if-eq p3, v7, :cond_0

    goto :goto_0

    :cond_0
    if-ge p2, v1, :cond_1

    .line 2990
    iget-object v5, p0, Lcom/ibm/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v6, v0, 0x1

    aput p2, v5, v0

    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v0, v3, 0x1

    aget p2, p2, v3

    :goto_1
    xor-int/lit8 p3, p3, 0x1

    move v3, v0

    :goto_2
    move v0, v6

    goto :goto_0

    :cond_1
    if-ge v1, p2, :cond_2

    .line 2992
    iget-object v5, p0, Lcom/ibm/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v6, v0, 0x1

    aput v1, v5, v0

    add-int/lit8 v0, v4, 0x1

    aget v1, p1, v4

    goto :goto_4

    :cond_2
    if-ne p2, v5, :cond_3

    goto/16 :goto_7

    .line 2995
    :cond_3
    iget-object v1, p0, Lcom/ibm/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v5, v0, 0x1

    aput p2, v1, v0

    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v0, v3, 0x1

    aget p2, p2, v3

    xor-int/lit8 p3, p3, 0x1

    add-int/lit8 v1, v4, 0x1

    .line 2996
    aget v3, p1, v4

    goto/16 :goto_8

    :cond_4
    if-ge v1, p2, :cond_5

    add-int/lit8 v1, v4, 0x1

    .line 3012
    aget v4, p1, v4

    :goto_3
    xor-int/lit8 p3, p3, 0x2

    move v8, v4

    move v4, v1

    move v1, v8

    goto :goto_0

    :cond_5
    if-ge p2, v1, :cond_6

    .line 3014
    iget-object v5, p0, Lcom/ibm/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v6, v0, 0x1

    aput p2, v5, v0

    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v0, v3, 0x1

    aget p2, p2, v3

    goto :goto_1

    :cond_6
    if-ne p2, v5, :cond_7

    goto :goto_7

    .line 3017
    :cond_7
    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v1, v3, 0x1

    aget p2, p2, v3

    xor-int/lit8 p3, p3, 0x1

    add-int/lit8 v3, v4, 0x1

    .line 3018
    aget v4, p1, v4

    goto :goto_5

    :cond_8
    if-ge p2, v1, :cond_9

    .line 3001
    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v5, v3, 0x1

    aget p2, p2, v3

    goto :goto_6

    :cond_9
    if-ge v1, p2, :cond_a

    .line 3003
    iget-object v5, p0, Lcom/ibm/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v6, v0, 0x1

    aput v1, v5, v0

    add-int/lit8 v0, v4, 0x1

    aget v1, p1, v4

    :goto_4
    xor-int/lit8 p3, p3, 0x2

    move v4, v0

    goto :goto_2

    :cond_a
    if-ne p2, v5, :cond_b

    goto :goto_7

    .line 3006
    :cond_b
    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v1, v3, 0x1

    aget p2, p2, v3

    xor-int/lit8 p3, p3, 0x1

    add-int/lit8 v3, v4, 0x1

    .line 3007
    aget v4, p1, v4

    :goto_5
    xor-int/2addr p3, v6

    move v8, v3

    move v3, v1

    move v1, v4

    move v4, v8

    goto/16 :goto_0

    :cond_c
    if-ge p2, v1, :cond_d

    .line 2979
    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v5, v3, 0x1

    aget p2, p2, v3

    :goto_6
    xor-int/lit8 p3, p3, 0x1

    move v3, v5

    goto/16 :goto_0

    :cond_d
    if-ge v1, p2, :cond_e

    add-int/lit8 v1, v4, 0x1

    .line 2981
    aget v4, p1, v4

    goto :goto_3

    :cond_e
    if-ne p2, v5, :cond_f

    .line 3023
    :goto_7
    iget-object p1, p0, Lcom/ibm/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 p2, v0, 0x1

    aput v5, p1, v0

    .line 3024
    iput p2, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    .line 3026
    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    .line 3027
    iput-object p1, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    .line 3028
    iput-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->buffer:[I

    const/4 p1, 0x0

    .line 3029
    iput-object p1, p0, Lcom/ibm/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    return-object p0

    .line 2984
    :cond_f
    iget-object v1, p0, Lcom/ibm/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v5, v0, 0x1

    aput p2, v1, v0

    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v0, v3, 0x1

    aget p2, p2, v3

    xor-int/lit8 p3, p3, 0x1

    add-int/lit8 v1, v4, 0x1

    .line 2985
    aget v3, p1, v4

    :goto_8
    xor-int/2addr p3, v6

    move v4, v1

    move v1, v3

    move v3, v0

    move v0, v5

    goto/16 :goto_0
.end method

.method private static syntaxError(Lcom/ibm/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V
    .locals 3

    .line 2726
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " at \""

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/ibm/icu/impl/RuleCharacterIterator;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/ibm/icu/impl/Utility;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x22

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static toArray(Lcom/ibm/icu/text/UnicodeSet;)[Ljava/lang/String;
    .locals 1

    .line 2755
    invoke-virtual {p0}, Lcom/ibm/icu/text/UnicodeSet;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/ibm/icu/text/UnicodeSet;->addAllTo(Ljava/lang/Iterable;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method private xor([III)Lcom/ibm/icu/text/UnicodeSet;
    .locals 6

    .line 2820
    iget v0, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    add-int/2addr v0, p2

    invoke-direct {p0, v0}, Lcom/ibm/icu/text/UnicodeSet;->ensureBufferCapacity(I)V

    .line 2822
    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    const/4 v0, 0x0

    aget p2, p2, v0

    const/4 v1, 0x1

    if-eq p3, v1, :cond_1

    const/4 v2, 0x2

    if-ne p3, v2, :cond_0

    goto :goto_0

    .line 2835
    :cond_0
    aget p3, p1, v0

    goto :goto_1

    .line 2829
    :cond_1
    :goto_0
    aget p3, p1, v0

    if-nez p3, :cond_2

    .line 2831
    aget p3, p1, v1

    :goto_1
    move v0, p3

    const/4 p3, 0x0

    goto :goto_2

    :cond_2
    const/4 p3, 0x0

    const/4 v1, 0x0

    :goto_2
    const/4 v2, 0x1

    :goto_3
    if-ge p2, v0, :cond_3

    .line 2841
    iget-object v3, p0, Lcom/ibm/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v4, p3, 0x1

    aput p2, v3, p3

    .line 2842
    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    add-int/lit8 p3, v2, 0x1

    aget p2, p2, v2

    move v2, p3

    :goto_4
    move p3, v4

    goto :goto_3

    :cond_3
    if-ge v0, p2, :cond_4

    .line 2844
    iget-object v3, p0, Lcom/ibm/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v4, p3, 0x1

    aput v0, v3, p3

    add-int/lit8 v0, v1, 0x1

    .line 2845
    aget p3, p1, v1

    move v1, v0

    move v0, p3

    goto :goto_4

    :cond_4
    const/high16 v0, 0x110000

    if-eq p2, v0, :cond_5

    .line 2848
    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v0, v2, 0x1

    aget p2, p2, v2

    add-int/lit8 v2, v1, 0x1

    .line 2849
    aget v1, p1, v1

    move v5, v2

    move v2, v0

    move v0, v1

    move v1, v5

    goto :goto_3

    .line 2851
    :cond_5
    iget-object p1, p0, Lcom/ibm/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 p2, p3, 0x1

    aput v0, p1, p3

    .line 2852
    iput p2, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    .line 2857
    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    .line 2858
    iput-object p1, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    .line 2859
    iput-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->buffer:[I

    const/4 p1, 0x0

    .line 2860
    iput-object p1, p0, Lcom/ibm/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public _generatePattern(Ljava/lang/StringBuffer;Z)Ljava/lang/StringBuffer;
    .locals 1

    const/4 v0, 0x1

    .line 696
    invoke-virtual {p0, p1, p2, v0}, Lcom/ibm/icu/text/UnicodeSet;->_generatePattern(Ljava/lang/StringBuffer;ZZ)Ljava/lang/StringBuffer;

    move-result-object p1

    return-object p1
.end method

.method public _generatePattern(Ljava/lang/StringBuffer;ZZ)Ljava/lang/StringBuffer;
    .locals 6

    const/16 v0, 0x5b

    .line 708
    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 720
    invoke-virtual {p0}, Lcom/ibm/icu/text/UnicodeSet;->getRangeCount()I

    move-result v0

    const/16 v1, 0x2d

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-le v0, v3, :cond_2

    .line 725
    invoke-virtual {p0, v2}, Lcom/ibm/icu/text/UnicodeSet;->getRangeStart(I)I

    move-result v4

    if-nez v4, :cond_2

    add-int/lit8 v4, v0, -0x1

    invoke-virtual {p0, v4}, Lcom/ibm/icu/text/UnicodeSet;->getRangeEnd(I)I

    move-result v4

    const v5, 0x10ffff

    if-ne v4, v5, :cond_2

    const/16 v2, 0x5e

    .line 730
    invoke-virtual {p1, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    const/4 v2, 0x1

    :goto_0
    if-ge v2, v0, :cond_5

    add-int/lit8 v4, v2, -0x1

    .line 733
    invoke-virtual {p0, v4}, Lcom/ibm/icu/text/UnicodeSet;->getRangeEnd(I)I

    move-result v4

    add-int/2addr v4, v3

    .line 734
    invoke-virtual {p0, v2}, Lcom/ibm/icu/text/UnicodeSet;->getRangeStart(I)I

    move-result v5

    sub-int/2addr v5, v3

    .line 735
    invoke-static {p1, v4, p2}, Lcom/ibm/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/StringBuffer;IZ)V

    if-eq v4, v5, :cond_1

    add-int/lit8 v4, v4, 0x1

    if-eq v4, v5, :cond_0

    .line 738
    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 740
    :cond_0
    invoke-static {p1, v5, p2}, Lcom/ibm/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/StringBuffer;IZ)V

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    if-ge v2, v0, :cond_5

    .line 748
    invoke-virtual {p0, v2}, Lcom/ibm/icu/text/UnicodeSet;->getRangeStart(I)I

    move-result v3

    .line 749
    invoke-virtual {p0, v2}, Lcom/ibm/icu/text/UnicodeSet;->getRangeEnd(I)I

    move-result v4

    .line 750
    invoke-static {p1, v3, p2}, Lcom/ibm/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/StringBuffer;IZ)V

    if-eq v3, v4, :cond_4

    add-int/lit8 v3, v3, 0x1

    if-eq v3, v4, :cond_3

    .line 753
    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 755
    :cond_3
    invoke-static {p1, v4, p2}, Lcom/ibm/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/StringBuffer;IZ)V

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_5
    if-eqz p3, :cond_6

    .line 760
    iget-object p3, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {p3}, Ljava/util/TreeSet;->size()I

    move-result p3

    if-lez p3, :cond_6

    .line 761
    iget-object p3, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {p3}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_2
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/16 v1, 0x7b

    .line 762
    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 763
    invoke-static {p1, v0, p2}, Lcom/ibm/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/StringBuffer;Ljava/lang/String;Z)V

    const/16 v0, 0x7d

    .line 764
    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_2

    :cond_6
    const/16 p2, 0x5d

    .line 767
    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    return-object p1
.end method

.method public final add(I)Lcom/ibm/icu/text/UnicodeSet;
    .locals 0

    .line 1166
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;->checkFrozen()V

    .line 1167
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/UnicodeSet;->add_unchecked(I)Lcom/ibm/icu/text/UnicodeSet;

    move-result-object p1

    return-object p1
.end method

.method public add(II)Lcom/ibm/icu/text/UnicodeSet;
    .locals 0

    .line 1108
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;->checkFrozen()V

    .line 1109
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/UnicodeSet;->add_unchecked(II)Lcom/ibm/icu/text/UnicodeSet;

    move-result-object p1

    return-object p1
.end method

.method public final add(Ljava/lang/CharSequence;)Lcom/ibm/icu/text/UnicodeSet;
    .locals 1

    .line 1269
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;->checkFrozen()V

    .line 1270
    invoke-static {p1}, Lcom/ibm/icu/text/UnicodeSet;->getSingleCP(Ljava/lang/CharSequence;)I

    move-result v0

    if-gez v0, :cond_0

    .line 1272
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    .line 1273
    iput-object p1, p0, Lcom/ibm/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    goto :goto_0

    .line 1275
    :cond_0
    invoke-direct {p0, v0, v0}, Lcom/ibm/icu/text/UnicodeSet;->add_unchecked(II)Lcom/ibm/icu/text/UnicodeSet;

    :goto_0
    return-object p0
.end method

.method public add(Ljava/util/Collection;)Lcom/ibm/icu/text/UnicodeSet;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)",
            "Lcom/ibm/icu/text/UnicodeSet;"
        }
    .end annotation

    .line 2765
    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/UnicodeSet;->addAll(Ljava/util/Collection;)Lcom/ibm/icu/text/UnicodeSet;

    move-result-object p1

    return-object p1
.end method

.method public addAll(II)Lcom/ibm/icu/text/UnicodeSet;
    .locals 0

    .line 1120
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;->checkFrozen()V

    .line 1121
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/UnicodeSet;->add_unchecked(II)Lcom/ibm/icu/text/UnicodeSet;

    move-result-object p1

    return-object p1
.end method

.method public addAll(Lcom/ibm/icu/text/UnicodeSet;)Lcom/ibm/icu/text/UnicodeSet;
    .locals 3

    .line 2117
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;->checkFrozen()V

    .line 2118
    iget-object v0, p1, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    iget v1, p1, Lcom/ibm/icu/text/UnicodeSet;->len:I

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/ibm/icu/text/UnicodeSet;->add([III)Lcom/ibm/icu/text/UnicodeSet;

    .line 2119
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    iget-object p1, p1, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v0, p1}, Ljava/util/TreeSet;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public final addAll(Ljava/lang/CharSequence;)Lcom/ibm/icu/text/UnicodeSet;
    .locals 2

    .line 1308
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;->checkFrozen()V

    const/4 v0, 0x0

    .line 1310
    :goto_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 1311
    invoke-static {p1, v0}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/CharSequence;I)I

    move-result v1

    .line 1312
    invoke-direct {p0, v1, v1}, Lcom/ibm/icu/text/UnicodeSet;->add_unchecked(II)Lcom/ibm/icu/text/UnicodeSet;

    .line 1310
    invoke-static {v1}, Lcom/ibm/icu/text/UTF16;->getCharCount(I)I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public addAll(Ljava/util/Collection;)Lcom/ibm/icu/text/UnicodeSet;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)",
            "Lcom/ibm/icu/text/UnicodeSet;"
        }
    .end annotation

    .line 2776
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;->checkFrozen()V

    .line 2777
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 2778
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Lcom/ibm/icu/text/UnicodeSet;

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public varargs addAll([Ljava/lang/String;)Lcom/ibm/icu/text/UnicodeSet;
    .locals 3

    .line 4147
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;->checkFrozen()V

    .line 4148
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 4149
    invoke-virtual {p0, v2}, Lcom/ibm/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Lcom/ibm/icu/text/UnicodeSet;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public addAllTo(Ljava/util/Collection;)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;>(TT;)TT;"
        }
    .end annotation

    .line 2737
    invoke-static {p0, p1}, Lcom/ibm/icu/text/UnicodeSet;->addAllTo(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object p1

    return-object p1
.end method

.method public addAllTo([Ljava/lang/String;)[Ljava/lang/String;
    .locals 0

    .line 2747
    invoke-static {p0, p1}, Lcom/ibm/icu/text/UnicodeSet;->addAllTo(Ljava/lang/Iterable;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    return-object p1
.end method

.method public addBridges(Lcom/ibm/icu/text/UnicodeSet;)Lcom/ibm/icu/text/UnicodeSet;
    .locals 3

    .line 4383
    new-instance v0, Lcom/ibm/icu/text/UnicodeSet;

    invoke-direct {v0, p0}, Lcom/ibm/icu/text/UnicodeSet;-><init>(Lcom/ibm/icu/text/UnicodeSet;)V

    invoke-virtual {v0}, Lcom/ibm/icu/text/UnicodeSet;->complement()Lcom/ibm/icu/text/UnicodeSet;

    move-result-object v0

    .line 4384
    new-instance v1, Lcom/ibm/icu/text/UnicodeSetIterator;

    invoke-direct {v1, v0}, Lcom/ibm/icu/text/UnicodeSetIterator;-><init>(Lcom/ibm/icu/text/UnicodeSet;)V

    :cond_0
    :goto_0
    invoke-virtual {v1}, Lcom/ibm/icu/text/UnicodeSetIterator;->nextRange()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 4385
    iget v0, v1, Lcom/ibm/icu/text/UnicodeSetIterator;->codepoint:I

    if-eqz v0, :cond_0

    iget v0, v1, Lcom/ibm/icu/text/UnicodeSetIterator;->codepoint:I

    sget v2, Lcom/ibm/icu/text/UnicodeSetIterator;->IS_STRING:I

    if-eq v0, v2, :cond_0

    iget v0, v1, Lcom/ibm/icu/text/UnicodeSetIterator;->codepointEnd:I

    const v2, 0x10ffff

    if-eq v0, v2, :cond_0

    iget v0, v1, Lcom/ibm/icu/text/UnicodeSetIterator;->codepoint:I

    iget v2, v1, Lcom/ibm/icu/text/UnicodeSetIterator;->codepointEnd:I

    invoke-virtual {p1, v0, v2}, Lcom/ibm/icu/text/UnicodeSet;->contains(II)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4386
    iget v0, v1, Lcom/ibm/icu/text/UnicodeSetIterator;->codepoint:I

    iget v2, v1, Lcom/ibm/icu/text/UnicodeSetIterator;->codepointEnd:I

    invoke-virtual {p0, v0, v2}, Lcom/ibm/icu/text/UnicodeSet;->add(II)Lcom/ibm/icu/text/UnicodeSet;

    goto :goto_0

    :cond_1
    return-object p0
.end method

.method public addMatchSetTo(Lcom/ibm/icu/text/UnicodeSet;)V
    .locals 0

    .line 1038
    invoke-virtual {p1, p0}, Lcom/ibm/icu/text/UnicodeSet;->addAll(Lcom/ibm/icu/text/UnicodeSet;)Lcom/ibm/icu/text/UnicodeSet;

    return-void
.end method

.method public applyIntPropertyValue(II)Lcom/ibm/icu/text/UnicodeSet;
    .locals 1

    .line 3242
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;->checkFrozen()V

    const/16 v0, 0x2000

    if-ne p1, v0, :cond_0

    .line 3244
    new-instance p1, Lcom/ibm/icu/text/UnicodeSet$GeneralCategoryMaskFilter;

    invoke-direct {p1, p2}, Lcom/ibm/icu/text/UnicodeSet$GeneralCategoryMaskFilter;-><init>(I)V

    const/4 p2, 0x1

    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/UnicodeSet;->applyFilter(Lcom/ibm/icu/text/UnicodeSet$Filter;I)Lcom/ibm/icu/text/UnicodeSet;

    goto :goto_0

    :cond_0
    const/16 v0, 0x7000

    if-ne p1, v0, :cond_1

    .line 3246
    new-instance p1, Lcom/ibm/icu/text/UnicodeSet$ScriptExtensionsFilter;

    invoke-direct {p1, p2}, Lcom/ibm/icu/text/UnicodeSet$ScriptExtensionsFilter;-><init>(I)V

    const/4 p2, 0x2

    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/UnicodeSet;->applyFilter(Lcom/ibm/icu/text/UnicodeSet$Filter;I)Lcom/ibm/icu/text/UnicodeSet;

    goto :goto_0

    .line 3248
    :cond_1
    new-instance v0, Lcom/ibm/icu/text/UnicodeSet$IntPropertyFilter;

    invoke-direct {v0, p1, p2}, Lcom/ibm/icu/text/UnicodeSet$IntPropertyFilter;-><init>(II)V

    sget-object p2, Lcom/ibm/icu/impl/UCharacterProperty;->INSTANCE:Lcom/ibm/icu/impl/UCharacterProperty;

    invoke-virtual {p2, p1}, Lcom/ibm/icu/impl/UCharacterProperty;->getSource(I)I

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/ibm/icu/text/UnicodeSet;->applyFilter(Lcom/ibm/icu/text/UnicodeSet$Filter;I)Lcom/ibm/icu/text/UnicodeSet;

    :goto_0
    return-object p0
.end method

.method public final applyPattern(Ljava/lang/String;)Lcom/ibm/icu/text/UnicodeSet;
    .locals 2

    .line 542
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;->checkFrozen()V

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 543
    invoke-virtual {p0, p1, v0, v0, v1}, Lcom/ibm/icu/text/UnicodeSet;->applyPattern(Ljava/lang/String;Ljava/text/ParsePosition;Lcom/ibm/icu/text/SymbolTable;I)Lcom/ibm/icu/text/UnicodeSet;

    move-result-object p1

    return-object p1
.end method

.method public applyPattern(Ljava/lang/String;I)Lcom/ibm/icu/text/UnicodeSet;
    .locals 1

    .line 573
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;->checkFrozen()V

    const/4 v0, 0x0

    .line 574
    invoke-virtual {p0, p1, v0, v0, p2}, Lcom/ibm/icu/text/UnicodeSet;->applyPattern(Ljava/lang/String;Ljava/text/ParsePosition;Lcom/ibm/icu/text/SymbolTable;I)Lcom/ibm/icu/text/UnicodeSet;

    move-result-object p1

    return-object p1
.end method

.method public applyPattern(Ljava/lang/String;Ljava/text/ParsePosition;Lcom/ibm/icu/text/SymbolTable;I)Lcom/ibm/icu/text/UnicodeSet;
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_1

    .line 2327
    new-instance p2, Ljava/text/ParsePosition;

    invoke-direct {p2, v1}, Ljava/text/ParsePosition;-><init>(I)V

    .line 2330
    :cond_1
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    .line 2331
    new-instance v3, Lcom/ibm/icu/impl/RuleCharacterIterator;

    invoke-direct {v3, p1, p3, p2}, Lcom/ibm/icu/impl/RuleCharacterIterator;-><init>(Ljava/lang/String;Lcom/ibm/icu/text/SymbolTable;Ljava/text/ParsePosition;)V

    .line 2333
    invoke-virtual {p0, v3, p3, v1, p4}, Lcom/ibm/icu/text/UnicodeSet;->applyPattern(Lcom/ibm/icu/impl/RuleCharacterIterator;Lcom/ibm/icu/text/SymbolTable;Ljava/lang/StringBuffer;I)V

    .line 2334
    invoke-virtual {v3}, Lcom/ibm/icu/impl/RuleCharacterIterator;->inVariable()Z

    move-result p3

    if-eqz p3, :cond_2

    const-string p3, "Extra chars in variable value"

    .line 2335
    invoke-static {v3, p3}, Lcom/ibm/icu/text/UnicodeSet;->syntaxError(Lcom/ibm/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    .line 2337
    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/ibm/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    if-eqz v2, :cond_5

    .line 2339
    invoke-virtual {p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result p2

    and-int/lit8 p3, p4, 0x1

    if-eqz p3, :cond_3

    .line 2343
    invoke-static {p1, p2}, Lcom/ibm/icu/impl/PatternProps;->skipWhiteSpace(Ljava/lang/CharSequence;I)I

    move-result p2

    .line 2346
    :cond_3
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p3

    if-ne p2, p3, :cond_4

    goto :goto_1

    .line 2347
    :cond_4
    new-instance p3, Ljava/lang/IllegalArgumentException;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Parse of \""

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\" failed at "

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p3

    :cond_5
    :goto_1
    return-object p0
.end method

.method public applyPattern(Ljava/lang/String;Z)Lcom/ibm/icu/text/UnicodeSet;
    .locals 1

    .line 557
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;->checkFrozen()V

    const/4 v0, 0x0

    .line 558
    invoke-virtual {p0, p1, v0, v0, p2}, Lcom/ibm/icu/text/UnicodeSet;->applyPattern(Ljava/lang/String;Ljava/text/ParsePosition;Lcom/ibm/icu/text/SymbolTable;I)Lcom/ibm/icu/text/UnicodeSet;

    move-result-object p1

    return-object p1
.end method

.method applyPattern(Lcom/ibm/icu/impl/RuleCharacterIterator;Lcom/ibm/icu/text/SymbolTable;Ljava/lang/StringBuffer;I)V
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    and-int/lit8 v5, v4, 0x1

    if-eqz v5, :cond_0

    const/4 v5, 0x7

    goto :goto_0

    :cond_0
    const/4 v5, 0x3

    .line 2381
    :goto_0
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    .line 2393
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/UnicodeSet;->clear()Lcom/ibm/icu/text/UnicodeSet;

    const/4 v9, 0x2

    const/4 v10, 0x1

    const/4 v8, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    :goto_1
    if-eq v12, v9, :cond_34

    .line 2395
    invoke-virtual/range {p1 .. p1}, Lcom/ibm/icu/impl/RuleCharacterIterator;->atEnd()Z

    move-result v20

    if-nez v20, :cond_34

    .line 2415
    invoke-static {v1, v5}, Lcom/ibm/icu/text/UnicodeSet;->resemblesPropertyPattern(Lcom/ibm/icu/impl/RuleCharacterIterator;I)Z

    move-result v20

    const/16 v6, 0x5e

    if-eqz v20, :cond_1

    const/4 v6, 0x2

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/16 v21, 0x0

    goto :goto_4

    .line 2429
    :cond_1
    invoke-virtual {v1, v13}, Lcom/ibm/icu/impl/RuleCharacterIterator;->getPos(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    .line 2430
    invoke-virtual {v1, v5}, Lcom/ibm/icu/impl/RuleCharacterIterator;->next(I)I

    move-result v11

    .line 2431
    invoke-virtual/range {p1 .. p1}, Lcom/ibm/icu/impl/RuleCharacterIterator;->isEscaped()Z

    move-result v21

    const/16 v9, 0x5b

    if-ne v11, v9, :cond_5

    if-nez v21, :cond_5

    if-ne v12, v10, :cond_2

    .line 2435
    invoke-virtual {v1, v13}, Lcom/ibm/icu/impl/RuleCharacterIterator;->setPos(Ljava/lang/Object;)V

    const/4 v6, 0x1

    goto :goto_3

    .line 2440
    :cond_2
    invoke-virtual {v7, v9}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 2441
    invoke-virtual {v1, v13}, Lcom/ibm/icu/impl/RuleCharacterIterator;->getPos(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    .line 2442
    invoke-virtual {v1, v5}, Lcom/ibm/icu/impl/RuleCharacterIterator;->next(I)I

    move-result v11

    .line 2443
    invoke-virtual/range {p1 .. p1}, Lcom/ibm/icu/impl/RuleCharacterIterator;->isEscaped()Z

    move-result v12

    if-ne v11, v6, :cond_3

    if-nez v12, :cond_3

    .line 2446
    invoke-virtual {v7, v6}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 2447
    invoke-virtual {v1, v9}, Lcom/ibm/icu/impl/RuleCharacterIterator;->getPos(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    .line 2448
    invoke-virtual {v1, v5}, Lcom/ibm/icu/impl/RuleCharacterIterator;->next(I)I

    move-result v11

    .line 2449
    invoke-virtual/range {p1 .. p1}, Lcom/ibm/icu/impl/RuleCharacterIterator;->isEscaped()Z

    move-object v13, v9

    const/16 v9, 0x2d

    const/16 v19, 0x1

    goto :goto_2

    :cond_3
    move-object v13, v9

    const/16 v9, 0x2d

    :goto_2
    if-ne v11, v9, :cond_4

    const/4 v6, 0x0

    const/4 v9, 0x0

    const/4 v12, 0x1

    const/16 v21, 0x1

    goto :goto_4

    .line 2457
    :cond_4
    invoke-virtual {v1, v13}, Lcom/ibm/icu/impl/RuleCharacterIterator;->setPos(Ljava/lang/Object;)V

    const/4 v9, 0x2

    const/4 v12, 0x1

    goto :goto_1

    :cond_5
    if-eqz v2, :cond_6

    .line 2462
    invoke-interface {v2, v11}, Lcom/ibm/icu/text/SymbolTable;->lookupMatcher(I)Lcom/ibm/icu/text/UnicodeMatcher;

    move-result-object v9

    if-eqz v9, :cond_6

    .line 2465
    :try_start_0
    check-cast v9, Lcom/ibm/icu/text/UnicodeSet;
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v6, 0x3

    goto :goto_4

    :catch_0
    const-string v9, "Syntax error"

    .line 2468
    invoke-static {v1, v9}, Lcom/ibm/icu/text/UnicodeSet;->syntaxError(Lcom/ibm/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    :cond_6
    const/4 v6, 0x0

    :goto_3
    const/4 v9, 0x0

    :goto_4
    const/16 v3, 0x26

    if-eqz v6, :cond_14

    if-ne v14, v10, :cond_8

    if-eqz v8, :cond_7

    const-string v8, "Char expected after operator"

    .line 2482
    invoke-static {v1, v8}, Lcom/ibm/icu/text/UnicodeSet;->syntaxError(Lcom/ibm/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    .line 2484
    :cond_7
    invoke-direct {v0, v15, v15}, Lcom/ibm/icu/text/UnicodeSet;->add_unchecked(II)Lcom/ibm/icu/text/UnicodeSet;

    const/4 v8, 0x0

    .line 2485
    invoke-static {v7, v15, v8}, Lcom/ibm/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/StringBuffer;IZ)V

    const/4 v8, 0x0

    :cond_8
    const/16 v11, 0x2d

    if-eq v8, v11, :cond_9

    if-ne v8, v3, :cond_a

    .line 2490
    :cond_9
    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :cond_a
    if-nez v9, :cond_c

    if-nez v16, :cond_b

    .line 2494
    new-instance v16, Lcom/ibm/icu/text/UnicodeSet;

    invoke-direct/range {v16 .. v16}, Lcom/ibm/icu/text/UnicodeSet;-><init>()V

    :cond_b
    move-object/from16 v9, v16

    :cond_c
    if-eq v6, v10, :cond_f

    const/4 v11, 0x2

    if-eq v6, v11, :cond_e

    const/4 v11, 0x3

    if-eq v6, v11, :cond_d

    goto :goto_5

    :cond_d
    const/4 v6, 0x0

    .line 2506
    invoke-direct {v9, v7, v6}, Lcom/ibm/icu/text/UnicodeSet;->_toPattern(Ljava/lang/StringBuffer;Z)Ljava/lang/StringBuffer;

    goto :goto_5

    :cond_e
    const/4 v11, 0x3

    .line 2502
    invoke-virtual {v1, v5}, Lcom/ibm/icu/impl/RuleCharacterIterator;->skipIgnored(I)V

    .line 2503
    invoke-direct {v9, v1, v7, v2}, Lcom/ibm/icu/text/UnicodeSet;->applyPropertyPattern(Lcom/ibm/icu/impl/RuleCharacterIterator;Ljava/lang/StringBuffer;Lcom/ibm/icu/text/SymbolTable;)V

    goto :goto_5

    :cond_f
    const/4 v11, 0x3

    .line 2499
    invoke-virtual {v9, v1, v2, v7, v4}, Lcom/ibm/icu/text/UnicodeSet;->applyPattern(Lcom/ibm/icu/impl/RuleCharacterIterator;Lcom/ibm/icu/text/SymbolTable;Ljava/lang/StringBuffer;I)V

    :goto_5
    if-nez v12, :cond_10

    .line 2514
    invoke-virtual {v0, v9}, Lcom/ibm/icu/text/UnicodeSet;->set(Lcom/ibm/icu/text/UnicodeSet;)Lcom/ibm/icu/text/UnicodeSet;

    const/4 v2, 0x2

    const/4 v12, 0x2

    const/16 v18, 0x1

    goto/16 :goto_12

    :cond_10
    if-eqz v8, :cond_13

    if-eq v8, v3, :cond_12

    const/16 v3, 0x2d

    if-eq v8, v3, :cond_11

    goto :goto_6

    .line 2521
    :cond_11
    invoke-virtual {v0, v9}, Lcom/ibm/icu/text/UnicodeSet;->removeAll(Lcom/ibm/icu/text/UnicodeSet;)Lcom/ibm/icu/text/UnicodeSet;

    goto :goto_6

    .line 2524
    :cond_12
    invoke-virtual {v0, v9}, Lcom/ibm/icu/text/UnicodeSet;->retainAll(Lcom/ibm/icu/text/UnicodeSet;)Lcom/ibm/icu/text/UnicodeSet;

    goto :goto_6

    .line 2527
    :cond_13
    invoke-virtual {v0, v9}, Lcom/ibm/icu/text/UnicodeSet;->addAll(Lcom/ibm/icu/text/UnicodeSet;)Lcom/ibm/icu/text/UnicodeSet;

    :goto_6
    move-object/from16 v3, p3

    const/4 v8, 0x0

    const/4 v9, 0x2

    const/4 v14, 0x2

    :goto_7
    const/16 v18, 0x1

    goto/16 :goto_1

    :cond_14
    const/4 v6, 0x3

    if-nez v12, :cond_15

    const-string v9, "Missing \'[\'"

    .line 2538
    invoke-static {v1, v9}, Lcom/ibm/icu/text/UnicodeSet;->syntaxError(Lcom/ibm/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    :cond_15
    const/16 v9, 0x24

    if-nez v21, :cond_2e

    const/16 v6, 0x5d

    if-eq v11, v9, :cond_29

    if-eq v11, v3, :cond_27

    const/16 v9, 0x2d

    if-eq v11, v9, :cond_23

    const/16 v9, 0x7b

    if-eq v11, v9, :cond_1b

    if-eq v11, v6, :cond_17

    const/16 v9, 0x5e

    if-eq v11, v9, :cond_16

    goto/16 :goto_f

    :cond_16
    const-string v3, "\'^\' not after \'[\'"

    .line 2589
    invoke-static {v1, v3}, Lcom/ibm/icu/text/UnicodeSet;->syntaxError(Lcom/ibm/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    goto/16 :goto_f

    :cond_17
    if-ne v14, v10, :cond_18

    .line 2549
    invoke-direct {v0, v15, v15}, Lcom/ibm/icu/text/UnicodeSet;->add_unchecked(II)Lcom/ibm/icu/text/UnicodeSet;

    const/4 v9, 0x0

    .line 2550
    invoke-static {v7, v15, v9}, Lcom/ibm/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/StringBuffer;IZ)V

    :cond_18
    const/16 v9, 0x2d

    if-ne v8, v9, :cond_19

    .line 2554
    invoke-direct {v0, v8, v8}, Lcom/ibm/icu/text/UnicodeSet;->add_unchecked(II)Lcom/ibm/icu/text/UnicodeSet;

    .line 2555
    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_8

    :cond_19
    if-ne v8, v3, :cond_1a

    const-string v3, "Trailing \'&\'"

    .line 2557
    invoke-static {v1, v3}, Lcom/ibm/icu/text/UnicodeSet;->syntaxError(Lcom/ibm/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    .line 2559
    :cond_1a
    :goto_8
    invoke-virtual {v7, v6}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :goto_9
    move-object/from16 v3, p3

    const/4 v9, 0x2

    const/4 v12, 0x2

    goto/16 :goto_1

    :cond_1b
    if-eqz v8, :cond_1c

    const-string v3, "Missing operand after operator"

    .line 2593
    invoke-static {v1, v3}, Lcom/ibm/icu/text/UnicodeSet;->syntaxError(Lcom/ibm/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    :cond_1c
    if-ne v14, v10, :cond_1d

    .line 2596
    invoke-direct {v0, v15, v15}, Lcom/ibm/icu/text/UnicodeSet;->add_unchecked(II)Lcom/ibm/icu/text/UnicodeSet;

    const/4 v3, 0x0

    .line 2597
    invoke-static {v7, v15, v3}, Lcom/ibm/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/StringBuffer;IZ)V

    goto :goto_a

    :cond_1d
    const/4 v3, 0x0

    :goto_a
    move-object/from16 v6, v17

    if-nez v6, :cond_1e

    .line 2601
    new-instance v6, Ljava/lang/StringBuffer;

    invoke-direct {v6}, Ljava/lang/StringBuffer;-><init>()V

    goto :goto_b

    .line 2603
    :cond_1e
    invoke-virtual {v6, v3}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 2606
    :goto_b
    invoke-virtual/range {p1 .. p1}, Lcom/ibm/icu/impl/RuleCharacterIterator;->atEnd()Z

    move-result v3

    const/16 v11, 0x7d

    if-nez v3, :cond_20

    .line 2607
    invoke-virtual {v1, v5}, Lcom/ibm/icu/impl/RuleCharacterIterator;->next(I)I

    move-result v3

    .line 2608
    invoke-virtual/range {p1 .. p1}, Lcom/ibm/icu/impl/RuleCharacterIterator;->isEscaped()Z

    move-result v14

    if-ne v3, v11, :cond_1f

    if-nez v14, :cond_1f

    const/4 v3, 0x1

    goto :goto_c

    .line 2613
    :cond_1f
    invoke-static {v6, v3}, Lcom/ibm/icu/text/UTF16;->append(Ljava/lang/StringBuffer;I)Ljava/lang/StringBuffer;

    goto :goto_b

    :cond_20
    const/4 v3, 0x0

    .line 2615
    :goto_c
    invoke-virtual {v6}, Ljava/lang/StringBuffer;->length()I

    move-result v14

    if-lt v14, v10, :cond_21

    if-nez v3, :cond_22

    :cond_21
    const-string v3, "Invalid multicharacter string"

    .line 2616
    invoke-static {v1, v3}, Lcom/ibm/icu/text/UnicodeSet;->syntaxError(Lcom/ibm/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    .line 2621
    :cond_22
    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/ibm/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Lcom/ibm/icu/text/UnicodeSet;

    .line 2622
    invoke-virtual {v7, v9}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 2623
    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v9, 0x0

    invoke-static {v7, v3, v9}, Lcom/ibm/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/StringBuffer;Ljava/lang/String;Z)V

    .line 2624
    invoke-virtual {v7, v11}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    move-object/from16 v3, p3

    move-object/from16 v17, v6

    const/4 v9, 0x2

    const/4 v14, 0x0

    goto/16 :goto_1

    :cond_23
    if-nez v8, :cond_26

    if-eqz v14, :cond_24

    goto :goto_d

    .line 2569
    :cond_24
    invoke-direct {v0, v11, v11}, Lcom/ibm/icu/text/UnicodeSet;->add_unchecked(II)Lcom/ibm/icu/text/UnicodeSet;

    .line 2570
    invoke-virtual {v1, v5}, Lcom/ibm/icu/impl/RuleCharacterIterator;->next(I)I

    move-result v3

    .line 2571
    invoke-virtual/range {p1 .. p1}, Lcom/ibm/icu/impl/RuleCharacterIterator;->isEscaped()Z

    move-result v9

    if-ne v3, v6, :cond_25

    if-nez v9, :cond_25

    const-string v3, "-]"

    .line 2573
    invoke-virtual {v7, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto/16 :goto_9

    :cond_25
    move v11, v3

    :cond_26
    const-string v3, "\'-\' not after char or set"

    .line 2579
    invoke-static {v1, v3}, Lcom/ibm/icu/text/UnicodeSet;->syntaxError(Lcom/ibm/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    goto :goto_f

    :cond_27
    const/4 v3, 0x2

    if-ne v14, v3, :cond_28

    if-nez v8, :cond_28

    :goto_d
    int-to-char v8, v11

    goto/16 :goto_11

    :cond_28
    const-string v3, "\'&\' not after set"

    .line 2586
    invoke-static {v1, v3}, Lcom/ibm/icu/text/UnicodeSet;->syntaxError(Lcom/ibm/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    goto :goto_f

    .line 2633
    :cond_29
    invoke-virtual {v1, v13}, Lcom/ibm/icu/impl/RuleCharacterIterator;->getPos(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    .line 2634
    invoke-virtual {v1, v5}, Lcom/ibm/icu/impl/RuleCharacterIterator;->next(I)I

    move-result v11

    .line 2635
    invoke-virtual/range {p1 .. p1}, Lcom/ibm/icu/impl/RuleCharacterIterator;->isEscaped()Z

    move-result v3

    if-ne v11, v6, :cond_2a

    if-nez v3, :cond_2a

    const/4 v3, 0x1

    goto :goto_e

    :cond_2a
    const/4 v3, 0x0

    :goto_e
    if-nez v2, :cond_2b

    if-nez v3, :cond_2b

    .line 2639
    invoke-virtual {v1, v13}, Lcom/ibm/icu/impl/RuleCharacterIterator;->setPos(Ljava/lang/Object;)V

    const/16 v11, 0x24

    goto :goto_f

    :cond_2b
    if-eqz v3, :cond_2d

    if-nez v8, :cond_2d

    if-ne v14, v10, :cond_2c

    .line 2644
    invoke-direct {v0, v15, v15}, Lcom/ibm/icu/text/UnicodeSet;->add_unchecked(II)Lcom/ibm/icu/text/UnicodeSet;

    const/4 v3, 0x0

    .line 2645
    invoke-static {v7, v15, v3}, Lcom/ibm/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/StringBuffer;IZ)V

    :cond_2c
    const v3, 0xffff

    .line 2647
    invoke-direct {v0, v3}, Lcom/ibm/icu/text/UnicodeSet;->add_unchecked(I)Lcom/ibm/icu/text/UnicodeSet;

    .line 2649
    invoke-virtual {v7, v9}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    move-object/from16 v3, p3

    const/4 v9, 0x2

    const/4 v12, 0x2

    goto/16 :goto_7

    :cond_2d
    const-string v3, "Unquoted \'$\'"

    .line 2653
    invoke-static {v1, v3}, Lcom/ibm/icu/text/UnicodeSet;->syntaxError(Lcom/ibm/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    :cond_2e
    :goto_f
    if-eqz v14, :cond_33

    if-eq v14, v10, :cond_30

    const/4 v3, 0x2

    if-eq v14, v3, :cond_2f

    goto :goto_11

    :cond_2f
    if-eqz v8, :cond_33

    const-string v3, "Set expected after operator"

    .line 2689
    invoke-static {v1, v3}, Lcom/ibm/icu/text/UnicodeSet;->syntaxError(Lcom/ibm/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    goto :goto_10

    :cond_30
    const/16 v3, 0x2d

    if-ne v8, v3, :cond_32

    if-lt v15, v11, :cond_31

    const-string v3, "Invalid range"

    .line 2674
    invoke-static {v1, v3}, Lcom/ibm/icu/text/UnicodeSet;->syntaxError(Lcom/ibm/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    .line 2676
    :cond_31
    invoke-direct {v0, v15, v11}, Lcom/ibm/icu/text/UnicodeSet;->add_unchecked(II)Lcom/ibm/icu/text/UnicodeSet;

    const/4 v3, 0x0

    .line 2677
    invoke-static {v7, v15, v3}, Lcom/ibm/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/StringBuffer;IZ)V

    .line 2678
    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 2679
    invoke-static {v7, v11, v3}, Lcom/ibm/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/StringBuffer;IZ)V

    const/4 v8, 0x0

    const/4 v14, 0x0

    goto :goto_11

    :cond_32
    const/4 v3, 0x0

    .line 2682
    invoke-direct {v0, v15, v15}, Lcom/ibm/icu/text/UnicodeSet;->add_unchecked(II)Lcom/ibm/icu/text/UnicodeSet;

    .line 2683
    invoke-static {v7, v15, v3}, Lcom/ibm/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/StringBuffer;IZ)V

    move v15, v11

    goto :goto_11

    :cond_33
    :goto_10
    move v15, v11

    const/4 v14, 0x1

    :goto_11
    move-object/from16 v3, p3

    const/4 v9, 0x2

    goto/16 :goto_1

    :cond_34
    const/4 v2, 0x2

    :goto_12
    if-eq v12, v2, :cond_35

    const-string v3, "Missing \']\'"

    .line 2698
    invoke-static {v1, v3}, Lcom/ibm/icu/text/UnicodeSet;->syntaxError(Lcom/ibm/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    .line 2701
    :cond_35
    invoke-virtual {v1, v5}, Lcom/ibm/icu/impl/RuleCharacterIterator;->skipIgnored(I)V

    and-int/lit8 v1, v4, 0x2

    if-eqz v1, :cond_36

    .line 2710
    invoke-virtual {v0, v2}, Lcom/ibm/icu/text/UnicodeSet;->closeOver(I)Lcom/ibm/icu/text/UnicodeSet;

    :cond_36
    if-eqz v19, :cond_37

    .line 2713
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/UnicodeSet;->complement()Lcom/ibm/icu/text/UnicodeSet;

    :cond_37
    if-eqz v18, :cond_38

    .line 2719
    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v2, p3

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_13

    :cond_38
    move-object/from16 v2, p3

    const/4 v1, 0x0

    .line 2721
    invoke-virtual {v0, v2, v1, v10}, Lcom/ibm/icu/text/UnicodeSet;->_generatePattern(Ljava/lang/StringBuffer;ZZ)Ljava/lang/StringBuffer;

    :goto_13
    return-void
.end method

.method public applyPropertyAlias(Ljava/lang/String;Ljava/lang/String;)Lcom/ibm/icu/text/UnicodeSet;
    .locals 1

    const/4 v0, 0x0

    .line 3283
    invoke-virtual {p0, p1, p2, v0}, Lcom/ibm/icu/text/UnicodeSet;->applyPropertyAlias(Ljava/lang/String;Ljava/lang/String;Lcom/ibm/icu/text/SymbolTable;)Lcom/ibm/icu/text/UnicodeSet;

    move-result-object p1

    return-object p1
.end method

.method public applyPropertyAlias(Ljava/lang/String;Ljava/lang/String;Lcom/ibm/icu/text/SymbolTable;)Lcom/ibm/icu/text/UnicodeSet;
    .locals 7

    .line 3299
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;->checkFrozen()V

    if-eqz p3, :cond_0

    .line 3304
    instance-of v0, p3, Lcom/ibm/icu/text/UnicodeSet$XSymbolTable;

    if-eqz v0, :cond_0

    check-cast p3, Lcom/ibm/icu/text/UnicodeSet$XSymbolTable;

    invoke-virtual {p3, p1, p2, p0}, Lcom/ibm/icu/text/UnicodeSet$XSymbolTable;->applyPropertyAlias(Ljava/lang/String;Ljava/lang/String;Lcom/ibm/icu/text/UnicodeSet;)Z

    move-result p3

    if-eqz p3, :cond_0

    return-object p0

    .line 3310
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p3

    const/16 v0, 0x39

    const/16 v1, 0x100a

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x2000

    const/4 v5, -0x1

    if-lez p3, :cond_f

    .line 3311
    invoke-static {p1}, Lcom/ibm/icu/lang/UCharacter;->getPropertyEnum(Ljava/lang/CharSequence;)I

    move-result p1

    const/16 p3, 0x1005

    if-ne p1, p3, :cond_1

    const/16 p1, 0x2000

    :cond_1
    if-ltz p1, :cond_2

    if-lt p1, v0, :cond_4

    :cond_2
    const/16 p3, 0x1000

    if-lt p1, p3, :cond_3

    const/16 p3, 0x1015

    if-lt p1, p3, :cond_4

    :cond_3
    if-lt p1, v4, :cond_8

    const/16 p3, 0x2001

    if-ge p1, p3, :cond_8

    .line 3322
    :cond_4
    :try_start_0
    invoke-static {p1, p2}, Lcom/ibm/icu/lang/UCharacter;->getPropertyValueEnum(ILjava/lang/CharSequence;)I

    move-result v3
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    move v1, p1

    goto/16 :goto_4

    :catch_0
    move-exception p3

    const/16 v0, 0x1002

    if-eq p1, v0, :cond_6

    const/16 v0, 0x1010

    if-eq p1, v0, :cond_6

    const/16 v0, 0x1011

    if-ne p1, v0, :cond_5

    goto :goto_1

    .line 3335
    :cond_5
    throw p3

    .line 3328
    :cond_6
    :goto_1
    invoke-static {p2}, Lcom/ibm/icu/impl/PatternProps;->trimWhiteSpace(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    if-ltz v3, :cond_7

    const/16 p2, 0xff

    if-gt v3, p2, :cond_7

    goto :goto_0

    .line 3333
    :cond_7
    throw p3

    :cond_8
    const/16 p3, 0x3000

    if-eq p1, p3, :cond_e

    const/16 p3, 0x4000

    if-eq p1, p3, :cond_d

    const/16 p3, 0x4005

    if-eq p1, p3, :cond_a

    const/16 v0, 0x400b

    if-eq p1, v0, :cond_a

    const/16 p3, 0x7000

    if-ne p1, p3, :cond_9

    .line 3376
    invoke-static {v1, p2}, Lcom/ibm/icu/lang/UCharacter;->getPropertyValueEnum(ILjava/lang/CharSequence;)I

    move-result v3

    goto :goto_0

    .line 3382
    :cond_9
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Unsupported property"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 3354
    :cond_a
    invoke-static {p2}, Lcom/ibm/icu/text/UnicodeSet;->mungeCharName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-ne p1, p3, :cond_b

    .line 3355
    invoke-static {p2}, Lcom/ibm/icu/lang/UCharacter;->getCharFromExtendedName(Ljava/lang/String;)I

    move-result p1

    goto :goto_2

    :cond_b
    invoke-static {p2}, Lcom/ibm/icu/lang/UCharacter;->getCharFromName1_0(Ljava/lang/String;)I

    move-result p1

    :goto_2
    if-eq p1, v5, :cond_c

    .line 3362
    invoke-virtual {p0}, Lcom/ibm/icu/text/UnicodeSet;->clear()Lcom/ibm/icu/text/UnicodeSet;

    .line 3363
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/UnicodeSet;->add_unchecked(I)Lcom/ibm/icu/text/UnicodeSet;

    return-object p0

    .line 3360
    :cond_c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Invalid character name"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 3371
    :cond_d
    invoke-static {p2}, Lcom/ibm/icu/text/UnicodeSet;->mungeCharName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ibm/icu/util/VersionInfo;->getInstance(Ljava/lang/String;)Lcom/ibm/icu/util/VersionInfo;

    move-result-object p1

    .line 3372
    new-instance p2, Lcom/ibm/icu/text/UnicodeSet$VersionFilter;

    invoke-direct {p2, p1}, Lcom/ibm/icu/text/UnicodeSet$VersionFilter;-><init>(Lcom/ibm/icu/util/VersionInfo;)V

    const/4 p1, 0x2

    invoke-direct {p0, p2, p1}, Lcom/ibm/icu/text/UnicodeSet;->applyFilter(Lcom/ibm/icu/text/UnicodeSet$Filter;I)Lcom/ibm/icu/text/UnicodeSet;

    return-object p0

    .line 3344
    :cond_e
    invoke-static {p2}, Lcom/ibm/icu/impl/PatternProps;->trimWhiteSpace(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide p1

    .line 3345
    new-instance p3, Lcom/ibm/icu/text/UnicodeSet$NumericValueFilter;

    invoke-direct {p3, p1, p2}, Lcom/ibm/icu/text/UnicodeSet$NumericValueFilter;-><init>(D)V

    invoke-direct {p0, p3, v3}, Lcom/ibm/icu/text/UnicodeSet;->applyFilter(Lcom/ibm/icu/text/UnicodeSet$Filter;I)Lcom/ibm/icu/text/UnicodeSet;

    return-object p0

    .line 3391
    :cond_f
    sget-object p3, Lcom/ibm/icu/impl/UPropertyAliases;->INSTANCE:Lcom/ibm/icu/impl/UPropertyAliases;

    .line 3393
    invoke-virtual {p3, v4, p1}, Lcom/ibm/icu/impl/UPropertyAliases;->getPropertyValueEnum(ILjava/lang/CharSequence;)I

    move-result v6

    if-ne v6, v5, :cond_17

    .line 3396
    invoke-virtual {p3, v1, p1}, Lcom/ibm/icu/impl/UPropertyAliases;->getPropertyValueEnum(ILjava/lang/CharSequence;)I

    move-result v6

    if-ne v6, v5, :cond_16

    .line 3398
    invoke-virtual {p3, p1}, Lcom/ibm/icu/impl/UPropertyAliases;->getPropertyEnum(Ljava/lang/CharSequence;)I

    move-result p3

    if-ne p3, v5, :cond_10

    const/4 v1, -0x1

    goto :goto_3

    :cond_10
    move v1, p3

    :goto_3
    if-ltz v1, :cond_11

    if-ge v1, v0, :cond_11

    goto :goto_4

    :cond_11
    if-ne v1, v5, :cond_15

    const-string p3, "ANY"

    .line 3405
    invoke-static {p3, p1}, Lcom/ibm/icu/impl/UPropertyAliases;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result p3

    if-nez p3, :cond_12

    const p1, 0x10ffff

    .line 3406
    invoke-virtual {p0, v2, p1}, Lcom/ibm/icu/text/UnicodeSet;->set(II)Lcom/ibm/icu/text/UnicodeSet;

    return-object p0

    :cond_12
    const-string p3, "ASCII"

    .line 3408
    invoke-static {p3, p1}, Lcom/ibm/icu/impl/UPropertyAliases;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result p3

    if-nez p3, :cond_13

    const/16 p1, 0x7f

    .line 3409
    invoke-virtual {p0, v2, p1}, Lcom/ibm/icu/text/UnicodeSet;->set(II)Lcom/ibm/icu/text/UnicodeSet;

    return-object p0

    :cond_13
    const-string p3, "Assigned"

    .line 3411
    invoke-static {p3, p1}, Lcom/ibm/icu/impl/UPropertyAliases;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result p3

    if-nez p3, :cond_14

    const/16 v1, 0x2000

    const/4 v2, 0x1

    goto :goto_4

    .line 3418
    :cond_14
    new-instance p3, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid property alias: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p3

    .line 3423
    :cond_15
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Missing property value"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_16
    move v3, v6

    goto :goto_4

    :cond_17
    move v3, v6

    const/16 v1, 0x2000

    .line 3429
    :goto_4
    invoke-virtual {p0, v1, v3}, Lcom/ibm/icu/text/UnicodeSet;->applyIntPropertyValue(II)Lcom/ibm/icu/text/UnicodeSet;

    if-eqz v2, :cond_18

    .line 3431
    invoke-virtual {p0}, Lcom/ibm/icu/text/UnicodeSet;->complement()Lcom/ibm/icu/text/UnicodeSet;

    :cond_18
    return-object p0
.end method

.method public charAt(I)I
    .locals 5

    if-ltz p1, :cond_1

    .line 1082
    iget v0, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    and-int/lit8 v0, v0, -0x2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 1084
    iget-object v2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v3, v1, 0x1

    aget v1, v2, v1

    add-int/lit8 v4, v3, 0x1

    .line 1085
    aget v2, v2, v3

    sub-int/2addr v2, v1

    if-ge p1, v2, :cond_0

    add-int/2addr v1, p1

    return v1

    :cond_0
    sub-int/2addr p1, v2

    move v1, v4

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method public clear()Lcom/ibm/icu/text/UnicodeSet;
    .locals 3

    .line 2179
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;->checkFrozen()V

    .line 2180
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    const/4 v1, 0x0

    const/high16 v2, 0x110000

    aput v2, v0, v1

    const/4 v0, 0x1

    .line 2181
    iput v0, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    const/4 v0, 0x0

    .line 2182
    iput-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    .line 2183
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v0}, Ljava/util/TreeSet;->clear()V

    return-object p0
.end method

.method public clone()Ljava/lang/Object;
    .locals 2

    .line 495
    new-instance v0, Lcom/ibm/icu/text/UnicodeSet;

    invoke-direct {v0, p0}, Lcom/ibm/icu/text/UnicodeSet;-><init>(Lcom/ibm/icu/text/UnicodeSet;)V

    .line 496
    iget-object v1, p0, Lcom/ibm/icu/text/UnicodeSet;->bmpSet:Lcom/ibm/icu/impl/BMPSet;

    iput-object v1, v0, Lcom/ibm/icu/text/UnicodeSet;->bmpSet:Lcom/ibm/icu/impl/BMPSet;

    .line 497
    iget-object v1, p0, Lcom/ibm/icu/text/UnicodeSet;->stringSpan:Lcom/ibm/icu/impl/UnicodeSetStringSpan;

    iput-object v1, v0, Lcom/ibm/icu/text/UnicodeSet;->stringSpan:Lcom/ibm/icu/impl/UnicodeSetStringSpan;

    return-object v0
.end method

.method public cloneAsThawed()Lcom/ibm/icu/text/UnicodeSet;
    .locals 2

    .line 4005
    invoke-virtual {p0}, Lcom/ibm/icu/text/UnicodeSet;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/text/UnicodeSet;

    const/4 v1, 0x0

    .line 4006
    iput-object v1, v0, Lcom/ibm/icu/text/UnicodeSet;->bmpSet:Lcom/ibm/icu/impl/BMPSet;

    .line 4007
    iput-object v1, v0, Lcom/ibm/icu/text/UnicodeSet;->stringSpan:Lcom/ibm/icu/impl/UnicodeSetStringSpan;

    return-object v0
.end method

.method public bridge synthetic cloneAsThawed()Ljava/lang/Object;
    .locals 1

    .line 274
    invoke-virtual {p0}, Lcom/ibm/icu/text/UnicodeSet;->cloneAsThawed()Lcom/ibm/icu/text/UnicodeSet;

    move-result-object v0

    return-object v0
.end method

.method public closeOver(I)Lcom/ibm/icu/text/UnicodeSet;
    .locals 17

    move-object/from16 v0, p0

    .line 3704
    invoke-direct/range {p0 .. p0}, Lcom/ibm/icu/text/UnicodeSet;->checkFrozen()V

    and-int/lit8 v1, p1, 0x6

    if-eqz v1, :cond_7

    .line 3706
    sget-object v1, Lcom/ibm/icu/impl/UCaseProps;->INSTANCE:Lcom/ibm/icu/impl/UCaseProps;

    .line 3707
    new-instance v8, Lcom/ibm/icu/text/UnicodeSet;

    invoke-direct {v8, v0}, Lcom/ibm/icu/text/UnicodeSet;-><init>(Lcom/ibm/icu/text/UnicodeSet;)V

    .line 3708
    sget-object v9, Lcom/ibm/icu/util/ULocale;->ROOT:Lcom/ibm/icu/util/ULocale;

    and-int/lit8 v10, p1, 0x2

    if-eqz v10, :cond_0

    .line 3714
    iget-object v2, v8, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v2}, Ljava/util/TreeSet;->clear()V

    .line 3717
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/UnicodeSet;->getRangeCount()I

    move-result v11

    .line 3719
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x1

    new-array v13, v2, [I

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_0
    if-ge v15, v11, :cond_3

    .line 3723
    invoke-virtual {v0, v15}, Lcom/ibm/icu/text/UnicodeSet;->getRangeStart(I)I

    move-result v2

    .line 3724
    invoke-virtual {v0, v15}, Lcom/ibm/icu/text/UnicodeSet;->getRangeEnd(I)I

    move-result v7

    if-eqz v10, :cond_1

    :goto_1
    if-gt v2, v7, :cond_2

    .line 3729
    invoke-virtual {v1, v2, v8}, Lcom/ibm/icu/impl/UCaseProps;->addCaseClosure(ILcom/ibm/icu/text/UnicodeSet;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    move v6, v2

    :goto_2
    if-gt v6, v7, :cond_2

    const/4 v4, 0x0

    move-object v2, v1

    move v3, v6

    move-object v5, v12

    move/from16 p1, v6

    move-object v6, v9

    move/from16 v16, v7

    move-object v7, v13

    .line 3735
    invoke-virtual/range {v2 .. v7}, Lcom/ibm/icu/impl/UCaseProps;->toFullLower(ILcom/ibm/icu/impl/UCaseProps$ContextIterator;Ljava/lang/StringBuilder;Lcom/ibm/icu/util/ULocale;[I)I

    move-result v2

    .line 3736
    invoke-static {v8, v2, v12}, Lcom/ibm/icu/text/UnicodeSet;->addCaseMapping(Lcom/ibm/icu/text/UnicodeSet;ILjava/lang/StringBuilder;)V

    move-object v2, v1

    move/from16 v3, p1

    .line 3738
    invoke-virtual/range {v2 .. v7}, Lcom/ibm/icu/impl/UCaseProps;->toFullTitle(ILcom/ibm/icu/impl/UCaseProps$ContextIterator;Ljava/lang/StringBuilder;Lcom/ibm/icu/util/ULocale;[I)I

    move-result v2

    .line 3739
    invoke-static {v8, v2, v12}, Lcom/ibm/icu/text/UnicodeSet;->addCaseMapping(Lcom/ibm/icu/text/UnicodeSet;ILjava/lang/StringBuilder;)V

    move-object v2, v1

    .line 3741
    invoke-virtual/range {v2 .. v7}, Lcom/ibm/icu/impl/UCaseProps;->toFullUpper(ILcom/ibm/icu/impl/UCaseProps$ContextIterator;Ljava/lang/StringBuilder;Lcom/ibm/icu/util/ULocale;[I)I

    move-result v2

    .line 3742
    invoke-static {v8, v2, v12}, Lcom/ibm/icu/text/UnicodeSet;->addCaseMapping(Lcom/ibm/icu/text/UnicodeSet;ILjava/lang/StringBuilder;)V

    move/from16 v2, p1

    .line 3744
    invoke-virtual {v1, v2, v12, v14}, Lcom/ibm/icu/impl/UCaseProps;->toFullFolding(ILjava/lang/StringBuilder;I)I

    move-result v3

    .line 3745
    invoke-static {v8, v3, v12}, Lcom/ibm/icu/text/UnicodeSet;->addCaseMapping(Lcom/ibm/icu/text/UnicodeSet;ILjava/lang/StringBuilder;)V

    add-int/lit8 v6, v2, 0x1

    move/from16 v7, v16

    goto :goto_2

    :cond_2
    add-int/lit8 v15, v15, 0x1

    goto :goto_0

    .line 3749
    :cond_3
    iget-object v2, v0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v2}, Ljava/util/TreeSet;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    if-eqz v10, :cond_5

    .line 3751
    iget-object v2, v0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v2}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4
    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 3752
    invoke-static {v3, v14}, Lcom/ibm/icu/lang/UCharacter;->foldCase(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    .line 3753
    invoke-virtual {v1, v3, v8}, Lcom/ibm/icu/impl/UCaseProps;->addStringCaseClosure(Ljava/lang/String;Lcom/ibm/icu/text/UnicodeSet;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 3754
    invoke-virtual {v8, v3}, Lcom/ibm/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Lcom/ibm/icu/text/UnicodeSet;

    goto :goto_3

    .line 3758
    :cond_5
    invoke-static {v9}, Lcom/ibm/icu/text/BreakIterator;->getWordInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/BreakIterator;

    move-result-object v1

    .line 3759
    iget-object v2, v0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v2}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 3760
    invoke-static {v9, v3}, Lcom/ibm/icu/lang/UCharacter;->toLowerCase(Lcom/ibm/icu/util/ULocale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Lcom/ibm/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Lcom/ibm/icu/text/UnicodeSet;

    .line 3761
    invoke-static {v9, v3, v1}, Lcom/ibm/icu/lang/UCharacter;->toTitleCase(Lcom/ibm/icu/util/ULocale;Ljava/lang/String;Lcom/ibm/icu/text/BreakIterator;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Lcom/ibm/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Lcom/ibm/icu/text/UnicodeSet;

    .line 3762
    invoke-static {v9, v3}, Lcom/ibm/icu/lang/UCharacter;->toUpperCase(Lcom/ibm/icu/util/ULocale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Lcom/ibm/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Lcom/ibm/icu/text/UnicodeSet;

    .line 3763
    invoke-static {v3, v14}, Lcom/ibm/icu/lang/UCharacter;->foldCase(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v8, v3}, Lcom/ibm/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Lcom/ibm/icu/text/UnicodeSet;

    goto :goto_4

    .line 3767
    :cond_6
    invoke-virtual {v0, v8}, Lcom/ibm/icu/text/UnicodeSet;->set(Lcom/ibm/icu/text/UnicodeSet;)Lcom/ibm/icu/text/UnicodeSet;

    :cond_7
    return-object v0
.end method

.method public compact()Lcom/ibm/icu/text/UnicodeSet;
    .locals 4

    .line 2230
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;->checkFrozen()V

    .line 2231
    iget v0, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    iget-object v1, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    array-length v2, v1

    if-eq v0, v2, :cond_0

    .line 2232
    new-array v2, v0, [I

    const/4 v3, 0x0

    .line 2233
    invoke-static {v1, v3, v2, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2234
    iput-object v2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    :cond_0
    const/4 v0, 0x0

    .line 2236
    iput-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->rangeList:[I

    .line 2237
    iput-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->buffer:[I

    return-object p0
.end method

.method public compareTo(Lcom/ibm/icu/text/UnicodeSet;)I
    .locals 1

    .line 4206
    sget-object v0, Lcom/ibm/icu/text/UnicodeSet$ComparisonStyle;->SHORTER_FIRST:Lcom/ibm/icu/text/UnicodeSet$ComparisonStyle;

    invoke-virtual {p0, p1, v0}, Lcom/ibm/icu/text/UnicodeSet;->compareTo(Lcom/ibm/icu/text/UnicodeSet;Lcom/ibm/icu/text/UnicodeSet$ComparisonStyle;)I

    move-result p1

    return p1
.end method

.method public compareTo(Lcom/ibm/icu/text/UnicodeSet;Lcom/ibm/icu/text/UnicodeSet$ComparisonStyle;)I
    .locals 6

    .line 4214
    sget-object v0, Lcom/ibm/icu/text/UnicodeSet$ComparisonStyle;->LEXICOGRAPHIC:Lcom/ibm/icu/text/UnicodeSet$ComparisonStyle;

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq p2, v0, :cond_3

    .line 4215
    invoke-virtual {p0}, Lcom/ibm/icu/text/UnicodeSet;->size()I

    move-result v0

    invoke-virtual {p1}, Lcom/ibm/icu/text/UnicodeSet;->size()I

    move-result v4

    sub-int/2addr v0, v4

    if-eqz v0, :cond_3

    if-gez v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 4217
    :goto_0
    sget-object v0, Lcom/ibm/icu/text/UnicodeSet$ComparisonStyle;->SHORTER_FIRST:Lcom/ibm/icu/text/UnicodeSet$ComparisonStyle;

    if-ne p2, v0, :cond_1

    const/4 v2, 0x1

    :cond_1
    if-ne p1, v2, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x1

    :goto_1
    return v1

    .line 4222
    :cond_3
    :goto_2
    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    aget v0, p2, v2

    iget-object v4, p1, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    aget v5, v4, v2

    sub-int/2addr v0, v5

    const/high16 v5, 0x110000

    if-eqz v0, :cond_9

    .line 4224
    aget p2, p2, v2

    if-ne p2, v5, :cond_5

    .line 4225
    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {p2}, Ljava/util/TreeSet;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_4

    return v3

    .line 4226
    :cond_4
    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {p2}, Ljava/util/TreeSet;->first()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 4227
    iget-object p1, p1, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    aget p1, p1, v2

    invoke-static {p2, p1}, Lcom/ibm/icu/text/UnicodeSet;->compare(Ljava/lang/String;I)I

    move-result p1

    return p1

    .line 4229
    :cond_5
    aget p2, v4, v2

    if-ne p2, v5, :cond_7

    .line 4230
    iget-object p2, p1, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {p2}, Ljava/util/TreeSet;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_6

    return v1

    .line 4231
    :cond_6
    iget-object p1, p1, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {p1}, Ljava/util/TreeSet;->first()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 4232
    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    aget p2, p2, v2

    invoke-static {p1, p2}, Lcom/ibm/icu/text/UnicodeSet;->compare(Ljava/lang/String;I)I

    move-result p1

    neg-int p1, p1

    return p1

    :cond_7
    and-int/lit8 p1, v2, 0x1

    if-nez p1, :cond_8

    goto :goto_3

    :cond_8
    neg-int v0, v0

    :goto_3
    return v0

    .line 4237
    :cond_9
    aget p2, p2, v2

    if-ne p2, v5, :cond_a

    .line 4241
    iget-object p2, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    iget-object p1, p1, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-static {p2, p1}, Lcom/ibm/icu/text/UnicodeSet;->compare(Ljava/lang/Iterable;Ljava/lang/Iterable;)I

    move-result p1

    return p1

    :cond_a
    add-int/lit8 v2, v2, 0x1

    goto :goto_2
.end method

.method public compareTo(Ljava/lang/Iterable;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .line 4248
    invoke-static {p0, p1}, Lcom/ibm/icu/text/UnicodeSet;->compare(Ljava/lang/Iterable;Ljava/lang/Iterable;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 274
    check-cast p1, Lcom/ibm/icu/text/UnicodeSet;

    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/UnicodeSet;->compareTo(Lcom/ibm/icu/text/UnicodeSet;)I

    move-result p1

    return p1
.end method

.method public complement()Lcom/ibm/icu/text/UnicodeSet;
    .locals 4

    .line 1550
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;->checkFrozen()V

    .line 1551
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    const/4 v1, 0x0

    aget v2, v0, v1

    const/4 v3, 0x1

    if-nez v2, :cond_0

    .line 1552
    iget v2, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    sub-int/2addr v2, v3

    invoke-static {v0, v3, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1553
    iget v0, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    sub-int/2addr v0, v3

    iput v0, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    goto :goto_0

    .line 1555
    :cond_0
    iget v0, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    add-int/2addr v0, v3

    invoke-direct {p0, v0}, Lcom/ibm/icu/text/UnicodeSet;->ensureCapacity(I)V

    .line 1556
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    iget v2, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    invoke-static {v0, v1, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1557
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    aput v1, v0, v1

    .line 1558
    iget v0, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    add-int/2addr v0, v3

    iput v0, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    :goto_0
    const/4 v0, 0x0

    .line 1560
    iput-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    return-object p0
.end method

.method public final complement(I)Lcom/ibm/icu/text/UnicodeSet;
    .locals 0

    .line 1541
    invoke-virtual {p0, p1, p1}, Lcom/ibm/icu/text/UnicodeSet;->complement(II)Lcom/ibm/icu/text/UnicodeSet;

    move-result-object p1

    return-object p1
.end method

.method public complement(II)Lcom/ibm/icu/text/UnicodeSet;
    .locals 5

    .line 1520
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;->checkFrozen()V

    const/4 v0, 0x6

    const-string v1, "Invalid code point U+"

    if-ltz p1, :cond_2

    const v2, 0x10ffff

    if-gt p1, v2, :cond_2

    if-ltz p2, :cond_1

    if-gt p2, v2, :cond_1

    if-gt p1, p2, :cond_0

    .line 1528
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/UnicodeSet;->range(II)[I

    move-result-object p1

    const/4 p2, 0x2

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/ibm/icu/text/UnicodeSet;->xor([III)Lcom/ibm/icu/text/UnicodeSet;

    :cond_0
    const/4 p1, 0x0

    .line 1530
    iput-object p1, p0, Lcom/ibm/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    return-object p0

    .line 1525
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-long v3, p2

    invoke-static {v3, v4, v0}, Lcom/ibm/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1522
    :cond_2
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-long v3, p1

    invoke-static {v3, v4, v0}, Lcom/ibm/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final complement(Ljava/lang/String;)Lcom/ibm/icu/text/UnicodeSet;
    .locals 1

    .line 1574
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;->checkFrozen()V

    .line 1575
    invoke-static {p1}, Lcom/ibm/icu/text/UnicodeSet;->getSingleCP(Ljava/lang/CharSequence;)I

    move-result v0

    if-gez v0, :cond_1

    .line 1577
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v0, p1}, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1578
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v0, p1}, Ljava/util/TreeSet;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1580
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v0, p1}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    :goto_0
    const/4 p1, 0x0

    .line 1582
    iput-object p1, p0, Lcom/ibm/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    goto :goto_1

    .line 1584
    :cond_1
    invoke-virtual {p0, v0, v0}, Lcom/ibm/icu/text/UnicodeSet;->complement(II)Lcom/ibm/icu/text/UnicodeSet;

    :goto_1
    return-object p0
.end method

.method public complementAll(Lcom/ibm/icu/text/UnicodeSet;)Lcom/ibm/icu/text/UnicodeSet;
    .locals 3

    .line 2167
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;->checkFrozen()V

    .line 2168
    iget-object v0, p1, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    iget v1, p1, Lcom/ibm/icu/text/UnicodeSet;->len:I

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/ibm/icu/text/UnicodeSet;->xor([III)Lcom/ibm/icu/text/UnicodeSet;

    .line 2169
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    iget-object p1, p1, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    const/4 v1, 0x5

    invoke-static {v0, v1, p1}, Lcom/ibm/icu/impl/SortedSetRelation;->doOperation(Ljava/util/SortedSet;ILjava/util/SortedSet;)Ljava/util/SortedSet;

    return-object p0
.end method

.method public final complementAll(Ljava/lang/String;)Lcom/ibm/icu/text/UnicodeSet;
    .locals 0

    .line 1336
    invoke-static {p1}, Lcom/ibm/icu/text/UnicodeSet;->fromAll(Ljava/lang/String;)Lcom/ibm/icu/text/UnicodeSet;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/UnicodeSet;->complementAll(Lcom/ibm/icu/text/UnicodeSet;)Lcom/ibm/icu/text/UnicodeSet;

    move-result-object p1

    return-object p1
.end method

.method public contains(I)Z
    .locals 4

    if-ltz p1, :cond_1

    const v0, 0x10ffff

    if-gt p1, v0, :cond_1

    .line 1609
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/UnicodeSet;->findCodePoint(I)I

    move-result p1

    const/4 v0, 0x1

    and-int/2addr p1, v0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    .line 1597
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid code point U+"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-long v2, p1

    const/4 p1, 0x6

    invoke-static {v2, v3, p1}, Lcom/ibm/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public contains(II)Z
    .locals 5

    const/4 v0, 0x6

    const-string v1, "Invalid code point U+"

    if-ltz p1, :cond_2

    const v2, 0x10ffff

    if-gt p1, v2, :cond_2

    if-ltz p2, :cond_1

    if-gt p2, v2, :cond_1

    .line 1789
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/UnicodeSet;->findCodePoint(I)I

    move-result p1

    and-int/lit8 v0, p1, 0x1

    if-eqz v0, :cond_0

    .line 1790
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    aget p1, v0, p1

    if-ge p2, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1

    .line 1783
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-long v3, p2

    invoke-static {v3, v4, v0}, Lcom/ibm/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1780
    :cond_2
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-long v3, p1

    invoke-static {v3, v4, v0}, Lcom/ibm/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final contains(Ljava/lang/String;)Z
    .locals 1

    .line 1802
    invoke-static {p1}, Lcom/ibm/icu/text/UnicodeSet;->getSingleCP(Ljava/lang/CharSequence;)I

    move-result v0

    if-gez v0, :cond_0

    .line 1804
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v0, p1}, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 1806
    :cond_0
    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/UnicodeSet;->contains(I)Z

    move-result p1

    return p1
.end method

.method public containsAll(Lcom/ibm/icu/text/UnicodeSet;)Z
    .locals 13

    .line 1822
    iget-object v0, p1, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    .line 1827
    iget v1, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    .line 1828
    iget v3, p1, Lcom/ibm/icu/text/UnicodeSet;->len:I

    sub-int/2addr v3, v2

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_0
    if-eqz v5, :cond_2

    if-lt v6, v1, :cond_1

    if-eqz v7, :cond_0

    if-lt v8, v3, :cond_0

    goto :goto_1

    :cond_0
    return v4

    .line 1840
    :cond_1
    iget-object v5, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v9, v6, 0x1

    aget v6, v5, v6

    add-int/lit8 v11, v9, 0x1

    .line 1841
    aget v5, v5, v9

    move v9, v6

    move v6, v11

    move v11, v5

    :cond_2
    if-eqz v7, :cond_5

    if-lt v8, v3, :cond_4

    .line 1867
    :goto_1
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    iget-object p1, p1, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v0, p1}, Ljava/util/TreeSet;->containsAll(Ljava/util/Collection;)Z

    move-result p1

    if-nez p1, :cond_3

    return v4

    :cond_3
    return v2

    :cond_4
    add-int/lit8 v5, v8, 0x1

    .line 1848
    aget v10, v0, v8

    add-int/lit8 v8, v5, 0x1

    .line 1849
    aget v12, v0, v5

    :cond_5
    if-lt v10, v11, :cond_6

    const/4 v5, 0x1

    const/4 v7, 0x0

    goto :goto_0

    :cond_6
    if-lt v10, v9, :cond_7

    if-gt v12, v11, :cond_7

    const/4 v5, 0x0

    const/4 v7, 0x1

    goto :goto_0

    :cond_7
    return v4
.end method

.method public containsAll(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1903
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 1904
    invoke-static {p1, v1}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result v2

    .line 1905
    invoke-virtual {p0, v2}, Lcom/ibm/icu/text/UnicodeSet;->contains(I)Z

    move-result v3

    if-nez v3, :cond_1

    .line 1906
    iget-object v1, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v1}, Ljava/util/TreeSet;->size()I

    move-result v1

    if-nez v1, :cond_0

    return v0

    .line 1909
    :cond_0
    invoke-direct {p0, p1, v0}, Lcom/ibm/icu/text/UnicodeSet;->containsAll(Ljava/lang/String;I)Z

    move-result p1

    return p1

    .line 1903
    :cond_1
    invoke-static {v2}, Lcom/ibm/icu/text/UTF16;->getCharCount(I)I

    move-result v2

    add-int/2addr v1, v2

    goto :goto_0

    :cond_2
    const/4 p1, 0x1

    return p1
.end method

.method public containsAll(Ljava/util/Collection;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 4113
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 4114
    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/UnicodeSet;->contains(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public containsNone(II)Z
    .locals 5

    const/4 v0, 0x6

    const-string v1, "Invalid code point U+"

    if-ltz p1, :cond_3

    const v2, 0x10ffff

    if-gt p1, v2, :cond_3

    if-ltz p2, :cond_2

    if-gt p2, v2, :cond_2

    const/4 v0, -0x1

    .line 1974
    :cond_0
    iget-object v1, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    const/4 v2, 0x1

    add-int/2addr v0, v2

    aget v3, v1, v0

    if-ge p1, v3, :cond_0

    and-int/lit8 p1, v0, 0x1

    if-nez p1, :cond_1

    .line 1976
    aget p1, v1, v0

    if-ge p2, p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    return v2

    .line 1970
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-long v3, p2

    invoke-static {v3, v4, v0}, Lcom/ibm/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1967
    :cond_3
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-long v3, p1

    invoke-static {v3, v4, v0}, Lcom/ibm/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw p2

    :goto_2
    goto :goto_1
.end method

.method public containsNone(Lcom/ibm/icu/text/UnicodeSet;)Z
    .locals 13

    .line 1991
    iget-object v0, p1, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    .line 1996
    iget v1, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    .line 1997
    iget v3, p1, Lcom/ibm/icu/text/UnicodeSet;->len:I

    sub-int/2addr v3, v2

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_0
    if-eqz v5, :cond_1

    if-lt v6, v1, :cond_0

    goto :goto_1

    .line 2006
    :cond_0
    iget-object v5, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v9, v6, 0x1

    aget v6, v5, v6

    add-int/lit8 v11, v9, 0x1

    .line 2007
    aget v5, v5, v9

    move v9, v6

    move v6, v11

    move v11, v5

    :cond_1
    if-eqz v7, :cond_4

    if-lt v8, v3, :cond_3

    .line 2033
    :goto_1
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    const/4 v1, 0x5

    iget-object p1, p1, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-static {v0, v1, p1}, Lcom/ibm/icu/impl/SortedSetRelation;->hasRelation(Ljava/util/SortedSet;ILjava/util/SortedSet;)Z

    move-result p1

    if-nez p1, :cond_2

    return v4

    :cond_2
    return v2

    :cond_3
    add-int/lit8 v5, v8, 0x1

    .line 2014
    aget v10, v0, v8

    add-int/lit8 v8, v5, 0x1

    .line 2015
    aget v12, v0, v5

    :cond_4
    if-lt v10, v11, :cond_5

    const/4 v5, 0x1

    const/4 v7, 0x0

    goto :goto_0

    :cond_5
    if-lt v9, v12, :cond_6

    const/4 v5, 0x0

    const/4 v7, 0x1

    goto :goto_0

    :cond_6
    return v4
.end method

.method public containsNone(Ljava/lang/String;)Z
    .locals 1

    .line 2068
    sget-object v0, Lcom/ibm/icu/text/UnicodeSet$SpanCondition;->NOT_CONTAINED:Lcom/ibm/icu/text/UnicodeSet$SpanCondition;

    invoke-virtual {p0, p1, v0}, Lcom/ibm/icu/text/UnicodeSet;->span(Ljava/lang/CharSequence;Lcom/ibm/icu/text/UnicodeSet$SpanCondition;)I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public containsNone(Ljava/util/Collection;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 4126
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 4127
    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/UnicodeSet;->contains(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public final containsSome(II)Z
    .locals 0

    .line 2080
    invoke-virtual {p0, p1, p2}, Lcom/ibm/icu/text/UnicodeSet;->containsNone(II)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public final containsSome(Lcom/ibm/icu/text/UnicodeSet;)Z
    .locals 0

    .line 2091
    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/UnicodeSet;->containsNone(Lcom/ibm/icu/text/UnicodeSet;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public final containsSome(Ljava/lang/String;)Z
    .locals 0

    .line 2102
    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/UnicodeSet;->containsNone(Ljava/lang/String;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public final containsSome(Ljava/util/Collection;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 4139
    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/UnicodeSet;->containsNone(Ljava/util/Collection;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x0

    .line 2254
    :try_start_0
    check-cast p1, Lcom/ibm/icu/text/UnicodeSet;

    .line 2255
    iget v1, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    iget v2, p1, Lcom/ibm/icu/text/UnicodeSet;->len:I

    if-eq v1, v2, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    .line 2256
    :goto_0
    iget v2, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    if-ge v1, v2, :cond_2

    .line 2257
    iget-object v2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    aget v2, v2, v1

    iget-object v3, p1, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    aget v3, v3, v1

    if-eq v2, v3, :cond_1

    return v0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2259
    :cond_2
    iget-object v1, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    iget-object p1, p1, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v1, p1}, Ljava/util/TreeSet;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p1, :cond_3

    return v0

    :cond_3
    const/4 p1, 0x1

    return p1

    :catch_0
    return v0
.end method

.method public findIn(Ljava/lang/CharSequence;IZ)I
    .locals 2

    .line 4402
    :goto_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-ge p2, v0, :cond_1

    .line 4403
    invoke-static {p1, p2}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/CharSequence;I)I

    move-result v0

    .line 4404
    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/UnicodeSet;->contains(I)Z

    move-result v1

    if-eq v1, p3, :cond_0

    goto :goto_1

    .line 4402
    :cond_0
    invoke-static {v0}, Lcom/ibm/icu/text/UTF16;->getCharCount(I)I

    move-result v0

    add-int/2addr p2, v0

    goto :goto_0

    :cond_1
    :goto_1
    return p2
.end method

.method public findLastIn(Ljava/lang/CharSequence;IZ)I
    .locals 3

    const/4 v0, -0x1

    add-int/2addr p2, v0

    :goto_0
    if-ltz p2, :cond_1

    .line 4424
    invoke-static {p1, p2}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/CharSequence;I)I

    move-result v1

    .line 4425
    invoke-virtual {p0, v1}, Lcom/ibm/icu/text/UnicodeSet;->contains(I)Z

    move-result v2

    if-eq v2, p3, :cond_0

    goto :goto_1

    .line 4423
    :cond_0
    invoke-static {v1}, Lcom/ibm/icu/text/UTF16;->getCharCount(I)I

    move-result v1

    sub-int/2addr p2, v1

    goto :goto_0

    :cond_1
    :goto_1
    if-gez p2, :cond_2

    goto :goto_2

    :cond_2
    move v0, p2

    :goto_2
    return v0
.end method

.method public synthetic forEach(Lj$/util/function/Consumer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "-TT;>;)V"
        }
    .end annotation

    invoke-static {p0, p1}, Lj$/lang/Iterable$-CC;->$default$forEach(Ljava/lang/Iterable;Lj$/util/function/Consumer;)V

    return-void
.end method

.method public synthetic forEach(Ljava/util/function/Consumer;)V
    .locals 0

    invoke-static {p1}, L$r8$wrapper$java$util$function$Consumer$-V-WRP;->convert(Ljava/util/function/Consumer;)Lj$/util/function/Consumer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/UnicodeSet;->forEach(Lj$/util/function/Consumer;)V

    return-void
.end method

.method public freeze()Lcom/ibm/icu/text/UnicodeSet;
    .locals 5

    .line 3841
    invoke-virtual {p0}, Lcom/ibm/icu/text/UnicodeSet;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_3

    const/4 v0, 0x0

    .line 3847
    iput-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->buffer:[I

    .line 3848
    iget-object v1, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    array-length v1, v1

    iget v2, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    add-int/lit8 v3, v2, 0x10

    if-le v1, v3, :cond_1

    if-nez v2, :cond_0

    const/4 v2, 0x1

    .line 3852
    :cond_0
    iget-object v1, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    .line 3853
    new-array v3, v2, [I

    iput-object v3, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    :goto_0
    add-int/lit8 v3, v2, -0x1

    if-lez v2, :cond_1

    .line 3855
    iget-object v2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    aget v4, v1, v3

    aput v4, v2, v3

    move v2, v3

    goto :goto_0

    .line 3860
    :cond_1
    iget-object v1, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v1}, Ljava/util/TreeSet;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 3861
    new-instance v1, Lcom/ibm/icu/impl/UnicodeSetStringSpan;

    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/16 v3, 0x3f

    invoke-direct {v1, p0, v2, v3}, Lcom/ibm/icu/impl/UnicodeSetStringSpan;-><init>(Lcom/ibm/icu/text/UnicodeSet;Ljava/util/ArrayList;I)V

    iput-object v1, p0, Lcom/ibm/icu/text/UnicodeSet;->stringSpan:Lcom/ibm/icu/impl/UnicodeSetStringSpan;

    .line 3862
    invoke-virtual {v1}, Lcom/ibm/icu/impl/UnicodeSetStringSpan;->needsStringSpanUTF16()Z

    move-result v1

    if-nez v1, :cond_2

    .line 3868
    iput-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->stringSpan:Lcom/ibm/icu/impl/UnicodeSetStringSpan;

    .line 3871
    :cond_2
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->stringSpan:Lcom/ibm/icu/impl/UnicodeSetStringSpan;

    if-nez v0, :cond_3

    .line 3873
    new-instance v0, Lcom/ibm/icu/impl/BMPSet;

    iget-object v1, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    iget v2, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    invoke-direct {v0, v1, v2}, Lcom/ibm/icu/impl/BMPSet;-><init>([II)V

    iput-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->bmpSet:Lcom/ibm/icu/impl/BMPSet;

    :cond_3
    return-object p0
.end method

.method public bridge synthetic freeze()Ljava/lang/Object;
    .locals 1

    .line 274
    invoke-virtual {p0}, Lcom/ibm/icu/text/UnicodeSet;->freeze()Lcom/ibm/icu/text/UnicodeSet;

    move-result-object v0

    return-object v0
.end method

.method public getRangeCount()I
    .locals 1

    .line 2195
    iget v0, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    div-int/lit8 v0, v0, 0x2

    return v0
.end method

.method public getRangeEnd(I)I
    .locals 1

    .line 2221
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    mul-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, 0x1

    aget p1, v0, p1

    add-int/lit8 p1, p1, -0x1

    return p1
.end method

.method public getRangeStart(I)I
    .locals 1

    .line 2208
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    mul-int/lit8 p1, p1, 0x2

    aget p1, v0, p1

    return p1
.end method

.method public getRegexEquivalent()Ljava/lang/String;
    .locals 5

    .line 1945
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v0}, Ljava/util/TreeSet;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 1946
    invoke-virtual {p0}, Lcom/ibm/icu/text/UnicodeSet;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1948
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "(?:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 1949
    invoke-virtual {p0, v0, v2, v1}, Lcom/ibm/icu/text/UnicodeSet;->_generatePattern(Ljava/lang/StringBuffer;ZZ)Ljava/lang/StringBuffer;

    .line 1950
    iget-object v1, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v1}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const/16 v4, 0x7c

    .line 1951
    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1952
    invoke-static {v0, v3, v2}, Lcom/ibm/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/StringBuffer;Ljava/lang/String;Z)V

    goto :goto_0

    :cond_1
    const-string v1, ")"

    .line 1954
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    .line 2274
    iget v0, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    const/4 v1, 0x0

    .line 2275
    :goto_0
    iget v2, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    if-ge v1, v2, :cond_0

    const v2, 0xf4243

    mul-int v0, v0, v2

    .line 2277
    iget-object v2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    aget v2, v2, v1

    add-int/2addr v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public indexOf(I)I
    .locals 5

    if-ltz p1, :cond_2

    const v0, 0x10ffff

    if-gt p1, v0, :cond_2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1056
    :goto_0
    iget-object v2, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v3, v0, 0x1

    aget v0, v2, v0

    if-ge p1, v0, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    add-int/lit8 v4, v3, 0x1

    .line 1060
    aget v2, v2, v3

    if-ge p1, v2, :cond_1

    add-int/2addr v1, p1

    sub-int/2addr v1, v0

    return v1

    :cond_1
    sub-int/2addr v2, v0

    add-int/2addr v1, v2

    move v0, v4

    goto :goto_0

    .line 1051
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid code point U+"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-long v2, p1

    const/4 p1, 0x6

    invoke-static {v2, v3, p1}, Lcom/ibm/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method public isEmpty()Z
    .locals 2

    .line 794
    iget v0, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v0}, Ljava/util/TreeSet;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public isFrozen()Z
    .locals 1

    .line 3831
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->bmpSet:Lcom/ibm/icu/impl/BMPSet;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->stringSpan:Lcom/ibm/icu/impl/UnicodeSetStringSpan;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 4028
    new-instance v0, Lcom/ibm/icu/text/UnicodeSet$UnicodeSetIterator2;

    invoke-direct {v0, p0}, Lcom/ibm/icu/text/UnicodeSet$UnicodeSetIterator2;-><init>(Lcom/ibm/icu/text/UnicodeSet;)V

    return-object v0
.end method

.method public matches(Lcom/ibm/icu/text/Replaceable;[IIZ)I
    .locals 10

    const/4 v0, 0x0

    .line 850
    aget v1, p2, v0

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v1, p3, :cond_2

    const p1, 0xffff

    .line 854
    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/UnicodeSet;->contains(I)Z

    move-result p1

    if-eqz p1, :cond_1

    if-eqz p4, :cond_0

    const/4 v2, 0x1

    :cond_0
    return v2

    :cond_1
    return v0

    .line 860
    :cond_2
    iget-object v1, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v1}, Ljava/util/TreeSet;->size()I

    move-result v1

    if-eqz v1, :cond_d

    .line 869
    aget v1, p2, v0

    if-ge v1, p3, :cond_3

    const/4 v1, 0x1

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    .line 874
    :goto_0
    aget v4, p2, v0

    invoke-interface {p1, v4}, Lcom/ibm/icu/text/Replaceable;->charAt(I)C

    move-result v4

    .line 880
    iget-object v5, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v5}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v6, 0x0

    :cond_4
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    if-eqz v1, :cond_5

    const/4 v8, 0x0

    goto :goto_2

    .line 886
    :cond_5
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    sub-int/2addr v8, v3

    :goto_2
    invoke-virtual {v7, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-eqz v1, :cond_6

    if-le v8, v4, :cond_6

    goto :goto_4

    :cond_6
    if-eq v8, v4, :cond_7

    goto :goto_1

    .line 893
    :cond_7
    aget v8, p2, v0

    invoke-static {p1, v8, p3, v7}, Lcom/ibm/icu/text/UnicodeSet;->matchRest(Lcom/ibm/icu/text/Replaceable;IILjava/lang/String;)I

    move-result v8

    if-eqz p4, :cond_9

    if-eqz v1, :cond_8

    .line 896
    aget v9, p2, v0

    sub-int v9, p3, v9

    goto :goto_3

    :cond_8
    aget v9, p2, v0

    sub-int/2addr v9, p3

    :goto_3
    if-ne v8, v9, :cond_9

    return v3

    .line 903
    :cond_9
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-ne v8, v7, :cond_4

    if-le v8, v6, :cond_a

    move v6, v8

    :cond_a
    if-eqz v1, :cond_4

    if-ge v8, v6, :cond_4

    :cond_b
    :goto_4
    if-eqz v6, :cond_d

    .line 920
    aget p1, p2, v0

    if-eqz v1, :cond_c

    goto :goto_5

    :cond_c
    neg-int v6, v6

    :goto_5
    add-int/2addr p1, v6

    aput p1, p2, v0

    return v2

    .line 924
    :cond_d
    invoke-super {p0, p1, p2, p3, p4}, Lcom/ibm/icu/text/UnicodeFilter;->matches(Lcom/ibm/icu/text/Replaceable;[IIZ)I

    move-result p1

    return p1
.end method

.method public matchesAt(Ljava/lang/CharSequence;I)I
    .locals 5

    .line 977
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v0}, Ljava/util/TreeSet;->size()I

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_5

    .line 978
    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    const/4 v2, 0x0

    .line 981
    iget-object v3, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v3}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 982
    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 983
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const/4 v4, 0x0

    .line 984
    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ge v4, v0, :cond_1

    goto :goto_0

    :cond_1
    if-le v4, v0, :cond_0

    goto :goto_2

    .line 991
    :cond_2
    :goto_1
    invoke-static {p1, p2, v2}, Lcom/ibm/icu/text/UnicodeSet;->matchesAt(Ljava/lang/CharSequence;ILjava/lang/CharSequence;)I

    move-result v0

    if-le v1, v0, :cond_3

    goto :goto_2

    .line 994
    :cond_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_4

    move v1, v0

    goto :goto_2

    .line 995
    :cond_4
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    move v1, v0

    goto :goto_1

    :cond_5
    :goto_2
    const/4 v0, 0x2

    if-ge v1, v0, :cond_6

    .line 1000
    invoke-static {p1, p2}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/CharSequence;I)I

    move-result p1

    .line 1001
    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/UnicodeSet;->contains(I)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {p1}, Lcom/ibm/icu/text/UTF16;->getCharCount(I)I

    move-result v1

    :cond_6
    add-int/2addr p2, v1

    return p2
.end method

.method public matchesIndexValue(I)Z
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 813
    :goto_0
    invoke-virtual {p0}, Lcom/ibm/icu/text/UnicodeSet;->getRangeCount()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_3

    .line 814
    invoke-virtual {p0, v1}, Lcom/ibm/icu/text/UnicodeSet;->getRangeStart(I)I

    move-result v2

    .line 815
    invoke-virtual {p0, v1}, Lcom/ibm/icu/text/UnicodeSet;->getRangeEnd(I)I

    move-result v4

    and-int/lit16 v5, v2, -0x100

    and-int/lit16 v6, v4, -0x100

    if-ne v5, v6, :cond_0

    and-int/lit16 v2, v2, 0xff

    if-gt v2, p1, :cond_1

    and-int/lit16 v2, v4, 0xff

    if-gt p1, v2, :cond_1

    return v3

    :cond_0
    and-int/lit16 v2, v2, 0xff

    if-le v2, p1, :cond_2

    and-int/lit16 v2, v4, 0xff

    if-gt p1, v2, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v3

    .line 824
    :cond_3
    iget-object v1, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v1}, Ljava/util/TreeSet;->size()I

    move-result v1

    if-eqz v1, :cond_5

    .line 825
    iget-object v1, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v1}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 831
    invoke-static {v2, v0}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result v2

    and-int/lit16 v2, v2, 0xff

    if-ne v2, p1, :cond_4

    return v3

    :cond_5
    return v0
.end method

.method public final remove(I)Lcom/ibm/icu/text/UnicodeSet;
    .locals 0

    .line 1485
    invoke-virtual {p0, p1, p1}, Lcom/ibm/icu/text/UnicodeSet;->remove(II)Lcom/ibm/icu/text/UnicodeSet;

    move-result-object p1

    return-object p1
.end method

.method public remove(II)Lcom/ibm/icu/text/UnicodeSet;
    .locals 5

    .line 1463
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;->checkFrozen()V

    const/4 v0, 0x6

    const-string v1, "Invalid code point U+"

    if-ltz p1, :cond_2

    const v2, 0x10ffff

    if-gt p1, v2, :cond_2

    if-ltz p2, :cond_1

    if-gt p2, v2, :cond_1

    if-gt p1, p2, :cond_0

    .line 1471
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/UnicodeSet;->range(II)[I

    move-result-object p1

    const/4 p2, 0x2

    invoke-direct {p0, p1, p2, p2}, Lcom/ibm/icu/text/UnicodeSet;->retain([III)Lcom/ibm/icu/text/UnicodeSet;

    :cond_0
    return-object p0

    .line 1468
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-long v3, p2

    invoke-static {v3, v4, v0}, Lcom/ibm/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1465
    :cond_2
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-long v3, p1

    invoke-static {v3, v4, v0}, Lcom/ibm/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final remove(Ljava/lang/String;)Lcom/ibm/icu/text/UnicodeSet;
    .locals 1

    .line 1497
    invoke-static {p1}, Lcom/ibm/icu/text/UnicodeSet;->getSingleCP(Ljava/lang/CharSequence;)I

    move-result v0

    if-gez v0, :cond_0

    .line 1499
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v0, p1}, Ljava/util/TreeSet;->remove(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    .line 1500
    iput-object p1, p0, Lcom/ibm/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    goto :goto_0

    .line 1502
    :cond_0
    invoke-virtual {p0, v0, v0}, Lcom/ibm/icu/text/UnicodeSet;->remove(II)Lcom/ibm/icu/text/UnicodeSet;

    :goto_0
    return-object p0
.end method

.method public removeAll(Lcom/ibm/icu/text/UnicodeSet;)Lcom/ibm/icu/text/UnicodeSet;
    .locals 3

    .line 2151
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;->checkFrozen()V

    .line 2152
    iget-object v0, p1, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    iget v1, p1, Lcom/ibm/icu/text/UnicodeSet;->len:I

    const/4 v2, 0x2

    invoke-direct {p0, v0, v1, v2}, Lcom/ibm/icu/text/UnicodeSet;->retain([III)Lcom/ibm/icu/text/UnicodeSet;

    .line 2153
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    iget-object p1, p1, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v0, p1}, Ljava/util/TreeSet;->removeAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public final removeAll(Ljava/lang/String;)Lcom/ibm/icu/text/UnicodeSet;
    .locals 0

    .line 1347
    invoke-static {p1}, Lcom/ibm/icu/text/UnicodeSet;->fromAll(Ljava/lang/String;)Lcom/ibm/icu/text/UnicodeSet;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/UnicodeSet;->removeAll(Lcom/ibm/icu/text/UnicodeSet;)Lcom/ibm/icu/text/UnicodeSet;

    move-result-object p1

    return-object p1
.end method

.method public removeAll(Ljava/util/Collection;)Lcom/ibm/icu/text/UnicodeSet;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/ibm/icu/text/UnicodeSet;"
        }
    .end annotation

    .line 4160
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;->checkFrozen()V

    .line 4161
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 4162
    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/UnicodeSet;->remove(Ljava/lang/String;)Lcom/ibm/icu/text/UnicodeSet;

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public final removeAllStrings()Lcom/ibm/icu/text/UnicodeSet;
    .locals 1

    .line 1356
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;->checkFrozen()V

    .line 1357
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v0}, Ljava/util/TreeSet;->size()I

    move-result v0

    if-eqz v0, :cond_0

    .line 1358
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v0}, Ljava/util/TreeSet;->clear()V

    const/4 v0, 0x0

    .line 1359
    iput-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    :cond_0
    return-object p0
.end method

.method public final retain(I)Lcom/ibm/icu/text/UnicodeSet;
    .locals 0

    .line 1423
    invoke-virtual {p0, p1, p1}, Lcom/ibm/icu/text/UnicodeSet;->retain(II)Lcom/ibm/icu/text/UnicodeSet;

    move-result-object p1

    return-object p1
.end method

.method public retain(II)Lcom/ibm/icu/text/UnicodeSet;
    .locals 5

    .line 1399
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;->checkFrozen()V

    const/4 v0, 0x6

    const-string v1, "Invalid code point U+"

    if-ltz p1, :cond_2

    const v2, 0x10ffff

    if-gt p1, v2, :cond_2

    if-ltz p2, :cond_1

    if-gt p2, v2, :cond_1

    if-gt p1, p2, :cond_0

    .line 1407
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/UnicodeSet;->range(II)[I

    move-result-object p1

    const/4 p2, 0x2

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/ibm/icu/text/UnicodeSet;->retain([III)Lcom/ibm/icu/text/UnicodeSet;

    goto :goto_0

    .line 1409
    :cond_0
    invoke-virtual {p0}, Lcom/ibm/icu/text/UnicodeSet;->clear()Lcom/ibm/icu/text/UnicodeSet;

    :goto_0
    return-object p0

    .line 1404
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-long v3, p2

    invoke-static {v3, v4, v0}, Lcom/ibm/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1401
    :cond_2
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-long v3, p1

    invoke-static {v3, v4, v0}, Lcom/ibm/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final retain(Ljava/lang/String;)Lcom/ibm/icu/text/UnicodeSet;
    .locals 2

    .line 1435
    invoke-static {p1}, Lcom/ibm/icu/text/UnicodeSet;->getSingleCP(Ljava/lang/CharSequence;)I

    move-result v0

    if-gez v0, :cond_1

    .line 1437
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v0, p1}, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1438
    invoke-virtual {p0}, Lcom/ibm/icu/text/UnicodeSet;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return-object p0

    .line 1441
    :cond_0
    invoke-virtual {p0}, Lcom/ibm/icu/text/UnicodeSet;->clear()Lcom/ibm/icu/text/UnicodeSet;

    .line 1442
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v0, p1}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    .line 1443
    iput-object p1, p0, Lcom/ibm/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    goto :goto_0

    .line 1445
    :cond_1
    invoke-virtual {p0, v0, v0}, Lcom/ibm/icu/text/UnicodeSet;->retain(II)Lcom/ibm/icu/text/UnicodeSet;

    :goto_0
    return-object p0
.end method

.method public retainAll(Lcom/ibm/icu/text/UnicodeSet;)Lcom/ibm/icu/text/UnicodeSet;
    .locals 3

    .line 2134
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;->checkFrozen()V

    .line 2135
    iget-object v0, p1, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    iget v1, p1, Lcom/ibm/icu/text/UnicodeSet;->len:I

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/ibm/icu/text/UnicodeSet;->retain([III)Lcom/ibm/icu/text/UnicodeSet;

    .line 2136
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    iget-object p1, p1, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v0, p1}, Ljava/util/TreeSet;->retainAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public final retainAll(Ljava/lang/String;)Lcom/ibm/icu/text/UnicodeSet;
    .locals 0

    .line 1325
    invoke-static {p1}, Lcom/ibm/icu/text/UnicodeSet;->fromAll(Ljava/lang/String;)Lcom/ibm/icu/text/UnicodeSet;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/UnicodeSet;->retainAll(Lcom/ibm/icu/text/UnicodeSet;)Lcom/ibm/icu/text/UnicodeSet;

    move-result-object p1

    return-object p1
.end method

.method public retainAll(Ljava/util/Collection;)Lcom/ibm/icu/text/UnicodeSet;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/ibm/icu/text/UnicodeSet;"
        }
    .end annotation

    .line 4172
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;->checkFrozen()V

    .line 4174
    new-instance v0, Lcom/ibm/icu/text/UnicodeSet;

    invoke-direct {v0}, Lcom/ibm/icu/text/UnicodeSet;-><init>()V

    .line 4175
    invoke-virtual {v0, p1}, Lcom/ibm/icu/text/UnicodeSet;->addAll(Ljava/util/Collection;)Lcom/ibm/icu/text/UnicodeSet;

    .line 4176
    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/UnicodeSet;->retainAll(Lcom/ibm/icu/text/UnicodeSet;)Lcom/ibm/icu/text/UnicodeSet;

    return-object p0
.end method

.method public set(II)Lcom/ibm/icu/text/UnicodeSet;
    .locals 0

    .line 511
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;->checkFrozen()V

    .line 512
    invoke-virtual {p0}, Lcom/ibm/icu/text/UnicodeSet;->clear()Lcom/ibm/icu/text/UnicodeSet;

    .line 513
    invoke-virtual {p0, p1, p2}, Lcom/ibm/icu/text/UnicodeSet;->complement(II)Lcom/ibm/icu/text/UnicodeSet;

    return-object p0
.end method

.method public set(Lcom/ibm/icu/text/UnicodeSet;)Lcom/ibm/icu/text/UnicodeSet;
    .locals 1

    .line 524
    invoke-direct {p0}, Lcom/ibm/icu/text/UnicodeSet;->checkFrozen()V

    .line 525
    iget-object v0, p1, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    iput-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->list:[I

    .line 526
    iget v0, p1, Lcom/ibm/icu/text/UnicodeSet;->len:I

    iput v0, p0, Lcom/ibm/icu/text/UnicodeSet;->len:I

    .line 527
    iget-object v0, p1, Lcom/ibm/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    iput-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    .line 528
    new-instance v0, Ljava/util/TreeSet;

    iget-object p1, p1, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-direct {v0, p1}, Ljava/util/TreeSet;-><init>(Ljava/util/SortedSet;)V

    iput-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    return-object p0
.end method

.method public size()I
    .locals 5

    .line 780
    invoke-virtual {p0}, Lcom/ibm/icu/text/UnicodeSet;->getRangeCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 782
    invoke-virtual {p0, v1}, Lcom/ibm/icu/text/UnicodeSet;->getRangeEnd(I)I

    move-result v3

    invoke-virtual {p0, v1}, Lcom/ibm/icu/text/UnicodeSet;->getRangeStart(I)I

    move-result v4

    sub-int/2addr v3, v4

    add-int/lit8 v3, v3, 0x1

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 784
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v0}, Ljava/util/TreeSet;->size()I

    move-result v0

    add-int/2addr v2, v0

    return v2
.end method

.method public span(Ljava/lang/CharSequence;ILcom/ibm/icu/text/UnicodeSet$SpanCondition;)I
    .locals 7

    .line 3903
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    if-gez p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    if-lt p2, v0, :cond_1

    return v0

    .line 3909
    :cond_1
    :goto_0
    iget-object v2, p0, Lcom/ibm/icu/text/UnicodeSet;->bmpSet:Lcom/ibm/icu/impl/BMPSet;

    if-eqz v2, :cond_2

    .line 3910
    invoke-virtual {v2, p1, p2, v0, p3}, Lcom/ibm/icu/impl/BMPSet;->span(Ljava/lang/CharSequence;IILcom/ibm/icu/text/UnicodeSet$SpanCondition;)I

    move-result p1

    :goto_1
    add-int/2addr p2, p1

    return p2

    :cond_2
    sub-int v2, v0, p2

    .line 3913
    iget-object v3, p0, Lcom/ibm/icu/text/UnicodeSet;->stringSpan:Lcom/ibm/icu/impl/UnicodeSetStringSpan;

    if-eqz v3, :cond_3

    .line 3914
    invoke-virtual {v3, p1, p2, v2, p3}, Lcom/ibm/icu/impl/UnicodeSetStringSpan;->span(Ljava/lang/CharSequence;IILcom/ibm/icu/text/UnicodeSet$SpanCondition;)I

    move-result p1

    goto :goto_1

    .line 3915
    :cond_3
    iget-object v3, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v3}, Ljava/util/TreeSet;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5

    .line 3916
    sget-object v3, Lcom/ibm/icu/text/UnicodeSet$SpanCondition;->NOT_CONTAINED:Lcom/ibm/icu/text/UnicodeSet$SpanCondition;

    if-ne p3, v3, :cond_4

    const/16 v3, 0x29

    goto :goto_2

    :cond_4
    const/16 v3, 0x2a

    .line 3918
    :goto_2
    new-instance v4, Lcom/ibm/icu/impl/UnicodeSetStringSpan;

    new-instance v5, Ljava/util/ArrayList;

    iget-object v6, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {v4, p0, v5, v3}, Lcom/ibm/icu/impl/UnicodeSetStringSpan;-><init>(Lcom/ibm/icu/text/UnicodeSet;Ljava/util/ArrayList;I)V

    .line 3919
    invoke-virtual {v4}, Lcom/ibm/icu/impl/UnicodeSetStringSpan;->needsStringSpanUTF16()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 3920
    invoke-virtual {v4, p1, p2, v2, p3}, Lcom/ibm/icu/impl/UnicodeSetStringSpan;->span(Ljava/lang/CharSequence;IILcom/ibm/icu/text/UnicodeSet$SpanCondition;)I

    move-result p1

    goto :goto_1

    .line 3925
    :cond_5
    sget-object v2, Lcom/ibm/icu/text/UnicodeSet$SpanCondition;->NOT_CONTAINED:Lcom/ibm/icu/text/UnicodeSet$SpanCondition;

    const/4 v3, 0x1

    if-eq p3, v2, :cond_6

    const/4 v1, 0x1

    .line 3930
    :cond_6
    invoke-static {p1, p2}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result p3

    .line 3931
    invoke-virtual {p0, p3}, Lcom/ibm/icu/text/UnicodeSet;->contains(I)Z

    move-result p3

    if-eq v1, p3, :cond_7

    goto :goto_3

    .line 3934
    :cond_7
    invoke-static {p1, p2, v3}, Ljava/lang/Character;->offsetByCodePoints(Ljava/lang/CharSequence;II)I

    move-result p2

    if-lt p2, v0, :cond_6

    :goto_3
    return p2
.end method

.method public span(Ljava/lang/CharSequence;Lcom/ibm/icu/text/UnicodeSet$SpanCondition;)I
    .locals 1

    const/4 v0, 0x0

    .line 3888
    invoke-virtual {p0, p1, v0, p2}, Lcom/ibm/icu/text/UnicodeSet;->span(Ljava/lang/CharSequence;ILcom/ibm/icu/text/UnicodeSet$SpanCondition;)I

    move-result p1

    return p1
.end method

.method public spanBack(Ljava/lang/CharSequence;ILcom/ibm/icu/text/UnicodeSet$SpanCondition;)I
    .locals 5

    const/4 v0, 0x0

    if-gtz p2, :cond_0

    return v0

    .line 3966
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-le p2, v1, :cond_1

    .line 3967
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p2

    .line 3969
    :cond_1
    iget-object v1, p0, Lcom/ibm/icu/text/UnicodeSet;->bmpSet:Lcom/ibm/icu/impl/BMPSet;

    if-eqz v1, :cond_2

    .line 3970
    invoke-virtual {v1, p1, p2, p3}, Lcom/ibm/icu/impl/BMPSet;->spanBack(Ljava/lang/CharSequence;ILcom/ibm/icu/text/UnicodeSet$SpanCondition;)I

    move-result p1

    return p1

    .line 3972
    :cond_2
    iget-object v1, p0, Lcom/ibm/icu/text/UnicodeSet;->stringSpan:Lcom/ibm/icu/impl/UnicodeSetStringSpan;

    if-eqz v1, :cond_3

    .line 3973
    invoke-virtual {v1, p1, p2, p3}, Lcom/ibm/icu/impl/UnicodeSetStringSpan;->spanBack(Ljava/lang/CharSequence;ILcom/ibm/icu/text/UnicodeSet$SpanCondition;)I

    move-result p1

    return p1

    .line 3974
    :cond_3
    iget-object v1, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-virtual {v1}, Ljava/util/TreeSet;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    .line 3975
    sget-object v1, Lcom/ibm/icu/text/UnicodeSet$SpanCondition;->NOT_CONTAINED:Lcom/ibm/icu/text/UnicodeSet$SpanCondition;

    if-ne p3, v1, :cond_4

    const/16 v1, 0x19

    goto :goto_0

    :cond_4
    const/16 v1, 0x1a

    .line 3978
    :goto_0
    new-instance v2, Lcom/ibm/icu/impl/UnicodeSetStringSpan;

    new-instance v3, Ljava/util/ArrayList;

    iget-object v4, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {v2, p0, v3, v1}, Lcom/ibm/icu/impl/UnicodeSetStringSpan;-><init>(Lcom/ibm/icu/text/UnicodeSet;Ljava/util/ArrayList;I)V

    .line 3979
    invoke-virtual {v2}, Lcom/ibm/icu/impl/UnicodeSetStringSpan;->needsStringSpanUTF16()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 3980
    invoke-virtual {v2, p1, p2, p3}, Lcom/ibm/icu/impl/UnicodeSetStringSpan;->spanBack(Ljava/lang/CharSequence;ILcom/ibm/icu/text/UnicodeSet$SpanCondition;)I

    move-result p1

    return p1

    .line 3985
    :cond_5
    sget-object v1, Lcom/ibm/icu/text/UnicodeSet$SpanCondition;->NOT_CONTAINED:Lcom/ibm/icu/text/UnicodeSet$SpanCondition;

    if-eq p3, v1, :cond_6

    const/4 v0, 0x1

    .line 3990
    :cond_6
    invoke-static {p1, p2}, Ljava/lang/Character;->codePointBefore(Ljava/lang/CharSequence;I)I

    move-result p3

    .line 3991
    invoke-virtual {p0, p3}, Lcom/ibm/icu/text/UnicodeSet;->contains(I)Z

    move-result p3

    if-eq v0, p3, :cond_7

    goto :goto_1

    :cond_7
    const/4 p3, -0x1

    .line 3994
    invoke-static {p1, p2, p3}, Ljava/lang/Character;->offsetByCodePoints(Ljava/lang/CharSequence;II)I

    move-result p2

    if-gtz p2, :cond_6

    :goto_1
    return p2
.end method

.method public spanBack(Ljava/lang/CharSequence;Lcom/ibm/icu/text/UnicodeSet$SpanCondition;)I
    .locals 1

    .line 3948
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-virtual {p0, p1, v0, p2}, Lcom/ibm/icu/text/UnicodeSet;->spanBack(Ljava/lang/CharSequence;ILcom/ibm/icu/text/UnicodeSet$SpanCondition;)I

    move-result p1

    return p1
.end method

.method public synthetic spliterator()Lj$/util/Spliterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Spliterator<",
            "TT;>;"
        }
    .end annotation

    invoke-static {p0}, Lj$/lang/Iterable$-CC;->$default$spliterator(Ljava/lang/Iterable;)Lj$/util/Spliterator;

    move-result-object v0

    return-object v0
.end method

.method public synthetic spliterator()Ljava/util/Spliterator;
    .locals 1

    invoke-virtual {p0}, Lcom/ibm/icu/text/UnicodeSet;->spliterator()Lj$/util/Spliterator;

    move-result-object v0

    invoke-static {v0}, L$r8$wrapper$java$util$Spliterator$-WRP;->convert(Lj$/util/Spliterator;)Ljava/util/Spliterator;

    move-result-object v0

    return-object v0
.end method

.method public strings()Ljava/lang/Iterable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 4361
    iget-object v0, p0, Lcom/ibm/icu/text/UnicodeSet;->strings:Ljava/util/TreeSet;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSortedSet(Ljava/util/SortedSet;)Ljava/util/SortedSet;

    move-result-object v0

    return-object v0
.end method

.method public stripFrom(Ljava/lang/CharSequence;Z)Ljava/lang/String;
    .locals 3

    .line 4441
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 4442
    :goto_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    xor-int/lit8 v2, p2, 0x1

    .line 4443
    invoke-virtual {p0, p1, v1, v2}, Lcom/ibm/icu/text/UnicodeSet;->findIn(Ljava/lang/CharSequence;IZ)I

    move-result v2

    .line 4444
    invoke-interface {p1, v1, v2}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 4445
    invoke-virtual {p0, p1, v2, p2}, Lcom/ibm/icu/text/UnicodeSet;->findIn(Ljava/lang/CharSequence;IZ)I

    move-result v1

    goto :goto_0

    .line 4447
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public toPattern(Z)Ljava/lang/String;
    .locals 1

    .line 645
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 646
    invoke-direct {p0, v0, p1}, Lcom/ibm/icu/text/UnicodeSet;->_toPattern(Ljava/lang/StringBuffer;Z)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    .line 2287
    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/UnicodeSet;->toPattern(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
