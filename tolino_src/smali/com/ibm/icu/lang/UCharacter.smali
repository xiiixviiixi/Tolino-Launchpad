.class public final Lcom/ibm/icu/lang/UCharacter;
.super Ljava/lang/Object;
.source "UCharacter.java"

# interfaces
.implements Lcom/ibm/icu/lang/UCharacterEnums$ECharacterCategory;
.implements Lcom/ibm/icu/lang/UCharacterEnums$ECharacterDirection;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ibm/icu/lang/UCharacter$UCharacterTypeIterator;,
        Lcom/ibm/icu/lang/UCharacter$StringContextIterator;,
        Lcom/ibm/icu/lang/UCharacter$HangulSyllableType;,
        Lcom/ibm/icu/lang/UCharacter$NumericType;,
        Lcom/ibm/icu/lang/UCharacter$LineBreak;,
        Lcom/ibm/icu/lang/UCharacter$SentenceBreak;,
        Lcom/ibm/icu/lang/UCharacter$WordBreak;,
        Lcom/ibm/icu/lang/UCharacter$GraphemeClusterBreak;,
        Lcom/ibm/icu/lang/UCharacter$JoiningGroup;,
        Lcom/ibm/icu/lang/UCharacter$JoiningType;,
        Lcom/ibm/icu/lang/UCharacter$DecompositionType;,
        Lcom/ibm/icu/lang/UCharacter$EastAsianWidth;,
        Lcom/ibm/icu/lang/UCharacter$UnicodeBlock;
    }
.end annotation


# static fields
.field private static final APPLICATION_PROGRAM_COMMAND_:I = 0x9f

.field private static final CJK_IDEOGRAPH_COMPLEX_EIGHT_:I = 0x634c

.field private static final CJK_IDEOGRAPH_COMPLEX_FIVE_:I = 0x4f0d

.field private static final CJK_IDEOGRAPH_COMPLEX_FOUR_:I = 0x8086

.field private static final CJK_IDEOGRAPH_COMPLEX_HUNDRED_:I = 0x4f70

.field private static final CJK_IDEOGRAPH_COMPLEX_NINE_:I = 0x7396

.field private static final CJK_IDEOGRAPH_COMPLEX_ONE_:I = 0x58f9

.field private static final CJK_IDEOGRAPH_COMPLEX_SEVEN_:I = 0x67d2

.field private static final CJK_IDEOGRAPH_COMPLEX_SIX_:I = 0x9678

.field private static final CJK_IDEOGRAPH_COMPLEX_TEN_:I = 0x62fe

.field private static final CJK_IDEOGRAPH_COMPLEX_THOUSAND_:I = 0x4edf

.field private static final CJK_IDEOGRAPH_COMPLEX_THREE_:I = 0x53c3

.field private static final CJK_IDEOGRAPH_COMPLEX_TWO_:I = 0x8cb3

.field private static final CJK_IDEOGRAPH_COMPLEX_ZERO_:I = 0x96f6

.field private static final CJK_IDEOGRAPH_EIGHTH_:I = 0x516b

.field private static final CJK_IDEOGRAPH_FIFTH_:I = 0x4e94

.field private static final CJK_IDEOGRAPH_FIRST_:I = 0x4e00

.field private static final CJK_IDEOGRAPH_FOURTH_:I = 0x56d8

.field private static final CJK_IDEOGRAPH_HUNDRED_:I = 0x767e

.field private static final CJK_IDEOGRAPH_HUNDRED_MILLION_:I = 0x5104

.field private static final CJK_IDEOGRAPH_NINETH_:I = 0x4e5d

.field private static final CJK_IDEOGRAPH_SECOND_:I = 0x4e8c

.field private static final CJK_IDEOGRAPH_SEVENTH_:I = 0x4e03

.field private static final CJK_IDEOGRAPH_SIXTH_:I = 0x516d

.field private static final CJK_IDEOGRAPH_TEN_:I = 0x5341

.field private static final CJK_IDEOGRAPH_TEN_THOUSAND_:I = 0x824c

.field private static final CJK_IDEOGRAPH_THIRD_:I = 0x4e09

.field private static final CJK_IDEOGRAPH_THOUSAND_:I = 0x5343

.field private static final DELETE_:I = 0x7f

.field private static final FIGURE_SPACE_:I = 0x2007

.field public static final FOLD_CASE_DEFAULT:I = 0x0

.field public static final FOLD_CASE_EXCLUDE_SPECIAL_I:I = 0x1

.field private static final IDEOGRAPHIC_NUMBER_ZERO_:I = 0x3007

.field private static final LAST_CHAR_MASK_:I = 0xffff

.field public static final MAX_CODE_POINT:I = 0x10ffff

.field public static final MAX_HIGH_SURROGATE:C = '\udbff'

.field public static final MAX_LOW_SURROGATE:C = '\udfff'

.field public static final MAX_RADIX:I = 0x24

.field public static final MAX_SURROGATE:C = '\udfff'

.field public static final MAX_VALUE:I = 0x10ffff

.field public static final MIN_CODE_POINT:I = 0x0

.field public static final MIN_HIGH_SURROGATE:C = '\ud800'

.field public static final MIN_LOW_SURROGATE:C = '\udc00'

.field public static final MIN_RADIX:I = 0x2

.field public static final MIN_SUPPLEMENTARY_CODE_POINT:I = 0x10000

.field public static final MIN_SURROGATE:C = '\ud800'

.field public static final MIN_VALUE:I = 0x0

.field private static final NARROW_NO_BREAK_SPACE_:I = 0x202f

.field private static final NO_BREAK_SPACE_:I = 0xa0

.field public static final NO_NUMERIC_VALUE:D = -1.23456789E8

.field public static final REPLACEMENT_CHAR:I = 0xfffd

.field public static final SUPPLEMENTARY_MIN_VALUE:I = 0x10000

.field public static final TITLECASE_NO_BREAK_ADJUSTMENT:I = 0x200

.field public static final TITLECASE_NO_LOWERCASE:I = 0x100

.field private static final UNIT_SEPARATOR_:I = 0x1f


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 6072
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static charCount(I)I
    .locals 0

    .line 5528
    invoke-static {p0}, Lcom/ibm/icu/text/UTF16;->getCharCount(I)I

    move-result p0

    return p0
.end method

