.class public Lcom/ibm/icu/text/DecimalFormat;
.super Lcom/ibm/icu/text/NumberFormat;
.source "DecimalFormat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ibm/icu/text/DecimalFormat$AffixForCurrency;
    }
.end annotation


# static fields
.field private static final CURRENCY_SIGN:C = '\u00a4'

.field private static final CURRENCY_SIGN_COUNT_IN_ISO_FORMAT:I = 0x2

.field private static final CURRENCY_SIGN_COUNT_IN_PLURAL_FORMAT:I = 0x3

.field private static final CURRENCY_SIGN_COUNT_IN_SYMBOL_FORMAT:I = 0x1

.field static final DOUBLE_FRACTION_DIGITS:I = 0x154

.field static final DOUBLE_INTEGER_DIGITS:I = 0x135

.field static final MAX_SCIENTIFIC_INTEGER_DIGITS:I = 0x8

.field public static final PAD_AFTER_PREFIX:I = 0x1

.field public static final PAD_AFTER_SUFFIX:I = 0x3

.field public static final PAD_BEFORE_PREFIX:I = 0x0

.field public static final PAD_BEFORE_SUFFIX:I = 0x2

.field private static final PARSE_MAX_EXPONENT:I = 0x3e8

.field static final PATTERN_DECIMAL_SEPARATOR:C = '.'

.field static final PATTERN_DIGIT:C = '#'

.field static final PATTERN_EIGHT_DIGIT:C = '8'

.field static final PATTERN_EXPONENT:C = 'E'

.field static final PATTERN_FIVE_DIGIT:C = '5'

.field static final PATTERN_FOUR_DIGIT:C = '4'

.field static final PATTERN_GROUPING_SEPARATOR:C = ','

.field private static final PATTERN_MINUS:C = '-'

.field static final PATTERN_NINE_DIGIT:C = '9'

.field static final PATTERN_ONE_DIGIT:C = '1'

.field static final PATTERN_PAD_ESCAPE:C = '*'

.field private static final PATTERN_PERCENT:C = '%'

.field private static final PATTERN_PER_MILLE:C = '\u2030'

.field static final PATTERN_PLUS_SIGN:C = '+'

.field private static final PATTERN_SEPARATOR:C = ';'

.field static final PATTERN_SEVEN_DIGIT:C = '7'

.field static final PATTERN_SIGNIFICANT_DIGIT:C = '@'

.field static final PATTERN_SIX_DIGIT:C = '6'

.field static final PATTERN_THREE_DIGIT:C = '3'

.field static final PATTERN_TWO_DIGIT:C = '2'

.field static final PATTERN_ZERO_DIGIT:C = '0'

.field private static final QUOTE:C = '\''

.field private static final STATUS_INFINITE:I = 0x0

.field private static final STATUS_LENGTH:I = 0x3

.field private static final STATUS_POSITIVE:I = 0x1

.field private static final STATUS_UNDERFLOW:I = 0x2

.field private static final commaEquivalents:Lcom/ibm/icu/text/UnicodeSet;

.field static final currentSerialVersion:I = 0x3

.field private static final defaultGroupingSeparators:Lcom/ibm/icu/text/UnicodeSet;

.field private static final dotEquivalents:Lcom/ibm/icu/text/UnicodeSet;

.field private static epsilon:D = 1.0E-11

.field static final roundingIncrementEpsilon:D = 1.0E-9

.field private static final serialVersionUID:J = 0xbff0362d872303aL

.field private static final strictCommaEquivalents:Lcom/ibm/icu/text/UnicodeSet;

.field private static final strictDefaultGroupingSeparators:Lcom/ibm/icu/text/UnicodeSet;

.field private static final strictDotEquivalents:Lcom/ibm/icu/text/UnicodeSet;


# instance fields
.field private transient affixPatternsForCurrency:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/ibm/icu/text/DecimalFormat$AffixForCurrency;",
            ">;"
        }
    .end annotation
.end field

.field private attributes:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/text/FieldPosition;",
            ">;"
        }
    .end annotation
.end field

.field private currencyChoice:Ljava/text/ChoiceFormat;

.field private currencyPluralInfo:Lcom/ibm/icu/text/CurrencyPluralInfo;

.field private currencySignCount:I

.field private decimalSeparatorAlwaysShown:Z

.field private transient digitList:Lcom/ibm/icu/text/DigitList;

.field private exponentSignAlwaysShown:Z

.field private formatPattern:Ljava/lang/String;

.field private formatWidth:I

.field private groupingSize:B

.field private groupingSize2:B

.field private transient isReadyForParsing:Z

.field private mathContext:Lcom/ibm/icu/math/MathContext;

.field private maxSignificantDigits:I

.field private minExponentDigits:B

.field private minSignificantDigits:I

.field private multiplier:I

.field private negPrefixPattern:Ljava/lang/String;

.field private negSuffixPattern:Ljava/lang/String;

.field private negativePrefix:Ljava/lang/String;

.field private negativeSuffix:Ljava/lang/String;

.field private pad:C

.field private padPosition:I

.field private parseBigDecimal:Z

.field private posPrefixPattern:Ljava/lang/String;

.field private posSuffixPattern:Ljava/lang/String;

.field private positivePrefix:Ljava/lang/String;

.field private positiveSuffix:Ljava/lang/String;

.field private transient roundingDouble:D

.field private transient roundingDoubleReciprocal:D

.field private roundingIncrement:Ljava/math/BigDecimal;

.field private transient roundingIncrementICU:Lcom/ibm/icu/math/BigDecimal;

.field private roundingMode:I

.field private serialVersionOnStream:I

.field private style:I

.field private symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

.field private useExponentialNotation:Z

