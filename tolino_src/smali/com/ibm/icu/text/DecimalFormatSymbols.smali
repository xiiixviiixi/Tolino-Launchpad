.class public Lcom/ibm/icu/text/DecimalFormatSymbols;
.super Ljava/lang/Object;
.source "DecimalFormatSymbols.java"

# interfaces
.implements Ljava/lang/Cloneable;
.implements Ljava/io/Serializable;


# static fields
.field public static final CURRENCY_SPC_CURRENCY_MATCH:I = 0x0

.field public static final CURRENCY_SPC_INSERT:I = 0x2

.field public static final CURRENCY_SPC_SURROUNDING_MATCH:I = 0x1

.field private static final cachedLocaleData:Lcom/ibm/icu/impl/ICUCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/ibm/icu/impl/ICUCache<",
            "Lcom/ibm/icu/util/ULocale;",
            "[[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final currentSerialVersion:I = 0x6

.field private static final serialVersionUID:J = 0x501d17990868939cL


# instance fields
.field private NaN:Ljava/lang/String;

.field private actualLocale:Lcom/ibm/icu/util/ULocale;

.field private transient currency:Lcom/ibm/icu/util/Currency;

.field private currencyPattern:Ljava/lang/String;

.field private currencySpcAfterSym:[Ljava/lang/String;

.field private currencySpcBeforeSym:[Ljava/lang/String;

.field private currencySymbol:Ljava/lang/String;

.field private decimalSeparator:C

.field private digit:C

.field private digits:[C

.field private exponentSeparator:Ljava/lang/String;

.field private exponential:C

.field private groupingSeparator:C

.field private infinity:Ljava/lang/String;

.field private intlCurrencySymbol:Ljava/lang/String;

.field private minusSign:C

.field private monetaryGroupingSeparator:C

.field private monetarySeparator:C

.field private padEscape:C

.field private patternSeparator:C

.field private perMill:C

.field private percent:C

.field private plusSign:C

.field private requestedLocale:Ljava/util/Locale;

.field private serialVersionOnStream:I

.field private sigDigit:C

.field private ulocale:Lcom/ibm/icu/util/ULocale;

.field private validLocale:Lcom/ibm/icu/util/ULocale;

.field private zeroDigit:C


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1218
    new-instance v0, Lcom/ibm/icu/impl/SimpleCache;

    invoke-direct {v0}, Lcom/ibm/icu/impl/SimpleCache;-><init>()V

    sput-object v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->cachedLocaleData:Lcom/ibm/icu/impl/ICUCache;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x6

    .line 1213
    iput v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->serialVersionOnStream:I

    const/4 v0, 0x0

    .line 1224
    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencyPattern:Ljava/lang/String;

    .line 52
    sget-object v0, Lcom/ibm/icu/util/ULocale$Category;->FORMAT:Lcom/ibm/icu/util/ULocale$Category;

    invoke-static {v0}, Lcom/ibm/icu/util/ULocale;->getDefault(Lcom/ibm/icu/util/ULocale$Category;)Lcom/ibm/icu/util/ULocale;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/ibm/icu/text/DecimalFormatSymbols;->initialize(Lcom/ibm/icu/util/ULocale;)V

    return-void
.end method

.method public constructor <init>(Lcom/ibm/icu/util/ULocale;)V
    .locals 1

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x6

    .line 1213
    iput v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->serialVersionOnStream:I

    const/4 v0, 0x0

    .line 1224
    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencyPattern:Ljava/lang/String;

    .line 70
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/DecimalFormatSymbols;->initialize(Lcom/ibm/icu/util/ULocale;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Locale;)V
    .locals 1

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x6

    .line 1213
    iput v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->serialVersionOnStream:I

    const/4 v0, 0x0

    .line 1224
    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencyPattern:Ljava/lang/String;

    .line 61
    invoke-static {p1}, Lcom/ibm/icu/util/ULocale;->forLocale(Ljava/util/Locale;)Lcom/ibm/icu/util/ULocale;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/DecimalFormatSymbols;->initialize(Lcom/ibm/icu/util/ULocale;)V

    return-void
.end method

.method public static getAvailableLocales()[Ljava/util/Locale;
    .locals 1

    .line 137
    invoke-static {}, Lcom/ibm/icu/impl/ICUResourceBundle;->getAvailableLocales()[Ljava/util/Locale;

    move-result-object v0

    return-object v0
.end method

.method public static getAvailableULocales()[Lcom/ibm/icu/util/ULocale;
    .locals 1

    .line 156
    invoke-static {}, Lcom/ibm/icu/impl/ICUResourceBundle;->getAvailableULocales()[Lcom/ibm/icu/util/ULocale;

    move-result-object v0

    return-object v0
.end method

.method public static getInstance()Lcom/ibm/icu/text/DecimalFormatSymbols;
    .locals 1

    .line 85
    new-instance v0, Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-direct {v0}, Lcom/ibm/icu/text/DecimalFormatSymbols;-><init>()V

    return-object v0
.end method

.method public static getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/DecimalFormatSymbols;
    .locals 1

    .line 119
    new-instance v0, Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-direct {v0, p0}, Lcom/ibm/icu/text/DecimalFormatSymbols;-><init>(Lcom/ibm/icu/util/ULocale;)V

    return-object v0
.end method

.method public static getInstance(Ljava/util/Locale;)Lcom/ibm/icu/text/DecimalFormatSymbols;
    .locals 1

    .line 102
    new-instance v0, Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-direct {v0, p0}, Lcom/ibm/icu/text/DecimalFormatSymbols;-><init>(Ljava/util/Locale;)V

    return-object v0
.end method

.method private initSpacingInfo(Lcom/ibm/icu/impl/CurrencyData$CurrencySpacingInfo;)V
    .locals 5

    .line 933
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencySpcBeforeSym:[Ljava/lang/String;

    iget-object v1, p1, Lcom/ibm/icu/impl/CurrencyData$CurrencySpacingInfo;->beforeCurrencyMatch:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 934
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencySpcBeforeSym:[Ljava/lang/String;

    iget-object v1, p1, Lcom/ibm/icu/impl/CurrencyData$CurrencySpacingInfo;->beforeContextMatch:Ljava/lang/String;

    const/4 v3, 0x1

    aput-object v1, v0, v3

    .line 935
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencySpcBeforeSym:[Ljava/lang/String;

    iget-object v1, p1, Lcom/ibm/icu/impl/CurrencyData$CurrencySpacingInfo;->beforeInsert:Ljava/lang/String;

    const/4 v4, 0x2

    aput-object v1, v0, v4

    .line 936
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencySpcAfterSym:[Ljava/lang/String;

    iget-object v1, p1, Lcom/ibm/icu/impl/CurrencyData$CurrencySpacingInfo;->afterCurrencyMatch:Ljava/lang/String;

    aput-object v1, v0, v2

    .line 937
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencySpcAfterSym:[Ljava/lang/String;

    iget-object v1, p1, Lcom/ibm/icu/impl/CurrencyData$CurrencySpacingInfo;->afterContextMatch:Ljava/lang/String;

    aput-object v1, v0, v3

    .line 938
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencySpcAfterSym:[Ljava/lang/String;

    iget-object p1, p1, Lcom/ibm/icu/impl/CurrencyData$CurrencySpacingInfo;->afterInsert:Ljava/lang/String;

    aput-object p1, v0, v4

    return-void
.end method

.method private initialize(Lcom/ibm/icu/util/ULocale;)V
    .locals 30

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 792
    invoke-virtual/range {p1 .. p1}, Lcom/ibm/icu/util/ULocale;->toLocale()Ljava/util/Locale;

    move-result-object v2

    iput-object v2, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->requestedLocale:Ljava/util/Locale;

    .line 793
    iput-object v1, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->ulocale:Lcom/ibm/icu/util/ULocale;

    .line 797
    invoke-static/range {p1 .. p1}, Lcom/ibm/icu/text/NumberingSystem;->getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/NumberingSystem;

    move-result-object v2

    const/16 v3, 0xa

    new-array v4, v3, [C

    .line 798
    iput-object v4, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->digits:[C

    const-string v4, "latn"

    const/16 v5, 0x9

    const/16 v6, 0x8

    const/4 v7, 0x7

    const/4 v8, 0x6

    const/4 v9, 0x5

    const/4 v10, 0x4

    const/4 v11, 0x2

    const/4 v12, 0x3

    const/4 v13, 0x1

    const/4 v14, 0x0

    if-eqz v2, :cond_0

    .line 799
    invoke-virtual {v2}, Lcom/ibm/icu/text/NumberingSystem;->getRadix()I

    move-result v15

    if-ne v15, v3, :cond_0

    invoke-virtual {v2}, Lcom/ibm/icu/text/NumberingSystem;->isAlgorithmic()Z

    move-result v15

    if-nez v15, :cond_0

    invoke-virtual {v2}, Lcom/ibm/icu/text/NumberingSystem;->getDescription()Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Lcom/ibm/icu/text/NumberingSystem;->isValidDigitString(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_0

    .line 801
    invoke-virtual {v2}, Lcom/ibm/icu/text/NumberingSystem;->getDescription()Ljava/lang/String;

    move-result-object v15

    .line 802
    iget-object v3, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->digits:[C

    invoke-virtual {v15, v14}, Ljava/lang/String;->charAt(I)C

    move-result v16

    aput-char v16, v3, v14

    .line 803
    iget-object v3, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->digits:[C

    invoke-virtual {v15, v13}, Ljava/lang/String;->charAt(I)C

    move-result v16

    aput-char v16, v3, v13

    .line 804
    iget-object v3, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->digits:[C

    invoke-virtual {v15, v11}, Ljava/lang/String;->charAt(I)C

    move-result v16

    aput-char v16, v3, v11

    .line 805
    iget-object v3, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->digits:[C

    invoke-virtual {v15, v12}, Ljava/lang/String;->charAt(I)C

    move-result v16

    aput-char v16, v3, v12

    .line 806
    iget-object v3, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->digits:[C

    invoke-virtual {v15, v10}, Ljava/lang/String;->charAt(I)C

    move-result v16

    aput-char v16, v3, v10

    .line 807
    iget-object v3, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->digits:[C

    invoke-virtual {v15, v9}, Ljava/lang/String;->charAt(I)C

    move-result v16

    aput-char v16, v3, v9

    .line 808
    iget-object v3, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->digits:[C

    invoke-virtual {v15, v8}, Ljava/lang/String;->charAt(I)C

    move-result v16

    aput-char v16, v3, v8

    .line 809
    iget-object v3, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->digits:[C

    invoke-virtual {v15, v7}, Ljava/lang/String;->charAt(I)C

    move-result v16

    aput-char v16, v3, v7

    .line 810
    iget-object v3, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->digits:[C

    invoke-virtual {v15, v6}, Ljava/lang/String;->charAt(I)C

    move-result v16

    aput-char v16, v3, v6

    .line 811
    iget-object v3, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->digits:[C

    invoke-virtual {v15, v5}, Ljava/lang/String;->charAt(I)C

    move-result v15

    aput-char v15, v3, v5

    .line 812
    invoke-virtual {v2}, Lcom/ibm/icu/text/NumberingSystem;->getName()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 814
    :cond_0
    iget-object v2, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->digits:[C

    const/16 v3, 0x30

    aput-char v3, v2, v14

    const/16 v3, 0x31

    .line 815
    aput-char v3, v2, v13

    const/16 v3, 0x32

    .line 816
    aput-char v3, v2, v11

    const/16 v3, 0x33

    .line 817
    aput-char v3, v2, v12

    const/16 v3, 0x34

    .line 818
    aput-char v3, v2, v10

    const/16 v3, 0x35

    .line 819
    aput-char v3, v2, v9

    const/16 v3, 0x36

    .line 820
    aput-char v3, v2, v8

    const/16 v3, 0x37

    .line 821
    aput-char v3, v2, v7

    const/16 v3, 0x38

    .line 822
    aput-char v3, v2, v6

    const/16 v3, 0x39

    .line 823
    aput-char v3, v2, v5

    move-object v2, v4

    .line 828
    :goto_0
    sget-object v3, Lcom/ibm/icu/text/DecimalFormatSymbols;->cachedLocaleData:Lcom/ibm/icu/impl/ICUCache;

    invoke-interface {v3, v1}, Lcom/ibm/icu/impl/ICUCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[Ljava/lang/String;

    const-string v15, "com/ibm/icu/impl/data/icudt48b"

    if-nez v3, :cond_3

    new-array v3, v13, [[Ljava/lang/String;

    .line 832
    invoke-static {v15, v1}, Lcom/ibm/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v16

    move-object/from16 v5, v16

    check-cast v5, Lcom/ibm/icu/impl/ICUResourceBundle;

    .line 834
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    .line 835
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "NumberElements/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/symbols/"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v6, "NumberElements/latn/symbols/"

    const/16 v7, 0xc

    const-string v17, "decimal"

    const-string v18, "group"

    const-string v19, "list"

    const-string v20, "percentSign"

    const-string v21, "minusSign"

    const-string v22, "plusSign"

    const-string v23, "exponential"

    const-string v24, "perMille"

    const-string v25, "infinity"

    const-string v26, "nan"

    const-string v27, "currencyDecimal"

    const-string v28, "currencyGroup"

    .line 837
    filled-new-array/range {v17 .. v28}, [Ljava/lang/String;

    move-result-object v17

    const/16 v28, 0x0

    const/16 v29, 0x0

    const-string v18, "."

    const-string v19, ","

    const-string v20, ";"

    const-string v21, "%"

    const-string v22, "-"

    const-string v23, "+"

    const-string v24, "E"

    const-string/jumbo v25, "\u2030"

    const-string/jumbo v26, "\u221e"

    const-string v27, "NaN"

    .line 838
    filled-new-array/range {v18 .. v29}, [Ljava/lang/String;

    move-result-object v18

    new-array v8, v7, [Ljava/lang/String;

    const/4 v9, 0x0

    :goto_1
    if-ge v9, v7, :cond_2

    .line 842
    :try_start_0
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v10, v17, v9

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Lcom/ibm/icu/impl/ICUResourceBundle;->getStringWithFallback(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v8, v9
    :try_end_0
    .catch Ljava/util/MissingResourceException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    nop

    if-nez v4, :cond_1

    .line 846
    :try_start_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v10, v17, v9

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Lcom/ibm/icu/impl/ICUResourceBundle;->getStringWithFallback(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v8, v9
    :try_end_1
    .catch Ljava/util/MissingResourceException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    .line 848
    :catch_1
    aget-object v7, v18, v9

    aput-object v7, v8, v9

    goto :goto_2

    .line 851
    :cond_1
    aget-object v7, v18, v9

    aput-object v7, v8, v9

    :goto_2
    add-int/lit8 v9, v9, 0x1

    const/16 v7, 0xc

    const/4 v10, 0x4

    goto :goto_1

    :cond_2
    aput-object v8, v3, v14

    .line 858
    sget-object v2, Lcom/ibm/icu/text/DecimalFormatSymbols;->cachedLocaleData:Lcom/ibm/icu/impl/ICUCache;

    invoke-interface {v2, v1, v3}, Lcom/ibm/icu/impl/ICUCache;->put(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 860
    :cond_3
    aget-object v2, v3, v14

    .line 862
    invoke-static {v15, v1}, Lcom/ibm/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v3

    check-cast v3, Lcom/ibm/icu/impl/ICUResourceBundle;

    .line 866
    invoke-virtual {v3}, Lcom/ibm/icu/impl/ICUResourceBundle;->getULocale()Lcom/ibm/icu/util/ULocale;

    move-result-object v3

    .line 867
    invoke-virtual {v0, v3, v3}, Lcom/ibm/icu/text/DecimalFormatSymbols;->setLocale(Lcom/ibm/icu/util/ULocale;Lcom/ibm/icu/util/ULocale;)V

    .line 870
    aget-object v3, v2, v14

    invoke-virtual {v3, v14}, Ljava/lang/String;->charAt(I)C

    move-result v3

    iput-char v3, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->decimalSeparator:C

    .line 871
    aget-object v3, v2, v13

    invoke-virtual {v3, v14}, Ljava/lang/String;->charAt(I)C

    move-result v3

    iput-char v3, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->groupingSeparator:C

    .line 872
    aget-object v3, v2, v11

    invoke-virtual {v3, v14}, Ljava/lang/String;->charAt(I)C

    move-result v3

    iput-char v3, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->patternSeparator:C

    .line 873
    aget-object v3, v2, v12

    invoke-virtual {v3, v14}, Ljava/lang/String;->charAt(I)C

    move-result v3

    iput-char v3, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->percent:C

    const/4 v3, 0x4

    .line 874
    aget-object v3, v2, v3

    invoke-virtual {v3, v14}, Ljava/lang/String;->charAt(I)C

    move-result v3

    iput-char v3, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->minusSign:C

    const/4 v3, 0x5

    .line 875
    aget-object v3, v2, v3

    invoke-virtual {v3, v14}, Ljava/lang/String;->charAt(I)C

    move-result v3

    iput-char v3, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->plusSign:C

    const/4 v3, 0x6

    .line 876
    aget-object v3, v2, v3

    iput-object v3, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->exponentSeparator:Ljava/lang/String;

    const/4 v3, 0x7

    .line 877
    aget-object v3, v2, v3

    invoke-virtual {v3, v14}, Ljava/lang/String;->charAt(I)C

    move-result v3

    iput-char v3, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->perMill:C

    const/16 v3, 0x8

    .line 878
    aget-object v3, v2, v3

    iput-object v3, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->infinity:Ljava/lang/String;

    const/16 v3, 0x9

    .line 879
    aget-object v3, v2, v3

    iput-object v3, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->NaN:Ljava/lang/String;

    const/16 v3, 0xa

    .line 881
    aget-object v4, v2, v3

    if-eqz v4, :cond_4

    .line 882
    aget-object v3, v2, v3

    invoke-virtual {v3, v14}, Ljava/lang/String;->charAt(I)C

    move-result v3

    iput-char v3, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->monetarySeparator:C

    goto :goto_3

    .line 884
    :cond_4
    iget-char v3, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->decimalSeparator:C

    iput-char v3, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->monetarySeparator:C

    :goto_3
    const/16 v3, 0xb

    .line 887
    aget-object v4, v2, v3

    if-eqz v4, :cond_5

    .line 888
    aget-object v2, v2, v3

    invoke-virtual {v2, v14}, Ljava/lang/String;->charAt(I)C

    move-result v2

    iput-char v2, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->monetaryGroupingSeparator:C

    goto :goto_4

    .line 890
    :cond_5
    iget-char v2, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->groupingSeparator:C

    iput-char v2, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->monetaryGroupingSeparator:C

    :goto_4
    const/16 v2, 0x23

    .line 893
    iput-char v2, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->digit:C

    const/16 v2, 0x2a

    .line 894
    iput-char v2, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->padEscape:C

    const/16 v2, 0x40

    .line 895
    iput-char v2, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->sigDigit:C

    .line 898
    sget-object v2, Lcom/ibm/icu/impl/CurrencyData;->provider:Lcom/ibm/icu/impl/CurrencyData$CurrencyDisplayInfoProvider;

    invoke-interface {v2, v1, v13}, Lcom/ibm/icu/impl/CurrencyData$CurrencyDisplayInfoProvider;->getInstance(Lcom/ibm/icu/util/ULocale;Z)Lcom/ibm/icu/impl/CurrencyData$CurrencyDisplayInfo;

    move-result-object v2

    .line 904
    invoke-static/range {p1 .. p1}, Lcom/ibm/icu/util/Currency;->getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/Currency;

    move-result-object v3

    iput-object v3, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currency:Lcom/ibm/icu/util/Currency;

    if-eqz v3, :cond_7

    .line 906
    invoke-virtual {v3}, Lcom/ibm/icu/util/Currency;->getCurrencyCode()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->intlCurrencySymbol:Ljava/lang/String;

    new-array v3, v13, [Z

    .line 908
    iget-object v4, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currency:Lcom/ibm/icu/util/Currency;

    invoke-virtual {v4, v1, v14, v3}, Lcom/ibm/icu/util/Currency;->getName(Lcom/ibm/icu/util/ULocale;I[Z)Ljava/lang/String;

    move-result-object v1

    .line 911
    aget-boolean v3, v3, v14

    if-eqz v3, :cond_6

    new-instance v3, Ljava/text/ChoiceFormat;

    invoke-direct {v3, v1}, Ljava/text/ChoiceFormat;-><init>(Ljava/lang/String;)V

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    invoke-virtual {v3, v4, v5}, Ljava/text/ChoiceFormat;->format(D)Ljava/lang/String;

    move-result-object v1

    :cond_6
    iput-object v1, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencySymbol:Ljava/lang/String;

    .line 914
    iget-object v1, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->intlCurrencySymbol:Ljava/lang/String;

    invoke-virtual {v2, v1}, Lcom/ibm/icu/impl/CurrencyData$CurrencyDisplayInfo;->getFormatInfo(Ljava/lang/String;)Lcom/ibm/icu/impl/CurrencyData$CurrencyFormatInfo;

    move-result-object v1

    if-eqz v1, :cond_8

    .line 916
    iget-object v3, v1, Lcom/ibm/icu/impl/CurrencyData$CurrencyFormatInfo;->currencyPattern:Ljava/lang/String;

    iput-object v3, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencyPattern:Ljava/lang/String;

    .line 917
    iget-char v3, v1, Lcom/ibm/icu/impl/CurrencyData$CurrencyFormatInfo;->monetarySeparator:C

    iput-char v3, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->monetarySeparator:C

    .line 918
    iget-char v1, v1, Lcom/ibm/icu/impl/CurrencyData$CurrencyFormatInfo;->monetaryGroupingSeparator:C

    iput-char v1, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->monetaryGroupingSeparator:C

    goto :goto_5

    :cond_7
    const-string v1, "XXX"

    .line 921
    iput-object v1, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->intlCurrencySymbol:Ljava/lang/String;

    const-string/jumbo v1, "\u00a4"

    .line 922
    iput-object v1, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencySymbol:Ljava/lang/String;

    :cond_8
    :goto_5
    new-array v1, v12, [Ljava/lang/String;

    .line 927
    iput-object v1, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencySpcBeforeSym:[Ljava/lang/String;

    new-array v1, v12, [Ljava/lang/String;

    .line 928
    iput-object v1, v0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencySpcAfterSym:[Ljava/lang/String;

    .line 929
    invoke-virtual {v2}, Lcom/ibm/icu/impl/CurrencyData$CurrencyDisplayInfo;->getSpacingInfo()Lcom/ibm/icu/impl/CurrencyData$CurrencySpacingInfo;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/ibm/icu/text/DecimalFormatSymbols;->initSpacingInfo(Lcom/ibm/icu/impl/CurrencyData$CurrencySpacingInfo;)V

    return-void
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 955
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 958
    iget p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->serialVersionOnStream:I

    const/4 v0, 0x1

    if-ge p1, v0, :cond_0

    .line 961
    iget-char p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->decimalSeparator:C

    iput-char p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->monetarySeparator:C

    const/16 p1, 0x45

    .line 962
    iput-char p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->exponential:C

    .line 964
    :cond_0
    iget p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->serialVersionOnStream:I

    const/4 v0, 0x2

    if-ge p1, v0, :cond_1

    const/16 p1, 0x2a

    .line 965
    iput-char p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->padEscape:C

    const/16 p1, 0x2b

    .line 966
    iput-char p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->plusSign:C

    .line 967
    iget-char p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->exponential:C

    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->exponentSeparator:Ljava/lang/String;

    .line 974
    :cond_1
    iget p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->serialVersionOnStream:I

    const/4 v0, 0x3

    if-ge p1, v0, :cond_2

    .line 980
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p1

    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->requestedLocale:Ljava/util/Locale;

    .line 982
    :cond_2
    iget p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->serialVersionOnStream:I

    const/4 v1, 0x4

    if-ge p1, v1, :cond_3

    .line 984
    iget-object p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->requestedLocale:Ljava/util/Locale;

    invoke-static {p1}, Lcom/ibm/icu/util/ULocale;->forLocale(Ljava/util/Locale;)Lcom/ibm/icu/util/ULocale;

    move-result-object p1

    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->ulocale:Lcom/ibm/icu/util/ULocale;

    .line 986
    :cond_3
    iget p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->serialVersionOnStream:I

    const/4 v1, 0x5

    if-ge p1, v1, :cond_4

    .line 988
    iget-char p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->groupingSeparator:C

    iput-char p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->monetaryGroupingSeparator:C

    .line 990
    :cond_4
    iget p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->serialVersionOnStream:I

    const/4 v1, 0x6

    if-ge p1, v1, :cond_7

    .line 992
    iget-object p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencySpcBeforeSym:[Ljava/lang/String;

    if-nez p1, :cond_5

    new-array p1, v0, [Ljava/lang/String;

    .line 993
    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencySpcBeforeSym:[Ljava/lang/String;

    .line 995
    :cond_5
    iget-object p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencySpcAfterSym:[Ljava/lang/String;

    if-nez p1, :cond_6

    new-array p1, v0, [Ljava/lang/String;

    .line 996
    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencySpcAfterSym:[Ljava/lang/String;

    .line 998
    :cond_6
    sget-object p1, Lcom/ibm/icu/impl/CurrencyData$CurrencySpacingInfo;->DEFAULT:Lcom/ibm/icu/impl/CurrencyData$CurrencySpacingInfo;

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/DecimalFormatSymbols;->initSpacingInfo(Lcom/ibm/icu/impl/CurrencyData$CurrencySpacingInfo;)V

    .line 1000
    :cond_7
    iput v1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->serialVersionOnStream:I

    .line 1003
    iget-object p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->intlCurrencySymbol:Ljava/lang/String;

    invoke-static {p1}, Lcom/ibm/icu/util/Currency;->getInstance(Ljava/lang/String;)Lcom/ibm/icu/util/Currency;

    move-result-object p1

    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currency:Lcom/ibm/icu/util/Currency;

    return-void
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 1

    .line 720
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/text/DecimalFormatSymbols;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 724
    :catch_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p0, p1, :cond_1

    return v1

    .line 736
    :cond_1
    check-cast p1, Lcom/ibm/icu/text/DecimalFormatSymbols;

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x2

    if-gt v2, v3, :cond_4

    .line 738
    iget-object v3, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencySpcBeforeSym:[Ljava/lang/String;

    aget-object v3, v3, v2

    iget-object v4, p1, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencySpcBeforeSym:[Ljava/lang/String;

    aget-object v4, v4, v2

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v0

    .line 741
    :cond_2
    iget-object v3, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencySpcAfterSym:[Ljava/lang/String;

    aget-object v3, v3, v2

    iget-object v4, p1, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencySpcAfterSym:[Ljava/lang/String;

    aget-object v4, v4, v2

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v0

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 746
    :cond_4
    iget-object v2, p1, Lcom/ibm/icu/text/DecimalFormatSymbols;->digits:[C

    if-nez v2, :cond_6

    const/4 v2, 0x0

    :goto_1
    const/16 v3, 0xa

    if-ge v2, v3, :cond_7

    .line 748
    iget-object v3, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->digits:[C

    aget-char v3, v3, v2

    iget-char v4, p1, Lcom/ibm/icu/text/DecimalFormatSymbols;->zeroDigit:C

    add-int/2addr v4, v2

    if-eq v3, v4, :cond_5

    return v0

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 752
    :cond_6
    iget-object v3, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->digits:[C

    invoke-static {v3, v2}, Ljava/util/Arrays;->equals([C[C)Z

    move-result v2

    if-nez v2, :cond_7

    return v0

    .line 756
    :cond_7
    iget-char v2, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->groupingSeparator:C

    iget-char v3, p1, Lcom/ibm/icu/text/DecimalFormatSymbols;->groupingSeparator:C

    if-ne v2, v3, :cond_8

    iget-char v2, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->decimalSeparator:C

    iget-char v3, p1, Lcom/ibm/icu/text/DecimalFormatSymbols;->decimalSeparator:C

    if-ne v2, v3, :cond_8

    iget-char v2, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->percent:C

    iget-char v3, p1, Lcom/ibm/icu/text/DecimalFormatSymbols;->percent:C

    if-ne v2, v3, :cond_8

    iget-char v2, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->perMill:C

    iget-char v3, p1, Lcom/ibm/icu/text/DecimalFormatSymbols;->perMill:C

    if-ne v2, v3, :cond_8

    iget-char v2, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->digit:C

    iget-char v3, p1, Lcom/ibm/icu/text/DecimalFormatSymbols;->digit:C

    if-ne v2, v3, :cond_8

    iget-char v2, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->minusSign:C

    iget-char v3, p1, Lcom/ibm/icu/text/DecimalFormatSymbols;->minusSign:C

    if-ne v2, v3, :cond_8

    iget-char v2, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->patternSeparator:C

    iget-char v3, p1, Lcom/ibm/icu/text/DecimalFormatSymbols;->patternSeparator:C

    if-ne v2, v3, :cond_8

    iget-object v2, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->infinity:Ljava/lang/String;

    iget-object v3, p1, Lcom/ibm/icu/text/DecimalFormatSymbols;->infinity:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    iget-object v2, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->NaN:Ljava/lang/String;

    iget-object v3, p1, Lcom/ibm/icu/text/DecimalFormatSymbols;->NaN:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    iget-object v2, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencySymbol:Ljava/lang/String;

    iget-object v3, p1, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencySymbol:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    iget-object v2, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->intlCurrencySymbol:Ljava/lang/String;

    iget-object v3, p1, Lcom/ibm/icu/text/DecimalFormatSymbols;->intlCurrencySymbol:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    iget-char v2, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->padEscape:C

    iget-char v3, p1, Lcom/ibm/icu/text/DecimalFormatSymbols;->padEscape:C

    if-ne v2, v3, :cond_8

    iget-char v2, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->plusSign:C

    iget-char v3, p1, Lcom/ibm/icu/text/DecimalFormatSymbols;->plusSign:C

    if-ne v2, v3, :cond_8

    iget-object v2, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->exponentSeparator:Ljava/lang/String;

    iget-object v3, p1, Lcom/ibm/icu/text/DecimalFormatSymbols;->exponentSeparator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    iget-char v2, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->monetarySeparator:C

    iget-char v3, p1, Lcom/ibm/icu/text/DecimalFormatSymbols;->monetarySeparator:C

    if-ne v2, v3, :cond_8

    iget-char v2, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->monetaryGroupingSeparator:C

    iget-char p1, p1, Lcom/ibm/icu/text/DecimalFormatSymbols;->monetaryGroupingSeparator:C

    if-ne v2, p1, :cond_8

    const/4 v0, 0x1

    :cond_8
    return v0
.end method

.method public getCurrency()Lcom/ibm/icu/util/Currency;
    .locals 1

    .line 461
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currency:Lcom/ibm/icu/util/Currency;

    return-object v0
.end method

.method getCurrencyPattern()Ljava/lang/String;
    .locals 1

    .line 513
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencyPattern:Ljava/lang/String;

    return-object v0
.end method

.method public getCurrencySymbol()Ljava/lang/String;
    .locals 1

    .line 424
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencySymbol:Ljava/lang/String;

    return-object v0
.end method

.method public getDecimalSeparator()C
    .locals 1

    .line 267
    iget-char v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->decimalSeparator:C

    return v0
.end method

.method public getDigit()C
    .locals 1

    .line 321
    iget-char v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->digit:C

    return v0
.end method

.method public getDigits()[C
    .locals 4

    .line 179
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->digits:[C

    if-eqz v0, :cond_0

    .line 180
    invoke-virtual {v0}, [C->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [C

    return-object v0

    :cond_0
    const/16 v0, 0xa

    new-array v1, v0, [C

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 184
    iget-char v3, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->zeroDigit:C

    add-int/2addr v3, v2

    int-to-char v3, v3

    aput-char v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method getDigitsLocal()[C
    .locals 4

    .line 196
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->digits:[C

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const/16 v0, 0xa

    new-array v1, v0, [C

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 201
    iget-char v3, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->zeroDigit:C

    add-int/2addr v3, v2

    int-to-char v3, v3

    aput-char v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public getExponentSeparator()Ljava/lang/String;
    .locals 1

    .line 543
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->exponentSeparator:Ljava/lang/String;

    return-object v0
.end method

.method public getGroupingSeparator()C
    .locals 1

    .line 249
    iget-char v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->groupingSeparator:C

    return v0
.end method

.method public getInfinity()Ljava/lang/String;
    .locals 1

    .line 362
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->infinity:Ljava/lang/String;

    return-object v0
.end method

.method public getInternationalCurrencySymbol()Ljava/lang/String;
    .locals 1

    .line 442
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->intlCurrencySymbol:Ljava/lang/String;

    return-object v0
.end method

.method public final getLocale(Lcom/ibm/icu/util/ULocale$Type;)Lcom/ibm/icu/util/ULocale;
    .locals 1

    .line 1251
    sget-object v0, Lcom/ibm/icu/util/ULocale;->ACTUAL_LOCALE:Lcom/ibm/icu/util/ULocale$Type;

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->actualLocale:Lcom/ibm/icu/util/ULocale;

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->validLocale:Lcom/ibm/icu/util/ULocale;

    :goto_0
    return-object p1
.end method

.method public getLocale()Ljava/util/Locale;
    .locals 1

    .line 702
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->requestedLocale:Ljava/util/Locale;

    return-object v0
.end method

.method public getMinusSign()C
    .locals 1

    .line 404
    iget-char v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->minusSign:C

    return v0
.end method

.method public getMonetaryDecimalSeparator()C
    .locals 1

    .line 496
    iget-char v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->monetarySeparator:C

    return v0
.end method

.method public getMonetaryGroupingSeparator()C
    .locals 1

    .line 505
    iget-char v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->monetaryGroupingSeparator:C

    return v0
.end method

.method public getNaN()Ljava/lang/String;
    .locals 1

    .line 383
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->NaN:Ljava/lang/String;

    return-object v0
.end method

.method public getPadEscape()C
    .locals 1

    .line 597
    iget-char v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->padEscape:C

    return v0
.end method

.method public getPatternForCurrencySpacing(IZ)Ljava/lang/String;
    .locals 2

    if-ltz p1, :cond_1

    const/4 v0, 0x2

    if-gt p1, v0, :cond_1

    if-eqz p2, :cond_0

    .line 662
    iget-object p2, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencySpcBeforeSym:[Ljava/lang/String;

    aget-object p1, p2, p1

    return-object p1

    .line 664
    :cond_0
    iget-object p2, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencySpcAfterSym:[Ljava/lang/String;

    aget-object p1, p2, p1

    return-object p1

    .line 659
    :cond_1
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "unknown currency spacing: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public getPatternSeparator()C
    .locals 1

    .line 340
    iget-char v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->patternSeparator:C

    return v0
.end method

.method public getPerMill()C
    .locals 1

    .line 285
    iget-char v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->perMill:C

    return v0
.end method

.method public getPercent()C
    .locals 1

    .line 303
    iget-char v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->percent:C

    return v0
.end method

.method public getPlusSign()C
    .locals 1

    .line 568
    iget-char v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->plusSign:C

    return v0
.end method

.method public getSignificantDigit()C
    .locals 1

    .line 231
    iget-char v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->sigDigit:C

    return v0
.end method

.method public getULocale()Lcom/ibm/icu/util/ULocale;
    .locals 1

    .line 711
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->ulocale:Lcom/ibm/icu/util/ULocale;

    return-object v0
.end method

.method public getZeroDigit()C
    .locals 2

    .line 166
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->digits:[C

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 167
    aget-char v0, v0, v1

    return v0

    .line 169
    :cond_0
    iget-char v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->zeroDigit:C

    return v0
.end method

.method public hashCode()I
    .locals 2

    .line 780
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->digits:[C

    const/4 v1, 0x0

    aget-char v0, v0, v1

    mul-int/lit8 v0, v0, 0x25

    .line 781
    iget-char v1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->groupingSeparator:C

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x25

    .line 782
    iget-char v1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->decimalSeparator:C

    add-int/2addr v0, v1

    return v0
.end method

.method public setCurrency(Lcom/ibm/icu/util/Currency;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 485
    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currency:Lcom/ibm/icu/util/Currency;

    .line 486
    invoke-virtual {p1}, Lcom/ibm/icu/util/Currency;->getCurrencyCode()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->intlCurrencySymbol:Ljava/lang/String;

    .line 487
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->requestedLocale:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Lcom/ibm/icu/util/Currency;->getSymbol(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencySymbol:Ljava/lang/String;

    return-void

    :cond_0
    const/4 p1, 0x0

    .line 483
    throw p1
.end method

.method public setCurrencySymbol(Ljava/lang/String;)V
    .locals 0

    .line 433
    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencySymbol:Ljava/lang/String;

    return-void
.end method

.method public setDecimalSeparator(C)V
    .locals 0

    .line 276
    iput-char p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->decimalSeparator:C

    return-void
.end method

.method public setDigit(C)V
    .locals 0

    .line 330
    iput-char p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->digit:C

    return-void
.end method

.method public setExponentSeparator(Ljava/lang/String;)V
    .locals 0

    .line 555
    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->exponentSeparator:Ljava/lang/String;

    return-void
.end method

.method public setGroupingSeparator(C)V
    .locals 0

    .line 258
    iput-char p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->groupingSeparator:C

    return-void
.end method

.method public setInfinity(Ljava/lang/String;)V
    .locals 0

    .line 372
    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->infinity:Ljava/lang/String;

    return-void
.end method

.method public setInternationalCurrencySymbol(Ljava/lang/String;)V
    .locals 0

    .line 451
    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->intlCurrencySymbol:Ljava/lang/String;

    return-void
.end method

.method final setLocale(Lcom/ibm/icu/util/ULocale;Lcom/ibm/icu/util/ULocale;)V
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-nez p2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    if-ne v2, v0, :cond_2

    .line 1280
    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->validLocale:Lcom/ibm/icu/util/ULocale;

    .line 1281
    iput-object p2, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->actualLocale:Lcom/ibm/icu/util/ULocale;

    return-void

    .line 1275
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public setMinusSign(C)V
    .locals 0

    .line 415
    iput-char p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->minusSign:C

    return-void
.end method

.method public setMonetaryDecimalSeparator(C)V
    .locals 0

    .line 522
    iput-char p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->monetarySeparator:C

    return-void
.end method

.method public setMonetaryGroupingSeparator(C)V
    .locals 0

    .line 531
    iput-char p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->monetaryGroupingSeparator:C

    return-void
.end method

.method public setNaN(Ljava/lang/String;)V
    .locals 0

    .line 393
    iput-object p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->NaN:Ljava/lang/String;

    return-void
.end method

.method public setPadEscape(C)V
    .locals 0

    .line 612
    iput-char p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->padEscape:C

    return-void
.end method

.method public setPatternForCurrencySpacing(IZLjava/lang/String;)V
    .locals 1

    if-ltz p1, :cond_1

    const/4 v0, 0x2

    if-gt p1, v0, :cond_1

    if-eqz p2, :cond_0

    .line 690
    iget-object p2, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencySpcBeforeSym:[Ljava/lang/String;

    aput-object p3, p2, p1

    goto :goto_0

    .line 692
    :cond_0
    iget-object p2, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->currencySpcAfterSym:[Ljava/lang/String;

    aput-object p3, p2, p1

    :goto_0
    return-void

    .line 687
    :cond_1
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v0, "unknown currency spacing: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public setPatternSeparator(C)V
    .locals 0

    .line 350
    iput-char p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->patternSeparator:C

    return-void
.end method

.method public setPerMill(C)V
    .locals 0

    .line 294
    iput-char p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->perMill:C

    return-void
.end method

.method public setPercent(C)V
    .locals 0

    .line 312
    iput-char p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->percent:C

    return-void
.end method

.method public setPlusSign(C)V
    .locals 0

    .line 581
    iput-char p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->plusSign:C

    return-void
.end method

.method public setSignificantDigit(C)V
    .locals 0

    .line 240
    iput-char p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->sigDigit:C

    return-void
.end method

.method public setZeroDigit(C)V
    .locals 4

    .line 213
    iget-object v0, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->digits:[C

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 214
    aput-char p1, v0, v1

    const/16 v0, 0xa

    .line 215
    invoke-static {p1, v0}, Ljava/lang/Character;->digit(CI)I

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x1

    :goto_0
    if-ge v1, v0, :cond_1

    .line 217
    iget-object v2, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->digits:[C

    add-int v3, p1, v1

    int-to-char v3, v3

    aput-char v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 221
    :cond_0
    iput-char p1, p0, Lcom/ibm/icu/text/DecimalFormatSymbols;->zeroDigit:C

    :cond_1
    return-void
.end method