.method public static final codePointAt(Ljava/lang/CharSequence;I)I
    .locals 2

    add-int/lit8 v0, p1, 0x1

    .line 5553
    invoke-interface {p0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p1

    .line 5554
    invoke-static {p1}, Lcom/ibm/icu/lang/UCharacter;->isHighSurrogate(C)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 5555
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 5556
    invoke-interface {p0, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p0

    .line 5557
    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->isLowSurrogate(C)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 5558
    invoke-static {p1, p0}, Lcom/ibm/icu/lang/UCharacter;->toCodePoint(CC)I

    move-result p0

    return p0

    :cond_0
    return p1
.end method

.method public static final codePointAt([CI)I
    .locals 2

    add-int/lit8 v0, p1, 0x1

    .line 5581
    aget-char p1, p0, p1

    .line 5582
    invoke-static {p1}, Lcom/ibm/icu/lang/UCharacter;->isHighSurrogate(C)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 5583
    array-length v1, p0

    if-ge v0, v1, :cond_0

    .line 5584
    aget-char p0, p0, v0

    .line 5585
    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->isLowSurrogate(C)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 5586
    invoke-static {p1, p0}, Lcom/ibm/icu/lang/UCharacter;->toCodePoint(CC)I

    move-result p0

    return p0

    :cond_0
    return p1
.end method

.method public static final codePointAt([CII)I
    .locals 2

    if-ge p1, p2, :cond_1

    .line 5604
    array-length v0, p0

    if-gt p2, v0, :cond_1

    add-int/lit8 v0, p1, 0x1

    .line 5607
    aget-char p1, p0, p1

    .line 5608
    invoke-static {p1}, Lcom/ibm/icu/lang/UCharacter;->isHighSurrogate(C)Z

    move-result v1

    if-eqz v1, :cond_0

    if-ge v0, p2, :cond_0

    .line 5610
    aget-char p0, p0, v0

    .line 5611
    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->isLowSurrogate(C)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 5612
    invoke-static {p1, p0}, Lcom/ibm/icu/lang/UCharacter;->toCodePoint(CC)I

    move-result p0

    return p0

    :cond_0
    return p1

    .line 5605
    :cond_1
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0
.end method

.method public static final codePointBefore(Ljava/lang/CharSequence;I)I
    .locals 2

    add-int/lit8 p1, p1, -0x1

    .line 5629
    invoke-interface {p0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    .line 5630
    invoke-static {v0}, Lcom/ibm/icu/lang/UCharacter;->isLowSurrogate(C)Z

    move-result v1

    if-eqz v1, :cond_0

    if-lez p1, :cond_0

    add-int/lit8 p1, p1, -0x1

    .line 5632
    invoke-interface {p0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p0

    .line 5633
    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->isHighSurrogate(C)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 5634
    invoke-static {p0, v0}, Lcom/ibm/icu/lang/UCharacter;->toCodePoint(CC)I

    move-result p0

    return p0

    :cond_0
    return v0
.end method

.method public static final codePointBefore([CI)I
    .locals 2

    add-int/lit8 p1, p1, -0x1

    .line 5657
    aget-char v0, p0, p1

    .line 5658
    invoke-static {v0}, Lcom/ibm/icu/lang/UCharacter;->isLowSurrogate(C)Z

    move-result v1

    if-eqz v1, :cond_0

    if-lez p1, :cond_0

    add-int/lit8 p1, p1, -0x1

    .line 5660
    aget-char p0, p0, p1

    .line 5661
    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->isHighSurrogate(C)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 5662
    invoke-static {p0, v0}, Lcom/ibm/icu/lang/UCharacter;->toCodePoint(CC)I

    move-result p0

    return p0

    :cond_0
    return v0
.end method

.method public static final codePointBefore([CII)I
    .locals 2

    if-le p1, p2, :cond_1

    if-ltz p2, :cond_1

    add-int/lit8 p1, p1, -0x1

    .line 5683
    aget-char v0, p0, p1

    .line 5684
    invoke-static {v0}, Lcom/ibm/icu/lang/UCharacter;->isLowSurrogate(C)Z

    move-result v1

    if-eqz v1, :cond_0

    if-le p1, p2, :cond_0

    add-int/lit8 p1, p1, -0x1

    .line 5686
    aget-char p0, p0, p1

    .line 5687
    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->isHighSurrogate(C)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 5688
    invoke-static {p0, v0}, Lcom/ibm/icu/lang/UCharacter;->toCodePoint(CC)I

    move-result p0

    return p0

    :cond_0
    return v0

    .line 5681
    :cond_1
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0
.end method

.method public static codePointCount(Ljava/lang/CharSequence;II)I
    .locals 3

    if-ltz p1, :cond_3

    if-lt p2, p1, :cond_3

    .line 5773
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-gt p2, v0, :cond_3

    sub-int v0, p2, p1

    :cond_0
    :goto_0
    if-le p2, p1, :cond_2

    add-int/lit8 p2, p2, -0x1

    .line 5781
    invoke-interface {p0, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    :cond_1
    const v2, 0xdc00

    if-lt v1, v2, :cond_0

    const v2, 0xdfff

    if-gt v1, v2, :cond_0

    if-le p2, p1, :cond_0

    add-int/lit8 p2, p2, -0x1

    .line 5783
    invoke-interface {p0, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    const v2, 0xd800

    if-lt v1, v2, :cond_1

    const v2, 0xdbff

    if-gt v1, v2, :cond_1

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_2
    return v0

    .line 5774
    :cond_3
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "start ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ") or limit ("

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ") invalid or out of range 0, "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method public static codePointCount([CII)I
    .locals 3

    if-ltz p1, :cond_3

    if-lt p2, p1, :cond_3

    .line 5808
    array-length v0, p0

    if-gt p2, v0, :cond_3

    sub-int v0, p2, p1

    :cond_0
    :goto_0
    if-le p2, p1, :cond_2

    add-int/lit8 p2, p2, -0x1

    .line 5816
    aget-char v1, p0, p2

    :cond_1
    const v2, 0xdc00

    if-lt v1, v2, :cond_0

    const v2, 0xdfff

    if-gt v1, v2, :cond_0

    if-le p2, p1, :cond_0

    add-int/lit8 p2, p2, -0x1

    .line 5818
    aget-char v1, p0, p2

    const v2, 0xd800

    if-lt v1, v2, :cond_1

    const v2, 0xdbff

    if-gt v1, v2, :cond_1

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_2
    return v0

    .line 5809
    :cond_3
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "start ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ") or limit ("

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ") invalid or out of range 0, "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p0, p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method public static digit(I)I
    .locals 1

    .line 3225
    sget-object v0, Lcom/ibm/icu/impl/UCharacterProperty;->INSTANCE:Lcom/ibm/icu/impl/UCharacterProperty;

    invoke-virtual {v0, p0}, Lcom/ibm/icu/impl/UCharacterProperty;->digit(I)I

    move-result p0

    return p0
.end method

.method public static digit(II)I
    .locals 2

    const/4 v0, -0x1

    const/4 v1, 0x2

    if-gt v1, p1, :cond_1

    const/16 v1, 0x24

    if-gt p1, v1, :cond_1

    .line 3199
    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->digit(I)I

    move-result v1

    if-gez v1, :cond_0

    .line 3202
    invoke-static {p0}, Lcom/ibm/icu/impl/UCharacterProperty;->getEuropeanDigit(I)I

    move-result v1

    :cond_0
    if-ge v1, p1, :cond_1

    move v0, v1

    :cond_1
    return v0
.end method

.method public static foldCase(II)I
    .locals 1

    .line 4921
    sget-object v0, Lcom/ibm/icu/impl/UCaseProps;->INSTANCE:Lcom/ibm/icu/impl/UCaseProps;

    invoke-virtual {v0, p0, p1}, Lcom/ibm/icu/impl/UCaseProps;->fold(II)I

    move-result p0

    return p0
.end method

.method public static foldCase(IZ)I
    .locals 0

    xor-int/lit8 p1, p1, 0x1

    .line 4861
    invoke-static {p0, p1}, Lcom/ibm/icu/lang/UCharacter;->foldCase(II)I

    move-result p0

    return p0
.end method

.method public static final foldCase(Ljava/lang/String;I)Ljava/lang/String;
    .locals 5

    .line 4940
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 4943
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 4945
    invoke-static {p0, v2}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result v3

    .line 4946
    invoke-static {v3}, Lcom/ibm/icu/text/UTF16;->getCharCount(I)I

    move-result v4

    add-int/2addr v2, v4

    .line 4947
    sget-object v4, Lcom/ibm/icu/impl/UCaseProps;->INSTANCE:Lcom/ibm/icu/impl/UCaseProps;

    invoke-virtual {v4, v3, v0, p1}, Lcom/ibm/icu/impl/UCaseProps;->toFullFolding(ILjava/lang/StringBuilder;I)I

    move-result v3

    if-gez v3, :cond_0

    xor-int/lit8 v3, v3, -0x1

    goto :goto_1

    :cond_0
    const/16 v4, 0x1f

    if-gt v3, v4, :cond_1

    goto :goto_0

    .line 4958
    :cond_1
    :goto_1
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 4960
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static foldCase(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 0

    xor-int/lit8 p1, p1, 0x1

    .line 4882
    invoke-static {p0, p1}, Lcom/ibm/icu/lang/UCharacter;->foldCase(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static forDigit(II)C
    .locals 0

    .line 5397
    invoke-static {p0, p1}, Ljava/lang/Character;->forDigit(II)C

    move-result p0

    return p0
.end method

.method public static getAge(I)Lcom/ibm/icu/util/VersionInfo;
    .locals 1

    if-ltz p0, :cond_0

    const v0, 0x10ffff

    if-gt p0, v0, :cond_0

    .line 5174
    sget-object v0, Lcom/ibm/icu/impl/UCharacterProperty;->INSTANCE:Lcom/ibm/icu/impl/UCharacterProperty;

    invoke-virtual {v0, p0}, Lcom/ibm/icu/impl/UCharacterProperty;->getAge(I)Lcom/ibm/icu/util/VersionInfo;

    move-result-object p0

    return-object p0

    .line 5172
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Codepoint out of bounds"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static getCharFromExtendedName(Ljava/lang/String;)I
    .locals 2

    .line 4133
    sget-object v0, Lcom/ibm/icu/impl/UCharacterName;->INSTANCE:Lcom/ibm/icu/impl/UCharacterName;

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p0}, Lcom/ibm/icu/impl/UCharacterName;->getCharFromName(ILjava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getCharFromName(Ljava/lang/String;)I
    .locals 2

    .line 4094
    sget-object v0, Lcom/ibm/icu/impl/UCharacterName;->INSTANCE:Lcom/ibm/icu/impl/UCharacterName;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Lcom/ibm/icu/impl/UCharacterName;->getCharFromName(ILjava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getCharFromName1_0(Ljava/lang/String;)I
    .locals 2

    .line 4109
    sget-object v0, Lcom/ibm/icu/impl/UCharacterName;->INSTANCE:Lcom/ibm/icu/impl/UCharacterName;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p0}, Lcom/ibm/icu/impl/UCharacterName;->getCharFromName(ILjava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getCharFromNameAlias(Ljava/lang/String;)I
    .locals 2

    .line 4147
    sget-object v0, Lcom/ibm/icu/impl/UCharacterName;->INSTANCE:Lcom/ibm/icu/impl/UCharacterName;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, p0}, Lcom/ibm/icu/impl/UCharacterName;->getCharFromName(ILjava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getCodePoint(C)I
    .locals 1

    .line 4357
    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->isLegal(I)Z

    move-result v0

    if-eqz v0, :cond_0

    return p0

    .line 4360
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Illegal codepoint"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static getCodePoint(CC)I
    .locals 1

    .line 4341
    invoke-static {p0}, Lcom/ibm/icu/text/UTF16;->isLeadSurrogate(C)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/ibm/icu/text/UTF16;->isTrailSurrogate(C)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4342
    invoke-static {p0, p1}, Lcom/ibm/icu/impl/UCharacterProperty;->getRawSupplementary(CC)I

    move-result p0

    return p0

    .line 4344
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Illegal surrogate characters"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static getCombiningClass(I)I
    .locals 1

    if-ltz p0, :cond_0

    const v0, 0x10ffff

    if-gt p0, v0, :cond_0

    .line 3893
    invoke-static {}, Lcom/ibm/icu/impl/Norm2AllModes;->getNFCInstance()Lcom/ibm/icu/impl/Norm2AllModes;

    move-result-object v0

    iget-object v0, v0, Lcom/ibm/icu/impl/Norm2AllModes;->impl:Lcom/ibm/icu/impl/Normalizer2Impl;

    .line 3894
    invoke-virtual {v0, p0}, Lcom/ibm/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/ibm/icu/impl/Normalizer2Impl;->getCC(I)I

    move-result p0

    return p0

    .line 3891
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Codepoint out of bounds"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static getDirection(I)I
    .locals 1

    .line 3846
    sget-object v0, Lcom/ibm/icu/impl/UBiDiProps;->INSTANCE:Lcom/ibm/icu/impl/UBiDiProps;

    invoke-virtual {v0, p0}, Lcom/ibm/icu/impl/UBiDiProps;->getClass(I)I

    move-result p0

    return p0
.end method

.method public static getDirectionality(I)B
    .locals 0

    .line 5761
    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->getDirection(I)I

    move-result p0

    int-to-byte p0, p0

    return p0
.end method

.method public static getExtendedName(I)Ljava/lang/String;
    .locals 2

    .line 4039
    sget-object v0, Lcom/ibm/icu/impl/UCharacterName;->INSTANCE:Lcom/ibm/icu/impl/UCharacterName;

    const/4 v1, 0x2

    invoke-virtual {v0, p0, v1}, Lcom/ibm/icu/impl/UCharacterName;->getName(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getExtendedNameIterator()Lcom/ibm/icu/util/ValueIterator;
    .locals 3

    .line 5153
    new-instance v0, Lcom/ibm/icu/lang/UCharacterNameIterator;

    sget-object v1, Lcom/ibm/icu/impl/UCharacterName;->INSTANCE:Lcom/ibm/icu/impl/UCharacterName;

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/ibm/icu/lang/UCharacterNameIterator;-><init>(Lcom/ibm/icu/impl/UCharacterName;I)V

    return-object v0
.end method

.method public static getHanNumericValue(I)I
    .locals 0

    sparse-switch p0, :sswitch_data_0

    const/4 p0, -0x1

    return p0

    :sswitch_0
    const/16 p0, 0x2710

    return p0

    :sswitch_1
    const/4 p0, 0x4

    return p0

    :sswitch_2
    const/16 p0, 0xa

    return p0

    :sswitch_3
    const/4 p0, 0x6

    return p0

    :sswitch_4
    const/16 p0, 0x8

    return p0

    :sswitch_5
    const p0, 0x5f5e100

    return p0

    :sswitch_6
    const/16 p0, 0x64

    return p0

    :sswitch_7
    const/16 p0, 0x3e8

    return p0

    :sswitch_8
    const/4 p0, 0x5

    return p0

    :sswitch_9
    const/4 p0, 0x2

    return p0

    :sswitch_a
    const/16 p0, 0x9

    return p0

    :sswitch_b
    const/4 p0, 0x3

    return p0

    :sswitch_c
    const/4 p0, 0x7

    return p0

    :sswitch_d
    const/4 p0, 0x1

    return p0

    :sswitch_e
    const/4 p0, 0x0

    return p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x3007 -> :sswitch_e
        0x4e00 -> :sswitch_d
        0x4e03 -> :sswitch_c
        0x4e09 -> :sswitch_b
        0x4e5d -> :sswitch_a
        0x4e8c -> :sswitch_9
        0x4e94 -> :sswitch_8
        0x4edf -> :sswitch_7
        0x4f0d -> :sswitch_8
        0x4f70 -> :sswitch_6
        0x5104 -> :sswitch_5
        0x516b -> :sswitch_4
        0x516d -> :sswitch_3
        0x5341 -> :sswitch_2
        0x5343 -> :sswitch_7
        0x53c3 -> :sswitch_b
        0x56d8 -> :sswitch_1
        0x58f9 -> :sswitch_d
        0x62fe -> :sswitch_2
        0x634c -> :sswitch_4
        0x67d2 -> :sswitch_c
        0x7396 -> :sswitch_a
        0x767e -> :sswitch_6
        0x8086 -> :sswitch_1
        0x824c -> :sswitch_0
        0x8cb3 -> :sswitch_9
        0x9678 -> :sswitch_3
        0x96f6 -> :sswitch_e
    .end sparse-switch
.end method

.method public static getISOComment(I)Ljava/lang/String;
    .locals 2

    if-ltz p0, :cond_1

    const v0, 0x10ffff

    if-le p0, v0, :cond_0

    goto :goto_0

    .line 4078
    :cond_0
    sget-object v0, Lcom/ibm/icu/impl/UCharacterName;->INSTANCE:Lcom/ibm/icu/impl/UCharacterName;

    const/4 v1, 0x4

    invoke-virtual {v0, p0, v1}, Lcom/ibm/icu/impl/UCharacterName;->getGroupName(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getIntPropertyMaxValue(I)I
    .locals 1

    .line 5389
    sget-object v0, Lcom/ibm/icu/impl/UCharacterProperty;->INSTANCE:Lcom/ibm/icu/impl/UCharacterProperty;

    invoke-virtual {v0, p0}, Lcom/ibm/icu/impl/UCharacterProperty;->getIntPropertyMaxValue(I)I

    move-result p0

    return p0
.end method

.method public static getIntPropertyMinValue(I)I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public static getIntPropertyValue(II)I
    .locals 1

    .line 5297
    sget-object v0, Lcom/ibm/icu/impl/UCharacterProperty;->INSTANCE:Lcom/ibm/icu/impl/UCharacterProperty;

    invoke-virtual {v0, p0, p1}, Lcom/ibm/icu/impl/UCharacterProperty;->getIntPropertyValue(II)I

    move-result p0

    return p0
.end method

.method public static getMirror(I)I
    .locals 1

    .line 3879
    sget-object v0, Lcom/ibm/icu/impl/UBiDiProps;->INSTANCE:Lcom/ibm/icu/impl/UBiDiProps;

    invoke-virtual {v0, p0}, Lcom/ibm/icu/impl/UBiDiProps;->getMirror(I)I

    move-result p0

    return p0
.end method

.method public static getName(I)Ljava/lang/String;
    .locals 2

    .line 3979
    sget-object v0, Lcom/ibm/icu/impl/UCharacterName;->INSTANCE:Lcom/ibm/icu/impl/UCharacterName;

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Lcom/ibm/icu/impl/UCharacterName;->getName(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 3990
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    .line 3991
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->getName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3994
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 3995
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 3996
    invoke-static {p0, v1}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result v2

    if-eqz v1, :cond_1

    .line 3997
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3998
    :cond_1
    invoke-static {v2}, Lcom/ibm/icu/lang/UCharacter;->getName(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3995
    invoke-static {v2}, Lcom/ibm/icu/text/UTF16;->getCharCount(I)I

    move-result v2

    add-int/2addr v1, v2

    goto :goto_0

    .line 4000
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getName1_0(I)Ljava/lang/String;
    .locals 2

    .line 4016
    sget-object v0, Lcom/ibm/icu/impl/UCharacterName;->INSTANCE:Lcom/ibm/icu/impl/UCharacterName;

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1}, Lcom/ibm/icu/impl/UCharacterName;->getName(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getName1_0Iterator()Lcom/ibm/icu/util/ValueIterator;
    .locals 3

    .line 5129
    new-instance v0, Lcom/ibm/icu/lang/UCharacterNameIterator;

    sget-object v1, Lcom/ibm/icu/impl/UCharacterName;->INSTANCE:Lcom/ibm/icu/impl/UCharacterName;

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/ibm/icu/lang/UCharacterNameIterator;-><init>(Lcom/ibm/icu/impl/UCharacterName;I)V

    return-object v0
.end method

.method public static getNameAlias(I)Ljava/lang/String;
    .locals 2

    .line 4055
    sget-object v0, Lcom/ibm/icu/impl/UCharacterName;->INSTANCE:Lcom/ibm/icu/impl/UCharacterName;

    const/4 v1, 0x3

    invoke-virtual {v0, p0, v1}, Lcom/ibm/icu/impl/UCharacterName;->getName(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getNameIterator()Lcom/ibm/icu/util/ValueIterator;
    .locals 3

    .line 5105
    new-instance v0, Lcom/ibm/icu/lang/UCharacterNameIterator;

    sget-object v1, Lcom/ibm/icu/impl/UCharacterName;->INSTANCE:Lcom/ibm/icu/impl/UCharacterName;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/ibm/icu/lang/UCharacterNameIterator;-><init>(Lcom/ibm/icu/impl/UCharacterName;I)V

    return-object v0
.end method

.method public static getNumericValue(I)I
    .locals 1

    .line 3244
    sget-object v0, Lcom/ibm/icu/impl/UCharacterProperty;->INSTANCE:Lcom/ibm/icu/impl/UCharacterProperty;

    invoke-virtual {v0, p0}, Lcom/ibm/icu/impl/UCharacterProperty;->getNumericValue(I)I

    move-result p0

    return p0
.end method

.method public static getPropertyEnum(Ljava/lang/CharSequence;)I
    .locals 3

    .line 4211
    sget-object v0, Lcom/ibm/icu/impl/UPropertyAliases;->INSTANCE:Lcom/ibm/icu/impl/UPropertyAliases;

    invoke-virtual {v0, p0}, Lcom/ibm/icu/impl/UPropertyAliases;->getPropertyEnum(Ljava/lang/CharSequence;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    return v0

    .line 4213
    :cond_0
    new-instance v0, Lcom/ibm/icu/impl/IllegalIcuArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid name: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/ibm/icu/impl/IllegalIcuArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static getPropertyName(II)Ljava/lang/String;
    .locals 1

    .line 4185
    sget-object v0, Lcom/ibm/icu/impl/UPropertyAliases;->INSTANCE:Lcom/ibm/icu/impl/UPropertyAliases;

    invoke-virtual {v0, p0, p1}, Lcom/ibm/icu/impl/UPropertyAliases;->getPropertyName(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getPropertyValueEnum(ILjava/lang/CharSequence;)I
    .locals 2

    .line 4323
    sget-object v0, Lcom/ibm/icu/impl/UPropertyAliases;->INSTANCE:Lcom/ibm/icu/impl/UPropertyAliases;

    invoke-virtual {v0, p0, p1}, Lcom/ibm/icu/impl/UPropertyAliases;->getPropertyValueEnum(ILjava/lang/CharSequence;)I

    move-result p0

    const/4 v0, -0x1

    if-eq p0, v0, :cond_0

    return p0

    .line 4325
    :cond_0
    new-instance p0, Lcom/ibm/icu/impl/IllegalIcuArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid name: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ibm/icu/impl/IllegalIcuArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static getPropertyValueName(III)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x1002

    if-eq p0, v0, :cond_0

    const/16 v1, 0x1010

    if-eq p0, v1, :cond_0

    const/16 v1, 0x1011

    if-ne p0, v1, :cond_1

    .line 4270
    :cond_0
    invoke-static {v0}, Lcom/ibm/icu/lang/UCharacter;->getIntPropertyMinValue(I)I

    move-result v1

    if-lt p1, v1, :cond_1

    invoke-static {v0}, Lcom/ibm/icu/lang/UCharacter;->getIntPropertyMaxValue(I)I

    move-result v0

    if-gt p1, v0, :cond_1

    if-ltz p2, :cond_1

    const/4 v0, 0x2

    if-ge p2, v0, :cond_1

    .line 4281
    :try_start_0
    sget-object v0, Lcom/ibm/icu/impl/UPropertyAliases;->INSTANCE:Lcom/ibm/icu/impl/UPropertyAliases;

    invoke-virtual {v0, p0, p1, p2}, Lcom/ibm/icu/impl/UPropertyAliases;->getPropertyValueName(III)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0

    .line 4288
    :cond_1
    sget-object v0, Lcom/ibm/icu/impl/UPropertyAliases;->INSTANCE:Lcom/ibm/icu/impl/UPropertyAliases;

    invoke-virtual {v0, p0, p1, p2}, Lcom/ibm/icu/impl/UPropertyAliases;->getPropertyValueName(III)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getStringPropertyValue(III)Ljava/lang/String;
    .locals 1

    if-ltz p0, :cond_0

    const/16 v0, 0x39

    if-lt p0, v0, :cond_1

    :cond_0
    const/16 v0, 0x1000

    if-lt p0, v0, :cond_2

    const/16 v0, 0x1015

    if-ge p0, v0, :cond_2

    .line 5312
    :cond_1
    invoke-static {p1, p0}, Lcom/ibm/icu/lang/UCharacter;->getIntPropertyValue(II)I

    move-result p1

    invoke-static {p0, p1, p2}, Lcom/ibm/icu/lang/UCharacter;->getPropertyValueName(III)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    const/16 p2, 0x3000

    if-ne p0, p2, :cond_3

    .line 5316
    invoke-static {p1}, Lcom/ibm/icu/lang/UCharacter;->getUnicodeNumericValue(I)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    const/4 p2, 0x1

    packed-switch p0, :pswitch_data_0

    .line 5334
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Illegal Property Enum"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 5332
    :pswitch_0
    invoke-static {p1}, Lcom/ibm/icu/text/UTF16;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->toUpperCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 5331
    :pswitch_1
    invoke-static {p1}, Lcom/ibm/icu/lang/UCharacter;->getName1_0(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 5330
    :pswitch_2
    invoke-static {p1}, Lcom/ibm/icu/text/UTF16;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/ibm/icu/lang/UCharacter;->toTitleCase(Ljava/lang/String;Lcom/ibm/icu/text/BreakIterator;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 5329
    :pswitch_3
    invoke-static {p1}, Lcom/ibm/icu/lang/UCharacter;->toUpperCase(I)I

    move-result p0

    invoke-static {p0}, Lcom/ibm/icu/text/UTF16;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 5328
    :pswitch_4
    invoke-static {p1}, Lcom/ibm/icu/lang/UCharacter;->toTitleCase(I)I

    move-result p0

    invoke-static {p0}, Lcom/ibm/icu/text/UTF16;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 5327
    :pswitch_5
    invoke-static {p1}, Lcom/ibm/icu/lang/UCharacter;->toLowerCase(I)I

    move-result p0

    invoke-static {p0}, Lcom/ibm/icu/text/UTF16;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 5326
    :pswitch_6
    invoke-static {p1, p2}, Lcom/ibm/icu/lang/UCharacter;->foldCase(IZ)I

    move-result p0

    invoke-static {p0}, Lcom/ibm/icu/text/UTF16;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 5325
    :pswitch_7
    invoke-static {p1}, Lcom/ibm/icu/lang/UCharacter;->getName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 5324
    :pswitch_8
    invoke-static {p1}, Lcom/ibm/icu/text/UTF16;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->toLowerCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 5321
    :pswitch_9
    invoke-static {p1}, Lcom/ibm/icu/lang/UCharacter;->getISOComment(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 5323
    :pswitch_a
    invoke-static {p1}, Lcom/ibm/icu/text/UTF16;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p2}, Lcom/ibm/icu/lang/UCharacter;->foldCase(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 5322
    :pswitch_b
    invoke-static {p1}, Lcom/ibm/icu/lang/UCharacter;->getMirror(I)I

    move-result p0

    invoke-static {p0}, Lcom/ibm/icu/text/UTF16;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 5320
    :pswitch_c
    invoke-static {p1}, Lcom/ibm/icu/lang/UCharacter;->getAge(I)Lcom/ibm/icu/util/VersionInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/ibm/icu/util/VersionInfo;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x4000
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static getType(I)I
    .locals 1

    .line 3299
    sget-object v0, Lcom/ibm/icu/impl/UCharacterProperty;->INSTANCE:Lcom/ibm/icu/impl/UCharacterProperty;

    invoke-virtual {v0, p0}, Lcom/ibm/icu/impl/UCharacterProperty;->getType(I)I

    move-result p0

    return p0
.end method

.method public static getTypeIterator()Lcom/ibm/icu/util/RangeValueIterator;
    .locals 1

    .line 5047
    new-instance v0, Lcom/ibm/icu/lang/UCharacter$UCharacterTypeIterator;

    invoke-direct {v0}, Lcom/ibm/icu/lang/UCharacter$UCharacterTypeIterator;-><init>()V

    return-object v0
.end method

.method public static getUnicodeNumericValue(I)D
    .locals 2

    .line 3265
    sget-object v0, Lcom/ibm/icu/impl/UCharacterProperty;->INSTANCE:Lcom/ibm/icu/impl/UCharacterProperty;

    invoke-virtual {v0, p0}, Lcom/ibm/icu/impl/UCharacterProperty;->getUnicodeNumericValue(I)D

    move-result-wide v0

    return-wide v0
.end method

.method public static getUnicodeVersion()Lcom/ibm/icu/util/VersionInfo;
    .locals 1

    .line 3963
    sget-object v0, Lcom/ibm/icu/impl/UCharacterProperty;->INSTANCE:Lcom/ibm/icu/impl/UCharacterProperty;

    iget-object v0, v0, Lcom/ibm/icu/impl/UCharacterProperty;->m_unicodeVersion_:Lcom/ibm/icu/util/VersionInfo;

    return-object v0
.end method

.method public static hasBinaryProperty(II)Z
    .locals 1

    .line 5204
    sget-object v0, Lcom/ibm/icu/impl/UCharacterProperty;->INSTANCE:Lcom/ibm/icu/impl/UCharacterProperty;

    invoke-virtual {v0, p0, p1}, Lcom/ibm/icu/impl/UCharacterProperty;->hasBinaryProperty(II)Z

    move-result p0

    return p0
.end method

.method public static isBMP(I)Z
    .locals 1

    if-ltz p0, :cond_0

    const v0, 0xffff

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isBaseForm(I)Z
    .locals 2

    .line 3819
    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->getType(I)I

    move-result p0

    const/4 v0, 0x1

    const/16 v1, 0x9

    if-eq p0, v1, :cond_1

    const/16 v1, 0xb

    if-eq p0, v1, :cond_1

    const/16 v1, 0xa

    if-eq p0, v1, :cond_1

    if-eq p0, v0, :cond_1

    const/4 v1, 0x2

    if-eq p0, v1, :cond_1

    const/4 v1, 0x3

    if-eq p0, v1, :cond_1

    const/4 v1, 0x4

    if-eq p0, v1, :cond_1

    const/4 v1, 0x5

    if-eq p0, v1, :cond_1

    const/4 v1, 0x6

    if-eq p0, v1, :cond_1

    const/4 v1, 0x7

    if-eq p0, v1, :cond_1

    const/16 v1, 0x8

    if-ne p0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0
.end method

.method public static isDefined(I)Z
    .locals 0

    .line 3315
    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->getType(I)I

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isDigit(I)Z
    .locals 1

    .line 3332
    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->getType(I)I

    move-result p0

    const/16 v0, 0x9

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isHighSurrogate(C)Z
    .locals 1

    const v0, 0xd800

    if-lt p0, v0, :cond_0

    const v0, 0xdbff

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isISOControl(I)Z
    .locals 1

    if-ltz p0, :cond_1

    const/16 v0, 0x9f

    if-gt p0, v0, :cond_1

    const/16 v0, 0x1f

    if-le p0, v0, :cond_0

    const/16 v0, 0x7f

    if-lt p0, v0, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isIdentifierIgnorable(I)Z
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/16 v2, 0x9f

    if-gt p0, v2, :cond_3

    .line 3632
    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->isISOControl(I)Z

    move-result v2

    if-eqz v2, :cond_1

    const/16 v2, 0x9

    if-lt p0, v2, :cond_0

    const/16 v2, 0xd

    if-le p0, v2, :cond_1

    :cond_0
    const/16 v2, 0x1c

    if-lt p0, v2, :cond_2

    const/16 v2, 0x1f

    if-le p0, v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :cond_2
    :goto_0
    return v0

    .line 3636
    :cond_3
    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->getType(I)I

    move-result p0

    const/16 v2, 0x10

    if-ne p0, v2, :cond_4

    goto :goto_1

    :cond_4
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method public static isJavaIdentifierPart(I)Z
    .locals 0

    int-to-char p0, p0

    .line 3433
    invoke-static {p0}, Ljava/lang/Character;->isJavaIdentifierPart(C)Z

    move-result p0

    return p0
.end method

.method public static isJavaIdentifierStart(I)Z
    .locals 0

    int-to-char p0, p0

    .line 3421
    invoke-static {p0}, Ljava/lang/Character;->isJavaIdentifierStart(C)Z

    move-result p0

    return p0
.end method

.method public static isJavaLetter(I)Z
    .locals 0

    .line 3397
    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->isJavaIdentifierStart(I)Z

    move-result p0

    return p0
.end method

.method public static isJavaLetterOrDigit(I)Z
    .locals 0

    .line 3409
    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->isJavaIdentifierPart(I)Z

    move-result p0

    return p0
.end method

.method public static isLegal(I)Z
    .locals 3

    const/4 v0, 0x0

    if-gez p0, :cond_0

    return v0

    :cond_0
    const v1, 0xd800

    const/4 v2, 0x1

    if-ge p0, v1, :cond_1

    return v2

    :cond_1
    const v1, 0xdfff

    if-gt p0, v1, :cond_2

    return v0

    .line 3920
    :cond_2
    invoke-static {p0}, Lcom/ibm/icu/impl/UCharacterUtility;->isNonCharacter(I)Z

    move-result v1

    if-eqz v1, :cond_3

    return v0

    :cond_3
    const v1, 0x10ffff

    if-gt p0, v1, :cond_4

    const/4 v0, 0x1

    :cond_4
    return v0
.end method

.method public static isLegal(Ljava/lang/String;)Z
    .locals 6

    .line 3941
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x1

    if-ge v2, v0, :cond_2

    .line 3945
    invoke-static {p0, v2}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result v4

    .line 3946
    invoke-static {v4}, Lcom/ibm/icu/lang/UCharacter;->isLegal(I)Z

    move-result v5

    if-nez v5, :cond_0

    return v1

    .line 3949
    :cond_0
    invoke-static {v4}, Lcom/ibm/icu/lang/UCharacter;->isSupplementary(I)Z

    move-result v4

    if-eqz v4, :cond_1

    add-int/lit8 v2, v2, 0x1

    :cond_1
    add-int/2addr v2, v3

    goto :goto_0

    :cond_2
    return v3
.end method

.method public static isLetter(I)Z
    .locals 1

    .line 3361
    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->getType(I)I

    move-result p0

    const/4 v0, 0x1

    shl-int p0, v0, p0

    and-int/lit8 p0, p0, 0x3e

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isLetterOrDigit(I)Z
    .locals 1

    .line 3379
    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->getType(I)I

    move-result p0

    const/4 v0, 0x1

    shl-int p0, v0, p0

    and-int/lit16 p0, p0, 0x23e

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isLowSurrogate(C)Z
    .locals 1

    const v0, 0xdc00

    if-lt p0, v0, :cond_0

    const v0, 0xdfff

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isLowerCase(I)Z
    .locals 1

    .line 3452
    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->getType(I)I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isMirrored(I)Z
    .locals 1

    .line 3860
    sget-object v0, Lcom/ibm/icu/impl/UBiDiProps;->INSTANCE:Lcom/ibm/icu/impl/UBiDiProps;

    invoke-virtual {v0, p0}, Lcom/ibm/icu/impl/UBiDiProps;->isMirrored(I)Z

    move-result p0

    return p0
.end method

.method public static isPrintable(I)Z
    .locals 1

    .line 3799
    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->getType(I)I

    move-result p0

    if-eqz p0, :cond_0

    const/16 v0, 0xf

    if-eq p0, v0, :cond_0

    const/16 v0, 0x10

    if-eq p0, v0, :cond_0

    const/16 v0, 0x11

    if-eq p0, v0, :cond_0

    const/16 v0, 0x12

    if-eq p0, v0, :cond_0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isSpace(I)Z
    .locals 1

    const/16 v0, 0x20

    if-gt p0, v0, :cond_1

    if-eq p0, v0, :cond_0

    const/16 v0, 0x9

    if-eq p0, v0, :cond_0

    const/16 v0, 0xa

    if-eq p0, v0, :cond_0

    const/16 v0, 0xc

    if-eq p0, v0, :cond_0

    const/16 v0, 0xd

    if-ne p0, v0, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isSpaceChar(I)Z
    .locals 1

    .line 3509
    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->getType(I)I

    move-result p0

    const/4 v0, 0x1

    shl-int p0, v0, p0

    and-int/lit16 p0, p0, 0x7000

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isSupplementary(I)Z
    .locals 1

    const/high16 v0, 0x10000

    if-lt p0, v0, :cond_0

    const v0, 0x10ffff

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static final isSupplementaryCodePoint(I)Z
    .locals 1

    const/high16 v0, 0x10000

    if-lt p0, v0, :cond_0

    const v0, 0x10ffff

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static final isSurrogatePair(CC)Z
    .locals 0

    .line 5515
    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->isHighSurrogate(C)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {p1}, Lcom/ibm/icu/lang/UCharacter;->isLowSurrogate(C)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isTitleCase(I)Z
    .locals 1

    .line 3531
    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->getType(I)I

    move-result p0

    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isUAlphabetic(I)Z
    .locals 1

    const/4 v0, 0x0

    .line 5216
    invoke-static {p0, v0}, Lcom/ibm/icu/lang/UCharacter;->hasBinaryProperty(II)Z

    move-result p0

    return p0
.end method

.method public static isULowercase(I)Z
    .locals 1

    const/16 v0, 0x16

    .line 5228
    invoke-static {p0, v0}, Lcom/ibm/icu/lang/UCharacter;->hasBinaryProperty(II)Z

    move-result p0

    return p0
.end method

.method public static isUUppercase(I)Z
    .locals 1

    const/16 v0, 0x1e

    .line 5240
    invoke-static {p0, v0}, Lcom/ibm/icu/lang/UCharacter;->hasBinaryProperty(II)Z

    move-result p0

    return p0
.end method

.method public static isUWhiteSpace(I)Z
    .locals 1

    const/16 v0, 0x1f

    .line 5253
    invoke-static {p0, v0}, Lcom/ibm/icu/lang/UCharacter;->hasBinaryProperty(II)Z

    move-result p0

    return p0
.end method

.method public static isUnicodeIdentifierPart(I)Z
    .locals 3

    .line 3565
    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->getType(I)I

    move-result v0

    const/4 v1, 0x1

    shl-int v0, v1, v0

    const v2, 0x40077e

    and-int/2addr v0, v2

    if-nez v0, :cond_1

    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->isIdentifierIgnorable(I)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method

.method public static isUnicodeIdentifierStart(I)Z
    .locals 1

    .line 3603
    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->getType(I)I

    move-result p0

    const/4 v0, 0x1

    shl-int p0, v0, p0

    and-int/lit16 p0, p0, 0x43e

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isUpperCase(I)Z
    .locals 1

    .line 3659
    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->getType(I)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static final isValidCodePoint(I)Z
    .locals 1

    if-ltz p0, :cond_0

    const v0, 0x10ffff

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isWhitespace(I)Z
    .locals 2

    .line 3488
    invoke-static {p0}, Lcom/ibm/icu/lang/UCharacter;->getType(I)I

    move-result v0

    const/4 v1, 0x1

    shl-int v0, v1, v0

    and-int/lit16 v0, v0, 0x7000

    if-eqz v0, :cond_0

    const/16 v0, 0xa0

    if-eq p0, v0, :cond_0

    const/16 v0, 0x2007

    if-eq p0, v0, :cond_0

    const/16 v0, 0x202f

    if-ne p0, v0, :cond_3

    :cond_0
    const/16 v0, 0x9

    if-lt p0, v0, :cond_1

    const/16 v0, 0xd

    if-le p0, v0, :cond_3

    :cond_1
    const/16 v0, 0x1c

    if-lt p0, v0, :cond_2

    const/16 v0, 0x1f

    if-gt p0, v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :cond_3
    :goto_0
    return v1
.end method

.method public static offsetByCodePoints(Ljava/lang/CharSequence;II)I
    .locals 7

    if-ltz p1, :cond_8

    .line 5837
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-gt p1, v0, :cond_8

    const v0, 0xdbff

    const v1, 0xd800

    const v2, 0xdfff

    const v3, 0xdc00

    if-gez p2, :cond_3

    :cond_0
    add-int/lit8 p2, p2, 0x1

    if-gtz p2, :cond_7

    add-int/lit8 p1, p1, -0x1

    .line 5844
    invoke-interface {p0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    :cond_1
    if-lt v4, v3, :cond_0

    if-gt v4, v2, :cond_0

    if-lez p1, :cond_0

    add-int/lit8 p1, p1, -0x1

    .line 5846
    invoke-interface {p0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    if-lt v4, v1, :cond_2

    if-le v4, v0, :cond_1

    :cond_2
    add-int/lit8 p2, p2, 0x1

    if-lez p2, :cond_1

    add-int/lit8 p1, p1, 0x1

    return p1

    .line 5855
    :cond_3
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v4

    :goto_0
    add-int/lit8 p2, p2, -0x1

    if-ltz p2, :cond_7

    add-int/lit8 v5, p1, 0x1

    .line 5857
    invoke-interface {p0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p1

    :goto_1
    if-lt p1, v1, :cond_6

    if-gt p1, v0, :cond_6

    if-ge v5, v4, :cond_6

    add-int/lit8 p1, v5, 0x1

    .line 5859
    invoke-interface {p0, v5}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    if-lt v5, v3, :cond_4

    if-le v5, v2, :cond_5

    :cond_4
    add-int/lit8 p2, p2, -0x1

    if-gez p2, :cond_5

    add-int/lit8 p1, p1, -0x1

    return p1

    :cond_5
    move v6, v5

    move v5, p1

    move p1, v6

    goto :goto_1

    :cond_6
    move p1, v5

    goto :goto_0

    :cond_7
    return p1

    .line 5838
    :cond_8
    new-instance p2, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "index ( "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ") out of range 0, "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    goto :goto_3

    :goto_2
    throw p2

    :goto_3
    goto :goto_2
.end method

.method public static offsetByCodePoints([CIIII)I
    .locals 7

    add-int/2addr p2, p1

    const-string v0, "index ( "

    if-ltz p1, :cond_a

    if-lt p2, p1, :cond_a

    .line 5891
    array-length v1, p0

    if-gt p2, v1, :cond_a

    if-lt p3, p1, :cond_a

    if-gt p3, p2, :cond_a

    const v1, 0xdbff

    const v2, 0xdfff

    const v3, 0xd800

    const-string v4, ")"

    const v5, 0xdc00

    if-gez p4, :cond_4

    :cond_0
    add-int/lit8 p4, p4, 0x1

    if-gtz p4, :cond_9

    add-int/lit8 p3, p3, -0x1

    .line 5900
    aget-char p2, p0, p3

    if-lt p3, p1, :cond_3

    :cond_1
    if-lt p2, v5, :cond_0

    if-gt p2, v2, :cond_0

    if-le p3, p1, :cond_0

    add-int/lit8 p3, p3, -0x1

    .line 5907
    aget-char p2, p0, p3

    if-lt p2, v3, :cond_2

    if-le p2, v1, :cond_1

    :cond_2
    add-int/lit8 p4, p4, 0x1

    if-lez p4, :cond_1

    add-int/lit8 p3, p3, 0x1

    return p3

    .line 5902
    :cond_3
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ") < start ("

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    :goto_0
    add-int/lit8 p4, p4, -0x1

    if-ltz p4, :cond_9

    add-int/lit8 p1, p3, 0x1

    .line 5917
    aget-char p3, p0, p3

    if-gt p1, p2, :cond_8

    :goto_1
    if-lt p3, v3, :cond_7

    if-gt p3, v1, :cond_7

    if-ge p1, p2, :cond_7

    add-int/lit8 p3, p1, 0x1

    .line 5924
    aget-char p1, p0, p1

    if-lt p1, v5, :cond_5

    if-le p1, v2, :cond_6

    :cond_5
    add-int/lit8 p4, p4, -0x1

    if-gez p4, :cond_6

    add-int/lit8 p3, p3, -0x1

    return p3

    :cond_6
    move v6, p3

    move p3, p1

    move p1, v6

    goto :goto_1

    :cond_7
    move p3, p1

    goto :goto_0

    .line 5919
    :cond_8
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ") > limit ("

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_9
    return p3

    .line 5892
    :cond_a
    new-instance p4, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ") out of range "

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " in array 0, "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p0, p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p4, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    goto :goto_3

    :goto_2
    throw p4

    :goto_3
    goto :goto_2
.end method

.method public static final toChars(I[CI)I
    .locals 2

    if-ltz p0, :cond_1

    const/high16 v0, 0x10000

    const/4 v1, 0x1

    if-ge p0, v0, :cond_0

    int-to-char p0, p0

    .line 5708
    aput-char p0, p1, p2

    return v1

    :cond_0
    const v0, 0x10ffff

    if-gt p0, v0, :cond_1

    .line 5712
    invoke-static {p0}, Lcom/ibm/icu/text/UTF16;->getLeadSurrogate(I)C

    move-result v0

    aput-char v0, p1, p2

    add-int/2addr p2, v1

    .line 5713
    invoke-static {p0}, Lcom/ibm/icu/text/UTF16;->getTrailSurrogate(I)C

    move-result p0

    aput-char p0, p1, p2

    const/4 p0, 0x2

    return p0

    .line 5717
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public static final toChars(I)[C
    .locals 4

    if-ltz p0, :cond_1

    const/high16 v0, 0x10000

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ge p0, v0, :cond_0

    new-array v0, v2, [C

    int-to-char p0, p0

    aput-char p0, v0, v1

    return-object v0

    :cond_0
    const v0, 0x10ffff

    if-gt p0, v0, :cond_1

    const/4 v0, 0x2

    new-array v0, v0, [C

    .line 5734
    invoke-static {p0}, Lcom/ibm/icu/text/UTF16;->getLeadSurrogate(I)C

    move-result v3

    aput-char v3, v0, v1

    invoke-static {p0}, Lcom/ibm/icu/text/UTF16;->getTrailSurrogate(I)C

    move-result p0

    aput-char p0, v0, v2

    return-object v0

    .line 5740
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public static final toCodePoint(CC)I
    .locals 0

    .line 5540
    invoke-static {p0, p1}, Lcom/ibm/icu/impl/UCharacterProperty;->getRawSupplementary(CC)I

    move-result p0

    return p0
.end method

.method public static toLowerCase(I)I
    .locals 1

    .line 3682
    sget-object v0, Lcom/ibm/icu/impl/UCaseProps;->INSTANCE:Lcom/ibm/icu/impl/UCaseProps;

    invoke-virtual {v0, p0}, Lcom/ibm/icu/impl/UCaseProps;->tolower(I)I

    move-result p0

    return p0
.end method

.method public static toLowerCase(Lcom/ibm/icu/util/ULocale;Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 4613
    new-instance v6, Lcom/ibm/icu/lang/UCharacter$StringContextIterator;

    invoke-direct {v6, p1}, Lcom/ibm/icu/lang/UCharacter$StringContextIterator;-><init>(Ljava/lang/String;)V

    .line 4614
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-direct {v7, p1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 p1, 0x1

    new-array p1, p1, [I

    if-nez p0, :cond_0

    .line 4619
    invoke-static {}, Lcom/ibm/icu/util/ULocale;->getDefault()Lcom/ibm/icu/util/ULocale;

    move-result-object p0

    :cond_0
    const/4 v0, 0x0

    aput v0, p1, v0

    .line 4623
    :goto_0
    invoke-virtual {v6}, Lcom/ibm/icu/lang/UCharacter$StringContextIterator;->nextCaseMapCP()I

    move-result v1

    if-ltz v1, :cond_3

    .line 4624
    sget-object v0, Lcom/ibm/icu/impl/UCaseProps;->INSTANCE:Lcom/ibm/icu/impl/UCaseProps;

    move-object v2, v6

    move-object v3, v7

    move-object v4, p0

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Lcom/ibm/icu/impl/UCaseProps;->toFullLower(ILcom/ibm/icu/impl/UCaseProps$ContextIterator;Ljava/lang/StringBuilder;Lcom/ibm/icu/util/ULocale;[I)I

    move-result v0

    if-gez v0, :cond_1

    xor-int/lit8 v0, v0, -0x1

    goto :goto_1

    :cond_1
    const/16 v1, 0x1f

    if-gt v0, v1, :cond_2

    goto :goto_0

    .line 4635
    :cond_2
    :goto_1
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 4637
    :cond_3
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toLowerCase(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 4516
    invoke-static {}, Lcom/ibm/icu/util/ULocale;->getDefault()Lcom/ibm/icu/util/ULocale;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/ibm/icu/lang/UCharacter;->toLowerCase(Lcom/ibm/icu/util/ULocale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toLowerCase(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 4601
    invoke-static {p0}, Lcom/ibm/icu/util/ULocale;->forLocale(Ljava/util/Locale;)Lcom/ibm/icu/util/ULocale;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/ibm/icu/lang/UCharacter;->toLowerCase(Lcom/ibm/icu/util/ULocale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toString(I)Ljava/lang/String;
    .locals 2

    if-ltz p0, :cond_2

    const v0, 0x10ffff

    if-le p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x10000

    if-ge p0, v0, :cond_1

    int-to-char p0, p0

    .line 3705
    invoke-static {p0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3708
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 3709
    invoke-static {p0}, Lcom/ibm/icu/text/UTF16;->getLeadSurrogate(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 3710
    invoke-static {p0}, Lcom/ibm/icu/text/UTF16;->getTrailSurrogate(I)C

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 3711
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static toTitleCase(I)I
    .locals 1

    .line 3735
    sget-object v0, Lcom/ibm/icu/impl/UCaseProps;->INSTANCE:Lcom/ibm/icu/impl/UCaseProps;

    invoke-virtual {v0, p0}, Lcom/ibm/icu/impl/UCaseProps;->totitle(I)I

    move-result p0

    return p0
.end method

.method public static toTitleCase(Lcom/ibm/icu/util/ULocale;Ljava/lang/String;Lcom/ibm/icu/text/BreakIterator;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 4686
    invoke-static {p0, p1, p2, v0}, Lcom/ibm/icu/lang/UCharacter;->toTitleCase(Lcom/ibm/icu/util/ULocale;Ljava/lang/String;Lcom/ibm/icu/text/BreakIterator;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toTitleCase(Lcom/ibm/icu/util/ULocale;Ljava/lang/String;Lcom/ibm/icu/text/BreakIterator;I)Ljava/lang/String;
    .locals 20

    move-object/from16 v0, p1

    move/from16 v1, p3

    .line 4714
    new-instance v8, Lcom/ibm/icu/lang/UCharacter$StringContextIterator;

    invoke-direct {v8, v0}, Lcom/ibm/icu/lang/UCharacter$StringContextIterator;-><init>(Ljava/lang/String;)V

    .line 4715
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-direct {v9, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v10, 0x1

    new-array v11, v10, [I

    .line 4717
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v12

    if-nez p0, :cond_0

    .line 4720
    invoke-static {}, Lcom/ibm/icu/util/ULocale;->getDefault()Lcom/ibm/icu/util/ULocale;

    move-result-object v2

    move-object v13, v2

    goto :goto_0

    :cond_0
    move-object/from16 v13, p0

    :goto_0
    const/4 v14, 0x0

    aput v14, v11, v14

    if-nez p2, :cond_1

    .line 4725
    invoke-static {v13}, Lcom/ibm/icu/text/BreakIterator;->getWordInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/BreakIterator;

    move-result-object v2

    move-object v15, v2

    goto :goto_1

    :cond_1
    move-object/from16 v15, p2

    .line 4727
    :goto_1
    invoke-virtual {v15, v0}, Lcom/ibm/icu/text/BreakIterator;->setText(Ljava/lang/String;)V

    .line 4731
    invoke-virtual {v13}, Lcom/ibm/icu/util/ULocale;->getLanguage()Ljava/lang/String;

    move-result-object v2

    const-string v3, "nl"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    const/4 v2, 0x0

    const/4 v3, 0x1

    :goto_2
    if-ge v2, v12, :cond_11

    if-eqz v3, :cond_2

    .line 4743
    invoke-virtual {v15}, Lcom/ibm/icu/text/BreakIterator;->first()I

    move-result v3

    const/16 v17, 0x0

    goto :goto_3

    .line 4745
    :cond_2
    invoke-virtual {v15}, Lcom/ibm/icu/text/BreakIterator;->next()I

    move-result v4

    move/from16 v17, v3

    move v3, v4

    :goto_3
    const/4 v4, -0x1

    if-eq v3, v4, :cond_4

    if-le v3, v12, :cond_3

    goto :goto_4

    :cond_3
    move v7, v3

    goto :goto_5

    :cond_4
    :goto_4
    move v7, v12

    :goto_5
    if-ge v2, v7, :cond_f

    .line 4766
    invoke-virtual {v8, v7}, Lcom/ibm/icu/lang/UCharacter$StringContextIterator;->setLimit(I)V

    .line 4767
    invoke-virtual {v8}, Lcom/ibm/icu/lang/UCharacter$StringContextIterator;->nextCaseMapCP()I

    move-result v3

    and-int/lit16 v4, v1, 0x200

    if-nez v4, :cond_7

    .line 4768
    sget-object v4, Lcom/ibm/icu/impl/UCaseProps;->INSTANCE:Lcom/ibm/icu/impl/UCaseProps;

    invoke-virtual {v4, v3}, Lcom/ibm/icu/impl/UCaseProps;->getType(I)I

    move-result v4

    if-nez v4, :cond_7

    .line 4771
    :goto_6
    invoke-virtual {v8}, Lcom/ibm/icu/lang/UCharacter$StringContextIterator;->nextCaseMapCP()I

    move-result v3

    if-ltz v3, :cond_5

    sget-object v4, Lcom/ibm/icu/impl/UCaseProps;->INSTANCE:Lcom/ibm/icu/impl/UCaseProps;

    invoke-virtual {v4, v3}, Lcom/ibm/icu/impl/UCaseProps;->getType(I)I

    move-result v4

    if-nez v4, :cond_5

    goto :goto_6

    .line 4772
    :cond_5
    invoke-virtual {v8}, Lcom/ibm/icu/lang/UCharacter$StringContextIterator;->getCPStart()I

    move-result v4

    if-ge v2, v4, :cond_6

    .line 4774
    invoke-virtual {v9, v0, v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    :cond_6
    move v2, v4

    :cond_7
    if-ge v2, v7, :cond_f

    .line 4783
    sget-object v2, Lcom/ibm/icu/impl/UCaseProps;->INSTANCE:Lcom/ibm/icu/impl/UCaseProps;

    move-object v4, v8

    move-object v5, v9

    move-object v6, v13

    move v14, v7

    move-object v7, v11

    invoke-virtual/range {v2 .. v7}, Lcom/ibm/icu/impl/UCaseProps;->toFullTitle(ILcom/ibm/icu/impl/UCaseProps$ContextIterator;Ljava/lang/StringBuilder;Lcom/ibm/icu/util/ULocale;[I)I

    move-result v2

    const/16 v7, 0x4a

    const/4 v6, 0x1

    :goto_7
    if-gez v2, :cond_8

    xor-int/lit8 v2, v2, -0x1

    .line 4790
    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    goto :goto_8

    :cond_8
    const/16 v3, 0x1f

    if-gt v2, v3, :cond_9

    goto :goto_8

    .line 4795
    :cond_9
    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    :goto_8
    and-int/lit16 v3, v1, 0x100

    const/16 v4, 0x49

    if-eqz v3, :cond_c

    .line 4801
    invoke-virtual {v8}, Lcom/ibm/icu/lang/UCharacter$StringContextIterator;->getCPLimit()I

    move-result v3

    if-ge v3, v14, :cond_b

    .line 4805
    invoke-virtual {v0, v3, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    if-eqz v16, :cond_a

    if-ne v2, v4, :cond_a

    const-string v2, "j"

    .line 4807
    invoke-virtual {v3, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 4808
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "J"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 4810
    :cond_a
    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4812
    :cond_b
    invoke-virtual {v8}, Lcom/ibm/icu/lang/UCharacter$StringContextIterator;->moveToLimit()V

    goto :goto_9

    .line 4814
    :cond_c
    invoke-virtual {v8}, Lcom/ibm/icu/lang/UCharacter$StringContextIterator;->nextCaseMapCP()I

    move-result v3

    if-ltz v3, :cond_10

    if-eqz v16, :cond_e

    if-eq v3, v7, :cond_d

    const/16 v5, 0x6a

    if-ne v3, v5, :cond_e

    :cond_d
    if-ne v2, v4, :cond_e

    if-ne v6, v10, :cond_e

    const/16 v2, 0x4a

    const/4 v6, 0x0

    goto :goto_7

    .line 4821
    :cond_e
    sget-object v2, Lcom/ibm/icu/impl/UCaseProps;->INSTANCE:Lcom/ibm/icu/impl/UCaseProps;

    move-object v4, v8

    move-object v5, v9

    move/from16 v18, v6

    move-object v6, v13

    const/16 v19, 0x4a

    move-object v7, v11

    invoke-virtual/range {v2 .. v7}, Lcom/ibm/icu/impl/UCaseProps;->toFullLower(ILcom/ibm/icu/impl/UCaseProps$ContextIterator;Ljava/lang/StringBuilder;Lcom/ibm/icu/util/ULocale;[I)I

    move-result v2

    move/from16 v6, v18

    const/16 v7, 0x4a

    goto :goto_7

    :cond_f
    move v14, v7

    :cond_10
    :goto_9
    move v2, v14

    move/from16 v3, v17

    const/4 v14, 0x0

    goto/16 :goto_2

    .line 4833
    :cond_11
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static toTitleCase(Ljava/lang/String;Lcom/ibm/icu/text/BreakIterator;)Ljava/lang/String;
    .locals 1

    .line 4539
    invoke-static {}, Lcom/ibm/icu/util/ULocale;->getDefault()Lcom/ibm/icu/util/ULocale;

    move-result-object v0

    invoke-static {v0, p0, p1}, Lcom/ibm/icu/lang/UCharacter;->toTitleCase(Lcom/ibm/icu/util/ULocale;Ljava/lang/String;Lcom/ibm/icu/text/BreakIterator;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toTitleCase(Ljava/util/Locale;Ljava/lang/String;Lcom/ibm/icu/text/BreakIterator;)Ljava/lang/String;
    .locals 0

    .line 4662
    invoke-static {p0}, Lcom/ibm/icu/util/ULocale;->forLocale(Ljava/util/Locale;)Lcom/ibm/icu/util/ULocale;

    move-result-object p0

    invoke-static {p0, p1, p2}, Lcom/ibm/icu/lang/UCharacter;->toTitleCase(Lcom/ibm/icu/util/ULocale;Ljava/lang/String;Lcom/ibm/icu/text/BreakIterator;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toUpperCase(I)I
    .locals 1

    .line 3758
    sget-object v0, Lcom/ibm/icu/impl/UCaseProps;->INSTANCE:Lcom/ibm/icu/impl/UCaseProps;

    invoke-virtual {v0, p0}, Lcom/ibm/icu/impl/UCaseProps;->toupper(I)I

    move-result p0

    return p0
.end method

.method public static toUpperCase(Lcom/ibm/icu/util/ULocale;Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 4564
    new-instance v6, Lcom/ibm/icu/lang/UCharacter$StringContextIterator;

    invoke-direct {v6, p1}, Lcom/ibm/icu/lang/UCharacter$StringContextIterator;-><init>(Ljava/lang/String;)V

    .line 4565
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-direct {v7, p1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 p1, 0x1

    new-array p1, p1, [I

    if-nez p0, :cond_0

    .line 4570
    invoke-static {}, Lcom/ibm/icu/util/ULocale;->getDefault()Lcom/ibm/icu/util/ULocale;

    move-result-object p0

    :cond_0
    const/4 v0, 0x0

    aput v0, p1, v0

    .line 4574
    :goto_0
    invoke-virtual {v6}, Lcom/ibm/icu/lang/UCharacter$StringContextIterator;->nextCaseMapCP()I

    move-result v1

    if-ltz v1, :cond_3

    .line 4575
    sget-object v0, Lcom/ibm/icu/impl/UCaseProps;->INSTANCE:Lcom/ibm/icu/impl/UCaseProps;

    move-object v2, v6

    move-object v3, v7

    move-object v4, p0

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Lcom/ibm/icu/impl/UCaseProps;->toFullUpper(ILcom/ibm/icu/impl/UCaseProps$ContextIterator;Ljava/lang/StringBuilder;Lcom/ibm/icu/util/ULocale;[I)I

    move-result v0

    if-gez v0, :cond_1

    xor-int/lit8 v0, v0, -0x1

    goto :goto_1

    :cond_1
    const/16 v1, 0x1f

    if-gt v0, v1, :cond_2

    goto :goto_0

    .line 4586
    :cond_2
    :goto_1
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 4588
    :cond_3
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toUpperCase(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 4504
    invoke-static {}, Lcom/ibm/icu/util/ULocale;->getDefault()Lcom/ibm/icu/util/ULocale;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/ibm/icu/lang/UCharacter;->toUpperCase(Lcom/ibm/icu/util/ULocale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toUpperCase(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 4552
    invoke-static {p0}, Lcom/ibm/icu/util/ULocale;->forLocale(Ljava/util/Locale;)Lcom/ibm/icu/util/ULocale;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/ibm/icu/lang/UCharacter;->toUpperCase(Lcom/ibm/icu/util/ULocale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