.field private useSignificantDigits:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1935
    new-instance v0, Lcom/ibm/icu/text/UnicodeSet;

    const/16 v1, 0xe

    new-array v1, v1, [I

    fill-array-data v1, :array_0

    invoke-direct {v0, v1}, Lcom/ibm/icu/text/UnicodeSet;-><init>([I)V

    invoke-virtual {v0}, Lcom/ibm/icu/text/UnicodeSet;->freeze()Lcom/ibm/icu/text/UnicodeSet;

    move-result-object v0

    sput-object v0, Lcom/ibm/icu/text/DecimalFormat;->dotEquivalents:Lcom/ibm/icu/text/UnicodeSet;

    .line 1945
    new-instance v0, Lcom/ibm/icu/text/UnicodeSet;

    const/16 v1, 0x10

    new-array v1, v1, [I

    fill-array-data v1, :array_1

    invoke-direct {v0, v1}, Lcom/ibm/icu/text/UnicodeSet;-><init>([I)V

    invoke-virtual {v0}, Lcom/ibm/icu/text/UnicodeSet;->freeze()Lcom/ibm/icu/text/UnicodeSet;

    move-result-object v0

    sput-object v0, Lcom/ibm/icu/text/DecimalFormat;->commaEquivalents:Lcom/ibm/icu/text/UnicodeSet;

    .line 1969
    new-instance v0, Lcom/ibm/icu/text/UnicodeSet;

    const/16 v1, 0xa

    new-array v2, v1, [I

    fill-array-data v2, :array_2

    invoke-direct {v0, v2}, Lcom/ibm/icu/text/UnicodeSet;-><init>([I)V

    invoke-virtual {v0}, Lcom/ibm/icu/text/UnicodeSet;->freeze()Lcom/ibm/icu/text/UnicodeSet;

    move-result-object v0

    sput-object v0, Lcom/ibm/icu/text/DecimalFormat;->strictDotEquivalents:Lcom/ibm/icu/text/UnicodeSet;

    .line 1977
    new-instance v0, Lcom/ibm/icu/text/UnicodeSet;

    new-array v1, v1, [I

    fill-array-data v1, :array_3

    invoke-direct {v0, v1}, Lcom/ibm/icu/text/UnicodeSet;-><init>([I)V

    invoke-virtual {v0}, Lcom/ibm/icu/text/UnicodeSet;->freeze()Lcom/ibm/icu/text/UnicodeSet;

    move-result-object v0

    sput-object v0, Lcom/ibm/icu/text/DecimalFormat;->strictCommaEquivalents:Lcom/ibm/icu/text/UnicodeSet;

    .line 1998
    new-instance v0, Lcom/ibm/icu/text/UnicodeSet;

    const/16 v1, 0x28

    new-array v1, v1, [I

    fill-array-data v1, :array_4

    invoke-direct {v0, v1}, Lcom/ibm/icu/text/UnicodeSet;-><init>([I)V

    invoke-virtual {v0}, Lcom/ibm/icu/text/UnicodeSet;->freeze()Lcom/ibm/icu/text/UnicodeSet;

    move-result-object v0

    sput-object v0, Lcom/ibm/icu/text/DecimalFormat;->defaultGroupingSeparators:Lcom/ibm/icu/text/UnicodeSet;

    .line 2023
    new-instance v0, Lcom/ibm/icu/text/UnicodeSet;

    const/16 v1, 0x26

    new-array v1, v1, [I

    fill-array-data v1, :array_5

    invoke-direct {v0, v1}, Lcom/ibm/icu/text/UnicodeSet;-><init>([I)V

    invoke-virtual {v0}, Lcom/ibm/icu/text/UnicodeSet;->freeze()Lcom/ibm/icu/text/UnicodeSet;

    move-result-object v0

    sput-object v0, Lcom/ibm/icu/text/DecimalFormat;->strictDefaultGroupingSeparators:Lcom/ibm/icu/text/UnicodeSet;

    return-void

    nop

    :array_0
    .array-data 4
        0x2e
        0x2e
        0x2024
        0x2024
        0x3002
        0x3002
        0xfe12
        0xfe12
        0xfe52
        0xfe52
        0xff0e
        0xff0e
        0xff61
        0xff61
    .end array-data

    :array_1
    .array-data 4
        0x2c
        0x2c
        0x60c
        0x60c
        0x66b
        0x66b
        0x3001
        0x3001
        0xfe10
        0xfe11
        0xfe50
        0xfe51
        0xff0c
        0xff0c
        0xff64
        0xff64
    .end array-data

    :array_2
    .array-data 4
        0x2e
        0x2e
        0x2024
        0x2024
        0xfe52
        0xfe52
        0xff0e
        0xff0e
        0xff61
        0xff61
    .end array-data

    :array_3
    .array-data 4
        0x2c
        0x2c
        0x66b
        0x66b
        0xfe10
        0xfe10
        0xfe50
        0xfe50
        0xff0c
        0xff0c
    .end array-data

    :array_4
    .array-data 4
        0x20
        0x20
        0x27
        0x27
        0x2c
        0x2c
        0x2e
        0x2e
        0xa0
        0xa0
        0x60c
        0x60c
        0x66b
        0x66c
        0x2000
        0x200a
        0x2018
        0x2019
        0x2024
        0x2024
        0x202f
        0x202f
        0x205f
        0x205f
        0x3000
        0x3002
        0xfe10
        0xfe12
        0xfe50
        0xfe52
        0xff07
        0xff07
        0xff0c
        0xff0c
        0xff0e
        0xff0e
        0xff61
        0xff61
        0xff64
        0xff64
    .end array-data

    :array_5
    .array-data 4
        0x20
        0x20
        0x27
        0x27
        0x2c
        0x2c
        0x2e
        0x2e
        0xa0
        0xa0
        0x66b
        0x66c
        0x2000
        0x200a
        0x2018
        0x2019
        0x2024
        0x2024
        0x202f
        0x202f
        0x205f
        0x205f
        0x3000
        0x3000
        0xfe10
        0xfe10
        0xfe50
        0xfe50
        0xfe52
        0xfe52
        0xff07
        0xff07
        0xff0c
        0xff0c
        0xff0e
        0xff0e
        0xff61
        0xff61
    .end array-data
.end method

.method public constructor <init>()V
    .locals 7

    .line 619
    invoke-direct {p0}, Lcom/ibm/icu/text/NumberFormat;-><init>()V

    .line 5021
    new-instance v0, Lcom/ibm/icu/text/DigitList;

    invoke-direct {v0}, Lcom/ibm/icu/text/DigitList;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    const-string v0, ""

    .line 5029
    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->positivePrefix:Ljava/lang/String;

    .line 5038
    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->positiveSuffix:Ljava/lang/String;

    const-string v1, "-"

    .line 5046
    iput-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->negativePrefix:Ljava/lang/String;

    .line 5055
    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->negativeSuffix:Ljava/lang/String;

    const/4 v1, 0x1

    .line 5118
    iput v1, p0, Lcom/ibm/icu/text/DecimalFormat;->multiplier:I

    const/4 v2, 0x3

    .line 5128
    iput-byte v2, p0, Lcom/ibm/icu/text/DecimalFormat;->groupingSize:B

    const/4 v3, 0x0

    .line 5136
    iput-byte v3, p0, Lcom/ibm/icu/text/DecimalFormat;->groupingSize2:B

    .line 5145
    iput-boolean v3, p0, Lcom/ibm/icu/text/DecimalFormat;->decimalSeparatorAlwaysShown:Z

    const/4 v4, 0x0

    .line 5156
    iput-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    .line 5164
    iput-boolean v3, p0, Lcom/ibm/icu/text/DecimalFormat;->useSignificantDigits:Z

    .line 5173
    iput v1, p0, Lcom/ibm/icu/text/DecimalFormat;->minSignificantDigits:I

    const/4 v1, 0x6

    .line 5182
    iput v1, p0, Lcom/ibm/icu/text/DecimalFormat;->maxSignificantDigits:I

    .line 5218
    iput-boolean v3, p0, Lcom/ibm/icu/text/DecimalFormat;->exponentSignAlwaysShown:Z

    .line 5231
    iput-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingIncrement:Ljava/math/BigDecimal;

    .line 5243
    iput-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingIncrementICU:Lcom/ibm/icu/math/BigDecimal;

    const-wide/16 v5, 0x0

    .line 5250
    iput-wide v5, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingDouble:D

    .line 5256
    iput-wide v5, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingDoubleReciprocal:D

    .line 5268
    iput v1, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingMode:I

    .line 5279
    new-instance v1, Lcom/ibm/icu/math/MathContext;

    invoke-direct {v1, v3, v3}, Lcom/ibm/icu/math/MathContext;-><init>(II)V

    iput-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->mathContext:Lcom/ibm/icu/math/MathContext;

    .line 5288
    iput v3, p0, Lcom/ibm/icu/text/DecimalFormat;->formatWidth:I

    const/16 v1, 0x20

    .line 5297
    iput-char v1, p0, Lcom/ibm/icu/text/DecimalFormat;->pad:C

    .line 5308
    iput v3, p0, Lcom/ibm/icu/text/DecimalFormat;->padPosition:I

    .line 5320
    iput-boolean v3, p0, Lcom/ibm/icu/text/DecimalFormat;->parseBigDecimal:Z

    .line 5346
    iput v2, p0, Lcom/ibm/icu/text/DecimalFormat;->serialVersionOnStream:I

    .line 5468
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->attributes:Ljava/util/ArrayList;

    .line 5485
    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->formatPattern:Ljava/lang/String;

    .line 5488
    iput v3, p0, Lcom/ibm/icu/text/DecimalFormat;->style:I

    .line 5496
    iput v3, p0, Lcom/ibm/icu/text/DecimalFormat;->currencySignCount:I

    .line 5549
    iput-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->affixPatternsForCurrency:Ljava/util/Set;

    .line 5553
    iput-boolean v3, p0, Lcom/ibm/icu/text/DecimalFormat;->isReadyForParsing:Z

    .line 5556
    iput-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->currencyPluralInfo:Lcom/ibm/icu/text/CurrencyPluralInfo;

    .line 620
    sget-object v0, Lcom/ibm/icu/util/ULocale$Category;->FORMAT:Lcom/ibm/icu/util/ULocale$Category;

    invoke-static {v0}, Lcom/ibm/icu/util/ULocale;->getDefault(Lcom/ibm/icu/util/ULocale$Category;)Lcom/ibm/icu/util/ULocale;

    move-result-object v0

    .line 621
    invoke-static {v0, v3}, Lcom/ibm/icu/text/DecimalFormat;->getPattern(Lcom/ibm/icu/util/ULocale;I)Ljava/lang/String;

    move-result-object v1

    .line 623
    new-instance v5, Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-direct {v5, v0}, Lcom/ibm/icu/text/DecimalFormatSymbols;-><init>(Lcom/ibm/icu/util/ULocale;)V

    iput-object v5, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    .line 624
    invoke-static {v0}, Lcom/ibm/icu/util/Currency;->getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/Currency;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/ibm/icu/text/DecimalFormat;->setCurrency(Lcom/ibm/icu/util/Currency;)V

    .line 625
    invoke-direct {p0, v1, v3}, Lcom/ibm/icu/text/DecimalFormat;->applyPatternWithoutExpandAffix(Ljava/lang/String;Z)V

    .line 626
    iget v1, p0, Lcom/ibm/icu/text/DecimalFormat;->currencySignCount:I

    if-ne v1, v2, :cond_0

    .line 627
    new-instance v1, Lcom/ibm/icu/text/CurrencyPluralInfo;

    invoke-direct {v1, v0}, Lcom/ibm/icu/text/CurrencyPluralInfo;-><init>(Lcom/ibm/icu/util/ULocale;)V

    iput-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->currencyPluralInfo:Lcom/ibm/icu/text/CurrencyPluralInfo;

    goto :goto_0

    .line 631
    :cond_0
    invoke-direct {p0, v4}, Lcom/ibm/icu/text/DecimalFormat;->expandAffixAdjustWidth(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 7

    .line 653
    invoke-direct {p0}, Lcom/ibm/icu/text/NumberFormat;-><init>()V

    .line 5021
    new-instance v0, Lcom/ibm/icu/text/DigitList;

    invoke-direct {v0}, Lcom/ibm/icu/text/DigitList;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    const-string v0, ""

    .line 5029
    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->positivePrefix:Ljava/lang/String;

    .line 5038
    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->positiveSuffix:Ljava/lang/String;

    const-string v1, "-"

    .line 5046
    iput-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->negativePrefix:Ljava/lang/String;

    .line 5055
    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->negativeSuffix:Ljava/lang/String;

    const/4 v1, 0x1

    .line 5118
    iput v1, p0, Lcom/ibm/icu/text/DecimalFormat;->multiplier:I

    const/4 v2, 0x3

    .line 5128
    iput-byte v2, p0, Lcom/ibm/icu/text/DecimalFormat;->groupingSize:B

    const/4 v3, 0x0

    .line 5136
    iput-byte v3, p0, Lcom/ibm/icu/text/DecimalFormat;->groupingSize2:B

    .line 5145
    iput-boolean v3, p0, Lcom/ibm/icu/text/DecimalFormat;->decimalSeparatorAlwaysShown:Z

    const/4 v4, 0x0

    .line 5156
    iput-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    .line 5164
    iput-boolean v3, p0, Lcom/ibm/icu/text/DecimalFormat;->useSignificantDigits:Z

    .line 5173
    iput v1, p0, Lcom/ibm/icu/text/DecimalFormat;->minSignificantDigits:I

    const/4 v1, 0x6

    .line 5182
    iput v1, p0, Lcom/ibm/icu/text/DecimalFormat;->maxSignificantDigits:I

    .line 5218
    iput-boolean v3, p0, Lcom/ibm/icu/text/DecimalFormat;->exponentSignAlwaysShown:Z

    .line 5231
    iput-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingIncrement:Ljava/math/BigDecimal;

    .line 5243
    iput-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingIncrementICU:Lcom/ibm/icu/math/BigDecimal;

    const-wide/16 v5, 0x0

    .line 5250
    iput-wide v5, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingDouble:D

    .line 5256
    iput-wide v5, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingDoubleReciprocal:D

    .line 5268
    iput v1, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingMode:I

    .line 5279
    new-instance v1, Lcom/ibm/icu/math/MathContext;

    invoke-direct {v1, v3, v3}, Lcom/ibm/icu/math/MathContext;-><init>(II)V

    iput-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->mathContext:Lcom/ibm/icu/math/MathContext;

    .line 5288
    iput v3, p0, Lcom/ibm/icu/text/DecimalFormat;->formatWidth:I

    const/16 v1, 0x20

    .line 5297
    iput-char v1, p0, Lcom/ibm/icu/text/DecimalFormat;->pad:C

    .line 5308
    iput v3, p0, Lcom/ibm/icu/text/DecimalFormat;->padPosition:I

    .line 5320
    iput-boolean v3, p0, Lcom/ibm/icu/text/DecimalFormat;->parseBigDecimal:Z

    .line 5346
    iput v2, p0, Lcom/ibm/icu/text/DecimalFormat;->serialVersionOnStream:I

    .line 5468
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->attributes:Ljava/util/ArrayList;

    .line 5485
    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->formatPattern:Ljava/lang/String;

    .line 5488
    iput v3, p0, Lcom/ibm/icu/text/DecimalFormat;->style:I

    .line 5496
    iput v3, p0, Lcom/ibm/icu/text/DecimalFormat;->currencySignCount:I

    .line 5549
    iput-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->affixPatternsForCurrency:Ljava/util/Set;

    .line 5553
    iput-boolean v3, p0, Lcom/ibm/icu/text/DecimalFormat;->isReadyForParsing:Z

    .line 5556
    iput-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->currencyPluralInfo:Lcom/ibm/icu/text/CurrencyPluralInfo;

    .line 655
    sget-object v0, Lcom/ibm/icu/util/ULocale$Category;->FORMAT:Lcom/ibm/icu/util/ULocale$Category;

    invoke-static {v0}, Lcom/ibm/icu/util/ULocale;->getDefault(Lcom/ibm/icu/util/ULocale$Category;)Lcom/ibm/icu/util/ULocale;

    move-result-object v0

    .line 656
    new-instance v1, Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-direct {v1, v0}, Lcom/ibm/icu/text/DecimalFormatSymbols;-><init>(Lcom/ibm/icu/util/ULocale;)V

    iput-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    .line 657
    invoke-static {v0}, Lcom/ibm/icu/util/Currency;->getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/Currency;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/ibm/icu/text/DecimalFormat;->setCurrency(Lcom/ibm/icu/util/Currency;)V

    .line 658
    invoke-direct {p0, p1, v3}, Lcom/ibm/icu/text/DecimalFormat;->applyPatternWithoutExpandAffix(Ljava/lang/String;Z)V

    .line 659
    iget p1, p0, Lcom/ibm/icu/text/DecimalFormat;->currencySignCount:I

    if-ne p1, v2, :cond_0

    .line 660
    new-instance p1, Lcom/ibm/icu/text/CurrencyPluralInfo;

    invoke-direct {p1, v0}, Lcom/ibm/icu/text/CurrencyPluralInfo;-><init>(Lcom/ibm/icu/util/ULocale;)V

    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormat;->currencyPluralInfo:Lcom/ibm/icu/text/CurrencyPluralInfo;

    goto :goto_0

    .line 662
    :cond_0
    invoke-direct {p0, v4}, Lcom/ibm/icu/text/DecimalFormat;->expandAffixAdjustWidth(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/ibm/icu/text/DecimalFormatSymbols;)V
    .locals 7

    .line 685
    invoke-direct {p0}, Lcom/ibm/icu/text/NumberFormat;-><init>()V

    .line 5021
    new-instance v0, Lcom/ibm/icu/text/DigitList;

    invoke-direct {v0}, Lcom/ibm/icu/text/DigitList;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    const-string v0, ""

    .line 5029
    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->positivePrefix:Ljava/lang/String;

    .line 5038
    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->positiveSuffix:Ljava/lang/String;

    const-string v1, "-"

    .line 5046
    iput-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->negativePrefix:Ljava/lang/String;

    .line 5055
    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->negativeSuffix:Ljava/lang/String;

    const/4 v1, 0x1

    .line 5118
    iput v1, p0, Lcom/ibm/icu/text/DecimalFormat;->multiplier:I

    const/4 v2, 0x3

    .line 5128
    iput-byte v2, p0, Lcom/ibm/icu/text/DecimalFormat;->groupingSize:B

    const/4 v3, 0x0

    .line 5136
    iput-byte v3, p0, Lcom/ibm/icu/text/DecimalFormat;->groupingSize2:B

    .line 5145
    iput-boolean v3, p0, Lcom/ibm/icu/text/DecimalFormat;->decimalSeparatorAlwaysShown:Z

    const/4 v4, 0x0

    .line 5156
    iput-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    .line 5164
    iput-boolean v3, p0, Lcom/ibm/icu/text/DecimalFormat;->useSignificantDigits:Z

    .line 5173
    iput v1, p0, Lcom/ibm/icu/text/DecimalFormat;->minSignificantDigits:I

    const/4 v1, 0x6

    .line 5182
    iput v1, p0, Lcom/ibm/icu/text/DecimalFormat;->maxSignificantDigits:I

    .line 5218
    iput-boolean v3, p0, Lcom/ibm/icu/text/DecimalFormat;->exponentSignAlwaysShown:Z

    .line 5231
    iput-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingIncrement:Ljava/math/BigDecimal;

    .line 5243
    iput-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingIncrementICU:Lcom/ibm/icu/math/BigDecimal;

    const-wide/16 v5, 0x0

    .line 5250
    iput-wide v5, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingDouble:D

    .line 5256
    iput-wide v5, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingDoubleReciprocal:D

    .line 5268
    iput v1, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingMode:I

    .line 5279
    new-instance v1, Lcom/ibm/icu/math/MathContext;

    invoke-direct {v1, v3, v3}, Lcom/ibm/icu/math/MathContext;-><init>(II)V

    iput-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->mathContext:Lcom/ibm/icu/math/MathContext;

    .line 5288
    iput v3, p0, Lcom/ibm/icu/text/DecimalFormat;->formatWidth:I

    const/16 v1, 0x20

    .line 5297
    iput-char v1, p0, Lcom/ibm/icu/text/DecimalFormat;->pad:C

    .line 5308
    iput v3, p0, Lcom/ibm/icu/text/DecimalFormat;->padPosition:I

    .line 5320
    iput-boolean v3, p0, Lcom/ibm/icu/text/DecimalFormat;->parseBigDecimal:Z

    .line 5346
    iput v2, p0, Lcom/ibm/icu/text/DecimalFormat;->serialVersionOnStream:I

    .line 5468
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->attributes:Ljava/util/ArrayList;

    .line 5485
    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->formatPattern:Ljava/lang/String;

    .line 5488
    iput v3, p0, Lcom/ibm/icu/text/DecimalFormat;->style:I

    .line 5496
    iput v3, p0, Lcom/ibm/icu/text/DecimalFormat;->currencySignCount:I

    .line 5549
    iput-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->affixPatternsForCurrency:Ljava/util/Set;

    .line 5553
    iput-boolean v3, p0, Lcom/ibm/icu/text/DecimalFormat;->isReadyForParsing:Z

    .line 5556
    iput-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->currencyPluralInfo:Lcom/ibm/icu/text/CurrencyPluralInfo;

    .line 686
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/DecimalFormat;->createFromPatternAndSymbols(Ljava/lang/String;Lcom/ibm/icu/text/DecimalFormatSymbols;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Lcom/ibm/icu/text/DecimalFormatSymbols;I)V
    .locals 7

    .line 761
    invoke-direct {p0}, Lcom/ibm/icu/text/NumberFormat;-><init>()V

    .line 5021
    new-instance v0, Lcom/ibm/icu/text/DigitList;

    invoke-direct {v0}, Lcom/ibm/icu/text/DigitList;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    const-string v0, ""

    .line 5029
    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->positivePrefix:Ljava/lang/String;

    .line 5038
    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->positiveSuffix:Ljava/lang/String;

    const-string v1, "-"

    .line 5046
    iput-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->negativePrefix:Ljava/lang/String;

    .line 5055
    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->negativeSuffix:Ljava/lang/String;

    const/4 v1, 0x1

    .line 5118
    iput v1, p0, Lcom/ibm/icu/text/DecimalFormat;->multiplier:I

    const/4 v2, 0x3

    .line 5128
    iput-byte v2, p0, Lcom/ibm/icu/text/DecimalFormat;->groupingSize:B

    const/4 v3, 0x0

    .line 5136
    iput-byte v3, p0, Lcom/ibm/icu/text/DecimalFormat;->groupingSize2:B

    .line 5145
    iput-boolean v3, p0, Lcom/ibm/icu/text/DecimalFormat;->decimalSeparatorAlwaysShown:Z

    const/4 v4, 0x0

    .line 5156
    iput-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    .line 5164
    iput-boolean v3, p0, Lcom/ibm/icu/text/DecimalFormat;->useSignificantDigits:Z

    .line 5173
    iput v1, p0, Lcom/ibm/icu/text/DecimalFormat;->minSignificantDigits:I

    const/4 v1, 0x6

    .line 5182
    iput v1, p0, Lcom/ibm/icu/text/DecimalFormat;->maxSignificantDigits:I

    .line 5218
    iput-boolean v3, p0, Lcom/ibm/icu/text/DecimalFormat;->exponentSignAlwaysShown:Z

    .line 5231
    iput-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingIncrement:Ljava/math/BigDecimal;

    .line 5243
    iput-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingIncrementICU:Lcom/ibm/icu/math/BigDecimal;

    const-wide/16 v5, 0x0

    .line 5250
    iput-wide v5, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingDouble:D

    .line 5256
    iput-wide v5, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingDoubleReciprocal:D

    .line 5268
    iput v1, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingMode:I

    .line 5279
    new-instance v5, Lcom/ibm/icu/math/MathContext;

    invoke-direct {v5, v3, v3}, Lcom/ibm/icu/math/MathContext;-><init>(II)V

    iput-object v5, p0, Lcom/ibm/icu/text/DecimalFormat;->mathContext:Lcom/ibm/icu/math/MathContext;

    .line 5288
    iput v3, p0, Lcom/ibm/icu/text/DecimalFormat;->formatWidth:I

    const/16 v5, 0x20

    .line 5297
    iput-char v5, p0, Lcom/ibm/icu/text/DecimalFormat;->pad:C

    .line 5308
    iput v3, p0, Lcom/ibm/icu/text/DecimalFormat;->padPosition:I

    .line 5320
    iput-boolean v3, p0, Lcom/ibm/icu/text/DecimalFormat;->parseBigDecimal:Z

    .line 5346
    iput v2, p0, Lcom/ibm/icu/text/DecimalFormat;->serialVersionOnStream:I

    .line 5468
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/ibm/icu/text/DecimalFormat;->attributes:Ljava/util/ArrayList;

    .line 5485
    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->formatPattern:Ljava/lang/String;

    .line 5488
    iput v3, p0, Lcom/ibm/icu/text/DecimalFormat;->style:I

    .line 5496
    iput v3, p0, Lcom/ibm/icu/text/DecimalFormat;->currencySignCount:I

    .line 5549
    iput-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->affixPatternsForCurrency:Ljava/util/Set;

    .line 5553
    iput-boolean v3, p0, Lcom/ibm/icu/text/DecimalFormat;->isReadyForParsing:Z

    .line 5556
    iput-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->currencyPluralInfo:Lcom/ibm/icu/text/CurrencyPluralInfo;

    if-ne p3, v1, :cond_0

    .line 764
    new-instance v4, Lcom/ibm/icu/text/CurrencyPluralInfo;

    invoke-virtual {p2}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getULocale()Lcom/ibm/icu/util/ULocale;

    move-result-object v0

    invoke-direct {v4, v0}, Lcom/ibm/icu/text/CurrencyPluralInfo;-><init>(Lcom/ibm/icu/util/ULocale;)V

    .line 766
    :cond_0
    invoke-direct {p0, p1, p2, v4, p3}, Lcom/ibm/icu/text/DecimalFormat;->create(Ljava/lang/String;Lcom/ibm/icu/text/DecimalFormatSymbols;Lcom/ibm/icu/text/CurrencyPluralInfo;I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/ibm/icu/text/DecimalFormatSymbols;Lcom/ibm/icu/text/CurrencyPluralInfo;I)V
    .locals 7

    .line 728
    invoke-direct {p0}, Lcom/ibm/icu/text/NumberFormat;-><init>()V

    .line 5021
    new-instance v0, Lcom/ibm/icu/text/DigitList;

    invoke-direct {v0}, Lcom/ibm/icu/text/DigitList;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    const-string v0, ""

    .line 5029
    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->positivePrefix:Ljava/lang/String;

    .line 5038
    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->positiveSuffix:Ljava/lang/String;

    const-string v1, "-"

    .line 5046
    iput-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->negativePrefix:Ljava/lang/String;

    .line 5055
    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->negativeSuffix:Ljava/lang/String;

    const/4 v1, 0x1

    .line 5118
    iput v1, p0, Lcom/ibm/icu/text/DecimalFormat;->multiplier:I

    const/4 v2, 0x3

    .line 5128
    iput-byte v2, p0, Lcom/ibm/icu/text/DecimalFormat;->groupingSize:B

    const/4 v3, 0x0

    .line 5136
    iput-byte v3, p0, Lcom/ibm/icu/text/DecimalFormat;->groupingSize2:B

    .line 5145
    iput-boolean v3, p0, Lcom/ibm/icu/text/DecimalFormat;->decimalSeparatorAlwaysShown:Z

    const/4 v4, 0x0

    .line 5156
    iput-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    .line 5164
    iput-boolean v3, p0, Lcom/ibm/icu/text/DecimalFormat;->useSignificantDigits:Z

    .line 5173
    iput v1, p0, Lcom/ibm/icu/text/DecimalFormat;->minSignificantDigits:I

    const/4 v1, 0x6

    .line 5182
    iput v1, p0, Lcom/ibm/icu/text/DecimalFormat;->maxSignificantDigits:I

    .line 5218
    iput-boolean v3, p0, Lcom/ibm/icu/text/DecimalFormat;->exponentSignAlwaysShown:Z

    .line 5231
    iput-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingIncrement:Ljava/math/BigDecimal;

    .line 5243
    iput-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingIncrementICU:Lcom/ibm/icu/math/BigDecimal;

    const-wide/16 v5, 0x0

    .line 5250
    iput-wide v5, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingDouble:D

    .line 5256
    iput-wide v5, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingDoubleReciprocal:D

    .line 5268
    iput v1, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingMode:I

    .line 5279
    new-instance v5, Lcom/ibm/icu/math/MathContext;

    invoke-direct {v5, v3, v3}, Lcom/ibm/icu/math/MathContext;-><init>(II)V

    iput-object v5, p0, Lcom/ibm/icu/text/DecimalFormat;->mathContext:Lcom/ibm/icu/math/MathContext;

    .line 5288
    iput v3, p0, Lcom/ibm/icu/text/DecimalFormat;->formatWidth:I

    const/16 v5, 0x20

    .line 5297
    iput-char v5, p0, Lcom/ibm/icu/text/DecimalFormat;->pad:C

    .line 5308
    iput v3, p0, Lcom/ibm/icu/text/DecimalFormat;->padPosition:I

    .line 5320
    iput-boolean v3, p0, Lcom/ibm/icu/text/DecimalFormat;->parseBigDecimal:Z

    .line 5346
    iput v2, p0, Lcom/ibm/icu/text/DecimalFormat;->serialVersionOnStream:I

    .line 5468
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/ibm/icu/text/DecimalFormat;->attributes:Ljava/util/ArrayList;

    .line 5485
    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->formatPattern:Ljava/lang/String;

    .line 5488
    iput v3, p0, Lcom/ibm/icu/text/DecimalFormat;->style:I

    .line 5496
    iput v3, p0, Lcom/ibm/icu/text/DecimalFormat;->currencySignCount:I

    .line 5549
    iput-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->affixPatternsForCurrency:Ljava/util/Set;

    .line 5553
    iput-boolean v3, p0, Lcom/ibm/icu/text/DecimalFormat;->isReadyForParsing:Z

    .line 5556
    iput-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->currencyPluralInfo:Lcom/ibm/icu/text/CurrencyPluralInfo;

    if-ne p4, v1, :cond_0

    .line 731
    invoke-virtual {p3}, Lcom/ibm/icu/text/CurrencyPluralInfo;->clone()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/ibm/icu/text/CurrencyPluralInfo;

    .line 733
    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/ibm/icu/text/DecimalFormat;->create(Ljava/lang/String;Lcom/ibm/icu/text/DecimalFormatSymbols;Lcom/ibm/icu/text/CurrencyPluralInfo;I)V

    return-void
.end method

.method private addAttribute(Lcom/ibm/icu/text/NumberFormat$Field;II)V
    .locals 1

    .line 3885
    new-instance v0, Ljava/text/FieldPosition;

    invoke-direct {v0, p1}, Ljava/text/FieldPosition;-><init>(Ljava/text/Format$Field;)V

    .line 3886
    invoke-virtual {v0, p2}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    .line 3887
    invoke-virtual {v0, p3}, Ljava/text/FieldPosition;->setEndIndex(I)V

    .line 3888
    iget-object p1, p0, Lcom/ibm/icu/text/DecimalFormat;->attributes:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private final addPadding(Ljava/lang/StringBuffer;Ljava/text/FieldPosition;II)V
    .locals 5

    .line 1594
    iget v0, p0, Lcom/ibm/icu/text/DecimalFormat;->formatWidth:I

    if-lez v0, :cond_6

    .line 1595
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    sub-int/2addr v0, v1

    if-lez v0, :cond_6

    .line 1597
    new-array v1, v0, [C

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_0

    .line 1599
    iget-char v4, p0, Lcom/ibm/icu/text/DecimalFormat;->pad:C

    aput-char v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1601
    :cond_0
    iget v3, p0, Lcom/ibm/icu/text/DecimalFormat;->padPosition:I

    const/4 v4, 0x1

    if-eqz v3, :cond_4

    if-eq v3, v4, :cond_3

    const/4 p3, 0x2

    if-eq v3, p3, :cond_2

    const/4 p3, 0x3

    if-eq v3, p3, :cond_1

    goto :goto_1

    .line 1612
    :cond_1
    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append([C)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 1609
    :cond_2
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result p3

    sub-int/2addr p3, p4

    invoke-virtual {p1, p3, v1}, Ljava/lang/StringBuffer;->insert(I[C)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 1603
    :cond_3
    invoke-virtual {p1, p3, v1}, Ljava/lang/StringBuffer;->insert(I[C)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 1606
    :cond_4
    invoke-virtual {p1, v2, v1}, Ljava/lang/StringBuffer;->insert(I[C)Ljava/lang/StringBuffer;

    .line 1615
    :goto_1
    iget p1, p0, Lcom/ibm/icu/text/DecimalFormat;->padPosition:I

    if-eqz p1, :cond_5

    if-ne p1, v4, :cond_6

    .line 1616
    :cond_5
    invoke-virtual {p2}, Ljava/text/FieldPosition;->getBeginIndex()I

    move-result p1

    add-int/2addr p1, v0

    invoke-virtual {p2, p1}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    .line 1617
    invoke-virtual {p2}, Ljava/text/FieldPosition;->getEndIndex()I

    move-result p1

    add-int/2addr p1, v0

    invoke-virtual {p2, p1}, Ljava/text/FieldPosition;->setEndIndex(I)V

    :cond_6
    return-void
.end method

.method private appendAffix(Ljava/lang/StringBuffer;ZZZ)I
    .locals 1

    .line 3828
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->currencyChoice:Ljava/text/ChoiceFormat;

    if-eqz v0, :cond_3

    if-eqz p3, :cond_1

    if-eqz p2, :cond_0

    .line 3831
    iget-object p2, p0, Lcom/ibm/icu/text/DecimalFormat;->negPrefixPattern:Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcom/ibm/icu/text/DecimalFormat;->posPrefixPattern:Ljava/lang/String;

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    .line 3833
    iget-object p2, p0, Lcom/ibm/icu/text/DecimalFormat;->negSuffixPattern:Ljava/lang/String;

    goto :goto_0

    :cond_2
    iget-object p2, p0, Lcom/ibm/icu/text/DecimalFormat;->posSuffixPattern:Ljava/lang/String;

    .line 3835
    :goto_0
    new-instance p3, Ljava/lang/StringBuffer;

    invoke-direct {p3}, Ljava/lang/StringBuffer;-><init>()V

    const/4 p4, 0x0

    const/4 v0, 0x1

    .line 3836
    invoke-direct {p0, p2, p4, p3, v0}, Lcom/ibm/icu/text/DecimalFormat;->expandAffix(Ljava/lang/String;Ljava/lang/String;Ljava/lang/StringBuffer;Z)V

    .line 3837
    invoke-virtual {p1, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;

    .line 3838
    invoke-virtual {p3}, Ljava/lang/StringBuffer;->length()I

    move-result p1

    return p1

    :cond_3
    if-eqz p3, :cond_5

    if-eqz p2, :cond_4

    .line 3843
    iget-object p2, p0, Lcom/ibm/icu/text/DecimalFormat;->negativePrefix:Ljava/lang/String;

    goto :goto_1

    :cond_4
    iget-object p2, p0, Lcom/ibm/icu/text/DecimalFormat;->positivePrefix:Ljava/lang/String;

    goto :goto_1

    :cond_5
    if-eqz p2, :cond_6

    .line 3845
    iget-object p2, p0, Lcom/ibm/icu/text/DecimalFormat;->negativeSuffix:Ljava/lang/String;

    goto :goto_1

    :cond_6
    iget-object p2, p0, Lcom/ibm/icu/text/DecimalFormat;->positiveSuffix:Ljava/lang/String;

    :goto_1
    if-eqz p4, :cond_8

    .line 3849
    iget-object p3, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {p3}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getCurrencySymbol()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p3

    const/4 p4, -0x1

    if-ne p4, p3, :cond_7

    .line 3851
    iget-object p3, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {p3}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getPercent()C

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/String;->indexOf(I)I

    move-result p3

    if-ne p4, p3, :cond_7

    const/4 p3, 0x0

    .line 3856
    :cond_7
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result p4

    add-int/2addr p4, p3

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result p3

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr p3, v0

    invoke-direct {p0, p2, p4, p3}, Lcom/ibm/icu/text/DecimalFormat;->formatAffix2Attribute(Ljava/lang/String;II)V

    .line 3858
    :cond_8
    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 3859
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    return p1
.end method

.method private appendAffixPattern(Ljava/lang/StringBuffer;ZZZ)V
    .locals 3

    if-eqz p3, :cond_1

    if-eqz p2, :cond_0

    .line 3933
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->negPrefixPattern:Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->posPrefixPattern:Ljava/lang/String;

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    .line 3935
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->negSuffixPattern:Ljava/lang/String;

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->posSuffixPattern:Ljava/lang/String;

    :goto_0
    const/4 v1, 0x0

    const/16 v2, 0x27

    if-nez v0, :cond_8

    if-eqz p3, :cond_4

    if-eqz p2, :cond_3

    .line 3942
    iget-object p2, p0, Lcom/ibm/icu/text/DecimalFormat;->negativePrefix:Ljava/lang/String;

    goto :goto_1

    :cond_3
    iget-object p2, p0, Lcom/ibm/icu/text/DecimalFormat;->positivePrefix:Ljava/lang/String;

    goto :goto_1

    :cond_4
    if-eqz p2, :cond_5

    .line 3944
    iget-object p2, p0, Lcom/ibm/icu/text/DecimalFormat;->negativeSuffix:Ljava/lang/String;

    goto :goto_1

    :cond_5
    iget-object p2, p0, Lcom/ibm/icu/text/DecimalFormat;->positiveSuffix:Ljava/lang/String;

    .line 3947
    :goto_1
    invoke-virtual {p1, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 3948
    :goto_2
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p3

    if-ge v1, p3, :cond_7

    .line 3949
    invoke-virtual {p2, v1}, Ljava/lang/String;->charAt(I)C

    move-result p3

    if-ne p3, v2, :cond_6

    .line 3951
    invoke-virtual {p1, p3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 3953
    :cond_6
    invoke-virtual {p1, p3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 3955
    :cond_7
    invoke-virtual {p1, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    return-void

    :cond_8
    if-nez p4, :cond_9

    .line 3960
    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto/16 :goto_7

    .line 3963
    :cond_9
    :goto_3
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p2

    if-ge v1, p2, :cond_11

    .line 3964
    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result p2

    const/16 p3, 0x25

    if-eq p2, p3, :cond_e

    if-eq p2, v2, :cond_c

    const/16 p3, 0x2d

    if-eq p2, p3, :cond_b

    const/16 p3, 0x2030

    if-eq p2, p3, :cond_a

    goto :goto_4

    .line 3975
    :cond_a
    iget-object p2, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {p2}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getPerMill()C

    move-result p2

    goto :goto_4

    .line 3981
    :cond_b
    iget-object p2, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {p2}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getMinusSign()C

    move-result p2

    goto :goto_4

    :cond_c
    add-int/lit8 p2, v1, 0x1

    .line 3967
    invoke-virtual {v0, v2, p2}, Ljava/lang/String;->indexOf(II)I

    move-result p2

    if-ltz p2, :cond_d

    add-int/lit8 p3, p2, 0x1

    .line 3971
    invoke-virtual {v0, v1, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move v1, p2

    goto :goto_6

    .line 3969
    :cond_d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Malformed affix pattern: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 3978
    :cond_e
    iget-object p2, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {p2}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getPercent()C

    move-result p2

    .line 3985
    :goto_4
    iget-object p3, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {p3}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getDecimalSeparator()C

    move-result p3

    if-eq p2, p3, :cond_10

    iget-object p3, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {p3}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getGroupingSeparator()C

    move-result p3

    if-ne p2, p3, :cond_f

    goto :goto_5

    .line 3990
    :cond_f
    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_6

    .line 3986
    :cond_10
    :goto_5
    invoke-virtual {p1, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 3987
    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 3988
    invoke-virtual {p1, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :goto_6
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_11
    :goto_7
    return-void
.end method

.method private applyPattern(Ljava/lang/String;Z)V
    .locals 0

    .line 4202
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/DecimalFormat;->applyPatternWithoutExpandAffix(Ljava/lang/String;Z)V

    const/4 p1, 0x0

    .line 4203
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/DecimalFormat;->expandAffixAdjustWidth(Ljava/lang/String;)V

    return-void
.end method

.method private applyPatternWithoutExpandAffix(Ljava/lang/String;Z)V
    .locals 51

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/16 v2, 0x45

    .line 4226
    invoke-static {v2}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v2

    if-eqz p2, :cond_0

    .line 4231
    iget-object v2, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v2}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getZeroDigit()C

    move-result v2

    .line 4232
    iget-object v6, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v6}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getSignificantDigit()C

    move-result v6

    .line 4233
    iget-object v7, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v7}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getGroupingSeparator()C

    move-result v7

    .line 4234
    iget-object v8, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v8}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getDecimalSeparator()C

    move-result v8

    .line 4235
    iget-object v9, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v9}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getPercent()C

    move-result v9

    .line 4236
    iget-object v10, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v10}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getPerMill()C

    move-result v10

    .line 4237
    iget-object v11, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v11}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getDigit()C

    move-result v11

    .line 4238
    iget-object v12, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v12}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getPatternSeparator()C

    move-result v12

    .line 4239
    iget-object v13, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v13}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getExponentSeparator()Ljava/lang/String;

    move-result-object v13

    .line 4240
    iget-object v14, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v14}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getPlusSign()C

    move-result v14

    .line 4241
    iget-object v15, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v15}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getPadEscape()C

    move-result v15

    .line 4242
    iget-object v3, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v3}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getMinusSign()C

    move-result v3

    goto :goto_0

    :cond_0
    const/16 v3, 0x30

    const/16 v6, 0x40

    const/16 v7, 0x2c

    const/16 v8, 0x2e

    const/16 v11, 0x23

    const/16 v12, 0x3b

    const/16 v14, 0x2b

    const/16 v15, 0x2a

    move-object v13, v2

    const/16 v2, 0x30

    const/16 v3, 0x2d

    const/16 v9, 0x25

    const/16 v10, 0x2030

    :goto_0
    add-int/lit8 v4, v2, 0x9

    int-to-char v4, v4

    move-object/from16 v18, v13

    move/from16 v16, v14

    const/4 v5, 0x0

    const/4 v14, 0x0

    const/16 v17, 0x0

    :goto_1
    const/4 v13, 0x2

    if-ge v5, v13, :cond_64

    .line 4251
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v13

    if-ge v14, v13, :cond_64

    .line 4263
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    .line 4264
    new-instance v19, Ljava/lang/StringBuilder;

    invoke-direct/range {v19 .. v19}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/16 v20, 0x0

    const/16 v22, -0x1

    move-object/from16 v23, v13

    move/from16 v44, v3

    move v13, v14

    move/from16 v22, v13

    move/from16 v39, v15

    move-wide/from16 v40, v20

    move-object/from16 v15, v23

    const/4 v14, 0x1

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, -0x1

    const/16 v30, -0x1

    const/16 v31, -0x1

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, -0x1

    const/16 v37, -0x1

    const/16 v38, -0x1

    const/16 v42, 0x1

    const/16 v43, 0x0

    .line 4283
    :goto_2
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v3

    move/from16 v45, v10

    if-ge v13, v3, :cond_3f

    .line 4284
    invoke-virtual {v1, v13}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eqz v14, :cond_1f

    const/4 v10, 0x1

    if-eq v14, v10, :cond_4

    const/4 v10, 0x2

    if-eq v14, v10, :cond_4

    const/4 v10, 0x3

    if-eq v14, v10, :cond_1

    const/4 v10, 0x4

    if-eq v14, v10, :cond_1

    move/from16 v48, v9

    :goto_3
    move v3, v14

    move/from16 v14, v16

    move/from16 v10, v31

    move/from16 v16, v4

    move/from16 v31, v12

    move/from16 v4, v36

    move/from16 v36, v5

    move v12, v6

    move v5, v8

    move-object/from16 v6, v18

    move/from16 v8, v42

    move/from16 v42, v44

    move/from16 v18, v2

    :goto_4
    const/4 v2, 0x1

    goto/16 :goto_21

    :cond_1
    const/16 v10, 0x27

    if-ne v3, v10, :cond_3

    add-int/lit8 v10, v13, 0x1

    move/from16 v48, v9

    .line 4512
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v9

    if-ge v10, v9, :cond_2

    invoke-virtual {v1, v10}, Ljava/lang/String;->charAt(I)C

    move-result v9

    move/from16 v46, v10

    const/16 v10, 0x27

    if-ne v9, v10, :cond_2

    .line 4514
    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move/from16 v13, v46

    goto :goto_5

    :cond_2
    add-int/lit8 v14, v14, -0x2

    goto :goto_5

    :cond_3
    move/from16 v48, v9

    .line 4524
    :goto_5
    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_3

    :cond_4
    move/from16 v48, v9

    const-string v9, "Unquoted special character \'"

    if-eq v3, v11, :cond_1b

    if-eq v3, v7, :cond_1b

    if-eq v3, v8, :cond_1b

    if-lt v3, v2, :cond_5

    if-le v3, v4, :cond_6

    :cond_5
    if-ne v3, v6, :cond_7

    :cond_6
    move/from16 v49, v8

    move/from16 v10, v31

    const/4 v8, 0x1

    move/from16 v31, v12

    move/from16 v12, v42

    move/from16 v42, v44

    goto/16 :goto_e

    :cond_7
    const/16 v10, 0xa4

    if-ne v3, v10, :cond_c

    add-int/lit8 v9, v13, 0x1

    .line 4441
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v10

    if-ge v9, v10, :cond_8

    invoke-virtual {v1, v9}, Ljava/lang/String;->charAt(I)C

    move-result v10

    move/from16 v49, v8

    const/16 v8, 0xa4

    if-ne v10, v8, :cond_9

    const/4 v8, 0x1

    goto :goto_6

    :cond_8
    move/from16 v49, v8

    :cond_9
    const/4 v8, 0x0

    :goto_6
    if-eqz v8, :cond_b

    .line 4448
    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v13, v9, 0x1

    .line 4449
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v13, v8, :cond_a

    invoke-virtual {v1, v13}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v10, 0xa4

    if-ne v8, v10, :cond_a

    .line 4452
    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v8, 0x3

    goto :goto_7

    :cond_a
    move v13, v9

    const/4 v8, 0x2

    goto :goto_7

    :cond_b
    const/4 v8, 0x1

    :goto_7
    move/from16 v43, v8

    goto :goto_8

    :cond_c
    move/from16 v49, v8

    const/16 v8, 0x27

    if-ne v3, v8, :cond_e

    add-int/lit8 v9, v13, 0x1

    .line 4465
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v10

    if-ge v9, v10, :cond_d

    invoke-virtual {v1, v9}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-ne v10, v8, :cond_d

    .line 4467
    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v13, v9

    goto :goto_8

    :cond_d
    add-int/lit8 v14, v14, 0x2

    :goto_8
    move/from16 v10, v31

    move/from16 v31, v12

    :goto_9
    move/from16 v12, v42

    move/from16 v42, v44

    goto/16 :goto_10

    :cond_e
    if-ne v3, v12, :cond_11

    const/4 v8, 0x1

    if-eq v14, v8, :cond_f

    if-ne v5, v8, :cond_10

    .line 4476
    :cond_f
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v3, 0x27

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3, v1}, Lcom/ibm/icu/text/DecimalFormat;->patternError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_10
    add-int/lit8 v3, v13, 0x1

    move/from16 v8, v26

    move/from16 v9, v29

    move/from16 v10, v31

    move/from16 v15, v36

    move/from16 v29, v42

    move/from16 v42, v44

    move/from16 v36, v5

    move/from16 v31, v12

    move/from16 v26, v16

    move/from16 v5, v49

    move/from16 v16, v4

    move v12, v6

    move-object/from16 v6, v18

    move/from16 v18, v2

    move v4, v3

    move/from16 v3, v38

    const/4 v2, 0x3

    goto/16 :goto_22

    :cond_11
    move/from16 v8, v48

    if-eq v3, v8, :cond_17

    move/from16 v10, v45

    if-ne v3, v10, :cond_12

    move/from16 v45, v10

    move/from16 v10, v31

    const/4 v9, 0x1

    move/from16 v31, v12

    move/from16 v12, v42

    goto/16 :goto_b

    :cond_12
    move/from16 v9, v44

    if-ne v3, v9, :cond_13

    move/from16 v48, v8

    move/from16 v45, v10

    move/from16 v10, v31

    const/16 v3, 0x2d

    :goto_a
    move/from16 v31, v12

    move/from16 v12, v42

    move/from16 v42, v9

    goto/16 :goto_10

    :cond_13
    move/from16 v45, v10

    move/from16 v10, v39

    if-ne v3, v10, :cond_16

    move/from16 v10, v31

    if-ltz v10, :cond_14

    const-string v3, "Multiple pad specifiers"

    .line 4495
    invoke-direct {v0, v3, v1}, Lcom/ibm/icu/text/DecimalFormat;->patternError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_14
    add-int/lit8 v3, v13, 0x1

    .line 4497
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v10

    if-ne v3, v10, :cond_15

    const-string v10, "Invalid pad specifier"

    .line 4498
    invoke-direct {v0, v10, v1}, Lcom/ibm/icu/text/DecimalFormat;->patternError(Ljava/lang/String;Ljava/lang/String;)V

    .line 4501
    :cond_15
    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v10

    move/from16 v48, v8

    move/from16 v35, v10

    move/from16 v31, v12

    move v10, v13

    move/from16 v8, v42

    move v13, v3

    move v12, v6

    move/from16 v42, v9

    move v3, v14

    move/from16 v14, v16

    move-object/from16 v6, v18

    move/from16 v18, v2

    move/from16 v16, v4

    move/from16 v4, v36

    const/4 v2, 0x1

    move/from16 v36, v5

    move/from16 v5, v49

    goto/16 :goto_21

    :cond_16
    move/from16 v10, v31

    move/from16 v48, v8

    goto :goto_a

    :cond_17
    move/from16 v10, v31

    move/from16 v31, v12

    move/from16 v12, v42

    const/4 v9, 0x1

    :goto_b
    if-eq v12, v9, :cond_18

    const-string v9, "Too many percent/permille characters"

    .line 4483
    invoke-direct {v0, v9, v1}, Lcom/ibm/icu/text/DecimalFormat;->patternError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_18
    if-ne v3, v8, :cond_19

    const/16 v9, 0x64

    const/16 v42, 0x64

    goto :goto_c

    :cond_19
    const/16 v9, 0x3e8

    const/16 v42, 0x3e8

    :goto_c
    if-ne v3, v8, :cond_1a

    const/16 v3, 0x25

    goto :goto_d

    :cond_1a
    const/16 v3, 0x2030

    :goto_d
    move/from16 v48, v8

    goto/16 :goto_9

    :cond_1b
    move/from16 v49, v8

    move/from16 v10, v31

    move/from16 v31, v12

    move/from16 v12, v42

    move/from16 v42, v44

    const/4 v8, 0x1

    :goto_e
    if-ne v14, v8, :cond_1c

    add-int/lit8 v3, v13, -0x1

    move v8, v12

    move/from16 v32, v13

    move/from16 v14, v16

    move v13, v3

    move/from16 v16, v4

    move v12, v6

    move-object/from16 v6, v18

    move/from16 v4, v36

    const/4 v3, 0x0

    :goto_f
    move/from16 v18, v2

    move/from16 v36, v5

    move/from16 v5, v49

    goto/16 :goto_4

    :cond_1c
    const/16 v8, 0x27

    if-ne v3, v8, :cond_1e

    add-int/lit8 v9, v13, 0x1

    .line 4429
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v9, v8, :cond_1d

    invoke-virtual {v1, v9}, Ljava/lang/String;->charAt(I)C

    move-result v8

    move/from16 v44, v9

    const/16 v9, 0x27

    if-ne v8, v9, :cond_1d

    .line 4431
    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v8, v12

    move v3, v14

    move/from16 v14, v16

    move/from16 v13, v44

    goto :goto_12

    :cond_1d
    add-int/lit8 v3, v14, 0x2

    move v8, v12

    goto :goto_11

    .line 4437
    :cond_1e
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v9, 0x27

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v0, v8, v1}, Lcom/ibm/icu/text/DecimalFormat;->patternError(Ljava/lang/String;Ljava/lang/String;)V

    .line 4504
    :goto_10
    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v8, v12

    move v3, v14

    :goto_11
    move/from16 v14, v16

    :goto_12
    move/from16 v16, v4

    move v12, v6

    move-object/from16 v6, v18

    move/from16 v4, v36

    goto :goto_f

    :cond_1f
    move/from16 v49, v8

    move/from16 v48, v9

    move/from16 v10, v31

    move/from16 v31, v12

    move/from16 v12, v42

    move/from16 v42, v44

    if-ne v3, v11, :cond_23

    move/from16 v8, v26

    if-gtz v25, :cond_21

    if-lez v8, :cond_20

    goto :goto_13

    :cond_20
    add-int/lit8 v28, v28, 0x1

    goto :goto_14

    :cond_21
    :goto_13
    add-int/lit8 v27, v27, 0x1

    :goto_14
    move/from16 v9, v29

    move/from16 v3, v36

    if-ltz v9, :cond_22

    if-gez v3, :cond_22

    add-int/lit8 v9, v9, 0x1

    int-to-byte v9, v9

    :cond_22
    move/from16 v36, v5

    move/from16 v26, v8

    move/from16 v29, v9

    move v8, v12

    move/from16 v5, v49

    move v12, v6

    move-object/from16 v6, v18

    move/from16 v18, v2

    const/4 v2, 0x1

    :goto_15
    move/from16 v50, v4

    move v4, v3

    move v3, v14

    move/from16 v14, v16

    move/from16 v16, v50

    goto/16 :goto_21

    :cond_23
    move/from16 v8, v26

    move/from16 v9, v29

    move-object/from16 v26, v15

    move/from16 v15, v36

    if-lt v3, v2, :cond_24

    if-le v3, v4, :cond_25

    :cond_24
    if-ne v3, v6, :cond_2c

    :cond_25
    if-lez v27, :cond_26

    move/from16 v29, v12

    .line 4306
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v36, v5

    const-string v5, "Unexpected \'"

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v5, 0x27

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5, v1}, Lcom/ibm/icu/text/DecimalFormat;->patternError(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_16

    :cond_26
    move/from16 v36, v5

    move/from16 v29, v12

    :goto_16
    if-ne v3, v6, :cond_27

    add-int/lit8 v3, v8, 0x1

    move v8, v3

    goto :goto_19

    :cond_27
    add-int/lit8 v25, v25, 0x1

    if-eq v3, v2, :cond_2a

    add-int v5, v28, v25

    add-int v5, v5, v27

    if-ltz v37, :cond_29

    move/from16 v12, v37

    :goto_17
    if-ge v12, v5, :cond_28

    const-wide/16 v46, 0xa

    mul-long v40, v40, v46

    add-int/lit8 v12, v12, 0x1

    goto :goto_17

    :cond_28
    move/from16 v37, v12

    goto :goto_18

    :cond_29
    move/from16 v37, v5

    :goto_18
    sub-int/2addr v3, v2

    move v12, v6

    int-to-long v5, v3

    add-long v40, v40, v5

    goto :goto_1a

    :cond_2a
    :goto_19
    move v12, v6

    :goto_1a
    if-ltz v9, :cond_2b

    if-gez v15, :cond_2b

    add-int/lit8 v3, v9, 0x1

    int-to-byte v3, v3

    move-object/from16 v6, v18

    move/from16 v5, v49

    move/from16 v18, v2

    const/4 v2, 0x1

    move/from16 v50, v29

    move/from16 v29, v3

    move v3, v14

    move/from16 v14, v16

    move/from16 v16, v4

    move v4, v15

    move-object/from16 v15, v26

    move/from16 v26, v8

    move/from16 v8, v50

    goto/16 :goto_21

    :cond_2b
    move v3, v14

    move/from16 v14, v16

    move-object/from16 v6, v18

    move/from16 v5, v49

    :goto_1b
    move/from16 v18, v2

    move/from16 v16, v4

    move v4, v15

    move-object/from16 v15, v26

    const/4 v2, 0x1

    move/from16 v26, v8

    move/from16 v8, v29

    move/from16 v29, v9

    goto/16 :goto_21

    :cond_2c
    move/from16 v36, v5

    move/from16 v29, v12

    move v12, v6

    if-ne v3, v7, :cond_32

    const/16 v5, 0x27

    if-ne v3, v5, :cond_30

    add-int/lit8 v3, v13, 0x1

    .line 4332
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v3, v5, :cond_30

    .line 4333
    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-eq v5, v11, :cond_30

    if-lt v5, v2, :cond_2d

    if-le v5, v4, :cond_30

    :cond_2d
    const/16 v6, 0x27

    if-ne v5, v6, :cond_2e

    move v13, v3

    goto :goto_1c

    :cond_2e
    if-gez v9, :cond_2f

    move/from16 v14, v16

    move-object/from16 v6, v18

    move/from16 v5, v49

    const/4 v3, 0x3

    goto :goto_1b

    :cond_2f
    add-int/lit8 v3, v13, -0x1

    move/from16 v26, v8

    move/from16 v33, v13

    move/from16 v14, v16

    move-object/from16 v6, v18

    move/from16 v8, v29

    move/from16 v5, v49

    move/from16 v18, v2

    move v13, v3

    move/from16 v16, v4

    move/from16 v29, v9

    move v4, v15

    move-object/from16 v15, v19

    const/4 v2, 0x1

    goto/16 :goto_20

    :cond_30
    :goto_1c
    if-ltz v15, :cond_31

    const-string v3, "Grouping separator after decimal"

    .line 4356
    invoke-direct {v0, v3, v1}, Lcom/ibm/icu/text/DecimalFormat;->patternError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_31
    move/from16 v30, v9

    move v3, v14

    move/from16 v14, v16

    move-object/from16 v6, v18

    move/from16 v5, v49

    move/from16 v18, v2

    move/from16 v16, v4

    move v4, v15

    move-object/from16 v15, v26

    const/4 v2, 0x1

    move/from16 v26, v8

    move/from16 v8, v29

    const/16 v29, 0x0

    goto/16 :goto_21

    :cond_32
    move/from16 v5, v49

    if-ne v3, v5, :cond_34

    if-ltz v15, :cond_33

    const-string v3, "Multiple decimal separators"

    .line 4362
    invoke-direct {v0, v3, v1}, Lcom/ibm/icu/text/DecimalFormat;->patternError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_33
    add-int v3, v28, v25

    add-int v3, v3, v27

    move-object/from16 v6, v18

    move-object/from16 v15, v26

    move/from16 v18, v2

    move/from16 v26, v8

    move/from16 v8, v29

    const/4 v2, 0x1

    move/from16 v29, v9

    goto/16 :goto_15

    .line 4369
    :cond_34
    invoke-virtual/range {v18 .. v18}, Ljava/lang/String;->length()I

    move-result v3

    move-object/from16 v6, v18

    const/4 v14, 0x0

    invoke-virtual {v1, v13, v6, v14, v3}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v3

    if-eqz v3, :cond_3e

    move/from16 v3, v38

    if-ltz v3, :cond_35

    const-string v3, "Multiple exponential symbols"

    .line 4371
    invoke-direct {v0, v3, v1}, Lcom/ibm/icu/text/DecimalFormat;->patternError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_35
    if-ltz v9, :cond_36

    const-string v3, "Grouping separator in exponential"

    .line 4374
    invoke-direct {v0, v3, v1}, Lcom/ibm/icu/text/DecimalFormat;->patternError(Ljava/lang/String;Ljava/lang/String;)V

    .line 4376
    :cond_36
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v13, v3

    .line 4378
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v13, v3, :cond_37

    invoke-virtual {v1, v13}, Ljava/lang/String;->charAt(I)C

    move-result v3

    move/from16 v14, v16

    if-ne v3, v14, :cond_38

    add-int/lit8 v13, v13, 0x1

    const/16 v34, 0x1

    goto :goto_1d

    :cond_37
    move/from16 v14, v16

    :cond_38
    :goto_1d
    move/from16 v16, v4

    const/4 v3, 0x0

    .line 4385
    :goto_1e
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v13, v4, :cond_39

    invoke-virtual {v1, v13}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v4, v2, :cond_39

    add-int/lit8 v3, v3, 0x1

    int-to-byte v3, v3

    add-int/lit8 v13, v13, 0x1

    goto :goto_1e

    :cond_39
    add-int v4, v28, v25

    move/from16 v18, v2

    const/4 v2, 0x1

    if-ge v4, v2, :cond_3a

    add-int v4, v8, v27

    if-lt v4, v2, :cond_3c

    :cond_3a
    if-lez v8, :cond_3b

    if-gtz v28, :cond_3c

    :cond_3b
    if-ge v3, v2, :cond_3d

    :cond_3c
    const-string v4, "Malformed exponential"

    .line 4396
    invoke-direct {v0, v4, v1}, Lcom/ibm/icu/text/DecimalFormat;->patternError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3d
    move/from16 v38, v3

    goto :goto_1f

    :cond_3e
    move/from16 v18, v2

    move/from16 v14, v16

    move/from16 v3, v38

    const/4 v2, 0x1

    move/from16 v16, v4

    :goto_1f
    add-int/lit8 v3, v13, -0x1

    move/from16 v26, v8

    move/from16 v33, v13

    move v4, v15

    move-object/from16 v15, v19

    move/from16 v8, v29

    move v13, v3

    move/from16 v29, v9

    :goto_20
    const/4 v3, 0x2

    :goto_21
    add-int/2addr v13, v2

    move/from16 v2, v18

    move/from16 v44, v42

    move/from16 v9, v48

    move-object/from16 v18, v6

    move/from16 v42, v8

    move v6, v12

    move/from16 v12, v31

    move v8, v5

    move/from16 v31, v10

    move/from16 v5, v36

    move/from16 v10, v45

    move/from16 v36, v4

    move/from16 v4, v16

    move/from16 v16, v14

    move v14, v3

    goto/16 :goto_2

    :cond_3f
    move/from16 v48, v9

    move/from16 v9, v29

    move/from16 v10, v31

    move/from16 v15, v36

    move/from16 v3, v38

    move/from16 v29, v42

    move/from16 v42, v44

    move/from16 v36, v5

    move v5, v8

    move/from16 v31, v12

    move/from16 v8, v26

    move v12, v6

    move-object/from16 v6, v18

    move/from16 v18, v2

    move/from16 v2, v16

    move/from16 v16, v4

    move/from16 v26, v2

    move v4, v13

    const/4 v2, 0x3

    const/4 v13, 0x0

    :goto_22
    if-eq v14, v2, :cond_40

    const/4 v2, 0x4

    if-ne v14, v2, :cond_41

    :cond_40
    const-string v2, "Unterminated quote"

    .line 4530
    invoke-direct {v0, v2, v1}, Lcom/ibm/icu/text/DecimalFormat;->patternError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_41
    if-nez v33, :cond_42

    .line 4534
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v33

    :cond_42
    move/from16 v2, v33

    if-nez v13, :cond_43

    .line 4538
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v13

    :cond_43
    if-nez v25, :cond_45

    if-nez v8, :cond_45

    if-lez v28, :cond_45

    if-ltz v15, :cond_45

    if-nez v15, :cond_44

    add-int/lit8 v25, v15, 0x1

    goto :goto_23

    :cond_44
    move/from16 v25, v15

    :goto_23
    sub-int v27, v28, v25

    const/16 v24, 0x1

    add-int/lit8 v28, v25, -0x1

    const/16 v25, 0x1

    goto :goto_24

    :cond_45
    const/16 v24, 0x1

    :goto_24
    move/from16 v50, v28

    move/from16 v28, v4

    move/from16 v4, v50

    if-gez v15, :cond_46

    if-lez v27, :cond_46

    if-eqz v8, :cond_47

    :cond_46
    if-ltz v15, :cond_48

    if-gtz v8, :cond_47

    if-lt v15, v4, :cond_47

    move/from16 v49, v5

    add-int v5, v4, v25

    if-gt v15, v5, :cond_4a

    goto :goto_25

    :cond_47
    move/from16 v49, v5

    goto :goto_26

    :cond_48
    move/from16 v49, v5

    :goto_25
    if-eqz v9, :cond_4a

    move/from16 v5, v30

    if-eqz v5, :cond_4b

    if-lez v8, :cond_49

    if-gtz v25, :cond_4b

    :cond_49
    move-object/from16 v30, v6

    const/4 v6, 0x2

    if-le v14, v6, :cond_4c

    goto :goto_27

    :cond_4a
    :goto_26
    move/from16 v5, v30

    :cond_4b
    move-object/from16 v30, v6

    const/4 v6, 0x2

    :goto_27
    const-string v14, "Malformed pattern"

    .line 4573
    invoke-direct {v0, v14, v1}, Lcom/ibm/icu/text/DecimalFormat;->patternError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4c
    if-ltz v10, :cond_51

    move/from16 v14, v22

    if-ne v10, v14, :cond_4d

    move/from16 v6, v32

    const/4 v10, 0x0

    goto :goto_28

    :cond_4d
    add-int/lit8 v14, v10, 0x2

    move/from16 v6, v32

    if-ne v14, v6, :cond_4e

    const/4 v10, 0x1

    goto :goto_28

    :cond_4e
    if-ne v10, v2, :cond_4f

    const/4 v10, 0x2

    goto :goto_28

    :cond_4f
    if-ne v14, v13, :cond_50

    const/4 v10, 0x3

    goto :goto_28

    :cond_50
    const-string v13, "Illegal pad position"

    .line 4587
    invoke-direct {v0, v13, v1}, Lcom/ibm/icu/text/DecimalFormat;->patternError(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_28

    :cond_51
    move/from16 v6, v32

    :goto_28
    if-nez v36, :cond_63

    .line 4597
    invoke-virtual/range {v23 .. v23}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    iput-object v13, v0, Lcom/ibm/icu/text/DecimalFormat;->negPrefixPattern:Ljava/lang/String;

    iput-object v13, v0, Lcom/ibm/icu/text/DecimalFormat;->posPrefixPattern:Ljava/lang/String;

    .line 4598
    invoke-virtual/range {v19 .. v19}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    iput-object v13, v0, Lcom/ibm/icu/text/DecimalFormat;->negSuffixPattern:Ljava/lang/String;

    iput-object v13, v0, Lcom/ibm/icu/text/DecimalFormat;->posSuffixPattern:Ljava/lang/String;

    if-ltz v3, :cond_52

    const/4 v13, 0x1

    goto :goto_29

    :cond_52
    const/4 v13, 0x0

    .line 4600
    :goto_29
    iput-boolean v13, v0, Lcom/ibm/icu/text/DecimalFormat;->useExponentialNotation:Z

    if-eqz v13, :cond_53

    .line 4602
    iput-byte v3, v0, Lcom/ibm/icu/text/DecimalFormat;->minExponentDigits:B

    move/from16 v3, v34

    .line 4603
    iput-boolean v3, v0, Lcom/ibm/icu/text/DecimalFormat;->exponentSignAlwaysShown:Z

    :cond_53
    add-int v25, v4, v25

    add-int v3, v25, v27

    if-ltz v15, :cond_54

    move v13, v15

    goto :goto_2a

    :cond_54
    move v13, v3

    :goto_2a
    if-lez v8, :cond_55

    const/4 v14, 0x1

    goto :goto_2b

    :cond_55
    const/4 v14, 0x0

    .line 4611
    :goto_2b
    invoke-virtual {v0, v14}, Lcom/ibm/icu/text/DecimalFormat;->setSignificantDigitsUsed(Z)V

    if-eqz v14, :cond_56

    .line 4613
    invoke-virtual {v0, v8}, Lcom/ibm/icu/text/DecimalFormat;->setMinimumSignificantDigits(I)V

    add-int v4, v8, v27

    .line 4614
    invoke-virtual {v0, v4}, Lcom/ibm/icu/text/DecimalFormat;->setMaximumSignificantDigits(I)V

    goto :goto_2f

    :cond_56
    sub-int v8, v13, v4

    .line 4617
    invoke-virtual {v0, v8}, Lcom/ibm/icu/text/DecimalFormat;->setMinimumIntegerDigits(I)V

    .line 4621
    iget-boolean v14, v0, Lcom/ibm/icu/text/DecimalFormat;->useExponentialNotation:Z

    if-eqz v14, :cond_57

    add-int/2addr v4, v8

    goto :goto_2c

    :cond_57
    const/16 v4, 0x135

    :goto_2c
    invoke-virtual {v0, v4}, Lcom/ibm/icu/text/DecimalFormat;->setMaximumIntegerDigits(I)V

    if-ltz v15, :cond_58

    sub-int v4, v3, v15

    goto :goto_2d

    :cond_58
    const/4 v4, 0x0

    .line 4623
    :goto_2d
    invoke-virtual {v0, v4}, Lcom/ibm/icu/text/DecimalFormat;->setMaximumFractionDigits(I)V

    if-ltz v15, :cond_59

    sub-int v4, v25, v15

    goto :goto_2e

    :cond_59
    const/4 v4, 0x0

    .line 4625
    :goto_2e
    invoke-virtual {v0, v4}, Lcom/ibm/icu/text/DecimalFormat;->setMinimumFractionDigits(I)V

    :goto_2f
    if-lez v9, :cond_5a

    const/4 v4, 0x1

    goto :goto_30

    :cond_5a
    const/4 v4, 0x0

    .line 4628
    :goto_30
    invoke-virtual {v0, v4}, Lcom/ibm/icu/text/DecimalFormat;->setGroupingUsed(Z)V

    if-lez v9, :cond_5b

    move v4, v9

    goto :goto_31

    :cond_5b
    const/4 v4, 0x0

    .line 4629
    :goto_31
    iput-byte v4, v0, Lcom/ibm/icu/text/DecimalFormat;->groupingSize:B

    if-lez v5, :cond_5c

    if-eq v5, v9, :cond_5c

    goto :goto_32

    :cond_5c
    const/4 v5, 0x0

    .line 4630
    :goto_32
    iput-byte v5, v0, Lcom/ibm/icu/text/DecimalFormat;->groupingSize2:B

    move/from16 v8, v29

    .line 4632
    iput v8, v0, Lcom/ibm/icu/text/DecimalFormat;->multiplier:I

    if-eqz v15, :cond_5e

    if-ne v15, v3, :cond_5d

    goto :goto_33

    :cond_5d
    const/4 v3, 0x0

    goto :goto_34

    :cond_5e
    :goto_33
    const/4 v3, 0x1

    .line 4633
    :goto_34
    invoke-virtual {v0, v3}, Lcom/ibm/icu/text/DecimalFormat;->setDecimalSeparatorAlwaysShown(Z)V

    if-ltz v10, :cond_5f

    .line 4635
    iput v10, v0, Lcom/ibm/icu/text/DecimalFormat;->padPosition:I

    sub-int/2addr v2, v6

    .line 4636
    iput v2, v0, Lcom/ibm/icu/text/DecimalFormat;->formatWidth:I

    move/from16 v2, v35

    .line 4637
    iput-char v2, v0, Lcom/ibm/icu/text/DecimalFormat;->pad:C

    goto :goto_35

    :cond_5f
    const/4 v2, 0x0

    .line 4639
    iput v2, v0, Lcom/ibm/icu/text/DecimalFormat;->formatWidth:I

    :goto_35
    move-wide/from16 v2, v40

    cmp-long v4, v2, v20

    if-eqz v4, :cond_62

    sub-int v14, v37, v13

    if-lez v14, :cond_60

    move v4, v14

    goto :goto_36

    :cond_60
    const/4 v4, 0x0

    .line 4645
    :goto_36
    invoke-static {v2, v3, v4}, Lcom/ibm/icu/math/BigDecimal;->valueOf(JI)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v2

    iput-object v2, v0, Lcom/ibm/icu/text/DecimalFormat;->roundingIncrementICU:Lcom/ibm/icu/math/BigDecimal;

    if-gez v14, :cond_61

    neg-int v3, v14

    .line 4647
    invoke-virtual {v2, v3}, Lcom/ibm/icu/math/BigDecimal;->movePointRight(I)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v2

    iput-object v2, v0, Lcom/ibm/icu/text/DecimalFormat;->roundingIncrementICU:Lcom/ibm/icu/math/BigDecimal;

    .line 4649
    :cond_61
    invoke-direct/range {p0 .. p0}, Lcom/ibm/icu/text/DecimalFormat;->setRoundingDouble()V

    const/4 v2, 0x6

    .line 4650
    iput v2, v0, Lcom/ibm/icu/text/DecimalFormat;->roundingMode:I

    goto :goto_37

    :cond_62
    const/4 v2, 0x0

    .line 4652
    move-object v13, v2

    check-cast v13, Lcom/ibm/icu/math/BigDecimal;

    invoke-virtual {v0, v13}, Lcom/ibm/icu/text/DecimalFormat;->setRoundingIncrement(Lcom/ibm/icu/math/BigDecimal;)V

    :goto_37
    move/from16 v2, v43

    .line 4656
    iput v2, v0, Lcom/ibm/icu/text/DecimalFormat;->currencySignCount:I

    goto :goto_38

    .line 4660
    :cond_63
    invoke-virtual/range {v23 .. v23}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/ibm/icu/text/DecimalFormat;->negPrefixPattern:Ljava/lang/String;

    .line 4661
    invoke-virtual/range {v19 .. v19}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/ibm/icu/text/DecimalFormat;->negSuffixPattern:Ljava/lang/String;

    const/16 v17, 0x1

    :goto_38
    add-int/lit8 v5, v36, 0x1

    move v6, v12

    move/from16 v4, v16

    move/from16 v2, v18

    move/from16 v16, v26

    move/from16 v14, v28

    move-object/from16 v18, v30

    move/from16 v12, v31

    move/from16 v15, v39

    move/from16 v3, v42

    move/from16 v10, v45

    move/from16 v9, v48

    move/from16 v8, v49

    goto/16 :goto_1

    .line 4668
    :cond_64
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_65

    const-string v2, ""

    .line 4669
    iput-object v2, v0, Lcom/ibm/icu/text/DecimalFormat;->posSuffixPattern:Ljava/lang/String;

    iput-object v2, v0, Lcom/ibm/icu/text/DecimalFormat;->posPrefixPattern:Ljava/lang/String;

    const/4 v2, 0x0

    .line 4670
    invoke-virtual {v0, v2}, Lcom/ibm/icu/text/DecimalFormat;->setMinimumIntegerDigits(I)V

    const/16 v3, 0x135

    .line 4671
    invoke-virtual {v0, v3}, Lcom/ibm/icu/text/DecimalFormat;->setMaximumIntegerDigits(I)V

    .line 4672
    invoke-virtual {v0, v2}, Lcom/ibm/icu/text/DecimalFormat;->setMinimumFractionDigits(I)V

    const/16 v2, 0x154

    .line 4673
    invoke-virtual {v0, v2}, Lcom/ibm/icu/text/DecimalFormat;->setMaximumFractionDigits(I)V

    :cond_65
    if-eqz v17, :cond_66

    .line 4682
    iget-object v2, v0, Lcom/ibm/icu/text/DecimalFormat;->negPrefixPattern:Ljava/lang/String;

    iget-object v3, v0, Lcom/ibm/icu/text/DecimalFormat;->posPrefixPattern:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_67

    iget-object v2, v0, Lcom/ibm/icu/text/DecimalFormat;->negSuffixPattern:Ljava/lang/String;

    iget-object v3, v0, Lcom/ibm/icu/text/DecimalFormat;->posSuffixPattern:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_67

    .line 4685
    :cond_66
    iget-object v2, v0, Lcom/ibm/icu/text/DecimalFormat;->posSuffixPattern:Ljava/lang/String;

    iput-object v2, v0, Lcom/ibm/icu/text/DecimalFormat;->negSuffixPattern:Ljava/lang/String;

    .line 4686
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v3, 0x2d

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/ibm/icu/text/DecimalFormat;->posPrefixPattern:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/ibm/icu/text/DecimalFormat;->negPrefixPattern:Ljava/lang/String;

    :cond_67
    const/4 v2, 0x0

    .line 4688
    invoke-virtual {v0, v2, v2}, Lcom/ibm/icu/text/DecimalFormat;->setLocale(Lcom/ibm/icu/util/ULocale;Lcom/ibm/icu/util/ULocale;)V

    .line 4690
    iput-object v1, v0, Lcom/ibm/icu/text/DecimalFormat;->formatPattern:Ljava/lang/String;

    .line 4693
    iget v1, v0, Lcom/ibm/icu/text/DecimalFormat;->currencySignCount:I

    if-lez v1, :cond_69

    .line 4696
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/DecimalFormat;->getCurrency()Lcom/ibm/icu/util/Currency;

    move-result-object v1

    if-eqz v1, :cond_68

    .line 4698
    invoke-virtual {v1}, Lcom/ibm/icu/util/Currency;->getRoundingIncrement()D

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/ibm/icu/text/DecimalFormat;->setRoundingIncrement(D)V

    .line 4699
    invoke-virtual {v1}, Lcom/ibm/icu/util/Currency;->getDefaultFractionDigits()I

    move-result v1

    .line 4700
    invoke-virtual {v0, v1}, Lcom/ibm/icu/text/DecimalFormat;->setMinimumFractionDigits(I)V

    .line 4701
    invoke-virtual {v0, v1}, Lcom/ibm/icu/text/DecimalFormat;->setMaximumFractionDigits(I)V

    .line 4705
    :cond_68
    iget v1, v0, Lcom/ibm/icu/text/DecimalFormat;->currencySignCount:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_69

    iget-object v1, v0, Lcom/ibm/icu/text/DecimalFormat;->currencyPluralInfo:Lcom/ibm/icu/text/CurrencyPluralInfo;

    if-nez v1, :cond_69

    .line 4707
    new-instance v1, Lcom/ibm/icu/text/CurrencyPluralInfo;

    iget-object v2, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v2}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getULocale()Lcom/ibm/icu/util/ULocale;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/ibm/icu/text/CurrencyPluralInfo;-><init>(Lcom/ibm/icu/util/ULocale;)V

    iput-object v1, v0, Lcom/ibm/icu/text/DecimalFormat;->currencyPluralInfo:Lcom/ibm/icu/text/CurrencyPluralInfo;

    :cond_69
    return-void
.end method

.method private compareAffix(Ljava/lang/String;IZZLjava/lang/String;I[Lcom/ibm/icu/util/Currency;)I
    .locals 6

    if-nez p7, :cond_4

    .line 2520
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->currencyChoice:Ljava/text/ChoiceFormat;

    if-nez v0, :cond_4

    iget v0, p0, Lcom/ibm/icu/text/DecimalFormat;->currencySignCount:I

    if-lez v0, :cond_0

    goto :goto_2

    :cond_0
    if-eqz p4, :cond_2

    if-eqz p3, :cond_1

    .line 2524
    iget-object p3, p0, Lcom/ibm/icu/text/DecimalFormat;->negativePrefix:Ljava/lang/String;

    goto :goto_0

    :cond_1
    iget-object p3, p0, Lcom/ibm/icu/text/DecimalFormat;->positivePrefix:Ljava/lang/String;

    :goto_0
    invoke-static {p3, p1, p2}, Lcom/ibm/icu/text/DecimalFormat;->compareSimpleAffix(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p1

    return p1

    :cond_2
    if-eqz p3, :cond_3

    .line 2526
    iget-object p3, p0, Lcom/ibm/icu/text/DecimalFormat;->negativeSuffix:Ljava/lang/String;

    goto :goto_1

    :cond_3
    iget-object p3, p0, Lcom/ibm/icu/text/DecimalFormat;->positiveSuffix:Ljava/lang/String;

    :goto_1
    invoke-static {p3, p1, p2}, Lcom/ibm/icu/text/DecimalFormat;->compareSimpleAffix(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p1

    return p1

    :cond_4
    :goto_2
    move-object v0, p0

    move-object v1, p5

    move-object v2, p1

    move v3, p2

    move v4, p6

    move-object v5, p7

    .line 2521
    invoke-direct/range {v0 .. v5}, Lcom/ibm/icu/text/DecimalFormat;->compareComplexAffix(Ljava/lang/String;Ljava/lang/String;II[Lcom/ibm/icu/util/Currency;)I

    move-result p1

    return p1
.end method

.method private compareComplexAffix(Ljava/lang/String;Ljava/lang/String;II[Lcom/ibm/icu/util/Currency;)I
    .locals 7

    const/4 v0, -0x1

    const/4 v1, 0x0

    move v3, p3

    const/4 v2, 0x0

    .line 2636
    :cond_0
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v2, v4, :cond_11

    if-ltz v3, :cond_11

    add-int/lit8 v4, v2, 0x1

    .line 2637
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v5, 0x27

    if-ne v2, v5, :cond_3

    .line 2640
    :goto_1
    invoke-virtual {p1, v5, v4}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    if-ne v2, v4, :cond_1

    .line 2642
    invoke-static {p2, v3, v5}, Lcom/ibm/icu/text/DecimalFormat;->match(Ljava/lang/String;II)I

    move-result v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    if-le v2, v4, :cond_2

    .line 2646
    invoke-virtual {p1, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {p2, v3, v4}, Lcom/ibm/icu/text/DecimalFormat;->match(Ljava/lang/String;ILjava/lang/String;)I

    move-result v3

    add-int/lit8 v2, v2, 0x1

    .line 2648
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v2, v4, :cond_0

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v4, v5, :cond_0

    .line 2649
    invoke-static {p2, v3, v5}, Lcom/ibm/icu/text/DecimalFormat;->match(Ljava/lang/String;II)I

    move-result v3

    add-int/lit8 v4, v2, 0x1

    goto :goto_1

    .line 2658
    :cond_2
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_3
    const/16 v5, 0x25

    if-eq v2, v5, :cond_f

    const/16 v5, 0x2d

    if-eq v2, v5, :cond_e

    const/16 v5, 0xa4

    if-eq v2, v5, :cond_5

    const/16 v5, 0x2030

    if-eq v2, v5, :cond_4

    goto/16 :goto_6

    .line 2716
    :cond_4
    iget-object v2, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v2}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getPerMill()C

    move-result v2

    goto/16 :goto_6

    .line 2671
    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v6, 0x1

    if-ge v4, v2, :cond_6

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v2, v5, :cond_6

    const/4 v2, 0x1

    goto :goto_2

    :cond_6
    const/4 v2, 0x0

    :goto_2
    if-eqz v2, :cond_7

    add-int/lit8 v4, v4, 0x1

    .line 2675
    :cond_7
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v4, v2, :cond_8

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v2, v5, :cond_8

    goto :goto_3

    :cond_8
    const/4 v6, 0x0

    :goto_3
    if-eqz v6, :cond_9

    add-int/lit8 v4, v4, 0x1

    :cond_9
    move v2, v4

    .line 2683
    sget-object v4, Lcom/ibm/icu/util/ULocale;->VALID_LOCALE:Lcom/ibm/icu/util/ULocale$Type;

    invoke-virtual {p0, v4}, Lcom/ibm/icu/text/DecimalFormat;->getLocale(Lcom/ibm/icu/util/ULocale$Type;)Lcom/ibm/icu/util/ULocale;

    move-result-object v4

    if-nez v4, :cond_a

    .line 2686
    iget-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    sget-object v5, Lcom/ibm/icu/util/ULocale;->VALID_LOCALE:Lcom/ibm/icu/util/ULocale$Type;

    invoke-virtual {v4, v5}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getLocale(Lcom/ibm/icu/util/ULocale$Type;)Lcom/ibm/icu/util/ULocale;

    move-result-object v4

    .line 2689
    :cond_a
    new-instance v5, Ljava/text/ParsePosition;

    invoke-direct {v5, v3}, Ljava/text/ParsePosition;-><init>(I)V

    .line 2691
    invoke-static {v4, p2, p4, v5}, Lcom/ibm/icu/util/Currency;->parse(Lcom/ibm/icu/util/ULocale;Ljava/lang/String;ILjava/text/ParsePosition;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_d

    if-eqz p5, :cond_b

    .line 2696
    invoke-static {v3}, Lcom/ibm/icu/util/Currency;->getInstance(Ljava/lang/String;)Lcom/ibm/icu/util/Currency;

    move-result-object v3

    aput-object v3, p5, v1

    goto :goto_4

    .line 2701
    :cond_b
    invoke-virtual {p0}, Lcom/ibm/icu/text/DecimalFormat;->getEffectiveCurrency()Lcom/ibm/icu/util/Currency;

    move-result-object v4

    .line 2702
    invoke-virtual {v4}, Lcom/ibm/icu/util/Currency;->getCurrencyCode()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_c

    goto :goto_5

    .line 2707
    :cond_c
    :goto_4
    invoke-virtual {v5}, Ljava/text/ParsePosition;->getIndex()I

    move-result v3

    goto/16 :goto_0

    :cond_d
    :goto_5
    const/4 v3, -0x1

    goto/16 :goto_0

    .line 2719
    :cond_e
    iget-object v2, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v2}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getMinusSign()C

    move-result v2

    goto :goto_6

    .line 2713
    :cond_f
    iget-object v2, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v2}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getPercent()C

    move-result v2

    .line 2722
    :goto_6
    invoke-static {p2, v3, v2}, Lcom/ibm/icu/text/DecimalFormat;->match(Ljava/lang/String;II)I

    move-result v3

    .line 2723
    invoke-static {v2}, Lcom/ibm/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 2724
    invoke-static {p1, v4}, Lcom/ibm/icu/text/DecimalFormat;->skipPatternWhiteSpace(Ljava/lang/String;I)I

    move-result v2

    goto/16 :goto_0

    :cond_10
    move v2, v4

    goto/16 :goto_0

    :cond_11
    sub-int/2addr v3, p3

    return v3
.end method

.method private static compareSimpleAffix(Ljava/lang/String;Ljava/lang/String;I)I
    .locals 8

    const/4 v0, 0x0

    move v2, p2

    const/4 v1, 0x0

    .line 2543
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_6

    .line 2544
    invoke-static {p0, v1}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result v3

    .line 2545
    invoke-static {v3}, Lcom/ibm/icu/text/UTF16;->getCharCount(I)I

    move-result v4

    .line 2546
    invoke-static {v3}, Lcom/ibm/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result v5

    const/4 v6, -0x1

    if-eqz v5, :cond_4

    const/4 v5, 0x0

    .line 2552
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v7

    if-ge v2, v7, :cond_2

    invoke-static {p1, v2}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result v7

    if-ne v7, v3, :cond_2

    const/4 v5, 0x1

    add-int/2addr v1, v4

    add-int/2addr v2, v4

    .line 2556
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ne v1, v3, :cond_1

    goto :goto_1

    .line 2559
    :cond_1
    invoke-static {p0, v1}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result v3

    .line 2560
    invoke-static {v3}, Lcom/ibm/icu/text/UTF16;->getCharCount(I)I

    move-result v4

    .line 2561
    invoke-static {v3}, Lcom/ibm/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result v7

    if-nez v7, :cond_0

    .line 2567
    :cond_2
    :goto_1
    invoke-static {p0, v1}, Lcom/ibm/icu/text/DecimalFormat;->skipPatternWhiteSpace(Ljava/lang/String;I)I

    move-result v1

    .line 2572
    invoke-static {p1, v2}, Lcom/ibm/icu/text/DecimalFormat;->skipUWhiteSpace(Ljava/lang/String;I)I

    move-result v3

    if-ne v3, v2, :cond_3

    if-nez v5, :cond_3

    return v6

    .line 2579
    :cond_3
    invoke-static {p0, v1}, Lcom/ibm/icu/text/DecimalFormat;->skipUWhiteSpace(Ljava/lang/String;I)I

    move-result v1

    move v2, v3

    goto :goto_0

    .line 2581
    :cond_4
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v2, v5, :cond_5

    invoke-static {p1, v2}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result v5

    if-ne v5, v3, :cond_5

    add-int/2addr v1, v4

    add-int/2addr v2, v4

    goto :goto_0

    :cond_5
    return v6

    :cond_6
    sub-int/2addr v2, p2

    return v2
.end method

.method private countCodePoints(Ljava/lang/String;II)I
    .locals 2

    const/4 v0, 0x0

    :goto_0
    if-ge p2, p3, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 2464
    invoke-static {p1, p2}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Lcom/ibm/icu/text/UTF16;->getCharCount(I)I

    move-result v1

    add-int/2addr p2, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method private create(Ljava/lang/String;Lcom/ibm/icu/text/DecimalFormatSymbols;Lcom/ibm/icu/text/CurrencyPluralInfo;I)V
    .locals 1

    const/4 v0, 0x6

    if-eq p4, v0, :cond_0

    .line 739
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/DecimalFormat;->createFromPatternAndSymbols(Ljava/lang/String;Lcom/ibm/icu/text/DecimalFormatSymbols;)V

    goto :goto_0

    .line 742
    :cond_0
    invoke-virtual {p2}, Lcom/ibm/icu/text/DecimalFormatSymbols;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ibm/icu/text/DecimalFormatSymbols;

    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    .line 743
    iput-object p3, p0, Lcom/ibm/icu/text/DecimalFormat;->currencyPluralInfo:Lcom/ibm/icu/text/CurrencyPluralInfo;

    const-string p1, "other"

    .line 749
    invoke-virtual {p3, p1}, Lcom/ibm/icu/text/CurrencyPluralInfo;->getCurrencyPluralPattern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    .line 751
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/DecimalFormat;->applyPatternWithoutExpandAffix(Ljava/lang/String;Z)V

    .line 752
    invoke-direct {p0}, Lcom/ibm/icu/text/DecimalFormat;->setCurrencyForSymbols()V

    .line 754
    :goto_0
    iput p4, p0, Lcom/ibm/icu/text/DecimalFormat;->style:I

    return-void
.end method

.method private createFromPatternAndSymbols(Ljava/lang/String;Lcom/ibm/icu/text/DecimalFormatSymbols;)V
    .locals 0

    .line 691
    invoke-virtual {p2}, Lcom/ibm/icu/text/DecimalFormatSymbols;->clone()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/ibm/icu/text/DecimalFormatSymbols;

    iput-object p2, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    .line 692
    invoke-direct {p0}, Lcom/ibm/icu/text/DecimalFormat;->setCurrencyForSymbols()V

    const/4 p2, 0x0

    .line 693
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/DecimalFormat;->applyPatternWithoutExpandAffix(Ljava/lang/String;Z)V

    .line 694
    iget p1, p0, Lcom/ibm/icu/text/DecimalFormat;->currencySignCount:I

    const/4 p2, 0x3

    if-ne p1, p2, :cond_0

    .line 695
    new-instance p1, Lcom/ibm/icu/text/CurrencyPluralInfo;

    iget-object p2, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {p2}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getULocale()Lcom/ibm/icu/util/ULocale;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/ibm/icu/text/CurrencyPluralInfo;-><init>(Lcom/ibm/icu/util/ULocale;)V

    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormat;->currencyPluralInfo:Lcom/ibm/icu/text/CurrencyPluralInfo;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 697
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/DecimalFormat;->expandAffixAdjustWidth(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private equals(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x1

    if-eqz p1, :cond_2

    if-nez p2, :cond_0

    goto :goto_0

    .line 3559
    :cond_0
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    .line 3562
    :cond_1
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/DecimalFormat;->unquote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p2}, Lcom/ibm/icu/text/DecimalFormat;->unquote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_2
    :goto_0
    if-nez p1, :cond_3

    if-nez p2, :cond_3

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method private expandAffix(Ljava/lang/String;Ljava/lang/String;Ljava/lang/StringBuffer;Z)V
    .locals 7

    const/4 v0, 0x0

    .line 3713
    invoke-virtual {p3, v0}, Ljava/lang/StringBuffer;->setLength(I)V

    const/4 v1, 0x0

    .line 3714
    :cond_0
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_11

    add-int/lit8 v2, v1, 0x1

    .line 3715
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x27

    if-ne v1, v3, :cond_3

    .line 3718
    :goto_1
    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    if-ne v1, v2, :cond_1

    .line 3720
    invoke-virtual {p3, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    if-le v1, v2, :cond_2

    .line 3724
    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v1, v1, 0x1

    .line 3726
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v2, v3, :cond_0

    .line 3727
    invoke-virtual {p3, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 v2, v1, 0x1

    goto :goto_1

    .line 3736
    :cond_2
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_3
    const/16 v3, 0x25

    if-eq v1, v3, :cond_10

    const/16 v3, 0x2d

    if-eq v1, v3, :cond_f

    const/16 v3, 0xa4

    if-eq v1, v3, :cond_5

    const/16 v3, 0x2030

    if-eq v1, v3, :cond_4

    goto/16 :goto_5

    .line 3808
    :cond_4
    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v1}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getPerMill()C

    move-result v1

    goto/16 :goto_5

    .line 3747
    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v4, 0x1

    if-ge v2, v1, :cond_6

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-ne v1, v3, :cond_6

    const/4 v1, 0x1

    goto :goto_2

    :cond_6
    const/4 v1, 0x0

    :goto_2
    if-eqz v1, :cond_7

    add-int/lit8 v2, v2, 0x1

    .line 3751
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v2, v5, :cond_7

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-ne v5, v3, :cond_7

    add-int/lit8 v2, v2, 0x1

    const/4 v1, 0x0

    const/4 v5, 0x1

    goto :goto_3

    :cond_7
    const/4 v5, 0x0

    .line 3758
    :goto_3
    invoke-virtual {p0}, Lcom/ibm/icu/text/DecimalFormat;->getCurrency()Lcom/ibm/icu/util/Currency;

    move-result-object v6

    if-eqz v6, :cond_d

    if-eqz v5, :cond_8

    if-eqz p2, :cond_8

    new-array v1, v4, [Z

    .line 3765
    iget-object v3, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v3}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getULocale()Lcom/ibm/icu/util/ULocale;

    move-result-object v3

    const/4 v4, 0x2

    invoke-virtual {v6, v3, v4, p2, v1}, Lcom/ibm/icu/util/Currency;->getName(Lcom/ibm/icu/util/ULocale;ILjava/lang/String;[Z)Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_8
    if-nez v1, :cond_c

    new-array v1, v4, [Z

    .line 3769
    iget-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v4}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getULocale()Lcom/ibm/icu/util/ULocale;

    move-result-object v4

    invoke-virtual {v6, v4, v0, v1}, Lcom/ibm/icu/util/Currency;->getName(Lcom/ibm/icu/util/ULocale;I[Z)Ljava/lang/String;

    move-result-object v4

    .line 3771
    aget-boolean v1, v1, v0

    if-eqz v1, :cond_b

    if-nez p4, :cond_a

    .line 3779
    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->currencyChoice:Ljava/text/ChoiceFormat;

    if-nez v1, :cond_9

    .line 3780
    new-instance v1, Ljava/text/ChoiceFormat;

    invoke-direct {v1, v4}, Ljava/text/ChoiceFormat;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->currencyChoice:Ljava/text/ChoiceFormat;

    .line 3788
    :cond_9
    invoke-static {v3}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    .line 3790
    :cond_a
    new-instance v1, Ljava/text/FieldPosition;

    invoke-direct {v1, v0}, Ljava/text/FieldPosition;-><init>(I)V

    .line 3791
    iget-object v3, p0, Lcom/ibm/icu/text/DecimalFormat;->currencyChoice:Ljava/text/ChoiceFormat;

    iget-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    invoke-virtual {v4}, Lcom/ibm/icu/text/DigitList;->getDouble()D

    move-result-wide v4

    invoke-virtual {v3, v4, v5, p3, v1}, Ljava/text/ChoiceFormat;->format(DLjava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;

    goto :goto_6

    :cond_b
    move-object v1, v4

    goto :goto_4

    .line 3796
    :cond_c
    invoke-virtual {v6}, Lcom/ibm/icu/util/Currency;->getCurrencyCode()Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_d
    if-eqz v1, :cond_e

    .line 3799
    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v1}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getInternationalCurrencySymbol()Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_e
    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v1}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getCurrencySymbol()Ljava/lang/String;

    move-result-object v1

    .line 3802
    :goto_4
    invoke-virtual {p3, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_6

    .line 3811
    :cond_f
    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v1}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getMinusSign()C

    move-result v1

    goto :goto_5

    .line 3805
    :cond_10
    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v1}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getPercent()C

    move-result v1

    .line 3814
    :goto_5
    invoke-virtual {p3, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :goto_6
    move v1, v2

    goto/16 :goto_0

    :cond_11
    return-void
.end method

.method private expandAffixAdjustWidth(Ljava/lang/String;)V
    .locals 2

    .line 4209
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/DecimalFormat;->expandAffixes(Ljava/lang/String;)V

    .line 4212
    iget p1, p0, Lcom/ibm/icu/text/DecimalFormat;->formatWidth:I

    if-lez p1, :cond_0

    .line 4213
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->positivePrefix:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->positiveSuffix:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v0, v1

    add-int/2addr p1, v0

    iput p1, p0, Lcom/ibm/icu/text/DecimalFormat;->formatWidth:I

    :cond_0
    return-void
.end method

.method private expandAffixes(Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x0

    .line 3656
    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->currencyChoice:Ljava/text/ChoiceFormat;

    .line 3659
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 3660
    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->posPrefixPattern:Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 3661
    invoke-direct {p0, v1, p1, v0, v2}, Lcom/ibm/icu/text/DecimalFormat;->expandAffix(Ljava/lang/String;Ljava/lang/String;Ljava/lang/StringBuffer;Z)V

    .line 3662
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->positivePrefix:Ljava/lang/String;

    .line 3664
    :cond_0
    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->posSuffixPattern:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 3665
    invoke-direct {p0, v1, p1, v0, v2}, Lcom/ibm/icu/text/DecimalFormat;->expandAffix(Ljava/lang/String;Ljava/lang/String;Ljava/lang/StringBuffer;Z)V

    .line 3666
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->positiveSuffix:Ljava/lang/String;

    .line 3668
    :cond_1
    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->negPrefixPattern:Ljava/lang/String;

    if-eqz v1, :cond_2

    .line 3669
    invoke-direct {p0, v1, p1, v0, v2}, Lcom/ibm/icu/text/DecimalFormat;->expandAffix(Ljava/lang/String;Ljava/lang/String;Ljava/lang/StringBuffer;Z)V

    .line 3670
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->negativePrefix:Ljava/lang/String;

    .line 3672
    :cond_2
    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->negSuffixPattern:Ljava/lang/String;

    if-eqz v1, :cond_3

    .line 3673
    invoke-direct {p0, v1, p1, v0, v2}, Lcom/ibm/icu/text/DecimalFormat;->expandAffix(Ljava/lang/String;Ljava/lang/String;Ljava/lang/StringBuffer;Z)V

    .line 3674
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormat;->negativeSuffix:Ljava/lang/String;

    :cond_3
    return-void
.end method

.method private format(DLjava/lang/StringBuffer;Ljava/text/FieldPosition;Z)Ljava/lang/StringBuffer;
    .locals 20

    move-object/from16 v9, p0

    move-object/from16 v0, p3

    move-object/from16 v5, p4

    move/from16 v8, p5

    const/4 v1, 0x0

    .line 781
    invoke-virtual {v5, v1}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    .line 782
    invoke-virtual {v5, v1}, Ljava/text/FieldPosition;->setEndIndex(I)V

    .line 784
    invoke-static/range {p1 .. p2}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 785
    invoke-virtual/range {p4 .. p4}, Ljava/text/FieldPosition;->getField()I

    move-result v2

    if-nez v2, :cond_0

    .line 786
    invoke-virtual/range {p3 .. p3}, Ljava/lang/StringBuffer;->length()I

    move-result v2

    invoke-virtual {v5, v2}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    goto :goto_0

    .line 787
    :cond_0
    invoke-virtual/range {p4 .. p4}, Ljava/text/FieldPosition;->getFieldAttribute()Ljava/text/Format$Field;

    move-result-object v2

    sget-object v3, Lcom/ibm/icu/text/NumberFormat$Field;->INTEGER:Lcom/ibm/icu/text/NumberFormat$Field;

    if-ne v2, v3, :cond_1

    .line 788
    invoke-virtual/range {p3 .. p3}, Ljava/lang/StringBuffer;->length()I

    move-result v2

    invoke-virtual {v5, v2}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    .line 791
    :cond_1
    :goto_0
    iget-object v2, v9, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v2}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getNaN()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    if-eqz v8, :cond_2

    .line 795
    sget-object v2, Lcom/ibm/icu/text/NumberFormat$Field;->INTEGER:Lcom/ibm/icu/text/NumberFormat$Field;

    invoke-virtual/range {p3 .. p3}, Ljava/lang/StringBuffer;->length()I

    move-result v3

    iget-object v4, v9, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v4}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getNaN()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-virtual/range {p3 .. p3}, Ljava/lang/StringBuffer;->length()I

    move-result v4

    invoke-direct {v9, v2, v3, v4}, Lcom/ibm/icu/text/DecimalFormat;->addAttribute(Lcom/ibm/icu/text/NumberFormat$Field;II)V

    .line 798
    :cond_2
    invoke-virtual/range {p4 .. p4}, Ljava/text/FieldPosition;->getField()I

    move-result v2

    if-nez v2, :cond_3

    .line 799
    invoke-virtual/range {p3 .. p3}, Ljava/lang/StringBuffer;->length()I

    move-result v2

    invoke-virtual {v5, v2}, Ljava/text/FieldPosition;->setEndIndex(I)V

    goto :goto_1

    .line 800
    :cond_3
    invoke-virtual/range {p4 .. p4}, Ljava/text/FieldPosition;->getFieldAttribute()Ljava/text/Format$Field;

    move-result-object v2

    sget-object v3, Lcom/ibm/icu/text/NumberFormat$Field;->INTEGER:Lcom/ibm/icu/text/NumberFormat$Field;

    if-ne v2, v3, :cond_4

    .line 801
    invoke-virtual/range {p3 .. p3}, Ljava/lang/StringBuffer;->length()I

    move-result v2

    invoke-virtual {v5, v2}, Ljava/text/FieldPosition;->setEndIndex(I)V

    .line 804
    :cond_4
    :goto_1
    invoke-direct {v9, v0, v5, v1, v1}, Lcom/ibm/icu/text/DecimalFormat;->addPadding(Ljava/lang/StringBuffer;Ljava/text/FieldPosition;II)V

    return-object v0

    .line 809
    :cond_5
    iget v2, v9, Lcom/ibm/icu/text/DecimalFormat;->multiplier:I

    const/4 v3, 0x1

    if-eq v2, v3, :cond_6

    int-to-double v6, v2

    .line 810
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v6, v6, p1

    goto :goto_2

    :cond_6
    move-wide/from16 v6, p1

    :goto_2
    const-wide/16 v10, 0x0

    cmpg-double v2, v6, v10

    if-ltz v2, :cond_8

    cmpl-double v2, v6, v10

    if-nez v2, :cond_7

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    div-double/2addr v12, v6

    cmpg-double v2, v12, v10

    if-gez v2, :cond_7

    goto :goto_3

    :cond_7
    const/4 v4, 0x0

    goto :goto_4

    :cond_8
    :goto_3
    const/4 v4, 0x1

    :goto_4
    if-eqz v4, :cond_9

    neg-double v6, v6

    :cond_9
    move-wide v12, v6

    .line 826
    iget-wide v14, v9, Lcom/ibm/icu/text/DecimalFormat;->roundingDouble:D

    cmpl-double v2, v14, v10

    if-lez v2, :cond_a

    .line 829
    iget-wide v6, v9, Lcom/ibm/icu/text/DecimalFormat;->roundingDoubleReciprocal:D

    iget v2, v9, Lcom/ibm/icu/text/DecimalFormat;->roundingMode:I

    move-wide/from16 v16, v6

    move/from16 v18, v2

    move/from16 v19, v4

    invoke-static/range {v12 .. v19}, Lcom/ibm/icu/text/DecimalFormat;->round(DDDIZ)D

    move-result-wide v6

    move-wide v12, v6

    .line 834
    :cond_a
    invoke-static {v12, v13}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 835
    invoke-direct {v9, v0, v4, v3, v8}, Lcom/ibm/icu/text/DecimalFormat;->appendAffix(Ljava/lang/StringBuffer;ZZZ)I

    move-result v2

    .line 837
    invoke-virtual/range {p4 .. p4}, Ljava/text/FieldPosition;->getField()I

    move-result v3

    if-nez v3, :cond_b

    .line 838
    invoke-virtual/range {p3 .. p3}, Ljava/lang/StringBuffer;->length()I

    move-result v3

    invoke-virtual {v5, v3}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    goto :goto_5

    .line 839
    :cond_b
    invoke-virtual/range {p4 .. p4}, Ljava/text/FieldPosition;->getFieldAttribute()Ljava/text/Format$Field;

    move-result-object v3

    sget-object v6, Lcom/ibm/icu/text/NumberFormat$Field;->INTEGER:Lcom/ibm/icu/text/NumberFormat$Field;

    if-ne v3, v6, :cond_c

    .line 840
    invoke-virtual/range {p3 .. p3}, Ljava/lang/StringBuffer;->length()I

    move-result v3

    invoke-virtual {v5, v3}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    .line 844
    :cond_c
    :goto_5
    iget-object v3, v9, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v3}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getInfinity()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    if-eqz v8, :cond_d

    .line 846
    sget-object v3, Lcom/ibm/icu/text/NumberFormat$Field;->INTEGER:Lcom/ibm/icu/text/NumberFormat$Field;

    invoke-virtual/range {p3 .. p3}, Ljava/lang/StringBuffer;->length()I

    move-result v6

    iget-object v7, v9, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v7}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getInfinity()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    sub-int/2addr v6, v7

    invoke-virtual/range {p3 .. p3}, Ljava/lang/StringBuffer;->length()I

    move-result v7

    invoke-direct {v9, v3, v6, v7}, Lcom/ibm/icu/text/DecimalFormat;->addAttribute(Lcom/ibm/icu/text/NumberFormat$Field;II)V

    .line 849
    :cond_d
    invoke-virtual/range {p4 .. p4}, Ljava/text/FieldPosition;->getField()I

    move-result v3

    if-nez v3, :cond_e

    .line 850
    invoke-virtual/range {p3 .. p3}, Ljava/lang/StringBuffer;->length()I

    move-result v3

    invoke-virtual {v5, v3}, Ljava/text/FieldPosition;->setEndIndex(I)V

    goto :goto_6

    .line 851
    :cond_e
    invoke-virtual/range {p4 .. p4}, Ljava/text/FieldPosition;->getFieldAttribute()Ljava/text/Format$Field;

    move-result-object v3

    sget-object v6, Lcom/ibm/icu/text/NumberFormat$Field;->INTEGER:Lcom/ibm/icu/text/NumberFormat$Field;

    if-ne v3, v6, :cond_f

    .line 852
    invoke-virtual/range {p3 .. p3}, Ljava/lang/StringBuffer;->length()I

    move-result v3

    invoke-virtual {v5, v3}, Ljava/text/FieldPosition;->setEndIndex(I)V

    .line 855
    :cond_f
    :goto_6
    invoke-direct {v9, v0, v4, v1, v8}, Lcom/ibm/icu/text/DecimalFormat;->appendAffix(Ljava/lang/StringBuffer;ZZZ)I

    move-result v1

    .line 857
    invoke-direct {v9, v0, v5, v2, v1}, Lcom/ibm/icu/text/DecimalFormat;->addPadding(Ljava/lang/StringBuffer;Ljava/text/FieldPosition;II)V

    return-object v0

    .line 863
    :cond_10
    iget-object v10, v9, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    monitor-enter v10

    .line 864
    :try_start_0
    iget-object v2, v9, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    invoke-direct {v9, v1}, Lcom/ibm/icu/text/DecimalFormat;->precision(Z)I

    move-result v6

    iget-boolean v7, v9, Lcom/ibm/icu/text/DecimalFormat;->useExponentialNotation:Z

    if-nez v7, :cond_11

    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/DecimalFormat;->areSignificantDigitsUsed()Z

    move-result v7

    if-nez v7, :cond_11

    const/4 v1, 0x1

    :cond_11
    invoke-virtual {v2, v12, v13, v6, v1}, Lcom/ibm/icu/text/DigitList;->set(DIZ)V

    const/4 v7, 0x0

    move-object/from16 v1, p0

    move-wide v2, v12

    move v6, v4

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v8, p5

    .line 866
    invoke-direct/range {v1 .. v8}, Lcom/ibm/icu/text/DecimalFormat;->subformat(DLjava/lang/StringBuffer;Ljava/text/FieldPosition;ZZZ)Ljava/lang/StringBuffer;

    move-result-object v0

    monitor-exit v10

    return-object v0

    :catchall_0
    move-exception v0

    .line 867
    monitor-exit v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method private format(JLjava/lang/StringBuffer;Ljava/text/FieldPosition;Z)Ljava/lang/StringBuffer;
    .locals 12

    move-object v9, p0

    move-wide v0, p1

    move-object v4, p3

    move-object/from16 v5, p4

    const/4 v2, 0x0

    .line 975
    invoke-virtual {v5, v2}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    .line 976
    invoke-virtual {v5, v2}, Ljava/text/FieldPosition;->setEndIndex(I)V

    .line 980
    iget-object v3, v9, Lcom/ibm/icu/text/DecimalFormat;->roundingIncrementICU:Lcom/ibm/icu/math/BigDecimal;

    if-eqz v3, :cond_0

    .line 981
    invoke-static {p1, p2}, Lcom/ibm/icu/math/BigDecimal;->valueOf(J)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v0

    invoke-virtual {p0, v0, p3, v5}, Lcom/ibm/icu/text/DecimalFormat;->format(Lcom/ibm/icu/math/BigDecimal;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;

    move-result-object v0

    return-object v0

    :cond_0
    const-wide/16 v6, 0x0

    const/4 v3, 0x1

    cmp-long v8, v0, v6

    if-gez v8, :cond_1

    const/4 v8, 0x1

    goto :goto_0

    :cond_1
    const/4 v8, 0x0

    :goto_0
    if-eqz v8, :cond_2

    neg-long v0, v0

    .line 993
    :cond_2
    iget v10, v9, Lcom/ibm/icu/text/DecimalFormat;->multiplier:I

    if-eq v10, v3, :cond_6

    cmp-long v11, v0, v6

    if-gez v11, :cond_3

    const-wide/high16 v6, -0x8000000000000000L

    int-to-long v10, v10

    .line 996
    div-long/2addr v6, v10

    cmp-long v10, v0, v6

    if-gtz v10, :cond_4

    :goto_1
    const/4 v2, 0x1

    goto :goto_2

    :cond_3
    const-wide v6, 0x7fffffffffffffffL

    int-to-long v10, v10

    .line 999
    div-long/2addr v6, v10

    cmp-long v10, v0, v6

    if-lez v10, :cond_4

    goto :goto_1

    :cond_4
    :goto_2
    if-eqz v2, :cond_6

    if-eqz v8, :cond_5

    neg-long v0, v0

    .line 1006
    :cond_5
    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    move/from16 v10, p5

    invoke-direct {p0, v0, p3, v5, v10}, Lcom/ibm/icu/text/DecimalFormat;->format(Ljava/math/BigInteger;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Z)Ljava/lang/StringBuffer;

    move-result-object v0

    return-object v0

    :cond_6
    move/from16 v10, p5

    .line 1011
    iget v2, v9, Lcom/ibm/icu/text/DecimalFormat;->multiplier:I

    int-to-long v6, v2

    mul-long v0, v0, v6

    .line 1012
    iget-object v11, v9, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    monitor-enter v11

    .line 1013
    :try_start_0
    iget-object v2, v9, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    invoke-direct {p0, v3}, Lcom/ibm/icu/text/DecimalFormat;->precision(Z)I

    move-result v3

    invoke-virtual {v2, v0, v1, v3}, Lcom/ibm/icu/text/DigitList;->set(JI)V

    long-to-double v2, v0

    const/4 v7, 0x1

    move-object v1, p0

    move-object v4, p3

    move-object/from16 v5, p4

    move v6, v8

    move/from16 v8, p5

    .line 1014
    invoke-direct/range {v1 .. v8}, Lcom/ibm/icu/text/DecimalFormat;->subformat(DLjava/lang/StringBuffer;Ljava/text/FieldPosition;ZZZ)Ljava/lang/StringBuffer;

    move-result-object v0

    monitor-exit v11

    return-object v0

    :catchall_0
    move-exception v0

    .line 1015
    monitor-exit v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    :goto_3
    throw v0

    :goto_4
    goto :goto_3
.end method

.method private format(Ljava/math/BigDecimal;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Z)Ljava/lang/StringBuffer;
    .locals 10

    .line 1062
    iget v0, p0, Lcom/ibm/icu/text/DecimalFormat;->multiplier:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    int-to-long v2, v0

    .line 1063
    invoke-static {v2, v3}, Ljava/math/BigDecimal;->valueOf(J)Ljava/math/BigDecimal;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/math/BigDecimal;->multiply(Ljava/math/BigDecimal;)Ljava/math/BigDecimal;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, p1

    .line 1066
    :goto_0
    iget-object v2, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingIncrement:Ljava/math/BigDecimal;

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    .line 1067
    iget v4, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingMode:I

    invoke-virtual {v0, v2, v3, v4}, Ljava/math/BigDecimal;->divide(Ljava/math/BigDecimal;II)Ljava/math/BigDecimal;

    move-result-object v0

    iget-object v2, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingIncrement:Ljava/math/BigDecimal;

    invoke-virtual {v0, v2}, Ljava/math/BigDecimal;->multiply(Ljava/math/BigDecimal;)Ljava/math/BigDecimal;

    move-result-object v0

    .line 1070
    :cond_1
    iget-object v9, p0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    monitor-enter v9

    .line 1071
    :try_start_0
    iget-object v2, p0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    invoke-direct {p0, v3}, Lcom/ibm/icu/text/DecimalFormat;->precision(Z)I

    move-result v4

    iget-boolean v5, p0, Lcom/ibm/icu/text/DecimalFormat;->useExponentialNotation:Z

    if-nez v5, :cond_2

    invoke-virtual {p0}, Lcom/ibm/icu/text/DecimalFormat;->areSignificantDigitsUsed()Z

    move-result v5

    if-nez v5, :cond_2

    const/4 v5, 0x1

    goto :goto_1

    :cond_2
    const/4 v5, 0x0

    :goto_1
    invoke-virtual {v2, v0, v4, v5}, Lcom/ibm/icu/text/DigitList;->set(Ljava/math/BigDecimal;IZ)V

    .line 1073
    invoke-virtual {v0}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide v4

    invoke-virtual {v0}, Ljava/math/BigDecimal;->signum()I

    move-result v0

    if-gez v0, :cond_3

    const/4 v6, 0x1

    goto :goto_2

    :cond_3
    const/4 v6, 0x0

    :goto_2
    const/4 v7, 0x0

    move-object v1, p0

    move-wide v2, v4

    move-object v4, p2

    move-object v5, p3

    move v8, p4

    invoke-direct/range {v1 .. v8}, Lcom/ibm/icu/text/DecimalFormat;->subformat(DLjava/lang/StringBuffer;Ljava/text/FieldPosition;ZZZ)Ljava/lang/StringBuffer;

    move-result-object v0

    monitor-exit v9

    return-object v0

    :catchall_0
    move-exception v0

    .line 1075
    monitor-exit v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method private format(Ljava/math/BigInteger;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Z)Ljava/lang/StringBuffer;
    .locals 11

    .line 1032
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingIncrementICU:Lcom/ibm/icu/math/BigDecimal;

    if-eqz v0, :cond_0

    .line 1033
    new-instance p4, Lcom/ibm/icu/math/BigDecimal;

    invoke-direct {p4, p1}, Lcom/ibm/icu/math/BigDecimal;-><init>(Ljava/math/BigInteger;)V

    invoke-virtual {p0, p4, p2, p3}, Lcom/ibm/icu/text/DecimalFormat;->format(Lcom/ibm/icu/math/BigDecimal;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;

    move-result-object p1

    return-object p1

    .line 1036
    :cond_0
    iget v0, p0, Lcom/ibm/icu/text/DecimalFormat;->multiplier:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    int-to-long v2, v0

    .line 1037
    invoke-static {v2, v3}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    .line 1042
    :cond_1
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    monitor-enter v0

    .line 1043
    :try_start_0
    iget-object v2, p0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    invoke-direct {p0, v1}, Lcom/ibm/icu/text/DecimalFormat;->precision(Z)I

    move-result v3

    invoke-virtual {v2, p1, v3}, Lcom/ibm/icu/text/DigitList;->set(Ljava/math/BigInteger;I)V

    .line 1044
    invoke-virtual {p1}, Ljava/math/BigInteger;->intValue()I

    move-result v5

    invoke-virtual {p1}, Ljava/math/BigInteger;->signum()I

    move-result p1

    if-gez p1, :cond_2

    const/4 v8, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    const/4 v8, 0x0

    :goto_0
    const/4 v9, 0x1

    move-object v4, p0

    move-object v6, p2

    move-object v7, p3

    move v10, p4

    invoke-direct/range {v4 .. v10}, Lcom/ibm/icu/text/DecimalFormat;->subformat(ILjava/lang/StringBuffer;Ljava/text/FieldPosition;ZZZ)Ljava/lang/StringBuffer;

    move-result-object p1

    monitor-exit v0

    return-object p1

    :catchall_0
    move-exception p1

    .line 1046
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private formatAffix2Attribute(Ljava/lang/String;II)V
    .locals 2

    .line 3870
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v0}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getCurrencySymbol()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-le v0, v1, :cond_0

    .line 3871
    sget-object p1, Lcom/ibm/icu/text/NumberFormat$Field;->CURRENCY:Lcom/ibm/icu/text/NumberFormat$Field;

    invoke-direct {p0, p1, p2, p3}, Lcom/ibm/icu/text/DecimalFormat;->addAttribute(Lcom/ibm/icu/text/NumberFormat$Field;II)V

    goto :goto_0

    .line 3872
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v0}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getMinusSign()C

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-le v0, v1, :cond_1

    .line 3873
    sget-object p1, Lcom/ibm/icu/text/NumberFormat$Field;->SIGN:Lcom/ibm/icu/text/NumberFormat$Field;

    invoke-direct {p0, p1, p2, p3}, Lcom/ibm/icu/text/DecimalFormat;->addAttribute(Lcom/ibm/icu/text/NumberFormat$Field;II)V

    goto :goto_0

    .line 3874
    :cond_1
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v0}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getPercent()C

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-le v0, v1, :cond_2

    .line 3875
    sget-object p1, Lcom/ibm/icu/text/NumberFormat$Field;->PERCENT:Lcom/ibm/icu/text/NumberFormat$Field;

    invoke-direct {p0, p1, p2, p3}, Lcom/ibm/icu/text/DecimalFormat;->addAttribute(Lcom/ibm/icu/text/NumberFormat$Field;II)V

    goto :goto_0

    .line 3876
    :cond_2
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v0}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getPerMill()C

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    if-le p1, v1, :cond_3

    .line 3877
    sget-object p1, Lcom/ibm/icu/text/NumberFormat$Field;->PERMILLE:Lcom/ibm/icu/text/NumberFormat$Field;

    invoke-direct {p0, p1, p2, p3}, Lcom/ibm/icu/text/DecimalFormat;->addAttribute(Lcom/ibm/icu/text/NumberFormat$Field;II)V

    :cond_3
    :goto_0
    return-void
.end method

.method private getEquivalentDecimals(CZ)Lcom/ibm/icu/text/UnicodeSet;
    .locals 1

    .line 2473
    sget-object v0, Lcom/ibm/icu/text/UnicodeSet;->EMPTY:Lcom/ibm/icu/text/UnicodeSet;

    if-eqz p2, :cond_1

    .line 2475
    sget-object p2, Lcom/ibm/icu/text/DecimalFormat;->strictDotEquivalents:Lcom/ibm/icu/text/UnicodeSet;

    invoke-virtual {p2, p1}, Lcom/ibm/icu/text/UnicodeSet;->contains(I)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 2476
    sget-object v0, Lcom/ibm/icu/text/DecimalFormat;->strictDotEquivalents:Lcom/ibm/icu/text/UnicodeSet;

    goto :goto_0

    .line 2477
    :cond_0
    sget-object p2, Lcom/ibm/icu/text/DecimalFormat;->strictCommaEquivalents:Lcom/ibm/icu/text/UnicodeSet;

    invoke-virtual {p2, p1}, Lcom/ibm/icu/text/UnicodeSet;->contains(I)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 2478
    sget-object v0, Lcom/ibm/icu/text/DecimalFormat;->strictCommaEquivalents:Lcom/ibm/icu/text/UnicodeSet;

    goto :goto_0

    .line 2481
    :cond_1
    sget-object p2, Lcom/ibm/icu/text/DecimalFormat;->dotEquivalents:Lcom/ibm/icu/text/UnicodeSet;

    invoke-virtual {p2, p1}, Lcom/ibm/icu/text/UnicodeSet;->contains(I)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 2482
    sget-object v0, Lcom/ibm/icu/text/DecimalFormat;->dotEquivalents:Lcom/ibm/icu/text/UnicodeSet;

    goto :goto_0

    .line 2483
    :cond_2
    sget-object p2, Lcom/ibm/icu/text/DecimalFormat;->commaEquivalents:Lcom/ibm/icu/text/UnicodeSet;

    invoke-virtual {p2, p1}, Lcom/ibm/icu/text/UnicodeSet;->contains(I)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 2484
    sget-object v0, Lcom/ibm/icu/text/DecimalFormat;->commaEquivalents:Lcom/ibm/icu/text/UnicodeSet;

    :cond_3
    :goto_0
    return-object v0
.end method

.method private isGroupingPosition(I)Z
    .locals 4

    .line 1116
    invoke-virtual {p0}, Lcom/ibm/icu/text/DecimalFormat;->isGroupingUsed()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    if-lez p1, :cond_1

    iget-byte v0, p0, Lcom/ibm/icu/text/DecimalFormat;->groupingSize:B

    if-lez v0, :cond_1

    .line 1117
    iget-byte v2, p0, Lcom/ibm/icu/text/DecimalFormat;->groupingSize2:B

    const/4 v3, 0x1

    if-lez v2, :cond_0

    if-le p1, v0, :cond_0

    sub-int/2addr p1, v0

    .line 1118
    rem-int/2addr p1, v2

    if-nez p1, :cond_1

    :goto_0
    const/4 v1, 0x1

    goto :goto_1

    .line 1120
    :cond_0
    iget-byte v0, p0, Lcom/ibm/icu/text/DecimalFormat;->groupingSize:B

    rem-int/2addr p1, v0

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    :goto_1
    return v1
.end method

.method static final match(Ljava/lang/String;II)I
    .locals 2

    .line 2737
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, -0x1

    if-lt p1, v0, :cond_0

    return v1

    .line 2740
    :cond_0
    invoke-static {p2}, Lcom/ibm/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2744
    invoke-static {p0, p1}, Lcom/ibm/icu/text/DecimalFormat;->skipPatternWhiteSpace(Ljava/lang/String;I)I

    move-result p0

    if-ne p0, p1, :cond_1

    return v1

    :cond_1
    return p0

    :cond_2
    if-ltz p1, :cond_3

    .line 2750
    invoke-static {p0, p1}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result p0

    if-ne p0, p2, :cond_3

    invoke-static {p2}, Lcom/ibm/icu/text/UTF16;->getCharCount(I)I

    move-result p0

    add-int v1, p1, p0

    :cond_3
    return v1
.end method

.method static final match(Ljava/lang/String;ILjava/lang/String;)I
    .locals 3

    const/4 v0, 0x0

    .line 2759
    :cond_0
    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    if-ltz p1, :cond_1

    .line 2760
    invoke-static {p2, v0}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result v1

    .line 2761
    invoke-static {v1}, Lcom/ibm/icu/text/UTF16;->getCharCount(I)I

    move-result v2

    add-int/2addr v0, v2

    .line 2762
    invoke-static {p0, p1, v1}, Lcom/ibm/icu/text/DecimalFormat;->match(Ljava/lang/String;II)I

    move-result p1

    .line 2763
    invoke-static {v1}, Lcom/ibm/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2764
    invoke-static {p2, v0}, Lcom/ibm/icu/text/DecimalFormat;->skipPatternWhiteSpace(Ljava/lang/String;I)I

    move-result v0

    goto :goto_0

    :cond_1
    return p1
.end method

.method private parse(Ljava/lang/String;Ljava/text/ParsePosition;Z)Ljava/lang/Object;
    .locals 21

    move-object/from16 v11, p0

    move-object/from16 v1, p1

    move-object/from16 v12, p2

    .line 1677
    invoke-virtual/range {p2 .. p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v13

    .line 1682
    iget v0, v11, Lcom/ibm/icu/text/DecimalFormat;->formatWidth:I

    const/4 v14, 0x1

    if-lez v0, :cond_1

    iget v0, v11, Lcom/ibm/icu/text/DecimalFormat;->padPosition:I

    if-eqz v0, :cond_0

    if-ne v0, v14, :cond_1

    .line 1684
    :cond_0
    invoke-direct {v11, v1, v13}, Lcom/ibm/icu/text/DecimalFormat;->skipPadding(Ljava/lang/String;I)I

    move-result v0

    goto :goto_0

    :cond_1
    move v0, v13

    .line 1686
    :goto_0
    iget-object v2, v11, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v2}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getNaN()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v11, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v3}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getNaN()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v15, 0x0

    invoke-virtual {v1, v0, v2, v15, v3}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v2

    const/4 v10, 0x2

    const/4 v3, 0x3

    if-eqz v2, :cond_4

    .line 1687
    iget-object v2, v11, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v2}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getNaN()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v0, v2

    .line 1689
    iget v2, v11, Lcom/ibm/icu/text/DecimalFormat;->formatWidth:I

    if-lez v2, :cond_3

    iget v2, v11, Lcom/ibm/icu/text/DecimalFormat;->padPosition:I

    if-eq v2, v10, :cond_2

    if-ne v2, v3, :cond_3

    .line 1691
    :cond_2
    invoke-direct {v11, v1, v0}, Lcom/ibm/icu/text/DecimalFormat;->skipPadding(Ljava/lang/String;I)I

    move-result v0

    .line 1693
    :cond_3
    invoke-virtual {v12, v0}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1694
    new-instance v0, Ljava/lang/Double;

    const-wide/high16 v1, 0x7ff8000000000000L    # Double.NaN

    invoke-direct {v0, v1, v2}, Ljava/lang/Double;-><init>(D)V

    return-object v0

    :cond_4
    new-array v9, v3, [Z

    const/16 v16, 0x0

    if-eqz p3, :cond_5

    new-array v0, v14, [Lcom/ibm/icu/util/Currency;

    move-object/from16 v17, v0

    goto :goto_1

    :cond_5
    move-object/from16 v17, v16

    .line 1702
    :goto_1
    iget v0, v11, Lcom/ibm/icu/text/DecimalFormat;->currencySignCount:I

    if-lez v0, :cond_7

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, v17

    move-object v5, v9

    .line 1703
    invoke-direct/range {v0 .. v5}, Lcom/ibm/icu/text/DecimalFormat;->parseForCurrency(Ljava/lang/String;Ljava/text/ParsePosition;Z[Lcom/ibm/icu/util/Currency;[Z)Z

    move-result v0

    if-nez v0, :cond_6

    return-object v16

    :cond_6
    move-object/from16 v20, v9

    const/16 v19, 0x2

    goto :goto_2

    .line 1707
    :cond_7
    iget-object v3, v11, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    iget-object v6, v11, Lcom/ibm/icu/text/DecimalFormat;->negPrefixPattern:Ljava/lang/String;

    iget-object v7, v11, Lcom/ibm/icu/text/DecimalFormat;->negSuffixPattern:Ljava/lang/String;

    iget-object v8, v11, Lcom/ibm/icu/text/DecimalFormat;->posPrefixPattern:Ljava/lang/String;

    iget-object v5, v11, Lcom/ibm/icu/text/DecimalFormat;->posSuffixPattern:Ljava/lang/String;

    const/16 v18, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object v4, v9

    move-object/from16 v19, v5

    move-object/from16 v5, v17

    move-object/from16 v20, v9

    move-object/from16 v9, v19

    const/16 v19, 0x2

    move/from16 v10, v18

    invoke-direct/range {v0 .. v10}, Lcom/ibm/icu/text/DecimalFormat;->subparse(Ljava/lang/String;Ljava/text/ParsePosition;Lcom/ibm/icu/text/DigitList;[Z[Lcom/ibm/icu/util/Currency;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_8

    .line 1710
    invoke-virtual {v12, v13}, Ljava/text/ParsePosition;->setIndex(I)V

    return-object v16

    .line 1718
    :cond_8
    :goto_2
    aget-boolean v0, v20, v15

    if-eqz v0, :cond_a

    .line 1719
    new-instance v0, Ljava/lang/Double;

    aget-boolean v1, v20, v14

    if-eqz v1, :cond_9

    const-wide/high16 v1, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    goto :goto_3

    :cond_9
    const-wide/high16 v1, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    :goto_3
    invoke-direct {v0, v1, v2}, Ljava/lang/Double;-><init>(D)V

    goto/16 :goto_8

    .line 1724
    :cond_a
    aget-boolean v0, v20, v19

    const-string v1, "-0.0"

    if-eqz v0, :cond_c

    .line 1725
    aget-boolean v0, v20, v14

    if-eqz v0, :cond_b

    new-instance v0, Ljava/lang/Double;

    const-string v1, "0.0"

    invoke-direct {v0, v1}, Ljava/lang/Double;-><init>(Ljava/lang/String;)V

    goto/16 :goto_8

    :cond_b
    new-instance v0, Ljava/lang/Double;

    invoke-direct {v0, v1}, Ljava/lang/Double;-><init>(Ljava/lang/String;)V

    goto/16 :goto_8

    .line 1729
    :cond_c
    aget-boolean v0, v20, v14

    if-nez v0, :cond_d

    iget-object v0, v11, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    invoke-virtual {v0}, Lcom/ibm/icu/text/DigitList;->isZero()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1730
    new-instance v0, Ljava/lang/Double;

    invoke-direct {v0, v1}, Ljava/lang/Double;-><init>(Ljava/lang/String;)V

    goto/16 :goto_8

    .line 1736
    :cond_d
    iget v0, v11, Lcom/ibm/icu/text/DecimalFormat;->multiplier:I

    .line 1737
    :goto_4
    rem-int/lit8 v1, v0, 0xa

    if-nez v1, :cond_e

    .line 1738
    iget-object v1, v11, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    iget v2, v1, Lcom/ibm/icu/text/DigitList;->decimalAt:I

    sub-int/2addr v2, v14

    iput v2, v1, Lcom/ibm/icu/text/DigitList;->decimalAt:I

    .line 1739
    div-int/lit8 v0, v0, 0xa

    goto :goto_4

    .line 1743
    :cond_e
    iget-boolean v1, v11, Lcom/ibm/icu/text/DecimalFormat;->parseBigDecimal:Z

    if-nez v1, :cond_13

    if-ne v0, v14, :cond_13

    iget-object v1, v11, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    invoke-virtual {v1}, Lcom/ibm/icu/text/DigitList;->isIntegral()Z

    move-result v1

    if-eqz v1, :cond_13

    .line 1745
    iget-object v0, v11, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    iget v0, v0, Lcom/ibm/icu/text/DigitList;->decimalAt:I

    const/16 v1, 0xc

    if-ge v0, v1, :cond_12

    const-wide/16 v0, 0x0

    .line 1747
    iget-object v2, v11, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    iget v2, v2, Lcom/ibm/icu/text/DigitList;->count:I

    if-lez v2, :cond_11

    const/4 v2, 0x0

    .line 1749
    :goto_5
    iget-object v3, v11, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    iget v3, v3, Lcom/ibm/icu/text/DigitList;->count:I

    const-wide/16 v4, 0xa

    if-ge v2, v3, :cond_f

    mul-long v0, v0, v4

    .line 1750
    iget-object v3, v11, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    iget-object v3, v3, Lcom/ibm/icu/text/DigitList;->digits:[B

    add-int/lit8 v4, v2, 0x1

    aget-byte v2, v3, v2

    int-to-char v2, v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    const-wide/16 v2, 0x30

    sub-long/2addr v0, v2

    move v2, v4

    goto :goto_5

    :cond_f
    :goto_6
    add-int/lit8 v3, v2, 0x1

    .line 1752
    iget-object v6, v11, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    iget v6, v6, Lcom/ibm/icu/text/DigitList;->decimalAt:I

    if-ge v2, v6, :cond_10

    mul-long v0, v0, v4

    move v2, v3

    goto :goto_6

    .line 1755
    :cond_10
    aget-boolean v2, v20, v14

    if-nez v2, :cond_11

    neg-long v0, v0

    .line 1759
    :cond_11
    new-instance v2, Ljava/lang/Long;

    invoke-direct {v2, v0, v1}, Ljava/lang/Long;-><init>(J)V

    move-object v0, v2

    goto :goto_8

    .line 1761
    :cond_12
    iget-object v0, v11, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    aget-boolean v1, v20, v14

    invoke-virtual {v0, v1}, Lcom/ibm/icu/text/DigitList;->getBigInteger(Z)Ljava/math/BigInteger;

    move-result-object v0

    .line 1762
    invoke-virtual {v0}, Ljava/math/BigInteger;->bitLength()I

    move-result v1

    const/16 v2, 0x40

    if-ge v1, v2, :cond_15

    new-instance v1, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/math/BigInteger;->longValue()J

    move-result-wide v2

    invoke-direct {v1, v2, v3}, Ljava/lang/Long;-><init>(J)V

    goto :goto_7

    .line 1767
    :cond_13
    iget-object v1, v11, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    aget-boolean v2, v20, v14

    invoke-virtual {v1, v2}, Lcom/ibm/icu/text/DigitList;->getBigDecimalICU(Z)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v1

    if-eq v0, v14, :cond_14

    int-to-long v2, v0

    .line 1770
    invoke-static {v2, v3}, Lcom/ibm/icu/math/BigDecimal;->valueOf(J)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v0

    iget-object v2, v11, Lcom/ibm/icu/text/DecimalFormat;->mathContext:Lcom/ibm/icu/math/MathContext;

    invoke-virtual {v1, v0, v2}, Lcom/ibm/icu/math/BigDecimal;->divide(Lcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v0

    goto :goto_8

    :cond_14
    :goto_7
    move-object v0, v1

    :cond_15
    :goto_8
    if-eqz p3, :cond_16

    .line 1776
    new-instance v1, Lcom/ibm/icu/util/CurrencyAmount;

    aget-object v2, v17, v15

    invoke-direct {v1, v0, v2}, Lcom/ibm/icu/util/CurrencyAmount;-><init>(Ljava/lang/Number;Lcom/ibm/icu/util/Currency;)V

    move-object v0, v1

    :cond_16
    return-object v0
.end method

.method private parseForCurrency(Ljava/lang/String;Ljava/text/ParsePosition;Z[Lcom/ibm/icu/util/Currency;[Z)Z
    .locals 26

    move-object/from16 v11, p0

    move-object/from16 v12, p2

    .line 1781
    invoke-virtual/range {p2 .. p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v13

    .line 1782
    iget-boolean v0, v11, Lcom/ibm/icu/text/DecimalFormat;->isReadyForParsing:Z

    const/4 v14, 0x1

    const/4 v15, 0x0

    const/4 v10, 0x3

    if-nez v0, :cond_1

    .line 1783
    iget v0, v11, Lcom/ibm/icu/text/DecimalFormat;->currencySignCount:I

    .line 1784
    invoke-direct/range {p0 .. p0}, Lcom/ibm/icu/text/DecimalFormat;->setupCurrencyAffixForAllPatterns()V

    if-ne v0, v10, :cond_0

    .line 1787
    iget-object v0, v11, Lcom/ibm/icu/text/DecimalFormat;->formatPattern:Ljava/lang/String;

    invoke-direct {v11, v0, v15}, Lcom/ibm/icu/text/DecimalFormat;->applyPatternWithoutExpandAffix(Ljava/lang/String;Z)V

    goto :goto_0

    .line 1789
    :cond_0
    iget-object v0, v11, Lcom/ibm/icu/text/DecimalFormat;->formatPattern:Ljava/lang/String;

    invoke-direct {v11, v0, v15}, Lcom/ibm/icu/text/DecimalFormat;->applyPattern(Ljava/lang/String;Z)V

    .line 1791
    :goto_0
    iput-boolean v14, v11, Lcom/ibm/icu/text/DecimalFormat;->isReadyForParsing:Z

    :cond_1
    const/16 v16, 0x0

    new-array v9, v10, [Z

    .line 1801
    new-instance v8, Ljava/text/ParsePosition;

    invoke-direct {v8, v13}, Ljava/text/ParsePosition;-><init>(I)V

    .line 1802
    new-instance v7, Lcom/ibm/icu/text/DigitList;

    invoke-direct {v7}, Lcom/ibm/icu/text/DigitList;-><init>()V

    .line 1804
    iget v0, v11, Lcom/ibm/icu/text/DecimalFormat;->style:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_2

    .line 1805
    iget-object v6, v11, Lcom/ibm/icu/text/DecimalFormat;->negPrefixPattern:Ljava/lang/String;

    iget-object v5, v11, Lcom/ibm/icu/text/DecimalFormat;->negSuffixPattern:Ljava/lang/String;

    iget-object v4, v11, Lcom/ibm/icu/text/DecimalFormat;->posPrefixPattern:Ljava/lang/String;

    iget-object v3, v11, Lcom/ibm/icu/text/DecimalFormat;->posSuffixPattern:Ljava/lang/String;

    const/16 v17, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v8

    move-object/from16 v18, v3

    move-object v3, v7

    move-object/from16 v19, v4

    move-object v4, v9

    move-object/from16 v20, v5

    move-object/from16 v5, p4

    move-object/from16 p3, v7

    move-object/from16 v7, v20

    move-object/from16 v20, v8

    move-object/from16 v8, v19

    move-object/from16 v19, v9

    move-object/from16 v9, v18

    const/4 v14, 0x3

    move/from16 v10, v17

    invoke-direct/range {v0 .. v10}, Lcom/ibm/icu/text/DecimalFormat;->subparse(Ljava/lang/String;Ljava/text/ParsePosition;Lcom/ibm/icu/text/DigitList;[Z[Lcom/ibm/icu/util/Currency;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    goto :goto_1

    :cond_2
    move-object/from16 p3, v7

    move-object/from16 v20, v8

    move-object/from16 v19, v9

    const/4 v14, 0x3

    .line 1809
    iget-object v6, v11, Lcom/ibm/icu/text/DecimalFormat;->negPrefixPattern:Ljava/lang/String;

    iget-object v7, v11, Lcom/ibm/icu/text/DecimalFormat;->negSuffixPattern:Ljava/lang/String;

    iget-object v8, v11, Lcom/ibm/icu/text/DecimalFormat;->posPrefixPattern:Ljava/lang/String;

    iget-object v9, v11, Lcom/ibm/icu/text/DecimalFormat;->posSuffixPattern:Ljava/lang/String;

    const/4 v10, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, v20

    move-object/from16 v3, p3

    move-object/from16 v4, v19

    move-object/from16 v5, p4

    invoke-direct/range {v0 .. v10}, Lcom/ibm/icu/text/DecimalFormat;->subparse(Ljava/lang/String;Ljava/text/ParsePosition;Lcom/ibm/icu/text/DigitList;[Z[Lcom/ibm/icu/util/Currency;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    :goto_1
    const/4 v10, -0x1

    if-eqz v0, :cond_4

    .line 1814
    invoke-virtual/range {v20 .. v20}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    if-le v1, v13, :cond_3

    .line 1815
    invoke-virtual/range {v20 .. v20}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    move-object/from16 v2, p3

    .line 1817
    iput-object v2, v11, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    move-object/from16 v16, v19

    goto :goto_2

    :cond_3
    move v1, v13

    :goto_2
    const/4 v2, -0x1

    goto :goto_3

    .line 1820
    :cond_4
    invoke-virtual/range {v20 .. v20}, Ljava/text/ParsePosition;->getErrorIndex()I

    move-result v1

    move v2, v1

    move v1, v13

    .line 1824
    :goto_3
    iget-object v3, v11, Lcom/ibm/icu/text/DecimalFormat;->affixPatternsForCurrency:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v17

    move v9, v1

    move v8, v2

    move-object/from16 v19, v16

    move/from16 v16, v0

    :goto_4
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/text/DecimalFormat$AffixForCurrency;

    new-array v7, v14, [Z

    .line 1826
    new-instance v6, Ljava/text/ParsePosition;

    invoke-direct {v6, v13}, Ljava/text/ParsePosition;-><init>(I)V

    .line 1827
    new-instance v5, Lcom/ibm/icu/text/DigitList;

    invoke-direct {v5}, Lcom/ibm/icu/text/DigitList;-><init>()V

    .line 1828
    invoke-virtual {v0}, Lcom/ibm/icu/text/DecimalFormat$AffixForCurrency;->getNegPrefix()Ljava/lang/String;

    move-result-object v20

    invoke-virtual {v0}, Lcom/ibm/icu/text/DecimalFormat$AffixForCurrency;->getNegSuffix()Ljava/lang/String;

    move-result-object v21

    invoke-virtual {v0}, Lcom/ibm/icu/text/DecimalFormat$AffixForCurrency;->getPosPrefix()Ljava/lang/String;

    move-result-object v22

    invoke-virtual {v0}, Lcom/ibm/icu/text/DecimalFormat$AffixForCurrency;->getPosSuffix()Ljava/lang/String;

    move-result-object v23

    invoke-virtual {v0}, Lcom/ibm/icu/text/DecimalFormat$AffixForCurrency;->getPatternType()I

    move-result v24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v6

    move-object v3, v5

    move-object v4, v7

    move-object v15, v5

    move-object/from16 v5, p4

    move-object/from16 v25, v6

    move-object/from16 v6, v20

    move-object/from16 v20, v7

    move-object/from16 v7, v21

    move v14, v8

    move-object/from16 v8, v22

    move v12, v9

    move-object/from16 v9, v23

    move/from16 v10, v24

    invoke-direct/range {v0 .. v10}, Lcom/ibm/icu/text/DecimalFormat;->subparse(Ljava/lang/String;Ljava/text/ParsePosition;Lcom/ibm/icu/text/DigitList;[Z[Lcom/ibm/icu/util/Currency;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1834
    invoke-virtual/range {v25 .. v25}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    if-le v0, v12, :cond_5

    .line 1835
    invoke-virtual/range {v25 .. v25}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    .line 1837
    iput-object v15, v11, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    move v9, v0

    move v8, v14

    move-object/from16 v19, v20

    goto :goto_5

    :cond_5
    move v9, v12

    move v8, v14

    :goto_5
    const/16 v16, 0x1

    goto :goto_7

    .line 1840
    :cond_6
    invoke-virtual/range {v25 .. v25}, Ljava/text/ParsePosition;->getErrorIndex()I

    move-result v0

    if-le v0, v14, :cond_7

    invoke-virtual/range {v25 .. v25}, Ljava/text/ParsePosition;->getErrorIndex()I

    move-result v8

    goto :goto_6

    :cond_7
    move v8, v14

    :goto_6
    move v9, v12

    :goto_7
    move-object/from16 v12, p2

    const/4 v10, -0x1

    const/4 v14, 0x3

    const/4 v15, 0x0

    goto :goto_4

    :cond_8
    move v14, v8

    move v12, v9

    const/4 v0, 0x3

    new-array v15, v0, [Z

    .line 1850
    new-instance v10, Ljava/text/ParsePosition;

    invoke-direct {v10, v13}, Ljava/text/ParsePosition;-><init>(I)V

    .line 1851
    new-instance v13, Lcom/ibm/icu/text/DigitList;

    invoke-direct {v13}, Lcom/ibm/icu/text/DigitList;-><init>()V

    .line 1852
    iget v9, v11, Lcom/ibm/icu/text/DecimalFormat;->currencySignCount:I

    const/4 v8, 0x0

    .line 1855
    iput v8, v11, Lcom/ibm/icu/text/DecimalFormat;->currencySignCount:I

    .line 1856
    iget-object v6, v11, Lcom/ibm/icu/text/DecimalFormat;->negativePrefix:Ljava/lang/String;

    iget-object v7, v11, Lcom/ibm/icu/text/DecimalFormat;->negativeSuffix:Ljava/lang/String;

    iget-object v5, v11, Lcom/ibm/icu/text/DecimalFormat;->positivePrefix:Ljava/lang/String;

    iget-object v4, v11, Lcom/ibm/icu/text/DecimalFormat;->positiveSuffix:Ljava/lang/String;

    const/16 v17, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v10

    move-object v3, v13

    move-object/from16 v20, v4

    move-object v4, v15

    move-object/from16 v22, v5

    move-object/from16 v5, p4

    const/16 v23, 0x0

    move-object/from16 v8, v22

    move-object/from16 v22, v15

    move v15, v9

    move-object/from16 v9, v20

    move-object/from16 v20, v10

    move/from16 v10, v17

    invoke-direct/range {v0 .. v10}, Lcom/ibm/icu/text/DecimalFormat;->subparse(Ljava/lang/String;Ljava/text/ParsePosition;Lcom/ibm/icu/text/DigitList;[Z[Lcom/ibm/icu/util/Currency;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    .line 1859
    iput v15, v11, Lcom/ibm/icu/text/DecimalFormat;->currencySignCount:I

    if-eqz v0, :cond_a

    .line 1861
    invoke-virtual/range {v20 .. v20}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    if-le v0, v12, :cond_9

    .line 1862
    invoke-virtual/range {v20 .. v20}, Ljava/text/ParsePosition;->getIndex()I

    move-result v9

    .line 1864
    iput-object v13, v11, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    move-object/from16 v19, v22

    goto :goto_8

    :cond_9
    move v9, v12

    :goto_8
    move v8, v14

    const/4 v14, 0x1

    goto :goto_a

    .line 1868
    :cond_a
    invoke-virtual/range {v20 .. v20}, Ljava/text/ParsePosition;->getErrorIndex()I

    move-result v0

    if-le v0, v14, :cond_b

    invoke-virtual/range {v20 .. v20}, Ljava/text/ParsePosition;->getErrorIndex()I

    move-result v8

    goto :goto_9

    :cond_b
    move v8, v14

    :goto_9
    move v9, v12

    move/from16 v14, v16

    :goto_a
    if-nez v14, :cond_c

    move-object/from16 v0, p2

    .line 1874
    invoke-virtual {v0, v8}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    goto :goto_c

    :cond_c
    move-object/from16 v0, p2

    .line 1876
    invoke-virtual {v0, v9}, Ljava/text/ParsePosition;->setIndex(I)V

    const/4 v1, -0x1

    .line 1877
    invoke-virtual {v0, v1}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    const/4 v0, 0x3

    const/4 v15, 0x0

    :goto_b
    if-ge v15, v0, :cond_d

    .line 1879
    aget-boolean v1, v19, v15

    aput-boolean v1, p5, v15

    add-int/lit8 v15, v15, 0x1

    goto :goto_b

    :cond_d
    :goto_c
    return v14
.end method

.method private patternError(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 4728
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " in pattern \""

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x22

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private precision(Z)I
    .locals 1

    .line 1132
    invoke-virtual {p0}, Lcom/ibm/icu/text/DecimalFormat;->areSignificantDigitsUsed()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1133
    invoke-virtual {p0}, Lcom/ibm/icu/text/DecimalFormat;->getMaximumSignificantDigits()I

    move-result p1

    return p1

    .line 1134
    :cond_0
    iget-boolean v0, p0, Lcom/ibm/icu/text/DecimalFormat;->useExponentialNotation:Z

    if-eqz v0, :cond_1

    .line 1135
    invoke-virtual {p0}, Lcom/ibm/icu/text/DecimalFormat;->getMinimumIntegerDigits()I

    move-result p1

    invoke-virtual {p0}, Lcom/ibm/icu/text/DecimalFormat;->getMaximumFractionDigits()I

    move-result v0

    add-int/2addr p1, v0

    return p1

    :cond_1
    if-eqz p1, :cond_2

    const/4 p1, 0x0

    goto :goto_0

    .line 1137
    :cond_2
    invoke-virtual {p0}, Lcom/ibm/icu/text/DecimalFormat;->getMaximumFractionDigits()I

    move-result p1

    :goto_0
    return p1
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 4963
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 4979
    invoke-virtual {p0}, Lcom/ibm/icu/text/DecimalFormat;->getMaximumIntegerDigits()I

    move-result p1

    const/16 v0, 0x135

    if-le p1, v0, :cond_0

    .line 4980
    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/DecimalFormat;->setMaximumIntegerDigits(I)V

    .line 4982
    :cond_0
    invoke-virtual {p0}, Lcom/ibm/icu/text/DecimalFormat;->getMaximumFractionDigits()I

    move-result p1

    const/16 v0, 0x154

    if-le p1, v0, :cond_1

    .line 4983
    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/DecimalFormat;->setMaximumFractionDigits(I)V

    .line 4985
    :cond_1
    iget p1, p0, Lcom/ibm/icu/text/DecimalFormat;->serialVersionOnStream:I

    const/4 v0, 0x2

    if-ge p1, v0, :cond_2

    const/4 p1, 0x0

    .line 4986
    iput-boolean p1, p0, Lcom/ibm/icu/text/DecimalFormat;->exponentSignAlwaysShown:Z

    const/4 v0, 0x0

    .line 4987
    invoke-direct {p0, v0}, Lcom/ibm/icu/text/DecimalFormat;->setInternalRoundingIncrement(Lcom/ibm/icu/math/BigDecimal;)V

    .line 4988
    invoke-direct {p0}, Lcom/ibm/icu/text/DecimalFormat;->setRoundingDouble()V

    const/4 v0, 0x6

    .line 4989
    iput v0, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingMode:I

    .line 4990
    iput p1, p0, Lcom/ibm/icu/text/DecimalFormat;->formatWidth:I

    const/16 v0, 0x20

    .line 4991
    iput-char v0, p0, Lcom/ibm/icu/text/DecimalFormat;->pad:C

    .line 4992
    iput p1, p0, Lcom/ibm/icu/text/DecimalFormat;->padPosition:I

    .line 4993
    iget v0, p0, Lcom/ibm/icu/text/DecimalFormat;->serialVersionOnStream:I

    const/4 v1, 0x1

    if-ge v0, v1, :cond_2

    .line 4995
    iput-boolean p1, p0, Lcom/ibm/icu/text/DecimalFormat;->useExponentialNotation:Z

    .line 4998
    :cond_2
    iget p1, p0, Lcom/ibm/icu/text/DecimalFormat;->serialVersionOnStream:I

    const/4 v0, 0x3

    if-ge p1, v0, :cond_3

    .line 5001
    invoke-direct {p0}, Lcom/ibm/icu/text/DecimalFormat;->setCurrencyForSymbols()V

    .line 5003
    :cond_3
    iput v0, p0, Lcom/ibm/icu/text/DecimalFormat;->serialVersionOnStream:I

    .line 5004
    new-instance p1, Lcom/ibm/icu/text/DigitList;

    invoke-direct {p1}, Lcom/ibm/icu/text/DigitList;-><init>()V

    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    .line 5006
    iget-object p1, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingIncrement:Ljava/math/BigDecimal;

    if-eqz p1, :cond_4

    .line 5007
    new-instance p1, Lcom/ibm/icu/math/BigDecimal;

    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingIncrement:Ljava/math/BigDecimal;

    invoke-direct {p1, v0}, Lcom/ibm/icu/math/BigDecimal;-><init>(Ljava/math/BigDecimal;)V

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/DecimalFormat;->setInternalRoundingIncrement(Lcom/ibm/icu/math/BigDecimal;)V

    .line 5008
    invoke-direct {p0}, Lcom/ibm/icu/text/DecimalFormat;->setRoundingDouble()V

    :cond_4
    return-void
.end method

.method private static round(DDDIZ)D
    .locals 15

    move/from16 v0, p6

    const-wide/16 v1, 0x0

    cmpl-double v3, p4, v1

    if-nez v3, :cond_0

    div-double v3, p0, p2

    goto :goto_0

    :cond_0
    mul-double v3, p0, p4

    :goto_0
    if-eqz v0, :cond_e

    const/4 v5, 0x1

    if-eq v0, v5, :cond_d

    const/4 v5, 0x2

    if-eq v0, v5, :cond_b

    const/4 v5, 0x3

    if-eq v0, v5, :cond_9

    const/4 v5, 0x7

    if-eq v0, v5, :cond_7

    .line 923
    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    sub-double v7, v5, v3

    .line 925
    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v9

    sub-double/2addr v3, v9

    const/4 v11, 0x4

    if-eq v0, v11, :cond_6

    const/4 v11, 0x5

    if-eq v0, v11, :cond_5

    const/4 v11, 0x6

    if-ne v0, v11, :cond_4

    .line 940
    sget-wide v11, Lcom/ibm/icu/text/DecimalFormat;->epsilon:D

    add-double v13, v3, v11

    cmpg-double v0, v13, v7

    if-gez v0, :cond_2

    :cond_1
    :goto_1
    move-wide v5, v9

    goto/16 :goto_3

    :cond_2
    add-double/2addr v7, v11

    cmpg-double v0, v7, v3

    if-gez v0, :cond_3

    goto/16 :goto_3

    :cond_3
    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    div-double v3, v9, v3

    .line 946
    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v7

    cmpl-double v0, v3, v7

    if-nez v0, :cond_f

    goto :goto_1

    .line 956
    :cond_4
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid rounding mode: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 950
    :cond_5
    sget-wide v11, Lcom/ibm/icu/text/DecimalFormat;->epsilon:D

    add-double/2addr v7, v11

    cmpg-double v0, v3, v7

    if-gtz v0, :cond_f

    goto :goto_1

    .line 953
    :cond_6
    sget-wide v11, Lcom/ibm/icu/text/DecimalFormat;->epsilon:D

    add-double/2addr v3, v11

    cmpg-double v0, v7, v3

    if-gtz v0, :cond_1

    goto :goto_3

    .line 911
    :cond_7
    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    cmpl-double v2, v3, v0

    if-nez v2, :cond_8

    return-wide p0

    .line 912
    :cond_8
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "Rounding necessary"

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 902
    :cond_9
    sget-wide v5, Lcom/ibm/icu/text/DecimalFormat;->epsilon:D

    if-eqz p7, :cond_a

    sub-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    goto :goto_2

    :cond_a
    add-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    :goto_2
    move-wide v5, v3

    goto :goto_3

    .line 899
    :cond_b
    sget-wide v5, Lcom/ibm/icu/text/DecimalFormat;->epsilon:D

    if-eqz p7, :cond_c

    add-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    goto :goto_2

    :cond_c
    sub-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    goto :goto_2

    .line 905
    :cond_d
    sget-wide v5, Lcom/ibm/icu/text/DecimalFormat;->epsilon:D

    add-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v5

    goto :goto_3

    .line 908
    :cond_e
    sget-wide v5, Lcom/ibm/icu/text/DecimalFormat;->epsilon:D

    sub-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    :cond_f
    :goto_3
    cmpl-double v0, p4, v1

    if-nez v0, :cond_10

    mul-double v5, v5, p2

    goto :goto_4

    :cond_10
    div-double v5, v5, p4

    :goto_4
    return-wide v5
.end method

.method private setCurrencyForSymbols()V
    .locals 3

    .line 2815
    new-instance v0, Lcom/ibm/icu/text/DecimalFormatSymbols;

    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v1}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getULocale()Lcom/ibm/icu/util/ULocale;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/ibm/icu/text/DecimalFormatSymbols;-><init>(Lcom/ibm/icu/util/ULocale;)V

    .line 2817
    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v1}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getCurrencySymbol()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getCurrencySymbol()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v1}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getInternationalCurrencySymbol()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getInternationalCurrencySymbol()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2820
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v0}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getULocale()Lcom/ibm/icu/util/ULocale;

    move-result-object v0

    invoke-static {v0}, Lcom/ibm/icu/util/Currency;->getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/Currency;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/DecimalFormat;->setCurrency(Lcom/ibm/icu/util/Currency;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 2822
    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/DecimalFormat;->setCurrency(Lcom/ibm/icu/util/Currency;)V

    :goto_0
    return-void
.end method

.method private setInternalRoundingIncrement(Lcom/ibm/icu/math/BigDecimal;)V
    .locals 0

    .line 5013
    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingIncrementICU:Lcom/ibm/icu/math/BigDecimal;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 5014
    :cond_0
    invoke-virtual {p1}, Lcom/ibm/icu/math/BigDecimal;->toBigDecimal()Ljava/math/BigDecimal;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingIncrement:Ljava/math/BigDecimal;

    return-void
.end method

.method private setRoundingDouble()V
    .locals 3

    .line 4716
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingIncrementICU:Lcom/ibm/icu/math/BigDecimal;

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    .line 4717
    iput-wide v0, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingDouble:D

    .line 4718
    iput-wide v0, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingDoubleReciprocal:D

    goto :goto_0

    .line 4720
    :cond_0
    invoke-virtual {v0}, Lcom/ibm/icu/math/BigDecimal;->doubleValue()D

    move-result-wide v0

    iput-wide v0, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingDouble:D

    .line 4721
    sget-object v0, Lcom/ibm/icu/math/BigDecimal;->ONE:Lcom/ibm/icu/math/BigDecimal;

    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingIncrementICU:Lcom/ibm/icu/math/BigDecimal;

    const/4 v2, 0x6

    invoke-virtual {v0, v1, v2}, Lcom/ibm/icu/math/BigDecimal;->divide(Lcom/ibm/icu/math/BigDecimal;I)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ibm/icu/math/BigDecimal;->doubleValue()D

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/ibm/icu/text/DecimalFormat;->setRoundingDoubleReciprocal(D)V

    :goto_0
    return-void
.end method

.method private setRoundingDoubleReciprocal(D)V
    .locals 3

    .line 3051
    invoke-static {p1, p2}, Ljava/lang/Math;->rint(D)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingDoubleReciprocal:D

    sub-double/2addr p1, v0

    .line 3052
    invoke-static {p1, p2}, Ljava/lang/Math;->abs(D)D

    move-result-wide p1

    const-wide v0, 0x3e112e0be826d695L    # 1.0E-9

    cmpl-double v2, p1, v0

    if-lez v2, :cond_0

    const-wide/16 p1, 0x0

    .line 3053
    iput-wide p1, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingDoubleReciprocal:D

    :cond_0
    return-void
.end method

.method private setupCurrencyAffixForAllPatterns()V
    .locals 12

    .line 1888
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->currencyPluralInfo:Lcom/ibm/icu/text/CurrencyPluralInfo;

    if-nez v0, :cond_0

    .line 1889
    new-instance v0, Lcom/ibm/icu/text/CurrencyPluralInfo;

    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v1}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getULocale()Lcom/ibm/icu/util/ULocale;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/ibm/icu/text/CurrencyPluralInfo;-><init>(Lcom/ibm/icu/util/ULocale;)V

    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->currencyPluralInfo:Lcom/ibm/icu/text/CurrencyPluralInfo;

    .line 1891
    :cond_0
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->affixPatternsForCurrency:Ljava/util/Set;

    .line 1895
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->formatPattern:Ljava/lang/String;

    .line 1900
    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v1}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getULocale()Lcom/ibm/icu/util/ULocale;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/ibm/icu/text/DecimalFormat;->getPattern(Lcom/ibm/icu/util/ULocale;I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2}, Lcom/ibm/icu/text/DecimalFormat;->applyPatternWithoutExpandAffix(Ljava/lang/String;Z)V

    .line 1902
    new-instance v1, Lcom/ibm/icu/text/DecimalFormat$AffixForCurrency;

    iget-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->negPrefixPattern:Ljava/lang/String;

    iget-object v5, p0, Lcom/ibm/icu/text/DecimalFormat;->negSuffixPattern:Ljava/lang/String;

    iget-object v6, p0, Lcom/ibm/icu/text/DecimalFormat;->posPrefixPattern:Ljava/lang/String;

    iget-object v7, p0, Lcom/ibm/icu/text/DecimalFormat;->posSuffixPattern:Ljava/lang/String;

    const/4 v8, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v8}, Lcom/ibm/icu/text/DecimalFormat$AffixForCurrency;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 1905
    iget-object v3, p0, Lcom/ibm/icu/text/DecimalFormat;->affixPatternsForCurrency:Ljava/util/Set;

    invoke-interface {v3, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1908
    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->currencyPluralInfo:Lcom/ibm/icu/text/CurrencyPluralInfo;

    invoke-virtual {v1}, Lcom/ibm/icu/text/CurrencyPluralInfo;->pluralPatternIterator()Ljava/util/Iterator;

    move-result-object v1

    .line 1909
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 1910
    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1911
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1912
    iget-object v5, p0, Lcom/ibm/icu/text/DecimalFormat;->currencyPluralInfo:Lcom/ibm/icu/text/CurrencyPluralInfo;

    invoke-virtual {v5, v4}, Lcom/ibm/icu/text/CurrencyPluralInfo;->getCurrencyPluralPattern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 1913
    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 1915
    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1916
    invoke-direct {p0, v4, v2}, Lcom/ibm/icu/text/DecimalFormat;->applyPatternWithoutExpandAffix(Ljava/lang/String;Z)V

    .line 1917
    new-instance v4, Lcom/ibm/icu/text/DecimalFormat$AffixForCurrency;

    iget-object v7, p0, Lcom/ibm/icu/text/DecimalFormat;->negPrefixPattern:Ljava/lang/String;

    iget-object v8, p0, Lcom/ibm/icu/text/DecimalFormat;->negSuffixPattern:Ljava/lang/String;

    iget-object v9, p0, Lcom/ibm/icu/text/DecimalFormat;->posPrefixPattern:Ljava/lang/String;

    iget-object v10, p0, Lcom/ibm/icu/text/DecimalFormat;->posSuffixPattern:Ljava/lang/String;

    const/4 v11, 0x1

    move-object v6, v4

    invoke-direct/range {v6 .. v11}, Lcom/ibm/icu/text/DecimalFormat$AffixForCurrency;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 1919
    iget-object v5, p0, Lcom/ibm/icu/text/DecimalFormat;->affixPatternsForCurrency:Ljava/util/Set;

    invoke-interface {v5, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1923
    :cond_2
    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->formatPattern:Ljava/lang/String;

    return-void
.end method

.method private final skipPadding(Ljava/lang/String;I)I
    .locals 2

    .line 2496
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p2, v0, :cond_0

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    iget-char v1, p0, Lcom/ibm/icu/text/DecimalFormat;->pad:C

    if-ne v0, v1, :cond_0

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return p2
.end method

.method private static skipPatternWhiteSpace(Ljava/lang/String;I)I
    .locals 2

    .line 2596
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p1, v0, :cond_1

    .line 2597
    invoke-static {p0, p1}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result v0

    .line 2598
    invoke-static {v0}, Lcom/ibm/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 2601
    :cond_0
    invoke-static {v0}, Lcom/ibm/icu/text/UTF16;->getCharCount(I)I

    move-result v0

    add-int/2addr p1, v0

    goto :goto_0

    :cond_1
    :goto_1
    return p1
.end method

.method private static skipUWhiteSpace(Ljava/lang/String;I)I
    .locals 2

    .line 2610
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p1, v0, :cond_1

    .line 2611
    invoke-static {p0, p1}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result v0

    .line 2612
    invoke-static {v0}, Lcom/ibm/icu/lang/UCharacter;->isUWhiteSpace(I)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 2615
    :cond_0
    invoke-static {v0}, Lcom/ibm/icu/text/UTF16;->getCharCount(I)I

    move-result v0

    add-int/2addr p1, v0

    goto :goto_0

    :cond_1
    :goto_1
    return p1
.end method

.method private subformat(DLjava/lang/StringBuffer;Ljava/text/FieldPosition;ZZZ)Ljava/lang/StringBuffer;
    .locals 8

    .line 1154
    iget v0, p0, Lcom/ibm/icu/text/DecimalFormat;->currencySignCount:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 1155
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->currencyPluralInfo:Lcom/ibm/icu/text/CurrencyPluralInfo;

    invoke-virtual {v0, p1, p2}, Lcom/ibm/icu/text/CurrencyPluralInfo;->select(D)Ljava/lang/String;

    move-result-object v2

    move-object v1, p0

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    move v6, p6

    move v7, p7

    invoke-direct/range {v1 .. v7}, Lcom/ibm/icu/text/DecimalFormat;->subformat(Ljava/lang/String;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;ZZZ)Ljava/lang/StringBuffer;

    move-result-object p1

    return-object p1

    :cond_0
    move-object v0, p0

    move-object v1, p3

    move-object v2, p4

    move v3, p5

    move v4, p6

    move v5, p7

    .line 1158
    invoke-direct/range {v0 .. v5}, Lcom/ibm/icu/text/DecimalFormat;->subformat(Ljava/lang/StringBuffer;Ljava/text/FieldPosition;ZZZ)Ljava/lang/StringBuffer;

    move-result-object p1

    return-object p1
.end method

.method private subformat(ILjava/lang/StringBuffer;Ljava/text/FieldPosition;ZZZ)Ljava/lang/StringBuffer;
    .locals 7

    .line 1143
    iget v0, p0, Lcom/ibm/icu/text/DecimalFormat;->currencySignCount:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 1144
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->currencyPluralInfo:Lcom/ibm/icu/text/CurrencyPluralInfo;

    int-to-double v1, p1

    invoke-virtual {v0, v1, v2}, Lcom/ibm/icu/text/CurrencyPluralInfo;->select(D)Ljava/lang/String;

    move-result-object v1

    move-object v0, p0

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/ibm/icu/text/DecimalFormat;->subformat(Ljava/lang/String;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;ZZZ)Ljava/lang/StringBuffer;

    move-result-object v0

    return-object v0

    :cond_0
    move-object v0, p0

    move-object v1, p2

    move-object v2, p3

    move v3, p4

    move v4, p5

    move v5, p6

    .line 1147
    invoke-direct/range {v0 .. v5}, Lcom/ibm/icu/text/DecimalFormat;->subformat(Ljava/lang/StringBuffer;Ljava/text/FieldPosition;ZZZ)Ljava/lang/StringBuffer;

    move-result-object v0

    return-object v0
.end method

.method private subformat(Ljava/lang/String;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;ZZZ)Ljava/lang/StringBuffer;
    .locals 6

    .line 1175
    iget v0, p0, Lcom/ibm/icu/text/DecimalFormat;->style:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_0

    .line 1177
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->currencyPluralInfo:Lcom/ibm/icu/text/CurrencyPluralInfo;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/text/CurrencyPluralInfo;->getCurrencyPluralPattern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1178
    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->formatPattern:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    .line 1179
    invoke-direct {p0, v0, v1}, Lcom/ibm/icu/text/DecimalFormat;->applyPatternWithoutExpandAffix(Ljava/lang/String;Z)V

    .line 1188
    :cond_0
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/DecimalFormat;->expandAffixAdjustWidth(Ljava/lang/String;)V

    move-object v0, p0

    move-object v1, p2

    move-object v2, p3

    move v3, p4

    move v4, p5

    move v5, p6

    .line 1189
    invoke-direct/range {v0 .. v5}, Lcom/ibm/icu/text/DecimalFormat;->subformat(Ljava/lang/StringBuffer;Ljava/text/FieldPosition;ZZZ)Ljava/lang/StringBuffer;

    move-result-object p1

    return-object p1
.end method

.method private subformat(Ljava/lang/StringBuffer;Ljava/text/FieldPosition;ZZZ)Ljava/lang/StringBuffer;
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p5

    .line 1213
    iget-object v5, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v5}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getDigitsLocal()[C

    move-result-object v5

    .line 1215
    iget v6, v0, Lcom/ibm/icu/text/DecimalFormat;->currencySignCount:I

    if-lez v6, :cond_0

    iget-object v6, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v6}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getMonetaryGroupingSeparator()C

    move-result v6

    goto :goto_0

    :cond_0
    iget-object v6, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v6}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getGroupingSeparator()C

    move-result v6

    .line 1217
    :goto_0
    iget v7, v0, Lcom/ibm/icu/text/DecimalFormat;->currencySignCount:I

    if-lez v7, :cond_1

    iget-object v7, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v7}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getMonetaryDecimalSeparator()C

    move-result v7

    goto :goto_1

    :cond_1
    iget-object v7, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v7}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getDecimalSeparator()C

    move-result v7

    .line 1219
    :goto_1
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/DecimalFormat;->areSignificantDigitsUsed()Z

    move-result v8

    .line 1220
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/DecimalFormat;->getMaximumIntegerDigits()I

    move-result v9

    .line 1221
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/DecimalFormat;->getMinimumIntegerDigits()I

    move-result v10

    .line 1227
    iget-object v11, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    invoke-virtual {v11}, Lcom/ibm/icu/text/DigitList;->isZero()Z

    move-result v11

    const/4 v12, 0x0

    if-eqz v11, :cond_2

    .line 1228
    iget-object v11, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    iput v12, v11, Lcom/ibm/icu/text/DigitList;->decimalAt:I

    :cond_2
    const/4 v11, 0x1

    .line 1231
    invoke-direct {v0, v1, v3, v11, v4}, Lcom/ibm/icu/text/DecimalFormat;->appendAffix(Ljava/lang/StringBuffer;ZZZ)I

    move-result v13

    .line 1233
    iget-boolean v14, v0, Lcom/ibm/icu/text/DecimalFormat;->useExponentialNotation:Z

    if-eqz v14, :cond_2e

    .line 1235
    invoke-virtual/range {p2 .. p2}, Ljava/text/FieldPosition;->getField()I

    move-result v6

    const/4 v14, -0x1

    if-nez v6, :cond_3

    .line 1236
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v6

    invoke-virtual {v2, v6}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    .line 1237
    invoke-virtual {v2, v14}, Ljava/text/FieldPosition;->setEndIndex(I)V

    goto :goto_2

    .line 1238
    :cond_3
    invoke-virtual/range {p2 .. p2}, Ljava/text/FieldPosition;->getField()I

    move-result v6

    if-ne v6, v11, :cond_4

    .line 1239
    invoke-virtual {v2, v14}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    goto :goto_2

    .line 1240
    :cond_4
    invoke-virtual/range {p2 .. p2}, Ljava/text/FieldPosition;->getFieldAttribute()Ljava/text/Format$Field;

    move-result-object v6

    sget-object v15, Lcom/ibm/icu/text/NumberFormat$Field;->INTEGER:Lcom/ibm/icu/text/NumberFormat$Field;

    if-ne v6, v15, :cond_5

    .line 1241
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v6

    invoke-virtual {v2, v6}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    .line 1242
    invoke-virtual {v2, v14}, Ljava/text/FieldPosition;->setEndIndex(I)V

    goto :goto_2

    .line 1243
    :cond_5
    invoke-virtual/range {p2 .. p2}, Ljava/text/FieldPosition;->getFieldAttribute()Ljava/text/Format$Field;

    move-result-object v6

    sget-object v15, Lcom/ibm/icu/text/NumberFormat$Field;->FRACTION:Lcom/ibm/icu/text/NumberFormat$Field;

    if-ne v6, v15, :cond_6

    .line 1244
    invoke-virtual {v2, v14}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    .line 1251
    :cond_6
    :goto_2
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v6

    if-eqz v8, :cond_7

    .line 1257
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/DecimalFormat;->getMinimumSignificantDigits()I

    move-result v8

    sub-int/2addr v8, v11

    const/4 v9, 0x1

    :goto_3
    const/4 v10, 0x1

    goto :goto_5

    .line 1259
    :cond_7
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/DecimalFormat;->getMinimumFractionDigits()I

    move-result v8

    const/16 v15, 0x8

    if-le v9, v15, :cond_9

    if-ge v11, v10, :cond_8

    move v9, v10

    goto :goto_4

    :cond_8
    const/4 v9, 0x1

    :cond_9
    :goto_4
    if-le v9, v10, :cond_a

    goto :goto_3

    .line 1280
    :cond_a
    :goto_5
    iget-object v15, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    iget v15, v15, Lcom/ibm/icu/text/DigitList;->decimalAt:I

    if-le v9, v11, :cond_c

    if-eq v9, v10, :cond_c

    if-lez v15, :cond_b

    sub-int/2addr v15, v11

    .line 1283
    div-int/2addr v15, v9

    goto :goto_6

    :cond_b
    div-int/2addr v15, v9

    sub-int/2addr v15, v11

    :goto_6
    mul-int v15, v15, v9

    goto :goto_9

    :cond_c
    if-gtz v10, :cond_e

    if-lez v8, :cond_d

    goto :goto_7

    :cond_d
    const/4 v9, 0x1

    goto :goto_8

    :cond_e
    :goto_7
    move v9, v10

    :goto_8
    sub-int/2addr v15, v9

    :goto_9
    add-int/2addr v8, v10

    .line 1298
    iget-object v9, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    invoke-virtual {v9}, Lcom/ibm/icu/text/DigitList;->isZero()Z

    move-result v9

    if-eqz v9, :cond_f

    goto :goto_a

    :cond_f
    iget-object v9, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    iget v9, v9, Lcom/ibm/icu/text/DigitList;->decimalAt:I

    sub-int v10, v9, v15

    .line 1299
    :goto_a
    iget-object v9, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    iget v9, v9, Lcom/ibm/icu/text/DigitList;->count:I

    if-le v8, v9, :cond_10

    goto :goto_b

    :cond_10
    move v8, v9

    :goto_b
    if-le v10, v8, :cond_11

    move v8, v10

    :cond_11
    const/4 v9, -0x1

    :goto_c
    if-ge v12, v8, :cond_1a

    if-ne v12, v10, :cond_17

    .line 1308
    invoke-virtual/range {p2 .. p2}, Ljava/text/FieldPosition;->getField()I

    move-result v16

    if-nez v16, :cond_12

    .line 1309
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v11

    invoke-virtual {v2, v11}, Ljava/text/FieldPosition;->setEndIndex(I)V

    move/from16 p4, v10

    goto :goto_d

    .line 1310
    :cond_12
    invoke-virtual/range {p2 .. p2}, Ljava/text/FieldPosition;->getFieldAttribute()Ljava/text/Format$Field;

    move-result-object v11

    move/from16 p4, v10

    sget-object v10, Lcom/ibm/icu/text/NumberFormat$Field;->INTEGER:Lcom/ibm/icu/text/NumberFormat$Field;

    if-ne v11, v10, :cond_13

    .line 1311
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v10

    invoke-virtual {v2, v10}, Ljava/text/FieldPosition;->setEndIndex(I)V

    :cond_13
    :goto_d
    if-eqz v4, :cond_14

    .line 1316
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v9

    .line 1317
    sget-object v10, Lcom/ibm/icu/text/NumberFormat$Field;->INTEGER:Lcom/ibm/icu/text/NumberFormat$Field;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v11

    invoke-direct {v0, v10, v6, v11}, Lcom/ibm/icu/text/DecimalFormat;->addAttribute(Lcom/ibm/icu/text/NumberFormat$Field;II)V

    .line 1319
    :cond_14
    invoke-virtual {v1, v7}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    if-eqz v4, :cond_15

    .line 1323
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v10

    const/4 v11, 0x1

    sub-int/2addr v10, v11

    .line 1324
    sget-object v14, Lcom/ibm/icu/text/NumberFormat$Field;->DECIMAL_SEPARATOR:Lcom/ibm/icu/text/NumberFormat$Field;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v11

    invoke-direct {v0, v14, v10, v11}, Lcom/ibm/icu/text/DecimalFormat;->addAttribute(Lcom/ibm/icu/text/NumberFormat$Field;II)V

    .line 1326
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v14

    .line 1329
    :cond_15
    invoke-virtual/range {p2 .. p2}, Ljava/text/FieldPosition;->getField()I

    move-result v10

    const/4 v11, 0x1

    if-ne v10, v11, :cond_16

    .line 1330
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v10

    invoke-virtual {v2, v10}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    goto :goto_e

    .line 1331
    :cond_16
    invoke-virtual/range {p2 .. p2}, Ljava/text/FieldPosition;->getFieldAttribute()Ljava/text/Format$Field;

    move-result-object v10

    sget-object v11, Lcom/ibm/icu/text/NumberFormat$Field;->FRACTION:Lcom/ibm/icu/text/NumberFormat$Field;

    if-ne v10, v11, :cond_18

    .line 1332
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v10

    invoke-virtual {v2, v10}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    goto :goto_e

    :cond_17
    move/from16 p4, v10

    .line 1335
    :cond_18
    :goto_e
    iget-object v10, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    iget v10, v10, Lcom/ibm/icu/text/DigitList;->count:I

    if-ge v12, v10, :cond_19

    iget-object v10, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    invoke-virtual {v10, v12}, Lcom/ibm/icu/text/DigitList;->getDigitValue(I)B

    move-result v10

    aget-char v10, v5, v10

    move v11, v10

    const/4 v10, 0x0

    goto :goto_f

    :cond_19
    const/4 v10, 0x0

    aget-char v11, v5, v10

    :goto_f
    invoke-virtual {v1, v11}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 v12, v12, 0x1

    move/from16 v10, p4

    const/4 v11, 0x1

    goto/16 :goto_c

    :cond_1a
    const/4 v10, 0x0

    .line 1341
    iget-object v7, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    invoke-virtual {v7}, Lcom/ibm/icu/text/DigitList;->isZero()Z

    move-result v7

    if-eqz v7, :cond_1b

    if-nez v8, :cond_1b

    .line 1342
    aget-char v7, v5, v10

    invoke-virtual {v1, v7}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1346
    :cond_1b
    invoke-virtual/range {p2 .. p2}, Ljava/text/FieldPosition;->getField()I

    move-result v7

    if-nez v7, :cond_1c

    .line 1347
    invoke-virtual/range {p2 .. p2}, Ljava/text/FieldPosition;->getEndIndex()I

    move-result v7

    if-gez v7, :cond_21

    .line 1348
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v7

    invoke-virtual {v2, v7}, Ljava/text/FieldPosition;->setEndIndex(I)V

    goto :goto_10

    .line 1350
    :cond_1c
    invoke-virtual/range {p2 .. p2}, Ljava/text/FieldPosition;->getField()I

    move-result v7

    const/4 v8, 0x1

    if-ne v7, v8, :cond_1e

    .line 1351
    invoke-virtual/range {p2 .. p2}, Ljava/text/FieldPosition;->getBeginIndex()I

    move-result v7

    if-gez v7, :cond_1d

    .line 1352
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v7

    invoke-virtual {v2, v7}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    .line 1354
    :cond_1d
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v7

    invoke-virtual {v2, v7}, Ljava/text/FieldPosition;->setEndIndex(I)V

    goto :goto_10

    .line 1355
    :cond_1e
    invoke-virtual/range {p2 .. p2}, Ljava/text/FieldPosition;->getFieldAttribute()Ljava/text/Format$Field;

    move-result-object v7

    sget-object v8, Lcom/ibm/icu/text/NumberFormat$Field;->INTEGER:Lcom/ibm/icu/text/NumberFormat$Field;

    if-ne v7, v8, :cond_1f

    .line 1356
    invoke-virtual/range {p2 .. p2}, Ljava/text/FieldPosition;->getEndIndex()I

    move-result v7

    if-gez v7, :cond_21

    .line 1357
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v7

    invoke-virtual {v2, v7}, Ljava/text/FieldPosition;->setEndIndex(I)V

    goto :goto_10

    .line 1359
    :cond_1f
    invoke-virtual/range {p2 .. p2}, Ljava/text/FieldPosition;->getFieldAttribute()Ljava/text/Format$Field;

    move-result-object v7

    sget-object v8, Lcom/ibm/icu/text/NumberFormat$Field;->FRACTION:Lcom/ibm/icu/text/NumberFormat$Field;

    if-ne v7, v8, :cond_21

    .line 1360
    invoke-virtual/range {p2 .. p2}, Ljava/text/FieldPosition;->getBeginIndex()I

    move-result v7

    if-gez v7, :cond_20

    .line 1361
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v7

    invoke-virtual {v2, v7}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    .line 1363
    :cond_20
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v7

    invoke-virtual {v2, v7}, Ljava/text/FieldPosition;->setEndIndex(I)V

    :cond_21
    :goto_10
    if-eqz v4, :cond_23

    if-gez v9, :cond_22

    .line 1370
    sget-object v7, Lcom/ibm/icu/text/NumberFormat$Field;->INTEGER:Lcom/ibm/icu/text/NumberFormat$Field;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v8

    invoke-direct {v0, v7, v6, v8}, Lcom/ibm/icu/text/DecimalFormat;->addAttribute(Lcom/ibm/icu/text/NumberFormat$Field;II)V

    :cond_22
    if-lez v14, :cond_23

    .line 1373
    sget-object v6, Lcom/ibm/icu/text/NumberFormat$Field;->FRACTION:Lcom/ibm/icu/text/NumberFormat$Field;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v7

    invoke-direct {v0, v6, v14, v7}, Lcom/ibm/icu/text/DecimalFormat;->addAttribute(Lcom/ibm/icu/text/NumberFormat$Field;II)V

    .line 1380
    :cond_23
    iget-object v6, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v6}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getExponentSeparator()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    if-eqz v4, :cond_24

    .line 1383
    sget-object v6, Lcom/ibm/icu/text/NumberFormat$Field;->EXPONENT_SYMBOL:Lcom/ibm/icu/text/NumberFormat$Field;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v7

    iget-object v8, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v8}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getExponentSeparator()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    sub-int/2addr v7, v8

    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v8

    invoke-direct {v0, v6, v7, v8}, Lcom/ibm/icu/text/DecimalFormat;->addAttribute(Lcom/ibm/icu/text/NumberFormat$Field;II)V

    .line 1389
    :cond_24
    iget-object v6, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    invoke-virtual {v6}, Lcom/ibm/icu/text/DigitList;->isZero()Z

    move-result v6

    if-eqz v6, :cond_25

    const/4 v15, 0x0

    :cond_25
    if-gez v15, :cond_26

    const/4 v6, 0x1

    goto :goto_11

    :cond_26
    const/4 v6, 0x0

    :goto_11
    if-eqz v6, :cond_27

    neg-int v15, v15

    .line 1395
    iget-object v6, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v6}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getMinusSign()C

    move-result v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    if-eqz v4, :cond_28

    .line 1400
    sget-object v6, Lcom/ibm/icu/text/NumberFormat$Field;->EXPONENT_SIGN:Lcom/ibm/icu/text/NumberFormat$Field;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v7

    const/4 v8, 0x1

    sub-int/2addr v7, v8

    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v8

    invoke-direct {v0, v6, v7, v8}, Lcom/ibm/icu/text/DecimalFormat;->addAttribute(Lcom/ibm/icu/text/NumberFormat$Field;II)V

    goto :goto_12

    .line 1402
    :cond_27
    iget-boolean v6, v0, Lcom/ibm/icu/text/DecimalFormat;->exponentSignAlwaysShown:Z

    if-eqz v6, :cond_28

    .line 1403
    iget-object v6, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v6}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getPlusSign()C

    move-result v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    if-eqz v4, :cond_28

    .line 1407
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v6

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    .line 1408
    sget-object v7, Lcom/ibm/icu/text/NumberFormat$Field;->EXPONENT_SIGN:Lcom/ibm/icu/text/NumberFormat$Field;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v8

    invoke-direct {v0, v7, v6, v8}, Lcom/ibm/icu/text/DecimalFormat;->addAttribute(Lcom/ibm/icu/text/NumberFormat$Field;II)V

    .line 1411
    :cond_28
    :goto_12
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v6

    .line 1412
    iget-object v7, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    int-to-long v8, v15

    invoke-virtual {v7, v8, v9}, Lcom/ibm/icu/text/DigitList;->set(J)V

    .line 1414
    iget-byte v7, v0, Lcom/ibm/icu/text/DecimalFormat;->minExponentDigits:B

    .line 1415
    iget-boolean v8, v0, Lcom/ibm/icu/text/DecimalFormat;->useExponentialNotation:Z

    if-eqz v8, :cond_29

    const/4 v8, 0x1

    if-ge v7, v8, :cond_29

    const/4 v11, 0x1

    goto :goto_13

    :cond_29
    move v11, v7

    .line 1418
    :goto_13
    iget-object v7, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    iget v7, v7, Lcom/ibm/icu/text/DigitList;->decimalAt:I

    :goto_14
    if-ge v7, v11, :cond_2a

    const/4 v8, 0x0

    .line 1419
    aget-char v9, v5, v8

    invoke-virtual {v1, v9}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 v7, v7, 0x1

    goto :goto_14

    :cond_2a
    const/4 v7, 0x0

    .line 1421
    :goto_15
    iget-object v8, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    iget v8, v8, Lcom/ibm/icu/text/DigitList;->decimalAt:I

    if-ge v7, v8, :cond_2c

    .line 1422
    iget-object v8, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    iget v8, v8, Lcom/ibm/icu/text/DigitList;->count:I

    if-ge v7, v8, :cond_2b

    iget-object v8, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    invoke-virtual {v8, v7}, Lcom/ibm/icu/text/DigitList;->getDigitValue(I)B

    move-result v8

    aget-char v8, v5, v8

    goto :goto_16

    :cond_2b
    const/4 v8, 0x0

    aget-char v9, v5, v8

    move v8, v9

    :goto_16
    invoke-virtual {v1, v8}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 v7, v7, 0x1

    goto :goto_15

    :cond_2c
    if-eqz v4, :cond_2d

    .line 1427
    sget-object v5, Lcom/ibm/icu/text/NumberFormat$Field;->EXPONENT:Lcom/ibm/icu/text/NumberFormat$Field;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v7

    invoke-direct {v0, v5, v6, v7}, Lcom/ibm/icu/text/DecimalFormat;->addAttribute(Lcom/ibm/icu/text/NumberFormat$Field;II)V

    :cond_2d
    move/from16 v18, v13

    goto/16 :goto_28

    .line 1431
    :cond_2e
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v11

    .line 1433
    invoke-virtual/range {p2 .. p2}, Ljava/text/FieldPosition;->getField()I

    move-result v12

    if-nez v12, :cond_2f

    .line 1434
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v12

    invoke-virtual {v2, v12}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    goto :goto_17

    .line 1435
    :cond_2f
    invoke-virtual/range {p2 .. p2}, Ljava/text/FieldPosition;->getFieldAttribute()Ljava/text/Format$Field;

    move-result-object v12

    sget-object v14, Lcom/ibm/icu/text/NumberFormat$Field;->INTEGER:Lcom/ibm/icu/text/NumberFormat$Field;

    if-ne v12, v14, :cond_30

    .line 1436
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v12

    invoke-virtual {v2, v12}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    .line 1440
    :cond_30
    :goto_17
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/DecimalFormat;->getMinimumSignificantDigits()I

    move-result v12

    .line 1441
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/DecimalFormat;->getMaximumSignificantDigits()I

    move-result v14

    if-nez v8, :cond_31

    const/4 v12, 0x0

    const v14, 0x7fffffff

    :cond_31
    if-eqz v8, :cond_32

    .line 1450
    iget-object v10, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    iget v10, v10, Lcom/ibm/icu/text/DigitList;->decimalAt:I

    const/4 v15, 0x1

    invoke-static {v15, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 1451
    :cond_32
    iget-object v15, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    iget v15, v15, Lcom/ibm/icu/text/DigitList;->decimalAt:I

    if-lez v15, :cond_33

    iget-object v15, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    iget v15, v15, Lcom/ibm/icu/text/DigitList;->decimalAt:I

    if-ge v10, v15, :cond_33

    .line 1452
    iget-object v10, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    iget v10, v10, Lcom/ibm/icu/text/DigitList;->decimalAt:I

    :cond_33
    if-le v10, v9, :cond_34

    if-ltz v9, :cond_34

    .line 1463
    iget-object v10, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    iget v10, v10, Lcom/ibm/icu/text/DigitList;->decimalAt:I

    sub-int/2addr v10, v9

    goto :goto_18

    :cond_34
    move v9, v10

    const/4 v10, 0x0

    .line 1466
    :goto_18
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v15

    const/16 v16, 0x1

    add-int/lit8 v9, v9, -0x1

    move/from16 v18, v13

    const/4 v13, 0x0

    :goto_19
    if-ltz v9, :cond_38

    .line 1468
    iget-object v3, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    iget v3, v3, Lcom/ibm/icu/text/DigitList;->decimalAt:I

    if-ge v9, v3, :cond_35

    iget-object v3, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    iget v3, v3, Lcom/ibm/icu/text/DigitList;->count:I

    if-ge v10, v3, :cond_35

    if-ge v13, v14, :cond_35

    .line 1471
    iget-object v3, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    add-int/lit8 v19, v10, 0x1

    invoke-virtual {v3, v10}, Lcom/ibm/icu/text/DigitList;->getDigitValue(I)B

    move-result v3

    aget-char v3, v5, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 v13, v13, 0x1

    move/from16 v10, v19

    move/from16 v19, v14

    goto :goto_1a

    :cond_35
    move/from16 v19, v14

    const/4 v3, 0x0

    .line 1475
    aget-char v14, v5, v3

    invoke-virtual {v1, v14}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    if-lez v13, :cond_36

    add-int/lit8 v13, v13, 0x1

    .line 1482
    :cond_36
    :goto_1a
    invoke-direct {v0, v9}, Lcom/ibm/icu/text/DecimalFormat;->isGroupingPosition(I)Z

    move-result v3

    if-eqz v3, :cond_37

    .line 1483
    invoke-virtual {v1, v6}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    if-eqz v4, :cond_37

    .line 1487
    sget-object v3, Lcom/ibm/icu/text/NumberFormat$Field;->GROUPING_SEPARATOR:Lcom/ibm/icu/text/NumberFormat$Field;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v14

    const/16 v16, 0x1

    add-int/lit8 v14, v14, -0x1

    move/from16 v20, v6

    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v6

    invoke-direct {v0, v3, v14, v6}, Lcom/ibm/icu/text/DecimalFormat;->addAttribute(Lcom/ibm/icu/text/NumberFormat$Field;II)V

    goto :goto_1b

    :cond_37
    move/from16 v20, v6

    :goto_1b
    add-int/lit8 v9, v9, -0x1

    move/from16 v3, p3

    move/from16 v14, v19

    move/from16 v6, v20

    goto :goto_19

    :cond_38
    move/from16 v19, v14

    .line 1493
    invoke-virtual/range {p2 .. p2}, Ljava/text/FieldPosition;->getField()I

    move-result v3

    if-nez v3, :cond_39

    .line 1494
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/text/FieldPosition;->setEndIndex(I)V

    goto :goto_1c

    .line 1495
    :cond_39
    invoke-virtual/range {p2 .. p2}, Ljava/text/FieldPosition;->getFieldAttribute()Ljava/text/Format$Field;

    move-result-object v3

    sget-object v6, Lcom/ibm/icu/text/NumberFormat$Field;->INTEGER:Lcom/ibm/icu/text/NumberFormat$Field;

    if-ne v3, v6, :cond_3a

    .line 1496
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/text/FieldPosition;->setEndIndex(I)V

    :cond_3a
    :goto_1c
    if-nez p4, :cond_3b

    .line 1501
    iget-object v3, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    iget v3, v3, Lcom/ibm/icu/text/DigitList;->count:I

    if-lt v10, v3, :cond_3d

    :cond_3b
    if-eqz v8, :cond_3c

    if-ge v13, v12, :cond_3e

    goto :goto_1d

    :cond_3c
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/DecimalFormat;->getMinimumFractionDigits()I

    move-result v3

    if-lez v3, :cond_3e

    :cond_3d
    :goto_1d
    const/4 v3, 0x1

    goto :goto_1e

    :cond_3e
    const/4 v3, 0x0

    :goto_1e
    if-nez v3, :cond_3f

    .line 1507
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v6

    if-ne v6, v15, :cond_3f

    const/4 v6, 0x0

    .line 1508
    aget-char v9, v5, v6

    invoke-virtual {v1, v9}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :cond_3f
    if-eqz v4, :cond_40

    .line 1511
    sget-object v6, Lcom/ibm/icu/text/NumberFormat$Field;->INTEGER:Lcom/ibm/icu/text/NumberFormat$Field;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v9

    invoke-direct {v0, v6, v11, v9}, Lcom/ibm/icu/text/DecimalFormat;->addAttribute(Lcom/ibm/icu/text/NumberFormat$Field;II)V

    .line 1514
    :cond_40
    iget-boolean v6, v0, Lcom/ibm/icu/text/DecimalFormat;->decimalSeparatorAlwaysShown:Z

    if-nez v6, :cond_41

    if-eqz v3, :cond_42

    .line 1515
    :cond_41
    invoke-virtual {v1, v7}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    if-eqz v4, :cond_42

    .line 1518
    sget-object v6, Lcom/ibm/icu/text/NumberFormat$Field;->DECIMAL_SEPARATOR:Lcom/ibm/icu/text/NumberFormat$Field;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v7

    const/4 v9, 0x1

    sub-int/2addr v7, v9

    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v11

    invoke-direct {v0, v6, v7, v11}, Lcom/ibm/icu/text/DecimalFormat;->addAttribute(Lcom/ibm/icu/text/NumberFormat$Field;II)V

    goto :goto_1f

    :cond_42
    const/4 v9, 0x1

    .line 1523
    :goto_1f
    invoke-virtual/range {p2 .. p2}, Ljava/text/FieldPosition;->getField()I

    move-result v6

    if-ne v6, v9, :cond_43

    .line 1524
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v6

    invoke-virtual {v2, v6}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    goto :goto_20

    .line 1525
    :cond_43
    invoke-virtual/range {p2 .. p2}, Ljava/text/FieldPosition;->getFieldAttribute()Ljava/text/Format$Field;

    move-result-object v6

    sget-object v7, Lcom/ibm/icu/text/NumberFormat$Field;->FRACTION:Lcom/ibm/icu/text/NumberFormat$Field;

    if-ne v6, v7, :cond_44

    .line 1526
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v6

    invoke-virtual {v2, v6}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    .line 1530
    :cond_44
    :goto_20
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v6

    if-eqz v8, :cond_45

    const v17, 0x7fffffff

    goto :goto_21

    .line 1532
    :cond_45
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/DecimalFormat;->getMaximumFractionDigits()I

    move-result v7

    move/from16 v17, v7

    :goto_21
    move/from16 v14, v19

    if-eqz v8, :cond_47

    if-eq v13, v14, :cond_46

    if-lt v13, v12, :cond_47

    .line 1533
    iget-object v7, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    iget v7, v7, Lcom/ibm/icu/text/DigitList;->count:I

    if-ne v10, v7, :cond_47

    :cond_46
    const/4 v7, 0x0

    goto :goto_22

    :cond_47
    move/from16 v7, v17

    :goto_22
    move v9, v10

    const/4 v10, 0x0

    :goto_23
    if-ge v10, v7, :cond_4c

    if-nez v8, :cond_48

    .line 1543
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/DecimalFormat;->getMinimumFractionDigits()I

    move-result v11

    if-lt v10, v11, :cond_48

    if-nez p4, :cond_4c

    iget-object v11, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    iget v11, v11, Lcom/ibm/icu/text/DigitList;->count:I

    if-lt v9, v11, :cond_48

    goto :goto_26

    :cond_48
    rsub-int/lit8 v11, v10, -0x1

    .line 1551
    iget-object v15, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    iget v15, v15, Lcom/ibm/icu/text/DigitList;->decimalAt:I

    const/16 v16, 0x1

    add-int/lit8 v15, v15, -0x1

    if-le v11, v15, :cond_49

    const/4 v11, 0x0

    .line 1552
    aget-char v15, v5, v11

    invoke-virtual {v1, v15}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_25

    :cond_49
    if-nez p4, :cond_4a

    .line 1558
    iget-object v11, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    iget v11, v11, Lcom/ibm/icu/text/DigitList;->count:I

    if-ge v9, v11, :cond_4a

    .line 1559
    iget-object v11, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    add-int/lit8 v15, v9, 0x1

    invoke-virtual {v11, v9}, Lcom/ibm/icu/text/DigitList;->getDigitValue(I)B

    move-result v9

    aget-char v9, v5, v9

    invoke-virtual {v1, v9}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    move v9, v15

    goto :goto_24

    :cond_4a
    const/4 v11, 0x0

    .line 1561
    aget-char v15, v5, v11

    invoke-virtual {v1, v15}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :goto_24
    add-int/lit8 v13, v13, 0x1

    if-eqz v8, :cond_4b

    if-eq v13, v14, :cond_4c

    .line 1567
    iget-object v11, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    iget v11, v11, Lcom/ibm/icu/text/DigitList;->count:I

    if-ne v9, v11, :cond_4b

    if-lt v13, v12, :cond_4b

    goto :goto_26

    :cond_4b
    :goto_25
    add-int/lit8 v10, v10, 0x1

    goto :goto_23

    .line 1574
    :cond_4c
    :goto_26
    invoke-virtual/range {p2 .. p2}, Ljava/text/FieldPosition;->getField()I

    move-result v5

    const/4 v7, 0x1

    if-ne v5, v7, :cond_4d

    .line 1575
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v5

    invoke-virtual {v2, v5}, Ljava/text/FieldPosition;->setEndIndex(I)V

    goto :goto_27

    .line 1576
    :cond_4d
    invoke-virtual/range {p2 .. p2}, Ljava/text/FieldPosition;->getFieldAttribute()Ljava/text/Format$Field;

    move-result-object v5

    sget-object v7, Lcom/ibm/icu/text/NumberFormat$Field;->FRACTION:Lcom/ibm/icu/text/NumberFormat$Field;

    if-ne v5, v7, :cond_4e

    .line 1577
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v5

    invoke-virtual {v2, v5}, Ljava/text/FieldPosition;->setEndIndex(I)V

    :cond_4e
    :goto_27
    if-eqz v4, :cond_50

    .line 1581
    iget-boolean v5, v0, Lcom/ibm/icu/text/DecimalFormat;->decimalSeparatorAlwaysShown:Z

    if-nez v5, :cond_4f

    if-eqz v3, :cond_50

    .line 1582
    :cond_4f
    sget-object v3, Lcom/ibm/icu/text/NumberFormat$Field;->FRACTION:Lcom/ibm/icu/text/NumberFormat$Field;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v5

    invoke-direct {v0, v3, v6, v5}, Lcom/ibm/icu/text/DecimalFormat;->addAttribute(Lcom/ibm/icu/text/NumberFormat$Field;II)V

    :cond_50
    move/from16 v3, p3

    :goto_28
    const/4 v5, 0x0

    .line 1586
    invoke-direct {v0, v1, v3, v5, v4}, Lcom/ibm/icu/text/DecimalFormat;->appendAffix(Ljava/lang/StringBuffer;ZZZ)I

    move-result v3

    move/from16 v4, v18

    .line 1588
    invoke-direct {v0, v1, v2, v4, v3}, Lcom/ibm/icu/text/DecimalFormat;->addPadding(Ljava/lang/StringBuffer;Ljava/text/FieldPosition;II)V

    return-object v1
.end method

.method private final subparse(Ljava/lang/String;Ljava/text/ParsePosition;Lcom/ibm/icu/text/DigitList;[Z[Lcom/ibm/icu/util/Currency;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z
    .locals 30

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    move-object/from16 v11, p3

    .line 2078
    invoke-virtual/range {p2 .. p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    .line 2079
    invoke-virtual/range {p2 .. p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v12

    .line 2082
    iget v1, v8, Lcom/ibm/icu/text/DecimalFormat;->formatWidth:I

    if-lez v1, :cond_0

    iget v1, v8, Lcom/ibm/icu/text/DecimalFormat;->padPosition:I

    if-nez v1, :cond_0

    .line 2083
    invoke-direct {v8, v9, v0}, Lcom/ibm/icu/text/DecimalFormat;->skipPadding(Ljava/lang/String;I)I

    move-result v0

    :cond_0
    move v13, v0

    const/4 v3, 0x0

    const/4 v4, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v13

    move-object/from16 v5, p8

    move/from16 v6, p10

    move-object/from16 v7, p5

    .line 2087
    invoke-direct/range {v0 .. v7}, Lcom/ibm/icu/text/DecimalFormat;->compareAffix(Ljava/lang/String;IZZLjava/lang/String;I[Lcom/ibm/icu/util/Currency;)I

    move-result v14

    const/4 v3, 0x1

    move-object/from16 v5, p6

    .line 2088
    invoke-direct/range {v0 .. v7}, Lcom/ibm/icu/text/DecimalFormat;->compareAffix(Ljava/lang/String;IZZLjava/lang/String;I[Lcom/ibm/icu/util/Currency;)I

    move-result v0

    if-ltz v14, :cond_2

    if-ltz v0, :cond_2

    if-le v14, v0, :cond_1

    move v6, v14

    const/4 v14, -0x1

    goto :goto_0

    :cond_1
    if-le v0, v14, :cond_2

    move v14, v0

    const/4 v6, -0x1

    goto :goto_0

    :cond_2
    move v6, v14

    move v14, v0

    :goto_0
    const/4 v7, 0x0

    if-ltz v6, :cond_3

    add-int/2addr v13, v6

    goto :goto_1

    :cond_3
    if-ltz v14, :cond_4a

    add-int/2addr v13, v14

    .line 2106
    :goto_1
    iget v0, v8, Lcom/ibm/icu/text/DecimalFormat;->formatWidth:I

    const/4 v5, 0x1

    if-lez v0, :cond_4

    iget v0, v8, Lcom/ibm/icu/text/DecimalFormat;->padPosition:I

    if-ne v0, v5, :cond_4

    .line 2107
    invoke-direct {v8, v9, v13}, Lcom/ibm/icu/text/DecimalFormat;->skipPadding(Ljava/lang/String;I)I

    move-result v13

    .line 2111
    :cond_4
    aput-boolean v7, p4, v7

    .line 2112
    iget-object v0, v8, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v0}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getInfinity()Ljava/lang/String;

    move-result-object v0

    iget-object v1, v8, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v1}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getInfinity()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v9, v13, v0, v7, v1}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 2114
    iget-object v0, v8, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v0}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getInfinity()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v13, v0

    .line 2115
    aput-boolean v5, p4, v7

    move/from16 v27, v6

    move/from16 v28, v14

    const/4 v4, -0x1

    const/4 v14, 0x2

    const/16 v21, 0x1

    goto/16 :goto_19

    .line 2123
    :cond_5
    iput v7, v11, Lcom/ibm/icu/text/DigitList;->count:I

    iput v7, v11, Lcom/ibm/icu/text/DigitList;->decimalAt:I

    .line 2124
    iget-object v0, v8, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v0}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getDigitsLocal()[C

    move-result-object v16

    .line 2125
    iget v0, v8, Lcom/ibm/icu/text/DecimalFormat;->currencySignCount:I

    if-lez v0, :cond_6

    iget-object v0, v8, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v0}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getMonetaryDecimalSeparator()C

    move-result v0

    goto :goto_2

    :cond_6
    iget-object v0, v8, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v0}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getDecimalSeparator()C

    move-result v0

    .line 2127
    :goto_2
    iget-object v1, v8, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v1}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getGroupingSeparator()C

    move-result v1

    .line 2129
    iget-object v2, v8, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v2}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getExponentSeparator()Ljava/lang/String;

    move-result-object v17

    const-wide/16 v18, 0x0

    .line 2138
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/DecimalFormat;->isParseStrict()Z

    move-result v3

    .line 2141
    iget-byte v2, v8, Lcom/ibm/icu/text/DecimalFormat;->groupingSize2:B

    if-nez v2, :cond_7

    iget-byte v2, v8, Lcom/ibm/icu/text/DecimalFormat;->groupingSize:B

    :cond_7
    const-string v4, "com.ibm.icu.text.DecimalFormat.SkipExtendedSeparatorParsing"

    const-string v5, "false"

    .line 2144
    invoke-static {v4, v5}, Lcom/ibm/icu/impl/ICUConfig;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "true"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 2148
    sget-object v5, Lcom/ibm/icu/text/UnicodeSet;->EMPTY:Lcom/ibm/icu/text/UnicodeSet;

    goto :goto_3

    :cond_8
    invoke-direct {v8, v0, v3}, Lcom/ibm/icu/text/DecimalFormat;->getEquivalentDecimals(CZ)Lcom/ibm/icu/text/UnicodeSet;

    move-result-object v5

    :goto_3
    if-eqz v4, :cond_9

    .line 2150
    sget-object v4, Lcom/ibm/icu/text/UnicodeSet;->EMPTY:Lcom/ibm/icu/text/UnicodeSet;

    goto :goto_4

    :cond_9
    if-eqz v3, :cond_a

    sget-object v4, Lcom/ibm/icu/text/DecimalFormat;->strictDefaultGroupingSeparators:Lcom/ibm/icu/text/UnicodeSet;

    goto :goto_4

    :cond_a
    sget-object v4, Lcom/ibm/icu/text/DecimalFormat;->defaultGroupingSeparators:Lcom/ibm/icu/text/UnicodeSet;

    :goto_4
    const/4 v15, -0x1

    const/16 v21, -0x1

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    .line 2159
    :goto_5
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v7

    if-ge v13, v7, :cond_35

    .line 2160
    invoke-static {v9, v13}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result v7

    const/16 v26, 0x0

    .line 2172
    aget-char v27, v16, v26

    move/from16 v28, v14

    sub-int v14, v7, v27

    move/from16 v27, v6

    const/16 v6, 0x9

    if-ltz v14, :cond_b

    if-le v14, v6, :cond_c

    :cond_b
    const/16 v14, 0xa

    .line 2174
    invoke-static {v7, v14}, Lcom/ibm/icu/lang/UCharacter;->digit(II)I

    move-result v29

    move/from16 v14, v29

    :cond_c
    if-ltz v14, :cond_d

    if-le v14, v6, :cond_f

    :cond_d
    const/16 v6, 0xa

    const/4 v14, 0x0

    :goto_6
    if-ge v14, v6, :cond_f

    .line 2177
    aget-char v6, v16, v14

    if-ne v7, v6, :cond_e

    goto :goto_7

    :cond_e
    add-int/lit8 v14, v14, 0x1

    const/16 v6, 0xa

    goto :goto_6

    :cond_f
    :goto_7
    if-nez v14, :cond_16

    if-eqz v3, :cond_12

    const/4 v6, -0x1

    if-eq v15, v6, :cond_12

    move/from16 v10, v21

    if-eq v10, v6, :cond_10

    .line 2191
    invoke-direct {v8, v9, v10, v15}, Lcom/ibm/icu/text/DecimalFormat;->countCodePoints(Ljava/lang/String;II)I

    move-result v20

    const/16 v21, 0x1

    add-int/lit8 v6, v20, -0x1

    if-ne v6, v2, :cond_11

    const/4 v6, -0x1

    goto :goto_8

    :cond_10
    const/16 v21, 0x1

    :goto_8
    if-ne v10, v6, :cond_13

    invoke-direct {v8, v9, v12, v13}, Lcom/ibm/icu/text/DecimalFormat;->countCodePoints(Ljava/lang/String;II)I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    if-le v6, v2, :cond_13

    :cond_11
    move v7, v3

    move/from16 v6, v23

    goto/16 :goto_c

    :cond_12
    move/from16 v10, v21

    move v15, v10

    .line 2202
    :cond_13
    iget v6, v11, Lcom/ibm/icu/text/DigitList;->count:I

    if-nez v6, :cond_15

    if-nez v22, :cond_14

    goto :goto_9

    .line 2211
    :cond_14
    iget v6, v11, Lcom/ibm/icu/text/DigitList;->decimalAt:I

    const/4 v10, 0x1

    sub-int/2addr v6, v10

    iput v6, v11, Lcom/ibm/icu/text/DigitList;->decimalAt:I

    goto :goto_9

    :cond_15
    move/from16 v6, v23

    add-int/lit8 v23, v6, 0x1

    add-int/lit8 v14, v14, 0x30

    int-to-char v6, v14

    .line 2214
    invoke-virtual {v11, v6}, Lcom/ibm/icu/text/DigitList;->append(I)V

    :goto_9
    move/from16 v21, v15

    const/4 v14, 0x1

    const/4 v15, -0x1

    const/16 v25, 0x1

    goto/16 :goto_10

    :cond_16
    move/from16 v10, v21

    move/from16 v6, v23

    move-object/from16 v21, v4

    if-lez v14, :cond_1a

    const/16 v4, 0x9

    if-gt v14, v4, :cond_1a

    if-eqz v3, :cond_18

    const/4 v4, -0x1

    if-eq v15, v4, :cond_18

    if-eq v10, v4, :cond_17

    .line 2220
    invoke-direct {v8, v9, v10, v15}, Lcom/ibm/icu/text/DecimalFormat;->countCodePoints(Ljava/lang/String;II)I

    move-result v20

    const/16 v23, 0x1

    add-int/lit8 v4, v20, -0x1

    if-ne v4, v2, :cond_1b

    const/4 v4, -0x1

    goto :goto_a

    :cond_17
    const/16 v23, 0x1

    :goto_a
    if-ne v10, v4, :cond_19

    invoke-direct {v8, v9, v12, v13}, Lcom/ibm/icu/text/DecimalFormat;->countCodePoints(Ljava/lang/String;II)I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-le v4, v2, :cond_19

    goto :goto_b

    :cond_18
    move v15, v10

    :cond_19
    add-int/lit8 v23, v6, 0x1

    add-int/lit8 v14, v14, 0x30

    int-to-char v4, v14

    .line 2231
    invoke-virtual {v11, v4}, Lcom/ibm/icu/text/DigitList;->append(I)V

    move-object/from16 v4, v21

    const/4 v14, 0x1

    const/16 v25, 0x1

    move/from16 v21, v15

    const/4 v15, -0x1

    goto/16 :goto_10

    :cond_1a
    if-ne v7, v0, :cond_1f

    if-eqz v3, :cond_1c

    const/4 v4, -0x1

    if-ne v15, v4, :cond_1b

    if-eq v10, v4, :cond_1c

    .line 2237
    invoke-direct {v8, v9, v10, v13}, Lcom/ibm/icu/text/DecimalFormat;->countCodePoints(Ljava/lang/String;II)I

    move-result v4

    iget-byte v14, v8, Lcom/ibm/icu/text/DecimalFormat;->groupingSize:B

    const/16 v23, 0x1

    add-int/lit8 v14, v14, 0x1

    if-eq v4, v14, :cond_1c

    :cond_1b
    :goto_b
    move v7, v3

    :goto_c
    const/4 v4, -0x1

    const/4 v5, 0x1

    const/4 v14, 0x2

    const/16 v21, 0x1

    goto/16 :goto_17

    .line 2245
    :cond_1c
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/DecimalFormat;->isParseIntegerOnly()Z

    move-result v4

    if-nez v4, :cond_1e

    if-eqz v22, :cond_1d

    goto :goto_f

    .line 2248
    :cond_1d
    iput v6, v11, Lcom/ibm/icu/text/DigitList;->decimalAt:I

    move/from16 v23, v6

    move-object/from16 v4, v21

    const/4 v14, 0x1

    :goto_d
    const/16 v22, 0x1

    :goto_e
    move/from16 v21, v10

    goto/16 :goto_10

    :cond_1e
    :goto_f
    move v7, v3

    goto/16 :goto_15

    .line 2250
    :cond_1f
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/DecimalFormat;->isGroupingUsed()Z

    move-result v4

    if-eqz v4, :cond_22

    if-ne v7, v1, :cond_22

    if-eqz v22, :cond_20

    goto :goto_f

    :cond_20
    if-eqz v3, :cond_21

    if-eqz v25, :cond_1b

    const/4 v4, -0x1

    if-eq v15, v4, :cond_21

    goto :goto_b

    :cond_21
    move/from16 v23, v6

    move v15, v13

    move-object/from16 v4, v21

    const/4 v14, 0x1

    const/16 v24, 0x1

    goto :goto_e

    :cond_22
    if-nez v22, :cond_27

    .line 2266
    invoke-virtual {v5, v7}, Lcom/ibm/icu/text/UnicodeSet;->contains(I)Z

    move-result v4

    if-eqz v4, :cond_27

    if-eqz v3, :cond_24

    const/4 v0, -0x1

    if-ne v15, v0, :cond_23

    if-eq v10, v0, :cond_24

    .line 2268
    invoke-direct {v8, v9, v10, v13}, Lcom/ibm/icu/text/DecimalFormat;->countCodePoints(Ljava/lang/String;II)I

    move-result v0

    iget-byte v4, v8, Lcom/ibm/icu/text/DecimalFormat;->groupingSize:B

    const/4 v14, 0x1

    add-int/2addr v4, v14

    if-eq v0, v4, :cond_25

    goto :goto_b

    :cond_23
    const/4 v14, 0x1

    goto :goto_b

    :cond_24
    const/4 v14, 0x1

    .line 2275
    :cond_25
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/DecimalFormat;->isParseIntegerOnly()Z

    move-result v0

    if-eqz v0, :cond_26

    goto :goto_f

    .line 2277
    :cond_26
    iput v6, v11, Lcom/ibm/icu/text/DigitList;->decimalAt:I

    int-to-char v0, v7

    move/from16 v23, v6

    move-object/from16 v4, v21

    goto :goto_d

    :cond_27
    const/4 v14, 0x1

    .line 2283
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/DecimalFormat;->isGroupingUsed()Z

    move-result v1

    if-eqz v1, :cond_2a

    if-nez v24, :cond_2a

    move-object/from16 v4, v21

    invoke-virtual {v4, v7}, Lcom/ibm/icu/text/UnicodeSet;->contains(I)Z

    move-result v1

    if-eqz v1, :cond_2a

    if-eqz v22, :cond_28

    goto :goto_f

    :cond_28
    if-eqz v3, :cond_29

    if-eqz v25, :cond_1b

    const/4 v1, -0x1

    if-eq v15, v1, :cond_29

    goto/16 :goto_b

    :cond_29
    int-to-char v1, v7

    move/from16 v23, v6

    move/from16 v21, v10

    move v15, v13

    const/16 v24, 0x1

    .line 2159
    :goto_10
    invoke-static {v7}, Lcom/ibm/icu/text/UTF16;->getCharCount(I)I

    move-result v6

    add-int/2addr v13, v6

    move-object/from16 v10, p2

    move/from16 v6, v27

    move/from16 v14, v28

    goto/16 :goto_5

    :cond_2a
    const/4 v1, 0x1

    const/4 v4, 0x0

    .line 2303
    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->length()I

    move-result v5

    move-object/from16 v0, p1

    move v2, v13

    move v7, v3

    move-object/from16 v3, v17

    const/4 v14, 0x2

    const/16 v21, 0x1

    invoke-virtual/range {v0 .. v5}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v0

    if-eqz v0, :cond_36

    .line 2306
    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v0, v13

    .line 2307
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_2c

    .line 2308
    invoke-static {v9, v0}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result v1

    .line 2309
    iget-object v2, v8, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v2}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getPlusSign()C

    move-result v2

    if-ne v1, v2, :cond_2b

    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    .line 2311
    :cond_2b
    iget-object v2, v8, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v2}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getMinusSign()C

    move-result v2

    if-ne v1, v2, :cond_2c

    add-int/lit8 v0, v0, 0x1

    const/4 v5, 0x1

    goto :goto_12

    :cond_2c
    :goto_11
    const/4 v5, 0x0

    .line 2317
    :goto_12
    new-instance v1, Lcom/ibm/icu/text/DigitList;

    invoke-direct {v1}, Lcom/ibm/icu/text/DigitList;-><init>()V

    const/4 v2, 0x0

    .line 2318
    iput v2, v1, Lcom/ibm/icu/text/DigitList;->count:I

    .line 2319
    :goto_13
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v0, v3, :cond_2f

    .line 2320
    invoke-static {v9, v0}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result v3

    aget-char v4, v16, v2

    sub-int/2addr v3, v4

    const/16 v2, 0x9

    if-ltz v3, :cond_2d

    if-le v3, v2, :cond_2e

    .line 2325
    :cond_2d
    invoke-static {v9, v0}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result v3

    const/16 v4, 0xa

    invoke-static {v3, v4}, Lcom/ibm/icu/lang/UCharacter;->digit(II)I

    move-result v3

    :cond_2e
    if-ltz v3, :cond_2f

    if-gt v3, v2, :cond_2f

    add-int/lit8 v3, v3, 0x30

    int-to-char v3, v3

    .line 2328
    invoke-virtual {v1, v3}, Lcom/ibm/icu/text/DigitList;->append(I)V

    .line 2329
    invoke-static {v9, v0}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v3}, Lcom/ibm/icu/text/UTF16;->getCharCount(I)I

    move-result v3

    add-int/2addr v0, v3

    const/4 v2, 0x0

    goto :goto_13

    .line 2335
    :cond_2f
    iget v2, v1, Lcom/ibm/icu/text/DigitList;->count:I

    if-lez v2, :cond_36

    if-eqz v7, :cond_31

    const/4 v2, -0x1

    if-ne v15, v2, :cond_30

    if-eq v10, v2, :cond_31

    :cond_30
    const/4 v4, -0x1

    const/4 v5, 0x1

    goto :goto_17

    .line 2346
    :cond_31
    iget v2, v1, Lcom/ibm/icu/text/DigitList;->count:I

    const/16 v3, 0xa

    if-le v2, v3, :cond_33

    if-eqz v5, :cond_32

    .line 2349
    aput-boolean v21, p4, v14

    goto :goto_14

    :cond_32
    const/4 v1, 0x0

    .line 2352
    aput-boolean v21, p4, v1

    goto :goto_14

    .line 2355
    :cond_33
    iget v2, v1, Lcom/ibm/icu/text/DigitList;->count:I

    iput v2, v1, Lcom/ibm/icu/text/DigitList;->decimalAt:I

    .line 2356
    invoke-virtual {v1}, Lcom/ibm/icu/text/DigitList;->getLong()J

    move-result-wide v1

    if-eqz v5, :cond_34

    neg-long v1, v1

    :cond_34
    move-wide/from16 v18, v1

    :goto_14
    move v13, v0

    goto :goto_16

    :cond_35
    move v7, v3

    move/from16 v27, v6

    move/from16 v28, v14

    move/from16 v10, v21

    move/from16 v6, v23

    :goto_15
    const/4 v14, 0x2

    const/16 v21, 0x1

    :cond_36
    :goto_16
    const/4 v4, -0x1

    const/4 v5, 0x0

    :goto_17
    if-eq v15, v4, :cond_37

    move v13, v15

    :cond_37
    if-nez v22, :cond_38

    .line 2376
    iput v6, v11, Lcom/ibm/icu/text/DigitList;->decimalAt:I

    :cond_38
    if-eqz v7, :cond_39

    if-nez v22, :cond_39

    if-eq v10, v4, :cond_39

    .line 2380
    invoke-direct {v8, v9, v10, v13}, Lcom/ibm/icu/text/DecimalFormat;->countCodePoints(Ljava/lang/String;II)I

    move-result v0

    iget-byte v1, v8, Lcom/ibm/icu/text/DecimalFormat;->groupingSize:B

    add-int/lit8 v1, v1, 0x1

    if-eq v0, v1, :cond_39

    const/4 v5, 0x1

    :cond_39
    if-eqz v5, :cond_3a

    move-object/from16 v10, p2

    .line 2389
    invoke-virtual {v10, v12}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 2390
    invoke-virtual {v10, v13}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    const/4 v0, 0x0

    return v0

    :cond_3a
    move-object/from16 v10, p2

    .line 2395
    iget v0, v11, Lcom/ibm/icu/text/DigitList;->decimalAt:I

    int-to-long v0, v0

    add-long v0, v18, v0

    const-wide/16 v2, -0x3e8

    cmp-long v5, v0, v2

    if-gez v5, :cond_3b

    .line 2397
    aput-boolean v21, p4, v14

    const/4 v7, 0x0

    goto :goto_18

    :cond_3b
    const-wide/16 v2, 0x3e8

    cmp-long v5, v0, v2

    if-lez v5, :cond_3c

    const/4 v7, 0x0

    .line 2399
    aput-boolean v21, p4, v7

    goto :goto_18

    :cond_3c
    const/4 v7, 0x0

    long-to-int v1, v0

    .line 2401
    iput v1, v11, Lcom/ibm/icu/text/DigitList;->decimalAt:I

    :goto_18
    if-nez v25, :cond_3d

    if-nez v6, :cond_3d

    .line 2408
    invoke-virtual {v10, v12}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 2409
    invoke-virtual {v10, v12}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    return v7

    .line 2415
    :cond_3d
    :goto_19
    iget v0, v8, Lcom/ibm/icu/text/DecimalFormat;->formatWidth:I

    if-lez v0, :cond_3e

    iget v0, v8, Lcom/ibm/icu/text/DecimalFormat;->padPosition:I

    if-ne v0, v14, :cond_3e

    .line 2416
    invoke-direct {v8, v9, v13}, Lcom/ibm/icu/text/DecimalFormat;->skipPadding(Ljava/lang/String;I)I

    move-result v13

    :cond_3e
    if-ltz v27, :cond_3f

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v13

    const/4 v11, -0x1

    move v4, v5

    move-object/from16 v5, p9

    move/from16 v6, p10

    const/4 v14, 0x0

    move-object/from16 v7, p5

    .line 2421
    invoke-direct/range {v0 .. v7}, Lcom/ibm/icu/text/DecimalFormat;->compareAffix(Ljava/lang/String;IZZLjava/lang/String;I[Lcom/ibm/icu/util/Currency;)I

    move-result v6

    move v15, v6

    goto :goto_1a

    :cond_3f
    const/4 v11, -0x1

    const/4 v14, 0x0

    move/from16 v15, v27

    :goto_1a
    if-ltz v28, :cond_40

    const/4 v3, 0x1

    const/4 v4, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v13

    move-object/from16 v5, p7

    move/from16 v6, p10

    move-object/from16 v7, p5

    .line 2424
    invoke-direct/range {v0 .. v7}, Lcom/ibm/icu/text/DecimalFormat;->compareAffix(Ljava/lang/String;IZZLjava/lang/String;I[Lcom/ibm/icu/util/Currency;)I

    move-result v0

    goto :goto_1b

    :cond_40
    move/from16 v0, v28

    :goto_1b
    if-ltz v15, :cond_42

    if-ltz v0, :cond_42

    if-le v15, v0, :cond_41

    const/4 v0, -0x1

    goto :goto_1c

    :cond_41
    if-le v0, v15, :cond_42

    const/4 v15, -0x1

    :cond_42
    :goto_1c
    if-ltz v15, :cond_43

    const/4 v7, 0x1

    goto :goto_1d

    :cond_43
    const/4 v7, 0x0

    :goto_1d
    if-ltz v0, :cond_44

    const/4 v1, 0x1

    goto :goto_1e

    :cond_44
    const/4 v1, 0x0

    :goto_1e
    if-ne v7, v1, :cond_45

    .line 2436
    invoke-virtual {v10, v13}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    return v14

    :cond_45
    if-ltz v15, :cond_46

    move v0, v15

    :cond_46
    add-int/2addr v13, v0

    .line 2443
    iget v0, v8, Lcom/ibm/icu/text/DecimalFormat;->formatWidth:I

    if-lez v0, :cond_47

    iget v0, v8, Lcom/ibm/icu/text/DecimalFormat;->padPosition:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_47

    .line 2444
    invoke-direct {v8, v9, v13}, Lcom/ibm/icu/text/DecimalFormat;->skipPadding(Ljava/lang/String;I)I

    move-result v13

    .line 2447
    :cond_47
    invoke-virtual {v10, v13}, Ljava/text/ParsePosition;->setIndex(I)V

    if-ltz v15, :cond_48

    const/4 v7, 0x1

    goto :goto_1f

    :cond_48
    const/4 v7, 0x0

    .line 2449
    :goto_1f
    aput-boolean v7, p4, v21

    .line 2451
    invoke-virtual/range {p2 .. p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    if-ne v0, v12, :cond_49

    .line 2452
    invoke-virtual {v10, v13}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    return v14

    :cond_49
    return v21

    :cond_4a
    const/4 v14, 0x0

    .line 2101
    invoke-virtual {v10, v13}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    return v14
.end method

.method private toPattern(Z)Ljava/lang/String;
    .locals 22

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 4000
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    if-eqz v1, :cond_0

    .line 4001
    iget-object v4, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v4}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getZeroDigit()C

    move-result v4

    goto :goto_0

    :cond_0
    const/16 v4, 0x30

    :goto_0
    if-eqz v1, :cond_1

    .line 4002
    iget-object v5, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v5}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getDigit()C

    move-result v5

    goto :goto_1

    :cond_1
    const/16 v5, 0x23

    .line 4004
    :goto_1
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/DecimalFormat;->areSignificantDigitsUsed()Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_3

    if-eqz v1, :cond_2

    .line 4006
    iget-object v8, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v8}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getSignificantDigit()C

    move-result v8

    goto :goto_2

    :cond_2
    const/16 v8, 0x40

    goto :goto_2

    :cond_3
    const/4 v8, 0x0

    :goto_2
    if-eqz v1, :cond_4

    .line 4008
    iget-object v9, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v9}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getGroupingSeparator()C

    move-result v9

    goto :goto_3

    :cond_4
    const/16 v9, 0x2c

    .line 4012
    :goto_3
    iget v10, v0, Lcom/ibm/icu/text/DecimalFormat;->formatWidth:I

    if-lez v10, :cond_5

    iget v10, v0, Lcom/ibm/icu/text/DecimalFormat;->padPosition:I

    goto :goto_4

    :cond_5
    const/4 v10, -0x1

    .line 4013
    :goto_4
    iget v11, v0, Lcom/ibm/icu/text/DecimalFormat;->formatWidth:I

    const/4 v12, 0x0

    const/4 v13, 0x2

    if-lez v11, :cond_7

    new-instance v11, Ljava/lang/StringBuffer;

    invoke-direct {v11, v13}, Ljava/lang/StringBuffer;-><init>(I)V

    if-eqz v1, :cond_6

    iget-object v14, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v14}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getPadEscape()C

    move-result v14

    goto :goto_5

    :cond_6
    const/16 v14, 0x2a

    :goto_5
    invoke-virtual {v11, v14}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    iget-char v14, v0, Lcom/ibm/icu/text/DecimalFormat;->pad:C

    invoke-virtual {v11, v14}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    invoke-virtual {v11}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v11

    goto :goto_6

    :cond_7
    move-object v11, v12

    .line 4018
    :goto_6
    iget-object v14, v0, Lcom/ibm/icu/text/DecimalFormat;->roundingIncrementICU:Lcom/ibm/icu/math/BigDecimal;

    if-eqz v14, :cond_8

    .line 4019
    invoke-virtual {v14}, Lcom/ibm/icu/math/BigDecimal;->scale()I

    move-result v12

    .line 4020
    iget-object v14, v0, Lcom/ibm/icu/text/DecimalFormat;->roundingIncrementICU:Lcom/ibm/icu/math/BigDecimal;

    invoke-virtual {v14, v12}, Lcom/ibm/icu/math/BigDecimal;->movePointRight(I)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v14

    invoke-virtual {v14}, Lcom/ibm/icu/math/BigDecimal;->toString()Ljava/lang/String;

    move-result-object v14

    .line 4021
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v15

    sub-int/2addr v15, v12

    move-object v12, v14

    goto :goto_7

    :cond_8
    const/4 v15, 0x0

    :goto_7
    const/4 v14, 0x0

    :goto_8
    if-ge v14, v13, :cond_2e

    if-nez v10, :cond_9

    .line 4026
    invoke-virtual {v2, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_9
    const/4 v13, 0x1

    if-eqz v14, :cond_a

    const/4 v3, 0x1

    goto :goto_9

    :cond_a
    const/4 v3, 0x0

    .line 4031
    :goto_9
    invoke-direct {v0, v2, v3, v13, v1}, Lcom/ibm/icu/text/DecimalFormat;->appendAffixPattern(Ljava/lang/StringBuffer;ZZZ)V

    if-ne v10, v13, :cond_b

    .line 4033
    invoke-virtual {v2, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 4035
    :cond_b
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->length()I

    move-result v3

    .line 4036
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/DecimalFormat;->isGroupingUsed()Z

    move-result v17

    if-eqz v17, :cond_c

    iget-byte v13, v0, Lcom/ibm/icu/text/DecimalFormat;->groupingSize:B

    invoke-static {v7, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    goto :goto_a

    :cond_c
    const/4 v13, 0x0

    :goto_a
    if-lez v13, :cond_d

    .line 4037
    iget-byte v7, v0, Lcom/ibm/icu/text/DecimalFormat;->groupingSize2:B

    if-lez v7, :cond_d

    move/from16 v18, v8

    iget-byte v8, v0, Lcom/ibm/icu/text/DecimalFormat;->groupingSize:B

    if-eq v7, v8, :cond_e

    add-int/2addr v13, v7

    goto :goto_b

    :cond_d
    move/from16 v18, v8

    :cond_e
    :goto_b
    if-eqz v6, :cond_f

    .line 4042
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/DecimalFormat;->getMinimumSignificantDigits()I

    move-result v7

    .line 4043
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/DecimalFormat;->getMaximumSignificantDigits()I

    move-result v8

    move/from16 v20, v5

    move/from16 v19, v10

    move v10, v8

    goto :goto_c

    .line 4045
    :cond_f
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/DecimalFormat;->getMinimumIntegerDigits()I

    move-result v7

    .line 4046
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/DecimalFormat;->getMaximumIntegerDigits()I

    move-result v8

    move/from16 v20, v5

    move/from16 v19, v10

    move v10, v8

    const/4 v8, 0x0

    .line 4048
    :goto_c
    iget-boolean v5, v0, Lcom/ibm/icu/text/DecimalFormat;->useExponentialNotation:Z

    if-eqz v5, :cond_10

    const/16 v5, 0x8

    if-le v10, v5, :cond_12

    const/4 v10, 0x1

    goto :goto_e

    :cond_10
    if-eqz v6, :cond_11

    add-int/lit8 v13, v13, 0x1

    .line 4053
    invoke-static {v10, v13}, Ljava/lang/Math;->max(II)I

    move-result v5

    goto :goto_d

    .line 4055
    :cond_11
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/DecimalFormat;->getMinimumIntegerDigits()I

    move-result v5

    invoke-static {v13, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-static {v5, v15}, Ljava/lang/Math;->max(II)I

    move-result v5

    const/4 v10, 0x1

    add-int/2addr v5, v10

    :goto_d
    move v10, v5

    :cond_12
    :goto_e
    move v5, v10

    :goto_f
    if-lez v5, :cond_19

    .line 4058
    iget-boolean v13, v0, Lcom/ibm/icu/text/DecimalFormat;->useExponentialNotation:Z

    if-nez v13, :cond_13

    if-ge v5, v10, :cond_13

    invoke-direct {v0, v5}, Lcom/ibm/icu/text/DecimalFormat;->isGroupingPosition(I)Z

    move-result v13

    if-eqz v13, :cond_13

    .line 4059
    invoke-virtual {v2, v9}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :cond_13
    if-eqz v6, :cond_15

    if-lt v8, v5, :cond_14

    sub-int v13, v8, v7

    if-le v5, v13, :cond_14

    move/from16 v13, v18

    goto :goto_10

    :cond_14
    move/from16 v13, v20

    .line 4066
    :goto_10
    invoke-virtual {v2, v13}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    move/from16 v21, v8

    goto :goto_12

    :cond_15
    if-eqz v12, :cond_16

    sub-int v13, v15, v5

    if-ltz v13, :cond_16

    move/from16 v21, v8

    .line 4070
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v13, v8, :cond_17

    .line 4071
    invoke-virtual {v12, v13}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v13, 0x30

    sub-int/2addr v8, v13

    add-int/2addr v8, v4

    int-to-char v8, v8

    invoke-virtual {v2, v8}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_12

    :cond_16
    move/from16 v21, v8

    :cond_17
    if-gt v5, v7, :cond_18

    move v8, v4

    goto :goto_11

    :cond_18
    move/from16 v8, v20

    .line 4075
    :goto_11
    invoke-virtual {v2, v8}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :goto_12
    add-int/lit8 v5, v5, -0x1

    move/from16 v8, v21

    goto :goto_f

    :cond_19
    if-nez v6, :cond_20

    .line 4079
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/DecimalFormat;->getMaximumFractionDigits()I

    move-result v5

    if-gtz v5, :cond_1a

    iget-boolean v5, v0, Lcom/ibm/icu/text/DecimalFormat;->decimalSeparatorAlwaysShown:Z

    if-eqz v5, :cond_1c

    :cond_1a
    if-eqz v1, :cond_1b

    .line 4080
    iget-object v5, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v5}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getDecimalSeparator()C

    move-result v5

    goto :goto_13

    :cond_1b
    const/16 v5, 0x2e

    :goto_13
    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :cond_1c
    move v7, v15

    const/4 v5, 0x0

    .line 4084
    :goto_14
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/DecimalFormat;->getMaximumFractionDigits()I

    move-result v8

    if-ge v5, v8, :cond_20

    if-eqz v12, :cond_1e

    .line 4085
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v7, v8, :cond_1e

    if-gez v7, :cond_1d

    move v8, v4

    const/16 v13, 0x30

    goto :goto_15

    .line 4086
    :cond_1d
    invoke-virtual {v12, v7}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v13, 0x30

    sub-int/2addr v8, v13

    add-int/2addr v8, v4

    int-to-char v8, v8

    :goto_15
    invoke-virtual {v2, v8}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 v7, v7, 0x1

    goto :goto_17

    :cond_1e
    const/16 v13, 0x30

    .line 4091
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/text/DecimalFormat;->getMinimumFractionDigits()I

    move-result v8

    if-ge v5, v8, :cond_1f

    move v8, v4

    goto :goto_16

    :cond_1f
    move/from16 v8, v20

    :goto_16
    invoke-virtual {v2, v8}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :goto_17
    add-int/lit8 v5, v5, 0x1

    goto :goto_14

    :cond_20
    const/16 v13, 0x30

    .line 4094
    iget-boolean v5, v0, Lcom/ibm/icu/text/DecimalFormat;->useExponentialNotation:Z

    if-eqz v5, :cond_24

    if-eqz v1, :cond_21

    .line 4096
    iget-object v5, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v5}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getExponentSeparator()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_18

    :cond_21
    const/16 v5, 0x45

    .line 4098
    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 4100
    :goto_18
    iget-boolean v5, v0, Lcom/ibm/icu/text/DecimalFormat;->exponentSignAlwaysShown:Z

    if-eqz v5, :cond_23

    if-eqz v1, :cond_22

    .line 4101
    iget-object v5, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v5}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getPlusSign()C

    move-result v5

    goto :goto_19

    :cond_22
    const/16 v5, 0x2b

    :goto_19
    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :cond_23
    const/4 v5, 0x0

    .line 4103
    :goto_1a
    iget-byte v7, v0, Lcom/ibm/icu/text/DecimalFormat;->minExponentDigits:B

    if-ge v5, v7, :cond_24

    .line 4104
    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 v5, v5, 0x1

    goto :goto_1a

    :cond_24
    if-eqz v11, :cond_27

    .line 4107
    iget-boolean v5, v0, Lcom/ibm/icu/text/DecimalFormat;->useExponentialNotation:Z

    if-nez v5, :cond_27

    .line 4108
    iget v5, v0, Lcom/ibm/icu/text/DecimalFormat;->formatWidth:I

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->length()I

    move-result v7

    sub-int/2addr v5, v7

    add-int/2addr v5, v3

    if-nez v14, :cond_25

    iget-object v7, v0, Lcom/ibm/icu/text/DecimalFormat;->positivePrefix:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    iget-object v8, v0, Lcom/ibm/icu/text/DecimalFormat;->positiveSuffix:Ljava/lang/String;

    goto :goto_1b

    :cond_25
    iget-object v7, v0, Lcom/ibm/icu/text/DecimalFormat;->negativePrefix:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    iget-object v8, v0, Lcom/ibm/icu/text/DecimalFormat;->negativeSuffix:Ljava/lang/String;

    :goto_1b
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    add-int/2addr v7, v8

    sub-int/2addr v5, v7

    :goto_1c
    if-lez v5, :cond_27

    move/from16 v7, v20

    .line 4115
    invoke-virtual {v2, v3, v7}, Ljava/lang/StringBuffer;->insert(IC)Ljava/lang/StringBuffer;

    const/4 v8, 0x1

    add-int/2addr v10, v8

    add-int/lit8 v5, v5, -0x1

    if-le v5, v8, :cond_26

    .line 4120
    invoke-direct {v0, v10}, Lcom/ibm/icu/text/DecimalFormat;->isGroupingPosition(I)Z

    move-result v16

    if-eqz v16, :cond_26

    .line 4121
    invoke-virtual {v2, v3, v9}, Ljava/lang/StringBuffer;->insert(IC)Ljava/lang/StringBuffer;

    add-int/lit8 v5, v5, -0x1

    :cond_26
    move/from16 v20, v7

    goto :goto_1c

    :cond_27
    move/from16 v7, v20

    const/4 v8, 0x1

    move/from16 v10, v19

    const/4 v3, 0x2

    if-ne v10, v3, :cond_28

    .line 4127
    invoke-virtual {v2, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_28
    const/4 v5, 0x0

    if-eqz v14, :cond_29

    goto :goto_1d

    :cond_29
    const/4 v8, 0x0

    .line 4131
    :goto_1d
    invoke-direct {v0, v2, v8, v5, v1}, Lcom/ibm/icu/text/DecimalFormat;->appendAffixPattern(Ljava/lang/StringBuffer;ZZZ)V

    const/4 v8, 0x3

    if-ne v10, v8, :cond_2a

    .line 4133
    invoke-virtual {v2, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_2a
    if-nez v14, :cond_2d

    .line 4136
    iget-object v8, v0, Lcom/ibm/icu/text/DecimalFormat;->negativeSuffix:Ljava/lang/String;

    iget-object v3, v0, Lcom/ibm/icu/text/DecimalFormat;->positiveSuffix:Ljava/lang/String;

    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2b

    iget-object v3, v0, Lcom/ibm/icu/text/DecimalFormat;->negativePrefix:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v5, 0x2d

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/ibm/icu/text/DecimalFormat;->positivePrefix:Ljava/lang/String;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2b

    goto :goto_1f

    :cond_2b
    if-eqz v1, :cond_2c

    .line 4140
    iget-object v3, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v3}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getPatternSeparator()C

    move-result v3

    goto :goto_1e

    :cond_2c
    const/16 v3, 0x3b

    :goto_1e
    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :cond_2d
    add-int/lit8 v14, v14, 0x1

    move v5, v7

    move/from16 v8, v18

    const/4 v7, 0x0

    const/4 v13, 0x2

    goto/16 :goto_8

    .line 4144
    :cond_2e
    :goto_1f
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private unquote(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 3566
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    .line 3568
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    add-int/lit8 v2, v1, 0x1

    .line 3569
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x27

    if-eq v1, v3, :cond_0

    .line 3571
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_0
    move v1, v2

    goto :goto_0

    .line 3574
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 4949
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->attributes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 4951
    invoke-virtual {p1}, Ljava/io/ObjectOutputStream;->defaultWriteObject()V

    return-void
.end method


# virtual methods
.method public applyLocalizedPattern(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    .line 4195
    invoke-direct {p0, p1, v0}, Lcom/ibm/icu/text/DecimalFormat;->applyPattern(Ljava/lang/String;Z)V

    return-void
.end method

.method public applyPattern(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 4169
    invoke-direct {p0, p1, v0}, Lcom/ibm/icu/text/DecimalFormat;->applyPattern(Ljava/lang/String;Z)V

    return-void
.end method

.method public areSignificantDigitsUsed()Z
    .locals 1

    .line 4829
    iget-boolean v0, p0, Lcom/ibm/icu/text/DecimalFormat;->useSignificantDigits:Z

    return v0
.end method

.method public clone()Ljava/lang/Object;
    .locals 2

    .line 3504
    :try_start_0
    invoke-super {p0}, Lcom/ibm/icu/text/NumberFormat;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/text/DecimalFormat;

    .line 3505
    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v1}, Lcom/ibm/icu/text/DecimalFormatSymbols;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ibm/icu/text/DecimalFormatSymbols;

    iput-object v1, v0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    .line 3506
    new-instance v1, Lcom/ibm/icu/text/DigitList;

    invoke-direct {v1}, Lcom/ibm/icu/text/DigitList;-><init>()V

    iput-object v1, v0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    .line 3507
    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->currencyPluralInfo:Lcom/ibm/icu/text/CurrencyPluralInfo;

    if-eqz v1, :cond_0

    .line 3508
    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->currencyPluralInfo:Lcom/ibm/icu/text/CurrencyPluralInfo;

    invoke-virtual {v1}, Lcom/ibm/icu/text/CurrencyPluralInfo;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ibm/icu/text/CurrencyPluralInfo;

    iput-object v1, v0, Lcom/ibm/icu/text/DecimalFormat;->currencyPluralInfo:Lcom/ibm/icu/text/CurrencyPluralInfo;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-object v0

    .line 3516
    :catch_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 3527
    :cond_0
    invoke-super {p0, p1}, Lcom/ibm/icu/text/NumberFormat;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    .line 3530
    :cond_1
    check-cast p1, Lcom/ibm/icu/text/DecimalFormat;

    .line 3534
    iget v1, p0, Lcom/ibm/icu/text/DecimalFormat;->currencySignCount:I

    iget v2, p1, Lcom/ibm/icu/text/DecimalFormat;->currencySignCount:I

    if-ne v1, v2, :cond_5

    iget v1, p0, Lcom/ibm/icu/text/DecimalFormat;->style:I

    const/4 v2, 0x6

    if-ne v1, v2, :cond_2

    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->posPrefixPattern:Ljava/lang/String;

    iget-object v2, p1, Lcom/ibm/icu/text/DecimalFormat;->posPrefixPattern:Ljava/lang/String;

    invoke-direct {p0, v1, v2}, Lcom/ibm/icu/text/DecimalFormat;->equals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->posSuffixPattern:Ljava/lang/String;

    iget-object v2, p1, Lcom/ibm/icu/text/DecimalFormat;->posSuffixPattern:Ljava/lang/String;

    invoke-direct {p0, v1, v2}, Lcom/ibm/icu/text/DecimalFormat;->equals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->negPrefixPattern:Ljava/lang/String;

    iget-object v2, p1, Lcom/ibm/icu/text/DecimalFormat;->negPrefixPattern:Ljava/lang/String;

    invoke-direct {p0, v1, v2}, Lcom/ibm/icu/text/DecimalFormat;->equals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->negSuffixPattern:Ljava/lang/String;

    iget-object v2, p1, Lcom/ibm/icu/text/DecimalFormat;->negSuffixPattern:Ljava/lang/String;

    invoke-direct {p0, v1, v2}, Lcom/ibm/icu/text/DecimalFormat;->equals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    :cond_2
    iget v1, p0, Lcom/ibm/icu/text/DecimalFormat;->multiplier:I

    iget v2, p1, Lcom/ibm/icu/text/DecimalFormat;->multiplier:I

    if-ne v1, v2, :cond_5

    iget-byte v1, p0, Lcom/ibm/icu/text/DecimalFormat;->groupingSize:B

    iget-byte v2, p1, Lcom/ibm/icu/text/DecimalFormat;->groupingSize:B

    if-ne v1, v2, :cond_5

    iget-byte v1, p0, Lcom/ibm/icu/text/DecimalFormat;->groupingSize2:B

    iget-byte v2, p1, Lcom/ibm/icu/text/DecimalFormat;->groupingSize2:B

    if-ne v1, v2, :cond_5

    iget-boolean v1, p0, Lcom/ibm/icu/text/DecimalFormat;->decimalSeparatorAlwaysShown:Z

    iget-boolean v2, p1, Lcom/ibm/icu/text/DecimalFormat;->decimalSeparatorAlwaysShown:Z

    if-ne v1, v2, :cond_5

    iget-boolean v1, p0, Lcom/ibm/icu/text/DecimalFormat;->useExponentialNotation:Z

    iget-boolean v2, p1, Lcom/ibm/icu/text/DecimalFormat;->useExponentialNotation:Z

    if-ne v1, v2, :cond_5

    if-eqz v1, :cond_3

    iget-byte v1, p0, Lcom/ibm/icu/text/DecimalFormat;->minExponentDigits:B

    iget-byte v2, p1, Lcom/ibm/icu/text/DecimalFormat;->minExponentDigits:B

    if-ne v1, v2, :cond_5

    :cond_3
    iget-boolean v1, p0, Lcom/ibm/icu/text/DecimalFormat;->useSignificantDigits:Z

    iget-boolean v2, p1, Lcom/ibm/icu/text/DecimalFormat;->useSignificantDigits:Z

    if-ne v1, v2, :cond_5

    if-eqz v1, :cond_4

    iget v1, p0, Lcom/ibm/icu/text/DecimalFormat;->minSignificantDigits:I

    iget v2, p1, Lcom/ibm/icu/text/DecimalFormat;->minSignificantDigits:I

    if-ne v1, v2, :cond_5

    iget v1, p0, Lcom/ibm/icu/text/DecimalFormat;->maxSignificantDigits:I

    iget v2, p1, Lcom/ibm/icu/text/DecimalFormat;->maxSignificantDigits:I

    if-ne v1, v2, :cond_5

    :cond_4
    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    iget-object v2, p1, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v1, v2}, Lcom/ibm/icu/text/DecimalFormatSymbols;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->currencyPluralInfo:Lcom/ibm/icu/text/CurrencyPluralInfo;

    iget-object p1, p1, Lcom/ibm/icu/text/DecimalFormat;->currencyPluralInfo:Lcom/ibm/icu/text/CurrencyPluralInfo;

    invoke-static {v1, p1}, Lcom/ibm/icu/impl/Utility;->objectEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const/4 v0, 0x1

    :cond_5
    return v0
.end method

.method public format(DLjava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move-wide v1, p1

    move-object v3, p3

    move-object v4, p4

    .line 774
    invoke-direct/range {v0 .. v5}, Lcom/ibm/icu/text/DecimalFormat;->format(DLjava/lang/StringBuffer;Ljava/text/FieldPosition;Z)Ljava/lang/StringBuffer;

    move-result-object p1

    return-object p1
.end method

.method public format(JLjava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move-wide v1, p1

    move-object v3, p3

    move-object v4, p4

    .line 970
    invoke-direct/range {v0 .. v5}, Lcom/ibm/icu/text/DecimalFormat;->format(JLjava/lang/StringBuffer;Ljava/text/FieldPosition;Z)Ljava/lang/StringBuffer;

    move-result-object p1

    return-object p1
.end method

.method public format(Lcom/ibm/icu/math/BigDecimal;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;
    .locals 10

    .line 1089
    iget v0, p0, Lcom/ibm/icu/text/DecimalFormat;->multiplier:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    int-to-long v2, v0

    .line 1090
    invoke-static {v2, v3}, Lcom/ibm/icu/math/BigDecimal;->valueOf(J)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v0

    iget-object v2, p0, Lcom/ibm/icu/text/DecimalFormat;->mathContext:Lcom/ibm/icu/math/MathContext;

    invoke-virtual {p1, v0, v2}, Lcom/ibm/icu/math/BigDecimal;->multiply(Lcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, p1

    .line 1093
    :goto_0
    iget-object v2, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingIncrementICU:Lcom/ibm/icu/math/BigDecimal;

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    .line 1094
    iget v4, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingMode:I

    invoke-virtual {v0, v2, v3, v4}, Lcom/ibm/icu/math/BigDecimal;->divide(Lcom/ibm/icu/math/BigDecimal;II)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v0

    iget-object v2, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingIncrementICU:Lcom/ibm/icu/math/BigDecimal;

    iget-object v4, p0, Lcom/ibm/icu/text/DecimalFormat;->mathContext:Lcom/ibm/icu/math/MathContext;

    invoke-virtual {v0, v2, v4}, Lcom/ibm/icu/math/BigDecimal;->multiply(Lcom/ibm/icu/math/BigDecimal;Lcom/ibm/icu/math/MathContext;)Lcom/ibm/icu/math/BigDecimal;

    move-result-object v0

    .line 1098
    :cond_1
    iget-object v9, p0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    monitor-enter v9

    .line 1099
    :try_start_0
    iget-object v2, p0, Lcom/ibm/icu/text/DecimalFormat;->digitList:Lcom/ibm/icu/text/DigitList;

    invoke-direct {p0, v3}, Lcom/ibm/icu/text/DecimalFormat;->precision(Z)I

    move-result v4

    iget-boolean v5, p0, Lcom/ibm/icu/text/DecimalFormat;->useExponentialNotation:Z

    if-nez v5, :cond_2

    invoke-virtual {p0}, Lcom/ibm/icu/text/DecimalFormat;->areSignificantDigitsUsed()Z

    move-result v5

    if-nez v5, :cond_2

    const/4 v5, 0x1

    goto :goto_1

    :cond_2
    const/4 v5, 0x0

    :goto_1
    invoke-virtual {v2, v0, v4, v5}, Lcom/ibm/icu/text/DigitList;->set(Lcom/ibm/icu/math/BigDecimal;IZ)V

    .line 1101
    invoke-virtual {v0}, Lcom/ibm/icu/math/BigDecimal;->doubleValue()D

    move-result-wide v4

    invoke-virtual {v0}, Lcom/ibm/icu/math/BigDecimal;->signum()I

    move-result v0

    if-gez v0, :cond_3

    const/4 v6, 0x1

    goto :goto_2

    :cond_3
    const/4 v6, 0x0

    :goto_2
    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v1, p0

    move-wide v2, v4

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v1 .. v8}, Lcom/ibm/icu/text/DecimalFormat;->subformat(DLjava/lang/StringBuffer;Ljava/text/FieldPosition;ZZZ)Ljava/lang/StringBuffer;

    move-result-object v0

    monitor-exit v9

    return-object v0

    :catchall_0
    move-exception v0

    .line 1103
    monitor-exit v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public format(Ljava/math/BigDecimal;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;
    .locals 1

    const/4 v0, 0x0

    .line 1056
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/ibm/icu/text/DecimalFormat;->format(Ljava/math/BigDecimal;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Z)Ljava/lang/StringBuffer;

    move-result-object p1

    return-object p1
.end method

.method public format(Ljava/math/BigInteger;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;
    .locals 1

    const/4 v0, 0x0

    .line 1025
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/ibm/icu/text/DecimalFormat;->format(Ljava/math/BigInteger;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Z)Ljava/lang/StringBuffer;

    move-result-object p1

    return-object p1
.end method

.method public formatToCharacterIterator(Ljava/lang/Object;)Ljava/text/AttributedCharacterIterator;
    .locals 11

    .line 3897
    instance-of v0, p1, Ljava/lang/Number;

    if-eqz v0, :cond_6

    .line 3899
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    const/4 v1, 0x0

    .line 3901
    iget-object v2, p0, Lcom/ibm/icu/text/DecimalFormat;->attributes:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 3902
    instance-of v2, p1, Ljava/math/BigInteger;

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    .line 3903
    check-cast v0, Ljava/math/BigInteger;

    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v1, Ljava/text/FieldPosition;

    invoke-direct {v1, v4}, Ljava/text/FieldPosition;-><init>(I)V

    invoke-direct {p0, v0, p1, v1, v3}, Lcom/ibm/icu/text/DecimalFormat;->format(Ljava/math/BigInteger;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Z)Ljava/lang/StringBuffer;

    move-result-object v1

    goto :goto_0

    .line 3904
    :cond_0
    instance-of v2, p1, Ljava/math/BigDecimal;

    if-eqz v2, :cond_1

    .line 3905
    check-cast v0, Ljava/math/BigDecimal;

    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v1, Ljava/text/FieldPosition;

    invoke-direct {v1, v4}, Ljava/text/FieldPosition;-><init>(I)V

    invoke-direct {p0, v0, p1, v1, v3}, Lcom/ibm/icu/text/DecimalFormat;->format(Ljava/math/BigDecimal;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Z)Ljava/lang/StringBuffer;

    move-result-object v1

    goto :goto_0

    .line 3907
    :cond_1
    instance-of v2, p1, Ljava/lang/Double;

    if-eqz v2, :cond_2

    .line 3908
    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    new-instance v8, Ljava/lang/StringBuffer;

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v9, Ljava/text/FieldPosition;

    invoke-direct {v9, v4}, Ljava/text/FieldPosition;-><init>(I)V

    const/4 v10, 0x1

    move-object v5, p0

    invoke-direct/range {v5 .. v10}, Lcom/ibm/icu/text/DecimalFormat;->format(DLjava/lang/StringBuffer;Ljava/text/FieldPosition;Z)Ljava/lang/StringBuffer;

    move-result-object v1

    goto :goto_0

    .line 3909
    :cond_2
    instance-of v2, p1, Ljava/lang/Integer;

    if-nez v2, :cond_3

    instance-of p1, p1, Ljava/lang/Long;

    if-eqz p1, :cond_4

    .line 3910
    :cond_3
    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    new-instance v8, Ljava/lang/StringBuffer;

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v9, Ljava/text/FieldPosition;

    invoke-direct {v9, v4}, Ljava/text/FieldPosition;-><init>(I)V

    const/4 v10, 0x1

    move-object v5, p0

    invoke-direct/range {v5 .. v10}, Lcom/ibm/icu/text/DecimalFormat;->format(JLjava/lang/StringBuffer;Ljava/text/FieldPosition;Z)Ljava/lang/StringBuffer;

    move-result-object v1

    .line 3913
    :cond_4
    :goto_0
    new-instance p1, Ljava/text/AttributedString;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/text/AttributedString;-><init>(Ljava/lang/String;)V

    .line 3916
    :goto_1
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->attributes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v4, v0, :cond_5

    .line 3917
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->attributes:Ljava/util/ArrayList;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/text/FieldPosition;

    .line 3918
    invoke-virtual {v0}, Ljava/text/FieldPosition;->getFieldAttribute()Ljava/text/Format$Field;

    move-result-object v1

    .line 3919
    invoke-virtual {v0}, Ljava/text/FieldPosition;->getBeginIndex()I

    move-result v2

    invoke-virtual {v0}, Ljava/text/FieldPosition;->getEndIndex()I

    move-result v0

    invoke-virtual {p1, v1, v1, v2, v0}, Ljava/text/AttributedString;->addAttribute(Ljava/text/AttributedCharacterIterator$Attribute;Ljava/lang/Object;II)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 3923
    :cond_5
    invoke-virtual {p1}, Ljava/text/AttributedString;->getIterator()Ljava/text/AttributedCharacterIterator;

    move-result-object p1

    return-object p1

    .line 3898
    :cond_6
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method public getCurrencyPluralInfo()Lcom/ibm/icu/text/CurrencyPluralInfo;
    .locals 2

    const/4 v0, 0x0

    .line 3478
    :try_start_0
    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->currencyPluralInfo:Lcom/ibm/icu/text/CurrencyPluralInfo;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->currencyPluralInfo:Lcom/ibm/icu/text/CurrencyPluralInfo;

    invoke-virtual {v1}, Lcom/ibm/icu/text/CurrencyPluralInfo;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ibm/icu/text/CurrencyPluralInfo;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    :catch_0
    :goto_0
    return-object v0
.end method

.method public getDecimalFormatSymbols()Lcom/ibm/icu/text/DecimalFormatSymbols;
    .locals 1

    .line 2780
    :try_start_0
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v0}, Lcom/ibm/icu/text/DecimalFormatSymbols;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/text/DecimalFormatSymbols;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method protected getEffectiveCurrency()Lcom/ibm/icu/util/Currency;
    .locals 1

    .line 4891
    invoke-virtual {p0}, Lcom/ibm/icu/text/DecimalFormat;->getCurrency()Lcom/ibm/icu/util/Currency;

    move-result-object v0

    if-nez v0, :cond_0

    .line 4893
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v0}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getInternationalCurrencySymbol()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ibm/icu/util/Currency;->getInstance(Ljava/lang/String;)Lcom/ibm/icu/util/Currency;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method public getFormatWidth()I
    .locals 1

    .line 3112
    iget v0, p0, Lcom/ibm/icu/text/DecimalFormat;->formatWidth:I

    return v0
.end method

.method public getGroupingSize()I
    .locals 1

    .line 3334
    iget-byte v0, p0, Lcom/ibm/icu/text/DecimalFormat;->groupingSize:B

    return v0
.end method

.method public getMathContext()Ljava/math/MathContext;
    .locals 4

    const/4 v0, 0x0

    .line 3405
    :try_start_0
    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->mathContext:Lcom/ibm/icu/math/MathContext;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/math/MathContext;

    iget-object v2, p0, Lcom/ibm/icu/text/DecimalFormat;->mathContext:Lcom/ibm/icu/math/MathContext;

    invoke-virtual {v2}, Lcom/ibm/icu/math/MathContext;->getDigits()I

    move-result v2

    iget-object v3, p0, Lcom/ibm/icu/text/DecimalFormat;->mathContext:Lcom/ibm/icu/math/MathContext;

    invoke-virtual {v3}, Lcom/ibm/icu/math/MathContext;->getRoundingMode()I

    move-result v3

    invoke-static {v3}, Ljava/math/RoundingMode;->valueOf(I)Ljava/math/RoundingMode;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/math/MathContext;-><init>(ILjava/math/RoundingMode;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    :catch_0
    :goto_0
    return-object v0
.end method

.method public getMathContextICU()Lcom/ibm/icu/math/MathContext;
    .locals 1

    .line 3392
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->mathContext:Lcom/ibm/icu/math/MathContext;

    return-object v0
.end method

.method public getMaximumSignificantDigits()I
    .locals 1

    .line 4778
    iget v0, p0, Lcom/ibm/icu/text/DecimalFormat;->maxSignificantDigits:I

    return v0
.end method

.method public getMinimumExponentDigits()B
    .locals 1

    .line 3264
    iget-byte v0, p0, Lcom/ibm/icu/text/DecimalFormat;->minExponentDigits:B

    return v0
.end method

.method public getMinimumSignificantDigits()I
    .locals 1

    .line 4766
    iget v0, p0, Lcom/ibm/icu/text/DecimalFormat;->minSignificantDigits:I

    return v0
.end method

.method public getMultiplier()I
    .locals 1

    .line 2933
    iget v0, p0, Lcom/ibm/icu/text/DecimalFormat;->multiplier:I

    return v0
.end method

.method public getNegativePrefix()Ljava/lang/String;
    .locals 1

    .line 2858
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->negativePrefix:Ljava/lang/String;

    return-object v0
.end method

.method public getNegativeSuffix()Ljava/lang/String;
    .locals 1

    .line 2906
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->negativeSuffix:Ljava/lang/String;

    return-object v0
.end method

.method public getPadCharacter()C
    .locals 1

    .line 3149
    iget-char v0, p0, Lcom/ibm/icu/text/DecimalFormat;->pad:C

    return v0
.end method

.method public getPadPosition()I
    .locals 1

    .line 3188
    iget v0, p0, Lcom/ibm/icu/text/DecimalFormat;->padPosition:I

    return v0
.end method

.method public getPositivePrefix()Ljava/lang/String;
    .locals 1

    .line 2834
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->positivePrefix:Ljava/lang/String;

    return-object v0
.end method

.method public getPositiveSuffix()Ljava/lang/String;
    .locals 1

    .line 2882
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->positiveSuffix:Ljava/lang/String;

    return-object v0
.end method

.method public getRoundingIncrement()Ljava/math/BigDecimal;
    .locals 1

    .line 2970
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingIncrementICU:Lcom/ibm/icu/math/BigDecimal;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 2972
    :cond_0
    invoke-virtual {v0}, Lcom/ibm/icu/math/BigDecimal;->toBigDecimal()Ljava/math/BigDecimal;

    move-result-object v0

    return-object v0
.end method

.method public getRoundingMode()I
    .locals 1

    .line 3071
    iget v0, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingMode:I

    return v0
.end method

.method public getSecondaryGroupingSize()I
    .locals 1

    .line 3367
    iget-byte v0, p0, Lcom/ibm/icu/text/DecimalFormat;->groupingSize2:B

    return v0
.end method

.method public hashCode()I
    .locals 2

    .line 3605
    invoke-super {p0}, Lcom/ibm/icu/text/NumberFormat;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x25

    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->positivePrefix:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public isDecimalSeparatorAlwaysShown()Z
    .locals 1

    .line 3443
    iget-boolean v0, p0, Lcom/ibm/icu/text/DecimalFormat;->decimalSeparatorAlwaysShown:Z

    return v0
.end method

.method public isExponentSignAlwaysShown()Z
    .locals 1

    .line 3302
    iget-boolean v0, p0, Lcom/ibm/icu/text/DecimalFormat;->exponentSignAlwaysShown:Z

    return v0
.end method

.method public isParseBigDecimal()Z
    .locals 1

    .line 4939
    iget-boolean v0, p0, Lcom/ibm/icu/text/DecimalFormat;->parseBigDecimal:Z

    return v0
.end method

.method public isScientificNotation()Z
    .locals 1

    .line 3230
    iget-boolean v0, p0, Lcom/ibm/icu/text/DecimalFormat;->useExponentialNotation:Z

    return v0
.end method

.method public parse(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Number;
    .locals 1

    const/4 v0, 0x0

    .line 1642
    invoke-direct {p0, p1, p2, v0}, Lcom/ibm/icu/text/DecimalFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;Z)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    return-object p1
.end method

.method public parseCurrency(Ljava/lang/String;Ljava/text/ParsePosition;)Lcom/ibm/icu/util/CurrencyAmount;
    .locals 1

    const/4 v0, 0x1

    .line 1660
    invoke-direct {p0, p1, p2, v0}, Lcom/ibm/icu/text/DecimalFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;Z)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ibm/icu/util/CurrencyAmount;

    return-object p1
.end method

.method public setCurrency(Lcom/ibm/icu/util/Currency;)V
    .locals 3

    .line 4859
    invoke-super {p0, p1}, Lcom/ibm/icu/text/NumberFormat;->setCurrency(Lcom/ibm/icu/util/Currency;)V

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    new-array v0, v0, [Z

    .line 4862
    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v1}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getULocale()Lcom/ibm/icu/util/ULocale;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2, v0}, Lcom/ibm/icu/util/Currency;->getName(Lcom/ibm/icu/util/ULocale;I[Z)Ljava/lang/String;

    move-result-object v0

    .line 4864
    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v1, p1}, Lcom/ibm/icu/text/DecimalFormatSymbols;->setCurrency(Lcom/ibm/icu/util/Currency;)V

    .line 4865
    iget-object v1, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-virtual {v1, v0}, Lcom/ibm/icu/text/DecimalFormatSymbols;->setCurrencySymbol(Ljava/lang/String;)V

    .line 4868
    :cond_0
    iget v0, p0, Lcom/ibm/icu/text/DecimalFormat;->currencySignCount:I

    if-lez v0, :cond_2

    if-eqz p1, :cond_1

    .line 4870
    invoke-virtual {p1}, Lcom/ibm/icu/util/Currency;->getRoundingIncrement()D

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/ibm/icu/text/DecimalFormat;->setRoundingIncrement(D)V

    .line 4871
    invoke-virtual {p1}, Lcom/ibm/icu/util/Currency;->getDefaultFractionDigits()I

    move-result p1

    .line 4872
    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/DecimalFormat;->setMinimumFractionDigits(I)V

    .line 4873
    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/DecimalFormat;->setMaximumFractionDigits(I)V

    .line 4875
    :cond_1
    iget p1, p0, Lcom/ibm/icu/text/DecimalFormat;->currencySignCount:I

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 p1, 0x0

    .line 4878
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/DecimalFormat;->expandAffixes(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public setCurrencyPluralInfo(Lcom/ibm/icu/text/CurrencyPluralInfo;)V
    .locals 0

    .line 3494
    invoke-virtual {p1}, Lcom/ibm/icu/text/CurrencyPluralInfo;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ibm/icu/text/CurrencyPluralInfo;

    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormat;->currencyPluralInfo:Lcom/ibm/icu/text/CurrencyPluralInfo;

    const/4 p1, 0x0

    .line 3495
    iput-boolean p1, p0, Lcom/ibm/icu/text/DecimalFormat;->isReadyForParsing:Z

    return-void
.end method

.method public setDecimalFormatSymbols(Lcom/ibm/icu/text/DecimalFormatSymbols;)V
    .locals 0

    .line 2795
    invoke-virtual {p1}, Lcom/ibm/icu/text/DecimalFormatSymbols;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ibm/icu/text/DecimalFormatSymbols;

    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormat;->symbols:Lcom/ibm/icu/text/DecimalFormatSymbols;

    .line 2796
    invoke-direct {p0}, Lcom/ibm/icu/text/DecimalFormat;->setCurrencyForSymbols()V

    const/4 p1, 0x0

    .line 2797
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/DecimalFormat;->expandAffixes(Ljava/lang/String;)V

    return-void
.end method

.method public setDecimalSeparatorAlwaysShown(Z)V
    .locals 0

    .line 3461
    iput-boolean p1, p0, Lcom/ibm/icu/text/DecimalFormat;->decimalSeparatorAlwaysShown:Z

    return-void
.end method

.method public setExponentSignAlwaysShown(Z)V
    .locals 0

    .line 3320
    iput-boolean p1, p0, Lcom/ibm/icu/text/DecimalFormat;->exponentSignAlwaysShown:Z

    return-void
.end method

.method public setFormatWidth(I)V
    .locals 1

    if-ltz p1, :cond_0

    .line 3134
    iput p1, p0, Lcom/ibm/icu/text/DecimalFormat;->formatWidth:I

    return-void

    .line 3132
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Illegal format width"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setGroupingSize(I)V
    .locals 0

    int-to-byte p1, p1

    .line 3348
    iput-byte p1, p0, Lcom/ibm/icu/text/DecimalFormat;->groupingSize:B

    return-void
.end method

.method public setMathContext(Ljava/math/MathContext;)V
    .locals 4

    .line 3431
    new-instance v0, Lcom/ibm/icu/math/MathContext;

    invoke-virtual {p1}, Ljava/math/MathContext;->getPrecision()I

    move-result v1

    invoke-virtual {p1}, Ljava/math/MathContext;->getRoundingMode()Ljava/math/RoundingMode;

    move-result-object p1

    invoke-virtual {p1}, Ljava/math/RoundingMode;->ordinal()I

    move-result p1

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3, p1}, Lcom/ibm/icu/math/MathContext;-><init>(IIZI)V

    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->mathContext:Lcom/ibm/icu/math/MathContext;

    return-void
.end method

.method public setMathContextICU(Lcom/ibm/icu/math/MathContext;)V
    .locals 0

    .line 3420
    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormat;->mathContext:Lcom/ibm/icu/math/MathContext;

    return-void
.end method

.method public setMaximumFractionDigits(I)V
    .locals 1

    const/16 v0, 0x154

    .line 4906
    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-super {p0, p1}, Lcom/ibm/icu/text/NumberFormat;->setMaximumFractionDigits(I)V

    return-void
.end method

.method public setMaximumIntegerDigits(I)V
    .locals 1

    const/16 v0, 0x135

    .line 4743
    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-super {p0, p1}, Lcom/ibm/icu/text/NumberFormat;->setMaximumIntegerDigits(I)V

    return-void
.end method

.method public setMaximumSignificantDigits(I)V
    .locals 1

    const/4 v0, 0x1

    if-ge p1, v0, :cond_0

    const/4 p1, 0x1

    .line 4816
    :cond_0
    iget v0, p0, Lcom/ibm/icu/text/DecimalFormat;->minSignificantDigits:I

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 4817
    iput v0, p0, Lcom/ibm/icu/text/DecimalFormat;->minSignificantDigits:I

    .line 4818
    iput p1, p0, Lcom/ibm/icu/text/DecimalFormat;->maxSignificantDigits:I

    return-void
.end method

.method public setMinimumExponentDigits(B)V
    .locals 1

    const/4 v0, 0x1

    if-lt p1, v0, :cond_0

    .line 3285
    iput-byte p1, p0, Lcom/ibm/icu/text/DecimalFormat;->minExponentDigits:B

    return-void

    .line 3283
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Exponent digits must be >= 1"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setMinimumFractionDigits(I)V
    .locals 1

    const/16 v0, 0x154

    .line 4917
    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-super {p0, p1}, Lcom/ibm/icu/text/NumberFormat;->setMinimumFractionDigits(I)V

    return-void
.end method

.method public setMinimumIntegerDigits(I)V
    .locals 1

    const/16 v0, 0x135

    .line 4754
    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-super {p0, p1}, Lcom/ibm/icu/text/NumberFormat;->setMinimumIntegerDigits(I)V

    return-void
.end method

.method public setMinimumSignificantDigits(I)V
    .locals 1

    const/4 v0, 0x1

    if-ge p1, v0, :cond_0

    const/4 p1, 0x1

    .line 4796
    :cond_0
    iget v0, p0, Lcom/ibm/icu/text/DecimalFormat;->maxSignificantDigits:I

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 4797
    iput p1, p0, Lcom/ibm/icu/text/DecimalFormat;->minSignificantDigits:I

    .line 4798
    iput v0, p0, Lcom/ibm/icu/text/DecimalFormat;->maxSignificantDigits:I

    return-void
.end method

.method public setMultiplier(I)V
    .locals 3

    if-eqz p1, :cond_0

    .line 2951
    iput p1, p0, Lcom/ibm/icu/text/DecimalFormat;->multiplier:I

    return-void

    .line 2949
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bad multiplier: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setNegativePrefix(Ljava/lang/String;)V
    .locals 0

    .line 2869
    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormat;->negativePrefix:Ljava/lang/String;

    const/4 p1, 0x0

    .line 2870
    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormat;->negPrefixPattern:Ljava/lang/String;

    return-void
.end method

.method public setNegativeSuffix(Ljava/lang/String;)V
    .locals 0

    .line 2917
    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormat;->negativeSuffix:Ljava/lang/String;

    const/4 p1, 0x0

    .line 2918
    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormat;->negSuffixPattern:Ljava/lang/String;

    return-void
.end method

.method public setPadCharacter(C)V
    .locals 0

    .line 3165
    iput-char p1, p0, Lcom/ibm/icu/text/DecimalFormat;->pad:C

    return-void
.end method

.method public setPadPosition(I)V
    .locals 1

    if-ltz p1, :cond_0

    const/4 v0, 0x3

    if-gt p1, v0, :cond_0

    .line 3215
    iput p1, p0, Lcom/ibm/icu/text/DecimalFormat;->padPosition:I

    return-void

    .line 3213
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Illegal pad position"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setParseBigDecimal(Z)V
    .locals 0

    .line 4929
    iput-boolean p1, p0, Lcom/ibm/icu/text/DecimalFormat;->parseBigDecimal:Z

    return-void
.end method

.method public setPositivePrefix(Ljava/lang/String;)V
    .locals 0

    .line 2845
    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormat;->positivePrefix:Ljava/lang/String;

    const/4 p1, 0x0

    .line 2846
    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormat;->posPrefixPattern:Ljava/lang/String;

    return-void
.end method

.method public setPositiveSuffix(Ljava/lang/String;)V
    .locals 0

    .line 2893
    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormat;->positiveSuffix:Ljava/lang/String;

    const/4 p1, 0x0

    .line 2894
    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormat;->posSuffixPattern:Ljava/lang/String;

    return-void
.end method

.method public setRoundingIncrement(D)V
    .locals 3

    const-wide/16 v0, 0x0

    cmpg-double v2, p1, v0

    if-ltz v2, :cond_2

    .line 3036
    iput-wide p1, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingDouble:D

    .line 3037
    iput-wide v0, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingDoubleReciprocal:D

    cmpl-double v2, p1, v0

    if-nez v2, :cond_0

    const/4 p1, 0x0

    .line 3039
    check-cast p1, Lcom/ibm/icu/math/BigDecimal;

    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/DecimalFormat;->setRoundingIncrement(Lcom/ibm/icu/math/BigDecimal;)V

    goto :goto_0

    .line 3041
    :cond_0
    iput-wide p1, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingDouble:D

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    cmpg-double v2, p1, v0

    if-gez v2, :cond_1

    div-double/2addr v0, p1

    .line 3044
    invoke-direct {p0, v0, v1}, Lcom/ibm/icu/text/DecimalFormat;->setRoundingDoubleReciprocal(D)V

    .line 3046
    :cond_1
    new-instance v0, Lcom/ibm/icu/math/BigDecimal;

    invoke-direct {v0, p1, p2}, Lcom/ibm/icu/math/BigDecimal;-><init>(D)V

    invoke-direct {p0, v0}, Lcom/ibm/icu/text/DecimalFormat;->setInternalRoundingIncrement(Lcom/ibm/icu/math/BigDecimal;)V

    :goto_0
    return-void

    .line 3034
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Illegal rounding increment"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setRoundingIncrement(Lcom/ibm/icu/math/BigDecimal;)V
    .locals 1

    if-nez p1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 3009
    :cond_0
    sget-object v0, Lcom/ibm/icu/math/BigDecimal;->ZERO:Lcom/ibm/icu/math/BigDecimal;

    invoke-virtual {p1, v0}, Lcom/ibm/icu/math/BigDecimal;->compareTo(Lcom/ibm/icu/math/BigDecimal;)I

    move-result v0

    :goto_0
    if-ltz v0, :cond_2

    if-nez v0, :cond_1

    const/4 p1, 0x0

    .line 3014
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/DecimalFormat;->setInternalRoundingIncrement(Lcom/ibm/icu/math/BigDecimal;)V

    goto :goto_1

    .line 3016
    :cond_1
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/DecimalFormat;->setInternalRoundingIncrement(Lcom/ibm/icu/math/BigDecimal;)V

    .line 3018
    :goto_1
    invoke-direct {p0}, Lcom/ibm/icu/text/DecimalFormat;->setRoundingDouble()V

    return-void

    .line 3011
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Illegal rounding increment"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setRoundingIncrement(Ljava/math/BigDecimal;)V
    .locals 1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 2990
    check-cast p1, Lcom/ibm/icu/math/BigDecimal;

    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/DecimalFormat;->setRoundingIncrement(Lcom/ibm/icu/math/BigDecimal;)V

    goto :goto_0

    .line 2992
    :cond_0
    new-instance v0, Lcom/ibm/icu/math/BigDecimal;

    invoke-direct {v0, p1}, Lcom/ibm/icu/math/BigDecimal;-><init>(Ljava/math/BigDecimal;)V

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/DecimalFormat;->setRoundingIncrement(Lcom/ibm/icu/math/BigDecimal;)V

    :goto_0
    return-void
.end method

.method public setRoundingMode(I)V
    .locals 4

    if-ltz p1, :cond_1

    const/4 v0, 0x7

    if-gt p1, v0, :cond_1

    .line 3092
    iput p1, p0, Lcom/ibm/icu/text/DecimalFormat;->roundingMode:I

    .line 3094
    invoke-virtual {p0}, Lcom/ibm/icu/text/DecimalFormat;->getRoundingIncrement()Ljava/math/BigDecimal;

    move-result-object p1

    if-nez p1, :cond_0

    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    .line 3095
    invoke-virtual {p0}, Lcom/ibm/icu/text/DecimalFormat;->getMaximumFractionDigits()I

    move-result p1

    neg-int p1, p1

    int-to-double v2, p1

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/ibm/icu/text/DecimalFormat;->setRoundingIncrement(D)V

    :cond_0
    return-void

    .line 3089
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid rounding mode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setScientificNotation(Z)V
    .locals 0

    .line 3249
    iput-boolean p1, p0, Lcom/ibm/icu/text/DecimalFormat;->useExponentialNotation:Z

    return-void
.end method

.method public setSecondaryGroupingSize(I)V
    .locals 0

    int-to-byte p1, p1

    .line 3381
    iput-byte p1, p0, Lcom/ibm/icu/text/DecimalFormat;->groupingSize2:B

    return-void
.end method

.method public setSignificantDigitsUsed(Z)V
    .locals 0

    .line 4841
    iput-boolean p1, p0, Lcom/ibm/icu/text/DecimalFormat;->useSignificantDigits:Z

    return-void
.end method

.method public toLocalizedPattern()Ljava/lang/String;
    .locals 2

    .line 3635
    iget v0, p0, Lcom/ibm/icu/text/DecimalFormat;->style:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_0

    .line 3636
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->formatPattern:Ljava/lang/String;

    return-object v0

    :cond_0
    const/4 v0, 0x1

    .line 3638
    invoke-direct {p0, v0}, Lcom/ibm/icu/text/DecimalFormat;->toPattern(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toPattern()Ljava/lang/String;
    .locals 2

    .line 3617
    iget v0, p0, Lcom/ibm/icu/text/DecimalFormat;->style:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_0

    .line 3622
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormat;->formatPattern:Ljava/lang/String;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    .line 3624
    invoke-direct {p0, v0}, Lcom/ibm/icu/text/DecimalFormat;->toPattern(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
