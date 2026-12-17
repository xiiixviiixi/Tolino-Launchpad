.class public Lcom/ibm/icu/text/TimeZoneFormat;
.super Lcom/ibm/icu/text/UFormat;
.source "TimeZoneFormat.java"

# interfaces
.implements Lcom/ibm/icu/util/Freezable;
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ibm/icu/text/TimeZoneFormat$TimeZoneFormatCache;,
        Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetField;,
        Lcom/ibm/icu/text/TimeZoneFormat$TimeType;,
        Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;,
        Lcom/ibm/icu/text/TimeZoneFormat$Style;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/ibm/icu/text/UFormat;",
        "Lcom/ibm/icu/util/Freezable<",
        "Lcom/ibm/icu/text/TimeZoneFormat;",
        ">;",
        "Ljava/io/Serializable;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final ALL_GENERIC_NAME_TYPES:Ljava/util/EnumSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/EnumSet<",
            "Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericNameType;",
            ">;"
        }
    .end annotation
.end field

.field private static final ALL_SPECIFIC_NAME_TYPES:Ljava/util/EnumSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/EnumSet<",
            "Lcom/ibm/icu/text/TimeZoneNames$NameType;",
            ">;"
        }
    .end annotation
.end field

.field private static final ALT_GMT_STRINGS:[Ljava/lang/String;

.field private static final DEFAULT_GMT_DIGITS:[Ljava/lang/String;

.field private static final DEFAULT_GMT_OFFSET_SEP:C = ':'

.field private static final DEFAULT_GMT_PATTERN:Ljava/lang/String; = "GMT{0}"

.field private static final DEFAULT_GMT_ZERO:Ljava/lang/String; = "GMT"

.field private static final MAX_OFFSET_HOUR:I = 0x17

.field private static final MAX_OFFSET_MINUTE:I = 0x3b

.field private static final MAX_OFFSET_SECOND:I = 0x3b

.field private static final MILLIS_PER_HOUR:I = 0x36ee80

.field private static final MILLIS_PER_MINUTE:I = 0xea60

.field private static final MILLIS_PER_SECOND:I = 0x3e8

.field private static final PARSE_GMT_OFFSET_TYPES:[Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;

.field private static final RFC822_DIGITS:Ljava/lang/String; = "0123456789"

.field private static final TZID_GMT:Ljava/lang/String; = "Etc/GMT"

.field private static _tzfCache:Lcom/ibm/icu/text/TimeZoneFormat$TimeZoneFormatCache; = null

.field private static final serialVersionUID:J = 0x1fa89ded0bc7456eL


# instance fields
.field private transient _frozen:Z

.field private _gmtOffsetDigits:[Ljava/lang/String;

.field private transient _gmtOffsetPatternItems:[[Ljava/lang/Object;

.field private _gmtOffsetPatterns:[Ljava/lang/String;

.field private _gmtPattern:Ljava/lang/String;

.field private transient _gmtPatternTokens:[Ljava/lang/String;

.field private _gmtZeroFormat:Ljava/lang/String;

.field private volatile _gnames:Lcom/ibm/icu/impl/TimeZoneGenericNames;

.field private _locale:Lcom/ibm/icu/util/ULocale;

.field private _parseAllStyles:Z

.field private transient _region:Ljava/lang/String;

.field private _tznames:Lcom/ibm/icu/text/TimeZoneNames;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    const-string v0, "GMT"

    const-string v1, "UTC"

    const-string v2, "UT"

    .line 236
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ibm/icu/text/TimeZoneFormat;->ALT_GMT_STRINGS:[Ljava/lang/String;

    const-string v1, "0"

    const-string v2, "1"

    const-string v3, "2"

    const-string v4, "3"

    const-string v5, "4"

    const-string v6, "5"

    const-string v7, "6"

    const-string v8, "7"

    const-string v9, "8"

    const-string v10, "9"

    .line 240
    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ibm/icu/text/TimeZoneFormat;->DEFAULT_GMT_DIGITS:[Ljava/lang/String;

    const/4 v0, 0x4

    new-array v1, v0, [Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;

    .line 246
    sget-object v2, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->POSITIVE_HMS:Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->NEGATIVE_HMS:Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    sget-object v2, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->POSITIVE_HM:Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;

    const/4 v5, 0x2

    aput-object v2, v1, v5

    sget-object v2, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->NEGATIVE_HM:Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;

    const/4 v6, 0x3

    aput-object v2, v1, v6

    sput-object v1, Lcom/ibm/icu/text/TimeZoneFormat;->PARSE_GMT_OFFSET_TYPES:[Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;

    .line 260
    new-instance v1, Lcom/ibm/icu/text/TimeZoneFormat$TimeZoneFormatCache;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/ibm/icu/text/TimeZoneFormat$TimeZoneFormatCache;-><init>(Lcom/ibm/icu/text/TimeZoneFormat$1;)V

    sput-object v1, Lcom/ibm/icu/text/TimeZoneFormat;->_tzfCache:Lcom/ibm/icu/text/TimeZoneFormat$TimeZoneFormatCache;

    .line 263
    sget-object v1, Lcom/ibm/icu/text/TimeZoneNames$NameType;->LONG_STANDARD:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    const/4 v2, 0x5

    new-array v2, v2, [Lcom/ibm/icu/text/TimeZoneNames$NameType;

    sget-object v7, Lcom/ibm/icu/text/TimeZoneNames$NameType;->LONG_DAYLIGHT:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    aput-object v7, v2, v3

    sget-object v3, Lcom/ibm/icu/text/TimeZoneNames$NameType;->SHORT_STANDARD:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    aput-object v3, v2, v4

    sget-object v3, Lcom/ibm/icu/text/TimeZoneNames$NameType;->SHORT_DAYLIGHT:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    aput-object v3, v2, v5

    sget-object v3, Lcom/ibm/icu/text/TimeZoneNames$NameType;->SHORT_STANDARD_COMMONLY_USED:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    aput-object v3, v2, v6

    sget-object v3, Lcom/ibm/icu/text/TimeZoneNames$NameType;->SHORT_DAYLIGHT_COMMONLY_USED:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    aput-object v3, v2, v0

    invoke-static {v1, v2}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;[Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v0

    sput-object v0, Lcom/ibm/icu/text/TimeZoneFormat;->ALL_SPECIFIC_NAME_TYPES:Ljava/util/EnumSet;

    .line 270
    sget-object v0, Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericNameType;->LOCATION:Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericNameType;

    sget-object v1, Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericNameType;->LONG:Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericNameType;

    sget-object v2, Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericNameType;->SHORT:Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericNameType;

    invoke-static {v0, v1, v2}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v0

    sput-object v0, Lcom/ibm/icu/text/TimeZoneFormat;->ALL_GENERIC_NAME_TYPES:Ljava/util/EnumSet;

    return-void
.end method

.method protected constructor <init>(Lcom/ibm/icu/util/ULocale;)V
    .locals 6

    .line 280
    invoke-direct {p0}, Lcom/ibm/icu/text/UFormat;-><init>()V

    .line 281
    iput-object p1, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_locale:Lcom/ibm/icu/util/ULocale;

    .line 282
    invoke-static {p1}, Lcom/ibm/icu/text/TimeZoneNames;->getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/TimeZoneNames;

    move-result-object v0

    iput-object v0, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_tznames:Lcom/ibm/icu/text/TimeZoneNames;

    const-string v0, "GMT"

    .line 287
    iput-object v0, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtZeroFormat:Ljava/lang/String;

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com/ibm/icu/impl/data/icudt48b/zone"

    .line 290
    invoke-static {v1, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getBundleInstance(Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v1

    check-cast v1, Lcom/ibm/icu/impl/ICUResourceBundle;
    :try_end_0
    .catch Ljava/util/MissingResourceException; {:try_start_0 .. :try_end_0} :catch_3

    :try_start_1
    const-string/jumbo v2, "zoneStrings/gmtFormat"

    .line 293
    invoke-virtual {v1, v2}, Lcom/ibm/icu/impl/ICUResourceBundle;->getStringWithFallback(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_1
    .catch Ljava/util/MissingResourceException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-object v2, v0

    :goto_0
    :try_start_2
    const-string/jumbo v3, "zoneStrings/hourFormat"

    .line 298
    invoke-virtual {v1, v3}, Lcom/ibm/icu/impl/ICUResourceBundle;->getStringWithFallback(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catch Ljava/util/MissingResourceException; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    :try_start_3
    const-string/jumbo v3, "zoneStrings/gmtZeroFormat"

    .line 303
    invoke-virtual {v1, v3}, Lcom/ibm/icu/impl/ICUResourceBundle;->getStringWithFallback(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtZeroFormat:Ljava/lang/String;
    :try_end_3
    .catch Ljava/util/MissingResourceException; {:try_start_3 .. :try_end_3} :catch_2

    :catch_2
    move-object v1, v0

    move-object v0, v2

    goto :goto_1

    :catch_3
    move-object v1, v0

    :goto_1
    if-nez v0, :cond_0

    const-string v0, "GMT{0}"

    .line 314
    :cond_0
    invoke-direct {p0, v0}, Lcom/ibm/icu/text/TimeZoneFormat;->initGMTPattern(Ljava/lang/String;)V

    .line 316
    invoke-static {}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->values()[Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    const/4 v3, 0x2

    const-string v4, ";"

    .line 318
    invoke-virtual {v1, v4, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    .line 319
    sget-object v3, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->POSITIVE_HM:Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;

    invoke-virtual {v3}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->ordinal()I

    move-result v3

    aget-object v4, v1, v2

    aput-object v4, v0, v3

    .line 320
    sget-object v3, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->POSITIVE_HMS:Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;

    invoke-virtual {v3}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->ordinal()I

    move-result v3

    aget-object v2, v1, v2

    invoke-static {v2}, Lcom/ibm/icu/text/TimeZoneFormat;->expandOffsetPattern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v3

    .line 321
    sget-object v2, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->NEGATIVE_HM:Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;

    invoke-virtual {v2}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->ordinal()I

    move-result v2

    const/4 v3, 0x1

    aget-object v4, v1, v3

    aput-object v4, v0, v2

    .line 322
    sget-object v2, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->NEGATIVE_HMS:Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;

    invoke-virtual {v2}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->ordinal()I

    move-result v2

    aget-object v1, v1, v3

    invoke-static {v1}, Lcom/ibm/icu/text/TimeZoneFormat;->expandOffsetPattern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v2

    goto :goto_3

    .line 324
    :cond_1
    invoke-static {}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->values()[Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;

    move-result-object v1

    array-length v3, v1

    :goto_2
    if-ge v2, v3, :cond_2

    aget-object v4, v1, v2

    .line 325
    invoke-virtual {v4}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->ordinal()I

    move-result v5

    invoke-static {v4}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->access$100(Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 328
    :cond_2
    :goto_3
    invoke-direct {p0, v0}, Lcom/ibm/icu/text/TimeZoneFormat;->initGMTOffsetPatterns([Ljava/lang/String;)V

    .line 330
    sget-object v0, Lcom/ibm/icu/text/TimeZoneFormat;->DEFAULT_GMT_DIGITS:[Ljava/lang/String;

    iput-object v0, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtOffsetDigits:[Ljava/lang/String;

    .line 331
    invoke-static {p1}, Lcom/ibm/icu/text/NumberingSystem;->getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/NumberingSystem;

    move-result-object p1

    .line 332
    invoke-virtual {p1}, Lcom/ibm/icu/text/NumberingSystem;->isAlgorithmic()Z

    move-result v0

    if-nez v0, :cond_3

    .line 334
    invoke-virtual {p1}, Lcom/ibm/icu/text/NumberingSystem;->getDescription()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ibm/icu/text/TimeZoneFormat;->toCodePoints(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtOffsetDigits:[Ljava/lang/String;

    :cond_3
    return-void
.end method

.method private appendOffsetDigits(Ljava/lang/StringBuilder;II)V
    .locals 6

    const/4 v0, 0x2

    const/16 v1, 0xa

    if-lt p2, v1, :cond_0

    const/4 v2, 0x2

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    :goto_0
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_1
    sub-int v5, p3, v2

    if-ge v4, v5, :cond_1

    .line 1580
    iget-object v5, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtOffsetDigits:[Ljava/lang/String;

    aget-object v5, v5, v3

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    if-ne v2, v0, :cond_2

    .line 1583
    iget-object p3, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtOffsetDigits:[Ljava/lang/String;

    div-int/lit8 v0, p2, 0xa

    aget-object p3, p3, v0

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1585
    :cond_2
    iget-object p3, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtOffsetDigits:[Ljava/lang/String;

    rem-int/2addr p2, v1

    aget-object p2, p3, p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method private static expandOffsetPattern(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const-string v0, "mm"

    .line 1554
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_0

    .line 1557
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ":ss"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 v1, 0x0

    .line 1560
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-string v3, "H"

    invoke-virtual {v2, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_1

    add-int/lit8 v2, v2, 0x1

    .line 1562
    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    const-string v2, ":"

    .line 1564
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v0, v0, 0x2

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "ss"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private formatSpecific(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/text/TimeZoneNames$NameType;Lcom/ibm/icu/text/TimeZoneNames$NameType;JLcom/ibm/icu/util/Output;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ibm/icu/util/TimeZone;",
            "Lcom/ibm/icu/text/TimeZoneNames$NameType;",
            "Lcom/ibm/icu/text/TimeZoneNames$NameType;",
            "J",
            "Lcom/ibm/icu/util/Output<",
            "Lcom/ibm/icu/text/TimeZoneFormat$TimeType;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 1073
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, p4, p5}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p1, v0}, Lcom/ibm/icu/util/TimeZone;->inDaylightTime(Ljava/util/Date;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1074
    invoke-virtual {p0}, Lcom/ibm/icu/text/TimeZoneFormat;->getTimeZoneNames()Lcom/ibm/icu/text/TimeZoneNames;

    move-result-object p2

    invoke-static {p1}, Lcom/ibm/icu/impl/ZoneMeta;->getCanonicalCLDRID(Lcom/ibm/icu/util/TimeZone;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1, p3, p4, p5}, Lcom/ibm/icu/text/TimeZoneNames;->getDisplayName(Ljava/lang/String;Lcom/ibm/icu/text/TimeZoneNames$NameType;J)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/ibm/icu/text/TimeZoneFormat;->getTimeZoneNames()Lcom/ibm/icu/text/TimeZoneNames;

    move-result-object p3

    invoke-static {p1}, Lcom/ibm/icu/impl/ZoneMeta;->getCanonicalCLDRID(Lcom/ibm/icu/util/TimeZone;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1, p2, p4, p5}, Lcom/ibm/icu/text/TimeZoneNames;->getDisplayName(Ljava/lang/String;Lcom/ibm/icu/text/TimeZoneNames$NameType;J)Ljava/lang/String;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_2

    if-eqz p6, :cond_2

    if-eqz v0, :cond_1

    .line 1079
    sget-object p2, Lcom/ibm/icu/text/TimeZoneFormat$TimeType;->DAYLIGHT:Lcom/ibm/icu/text/TimeZoneFormat$TimeType;

    goto :goto_1

    :cond_1
    sget-object p2, Lcom/ibm/icu/text/TimeZoneFormat$TimeType;->STANDARD:Lcom/ibm/icu/text/TimeZoneFormat$TimeType;

    :goto_1
    iput-object p2, p6, Lcom/ibm/icu/util/Output;->value:Ljava/lang/Object;

    :cond_2
    return-object p1
.end method

.method public static getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/TimeZoneFormat;
    .locals 1

    if-eqz p0, :cond_0

    .line 353
    sget-object v0, Lcom/ibm/icu/text/TimeZoneFormat;->_tzfCache:Lcom/ibm/icu/text/TimeZoneFormat$TimeZoneFormatCache;

    invoke-virtual {v0, p0, p0}, Lcom/ibm/icu/text/TimeZoneFormat$TimeZoneFormatCache;->getInstance(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/ibm/icu/text/TimeZoneFormat;

    return-object p0

    .line 351
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string v0, "locale is null"

    invoke-direct {p0, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private declared-synchronized getTargetRegion()Ljava/lang/String;
    .locals 1

    monitor-enter p0

    .line 1298
    :try_start_0
    iget-object v0, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_region:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 1299
    iget-object v0, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_locale:Lcom/ibm/icu/util/ULocale;

    invoke-virtual {v0}, Lcom/ibm/icu/util/ULocale;->getCountry()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_region:Ljava/lang/String;

    .line 1300
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    .line 1301
    iget-object v0, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_locale:Lcom/ibm/icu/util/ULocale;

    invoke-static {v0}, Lcom/ibm/icu/util/ULocale;->addLikelySubtags(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/ULocale;

    move-result-object v0

    .line 1302
    invoke-virtual {v0}, Lcom/ibm/icu/util/ULocale;->getCountry()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_region:Ljava/lang/String;

    .line 1303
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "001"

    .line 1304
    iput-object v0, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_region:Ljava/lang/String;

    .line 1308
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_region:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private getTimeType(Lcom/ibm/icu/text/TimeZoneNames$NameType;)Lcom/ibm/icu/text/TimeZoneFormat$TimeType;
    .locals 1

    .line 1317
    sget-object v0, Lcom/ibm/icu/text/TimeZoneFormat$1;->$SwitchMap$com$ibm$icu$text$TimeZoneNames$NameType:[I

    invoke-virtual {p1}, Lcom/ibm/icu/text/TimeZoneNames$NameType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    packed-switch p1, :pswitch_data_0

    .line 1328
    sget-object p1, Lcom/ibm/icu/text/TimeZoneFormat$TimeType;->UNKNOWN:Lcom/ibm/icu/text/TimeZoneFormat$TimeType;

    return-object p1

    .line 1326
    :pswitch_0
    sget-object p1, Lcom/ibm/icu/text/TimeZoneFormat$TimeType;->DAYLIGHT:Lcom/ibm/icu/text/TimeZoneFormat$TimeType;

    return-object p1

    .line 1321
    :pswitch_1
    sget-object p1, Lcom/ibm/icu/text/TimeZoneFormat$TimeType;->STANDARD:Lcom/ibm/icu/text/TimeZoneFormat$TimeType;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private getTimeZoneForOffset(I)Lcom/ibm/icu/util/TimeZone;
    .locals 0

    if-nez p1, :cond_0

    const-string p1, "Etc/GMT"

    .line 1596
    invoke-static {p1}, Lcom/ibm/icu/util/TimeZone;->getTimeZone(Ljava/lang/String;)Lcom/ibm/icu/util/TimeZone;

    move-result-object p1

    return-object p1

    .line 1598
    :cond_0
    invoke-static {p1}, Lcom/ibm/icu/impl/ZoneMeta;->getCustomTimeZone(I)Lcom/ibm/icu/util/TimeZone;

    move-result-object p1

    return-object p1
.end method

.method private getTimeZoneGenericNames()Lcom/ibm/icu/impl/TimeZoneGenericNames;
    .locals 1

    .line 378
    iget-object v0, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gnames:Lcom/ibm/icu/impl/TimeZoneGenericNames;

    if-nez v0, :cond_1

    .line 379
    monitor-enter p0

    .line 380
    :try_start_0
    iget-object v0, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gnames:Lcom/ibm/icu/impl/TimeZoneGenericNames;

    if-nez v0, :cond_0

    .line 381
    iget-object v0, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_locale:Lcom/ibm/icu/util/ULocale;

    invoke-static {v0}, Lcom/ibm/icu/impl/TimeZoneGenericNames;->getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/impl/TimeZoneGenericNames;

    move-result-object v0

    iput-object v0, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gnames:Lcom/ibm/icu/impl/TimeZoneGenericNames;

    .line 383
    :cond_0
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 385
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gnames:Lcom/ibm/icu/impl/TimeZoneGenericNames;

    return-object v0
.end method

.method private getTimeZoneID(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p1, :cond_1

    .line 1281
    iget-object p1, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_tznames:Lcom/ibm/icu/text/TimeZoneNames;

    invoke-direct {p0}, Lcom/ibm/icu/text/TimeZoneFormat;->getTargetRegion()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lcom/ibm/icu/text/TimeZoneNames;->getReferenceZoneID(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 1283
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid mzID: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    return-object p1
.end method

.method private initGMTOffsetPatterns([Ljava/lang/String;)V
    .locals 9

    .line 1391
    invoke-static {}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->values()[Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;

    move-result-object v0

    array-length v0, v0

    .line 1392
    array-length v1, p1

    if-lt v1, v0, :cond_1

    .line 1395
    new-array v1, v0, [[Ljava/lang/Object;

    .line 1396
    invoke-static {}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->values()[Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v3, :cond_0

    aget-object v6, v2, v5

    .line 1397
    invoke-virtual {v6}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->ordinal()I

    move-result v7

    .line 1400
    aget-object v8, p1, v7

    invoke-static {v6}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->access$200(Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v8, v6}, Lcom/ibm/icu/text/TimeZoneFormat;->parseOffsetPattern(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v6

    .line 1401
    aput-object v6, v1, v7

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 1404
    :cond_0
    new-array v2, v0, [Ljava/lang/String;

    iput-object v2, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtOffsetPatterns:[Ljava/lang/String;

    .line 1405
    invoke-static {p1, v4, v2, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1406
    iput-object v1, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtOffsetPatternItems:[[Ljava/lang/Object;

    return-void

    .line 1393
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Insufficient number of elements in gmtOffsetPatterns"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method private initGMTPattern(Ljava/lang/String;)V
    .locals 4

    const-string/jumbo v0, "{0}"

    .line 1341
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_0

    .line 1345
    iput-object p1, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtPattern:Ljava/lang/String;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    .line 1346
    iput-object v1, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtPatternTokens:[Ljava/lang/String;

    const/4 v2, 0x0

    .line 1347
    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/ibm/icu/text/TimeZoneFormat;->unquote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    .line 1348
    iget-object v1, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtPatternTokens:[Ljava/lang/String;

    const/4 v2, 0x1

    add-int/lit8 v0, v0, 0x3

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ibm/icu/text/TimeZoneFormat;->unquote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v2

    return-void

    .line 1343
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bad localized GMT pattern: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private parse(Lcom/ibm/icu/text/TimeZoneFormat$Style;Ljava/lang/String;Ljava/text/ParsePosition;ZLcom/ibm/icu/util/Output;)Lcom/ibm/icu/util/TimeZone;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ibm/icu/text/TimeZoneFormat$Style;",
            "Ljava/lang/String;",
            "Ljava/text/ParsePosition;",
            "Z",
            "Lcom/ibm/icu/util/Output<",
            "Lcom/ibm/icu/text/TimeZoneFormat$TimeType;",
            ">;)",
            "Lcom/ibm/icu/util/TimeZone;"
        }
    .end annotation

    if-eqz p5, :cond_0

    .line 1097
    sget-object v0, Lcom/ibm/icu/text/TimeZoneFormat$TimeType;->UNKNOWN:Lcom/ibm/icu/text/TimeZoneFormat$TimeType;

    iput-object v0, p5, Lcom/ibm/icu/util/Output;->value:Ljava/lang/Object;

    .line 1100
    :cond_0
    invoke-virtual {p3}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    .line 1101
    new-instance v1, Ljava/text/ParsePosition;

    invoke-direct {v1, v0}, Ljava/text/ParsePosition;-><init>(I)V

    .line 1104
    invoke-virtual {p0, p2, v1}, Lcom/ibm/icu/text/TimeZoneFormat;->parseOffsetRFC822(Ljava/lang/String;Ljava/text/ParsePosition;)I

    move-result v2

    .line 1105
    invoke-virtual {v1}, Ljava/text/ParsePosition;->getErrorIndex()I

    move-result v3

    if-gez v3, :cond_1

    .line 1106
    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result p1

    invoke-virtual {p3, p1}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1107
    invoke-direct {p0, v2}, Lcom/ibm/icu/text/TimeZoneFormat;->getTimeZoneForOffset(I)Lcom/ibm/icu/util/TimeZone;

    move-result-object p1

    return-object p1

    :cond_1
    const/4 v2, -0x1

    .line 1111
    invoke-virtual {v1, v2}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    .line 1112
    invoke-virtual {p3}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/text/ParsePosition;->setIndex(I)V

    const/4 v2, 0x1

    new-array v3, v2, [Z

    const/4 v4, 0x0

    aput-boolean v4, v3, v4

    .line 1114
    invoke-direct {p0, p2, v1, v3}, Lcom/ibm/icu/text/TimeZoneFormat;->parseOffsetLocalizedGMT(Ljava/lang/String;Ljava/text/ParsePosition;[Z)I

    move-result v5

    .line 1115
    invoke-virtual {v1}, Ljava/text/ParsePosition;->getErrorIndex()I

    move-result v6

    if-gez v6, :cond_4

    .line 1116
    aget-boolean v3, v3, v4

    if-eqz v3, :cond_3

    sget-object v3, Lcom/ibm/icu/text/TimeZoneFormat$Style;->LOCALIZED_GMT:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    if-eq p1, v3, :cond_3

    sget-object v3, Lcom/ibm/icu/text/TimeZoneFormat$Style;->RFC822:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    if-eq p1, v3, :cond_3

    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v3

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v6

    if-ne v3, v6, :cond_2

    goto :goto_0

    .line 1130
    :cond_2
    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    sub-int/2addr v1, v0

    goto :goto_1

    .line 1125
    :cond_3
    :goto_0
    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result p1

    invoke-virtual {p3, p1}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1126
    invoke-direct {p0, v5}, Lcom/ibm/icu/text/TimeZoneFormat;->getTimeZoneForOffset(I)Lcom/ibm/icu/util/TimeZone;

    move-result-object p1

    return-object p1

    :cond_4
    const/4 v1, 0x0

    :goto_1
    const/4 v3, 0x0

    if-nez p4, :cond_6

    .line 1134
    sget-object v5, Lcom/ibm/icu/text/TimeZoneFormat$Style;->RFC822:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    if-eq p1, v5, :cond_5

    sget-object v5, Lcom/ibm/icu/text/TimeZoneFormat$Style;->LOCALIZED_GMT:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    if-ne p1, v5, :cond_6

    .line 1135
    :cond_5
    invoke-virtual {p3}, Ljava/text/ParsePosition;->getErrorIndex()I

    move-result p1

    invoke-virtual {p3, p1}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    return-object v3

    .line 1140
    :cond_6
    sget-object v5, Lcom/ibm/icu/text/TimeZoneFormat$Style;->SPECIFIC_LONG:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    if-eq p1, v5, :cond_c

    sget-object v5, Lcom/ibm/icu/text/TimeZoneFormat$Style;->SPECIFIC_SHORT:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    if-eq p1, v5, :cond_c

    sget-object v5, Lcom/ibm/icu/text/TimeZoneFormat$Style;->SPECIFIC_SHORT_COMMONLY_USED:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    if-ne p1, v5, :cond_7

    goto :goto_3

    .line 1176
    :cond_7
    sget-object v5, Lcom/ibm/icu/text/TimeZoneFormat$1;->$SwitchMap$com$ibm$icu$text$TimeZoneFormat$Style:[I

    invoke-virtual {p1}, Lcom/ibm/icu/text/TimeZoneFormat$Style;->ordinal()I

    move-result p1

    aget p1, v5, p1

    if-eq p1, v2, :cond_a

    const/4 v2, 0x2

    if-eq p1, v2, :cond_9

    const/4 v2, 0x3

    if-eq p1, v2, :cond_8

    move-object p1, v3

    goto :goto_2

    .line 1184
    :cond_8
    sget-object p1, Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericNameType;->SHORT:Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericNameType;

    sget-object v2, Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericNameType;->LOCATION:Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericNameType;

    invoke-static {p1, v2}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object p1

    goto :goto_2

    .line 1181
    :cond_9
    sget-object p1, Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericNameType;->LONG:Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericNameType;

    sget-object v2, Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericNameType;->LOCATION:Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericNameType;

    invoke-static {p1, v2}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object p1

    goto :goto_2

    .line 1178
    :cond_a
    sget-object p1, Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericNameType;->LOCATION:Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericNameType;

    invoke-static {p1}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object p1

    .line 1187
    :goto_2
    invoke-direct {p0}, Lcom/ibm/icu/text/TimeZoneFormat;->getTimeZoneGenericNames()Lcom/ibm/icu/impl/TimeZoneGenericNames;

    move-result-object v2

    invoke-virtual {v2, p2, v0, p1}, Lcom/ibm/icu/impl/TimeZoneGenericNames;->findBestMatch(Ljava/lang/String;ILjava/util/EnumSet;)Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericMatchInfo;

    move-result-object p1

    if-eqz p1, :cond_14

    if-eqz p5, :cond_b

    .line 1190
    invoke-virtual {p1}, Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericMatchInfo;->timeType()Lcom/ibm/icu/text/TimeZoneFormat$TimeType;

    move-result-object p2

    iput-object p2, p5, Lcom/ibm/icu/util/Output;->value:Ljava/lang/Object;

    .line 1192
    :cond_b
    invoke-virtual {p1}, Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericMatchInfo;->matchLength()I

    move-result p2

    add-int/2addr v0, p2

    invoke-virtual {p3, v0}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1193
    invoke-virtual {p1}, Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericMatchInfo;->tzID()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ibm/icu/util/TimeZone;->getTimeZone(Ljava/lang/String;)Lcom/ibm/icu/util/TimeZone;

    move-result-object p1

    return-object p1

    .line 1143
    :cond_c
    :goto_3
    sget-object v2, Lcom/ibm/icu/text/TimeZoneFormat$1;->$SwitchMap$com$ibm$icu$text$TimeZoneFormat$Style:[I

    invoke-virtual {p1}, Lcom/ibm/icu/text/TimeZoneFormat$Style;->ordinal()I

    move-result p1

    aget p1, v2, p1

    const/4 v2, 0x4

    if-eq p1, v2, :cond_f

    const/4 v2, 0x5

    if-eq p1, v2, :cond_e

    const/4 v2, 0x6

    if-eq p1, v2, :cond_d

    move-object p1, v3

    goto :goto_4

    .line 1151
    :cond_d
    sget-object p1, Lcom/ibm/icu/text/TimeZoneNames$NameType;->SHORT_STANDARD_COMMONLY_USED:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    sget-object v2, Lcom/ibm/icu/text/TimeZoneNames$NameType;->SHORT_DAYLIGHT_COMMONLY_USED:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    invoke-static {p1, v2}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object p1

    goto :goto_4

    .line 1148
    :cond_e
    sget-object p1, Lcom/ibm/icu/text/TimeZoneNames$NameType;->SHORT_STANDARD:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    sget-object v2, Lcom/ibm/icu/text/TimeZoneNames$NameType;->SHORT_DAYLIGHT:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    invoke-static {p1, v2}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object p1

    goto :goto_4

    .line 1145
    :cond_f
    sget-object p1, Lcom/ibm/icu/text/TimeZoneNames$NameType;->LONG_STANDARD:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    sget-object v2, Lcom/ibm/icu/text/TimeZoneNames$NameType;->LONG_DAYLIGHT:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    invoke-static {p1, v2}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object p1

    .line 1154
    :goto_4
    iget-object v2, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_tznames:Lcom/ibm/icu/text/TimeZoneNames;

    invoke-virtual {v2, p2, v0, p1}, Lcom/ibm/icu/text/TimeZoneNames;->find(Ljava/lang/String;ILjava/util/EnumSet;)Ljava/util/Collection;

    move-result-object p1

    if-eqz p1, :cond_14

    .line 1158
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move-object v2, v3

    const/4 v5, 0x0

    :cond_10
    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_12

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/ibm/icu/text/TimeZoneNames$MatchInfo;

    if-eqz v2, :cond_11

    .line 1159
    invoke-virtual {v6}, Lcom/ibm/icu/text/TimeZoneNames$MatchInfo;->matchLength()I

    move-result v7

    if-le v7, v5, :cond_10

    .line 1161
    :cond_11
    invoke-virtual {v6}, Lcom/ibm/icu/text/TimeZoneNames$MatchInfo;->matchLength()I

    move-result v5

    move-object v2, v6

    goto :goto_5

    :cond_12
    if-eqz v2, :cond_14

    if-eqz p5, :cond_13

    .line 1166
    invoke-virtual {v2}, Lcom/ibm/icu/text/TimeZoneNames$MatchInfo;->nameType()Lcom/ibm/icu/text/TimeZoneNames$NameType;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/TimeZoneFormat;->getTimeType(Lcom/ibm/icu/text/TimeZoneNames$NameType;)Lcom/ibm/icu/text/TimeZoneFormat$TimeType;

    move-result-object p1

    iput-object p1, p5, Lcom/ibm/icu/util/Output;->value:Ljava/lang/Object;

    .line 1168
    :cond_13
    invoke-virtual {v2}, Lcom/ibm/icu/text/TimeZoneNames$MatchInfo;->matchLength()I

    move-result p1

    add-int/2addr v0, p1

    invoke-virtual {p3, v0}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1169
    invoke-virtual {v2}, Lcom/ibm/icu/text/TimeZoneNames$MatchInfo;->tzID()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2}, Lcom/ibm/icu/text/TimeZoneNames$MatchInfo;->mzID()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/TimeZoneFormat;->getTimeZoneID(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ibm/icu/util/TimeZone;->getTimeZone(Ljava/lang/String;)Lcom/ibm/icu/util/TimeZone;

    move-result-object p1

    return-object p1

    :cond_14
    if-lez v1, :cond_15

    add-int/2addr v0, v1

    .line 1203
    invoke-virtual {p3, v0}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1204
    invoke-direct {p0, v4}, Lcom/ibm/icu/text/TimeZoneFormat;->getTimeZoneForOffset(I)Lcom/ibm/icu/util/TimeZone;

    move-result-object p1

    return-object p1

    :cond_15
    if-eqz p4, :cond_21

    .line 1214
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    sub-int/2addr p1, v0

    .line 1217
    iget-object p4, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_tznames:Lcom/ibm/icu/text/TimeZoneNames;

    sget-object v1, Lcom/ibm/icu/text/TimeZoneFormat;->ALL_SPECIFIC_NAME_TYPES:Ljava/util/EnumSet;

    invoke-virtual {p4, p2, v0, v1}, Lcom/ibm/icu/text/TimeZoneNames;->find(Ljava/lang/String;ILjava/util/EnumSet;)Ljava/util/Collection;

    move-result-object p4

    if-eqz p4, :cond_1a

    .line 1221
    invoke-interface {p4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p4

    move-object v1, v3

    :cond_16
    :goto_6
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_18

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ibm/icu/text/TimeZoneNames$MatchInfo;

    if-eqz v1, :cond_17

    .line 1222
    invoke-virtual {v2}, Lcom/ibm/icu/text/TimeZoneNames$MatchInfo;->matchLength()I

    move-result v5

    if-le v5, v4, :cond_16

    .line 1224
    :cond_17
    invoke-virtual {v2}, Lcom/ibm/icu/text/TimeZoneNames$MatchInfo;->matchLength()I

    move-result v1

    move v4, v1

    move-object v1, v2

    goto :goto_6

    :cond_18
    if-eqz v1, :cond_1b

    .line 1227
    invoke-virtual {v1}, Lcom/ibm/icu/text/TimeZoneNames$MatchInfo;->matchLength()I

    move-result p4

    if-ne p4, p1, :cond_1b

    if-eqz p5, :cond_19

    .line 1230
    invoke-virtual {v1}, Lcom/ibm/icu/text/TimeZoneNames$MatchInfo;->nameType()Lcom/ibm/icu/text/TimeZoneNames$NameType;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/TimeZoneFormat;->getTimeType(Lcom/ibm/icu/text/TimeZoneNames$NameType;)Lcom/ibm/icu/text/TimeZoneFormat$TimeType;

    move-result-object p1

    iput-object p1, p5, Lcom/ibm/icu/util/Output;->value:Ljava/lang/Object;

    .line 1232
    :cond_19
    invoke-virtual {v1}, Lcom/ibm/icu/text/TimeZoneNames$MatchInfo;->matchLength()I

    move-result p1

    add-int/2addr v0, p1

    invoke-virtual {p3, v0}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1233
    invoke-virtual {v1}, Lcom/ibm/icu/text/TimeZoneNames$MatchInfo;->tzID()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1}, Lcom/ibm/icu/text/TimeZoneNames$MatchInfo;->mzID()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/TimeZoneFormat;->getTimeZoneID(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ibm/icu/util/TimeZone;->getTimeZone(Ljava/lang/String;)Lcom/ibm/icu/util/TimeZone;

    move-result-object p1

    return-object p1

    :cond_1a
    move-object v1, v3

    .line 1238
    :cond_1b
    invoke-direct {p0}, Lcom/ibm/icu/text/TimeZoneFormat;->getTimeZoneGenericNames()Lcom/ibm/icu/impl/TimeZoneGenericNames;

    move-result-object p1

    sget-object p4, Lcom/ibm/icu/text/TimeZoneFormat;->ALL_GENERIC_NAME_TYPES:Ljava/util/EnumSet;

    invoke-virtual {p1, p2, v0, p4}, Lcom/ibm/icu/impl/TimeZoneGenericNames;->findBestMatch(Ljava/lang/String;ILjava/util/EnumSet;)Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericMatchInfo;

    move-result-object p1

    if-nez v1, :cond_1c

    if-eqz p1, :cond_21

    :cond_1c
    if-eqz p1, :cond_1f

    if-eqz v1, :cond_1d

    .line 1241
    invoke-virtual {v1}, Lcom/ibm/icu/text/TimeZoneNames$MatchInfo;->matchLength()I

    move-result p2

    invoke-virtual {p1}, Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericMatchInfo;->matchLength()I

    move-result p4

    if-le p2, p4, :cond_1d

    goto :goto_7

    :cond_1d
    if-eqz p1, :cond_21

    if-eqz p5, :cond_1e

    .line 1252
    invoke-virtual {p1}, Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericMatchInfo;->timeType()Lcom/ibm/icu/text/TimeZoneFormat$TimeType;

    move-result-object p2

    iput-object p2, p5, Lcom/ibm/icu/util/Output;->value:Ljava/lang/Object;

    .line 1254
    :cond_1e
    invoke-virtual {p1}, Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericMatchInfo;->matchLength()I

    move-result p2

    add-int/2addr v0, p2

    invoke-virtual {p3, v0}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1255
    invoke-virtual {p1}, Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericMatchInfo;->tzID()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ibm/icu/util/TimeZone;->getTimeZone(Ljava/lang/String;)Lcom/ibm/icu/util/TimeZone;

    move-result-object p1

    return-object p1

    :cond_1f
    :goto_7
    if-eqz p5, :cond_20

    .line 1245
    invoke-virtual {v1}, Lcom/ibm/icu/text/TimeZoneNames$MatchInfo;->nameType()Lcom/ibm/icu/text/TimeZoneNames$NameType;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/TimeZoneFormat;->getTimeType(Lcom/ibm/icu/text/TimeZoneNames$NameType;)Lcom/ibm/icu/text/TimeZoneFormat$TimeType;

    move-result-object p1

    iput-object p1, p5, Lcom/ibm/icu/util/Output;->value:Ljava/lang/Object;

    .line 1247
    :cond_20
    invoke-virtual {v1}, Lcom/ibm/icu/text/TimeZoneNames$MatchInfo;->matchLength()I

    move-result p1

    add-int/2addr v0, p1

    invoke-virtual {p3, v0}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1248
    invoke-virtual {v1}, Lcom/ibm/icu/text/TimeZoneNames$MatchInfo;->tzID()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1}, Lcom/ibm/icu/text/TimeZoneNames$MatchInfo;->mzID()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/TimeZoneFormat;->getTimeZoneID(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ibm/icu/util/TimeZone;->getTimeZone(Ljava/lang/String;)Lcom/ibm/icu/util/TimeZone;

    move-result-object p1

    return-object p1

    .line 1260
    :cond_21
    invoke-virtual {p3, v0}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    return-object v3
.end method

.method private parseAbuttingOffsetFields(Ljava/lang/String;I[I)I
    .locals 10

    const/4 v0, 0x6

    new-array v1, v0, [I

    new-array v2, v0, [I

    const/4 v3, 0x1

    new-array v4, v3, [I

    const/4 v5, 0x0

    aput v5, v4, v5

    move v7, p2

    const/4 v6, 0x0

    const/4 v8, 0x0

    :goto_0
    if-ge v6, v0, :cond_1

    .line 1888
    invoke-direct {p0, p1, v7, v4}, Lcom/ibm/icu/text/TimeZoneFormat;->parseSingleDigit(Ljava/lang/String;I[I)I

    move-result v9

    aput v9, v1, v6

    .line 1889
    aget v9, v1, v6

    if-gez v9, :cond_0

    goto :goto_1

    .line 1892
    :cond_0
    aget v9, v4, v5

    add-int/2addr v7, v9

    sub-int v9, v7, p2

    .line 1893
    aput v9, v2, v6

    add-int/lit8 v8, v8, 0x1

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    if-nez v8, :cond_2

    .line 1898
    aput v5, p3, v5

    return v5

    :cond_2
    :goto_2
    if-lez v8, :cond_4

    const/4 p1, 0x4

    const/4 p2, 0x3

    const/4 v0, 0x2

    packed-switch v8, :pswitch_data_0

    const/4 p1, 0x0

    const/4 v0, 0x0

    const/4 v4, 0x0

    goto :goto_5

    .line 1930
    :pswitch_0
    aget v4, v1, v5

    mul-int/lit8 v4, v4, 0xa

    aget v6, v1, v3

    add-int/2addr v4, v6

    .line 1931
    aget v0, v1, v0

    mul-int/lit8 v0, v0, 0xa

    aget p2, v1, p2

    add-int/2addr v0, p2

    .line 1932
    aget p1, v1, p1

    mul-int/lit8 p1, p1, 0xa

    const/4 p2, 0x5

    aget p2, v1, p2

    add-int/2addr p1, p2

    goto :goto_5

    .line 1925
    :pswitch_1
    aget v4, v1, v5

    .line 1926
    aget v6, v1, v3

    mul-int/lit8 v6, v6, 0xa

    aget v0, v1, v0

    add-int/2addr v0, v6

    .line 1927
    aget p2, v1, p2

    mul-int/lit8 p2, p2, 0xa

    aget p1, v1, p1

    add-int/2addr p1, p2

    goto :goto_5

    .line 1921
    :pswitch_2
    aget p1, v1, v5

    mul-int/lit8 p1, p1, 0xa

    aget v4, v1, v3

    add-int/2addr v4, p1

    .line 1922
    aget p1, v1, v0

    mul-int/lit8 p1, p1, 0xa

    aget p2, v1, p2

    goto :goto_3

    .line 1917
    :pswitch_3
    aget v4, v1, v5

    .line 1918
    aget p1, v1, v3

    mul-int/lit8 p1, p1, 0xa

    aget p2, v1, v0

    :goto_3
    add-int v0, p1, p2

    const/4 p1, 0x0

    goto :goto_5

    .line 1914
    :pswitch_4
    aget p1, v1, v5

    mul-int/lit8 p1, p1, 0xa

    aget p2, v1, v3

    add-int v4, p1, p2

    goto :goto_4

    .line 1911
    :pswitch_5
    aget v4, v1, v5

    :goto_4
    const/4 p1, 0x0

    const/4 v0, 0x0

    :goto_5
    const/16 p2, 0x17

    if-gt v4, p2, :cond_3

    const/16 p2, 0x3b

    if-gt v0, p2, :cond_3

    if-gt p1, p2, :cond_3

    const p2, 0x36ee80

    mul-int v4, v4, p2

    const p2, 0xea60

    mul-int v0, v0, p2

    add-int/2addr v4, v0

    mul-int/lit16 p1, p1, 0x3e8

    add-int/2addr v4, p1

    sub-int/2addr v8, v3

    .line 1938
    aget p1, v2, v8

    aput p1, p3, v5

    move v5, v4

    goto :goto_6

    :cond_3
    add-int/lit8 v8, v8, -0x1

    goto :goto_2

    :cond_4
    :goto_6
    return v5

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private parseDefaultGMT(Ljava/lang/String;I[I)I
    .locals 11

    .line 1782
    sget-object v0, Lcom/ibm/icu/text/TimeZoneFormat;->ALT_GMT_STRINGS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v7, v0, v3

    .line 1783
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v10

    const/4 v5, 0x1

    const/4 v8, 0x0

    move-object v4, p1

    move v6, p2

    move v9, v10

    .line 1784
    invoke-virtual/range {v4 .. v9}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v10, 0x0

    :goto_1
    if-nez v10, :cond_2

    goto :goto_5

    :cond_2
    add-int/2addr v10, p2

    add-int/lit8 v0, v10, 0x1

    .line 1795
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lt v0, v1, :cond_3

    goto :goto_5

    .line 1801
    :cond_3
    invoke-virtual {p1, v10}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x2b

    const/4 v4, 0x1

    if-ne v1, v3, :cond_4

    const/4 v1, 0x1

    goto :goto_2

    :cond_4
    const/16 v3, 0x2d

    if-ne v1, v3, :cond_7

    const/4 v1, -0x1

    :goto_2
    new-array v3, v4, [I

    aput v2, v3, v2

    const/16 v5, 0x3a

    .line 1814
    invoke-direct {p0, p1, v0, v5, v3}, Lcom/ibm/icu/text/TimeZoneFormat;->parseDefaultOffsetFields(Ljava/lang/String;IC[I)I

    move-result v5

    .line 1815
    aget v6, v3, v2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v7

    sub-int/2addr v7, v0

    if-ne v6, v7, :cond_5

    mul-int v5, v5, v1

    .line 1818
    aget p1, v3, v2

    :goto_3
    add-int/2addr v0, p1

    goto :goto_4

    :cond_5
    new-array v4, v4, [I

    aput v2, v4, v2

    .line 1822
    invoke-direct {p0, p1, v0, v4}, Lcom/ibm/icu/text/TimeZoneFormat;->parseAbuttingOffsetFields(Ljava/lang/String;I[I)I

    move-result p1

    .line 1824
    aget v6, v3, v2

    aget v7, v4, v2

    if-le v6, v7, :cond_6

    mul-int v5, v5, v1

    .line 1826
    aget p1, v3, v2

    goto :goto_3

    :cond_6
    mul-int v5, p1, v1

    .line 1829
    aget p1, v4, v2

    goto :goto_3

    :goto_4
    sub-int/2addr v0, p2

    goto :goto_6

    :cond_7
    :goto_5
    const/4 v0, 0x0

    const/4 v5, 0x0

    .line 1835
    :goto_6
    aput v0, p3, v2

    return v5
.end method

.method private parseDefaultOffsetFields(Ljava/lang/String;IC[I)I
    .locals 18

    move-object/from16 v8, p1

    move/from16 v9, p2

    move/from16 v10, p3

    .line 1840
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v11

    const/4 v12, 0x1

    new-array v13, v12, [I

    const/4 v14, 0x0

    aput v14, v13, v14

    const/4 v3, 0x1

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/16 v6, 0x17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-object v7, v13

    .line 1846
    invoke-direct/range {v0 .. v7}, Lcom/ibm/icu/text/TimeZoneFormat;->parseOffsetDigits(Ljava/lang/String;IIIII[I)I

    move-result v15

    .line 1847
    aget v0, v13, v14

    if-nez v0, :cond_0

    move v7, v9

    goto :goto_1

    .line 1850
    :cond_0
    aget v0, v13, v14

    add-int v7, v9, v0

    add-int/lit8 v2, v7, 0x1

    if-ge v2, v11, :cond_4

    .line 1852
    invoke-virtual {v8, v7}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v10, :cond_4

    const/4 v3, 0x2

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/16 v6, 0x3b

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v16, v7

    move-object v7, v13

    .line 1853
    invoke-direct/range {v0 .. v7}, Lcom/ibm/icu/text/TimeZoneFormat;->parseOffsetDigits(Ljava/lang/String;IIIII[I)I

    move-result v17

    .line 1854
    aget v0, v13, v14

    if-nez v0, :cond_1

    move/from16 v7, v16

    goto :goto_0

    .line 1857
    :cond_1
    aget v0, v13, v14

    add-int/2addr v0, v12

    add-int v7, v16, v0

    add-int/lit8 v2, v7, 0x1

    if-ge v2, v11, :cond_3

    .line 1859
    invoke-virtual {v8, v7}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v10, :cond_3

    const/4 v3, 0x2

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/16 v6, 0x3b

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v8, v7

    move-object v7, v13

    .line 1860
    invoke-direct/range {v0 .. v7}, Lcom/ibm/icu/text/TimeZoneFormat;->parseOffsetDigits(Ljava/lang/String;IIIII[I)I

    move-result v0

    .line 1861
    aget v1, v13, v14

    if-nez v1, :cond_2

    move v7, v8

    goto :goto_2

    .line 1864
    :cond_2
    aget v1, v13, v14

    add-int/2addr v1, v12

    add-int v7, v8, v1

    goto :goto_2

    :cond_3
    move v8, v7

    move v7, v8

    :goto_0
    const/4 v0, 0x0

    goto :goto_2

    :cond_4
    move/from16 v16, v7

    move/from16 v7, v16

    :goto_1
    const/4 v0, 0x0

    const/16 v17, 0x0

    :goto_2
    if-ne v7, v9, :cond_5

    .line 1870
    aput v14, p4, v14

    return v14

    :cond_5
    sub-int/2addr v7, v9

    .line 1874
    aput v7, p4, v14

    const v1, 0x36ee80

    mul-int v15, v15, v1

    const v1, 0xea60

    mul-int v17, v17, v1

    add-int v15, v15, v17

    mul-int/lit16 v0, v0, 0x3e8

    add-int/2addr v15, v0

    return v15
.end method

.method private parseGMTOffset(Ljava/lang/String;IZ[I)I
    .locals 28

    move-object/from16 v8, p0

    move/from16 v9, p2

    move-object/from16 v10, p4

    const/4 v11, 0x1

    new-array v12, v11, [I

    const/4 v13, 0x0

    .line 1705
    aput v13, v10, v13

    .line 1708
    sget-object v14, Lcom/ibm/icu/text/TimeZoneFormat;->PARSE_GMT_OFFSET_TYPES:[Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;

    array-length v15, v14

    const/4 v0, 0x0

    const/4 v7, 0x0

    :goto_0
    if-ge v7, v15, :cond_b

    aget-object v16, v14, v7

    .line 1711
    iget-object v1, v8, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtOffsetPatternItems:[[Ljava/lang/Object;

    invoke-virtual/range {v16 .. v16}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->ordinal()I

    move-result v2

    aget-object v6, v1, v2

    move/from16 v17, v0

    move/from16 v24, v9

    const/4 v5, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    .line 1713
    :goto_1
    array-length v0, v6

    if-ge v5, v0, :cond_8

    .line 1714
    aget-object v0, v6, v5

    instance-of v0, v0, Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 1715
    aget-object v0, v6, v5

    move-object/from16 v21, v0

    check-cast v21, Ljava/lang/String;

    .line 1716
    invoke-virtual/range {v21 .. v21}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v19, 0x1

    const/16 v22, 0x0

    move-object/from16 v18, p1

    move/from16 v20, v24

    move/from16 v23, v0

    .line 1717
    invoke-virtual/range {v18 .. v23}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v1

    if-nez v1, :cond_0

    move/from16 v19, v7

    :goto_2
    move/from16 v0, v17

    const/4 v1, 0x1

    goto/16 :goto_6

    :cond_0
    add-int v24, v24, v0

    move/from16 v20, v5

    move-object/from16 v18, v6

    move/from16 v19, v7

    goto/16 :goto_5

    .line 1724
    :cond_1
    aget-object v0, v6, v5

    check-cast v0, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetField;

    .line 1725
    invoke-virtual {v0}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetField;->getType()C

    move-result v0

    const/16 v1, 0x48

    if-ne v0, v1, :cond_4

    const/4 v3, 0x1

    if-eqz p3, :cond_2

    const/4 v4, 0x1

    goto :goto_3

    :cond_2
    const/4 v0, 0x2

    const/4 v4, 0x2

    :goto_3
    if-nez p3, :cond_3

    if-nez v17, :cond_3

    add-int/lit8 v0, v5, 0x1

    .line 1730
    array-length v1, v6

    if-ge v0, v1, :cond_3

    aget-object v0, v6, v5

    instance-of v0, v0, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetField;

    if-eqz v0, :cond_3

    const/16 v17, 0x1

    :cond_3
    const/16 v18, 0x0

    const/16 v19, 0x17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v24

    move/from16 v20, v5

    move/from16 v5, v18

    move-object/from16 v18, v6

    move/from16 v6, v19

    move/from16 v19, v7

    move-object v7, v12

    .line 1734
    invoke-direct/range {v0 .. v7}, Lcom/ibm/icu/text/TimeZoneFormat;->parseOffsetDigits(Ljava/lang/String;IIIII[I)I

    move-result v0

    move/from16 v25, v0

    goto :goto_4

    :cond_4
    move/from16 v20, v5

    move-object/from16 v18, v6

    move/from16 v19, v7

    const/16 v1, 0x6d

    if-ne v0, v1, :cond_5

    const/4 v3, 0x2

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/16 v6, 0x3b

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v24

    move-object v7, v12

    .line 1736
    invoke-direct/range {v0 .. v7}, Lcom/ibm/icu/text/TimeZoneFormat;->parseOffsetDigits(Ljava/lang/String;IIIII[I)I

    move-result v0

    move/from16 v26, v0

    goto :goto_4

    :cond_5
    const/16 v1, 0x73

    if-ne v0, v1, :cond_6

    const/4 v3, 0x2

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/16 v6, 0x3b

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v24

    move-object v7, v12

    .line 1738
    invoke-direct/range {v0 .. v7}, Lcom/ibm/icu/text/TimeZoneFormat;->parseOffsetDigits(Ljava/lang/String;IIIII[I)I

    move-result v0

    move/from16 v27, v0

    .line 1741
    :cond_6
    :goto_4
    aget v0, v12, v13

    if-nez v0, :cond_7

    goto/16 :goto_2

    .line 1745
    :cond_7
    aget v0, v12, v13

    add-int v24, v24, v0

    :goto_5
    add-int/lit8 v5, v20, 0x1

    move-object/from16 v6, v18

    move/from16 v7, v19

    goto/16 :goto_1

    :cond_8
    move/from16 v19, v7

    move/from16 v0, v17

    const/4 v1, 0x0

    :goto_6
    if-nez v1, :cond_a

    .line 1749
    invoke-static/range {v16 .. v16}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->access$300(Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;)Z

    move-result v1

    if-eqz v1, :cond_9

    const/4 v1, 0x1

    goto :goto_7

    :cond_9
    const/4 v1, -0x1

    :goto_7
    mul-int/lit8 v25, v25, 0x3c

    add-int v25, v25, v26

    mul-int/lit8 v25, v25, 0x3c

    add-int v2, v25, v27

    mul-int/lit16 v2, v2, 0x3e8

    mul-int v2, v2, v1

    .line 1750
    aput v2, v10, v13

    sub-int v13, v24, v9

    goto :goto_8

    :cond_a
    add-int/lit8 v7, v19, 0x1

    goto/16 :goto_0

    :cond_b
    :goto_8
    if-nez v13, :cond_c

    if-eqz v0, :cond_c

    if-nez p3, :cond_c

    move-object/from16 v0, p1

    .line 1769
    invoke-direct {v8, v0, v9, v11, v10}, Lcom/ibm/icu/text/TimeZoneFormat;->parseGMTOffset(Ljava/lang/String;IZ[I)I

    move-result v0

    return v0

    :cond_c
    return v13
.end method

.method private parseOffsetDigits(Ljava/lang/String;IIIII[I)I
    .locals 7

    const/4 v0, 0x0

    .line 1963
    aput v0, p7, v0

    const/4 v1, 0x1

    new-array v1, v1, [I

    aput v0, v1, v0

    move v2, p2

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 1969
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v2, v5, :cond_2

    if-ge v3, p4, :cond_2

    .line 1970
    invoke-direct {p0, p1, v2, v1}, Lcom/ibm/icu/text/TimeZoneFormat;->parseSingleDigit(Ljava/lang/String;I[I)I

    move-result v5

    if-gez v5, :cond_0

    goto :goto_1

    :cond_0
    mul-int/lit8 v6, v4, 0xa

    add-int/2addr v6, v5

    if-le v6, p6, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    .line 1980
    aget v4, v1, v0

    add-int/2addr v2, v4

    move v4, v6

    goto :goto_0

    :cond_2
    :goto_1
    if-lt v3, p3, :cond_4

    if-ge v4, p5, :cond_3

    goto :goto_2

    :cond_3
    sub-int/2addr v2, p2

    .line 1988
    aput v2, p7, v0

    goto :goto_3

    :cond_4
    :goto_2
    const/4 v4, -0x1

    :goto_3
    return v4
.end method

.method private parseOffsetLocalizedGMT(Ljava/lang/String;Ljava/text/ParsePosition;[Z)I
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    .line 1616
    invoke-virtual/range {p2 .. p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v10

    const/4 v11, 0x0

    if-eqz v9, :cond_0

    .line 1621
    array-length v1, v9

    if-lez v1, :cond_0

    .line 1622
    aput-boolean v11, v9, v11

    .line 1627
    :cond_0
    iget-object v1, v0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtPatternTokens:[Ljava/lang/String;

    aget-object v1, v1, v11

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v12

    const/4 v13, 0x1

    if-lez v12, :cond_1

    const/4 v2, 0x1

    .line 1628
    iget-object v1, v0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtPatternTokens:[Ljava/lang/String;

    aget-object v4, v1, v11

    const/4 v5, 0x0

    move-object/from16 v1, p1

    move v3, v10

    move v6, v12

    invoke-virtual/range {v1 .. v6}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v1

    if-nez v1, :cond_1

    move v12, v10

    goto :goto_0

    :cond_1
    add-int/2addr v12, v10

    new-array v1, v13, [I

    .line 1636
    invoke-direct {v0, v7, v12, v11, v1}, Lcom/ibm/icu/text/TimeZoneFormat;->parseGMTOffset(Ljava/lang/String;IZ[I)I

    move-result v2

    if-nez v2, :cond_2

    :goto_0
    const/4 v1, 0x0

    const/4 v14, 0x0

    goto :goto_1

    .line 1641
    :cond_2
    aget v14, v1, v11

    add-int/2addr v12, v2

    .line 1645
    iget-object v1, v0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtPatternTokens:[Ljava/lang/String;

    aget-object v1, v1, v13

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v15

    if-lez v15, :cond_3

    const/4 v2, 0x1

    .line 1646
    iget-object v1, v0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtPatternTokens:[Ljava/lang/String;

    aget-object v4, v1, v13

    const/4 v5, 0x0

    move-object/from16 v1, p1

    move v3, v12

    move v6, v15

    invoke-virtual/range {v1 .. v6}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v1

    if-nez v1, :cond_3

    const/4 v1, 0x0

    goto :goto_1

    :cond_3
    add-int/2addr v12, v15

    const/4 v1, 0x1

    :goto_1
    if-eqz v1, :cond_4

    .line 1656
    invoke-virtual {v8, v12}, Ljava/text/ParsePosition;->setIndex(I)V

    return v14

    :cond_4
    new-array v1, v13, [I

    aput v11, v1, v11

    .line 1662
    invoke-direct {v0, v7, v10, v1}, Lcom/ibm/icu/text/TimeZoneFormat;->parseDefaultGMT(Ljava/lang/String;I[I)I

    move-result v2

    .line 1663
    aget v3, v1, v11

    if-lez v3, :cond_5

    .line 1664
    aget v1, v1, v11

    add-int/2addr v10, v1

    invoke-virtual {v8, v10}, Ljava/text/ParsePosition;->setIndex(I)V

    return v2

    :cond_5
    const/4 v2, 0x1

    .line 1669
    iget-object v4, v0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtZeroFormat:Ljava/lang/String;

    const/4 v5, 0x0

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    move-object/from16 v1, p1

    move v3, v10

    invoke-virtual/range {v1 .. v6}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 1670
    iget-object v1, v0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtZeroFormat:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v10, v1

    invoke-virtual {v8, v10}, Ljava/text/ParsePosition;->setIndex(I)V

    if-eqz v9, :cond_6

    .line 1671
    array-length v1, v9

    if-lez v1, :cond_6

    .line 1672
    aput-boolean v13, v9, v11

    :cond_6
    return v11

    .line 1678
    :cond_7
    sget-object v12, Lcom/ibm/icu/text/TimeZoneFormat;->ALT_GMT_STRINGS:[Ljava/lang/String;

    array-length v14, v12

    const/4 v15, 0x0

    :goto_2
    if-ge v15, v14, :cond_a

    aget-object v16, v12, v15

    const/4 v2, 0x1

    const/4 v5, 0x0

    .line 1679
    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->length()I

    move-result v6

    move-object/from16 v1, p1

    move v3, v10

    move-object/from16 v4, v16

    invoke-virtual/range {v1 .. v6}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 1680
    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v10, v1

    invoke-virtual {v8, v10}, Ljava/text/ParsePosition;->setIndex(I)V

    if-eqz v9, :cond_8

    .line 1681
    array-length v1, v9

    if-lez v1, :cond_8

    .line 1682
    aput-boolean v13, v9, v11

    :cond_8
    return v11

    :cond_9
    add-int/lit8 v15, v15, 0x1

    goto :goto_2

    .line 1689
    :cond_a
    invoke-virtual {v8, v10}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    return v11
.end method

.method private static parseOffsetPattern(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;
    .locals 12

    .line 1453
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1458
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1459
    new-instance v2, Ljava/util/BitSet;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/BitSet;-><init>(I)V

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    .line 1461
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v10

    if-ge v5, v10, :cond_a

    .line 1462
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v10

    const/16 v11, 0x27

    if-ne v10, v11, :cond_3

    if-eqz v7, :cond_0

    .line 1465
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v7, 0x0

    goto :goto_1

    :cond_0
    if-eqz v8, :cond_2

    .line 1470
    invoke-static {v8, v9}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetField;->isValid(CI)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 1471
    new-instance v7, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetField;

    invoke-direct {v7, v8, v9}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetField;-><init>(CI)V

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v7, 0x1

    const/4 v8, 0x0

    goto :goto_1

    :cond_1
    const/4 v5, 0x1

    goto :goto_6

    :cond_2
    const/4 v7, 0x1

    :goto_1
    xor-int/lit8 v6, v6, 0x1

    goto :goto_5

    :cond_3
    if-eqz v6, :cond_4

    .line 1483
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_2
    const/4 v7, 0x0

    goto :goto_5

    .line 1485
    :cond_4
    invoke-virtual {p1, v10}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    if-ltz v7, :cond_8

    if-ne v10, v8, :cond_5

    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    :cond_5
    if-nez v8, :cond_6

    .line 1492
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    if-lez v8, :cond_7

    .line 1493
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1494
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->setLength(I)V

    goto :goto_3

    .line 1497
    :cond_6
    invoke-static {v8, v9}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetField;->isValid(CI)Z

    move-result v11

    if-eqz v11, :cond_1

    .line 1498
    new-instance v11, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetField;

    invoke-direct {v11, v8, v9}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetField;-><init>(CI)V

    invoke-interface {v1, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7
    :goto_3
    move v8, v10

    const/4 v9, 0x1

    .line 1507
    :goto_4
    invoke-virtual {v2, v7}, Ljava/util/BitSet;->set(I)V

    goto :goto_2

    :cond_8
    if-eqz v8, :cond_9

    .line 1511
    invoke-static {v8, v9}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetField;->isValid(CI)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 1512
    new-instance v7, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetField;

    invoke-direct {v7, v8, v9}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetField;-><init>(CI)V

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v8, 0x0

    .line 1519
    :cond_9
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    :goto_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_a
    const/4 v5, 0x0

    :goto_6
    if-nez v5, :cond_c

    if-nez v8, :cond_b

    .line 1527
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_c

    .line 1528
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1529
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->setLength(I)V

    goto :goto_7

    .line 1532
    :cond_b
    invoke-static {v8, v9}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetField;->isValid(CI)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1533
    new-instance v0, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetField;

    invoke-direct {v0, v8, v9}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetField;-><init>(CI)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_c
    :goto_7
    move v3, v5

    :cond_d
    if-nez v3, :cond_e

    .line 1540
    invoke-virtual {v2}, Ljava/util/BitSet;->cardinality()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-ne v0, p1, :cond_e

    .line 1544
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p0

    new-array p0, p0, [Ljava/lang/Object;

    invoke-interface {v1, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 1541
    :cond_e
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Bad localized GMT offset pattern: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    goto :goto_9

    :goto_8
    throw p1

    :goto_9
    goto :goto_8
.end method

.method private parseSingleDigit(Ljava/lang/String;I[I)I
    .locals 4

    const/4 v0, 0x0

    .line 1997
    aput v0, p3, v0

    .line 1998
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, -0x1

    if-ge p2, v1, :cond_3

    .line 1999
    invoke-static {p1, p2}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result p1

    const/4 p2, 0x0

    .line 2002
    :goto_0
    iget-object v1, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtOffsetDigits:[Ljava/lang/String;

    array-length v3, v1

    if-ge p2, v3, :cond_1

    .line 2003
    aget-object v1, v1, p2

    invoke-virtual {v1, v0}, Ljava/lang/String;->codePointAt(I)I

    move-result v1

    if-ne p1, v1, :cond_0

    move v2, p2

    goto :goto_1

    :cond_0
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    if-gez v2, :cond_2

    .line 2010
    invoke-static {p1}, Lcom/ibm/icu/lang/UCharacter;->digit(I)I

    move-result p2

    move v2, p2

    :cond_2
    if-ltz v2, :cond_3

    .line 2014
    invoke-static {p1}, Ljava/lang/Character;->charCount(I)I

    move-result p1

    aput p1, p3, v0

    :cond_3
    return v2
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassNotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 2049
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 2051
    iget-object p1, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtPattern:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/TimeZoneFormat;->initGMTPattern(Ljava/lang/String;)V

    .line 2052
    iget-object p1, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtOffsetPatterns:[Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/TimeZoneFormat;->initGMTOffsetPatterns([Ljava/lang/String;)V

    return-void
.end method

.method private static toCodePoints(Ljava/lang/String;)[Ljava/lang/String;
    .locals 5

    .line 2029
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->codePointCount(II)I

    move-result v0

    .line 2030
    new-array v2, v0, [Ljava/lang/String;

    const/4 v3, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 2033
    invoke-virtual {p0, v3}, Ljava/lang/String;->codePointAt(I)I

    move-result v4

    .line 2034
    invoke-static {v4}, Ljava/lang/Character;->charCount(I)I

    move-result v4

    add-int/2addr v4, v3

    .line 2035
    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    move v3, v4

    goto :goto_0

    :cond_0
    return-object v2
.end method

.method private static unquote(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    const/16 v0, 0x27

    .line 1358
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_0

    return-object p0

    .line 1363
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 1364
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v3, v5, :cond_3

    .line 1365
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-ne v5, v0, :cond_2

    if-eqz v4, :cond_1

    .line 1368
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_1
    const/4 v4, 0x1

    goto :goto_2

    .line 1376
    :cond_2
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_1
    const/4 v4, 0x0

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1379
    :cond_3
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public cloneAsThawed()Lcom/ibm/icu/text/TimeZoneFormat;
    .locals 2

    .line 2096
    invoke-super {p0}, Lcom/ibm/icu/text/UFormat;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/text/TimeZoneFormat;

    const/4 v1, 0x0

    .line 2097
    iput-boolean v1, v0, Lcom/ibm/icu/text/TimeZoneFormat;->_frozen:Z

    return-object v0
.end method

.method public bridge synthetic cloneAsThawed()Ljava/lang/Object;
    .locals 1

    .line 56
    invoke-virtual {p0}, Lcom/ibm/icu/text/TimeZoneFormat;->cloneAsThawed()Lcom/ibm/icu/text/TimeZoneFormat;

    move-result-object v0

    return-object v0
.end method

.method public final format(Lcom/ibm/icu/text/TimeZoneFormat$Style;Lcom/ibm/icu/util/TimeZone;J)Ljava/lang/String;
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    .line 740
    invoke-virtual/range {v0 .. v5}, Lcom/ibm/icu/text/TimeZoneFormat;->format(Lcom/ibm/icu/text/TimeZoneFormat$Style;Lcom/ibm/icu/util/TimeZone;JLcom/ibm/icu/util/Output;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public format(Lcom/ibm/icu/text/TimeZoneFormat$Style;Lcom/ibm/icu/util/TimeZone;JLcom/ibm/icu/util/Output;)Ljava/lang/String;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ibm/icu/text/TimeZoneFormat$Style;",
            "Lcom/ibm/icu/util/TimeZone;",
            "J",
            "Lcom/ibm/icu/util/Output<",
            "Lcom/ibm/icu/text/TimeZoneFormat$TimeType;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    if-eqz p5, :cond_0

    .line 765
    sget-object v0, Lcom/ibm/icu/text/TimeZoneFormat$TimeType;->UNKNOWN:Lcom/ibm/icu/text/TimeZoneFormat$TimeType;

    iput-object v0, p5, Lcom/ibm/icu/util/Output;->value:Ljava/lang/Object;

    .line 768
    :cond_0
    sget-object v0, Lcom/ibm/icu/text/TimeZoneFormat$1;->$SwitchMap$com$ibm$icu$text$TimeZoneFormat$Style:[I

    invoke-virtual {p1}, Lcom/ibm/icu/text/TimeZoneFormat$Style;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    const/4 v0, 0x0

    goto :goto_0

    .line 785
    :pswitch_0
    sget-object v3, Lcom/ibm/icu/text/TimeZoneNames$NameType;->SHORT_STANDARD_COMMONLY_USED:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    sget-object v4, Lcom/ibm/icu/text/TimeZoneNames$NameType;->SHORT_DAYLIGHT_COMMONLY_USED:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    move-object v1, p0

    move-object v2, p2

    move-wide v5, p3

    move-object v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/ibm/icu/text/TimeZoneFormat;->formatSpecific(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/text/TimeZoneNames$NameType;Lcom/ibm/icu/text/TimeZoneNames$NameType;JLcom/ibm/icu/util/Output;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 782
    :pswitch_1
    sget-object v3, Lcom/ibm/icu/text/TimeZoneNames$NameType;->SHORT_STANDARD:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    sget-object v4, Lcom/ibm/icu/text/TimeZoneNames$NameType;->SHORT_DAYLIGHT:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    move-object v1, p0

    move-object v2, p2

    move-wide v5, p3

    move-object v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/ibm/icu/text/TimeZoneFormat;->formatSpecific(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/text/TimeZoneNames$NameType;Lcom/ibm/icu/text/TimeZoneNames$NameType;JLcom/ibm/icu/util/Output;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 779
    :pswitch_2
    sget-object v3, Lcom/ibm/icu/text/TimeZoneNames$NameType;->LONG_STANDARD:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    sget-object v4, Lcom/ibm/icu/text/TimeZoneNames$NameType;->LONG_DAYLIGHT:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    move-object v1, p0

    move-object v2, p2

    move-wide v5, p3

    move-object v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/ibm/icu/text/TimeZoneFormat;->formatSpecific(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/text/TimeZoneNames$NameType;Lcom/ibm/icu/text/TimeZoneNames$NameType;JLcom/ibm/icu/util/Output;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 776
    :pswitch_3
    invoke-direct {p0}, Lcom/ibm/icu/text/TimeZoneFormat;->getTimeZoneGenericNames()Lcom/ibm/icu/impl/TimeZoneGenericNames;

    move-result-object v0

    sget-object v1, Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericNameType;->SHORT:Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericNameType;

    invoke-virtual {v0, p2, v1, p3, p4}, Lcom/ibm/icu/impl/TimeZoneGenericNames;->getDisplayName(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericNameType;J)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 773
    :pswitch_4
    invoke-direct {p0}, Lcom/ibm/icu/text/TimeZoneFormat;->getTimeZoneGenericNames()Lcom/ibm/icu/impl/TimeZoneGenericNames;

    move-result-object v0

    sget-object v1, Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericNameType;->LONG:Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericNameType;

    invoke-virtual {v0, p2, v1, p3, p4}, Lcom/ibm/icu/impl/TimeZoneGenericNames;->getDisplayName(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/impl/TimeZoneGenericNames$GenericNameType;J)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 770
    :pswitch_5
    invoke-direct {p0}, Lcom/ibm/icu/text/TimeZoneFormat;->getTimeZoneGenericNames()Lcom/ibm/icu/impl/TimeZoneGenericNames;

    move-result-object v0

    invoke-static {p2}, Lcom/ibm/icu/impl/ZoneMeta;->getCanonicalCLDRID(Lcom/ibm/icu/util/TimeZone;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ibm/icu/impl/TimeZoneGenericNames;->getGenericLocationName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    if-nez v0, :cond_4

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 794
    fill-array-data v0, :array_0

    const/4 v1, 0x0

    .line 795
    invoke-virtual {p2, p3, p4, v1, v0}, Lcom/ibm/icu/util/TimeZone;->getOffset(JZ[I)V

    .line 796
    sget-object p2, Lcom/ibm/icu/text/TimeZoneFormat$Style;->RFC822:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    const/4 p3, 0x1

    if-ne p1, p2, :cond_1

    .line 798
    aget p1, v0, v1

    aget p2, v0, p3

    add-int/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/TimeZoneFormat;->formatOffsetRFC822(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 801
    :cond_1
    aget p1, v0, v1

    aget p2, v0, p3

    add-int/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/TimeZoneFormat;->formatOffsetLocalizedGMT(I)Ljava/lang/String;

    move-result-object p1

    :goto_1
    if-eqz p5, :cond_3

    .line 805
    aget p2, v0, p3

    if-eqz p2, :cond_2

    sget-object p2, Lcom/ibm/icu/text/TimeZoneFormat$TimeType;->DAYLIGHT:Lcom/ibm/icu/text/TimeZoneFormat$TimeType;

    goto :goto_2

    :cond_2
    sget-object p2, Lcom/ibm/icu/text/TimeZoneFormat$TimeType;->STANDARD:Lcom/ibm/icu/text/TimeZoneFormat$TimeType;

    :goto_2
    iput-object p2, p5, Lcom/ibm/icu/util/Output;->value:Ljava/lang/Object;

    :cond_3
    move-object v0, p1

    :cond_4
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method public format(Ljava/lang/Object;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;
    .locals 3

    .line 1005
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 1007
    instance-of v2, p1, Lcom/ibm/icu/util/TimeZone;

    if-eqz v2, :cond_0

    .line 1008
    check-cast p1, Lcom/ibm/icu/util/TimeZone;

    goto :goto_0

    .line 1009
    :cond_0
    instance-of v0, p1, Lcom/ibm/icu/util/Calendar;

    if-eqz v0, :cond_3

    .line 1010
    check-cast p1, Lcom/ibm/icu/util/Calendar;

    invoke-virtual {p1}, Lcom/ibm/icu/util/Calendar;->getTimeZone()Lcom/ibm/icu/util/TimeZone;

    move-result-object v0

    .line 1011
    invoke-virtual {p1}, Lcom/ibm/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    move-object p1, v0

    move-wide v0, v1

    .line 1017
    :goto_0
    invoke-virtual {p1, v0, v1}, Lcom/ibm/icu/util/TimeZone;->getOffset(J)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/TimeZoneFormat;->formatOffsetLocalizedGMT(I)Ljava/lang/String;

    move-result-object p1

    .line 1018
    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1020
    invoke-virtual {p3}, Ljava/text/FieldPosition;->getFieldAttribute()Ljava/text/Format$Field;

    move-result-object v0

    sget-object v1, Lcom/ibm/icu/text/DateFormat$Field;->TIME_ZONE:Lcom/ibm/icu/text/DateFormat$Field;

    if-eq v0, v1, :cond_1

    invoke-virtual {p3}, Ljava/text/FieldPosition;->getField()I

    move-result v0

    const/16 v1, 0x11

    if-ne v0, v1, :cond_2

    :cond_1
    const/4 v0, 0x0

    .line 1022
    invoke-virtual {p3, v0}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    .line 1023
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p3, p1}, Ljava/text/FieldPosition;->setEndIndex(I)V

    :cond_2
    return-object p2

    .line 1013
    :cond_3
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Cannot format given Object ("

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ") as a time zone"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public formatOffsetLocalizedGMT(I)Ljava/lang/String;
    .locals 10

    if-nez p1, :cond_0

    .line 660
    iget-object p1, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtZeroFormat:Ljava/lang/String;

    return-object p1

    .line 663
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gez p1, :cond_1

    neg-int p1, p1

    const/4 v3, 0x0

    goto :goto_0

    :cond_1
    const/4 v3, 0x1

    :goto_0
    const v4, 0x36ee80

    .line 670
    div-int v5, p1, v4

    .line 671
    rem-int/2addr p1, v4

    const v4, 0xea60

    .line 672
    div-int v6, p1, v4

    .line 673
    rem-int/2addr p1, v4

    .line 674
    div-int/lit16 v4, p1, 0x3e8

    const/16 v7, 0x17

    if-gt v5, v7, :cond_b

    const/16 v7, 0x3b

    if-gt v6, v7, :cond_b

    if-gt v4, v7, :cond_b

    if-eqz v3, :cond_3

    .line 682
    iget-object p1, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtOffsetPatternItems:[[Ljava/lang/Object;

    if-nez v4, :cond_2

    sget-object v3, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->POSITIVE_HM:Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;

    invoke-virtual {v3}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->ordinal()I

    move-result v3

    aget-object p1, p1, v3

    goto :goto_1

    :cond_2
    sget-object v3, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->POSITIVE_HMS:Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;

    invoke-virtual {v3}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->ordinal()I

    move-result v3

    aget-object p1, p1, v3

    goto :goto_1

    .line 686
    :cond_3
    iget-object p1, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtOffsetPatternItems:[[Ljava/lang/Object;

    if-nez v4, :cond_4

    sget-object v3, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->NEGATIVE_HM:Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;

    invoke-virtual {v3}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->ordinal()I

    move-result v3

    aget-object p1, p1, v3

    goto :goto_1

    :cond_4
    sget-object v3, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->NEGATIVE_HMS:Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;

    invoke-virtual {v3}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->ordinal()I

    move-result v3

    aget-object p1, p1, v3

    .line 692
    :goto_1
    iget-object v3, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtPatternTokens:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 694
    array-length v3, p1

    :goto_2
    if-ge v1, v3, :cond_a

    aget-object v7, p1, v1

    .line 695
    instance-of v8, v7, Ljava/lang/String;

    if-eqz v8, :cond_5

    .line 697
    check-cast v7, Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 698
    :cond_5
    instance-of v8, v7, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetField;

    if-eqz v8, :cond_9

    .line 700
    check-cast v7, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetField;

    .line 701
    invoke-virtual {v7}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetField;->getType()C

    move-result v8

    const/16 v9, 0x48

    if-eq v8, v9, :cond_8

    const/16 v9, 0x6d

    if-eq v8, v9, :cond_7

    const/16 v9, 0x73

    if-eq v8, v9, :cond_6

    goto :goto_3

    .line 709
    :cond_6
    invoke-virtual {v7}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetField;->getWidth()I

    move-result v7

    invoke-direct {p0, v0, v4, v7}, Lcom/ibm/icu/text/TimeZoneFormat;->appendOffsetDigits(Ljava/lang/StringBuilder;II)V

    goto :goto_3

    .line 706
    :cond_7
    invoke-virtual {v7}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetField;->getWidth()I

    move-result v7

    invoke-direct {p0, v0, v6, v7}, Lcom/ibm/icu/text/TimeZoneFormat;->appendOffsetDigits(Ljava/lang/StringBuilder;II)V

    goto :goto_3

    .line 703
    :cond_8
    invoke-virtual {v7}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetField;->getWidth()I

    move-result v7

    invoke-direct {p0, v0, v5, v7}, Lcom/ibm/icu/text/TimeZoneFormat;->appendOffsetDigits(Ljava/lang/StringBuilder;II)V

    :cond_9
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 714
    :cond_a
    iget-object p1, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtPatternTokens:[Ljava/lang/String;

    aget-object p1, p1, v2

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 715
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 677
    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Offset out of range :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_5

    :goto_4
    throw v0

    :goto_5
    goto :goto_4
.end method

.method public final formatOffsetRFC822(I)Ljava/lang/String;
    .locals 4

    .line 606
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-gez p1, :cond_0

    const/16 v1, 0x2d

    neg-int p1, p1

    goto :goto_0

    :cond_0
    const/16 v1, 0x2b

    .line 612
    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const v1, 0x36ee80

    .line 614
    div-int v2, p1, v1

    .line 615
    rem-int/2addr p1, v1

    const v1, 0xea60

    .line 616
    div-int v3, p1, v1

    .line 617
    rem-int/2addr p1, v1

    const/16 v1, 0x3e8

    .line 618
    div-int/2addr p1, v1

    if-nez p1, :cond_1

    mul-int/lit8 v2, v2, 0x64

    add-int/2addr v2, v3

    .line 627
    rem-int/lit16 v2, v2, 0x2710

    goto :goto_1

    :cond_1
    mul-int/lit16 v2, v2, 0x2710

    mul-int/lit8 v3, v3, 0x64

    add-int/2addr v2, v3

    add-int/2addr v2, p1

    const p1, 0xf4240

    .line 631
    rem-int/2addr v2, p1

    const v1, 0x186a0

    :goto_1
    const/4 p1, 0x1

    if-lt v1, p1, :cond_2

    .line 635
    div-int p1, v2, v1

    add-int/lit8 p1, p1, 0x30

    int-to-char p1, p1

    .line 636
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 637
    rem-int/2addr v2, v1

    .line 638
    div-int/lit8 v1, v1, 0xa

    goto :goto_1

    .line 640
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public formatToCharacterIterator(Ljava/lang/Object;)Ljava/text/AttributedCharacterIterator;
    .locals 3

    .line 1036
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 1037
    new-instance v1, Ljava/text/FieldPosition;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ljava/text/FieldPosition;-><init>(I)V

    .line 1038
    invoke-virtual {p0, p1, v0, v1}, Lcom/ibm/icu/text/TimeZoneFormat;->format(Ljava/lang/Object;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;

    move-result-object p1

    .line 1041
    new-instance v0, Ljava/text/AttributedString;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/text/AttributedString;-><init>(Ljava/lang/String;)V

    .line 1042
    sget-object p1, Lcom/ibm/icu/text/DateFormat$Field;->TIME_ZONE:Lcom/ibm/icu/text/DateFormat$Field;

    sget-object v1, Lcom/ibm/icu/text/DateFormat$Field;->TIME_ZONE:Lcom/ibm/icu/text/DateFormat$Field;

    invoke-virtual {v0, p1, v1}, Ljava/text/AttributedString;->addAttribute(Ljava/text/AttributedCharacterIterator$Attribute;Ljava/lang/Object;)V

    .line 1044
    invoke-virtual {v0}, Ljava/text/AttributedString;->getIterator()Ljava/text/AttributedCharacterIterator;

    move-result-object p1

    return-object p1
.end method

.method public freeze()Lcom/ibm/icu/text/TimeZoneFormat;
    .locals 1

    const/4 v0, 0x1

    .line 2086
    iput-boolean v0, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_frozen:Z

    return-object p0
.end method

.method public bridge synthetic freeze()Ljava/lang/Object;
    .locals 1

    .line 56
    invoke-virtual {p0}, Lcom/ibm/icu/text/TimeZoneFormat;->freeze()Lcom/ibm/icu/text/TimeZoneFormat;

    move-result-object v0

    return-object v0
.end method

.method public getGMTOffsetDigits()Ljava/lang/String;
    .locals 5

    .line 491
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtOffsetDigits:[Ljava/lang/String;

    array-length v1, v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 492
    iget-object v1, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtOffsetDigits:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    .line 493
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 495
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getGMTOffsetPattern(Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;)Ljava/lang/String;
    .locals 1

    .line 450
    iget-object v0, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtOffsetPatterns:[Ljava/lang/String;

    invoke-virtual {p1}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->ordinal()I

    move-result p1

    aget-object p1, v0, p1

    return-object p1
.end method

.method public getGMTPattern()Ljava/lang/String;
    .locals 1

    .line 417
    iget-object v0, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtPattern:Ljava/lang/String;

    return-object v0
.end method

.method public getGMTZeroFormat()Ljava/lang/String;
    .locals 1

    .line 533
    iget-object v0, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtZeroFormat:Ljava/lang/String;

    return-object v0
.end method

.method public getTimeZoneNames()Lcom/ibm/icu/text/TimeZoneNames;
    .locals 1

    .line 365
    iget-object v0, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_tznames:Lcom/ibm/icu/text/TimeZoneNames;

    return-object v0
.end method

.method public isFrozen()Z
    .locals 1

    .line 2077
    iget-boolean v0, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_frozen:Z

    return v0
.end method

.method public isParseAllStyles()Z
    .locals 1

    .line 573
    iget-boolean v0, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_parseAllStyles:Z

    return v0
.end method

.method public parse(Lcom/ibm/icu/text/TimeZoneFormat$Style;Ljava/lang/String;Ljava/text/ParsePosition;Lcom/ibm/icu/util/Output;)Lcom/ibm/icu/util/TimeZone;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ibm/icu/text/TimeZoneFormat$Style;",
            "Ljava/lang/String;",
            "Ljava/text/ParsePosition;",
            "Lcom/ibm/icu/util/Output<",
            "Lcom/ibm/icu/text/TimeZoneFormat$TimeType;",
            ">;)",
            "Lcom/ibm/icu/util/TimeZone;"
        }
    .end annotation

    .line 955
    iget-boolean v4, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_parseAllStyles:Z

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/ibm/icu/text/TimeZoneFormat;->parse(Lcom/ibm/icu/text/TimeZoneFormat$Style;Ljava/lang/String;Ljava/text/ParsePosition;ZLcom/ibm/icu/util/Output;)Lcom/ibm/icu/util/TimeZone;

    move-result-object p1

    return-object p1
.end method

.method public final parse(Ljava/lang/String;)Lcom/ibm/icu/util/TimeZone;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 987
    new-instance v0, Ljava/text/ParsePosition;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/text/ParsePosition;-><init>(I)V

    .line 988
    invoke-virtual {p0, p1, v0}, Lcom/ibm/icu/text/TimeZoneFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)Lcom/ibm/icu/util/TimeZone;

    move-result-object v2

    .line 989
    invoke-virtual {v0}, Ljava/text/ParsePosition;->getErrorIndex()I

    move-result v0

    if-gez v0, :cond_0

    return-object v2

    .line 990
    :cond_0
    new-instance v0, Ljava/text/ParseException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unparseable time zone: \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\""

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, v1}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw v0
.end method

.method public final parse(Ljava/lang/String;Ljava/text/ParsePosition;)Lcom/ibm/icu/util/TimeZone;
    .locals 6

    .line 973
    sget-object v1, Lcom/ibm/icu/text/TimeZoneFormat$Style;->GENERIC_LOCATION:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    invoke-direct/range {v0 .. v5}, Lcom/ibm/icu/text/TimeZoneFormat;->parse(Lcom/ibm/icu/text/TimeZoneFormat$Style;Ljava/lang/String;Ljava/text/ParsePosition;ZLcom/ibm/icu/util/Output;)Lcom/ibm/icu/util/TimeZone;

    move-result-object p1

    return-object p1
.end method

.method public parseObject(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Object;
    .locals 0

    .line 1055
    invoke-virtual {p0, p1, p2}, Lcom/ibm/icu/text/TimeZoneFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)Lcom/ibm/icu/util/TimeZone;

    move-result-object p1

    return-object p1
.end method

.method public parseOffsetLocalizedGMT(Ljava/lang/String;Ljava/text/ParsePosition;)I
    .locals 1

    const/4 v0, 0x0

    .line 929
    invoke-direct {p0, p1, p2, v0}, Lcom/ibm/icu/text/TimeZoneFormat;->parseOffsetLocalizedGMT(Ljava/lang/String;Ljava/text/ParsePosition;[Z)I

    move-result p1

    return p1
.end method

.method public final parseOffsetRFC822(Ljava/lang/String;Ljava/text/ParsePosition;)I
    .locals 11

    .line 830
    invoke-virtual {p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    add-int/lit8 v1, v0, 0x2

    .line 832
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x0

    if-lt v1, v2, :cond_0

    .line 834
    invoke-virtual {p2, v0}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    return v3

    .line 839
    :cond_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2b

    const/4 v4, 0x1

    if-ne v1, v2, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/16 v2, 0x2d

    if-ne v1, v2, :cond_7

    const/4 v1, -0x1

    :goto_0
    add-int/lit8 v2, v0, 0x1

    const/4 v5, 0x6

    new-array v6, v5, [I

    move v8, v2

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v5, :cond_3

    .line 860
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v9

    if-ge v8, v9, :cond_3

    .line 861
    invoke-virtual {p1, v8}, Ljava/lang/String;->charAt(I)C

    move-result v9

    const-string v10, "0123456789"

    invoke-virtual {v10, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    if-gez v9, :cond_2

    goto :goto_2

    .line 865
    :cond_2
    aput v9, v6, v7

    add-int/lit8 v7, v7, 0x1

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_3
    :goto_2
    if-nez v7, :cond_4

    .line 872
    invoke-virtual {p2, v0}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    return v3

    :cond_4
    const/4 p1, 0x4

    const/4 v5, 0x3

    const/4 v8, 0x2

    packed-switch v7, :pswitch_data_0

    const/4 p1, 0x0

    const/4 v4, 0x0

    const/4 v9, 0x0

    goto :goto_5

    .line 898
    :pswitch_0
    aget v9, v6, v3

    mul-int/lit8 v9, v9, 0xa

    aget v4, v6, v4

    add-int/2addr v9, v4

    .line 899
    aget v4, v6, v8

    mul-int/lit8 v4, v4, 0xa

    aget v5, v6, v5

    add-int/2addr v4, v5

    .line 900
    aget p1, v6, p1

    mul-int/lit8 p1, p1, 0xa

    const/4 v5, 0x5

    aget v5, v6, v5

    add-int/2addr p1, v5

    goto :goto_5

    .line 893
    :pswitch_1
    aget v9, v6, v3

    .line 894
    aget v4, v6, v4

    mul-int/lit8 v4, v4, 0xa

    aget v8, v6, v8

    add-int/2addr v4, v8

    .line 895
    aget v5, v6, v5

    mul-int/lit8 v5, v5, 0xa

    aget p1, v6, p1

    add-int/2addr p1, v5

    goto :goto_5

    .line 889
    :pswitch_2
    aget p1, v6, v3

    mul-int/lit8 p1, p1, 0xa

    aget v4, v6, v4

    add-int v9, p1, v4

    .line 890
    aget p1, v6, v8

    mul-int/lit8 p1, p1, 0xa

    aget v4, v6, v5

    goto :goto_3

    .line 885
    :pswitch_3
    aget v9, v6, v3

    .line 886
    aget p1, v6, v4

    mul-int/lit8 p1, p1, 0xa

    aget v4, v6, v8

    :goto_3
    add-int/2addr v4, p1

    const/4 p1, 0x0

    goto :goto_5

    .line 882
    :pswitch_4
    aget p1, v6, v3

    mul-int/lit8 p1, p1, 0xa

    aget v4, v6, v4

    add-int v9, p1, v4

    goto :goto_4

    .line 879
    :pswitch_5
    aget v9, v6, v3

    :goto_4
    const/4 p1, 0x0

    const/4 v4, 0x0

    :goto_5
    const/16 v5, 0x17

    if-gt v9, v5, :cond_6

    const/16 v5, 0x3b

    if-gt v4, v5, :cond_6

    if-le p1, v5, :cond_5

    goto :goto_6

    :cond_5
    add-int/2addr v2, v7

    .line 910
    invoke-virtual {p2, v2}, Ljava/text/ParsePosition;->setIndex(I)V

    mul-int/lit8 v9, v9, 0x3c

    add-int/2addr v9, v4

    mul-int/lit8 v9, v9, 0x3c

    add-int/2addr v9, p1

    mul-int/lit16 v9, v9, 0x3e8

    mul-int v9, v9, v1

    return v9

    .line 906
    :cond_6
    :goto_6
    invoke-virtual {p2, v0}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    return v3

    .line 846
    :cond_7
    invoke-virtual {p2, v0}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    return v3

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public setGMTOffsetDigits(Ljava/lang/String;)Lcom/ibm/icu/text/TimeZoneFormat;
    .locals 2

    .line 510
    invoke-virtual {p0}, Lcom/ibm/icu/text/TimeZoneFormat;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_2

    if-eqz p1, :cond_1

    .line 516
    invoke-static {p1}, Lcom/ibm/icu/text/TimeZoneFormat;->toCodePoints(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 517
    array-length v0, p1

    const/16 v1, 0xa

    if-ne v0, v1, :cond_0

    .line 520
    iput-object p1, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtOffsetDigits:[Ljava/lang/String;

    return-object p0

    .line 518
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Length of digits must be 10"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 514
    :cond_1
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "Null GMT offset digits"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 511
    :cond_2
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Attempt to modify frozen object"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setGMTOffsetPattern(Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;Ljava/lang/String;)Lcom/ibm/icu/text/TimeZoneFormat;
    .locals 3

    .line 466
    invoke-virtual {p0}, Lcom/ibm/icu/text/TimeZoneFormat;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz p2, :cond_0

    .line 473
    invoke-static {p1}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->access$200(Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/ibm/icu/text/TimeZoneFormat;->parseOffsetPattern(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v0

    .line 475
    iget-object v1, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtOffsetPatterns:[Ljava/lang/String;

    invoke-virtual {p1}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->ordinal()I

    move-result v2

    aput-object p2, v1, v2

    .line 476
    iget-object p2, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtOffsetPatternItems:[[Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/ibm/icu/text/TimeZoneFormat$GMTOffsetPatternType;->ordinal()I

    move-result p1

    aput-object v0, p2, p1

    return-object p0

    .line 470
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "Null GMT offset pattern"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 467
    :cond_1
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "Attempt to modify frozen object"

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setGMTPattern(Ljava/lang/String;)Lcom/ibm/icu/text/TimeZoneFormat;
    .locals 1

    .line 433
    invoke-virtual {p0}, Lcom/ibm/icu/text/TimeZoneFormat;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_0

    .line 436
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/TimeZoneFormat;->initGMTPattern(Ljava/lang/String;)V

    return-object p0

    .line 434
    :cond_0
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Attempt to modify frozen object"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setGMTZeroFormat(Ljava/lang/String;)Lcom/ibm/icu/text/TimeZoneFormat;
    .locals 1

    .line 547
    invoke-virtual {p0}, Lcom/ibm/icu/text/TimeZoneFormat;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_2

    if-eqz p1, :cond_1

    .line 553
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_0

    .line 556
    iput-object p1, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gmtZeroFormat:Ljava/lang/String;

    return-object p0

    .line 554
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Empty GMT zero format"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 551
    :cond_1
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "Null GMT zero format"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 548
    :cond_2
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Attempt to modify frozen object"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setParseAllStyles(Z)Lcom/ibm/icu/text/TimeZoneFormat;
    .locals 1

    .line 588
    invoke-virtual {p0}, Lcom/ibm/icu/text/TimeZoneFormat;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_0

    .line 591
    iput-boolean p1, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_parseAllStyles:Z

    return-object p0

    .line 589
    :cond_0
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Attempt to modify frozen object"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setTimeZoneNames(Lcom/ibm/icu/text/TimeZoneNames;)Lcom/ibm/icu/text/TimeZoneFormat;
    .locals 2

    .line 399
    invoke-virtual {p0}, Lcom/ibm/icu/text/TimeZoneFormat;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_0

    .line 402
    iput-object p1, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_tznames:Lcom/ibm/icu/text/TimeZoneNames;

    .line 404
    new-instance p1, Lcom/ibm/icu/impl/TimeZoneGenericNames;

    iget-object v0, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_locale:Lcom/ibm/icu/util/ULocale;

    iget-object v1, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_tznames:Lcom/ibm/icu/text/TimeZoneNames;

    invoke-direct {p1, v0, v1}, Lcom/ibm/icu/impl/TimeZoneGenericNames;-><init>(Lcom/ibm/icu/util/ULocale;Lcom/ibm/icu/text/TimeZoneNames;)V

    iput-object p1, p0, Lcom/ibm/icu/text/TimeZoneFormat;->_gnames:Lcom/ibm/icu/impl/TimeZoneGenericNames;

    return-object p0

    .line 400
    :cond_0
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Attempt to modify frozen object"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
