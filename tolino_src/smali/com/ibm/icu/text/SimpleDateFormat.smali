.class public Lcom/ibm/icu/text/SimpleDateFormat;
.super Lcom/ibm/icu/text/DateFormat;
.source "SimpleDateFormat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;
    }
.end annotation


# static fields
.field private static final CALENDAR_FIELD_TO_LEVEL:[I

.field static DelayedHebrewMonthCheck:Z = false

.field private static final FALLBACKPATTERN:Ljava/lang/String; = "yy/MM/dd HH:mm"

.field private static final ISOSpecialEra:I = -0x7d00

.field private static final NUMERIC_FORMAT_CHARS:Ljava/lang/String; = "MYyudehHmsSDFwWkK"

.field private static PARSED_PATTERN_CACHE:Lcom/ibm/icu/impl/ICUCache; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/ibm/icu/impl/ICUCache<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static final PATTERN_CHAR_BASE:I = 0x40

.field private static final PATTERN_CHAR_TO_INDEX:[I

.field private static final PATTERN_CHAR_TO_LEVEL:[I

.field private static final PATTERN_INDEX_TO_CALENDAR_FIELD:[I

.field private static final PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE:[Lcom/ibm/icu/text/DateFormat$Field;

.field private static final PATTERN_INDEX_TO_DATE_FORMAT_FIELD:[I

.field private static final SUPPRESS_NEGATIVE_PREFIX:Ljava/lang/String; = "\uab00"

.field private static final TZTYPE_DST:I = 0x2

.field private static final TZTYPE_STD:I = 0x1

.field private static final TZTYPE_UNK:I = 0x0

.field private static cachedDefaultLocale:Lcom/ibm/icu/util/ULocale; = null

.field private static cachedDefaultPattern:Ljava/lang/String; = null

.field static final currentSerialVersion:I = 0x1

.field private static final millisPerHour:I = 0x36ee80

.field private static final serialVersionUID:J = 0x4243c9da93943590L


# instance fields
.field private transient decDigits:[C

.field private transient decimalBuf:[C

.field private transient defaultCenturyBase:J

.field private defaultCenturyStart:Ljava/util/Date;

.field private transient defaultCenturyStartYear:I

.field private formatData:Lcom/ibm/icu/text/DateFormatSymbols;

.field private transient locale:Lcom/ibm/icu/util/ULocale;

.field private numberFormatters:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/ibm/icu/text/NumberFormat;",
            ">;"
        }
    .end annotation
.end field

.field private override:Ljava/lang/String;

.field private overrideMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Character;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private pattern:Ljava/lang/String;

.field private transient patternItems:[Ljava/lang/Object;

.field private serialVersionOnStream:I

.field private volatile tzFormat:Lcom/ibm/icu/text/TimeZoneFormat;

.field private transient tztype:I

.field private transient useFastFormat:Z

.field private transient useLocalZeroPaddingNumberFormat:Z


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/16 v0, 0x16

    new-array v1, v0, [I

    .line 243
    fill-array-data v1, :array_0

    sput-object v1, Lcom/ibm/icu/text/SimpleDateFormat;->CALENDAR_FIELD_TO_LEVEL:[I

    const/16 v1, 0x40

    new-array v2, v1, [I

    .line 264
    fill-array-data v2, :array_1

    sput-object v2, Lcom/ibm/icu/text/SimpleDateFormat;->PATTERN_CHAR_TO_LEVEL:[I

    const/4 v2, 0x0

    .line 580
    sput-object v2, Lcom/ibm/icu/text/SimpleDateFormat;->cachedDefaultLocale:Lcom/ibm/icu/util/ULocale;

    .line 581
    sput-object v2, Lcom/ibm/icu/text/SimpleDateFormat;->cachedDefaultPattern:Ljava/lang/String;

    new-array v1, v1, [I

    .line 755
    fill-array-data v1, :array_2

    sput-object v1, Lcom/ibm/icu/text/SimpleDateFormat;->PATTERN_CHAR_TO_INDEX:[I

    const/16 v1, 0x1e

    new-array v2, v1, [I

    .line 768
    fill-array-data v2, :array_3

    sput-object v2, Lcom/ibm/icu/text/SimpleDateFormat;->PATTERN_INDEX_TO_CALENDAR_FIELD:[I

    new-array v2, v1, [I

    .line 786
    fill-array-data v2, :array_4

    sput-object v2, Lcom/ibm/icu/text/SimpleDateFormat;->PATTERN_INDEX_TO_DATE_FORMAT_FIELD:[I

    new-array v1, v1, [Lcom/ibm/icu/text/DateFormat$Field;

    .line 803
    sget-object v2, Lcom/ibm/icu/text/DateFormat$Field;->ERA:Lcom/ibm/icu/text/DateFormat$Field;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Lcom/ibm/icu/text/DateFormat$Field;->YEAR:Lcom/ibm/icu/text/DateFormat$Field;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    sget-object v2, Lcom/ibm/icu/text/DateFormat$Field;->MONTH:Lcom/ibm/icu/text/DateFormat$Field;

    const/4 v3, 0x2

    aput-object v2, v1, v3

    sget-object v2, Lcom/ibm/icu/text/DateFormat$Field;->DAY_OF_MONTH:Lcom/ibm/icu/text/DateFormat$Field;

    const/4 v3, 0x3

    aput-object v2, v1, v3

    sget-object v2, Lcom/ibm/icu/text/DateFormat$Field;->HOUR_OF_DAY1:Lcom/ibm/icu/text/DateFormat$Field;

    const/4 v3, 0x4

    aput-object v2, v1, v3

    sget-object v2, Lcom/ibm/icu/text/DateFormat$Field;->HOUR_OF_DAY0:Lcom/ibm/icu/text/DateFormat$Field;

    const/4 v3, 0x5

    aput-object v2, v1, v3

    sget-object v2, Lcom/ibm/icu/text/DateFormat$Field;->MINUTE:Lcom/ibm/icu/text/DateFormat$Field;

    const/4 v3, 0x6

    aput-object v2, v1, v3

    sget-object v2, Lcom/ibm/icu/text/DateFormat$Field;->SECOND:Lcom/ibm/icu/text/DateFormat$Field;

    const/4 v3, 0x7

    aput-object v2, v1, v3

    sget-object v2, Lcom/ibm/icu/text/DateFormat$Field;->MILLISECOND:Lcom/ibm/icu/text/DateFormat$Field;

    const/16 v3, 0x8

    aput-object v2, v1, v3

    sget-object v2, Lcom/ibm/icu/text/DateFormat$Field;->DAY_OF_WEEK:Lcom/ibm/icu/text/DateFormat$Field;

    const/16 v3, 0x9

    aput-object v2, v1, v3

    sget-object v2, Lcom/ibm/icu/text/DateFormat$Field;->DAY_OF_YEAR:Lcom/ibm/icu/text/DateFormat$Field;

    const/16 v3, 0xa

    aput-object v2, v1, v3

    sget-object v2, Lcom/ibm/icu/text/DateFormat$Field;->DAY_OF_WEEK_IN_MONTH:Lcom/ibm/icu/text/DateFormat$Field;

    const/16 v3, 0xb

    aput-object v2, v1, v3

    sget-object v2, Lcom/ibm/icu/text/DateFormat$Field;->WEEK_OF_YEAR:Lcom/ibm/icu/text/DateFormat$Field;

    const/16 v3, 0xc

    aput-object v2, v1, v3

    sget-object v2, Lcom/ibm/icu/text/DateFormat$Field;->WEEK_OF_MONTH:Lcom/ibm/icu/text/DateFormat$Field;

    const/16 v3, 0xd

    aput-object v2, v1, v3

    sget-object v2, Lcom/ibm/icu/text/DateFormat$Field;->AM_PM:Lcom/ibm/icu/text/DateFormat$Field;

    const/16 v3, 0xe

    aput-object v2, v1, v3

    sget-object v2, Lcom/ibm/icu/text/DateFormat$Field;->HOUR1:Lcom/ibm/icu/text/DateFormat$Field;

    const/16 v3, 0xf

    aput-object v2, v1, v3

    sget-object v2, Lcom/ibm/icu/text/DateFormat$Field;->HOUR0:Lcom/ibm/icu/text/DateFormat$Field;

    const/16 v3, 0x10

    aput-object v2, v1, v3

    sget-object v2, Lcom/ibm/icu/text/DateFormat$Field;->TIME_ZONE:Lcom/ibm/icu/text/DateFormat$Field;

    const/16 v3, 0x11

    aput-object v2, v1, v3

    sget-object v2, Lcom/ibm/icu/text/DateFormat$Field;->YEAR_WOY:Lcom/ibm/icu/text/DateFormat$Field;

    const/16 v3, 0x12

    aput-object v2, v1, v3

    sget-object v2, Lcom/ibm/icu/text/DateFormat$Field;->DOW_LOCAL:Lcom/ibm/icu/text/DateFormat$Field;

    const/16 v3, 0x13

    aput-object v2, v1, v3

    sget-object v2, Lcom/ibm/icu/text/DateFormat$Field;->EXTENDED_YEAR:Lcom/ibm/icu/text/DateFormat$Field;

    const/16 v3, 0x14

    aput-object v2, v1, v3

    sget-object v2, Lcom/ibm/icu/text/DateFormat$Field;->JULIAN_DAY:Lcom/ibm/icu/text/DateFormat$Field;

    const/16 v3, 0x15

    aput-object v2, v1, v3

    sget-object v2, Lcom/ibm/icu/text/DateFormat$Field;->MILLISECONDS_IN_DAY:Lcom/ibm/icu/text/DateFormat$Field;

    aput-object v2, v1, v0

    sget-object v0, Lcom/ibm/icu/text/DateFormat$Field;->TIME_ZONE:Lcom/ibm/icu/text/DateFormat$Field;

    const/16 v2, 0x17

    aput-object v0, v1, v2

    sget-object v0, Lcom/ibm/icu/text/DateFormat$Field;->TIME_ZONE:Lcom/ibm/icu/text/DateFormat$Field;

    const/16 v2, 0x18

    aput-object v0, v1, v2

    sget-object v0, Lcom/ibm/icu/text/DateFormat$Field;->DAY_OF_WEEK:Lcom/ibm/icu/text/DateFormat$Field;

    const/16 v2, 0x19

    aput-object v0, v1, v2

    sget-object v0, Lcom/ibm/icu/text/DateFormat$Field;->MONTH:Lcom/ibm/icu/text/DateFormat$Field;

    const/16 v2, 0x1a

    aput-object v0, v1, v2

    sget-object v0, Lcom/ibm/icu/text/DateFormat$Field;->QUARTER:Lcom/ibm/icu/text/DateFormat$Field;

    const/16 v2, 0x1b

    aput-object v0, v1, v2

    sget-object v0, Lcom/ibm/icu/text/DateFormat$Field;->QUARTER:Lcom/ibm/icu/text/DateFormat$Field;

    const/16 v2, 0x1c

    aput-object v0, v1, v2

    sget-object v0, Lcom/ibm/icu/text/DateFormat$Field;->TIME_ZONE:Lcom/ibm/icu/text/DateFormat$Field;

    const/16 v2, 0x1d

    aput-object v0, v1, v2

    sput-object v1, Lcom/ibm/icu/text/SimpleDateFormat;->PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE:[Lcom/ibm/icu/text/DateFormat$Field;

    .line 1143
    new-instance v0, Lcom/ibm/icu/impl/SimpleCache;

    invoke-direct {v0}, Lcom/ibm/icu/impl/SimpleCache;-><init>()V

    sput-object v0, Lcom/ibm/icu/text/SimpleDateFormat;->PARSED_PATTERN_CACHE:Lcom/ibm/icu/impl/ICUCache;

    return-void

    :array_0
    .array-data 4
        0x0
        0xa
        0x14
        0x14
        0x1e
        0x1e
        0x14
        0x1e
        0x1e
        0x28
        0x32
        0x32
        0x3c
        0x46
        0x50
        0x0
        0x0
        0xa
        0x1e
        0xa
        0x0
        0x28
    .end array-data

    :array_1
    .array-data 4
        -0x1
        0x28
        -0x1
        -0x1
        0x14
        0x1e
        0x1e
        0x0
        0x32
        -0x1
        -0x1
        0x32
        0x14
        0x14
        -0x1
        -0x1
        -0x1
        0x14
        -0x1
        0x50
        -0x1
        -0x1
        0x0
        0x1e
        -0x1
        0xa
        0x0
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        0x28
        -0x1
        0x1e
        0x1e
        0x1e
        -0x1
        0x0
        0x32
        -0x1
        -0x1
        0x32
        -0x1
        0x3c
        -0x1
        -0x1
        -0x1
        0x14
        -0x1
        0x46
        -0x1
        0xa
        0x0
        0x14
        -0x1
        0xa
        0x0
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
    .end array-data

    :array_2
    .array-data 4
        -0x1
        0x16
        -0x1
        -0x1
        0xa
        0x9
        0xb
        0x0
        0x5
        -0x1
        -0x1
        0x10
        0x1a
        0x2
        -0x1
        -0x1
        -0x1
        0x1b
        -0x1
        0x8
        -0x1
        -0x1
        0x1d
        0xd
        -0x1
        0x12
        0x17
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        0xe
        -0x1
        0x19
        0x3
        0x13
        -0x1
        0x15
        0xf
        -0x1
        -0x1
        0x4
        -0x1
        0x6
        -0x1
        -0x1
        -0x1
        0x1c
        -0x1
        0x7
        -0x1
        0x14
        0x18
        0xc
        -0x1
        0x1
        0x11
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x1
        0x2
        0x5
        0xb
        0xb
        0xc
        0xd
        0xe
        0x7
        0x6
        0x8
        0x3
        0x4
        0x9
        0xa
        0xa
        0xf
        0x11
        0x12
        0x13
        0x14
        0x15
        0xf
        0xf
        0x12
        0x2
        0x2
        0x2
        0xf
    .end array-data

    :array_4
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
        0x9
        0xa
        0xb
        0xc
        0xd
        0xe
        0xf
        0x10
        0x11
        0x12
        0x13
        0x14
        0x15
        0x16
        0x17
        0x18
        0x19
        0x1a
        0x1b
        0x1c
        0x1d
    .end array-data
.end method

.method public constructor <init>()V
    .locals 8

    .line 380
    invoke-static {}, Lcom/ibm/icu/text/SimpleDateFormat;->getDefaultPattern()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/ibm/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;Lcom/ibm/icu/text/DateFormatSymbols;Lcom/ibm/icu/util/Calendar;Lcom/ibm/icu/text/NumberFormat;Lcom/ibm/icu/util/ULocale;ZLjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 8

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    .line 392
    invoke-direct/range {v0 .. v7}, Lcom/ibm/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;Lcom/ibm/icu/text/DateFormatSymbols;Lcom/ibm/icu/util/Calendar;Lcom/ibm/icu/text/NumberFormat;Lcom/ibm/icu/util/ULocale;ZLjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/ibm/icu/text/DateFormatSymbols;)V
    .locals 8

    .line 443
    invoke-virtual {p2}, Lcom/ibm/icu/text/DateFormatSymbols;->clone()Ljava/lang/Object;

    move-result-object p2

    move-object v2, p2

    check-cast v2, Lcom/ibm/icu/text/DateFormatSymbols;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/ibm/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;Lcom/ibm/icu/text/DateFormatSymbols;Lcom/ibm/icu/util/Calendar;Lcom/ibm/icu/text/NumberFormat;Lcom/ibm/icu/util/ULocale;ZLjava/lang/String;)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Lcom/ibm/icu/text/DateFormatSymbols;Lcom/ibm/icu/util/Calendar;Lcom/ibm/icu/text/NumberFormat;Lcom/ibm/icu/util/ULocale;ZLjava/lang/String;)V
    .locals 1

    .line 470
    invoke-direct {p0}, Lcom/ibm/icu/text/DateFormat;-><init>()V

    const/4 v0, 0x1

    .line 290
    iput v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->serialVersionOnStream:I

    const/4 v0, 0x0

    .line 346
    iput v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->tztype:I

    .line 471
    iput-object p1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    .line 472
    iput-object p2, p0, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    .line 473
    iput-object p3, p0, Lcom/ibm/icu/text/SimpleDateFormat;->calendar:Lcom/ibm/icu/util/Calendar;

    .line 474
    iput-object p4, p0, Lcom/ibm/icu/text/SimpleDateFormat;->numberFormat:Lcom/ibm/icu/text/NumberFormat;

    .line 475
    iput-object p5, p0, Lcom/ibm/icu/text/SimpleDateFormat;->locale:Lcom/ibm/icu/util/ULocale;

    .line 476
    iput-boolean p6, p0, Lcom/ibm/icu/text/SimpleDateFormat;->useFastFormat:Z

    .line 477
    iput-object p7, p0, Lcom/ibm/icu/text/SimpleDateFormat;->override:Ljava/lang/String;

    .line 478
    invoke-direct {p0}, Lcom/ibm/icu/text/SimpleDateFormat;->initialize()V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Lcom/ibm/icu/text/DateFormatSymbols;Lcom/ibm/icu/util/Calendar;Lcom/ibm/icu/util/ULocale;ZLjava/lang/String;)V
    .locals 8

    .line 463
    invoke-virtual {p2}, Lcom/ibm/icu/text/DateFormatSymbols;->clone()Ljava/lang/Object;

    move-result-object p2

    move-object v2, p2

    check-cast v2, Lcom/ibm/icu/text/DateFormatSymbols;

    invoke-virtual {p3}, Lcom/ibm/icu/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object p2

    move-object v3, p2

    check-cast v3, Lcom/ibm/icu/util/Calendar;

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v5, p4

    move v6, p5

    move-object v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/ibm/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;Lcom/ibm/icu/text/DateFormatSymbols;Lcom/ibm/icu/util/Calendar;Lcom/ibm/icu/text/NumberFormat;Lcom/ibm/icu/util/ULocale;ZLjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/ibm/icu/text/DateFormatSymbols;Lcom/ibm/icu/util/ULocale;)V
    .locals 8

    .line 452
    invoke-virtual {p2}, Lcom/ibm/icu/text/DateFormatSymbols;->clone()Ljava/lang/Object;

    move-result-object p2

    move-object v2, p2

    check-cast v2, Lcom/ibm/icu/text/DateFormatSymbols;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v5, p3

    invoke-direct/range {v0 .. v7}, Lcom/ibm/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;Lcom/ibm/icu/text/DateFormatSymbols;Lcom/ibm/icu/util/Calendar;Lcom/ibm/icu/text/NumberFormat;Lcom/ibm/icu/util/ULocale;ZLjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)V
    .locals 8

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v5, p2

    .line 414
    invoke-direct/range {v0 .. v7}, Lcom/ibm/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;Lcom/ibm/icu/text/DateFormatSymbols;Lcom/ibm/icu/util/Calendar;Lcom/ibm/icu/text/NumberFormat;Lcom/ibm/icu/util/ULocale;ZLjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)V
    .locals 8

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v5, p3

    move-object v7, p2

    .line 432
    invoke-direct/range {v0 .. v7}, Lcom/ibm/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;Lcom/ibm/icu/text/DateFormatSymbols;Lcom/ibm/icu/util/Calendar;Lcom/ibm/icu/text/NumberFormat;Lcom/ibm/icu/util/ULocale;ZLjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/Locale;)V
    .locals 8

    .line 403
    invoke-static {p2}, Lcom/ibm/icu/util/ULocale;->forLocale(Ljava/util/Locale;)Lcom/ibm/icu/util/ULocale;

    move-result-object v5

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/ibm/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;Lcom/ibm/icu/text/DateFormatSymbols;Lcom/ibm/icu/util/Calendar;Lcom/ibm/icu/text/NumberFormat;Lcom/ibm/icu/util/ULocale;ZLjava/lang/String;)V

    return-void
.end method

.method static synthetic access$000(CI)Z
    .locals 0

    .line 222
    invoke-static {p0, p1}, Lcom/ibm/icu/text/SimpleDateFormat;->isNumeric(CI)Z

    move-result p0

    return p0
.end method

.method private diffCalFieldValue(Lcom/ibm/icu/util/Calendar;Lcom/ibm/icu/util/Calendar;[Ljava/lang/Object;I)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 2748
    aget-object v0, p3, p4

    instance-of v0, v0, Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 2751
    :cond_0
    aget-object p3, p3, p4

    check-cast p3, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;

    .line 2752
    iget-char p3, p3, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;->type:C

    const/16 p4, 0x41

    const/4 v0, -0x1

    if-gt p4, p3, :cond_1

    const/16 p4, 0x7a

    if-gt p3, p4, :cond_1

    .line 2755
    sget-object p4, Lcom/ibm/icu/text/SimpleDateFormat;->PATTERN_CHAR_TO_INDEX:[I

    add-int/lit8 v2, p3, -0x40

    aget p4, p4, v2

    goto :goto_0

    :cond_1
    const/4 p4, -0x1

    :goto_0
    if-eq p4, v0, :cond_3

    .line 2764
    sget-object p3, Lcom/ibm/icu/text/SimpleDateFormat;->PATTERN_INDEX_TO_CALENDAR_FIELD:[I

    aget p3, p3, p4

    .line 2765
    invoke-virtual {p1, p3}, Lcom/ibm/icu/util/Calendar;->get(I)I

    move-result p1

    .line 2766
    invoke-virtual {p2, p3}, Lcom/ibm/icu/util/Calendar;->get(I)I

    move-result p2

    if-eq p1, p2, :cond_2

    const/4 p1, 0x1

    return p1

    :cond_2
    return v1

    .line 2759
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "Illegal pattern character \'"

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string p3, "\' in \""

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/ibm/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p3, 0x22

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private fastZeroPaddingNumber(Ljava/lang/StringBuffer;III)V
    .locals 4

    .line 1296
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->decimalBuf:[C

    array-length v1, v0

    if-ge v1, p4, :cond_0

    array-length p4, v0

    :cond_0
    add-int/lit8 v0, p4, -0x1

    .line 1299
    :goto_0
    iget-object v1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->decimalBuf:[C

    iget-object v2, p0, Lcom/ibm/icu/text/SimpleDateFormat;->decDigits:[C

    rem-int/lit8 v3, p2, 0xa

    aget-char v2, v2, v3

    aput-char v2, v1, v0

    .line 1300
    div-int/lit8 p2, p2, 0xa

    if-eqz v0, :cond_2

    if-nez p2, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_2
    :goto_1
    sub-int p2, p4, v0

    sub-int/2addr p3, p2

    :goto_2
    const/4 p2, 0x0

    if-lez p3, :cond_3

    if-lez v0, :cond_3

    .line 1308
    iget-object v1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->decimalBuf:[C

    add-int/lit8 v0, v0, -0x1

    iget-object v2, p0, Lcom/ibm/icu/text/SimpleDateFormat;->decDigits:[C

    aget-char p2, v2, p2

    aput-char p2, v1, v0

    add-int/lit8 p3, p3, -0x1

    goto :goto_2

    :cond_3
    :goto_3
    if-lez p3, :cond_4

    .line 1314
    iget-object v1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->decDigits:[C

    aget-char v1, v1, p2

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 p3, p3, -0x1

    goto :goto_3

    .line 1317
    :cond_4
    iget-object p2, p0, Lcom/ibm/icu/text/SimpleDateFormat;->decimalBuf:[C

    sub-int/2addr p4, v0

    invoke-virtual {p1, p2, v0, p4}, Ljava/lang/StringBuffer;->append([CII)Ljava/lang/StringBuffer;

    return-void
.end method

.method private format(Lcom/ibm/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Ljava/util/List;)Ljava/lang/StringBuffer;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ibm/icu/util/Calendar;",
            "Ljava/lang/StringBuffer;",
            "Ljava/text/FieldPosition;",
            "Ljava/util/List<",
            "Ljava/text/FieldPosition;",
            ">;)",
            "Ljava/lang/StringBuffer;"
        }
    .end annotation

    move-object/from16 v7, p0

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    move-object/from16 v10, p4

    const/4 v11, 0x0

    .line 711
    invoke-virtual {v9, v11}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    .line 712
    invoke-virtual {v9, v11}, Ljava/text/FieldPosition;->setEndIndex(I)V

    .line 718
    invoke-direct/range {p0 .. p0}, Lcom/ibm/icu/text/SimpleDateFormat;->getPatternItems()[Ljava/lang/Object;

    move-result-object v12

    const/4 v13, 0x0

    .line 719
    :goto_0
    array-length v0, v12

    if-ge v13, v0, :cond_4

    .line 720
    aget-object v0, v12, v13

    instance-of v0, v0, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 721
    aget-object v0, v12, v13

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_3

    .line 723
    :cond_0
    aget-object v0, v12, v13

    move-object v14, v0

    check-cast v14, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;

    if-eqz v10, :cond_1

    .line 727
    invoke-virtual/range {p2 .. p2}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    move v15, v0

    goto :goto_1

    :cond_1
    const/4 v15, 0x0

    .line 729
    :goto_1
    iget-boolean v0, v7, Lcom/ibm/icu/text/SimpleDateFormat;->useFastFormat:Z

    if-eqz v0, :cond_2

    .line 730
    iget-char v2, v14, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;->type:C

    iget v3, v14, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;->length:I

    invoke-virtual/range {p2 .. p2}, Ljava/lang/StringBuffer;->length()I

    move-result v4

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p1

    invoke-virtual/range {v0 .. v6}, Lcom/ibm/icu/text/SimpleDateFormat;->subFormat(Ljava/lang/StringBuffer;CIILjava/text/FieldPosition;Lcom/ibm/icu/util/Calendar;)V

    goto :goto_2

    .line 732
    :cond_2
    iget-char v1, v14, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;->type:C

    iget v2, v14, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;->length:I

    invoke-virtual/range {p2 .. p2}, Ljava/lang/StringBuffer;->length()I

    move-result v3

    iget-object v5, v7, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    move-object/from16 v0, p0

    move-object/from16 v4, p3

    move-object/from16 v6, p1

    invoke-virtual/range {v0 .. v6}, Lcom/ibm/icu/text/SimpleDateFormat;->subFormat(CIILjava/text/FieldPosition;Lcom/ibm/icu/text/DateFormatSymbols;Lcom/ibm/icu/util/Calendar;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_2
    if-eqz v10, :cond_3

    .line 737
    invoke-virtual/range {p2 .. p2}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    sub-int v1, v0, v15

    if-lez v1, :cond_3

    .line 740
    iget-char v1, v14, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;->type:C

    invoke-virtual {v7, v1}, Lcom/ibm/icu/text/SimpleDateFormat;->patternCharToDateFormatField(C)Lcom/ibm/icu/text/DateFormat$Field;

    move-result-object v1

    .line 741
    new-instance v2, Ljava/text/FieldPosition;

    invoke-direct {v2, v1}, Ljava/text/FieldPosition;-><init>(Ljava/text/Format$Field;)V

    .line 742
    invoke-virtual {v2, v15}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    .line 743
    invoke-virtual {v2, v0}, Ljava/text/FieldPosition;->setEndIndex(I)V

    .line 744
    invoke-interface {v10, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_3
    add-int/lit8 v13, v13, 0x1

    goto :goto_0

    :cond_4
    return-object v8
.end method

.method private getDefaultCenturyStart()Ljava/util/Date;
    .locals 2

    .line 635
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->defaultCenturyStart:Ljava/util/Date;

    if-nez v0, :cond_0

    .line 637
    iget-wide v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->defaultCenturyBase:J

    invoke-direct {p0, v0, v1}, Lcom/ibm/icu/text/SimpleDateFormat;->initializeDefaultCenturyStart(J)V

    .line 639
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->defaultCenturyStart:Ljava/util/Date;

    return-object v0
.end method

.method private getDefaultCenturyStartYear()I
    .locals 2

    .line 644
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->defaultCenturyStart:Ljava/util/Date;

    if-nez v0, :cond_0

    .line 646
    iget-wide v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->defaultCenturyBase:J

    invoke-direct {p0, v0, v1}, Lcom/ibm/icu/text/SimpleDateFormat;->initializeDefaultCenturyStart(J)V

    .line 648
    :cond_0
    iget v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->defaultCenturyStartYear:I

    return v0
.end method

.method private static declared-synchronized getDefaultPattern()Ljava/lang/String;
    .locals 6

    const-class v0, Lcom/ibm/icu/text/SimpleDateFormat;

    monitor-enter v0

    .line 589
    :try_start_0
    sget-object v1, Lcom/ibm/icu/util/ULocale$Category;->FORMAT:Lcom/ibm/icu/util/ULocale$Category;

    invoke-static {v1}, Lcom/ibm/icu/util/ULocale;->getDefault(Lcom/ibm/icu/util/ULocale$Category;)Lcom/ibm/icu/util/ULocale;

    move-result-object v1

    .line 590
    sget-object v2, Lcom/ibm/icu/text/SimpleDateFormat;->cachedDefaultLocale:Lcom/ibm/icu/util/ULocale;

    invoke-virtual {v1, v2}, Lcom/ibm/icu/util/ULocale;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 591
    sput-object v1, Lcom/ibm/icu/text/SimpleDateFormat;->cachedDefaultLocale:Lcom/ibm/icu/util/ULocale;

    .line 592
    invoke-static {v1}, Lcom/ibm/icu/util/Calendar;->getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/Calendar;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 594
    :try_start_1
    new-instance v2, Lcom/ibm/icu/impl/CalendarData;

    sget-object v3, Lcom/ibm/icu/text/SimpleDateFormat;->cachedDefaultLocale:Lcom/ibm/icu/util/ULocale;

    invoke-virtual {v1}, Lcom/ibm/icu/util/Calendar;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v3, v1}, Lcom/ibm/icu/impl/CalendarData;-><init>(Lcom/ibm/icu/util/ULocale;Ljava/lang/String;)V

    .line 595
    invoke-virtual {v2}, Lcom/ibm/icu/impl/CalendarData;->getDateTimePatterns()[Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x8

    .line 597
    array-length v3, v1

    const/16 v4, 0xd

    if-lt v3, v4, :cond_0

    const/16 v2, 0xc

    .line 601
    :cond_0
    aget-object v2, v1, v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    const/4 v5, 0x3

    aget-object v5, v1, v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    const/4 v5, 0x7

    aget-object v1, v1, v5

    aput-object v1, v3, v4

    invoke-static {v2, v3}, Lcom/ibm/icu/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/ibm/icu/text/SimpleDateFormat;->cachedDefaultPattern:Ljava/lang/String;
    :try_end_1
    .catch Ljava/util/MissingResourceException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    :try_start_2
    const-string/jumbo v1, "yy/MM/dd HH:mm"

    .line 604
    sput-object v1, Lcom/ibm/icu/text/SimpleDateFormat;->cachedDefaultPattern:Ljava/lang/String;

    .line 607
    :cond_1
    :goto_0
    sget-object v1, Lcom/ibm/icu/text/SimpleDateFormat;->cachedDefaultPattern:Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static getInstance(Lcom/ibm/icu/util/Calendar$FormatConfiguration;)Lcom/ibm/icu/text/SimpleDateFormat;
    .locals 9

    .line 490
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar$FormatConfiguration;->getOverrideString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 491
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    const/4 v7, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    const/4 v7, 0x0

    .line 493
    :goto_0
    new-instance v0, Lcom/ibm/icu/text/SimpleDateFormat;

    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar$FormatConfiguration;->getPatternString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar$FormatConfiguration;->getDateFormatSymbols()Lcom/ibm/icu/text/DateFormatSymbols;

    move-result-object v3

    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar$FormatConfiguration;->getCalendar()Lcom/ibm/icu/util/Calendar;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar$FormatConfiguration;->getLocale()Lcom/ibm/icu/util/ULocale;

    move-result-object v6

    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar$FormatConfiguration;->getOverrideString()Ljava/lang/String;

    move-result-object v8

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Lcom/ibm/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;Lcom/ibm/icu/text/DateFormatSymbols;Lcom/ibm/icu/util/Calendar;Lcom/ibm/icu/text/NumberFormat;Lcom/ibm/icu/util/ULocale;ZLjava/lang/String;)V

    return-object v0
.end method

.method private getPatternItems()[Ljava/lang/Object;
    .locals 11

    .line 1152
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->patternItems:[Ljava/lang/Object;

    if-eqz v0, :cond_0

    return-object v0

    .line 1156
    :cond_0
    sget-object v0, Lcom/ibm/icu/text/SimpleDateFormat;->PARSED_PATTERN_CACHE:Lcom/ibm/icu/impl/ICUCache;

    iget-object v1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/ibm/icu/impl/ICUCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    iput-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->patternItems:[Ljava/lang/Object;

    if-eqz v0, :cond_1

    return-object v0

    .line 1163
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1167
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 1169
    :goto_0
    iget-object v9, p0, Lcom/ibm/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-ge v4, v9, :cond_d

    .line 1170
    iget-object v9, p0, Lcom/ibm/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    invoke-virtual {v9, v4}, Ljava/lang/String;->charAt(I)C

    move-result v9

    const/16 v10, 0x27

    if-ne v9, v10, :cond_4

    if-eqz v8, :cond_2

    .line 1173
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v8, 0x0

    goto :goto_1

    :cond_2
    if-eqz v5, :cond_3

    .line 1178
    new-instance v8, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;

    invoke-direct {v8, v5, v6}, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;-><init>(CI)V

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v5, 0x0

    :cond_3
    const/4 v8, 0x1

    :goto_1
    xor-int/lit8 v7, v7, 0x1

    goto :goto_4

    :cond_4
    if-eqz v7, :cond_5

    .line 1186
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_2
    const/4 v8, 0x0

    goto :goto_4

    :cond_5
    const/16 v8, 0x61

    if-lt v9, v8, :cond_6

    const/16 v8, 0x7a

    if-le v9, v8, :cond_7

    :cond_6
    const/16 v8, 0x41

    if-lt v9, v8, :cond_b

    const/16 v8, 0x5a

    if-gt v9, v8, :cond_b

    :cond_7
    if-ne v9, v5, :cond_8

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_8
    if-nez v5, :cond_9

    .line 1194
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_a

    .line 1195
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1196
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    goto :goto_3

    .line 1199
    :cond_9
    new-instance v8, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;

    invoke-direct {v8, v5, v6}, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;-><init>(CI)V

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_a
    :goto_3
    move v5, v9

    const/4 v6, 0x1

    goto :goto_2

    :cond_b
    if-eqz v5, :cond_c

    .line 1207
    new-instance v8, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;

    invoke-direct {v8, v5, v6}, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;-><init>(CI)V

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v5, 0x0

    .line 1210
    :cond_c
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_d
    if-nez v5, :cond_e

    .line 1217
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_f

    .line 1218
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1219
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    goto :goto_5

    .line 1222
    :cond_e
    new-instance v0, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;

    invoke-direct {v0, v5, v6}, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;-><init>(CI)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1225
    :cond_f
    :goto_5
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-interface {v1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->patternItems:[Ljava/lang/Object;

    .line 1227
    sget-object v1, Lcom/ibm/icu/text/SimpleDateFormat;->PARSED_PATTERN_CACHE:Lcom/ibm/icu/impl/ICUCache;

    iget-object v2, p0, Lcom/ibm/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    invoke-interface {v1, v2, v0}, Lcom/ibm/icu/impl/ICUCache;->put(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1229
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->patternItems:[Ljava/lang/Object;

    return-object v0
.end method

.method private initLocalZeroPaddingNumberFormat()V
    .locals 2

    .line 1264
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->numberFormat:Lcom/ibm/icu/text/NumberFormat;

    instance-of v0, v0, Lcom/ibm/icu/text/DecimalFormat;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 1265
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->numberFormat:Lcom/ibm/icu/text/NumberFormat;

    check-cast v0, Lcom/ibm/icu/text/DecimalFormat;

    invoke-virtual {v0}, Lcom/ibm/icu/text/DecimalFormat;->getDecimalFormatSymbols()Lcom/ibm/icu/text/DecimalFormatSymbols;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getDigits()[C

    move-result-object v0

    iput-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->decDigits:[C

    .line 1266
    iput-boolean v1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->useLocalZeroPaddingNumberFormat:Z

    goto :goto_0

    .line 1267
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->numberFormat:Lcom/ibm/icu/text/NumberFormat;

    instance-of v0, v0, Lcom/ibm/icu/impl/DateNumberFormat;

    if-eqz v0, :cond_1

    .line 1268
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->numberFormat:Lcom/ibm/icu/text/NumberFormat;

    check-cast v0, Lcom/ibm/icu/impl/DateNumberFormat;

    invoke-virtual {v0}, Lcom/ibm/icu/impl/DateNumberFormat;->getDigits()[C

    move-result-object v0

    iput-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->decDigits:[C

    .line 1269
    iput-boolean v1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->useLocalZeroPaddingNumberFormat:Z

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 1271
    iput-boolean v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->useLocalZeroPaddingNumberFormat:Z

    .line 1274
    :goto_0
    iget-boolean v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->useLocalZeroPaddingNumberFormat:Z

    if-eqz v0, :cond_2

    const/16 v0, 0xa

    new-array v0, v0, [C

    .line 1275
    iput-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->decimalBuf:[C

    :cond_2
    return-void
.end method

.method private initNumberFormatters(Lcom/ibm/icu/util/ULocale;)V
    .locals 1

    .line 2831
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->numberFormatters:Ljava/util/HashMap;

    .line 2832
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->overrideMap:Ljava/util/HashMap;

    .line 2833
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->override:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Lcom/ibm/icu/text/SimpleDateFormat;->processOverrideString(Lcom/ibm/icu/util/ULocale;Ljava/lang/String;)V

    return-void
.end method

.method private initialize()V
    .locals 4

    .line 506
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->locale:Lcom/ibm/icu/util/ULocale;

    if-nez v0, :cond_0

    .line 507
    sget-object v0, Lcom/ibm/icu/util/ULocale$Category;->FORMAT:Lcom/ibm/icu/util/ULocale$Category;

    invoke-static {v0}, Lcom/ibm/icu/util/ULocale;->getDefault(Lcom/ibm/icu/util/ULocale$Category;)Lcom/ibm/icu/util/ULocale;

    move-result-object v0

    iput-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->locale:Lcom/ibm/icu/util/ULocale;

    .line 509
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    if-nez v0, :cond_1

    .line 510
    new-instance v0, Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->locale:Lcom/ibm/icu/util/ULocale;

    invoke-direct {v0, v1}, Lcom/ibm/icu/text/DateFormatSymbols;-><init>(Lcom/ibm/icu/util/ULocale;)V

    iput-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    .line 512
    :cond_1
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->calendar:Lcom/ibm/icu/util/Calendar;

    if-nez v0, :cond_2

    .line 513
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->locale:Lcom/ibm/icu/util/ULocale;

    invoke-static {v0}, Lcom/ibm/icu/util/Calendar;->getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->calendar:Lcom/ibm/icu/util/Calendar;

    .line 515
    :cond_2
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->numberFormat:Lcom/ibm/icu/text/NumberFormat;

    if-nez v0, :cond_4

    .line 516
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->locale:Lcom/ibm/icu/util/ULocale;

    invoke-static {v0}, Lcom/ibm/icu/text/NumberingSystem;->getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/NumberingSystem;

    move-result-object v0

    .line 517
    invoke-virtual {v0}, Lcom/ibm/icu/text/NumberingSystem;->isAlgorithmic()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 518
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->locale:Lcom/ibm/icu/util/ULocale;

    invoke-static {v0}, Lcom/ibm/icu/text/NumberFormat;->getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/NumberFormat;

    move-result-object v0

    iput-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->numberFormat:Lcom/ibm/icu/text/NumberFormat;

    goto :goto_0

    .line 520
    :cond_3
    invoke-virtual {v0}, Lcom/ibm/icu/text/NumberingSystem;->getDescription()Ljava/lang/String;

    move-result-object v1

    .line 521
    invoke-virtual {v0}, Lcom/ibm/icu/text/NumberingSystem;->getName()Ljava/lang/String;

    move-result-object v0

    .line 523
    new-instance v2, Lcom/ibm/icu/impl/DateNumberFormat;

    iget-object v3, p0, Lcom/ibm/icu/text/SimpleDateFormat;->locale:Lcom/ibm/icu/util/ULocale;

    invoke-direct {v2, v3, v1, v0}, Lcom/ibm/icu/impl/DateNumberFormat;-><init>(Lcom/ibm/icu/util/ULocale;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v2, p0, Lcom/ibm/icu/text/SimpleDateFormat;->numberFormat:Lcom/ibm/icu/text/NumberFormat;

    .line 528
    :cond_4
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->defaultCenturyBase:J

    .line 530
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->calendar:Lcom/ibm/icu/util/Calendar;

    sget-object v1, Lcom/ibm/icu/util/ULocale;->VALID_LOCALE:Lcom/ibm/icu/util/ULocale$Type;

    invoke-virtual {v0, v1}, Lcom/ibm/icu/util/Calendar;->getLocale(Lcom/ibm/icu/util/ULocale$Type;)Lcom/ibm/icu/util/ULocale;

    move-result-object v0

    iget-object v1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->calendar:Lcom/ibm/icu/util/Calendar;

    sget-object v2, Lcom/ibm/icu/util/ULocale;->ACTUAL_LOCALE:Lcom/ibm/icu/util/ULocale$Type;

    invoke-virtual {v1, v2}, Lcom/ibm/icu/util/Calendar;->getLocale(Lcom/ibm/icu/util/ULocale$Type;)Lcom/ibm/icu/util/ULocale;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/ibm/icu/text/SimpleDateFormat;->setLocale(Lcom/ibm/icu/util/ULocale;Lcom/ibm/icu/util/ULocale;)V

    .line 531
    invoke-direct {p0}, Lcom/ibm/icu/text/SimpleDateFormat;->initLocalZeroPaddingNumberFormat()V

    .line 533
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->override:Ljava/lang/String;

    if-eqz v0, :cond_5

    .line 534
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->locale:Lcom/ibm/icu/util/ULocale;

    invoke-direct {p0, v0}, Lcom/ibm/icu/text/SimpleDateFormat;->initNumberFormatters(Lcom/ibm/icu/util/ULocale;)V

    :cond_5
    return-void
.end method

.method private initializeDefaultCenturyStart(J)V
    .locals 1

    .line 623
    iput-wide p1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->defaultCenturyBase:J

    .line 626
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->calendar:Lcom/ibm/icu/util/Calendar;

    invoke-virtual {v0}, Lcom/ibm/icu/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/util/Calendar;

    .line 627
    invoke-virtual {v0, p1, p2}, Lcom/ibm/icu/util/Calendar;->setTimeInMillis(J)V

    const/4 p1, 0x1

    const/16 p2, -0x50

    .line 628
    invoke-virtual {v0, p1, p2}, Lcom/ibm/icu/util/Calendar;->add(II)V

    .line 629
    invoke-virtual {v0}, Lcom/ibm/icu/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p2

    iput-object p2, p0, Lcom/ibm/icu/text/SimpleDateFormat;->defaultCenturyStart:Ljava/util/Date;

    .line 630
    invoke-virtual {v0, p1}, Lcom/ibm/icu/util/Calendar;->get(I)I

    move-result p1

    iput p1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->defaultCenturyStartYear:I

    return-void
.end method

.method private declared-synchronized initializeTimeZoneFormat(Z)V
    .locals 1

    monitor-enter p0

    if-nez p1, :cond_0

    .line 546
    :try_start_0
    iget-object p1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->tzFormat:Lcom/ibm/icu/text/TimeZoneFormat;

    if-nez p1, :cond_4

    .line 547
    :cond_0
    iget-object p1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->locale:Lcom/ibm/icu/util/ULocale;

    invoke-static {p1}, Lcom/ibm/icu/text/TimeZoneFormat;->getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/TimeZoneFormat;

    move-result-object p1

    iput-object p1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->tzFormat:Lcom/ibm/icu/text/TimeZoneFormat;

    const/4 p1, 0x0

    .line 550
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->numberFormat:Lcom/ibm/icu/text/NumberFormat;

    instance-of v0, v0, Lcom/ibm/icu/text/DecimalFormat;

    if-eqz v0, :cond_1

    .line 551
    iget-object p1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->numberFormat:Lcom/ibm/icu/text/NumberFormat;

    check-cast p1, Lcom/ibm/icu/text/DecimalFormat;

    invoke-virtual {p1}, Lcom/ibm/icu/text/DecimalFormat;->getDecimalFormatSymbols()Lcom/ibm/icu/text/DecimalFormatSymbols;

    move-result-object p1

    .line 552
    new-instance v0, Ljava/lang/String;

    invoke-virtual {p1}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getDigits()[C

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>([C)V

    move-object p1, v0

    goto :goto_0

    .line 553
    :cond_1
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->numberFormat:Lcom/ibm/icu/text/NumberFormat;

    instance-of v0, v0, Lcom/ibm/icu/impl/DateNumberFormat;

    if-eqz v0, :cond_2

    .line 554
    new-instance p1, Ljava/lang/String;

    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->numberFormat:Lcom/ibm/icu/text/NumberFormat;

    check-cast v0, Lcom/ibm/icu/impl/DateNumberFormat;

    invoke-virtual {v0}, Lcom/ibm/icu/impl/DateNumberFormat;->getDigits()[C

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/String;-><init>([C)V

    :cond_2
    :goto_0
    if-eqz p1, :cond_4

    .line 558
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->tzFormat:Lcom/ibm/icu/text/TimeZoneFormat;

    invoke-virtual {v0}, Lcom/ibm/icu/text/TimeZoneFormat;->getGMTOffsetDigits()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 559
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->tzFormat:Lcom/ibm/icu/text/TimeZoneFormat;

    invoke-virtual {v0}, Lcom/ibm/icu/text/TimeZoneFormat;->isFrozen()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 560
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->tzFormat:Lcom/ibm/icu/text/TimeZoneFormat;

    invoke-virtual {v0}, Lcom/ibm/icu/text/TimeZoneFormat;->cloneAsThawed()Lcom/ibm/icu/text/TimeZoneFormat;

    move-result-object v0

    iput-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->tzFormat:Lcom/ibm/icu/text/TimeZoneFormat;

    .line 562
    :cond_3
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->tzFormat:Lcom/ibm/icu/text/TimeZoneFormat;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/text/TimeZoneFormat;->setGMTOffsetDigits(Ljava/lang/String;)Lcom/ibm/icu/text/TimeZoneFormat;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 566
    :cond_4
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method static isFieldUnitIgnored(Ljava/lang/String;I)Z
    .locals 9

    .line 2525
    sget-object v0, Lcom/ibm/icu/text/SimpleDateFormat;->CALENDAR_FIELD_TO_LEVEL:[I

    aget p1, v0, p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 2532
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-ge v1, v5, :cond_7

    .line 2533
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-eq v5, v3, :cond_1

    if-lez v2, :cond_1

    .line 2535
    sget-object v2, Lcom/ibm/icu/text/SimpleDateFormat;->PATTERN_CHAR_TO_LEVEL:[I

    add-int/lit8 v7, v3, -0x40

    aget v2, v2, v7

    if-gt p1, v2, :cond_0

    return v0

    :cond_0
    const/4 v2, 0x0

    :cond_1
    const/16 v7, 0x27

    if-ne v5, v7, :cond_3

    add-int/lit8 v5, v1, 0x1

    .line 2542
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v5, v8, :cond_2

    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-ne v8, v7, :cond_2

    move v1, v5

    goto :goto_1

    :cond_2
    xor-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    if-nez v4, :cond_6

    const/16 v7, 0x61

    if-lt v5, v7, :cond_4

    const/16 v7, 0x7a

    if-le v5, v7, :cond_5

    :cond_4
    const/16 v7, 0x41

    if-lt v5, v7, :cond_6

    const/16 v7, 0x5a

    if-gt v5, v7, :cond_6

    :cond_5
    add-int/lit8 v2, v2, 0x1

    move v3, v5

    :cond_6
    :goto_1
    add-int/2addr v1, v6

    goto :goto_0

    :cond_7
    if-lez v2, :cond_8

    .line 2555
    sget-object p0, Lcom/ibm/icu/text/SimpleDateFormat;->PATTERN_CHAR_TO_LEVEL:[I

    add-int/lit8 v3, v3, -0x40

    aget p0, p0, v3

    if-gt p1, p0, :cond_8

    return v0

    :cond_8
    return v6
.end method

.method private static final isNumeric(CI)Z
    .locals 1

    const-string v0, "MYyudehHmsSDFwWkK"

    .line 1342
    invoke-virtual {v0, p0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    if-gtz p0, :cond_1

    if-nez p0, :cond_0

    const/4 p0, 0x3

    if-ge p1, p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private lowerLevel([Ljava/lang/Object;II)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 2790
    aget-object v0, p1, p2

    instance-of v0, v0, Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 2793
    :cond_0
    aget-object p1, p1, p2

    check-cast p1, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;

    .line 2794
    iget-char p1, p1, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;->type:C

    const/16 p2, 0x41

    const/4 v0, -0x1

    if-gt p2, p1, :cond_1

    const/16 p2, 0x7a

    if-gt p1, p2, :cond_1

    .line 2797
    sget-object p2, Lcom/ibm/icu/text/SimpleDateFormat;->PATTERN_CHAR_TO_LEVEL:[I

    add-int/lit8 v2, p1, -0x40

    aget p2, p2, v2

    goto :goto_0

    :cond_1
    const/4 p2, -0x1

    :goto_0
    if-eq p2, v0, :cond_3

    if-lt p2, p3, :cond_2

    const/4 p1, 0x1

    return p1

    :cond_2
    return v1

    .line 2801
    :cond_3
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Illegal pattern character \'"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string p1, "\' in \""

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x22

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method private parseAmbiguousDatesAsAfter(Ljava/util/Date;)V
    .locals 1

    .line 614
    iput-object p1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->defaultCenturyStart:Ljava/util/Date;

    .line 615
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->calendar:Lcom/ibm/icu/util/Calendar;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 616
    iget-object p1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->calendar:Lcom/ibm/icu/util/Calendar;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/ibm/icu/util/Calendar;->get(I)I

    move-result p1

    iput p1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->defaultCenturyStartYear:I

    return-void
.end method

.method private parseInt(Ljava/lang/String;ILjava/text/ParsePosition;ZLcom/ibm/icu/text/NumberFormat;)Ljava/lang/Number;
    .locals 5

    .line 2202
    invoke-virtual {p3}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    if-eqz p4, :cond_0

    .line 2204
    invoke-virtual {p5, p1, p3}, Lcom/ibm/icu/text/NumberFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Number;

    move-result-object p1

    goto :goto_0

    .line 2207
    :cond_0
    instance-of p4, p5, Lcom/ibm/icu/text/DecimalFormat;

    if-eqz p4, :cond_1

    .line 2208
    move-object p4, p5

    check-cast p4, Lcom/ibm/icu/text/DecimalFormat;

    invoke-virtual {p4}, Lcom/ibm/icu/text/DecimalFormat;->getNegativePrefix()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "\uab00"

    .line 2209
    invoke-virtual {p4, v2}, Lcom/ibm/icu/text/DecimalFormat;->setNegativePrefix(Ljava/lang/String;)V

    .line 2210
    invoke-virtual {p5, p1, p3}, Lcom/ibm/icu/text/NumberFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Number;

    move-result-object p1

    .line 2211
    invoke-virtual {p4, v1}, Lcom/ibm/icu/text/DecimalFormat;->setNegativePrefix(Ljava/lang/String;)V

    goto :goto_0

    .line 2213
    :cond_1
    instance-of p4, p5, Lcom/ibm/icu/impl/DateNumberFormat;

    if-eqz p4, :cond_2

    .line 2215
    move-object v1, p5

    check-cast v1, Lcom/ibm/icu/impl/DateNumberFormat;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/ibm/icu/impl/DateNumberFormat;->setParsePositiveOnly(Z)V

    .line 2217
    :cond_2
    invoke-virtual {p5, p1, p3}, Lcom/ibm/icu/text/NumberFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Number;

    move-result-object p1

    if-eqz p4, :cond_3

    .line 2219
    check-cast p5, Lcom/ibm/icu/impl/DateNumberFormat;

    const/4 p4, 0x0

    invoke-virtual {p5, p4}, Lcom/ibm/icu/impl/DateNumberFormat;->setParsePositiveOnly(Z)V

    :cond_3
    :goto_0
    if-lez p2, :cond_5

    .line 2226
    invoke-virtual {p3}, Ljava/text/ParsePosition;->getIndex()I

    move-result p4

    sub-int/2addr p4, v0

    if-le p4, p2, :cond_5

    .line 2228
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    sub-int/2addr p4, p2

    :goto_1
    if-lez p4, :cond_4

    const-wide/high16 v3, 0x4024000000000000L    # 10.0

    div-double/2addr v1, v3

    add-int/lit8 p4, p4, -0x1

    goto :goto_1

    :cond_4
    add-int/2addr v0, p2

    .line 2234
    invoke-virtual {p3, v0}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 2235
    new-instance p1, Ljava/lang/Integer;

    double-to-int p2, v1

    invoke-direct {p1, p2}, Ljava/lang/Integer;-><init>(I)V

    :cond_5
    return-object p1
.end method

.method private parseInt(Ljava/lang/String;Ljava/text/ParsePosition;ZLcom/ibm/icu/text/NumberFormat;)Ljava/lang/Number;
    .locals 6

    const/4 v2, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    .line 2190
    invoke-direct/range {v0 .. v5}, Lcom/ibm/icu/text/SimpleDateFormat;->parseInt(Ljava/lang/String;ILjava/text/ParsePosition;ZLcom/ibm/icu/text/NumberFormat;)Ljava/lang/Number;

    move-result-object p1

    return-object p1
.end method

.method private processOverrideString(Lcom/ibm/icu/util/ULocale;Ljava/lang/String;)V
    .locals 9

    if-eqz p2, :cond_5

    .line 2839
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    :cond_0
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    :goto_0
    if-eqz v2, :cond_5

    const-string v4, ";"

    .line 2850
    invoke-virtual {p2, v4, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v4

    const/4 v5, -0x1

    if-ne v4, v5, :cond_1

    .line 2853
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v6, 0x0

    goto :goto_1

    :cond_1
    move v6, v2

    move v2, v4

    .line 2858
    :goto_1
    invoke-virtual {p2, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-string v3, "="

    .line 2859
    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    if-ne v3, v5, :cond_2

    const/4 v3, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 v3, v3, 0x1

    .line 2864
    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 2865
    new-instance v5, Ljava/lang/Character;

    invoke-virtual {v2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-direct {v5, v2}, Ljava/lang/Character;-><init>(C)V

    .line 2866
    iget-object v2, p0, Lcom/ibm/icu/text/SimpleDateFormat;->overrideMap:Ljava/util/HashMap;

    invoke-virtual {v2, v5, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v2, v3

    const/4 v3, 0x0

    .line 2870
    :goto_2
    new-instance v5, Lcom/ibm/icu/util/ULocale;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/ibm/icu/util/ULocale;->getBaseName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "@numbers="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v7}, Lcom/ibm/icu/util/ULocale;-><init>(Ljava/lang/String;)V

    .line 2871
    invoke-static {v5, v1}, Lcom/ibm/icu/text/NumberFormat;->createInstance(Lcom/ibm/icu/util/ULocale;I)Lcom/ibm/icu/text/NumberFormat;

    move-result-object v5

    .line 2872
    invoke-virtual {v5, v1}, Lcom/ibm/icu/text/NumberFormat;->setGroupingUsed(Z)V

    if-eqz v3, :cond_3

    .line 2875
    invoke-virtual {p0, v5}, Lcom/ibm/icu/text/SimpleDateFormat;->setNumberFormat(Lcom/ibm/icu/text/NumberFormat;)V

    goto :goto_3

    .line 2879
    :cond_3
    iput-boolean v1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->useLocalZeroPaddingNumberFormat:Z

    .line 2882
    :goto_3
    iget-object v3, p0, Lcom/ibm/icu/text/SimpleDateFormat;->numberFormatters:Ljava/util/HashMap;

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 2883
    iget-object v3, p0, Lcom/ibm/icu/text/SimpleDateFormat;->numberFormatters:Ljava/util/HashMap;

    invoke-virtual {v3, v2, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    add-int/lit8 v3, v4, 0x1

    move v2, v6

    goto :goto_0

    :cond_5
    :goto_4
    return-void
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 2425
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 2428
    iget p1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->serialVersionOnStream:I

    const/4 v0, 0x1

    if-ge p1, v0, :cond_0

    .line 2430
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->defaultCenturyBase:J

    goto :goto_0

    .line 2435
    :cond_0
    iget-object p1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->defaultCenturyStart:Ljava/util/Date;

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/SimpleDateFormat;->parseAmbiguousDatesAsAfter(Ljava/util/Date;)V

    .line 2437
    :goto_0
    iput v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->serialVersionOnStream:I

    .line 2438
    sget-object p1, Lcom/ibm/icu/util/ULocale;->VALID_LOCALE:Lcom/ibm/icu/util/ULocale$Type;

    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/SimpleDateFormat;->getLocale(Lcom/ibm/icu/util/ULocale$Type;)Lcom/ibm/icu/util/ULocale;

    move-result-object p1

    iput-object p1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->locale:Lcom/ibm/icu/util/ULocale;

    if-nez p1, :cond_1

    .line 2443
    sget-object p1, Lcom/ibm/icu/util/ULocale$Category;->FORMAT:Lcom/ibm/icu/util/ULocale$Category;

    invoke-static {p1}, Lcom/ibm/icu/util/ULocale;->getDefault(Lcom/ibm/icu/util/ULocale$Category;)Lcom/ibm/icu/util/ULocale;

    move-result-object p1

    iput-object p1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->locale:Lcom/ibm/icu/util/ULocale;

    .line 2446
    :cond_1
    invoke-direct {p0}, Lcom/ibm/icu/text/SimpleDateFormat;->initLocalZeroPaddingNumberFormat()V

    return-void
.end method

.method private static safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V
    .locals 1

    if-eqz p0, :cond_0

    if-ltz p1, :cond_0

    .line 1123
    array-length v0, p0

    if-ge p1, v0, :cond_0

    .line 1124
    aget-object p0, p0, p1

    invoke-virtual {p2, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_0
    return-void
.end method

.method private translatePattern(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 2247
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 2249
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v2, v4, :cond_5

    .line 2250
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x27

    if-eqz v3, :cond_0

    if-ne v4, v5, :cond_4

    const/4 v3, 0x0

    goto :goto_1

    :cond_0
    if-ne v4, v5, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/16 v5, 0x61

    if-lt v4, v5, :cond_2

    const/16 v5, 0x7a

    if-le v4, v5, :cond_3

    :cond_2
    const/16 v5, 0x41

    if-lt v4, v5, :cond_4

    const/16 v5, 0x5a

    if-gt v4, v5, :cond_4

    .line 2258
    :cond_3
    invoke-virtual {p2, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_4

    .line 2260
    invoke-virtual {p3, v5}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 2266
    :cond_4
    :goto_1
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    if-nez v3, :cond_6

    .line 2271
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2269
    :cond_6
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Unfinished quote in pattern"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method private tzFormat()Lcom/ibm/icu/text/TimeZoneFormat;
    .locals 1

    .line 573
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->tzFormat:Lcom/ibm/icu/text/TimeZoneFormat;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 574
    invoke-direct {p0, v0}, Lcom/ibm/icu/text/SimpleDateFormat;->initializeTimeZoneFormat(Z)V

    .line 576
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->tzFormat:Lcom/ibm/icu/text/TimeZoneFormat;

    return-object v0
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2411
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->defaultCenturyStart:Ljava/util/Date;

    if-nez v0, :cond_0

    .line 2414
    iget-wide v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->defaultCenturyBase:J

    invoke-direct {p0, v0, v1}, Lcom/ibm/icu/text/SimpleDateFormat;->initializeDefaultCenturyStart(J)V

    :cond_0
    const/4 v0, 0x0

    .line 2416
    invoke-direct {p0, v0}, Lcom/ibm/icu/text/SimpleDateFormat;->initializeTimeZoneFormat(Z)V

    .line 2417
    invoke-virtual {p1}, Ljava/io/ObjectOutputStream;->defaultWriteObject()V

    return-void
.end method


# virtual methods
.method public applyLocalizedPattern(Ljava/lang/String;)V
    .locals 2

    .line 2309
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v0, v0, Lcom/ibm/icu/text/DateFormatSymbols;->localPatternChars:Ljava/lang/String;

    const-string v1, "GyMdkHmsSEDFwWahKzYeugAZvcLQqV"

    invoke-direct {p0, p1, v0, v1}, Lcom/ibm/icu/text/SimpleDateFormat;->translatePattern(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    const/4 p1, 0x0

    .line 2312
    invoke-virtual {p0, p1, p1}, Lcom/ibm/icu/text/SimpleDateFormat;->setLocale(Lcom/ibm/icu/util/ULocale;Lcom/ibm/icu/util/ULocale;)V

    return-void
.end method

.method public applyPattern(Ljava/lang/String;)V
    .locals 0

    .line 2298
    iput-object p1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    const/4 p1, 0x0

    .line 2299
    invoke-virtual {p0, p1, p1}, Lcom/ibm/icu/text/SimpleDateFormat;->setLocale(Lcom/ibm/icu/util/ULocale;Lcom/ibm/icu/util/ULocale;)V

    .line 2301
    iput-object p1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->patternItems:[Ljava/lang/Object;

    return-void
.end method

.method public clone()Ljava/lang/Object;
    .locals 2

    .line 2379
    invoke-super {p0}, Lcom/ibm/icu/text/DateFormat;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/text/SimpleDateFormat;

    .line 2380
    iget-object v1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    invoke-virtual {v1}, Lcom/ibm/icu/text/DateFormatSymbols;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ibm/icu/text/DateFormatSymbols;

    iput-object v1, v0, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 2401
    invoke-super {p0, p1}, Lcom/ibm/icu/text/DateFormat;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 2402
    :cond_0
    check-cast p1, Lcom/ibm/icu/text/SimpleDateFormat;

    .line 2403
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    iget-object v2, p1, Lcom/ibm/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object p1, p1, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/text/DateFormatSymbols;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public format(Lcom/ibm/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;
    .locals 4

    .line 689
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->calendar:Lcom/ibm/icu/util/Calendar;

    const/4 v1, 0x0

    if-eq p1, v0, :cond_0

    invoke-virtual {p1}, Lcom/ibm/icu/util/Calendar;->getType()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/ibm/icu/text/SimpleDateFormat;->calendar:Lcom/ibm/icu/util/Calendar;

    invoke-virtual {v2}, Lcom/ibm/icu/util/Calendar;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 693
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->calendar:Lcom/ibm/icu/util/Calendar;

    invoke-virtual {p1}, Lcom/ibm/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/ibm/icu/util/Calendar;->setTimeInMillis(J)V

    .line 694
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->calendar:Lcom/ibm/icu/util/Calendar;

    invoke-virtual {v0}, Lcom/ibm/icu/util/Calendar;->getTimeZone()Lcom/ibm/icu/util/TimeZone;

    move-result-object v0

    .line 695
    iget-object v2, p0, Lcom/ibm/icu/text/SimpleDateFormat;->calendar:Lcom/ibm/icu/util/Calendar;

    invoke-virtual {p1}, Lcom/ibm/icu/util/Calendar;->getTimeZone()Lcom/ibm/icu/util/TimeZone;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/ibm/icu/util/Calendar;->setTimeZone(Lcom/ibm/icu/util/TimeZone;)V

    .line 696
    iget-object p1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->calendar:Lcom/ibm/icu/util/Calendar;

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 698
    :goto_0
    invoke-direct {p0, p1, p2, p3, v1}, Lcom/ibm/icu/text/SimpleDateFormat;->format(Lcom/ibm/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Ljava/util/List;)Ljava/lang/StringBuffer;

    move-result-object p1

    if-eqz v0, :cond_1

    .line 701
    iget-object p2, p0, Lcom/ibm/icu/text/SimpleDateFormat;->calendar:Lcom/ibm/icu/util/Calendar;

    invoke-virtual {p2, v0}, Lcom/ibm/icu/util/Calendar;->setTimeZone(Lcom/ibm/icu/util/TimeZone;)V

    :cond_1
    return-object p1
.end method

.method public formatToCharacterIterator(Ljava/lang/Object;)Ljava/text/AttributedCharacterIterator;
    .locals 5

    .line 2459
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->calendar:Lcom/ibm/icu/util/Calendar;

    .line 2460
    instance-of v1, p1, Lcom/ibm/icu/util/Calendar;

    if-eqz v1, :cond_0

    .line 2461
    move-object v0, p1

    check-cast v0, Lcom/ibm/icu/util/Calendar;

    goto :goto_0

    .line 2462
    :cond_0
    instance-of v1, p1, Ljava/util/Date;

    if-eqz v1, :cond_1

    .line 2463
    iget-object v1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->calendar:Lcom/ibm/icu/util/Calendar;

    check-cast p1, Ljava/util/Date;

    invoke-virtual {v1, p1}, Lcom/ibm/icu/util/Calendar;->setTime(Ljava/util/Date;)V

    goto :goto_0

    .line 2464
    :cond_1
    instance-of v1, p1, Ljava/lang/Number;

    if-eqz v1, :cond_3

    .line 2465
    iget-object v1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->calendar:Lcom/ibm/icu/util/Calendar;

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/ibm/icu/util/Calendar;->setTimeInMillis(J)V

    .line 2469
    :goto_0
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    .line 2470
    new-instance v1, Ljava/text/FieldPosition;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ljava/text/FieldPosition;-><init>(I)V

    .line 2471
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 2472
    invoke-direct {p0, v0, p1, v1, v3}, Lcom/ibm/icu/text/SimpleDateFormat;->format(Lcom/ibm/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Ljava/util/List;)Ljava/lang/StringBuffer;

    .line 2474
    new-instance v0, Ljava/text/AttributedString;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/text/AttributedString;-><init>(Ljava/lang/String;)V

    .line 2477
    :goto_1
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result p1

    if-ge v2, p1, :cond_2

    .line 2478
    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/text/FieldPosition;

    .line 2479
    invoke-virtual {p1}, Ljava/text/FieldPosition;->getFieldAttribute()Ljava/text/Format$Field;

    move-result-object v1

    .line 2480
    invoke-virtual {p1}, Ljava/text/FieldPosition;->getBeginIndex()I

    move-result v4

    invoke-virtual {p1}, Ljava/text/FieldPosition;->getEndIndex()I

    move-result p1

    invoke-virtual {v0, v1, v1, v4, p1}, Ljava/text/AttributedString;->addAttribute(Ljava/text/AttributedCharacterIterator$Attribute;Ljava/lang/Object;II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 2483
    :cond_2
    invoke-virtual {v0}, Ljava/text/AttributedString;->getIterator()Ljava/text/AttributedCharacterIterator;

    move-result-object p1

    return-object p1

    .line 2467
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Cannot format given Object as a Date"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method public get2DigitYearStart()Ljava/util/Date;
    .locals 1

    .line 670
    invoke-direct {p0}, Lcom/ibm/icu/text/SimpleDateFormat;->getDefaultCenturyStart()Ljava/util/Date;

    move-result-object v0

    return-object v0
.end method

.method public getDateFormatSymbols()Lcom/ibm/icu/text/DateFormatSymbols;
    .locals 1

    .line 2323
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    invoke-virtual {v0}, Lcom/ibm/icu/text/DateFormatSymbols;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/text/DateFormatSymbols;

    return-object v0
.end method

.method getLocale()Lcom/ibm/icu/util/ULocale;
    .locals 1

    .line 2494
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->locale:Lcom/ibm/icu/util/ULocale;

    return-object v0
.end method

.method protected getNumberFormat(C)Lcom/ibm/icu/text/NumberFormat;
    .locals 1

    .line 2819
    new-instance v0, Ljava/lang/Character;

    invoke-direct {v0, p1}, Ljava/lang/Character;-><init>(C)V

    .line 2820
    iget-object p1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->overrideMap:Ljava/util/HashMap;

    if-eqz p1, :cond_0

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2821
    iget-object p1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->overrideMap:Ljava/util/HashMap;

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2822
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->numberFormatters:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ibm/icu/text/NumberFormat;

    return-object p1

    .line 2825
    :cond_0
    iget-object p1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->numberFormat:Lcom/ibm/icu/text/NumberFormat;

    return-object p1
.end method

.method protected getSymbols()Lcom/ibm/icu/text/DateFormatSymbols;
    .locals 1

    .line 2341
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    return-object v0
.end method

.method public getTimeZoneFormat()Lcom/ibm/icu/text/TimeZoneFormat;
    .locals 1

    .line 2354
    invoke-direct {p0}, Lcom/ibm/icu/text/SimpleDateFormat;->tzFormat()Lcom/ibm/icu/text/TimeZoneFormat;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ibm/icu/text/TimeZoneFormat;->freeze()Lcom/ibm/icu/text/TimeZoneFormat;

    move-result-object v0

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 2391
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public final intervalFormatByAlgorithm(Lcom/ibm/icu/util/Calendar;Lcom/ibm/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    move-object/from16 v8, p0

    move-object/from16 v0, p1

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    move-object/from16 v11, p4

    .line 2589
    invoke-virtual/range {p1 .. p2}, Lcom/ibm/icu/util/Calendar;->isEquivalentTo(Lcom/ibm/icu/util/Calendar;)Z

    move-result v1

    if-eqz v1, :cond_16

    .line 2593
    invoke-direct/range {p0 .. p0}, Lcom/ibm/icu/text/SimpleDateFormat;->getPatternItems()[Ljava/lang/Object;

    move-result-object v12

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 2600
    :goto_0
    :try_start_0
    array-length v3, v12

    const/4 v4, -0x1

    if-ge v2, v3, :cond_1

    .line 2601
    invoke-direct {v8, v0, v9, v12, v2}, Lcom/ibm/icu/text/SimpleDateFormat;->diffCalFieldValue(Lcom/ibm/icu/util/Calendar;Lcom/ibm/icu/util/Calendar;[Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, -0x1

    :goto_1
    if-ne v2, v4, :cond_2

    .line 2609
    invoke-virtual {v8, v0, v10, v11}, Lcom/ibm/icu/text/SimpleDateFormat;->format(Lcom/ibm/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;

    move-result-object v0

    return-object v0

    .line 2613
    :cond_2
    array-length v3, v12

    add-int/lit8 v3, v3, -0x1

    :goto_2
    if-lt v3, v2, :cond_4

    .line 2614
    invoke-direct {v8, v0, v9, v12, v3}, Lcom/ibm/icu/text/SimpleDateFormat;->diffCalFieldValue(Lcom/ibm/icu/util/Calendar;Lcom/ibm/icu/util/Calendar;[Ljava/lang/Object;I)Z

    move-result v5
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v5, :cond_3

    goto :goto_3

    :cond_3
    add-int/lit8 v3, v3, -0x1

    goto :goto_2

    :cond_4
    const/4 v3, -0x1

    :goto_3
    const-string v13, " \u2013 "

    if-nez v2, :cond_5

    .line 2624
    array-length v5, v12

    add-int/lit8 v5, v5, -0x1

    if-ne v3, v5, :cond_5

    .line 2625
    invoke-virtual {v8, v0, v10, v11}, Lcom/ibm/icu/text/SimpleDateFormat;->format(Lcom/ibm/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;

    .line 2626
    invoke-virtual {v10, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 2627
    invoke-virtual {v8, v9, v10, v11}, Lcom/ibm/icu/text/SimpleDateFormat;->format(Lcom/ibm/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;

    return-object v10

    :cond_5
    const/16 v5, 0x3e8

    move v6, v2

    :goto_4
    if-gt v6, v3, :cond_a

    .line 2635
    aget-object v7, v12, v6

    instance-of v7, v7, Ljava/lang/String;

    if-eqz v7, :cond_6

    goto :goto_6

    .line 2638
    :cond_6
    aget-object v7, v12, v6

    check-cast v7, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;

    .line 2639
    iget-char v7, v7, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;->type:C

    const/16 v14, 0x41

    if-gt v14, v7, :cond_7

    const/16 v14, 0x7a

    if-gt v7, v14, :cond_7

    .line 2642
    sget-object v14, Lcom/ibm/icu/text/SimpleDateFormat;->PATTERN_CHAR_TO_LEVEL:[I

    add-int/lit8 v15, v7, -0x40

    aget v14, v14, v15

    goto :goto_5

    :cond_7
    const/4 v14, -0x1

    :goto_5
    if-eq v14, v4, :cond_9

    if-ge v14, v5, :cond_8

    move v5, v14

    :cond_8
    :goto_6
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 2646
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Illegal pattern character \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, "\' in \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v8, Lcom/ibm/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x22

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a
    const/4 v4, 0x0

    :goto_7
    if-ge v4, v2, :cond_c

    .line 2661
    :try_start_1
    invoke-direct {v8, v12, v4, v5}, Lcom/ibm/icu/text/SimpleDateFormat;->lowerLevel([Ljava/lang/Object;II)Z

    move-result v6

    if-eqz v6, :cond_b

    move v14, v4

    goto :goto_8

    :cond_b
    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    :cond_c
    move v14, v2

    .line 2668
    :goto_8
    array-length v2, v12

    add-int/lit8 v2, v2, -0x1

    :goto_9
    if-le v2, v3, :cond_e

    .line 2669
    invoke-direct {v8, v12, v2, v5}, Lcom/ibm/icu/text/SimpleDateFormat;->lowerLevel([Ljava/lang/Object;II)Z

    move-result v4
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0

    if-eqz v4, :cond_d

    move v15, v2

    goto :goto_a

    :cond_d
    add-int/lit8 v2, v2, -0x1

    goto :goto_9

    :cond_e
    move v15, v3

    :goto_a
    if-nez v14, :cond_f

    .line 2680
    array-length v2, v12

    add-int/lit8 v2, v2, -0x1

    if-ne v15, v2, :cond_f

    .line 2681
    invoke-virtual {v8, v0, v10, v11}, Lcom/ibm/icu/text/SimpleDateFormat;->format(Lcom/ibm/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;

    .line 2682
    invoke-virtual {v10, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 2683
    invoke-virtual {v8, v9, v10, v11}, Lcom/ibm/icu/text/SimpleDateFormat;->format(Lcom/ibm/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;

    return-object v10

    .line 2690
    :cond_f
    invoke-virtual {v11, v1}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    .line 2691
    invoke-virtual {v11, v1}, Ljava/text/FieldPosition;->setEndIndex(I)V

    const/4 v7, 0x0

    :goto_b
    if-gt v7, v15, :cond_12

    .line 2695
    aget-object v1, v12, v7

    instance-of v1, v1, Ljava/lang/String;

    if-eqz v1, :cond_10

    .line 2696
    aget-object v1, v12, v7

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move/from16 v16, v7

    goto :goto_c

    .line 2698
    :cond_10
    aget-object v1, v12, v7

    check-cast v1, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;

    .line 2699
    iget-boolean v2, v8, Lcom/ibm/icu/text/SimpleDateFormat;->useFastFormat:Z

    if-eqz v2, :cond_11

    .line 2700
    iget-char v3, v1, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;->type:C

    iget v4, v1, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;->length:I

    invoke-virtual/range {p3 .. p3}, Ljava/lang/StringBuffer;->length()I

    move-result v5

    move-object/from16 v1, p0

    move-object/from16 v2, p3

    move-object/from16 v6, p4

    move/from16 v16, v7

    move-object/from16 v7, p1

    invoke-virtual/range {v1 .. v7}, Lcom/ibm/icu/text/SimpleDateFormat;->subFormat(Ljava/lang/StringBuffer;CIILjava/text/FieldPosition;Lcom/ibm/icu/util/Calendar;)V

    goto :goto_c

    :cond_11
    move/from16 v16, v7

    .line 2703
    iget-char v2, v1, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;->type:C

    iget v3, v1, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;->length:I

    invoke-virtual/range {p3 .. p3}, Ljava/lang/StringBuffer;->length()I

    move-result v4

    iget-object v6, v8, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    move-object/from16 v1, p0

    move-object/from16 v5, p4

    move-object/from16 v7, p1

    invoke-virtual/range {v1 .. v7}, Lcom/ibm/icu/text/SimpleDateFormat;->subFormat(CIILjava/text/FieldPosition;Lcom/ibm/icu/text/DateFormatSymbols;Lcom/ibm/icu/util/Calendar;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_c
    add-int/lit8 v7, v16, 0x1

    goto :goto_b

    .line 2709
    :cond_12
    invoke-virtual {v10, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 2712
    :goto_d
    array-length v0, v12

    if-ge v14, v0, :cond_15

    .line 2713
    aget-object v0, v12, v14

    instance-of v0, v0, Ljava/lang/String;

    if-eqz v0, :cond_13

    .line 2714
    aget-object v0, v12, v14

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_e

    .line 2716
    :cond_13
    aget-object v0, v12, v14

    check-cast v0, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;

    .line 2717
    iget-boolean v1, v8, Lcom/ibm/icu/text/SimpleDateFormat;->useFastFormat:Z

    if-eqz v1, :cond_14

    .line 2718
    iget-char v3, v0, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;->type:C

    iget v4, v0, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;->length:I

    invoke-virtual/range {p3 .. p3}, Ljava/lang/StringBuffer;->length()I

    move-result v5

    move-object/from16 v1, p0

    move-object/from16 v2, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p2

    invoke-virtual/range {v1 .. v7}, Lcom/ibm/icu/text/SimpleDateFormat;->subFormat(Ljava/lang/StringBuffer;CIILjava/text/FieldPosition;Lcom/ibm/icu/util/Calendar;)V

    goto :goto_e

    .line 2720
    :cond_14
    iget-char v2, v0, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;->type:C

    iget v3, v0, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;->length:I

    invoke-virtual/range {p3 .. p3}, Ljava/lang/StringBuffer;->length()I

    move-result v4

    iget-object v6, v8, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    move-object/from16 v1, p0

    move-object/from16 v5, p4

    move-object/from16 v7, p2

    invoke-virtual/range {v1 .. v7}, Lcom/ibm/icu/text/SimpleDateFormat;->subFormat(CIILjava/text/FieldPosition;Lcom/ibm/icu/text/DateFormatSymbols;Lcom/ibm/icu/util/Calendar;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_e
    add-int/lit8 v14, v14, 0x1

    goto :goto_d

    :cond_15
    return-object v10

    :catch_0
    move-exception v0

    .line 2675
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :catch_1
    move-exception v0

    .line 2620
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 2590
    :cond_16
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "can not format on two different calendars"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_10

    :goto_f
    throw v0

    :goto_10
    goto :goto_f
.end method

.method isFieldUnitIgnored(I)Z
    .locals 1

    .line 2510
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/ibm/icu/text/SimpleDateFormat;->isFieldUnitIgnored(Ljava/lang/String;I)Z

    move-result p1

    return p1
.end method

.method protected matchQuarterString(Ljava/lang/String;II[Ljava/lang/String;Lcom/ibm/icu/util/Calendar;)I
    .locals 13

    move v6, p2

    move-object/from16 v7, p4

    .line 1770
    array-length v8, v7

    const/4 v0, 0x0

    const/4 v1, -0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, -0x1

    :goto_0
    if-ge v9, v8, :cond_1

    .line 1778
    aget-object v0, v7, v9

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v12

    if-le v12, v10, :cond_0

    const/4 v1, 0x1

    .line 1781
    aget-object v3, v7, v9

    const/4 v4, 0x0

    move-object v0, p1

    move v2, p2

    move v5, v12

    invoke-virtual/range {v0 .. v5}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v0

    if-eqz v0, :cond_0

    move v11, v9

    move v10, v12

    :cond_0
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_1
    if-ltz v11, :cond_2

    mul-int/lit8 v11, v11, 0x3

    move/from16 v0, p3

    move-object/from16 v1, p5

    .line 1789
    invoke-virtual {v1, v0, v11}, Lcom/ibm/icu/util/Calendar;->set(II)V

    add-int v0, v6, v10

    return v0

    :cond_2
    neg-int v0, v6

    return v0
.end method

.method protected matchString(Ljava/lang/String;II[Ljava/lang/String;Lcom/ibm/icu/util/Calendar;)I
    .locals 14

    move/from16 v6, p2

    move/from16 v7, p3

    move-object/from16 v8, p4

    .line 1721
    array-length v9, v8

    const/4 v0, 0x0

    const/4 v1, 0x7

    if-ne v7, v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const/4 v2, -0x1

    move v11, v1

    const/4 v10, 0x0

    const/4 v12, -0x1

    :goto_1
    if-ge v11, v9, :cond_2

    .line 1732
    aget-object v0, v8, v11

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v13

    if-le v13, v10, :cond_1

    const/4 v1, 0x1

    .line 1735
    aget-object v3, v8, v11

    const/4 v4, 0x0

    move-object v0, p1

    move/from16 v2, p2

    move v5, v13

    invoke-virtual/range {v0 .. v5}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v0

    if-eqz v0, :cond_1

    move v12, v11

    move v10, v13

    :cond_1
    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    :cond_2
    if-ltz v12, :cond_3

    move-object/from16 v0, p5

    .line 1744
    invoke-virtual {v0, v7, v12}, Lcom/ibm/icu/util/Calendar;->set(II)V

    add-int v0, v6, v10

    return v0

    :cond_3
    neg-int v0, v6

    return v0
.end method

.method public parse(Ljava/lang/String;Lcom/ibm/icu/util/Calendar;Ljava/text/ParsePosition;)V
    .locals 26

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p3

    .line 1355
    iget-object v0, v9, Lcom/ibm/icu/text/SimpleDateFormat;->calendar:Lcom/ibm/icu/util/Calendar;

    move-object/from16 v1, p2

    if-eq v1, v0, :cond_0

    invoke-virtual/range {p2 .. p2}, Lcom/ibm/icu/util/Calendar;->getType()Ljava/lang/String;

    move-result-object v0

    iget-object v2, v9, Lcom/ibm/icu/text/SimpleDateFormat;->calendar:Lcom/ibm/icu/util/Calendar;

    invoke-virtual {v2}, Lcom/ibm/icu/util/Calendar;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1359
    iget-object v0, v9, Lcom/ibm/icu/text/SimpleDateFormat;->calendar:Lcom/ibm/icu/util/Calendar;

    invoke-virtual/range {p2 .. p2}, Lcom/ibm/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/ibm/icu/util/Calendar;->setTimeInMillis(J)V

    .line 1360
    iget-object v0, v9, Lcom/ibm/icu/text/SimpleDateFormat;->calendar:Lcom/ibm/icu/util/Calendar;

    invoke-virtual {v0}, Lcom/ibm/icu/util/Calendar;->getTimeZone()Lcom/ibm/icu/util/TimeZone;

    move-result-object v0

    .line 1361
    iget-object v2, v9, Lcom/ibm/icu/text/SimpleDateFormat;->calendar:Lcom/ibm/icu/util/Calendar;

    invoke-virtual/range {p2 .. p2}, Lcom/ibm/icu/util/Calendar;->getTimeZone()Lcom/ibm/icu/util/TimeZone;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/ibm/icu/util/Calendar;->setTimeZone(Lcom/ibm/icu/util/TimeZone;)V

    .line 1363
    iget-object v2, v9, Lcom/ibm/icu/text/SimpleDateFormat;->calendar:Lcom/ibm/icu/util/Calendar;

    move-object v15, v0

    move-object v14, v1

    move-object v13, v2

    goto :goto_0

    :cond_0
    move-object v13, v1

    const/4 v14, 0x0

    const/4 v15, 0x0

    .line 1366
    :goto_0
    invoke-virtual/range {p3 .. p3}, Ljava/text/ParsePosition;->getIndex()I

    move-result v8

    const/4 v7, 0x0

    .line 1370
    iput v7, v9, Lcom/ibm/icu/text/SimpleDateFormat;->tztype:I

    const/4 v6, 0x1

    new-array v5, v6, [Z

    aput-boolean v7, v5, v7

    .line 1380
    invoke-direct/range {p0 .. p0}, Lcom/ibm/icu/text/SimpleDateFormat;->getPatternItems()[Ljava/lang/Object;

    move-result-object v4

    const/4 v3, -0x1

    move v2, v8

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    .line 1382
    :goto_1
    array-length v6, v4

    if-ge v1, v6, :cond_14

    .line 1383
    aget-object v6, v4, v1

    instance-of v6, v6, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;

    if-eqz v6, :cond_d

    .line 1385
    aget-object v6, v4, v1

    check-cast v6, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;

    .line 1386
    iget-boolean v7, v6, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;->isNumeric:Z

    if-eqz v7, :cond_1

    if-ne v0, v3, :cond_1

    add-int/lit8 v7, v1, 0x1

    .line 1396
    array-length v12, v4

    if-ge v7, v12, :cond_1

    aget-object v12, v4, v7

    instance-of v12, v12, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;

    if-eqz v12, :cond_1

    aget-object v7, v4, v7

    check-cast v7, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;

    iget-boolean v7, v7, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;->isNumeric:Z

    if-eqz v7, :cond_1

    .line 1401
    iget v0, v6, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;->length:I

    move/from16 v16, v0

    move v12, v1

    move/from16 v17, v2

    goto :goto_2

    :cond_1
    move v12, v0

    :goto_2
    if-eq v12, v3, :cond_6

    .line 1408
    iget v0, v6, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;->length:I

    if-ne v12, v1, :cond_2

    move/from16 v7, v16

    goto :goto_3

    :cond_2
    move v7, v0

    .line 1414
    :goto_3
    iget-char v6, v6, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;->type:C

    const/16 v20, 0x1

    const/16 v21, 0x0

    move-object/from16 v0, p0

    move/from16 v22, v1

    move-object/from16 v1, p1

    const/16 v23, -0x1

    move v3, v6

    move-object v6, v4

    move v4, v7

    move-object/from16 v24, v5

    move/from16 v5, v20

    move-object v7, v6

    move/from16 v6, v21

    move-object/from16 v25, v7

    move-object/from16 v7, v24

    move/from16 v18, v12

    move v12, v8

    move-object v8, v13

    invoke-virtual/range {v0 .. v8}, Lcom/ibm/icu/text/SimpleDateFormat;->subParse(Ljava/lang/String;ICIZZ[ZLcom/ibm/icu/util/Calendar;)I

    move-result v2

    if-gez v2, :cond_5

    add-int/lit8 v16, v16, -0x1

    if-nez v16, :cond_4

    .line 1424
    invoke-virtual {v11, v12}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1425
    invoke-virtual {v11, v2}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    if-eqz v15, :cond_3

    .line 1427
    iget-object v0, v9, Lcom/ibm/icu/text/SimpleDateFormat;->calendar:Lcom/ibm/icu/util/Calendar;

    invoke-virtual {v0, v15}, Lcom/ibm/icu/util/Calendar;->setTimeZone(Lcom/ibm/icu/util/TimeZone;)V

    :cond_3
    return-void

    :cond_4
    move v8, v12

    move/from16 v2, v17

    move/from16 v0, v18

    move v1, v0

    move-object/from16 v5, v24

    move-object/from16 v4, v25

    goto/16 :goto_e

    :cond_5
    move-object/from16 p2, v14

    move/from16 v3, v18

    move/from16 v1, v22

    move-object/from16 v0, v25

    goto/16 :goto_8

    :cond_6
    move/from16 v22, v1

    move-object/from16 v25, v4

    move-object/from16 v24, v5

    move v12, v8

    const/16 v23, -0x1

    .line 1441
    iget-char v3, v6, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;->type:C

    iget v4, v6, Lcom/ibm/icu/text/SimpleDateFormat$PatternItem;->length:I

    const/4 v5, 0x0

    const/4 v6, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v8, v2

    move-object/from16 v7, v24

    move-object/from16 p2, v14

    move v14, v8

    move-object v8, v13

    invoke-virtual/range {v0 .. v8}, Lcom/ibm/icu/text/SimpleDateFormat;->subParse(Ljava/lang/String;ICIZZ[ZLcom/ibm/icu/util/Calendar;)I

    move-result v2

    if-gez v2, :cond_c

    const/16 v0, -0x7d00

    if-ne v2, v0, :cond_a

    add-int/lit8 v1, v22, 0x1

    move-object/from16 v0, v25

    .line 1449
    array-length v2, v0

    if-ge v1, v2, :cond_9

    .line 1452
    aget-object v2, v0, v1

    check-cast v2, Ljava/lang/String;

    .line 1453
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v7, 0x0

    :goto_4
    if-ge v7, v3, :cond_7

    .line 1460
    invoke-virtual {v2, v7}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 1461
    invoke-static {v4}, Lcom/ibm/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result v4

    if-eqz v4, :cond_7

    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    :cond_7
    if-ne v7, v3, :cond_8

    goto :goto_5

    :cond_8
    move/from16 v1, v22

    :goto_5
    move v2, v14

    goto :goto_7

    :cond_9
    move v2, v14

    goto :goto_6

    .line 1474
    :cond_a
    invoke-virtual {v11, v12}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1475
    invoke-virtual {v11, v14}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    if-eqz v15, :cond_b

    .line 1477
    iget-object v0, v9, Lcom/ibm/icu/text/SimpleDateFormat;->calendar:Lcom/ibm/icu/util/Calendar;

    invoke-virtual {v0, v15}, Lcom/ibm/icu/util/Calendar;->setTimeZone(Lcom/ibm/icu/util/TimeZone;)V

    :cond_b
    return-void

    :cond_c
    move-object/from16 v0, v25

    :goto_6
    move/from16 v1, v22

    :goto_7
    const/4 v3, -0x1

    :goto_8
    const/4 v4, 0x1

    goto/16 :goto_d

    :cond_d
    move/from16 v22, v1

    move-object v0, v4

    move-object/from16 v24, v5

    move v12, v8

    move-object/from16 p2, v14

    const/16 v23, -0x1

    move v14, v2

    .line 1488
    aget-object v1, v0, v22

    check-cast v1, Ljava/lang/String;

    .line 1489
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    .line 1490
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v7, 0x0

    :goto_9
    if-ge v7, v2, :cond_11

    if-ge v14, v3, :cond_11

    .line 1493
    invoke-virtual {v1, v7}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 1494
    invoke-virtual {v10, v14}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 1495
    invoke-static {v4}, Lcom/ibm/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result v6

    if-eqz v6, :cond_f

    invoke-static {v5}, Lcom/ibm/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result v6

    if-eqz v6, :cond_f

    :goto_a
    add-int/lit8 v4, v7, 0x1

    if-ge v4, v2, :cond_e

    .line 1499
    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Lcom/ibm/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result v5

    if-eqz v5, :cond_e

    move v7, v4

    goto :goto_a

    :cond_e
    :goto_b
    add-int/lit8 v4, v14, 0x1

    if-ge v4, v3, :cond_10

    .line 1503
    invoke-virtual {v10, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Lcom/ibm/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result v5

    if-eqz v5, :cond_10

    move v14, v4

    goto :goto_b

    :cond_f
    if-eq v4, v5, :cond_10

    goto :goto_c

    :cond_10
    const/4 v4, 0x1

    add-int/2addr v7, v4

    add-int/2addr v14, v4

    goto :goto_9

    :cond_11
    :goto_c
    const/4 v4, 0x1

    if-eq v7, v2, :cond_13

    .line 1515
    invoke-virtual {v11, v12}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1516
    invoke-virtual {v11, v14}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    if-eqz v15, :cond_12

    .line 1518
    iget-object v0, v9, Lcom/ibm/icu/text/SimpleDateFormat;->calendar:Lcom/ibm/icu/util/Calendar;

    invoke-virtual {v0, v15}, Lcom/ibm/icu/util/Calendar;->setTimeZone(Lcom/ibm/icu/util/TimeZone;)V

    :cond_12
    return-void

    :cond_13
    move v2, v14

    move/from16 v1, v22

    const/4 v3, -0x1

    :goto_d
    add-int/2addr v1, v4

    move-object/from16 v14, p2

    move-object v4, v0

    move v0, v3

    move v8, v12

    move-object/from16 v5, v24

    :goto_e
    const/4 v3, -0x1

    const/4 v7, 0x0

    goto/16 :goto_1

    :cond_14
    move-object/from16 v24, v5

    move v12, v8

    move-object/from16 p2, v14

    const/4 v4, 0x1

    move v14, v2

    .line 1530
    invoke-virtual {v11, v14}, Ljava/text/ParsePosition;->setIndex(I)V

    const/4 v0, 0x0

    .line 1555
    :try_start_0
    aget-boolean v1, v24, v0

    if-nez v1, :cond_15

    iget v1, v9, Lcom/ibm/icu/text/SimpleDateFormat;->tztype:I

    if-eqz v1, :cond_29

    .line 1561
    :cond_15
    aget-boolean v1, v24, v0

    if-eqz v1, :cond_16

    .line 1562
    invoke-virtual {v13}, Lcom/ibm/icu/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ibm/icu/util/Calendar;

    .line 1563
    invoke-virtual {v1}, Lcom/ibm/icu/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v1

    .line 1564
    invoke-direct/range {p0 .. p0}, Lcom/ibm/icu/text/SimpleDateFormat;->getDefaultCenturyStart()Ljava/util/Date;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v1

    if-eqz v1, :cond_16

    .line 1566
    invoke-direct/range {p0 .. p0}, Lcom/ibm/icu/text/SimpleDateFormat;->getDefaultCenturyStartYear()I

    move-result v1

    add-int/lit8 v1, v1, 0x64

    invoke-virtual {v13, v4, v1}, Lcom/ibm/icu/util/Calendar;->set(II)V

    .line 1569
    :cond_16
    iget v1, v9, Lcom/ibm/icu/text/SimpleDateFormat;->tztype:I

    if-eqz v1, :cond_29

    .line 1570
    invoke-virtual {v13}, Lcom/ibm/icu/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ibm/icu/util/Calendar;

    .line 1571
    invoke-virtual {v1}, Lcom/ibm/icu/util/Calendar;->getTimeZone()Lcom/ibm/icu/util/TimeZone;

    move-result-object v2

    .line 1573
    instance-of v3, v2, Lcom/ibm/icu/util/BasicTimeZone;

    if-eqz v3, :cond_17

    .line 1574
    move-object v3, v2

    check-cast v3, Lcom/ibm/icu/util/BasicTimeZone;

    goto :goto_f

    :cond_17
    const/4 v3, 0x0

    :goto_f
    const/16 v5, 0xf

    .line 1578
    invoke-virtual {v1, v5, v0}, Lcom/ibm/icu/util/Calendar;->set(II)V

    const/16 v6, 0x10

    .line 1579
    invoke-virtual {v1, v6, v0}, Lcom/ibm/icu/util/Calendar;->set(II)V

    .line 1580
    invoke-virtual {v1}, Lcom/ibm/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v7

    const/4 v1, 0x2

    new-array v10, v1, [I

    if-eqz v3, :cond_19

    .line 1586
    iget v1, v9, Lcom/ibm/icu/text/SimpleDateFormat;->tztype:I

    if-ne v1, v4, :cond_18

    const/16 v19, 0x1

    const/16 v20, 0x1

    move-object/from16 v16, v3

    move-wide/from16 v17, v7

    move-object/from16 v21, v10

    .line 1587
    invoke-virtual/range {v16 .. v21}, Lcom/ibm/icu/util/BasicTimeZone;->getOffsetFromLocal(JII[I)V

    goto :goto_10

    :cond_18
    const/16 v19, 0x3

    const/16 v20, 0x3

    move-object/from16 v16, v3

    move-wide/from16 v17, v7

    move-object/from16 v21, v10

    .line 1590
    invoke-virtual/range {v16 .. v21}, Lcom/ibm/icu/util/BasicTimeZone;->getOffsetFromLocal(JII[I)V

    goto :goto_10

    .line 1596
    :cond_19
    invoke-virtual {v2, v7, v8, v4, v10}, Lcom/ibm/icu/util/TimeZone;->getOffset(JZ[I)V

    .line 1598
    iget v6, v9, Lcom/ibm/icu/text/SimpleDateFormat;->tztype:I

    if-ne v6, v4, :cond_1a

    aget v6, v10, v4

    if-nez v6, :cond_1b

    :cond_1a
    iget v6, v9, Lcom/ibm/icu/text/SimpleDateFormat;->tztype:I

    if-ne v6, v1, :cond_1c

    aget v1, v10, v4

    if-nez v1, :cond_1c

    :cond_1b
    const-wide/32 v16, 0x5265c00

    sub-long v5, v7, v16

    .line 1605
    invoke-virtual {v2, v5, v6, v4, v10}, Lcom/ibm/icu/util/TimeZone;->getOffset(JZ[I)V

    .line 1611
    :cond_1c
    :goto_10
    aget v5, v10, v4

    .line 1612
    iget v6, v9, Lcom/ibm/icu/text/SimpleDateFormat;->tztype:I

    if-ne v6, v4, :cond_1d

    .line 1613
    aget v2, v10, v4

    if-eqz v2, :cond_27

    const/4 v7, 0x0

    goto/16 :goto_17

    .line 1618
    :cond_1d
    aget v6, v10, v4

    if-nez v6, :cond_27

    if-eqz v3, :cond_26

    .line 1620
    aget v2, v10, v0

    int-to-long v5, v2

    add-long/2addr v7, v5

    move-wide v5, v7

    const/4 v2, 0x0

    .line 1628
    :cond_1e
    invoke-virtual {v3, v5, v6, v4}, Lcom/ibm/icu/util/BasicTimeZone;->getPreviousTransition(JZ)Lcom/ibm/icu/util/TimeZoneTransition;

    move-result-object v16

    if-nez v16, :cond_1f

    :goto_11
    move/from16 v18, v2

    move-wide v1, v7

    const/4 v4, 0x0

    goto :goto_12

    .line 1632
    :cond_1f
    invoke-virtual/range {v16 .. v16}, Lcom/ibm/icu/util/TimeZoneTransition;->getTime()J

    move-result-wide v5

    const-wide/16 v17, 0x1

    sub-long v5, v5, v17

    .line 1633
    invoke-virtual/range {v16 .. v16}, Lcom/ibm/icu/util/TimeZoneTransition;->getFrom()Lcom/ibm/icu/util/TimeZoneRule;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ibm/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v2

    if-eqz v2, :cond_1e

    goto :goto_11

    .line 1641
    :cond_20
    :goto_12
    invoke-virtual {v3, v1, v2, v0}, Lcom/ibm/icu/util/BasicTimeZone;->getNextTransition(JZ)Lcom/ibm/icu/util/TimeZoneTransition;

    move-result-object v19

    if-nez v19, :cond_21

    goto :goto_13

    .line 1645
    :cond_21
    invoke-virtual/range {v19 .. v19}, Lcom/ibm/icu/util/TimeZoneTransition;->getTime()J

    move-result-wide v1

    .line 1646
    invoke-virtual/range {v19 .. v19}, Lcom/ibm/icu/util/TimeZoneTransition;->getTo()Lcom/ibm/icu/util/TimeZoneRule;

    move-result-object v4

    invoke-virtual {v4}, Lcom/ibm/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v4

    if-eqz v4, :cond_20

    :goto_13
    if-eqz v16, :cond_22

    if-eqz v19, :cond_22

    sub-long v5, v7, v5

    sub-long/2addr v1, v7

    cmp-long v3, v5, v1

    if-lez v3, :cond_23

    goto :goto_14

    :cond_22
    if-eqz v16, :cond_24

    if-eqz v18, :cond_24

    :cond_23
    move/from16 v2, v18

    goto :goto_15

    :cond_24
    if-eqz v19, :cond_25

    if-eqz v4, :cond_25

    :goto_14
    move v2, v4

    goto :goto_15

    .line 1663
    :cond_25
    invoke-virtual {v3}, Lcom/ibm/icu/util/BasicTimeZone;->getDSTSavings()I

    move-result v2

    :goto_15
    move v7, v2

    goto :goto_16

    .line 1666
    :cond_26
    invoke-virtual {v2}, Lcom/ibm/icu/util/TimeZone;->getDSTSavings()I

    move-result v1

    move v7, v1

    :goto_16
    if-nez v7, :cond_28

    const v7, 0x36ee80

    goto :goto_17

    :cond_27
    move v7, v5

    .line 1674
    :cond_28
    :goto_17
    aget v0, v10, v0

    const/16 v1, 0xf

    invoke-virtual {v13, v1, v0}, Lcom/ibm/icu/util/Calendar;->set(II)V

    const/16 v0, 0x10

    .line 1675
    invoke-virtual {v13, v0, v7}, Lcom/ibm/icu/util/Calendar;->set(II)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_29
    if-eqz p2, :cond_2a

    .line 1692
    invoke-virtual {v13}, Lcom/ibm/icu/util/Calendar;->getTimeZone()Lcom/ibm/icu/util/TimeZone;

    move-result-object v0

    move-object/from16 v12, p2

    invoke-virtual {v12, v0}, Lcom/ibm/icu/util/Calendar;->setTimeZone(Lcom/ibm/icu/util/TimeZone;)V

    .line 1693
    invoke-virtual {v13}, Lcom/ibm/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    invoke-virtual {v12, v0, v1}, Lcom/ibm/icu/util/Calendar;->setTimeInMillis(J)V

    :cond_2a
    if-eqz v15, :cond_2b

    .line 1697
    iget-object v0, v9, Lcom/ibm/icu/text/SimpleDateFormat;->calendar:Lcom/ibm/icu/util/Calendar;

    invoke-virtual {v0, v15}, Lcom/ibm/icu/util/Calendar;->setTimeZone(Lcom/ibm/icu/util/TimeZone;)V

    :cond_2b
    return-void

    :catch_0
    nop

    .line 1682
    invoke-virtual {v11, v14}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    .line 1683
    invoke-virtual {v11, v12}, Ljava/text/ParsePosition;->setIndex(I)V

    if-eqz v15, :cond_2c

    .line 1685
    iget-object v0, v9, Lcom/ibm/icu/text/SimpleDateFormat;->calendar:Lcom/ibm/icu/util/Calendar;

    invoke-virtual {v0, v15}, Lcom/ibm/icu/util/Calendar;->setTimeZone(Lcom/ibm/icu/util/TimeZone;)V

    :cond_2c
    return-void
.end method

.method protected patternCharToDateFormatField(C)Lcom/ibm/icu/text/DateFormat$Field;
    .locals 2

    const/4 v0, -0x1

    const/16 v1, 0x41

    if-gt v1, p1, :cond_0

    const/16 v1, 0x7a

    if-gt p1, v1, :cond_0

    .line 831
    sget-object v1, Lcom/ibm/icu/text/SimpleDateFormat;->PATTERN_CHAR_TO_INDEX:[I

    add-int/lit8 p1, p1, -0x40

    aget p1, v1, p1

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    :goto_0
    if-eq p1, v0, :cond_1

    .line 834
    sget-object v0, Lcom/ibm/icu/text/SimpleDateFormat;->PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE:[Lcom/ibm/icu/text/DateFormat$Field;

    aget-object p1, v0, p1

    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public set2DigitYearStart(Ljava/util/Date;)V
    .locals 0

    .line 659
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/SimpleDateFormat;->parseAmbiguousDatesAsAfter(Ljava/util/Date;)V

    return-void
.end method

.method public setDateFormatSymbols(Lcom/ibm/icu/text/DateFormatSymbols;)V
    .locals 0

    .line 2333
    invoke-virtual {p1}, Lcom/ibm/icu/text/DateFormatSymbols;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ibm/icu/text/DateFormatSymbols;

    iput-object p1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    return-void
.end method

.method public setNumberFormat(Lcom/ibm/icu/text/NumberFormat;)V
    .locals 0

    .line 1258
    invoke-super {p0, p1}, Lcom/ibm/icu/text/DateFormat;->setNumberFormat(Lcom/ibm/icu/text/NumberFormat;)V

    .line 1259
    invoke-direct {p0}, Lcom/ibm/icu/text/SimpleDateFormat;->initLocalZeroPaddingNumberFormat()V

    const/4 p1, 0x1

    .line 1260
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/SimpleDateFormat;->initializeTimeZoneFormat(Z)V

    return-void
.end method

.method public setTimeZoneFormat(Lcom/ibm/icu/text/TimeZoneFormat;)V
    .locals 1

    .line 2365
    invoke-virtual {p1}, Lcom/ibm/icu/text/TimeZoneFormat;->isFrozen()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2367
    iput-object p1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->tzFormat:Lcom/ibm/icu/text/TimeZoneFormat;

    goto :goto_0

    .line 2370
    :cond_0
    invoke-virtual {p1}, Lcom/ibm/icu/text/TimeZoneFormat;->cloneAsThawed()Lcom/ibm/icu/text/TimeZoneFormat;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ibm/icu/text/TimeZoneFormat;->freeze()Lcom/ibm/icu/text/TimeZoneFormat;

    move-result-object p1

    iput-object p1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->tzFormat:Lcom/ibm/icu/text/TimeZoneFormat;

    :goto_0
    return-void
.end method

.method protected subFormat(CIILjava/text/FieldPosition;Lcom/ibm/icu/text/DateFormatSymbols;Lcom/ibm/icu/util/Calendar;)Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 857
    new-instance p5, Ljava/lang/StringBuffer;

    invoke-direct {p5}, Ljava/lang/StringBuffer;-><init>()V

    move-object v0, p0

    move-object v1, p5

    move v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    move-object v6, p6

    .line 858
    invoke-virtual/range {v0 .. v6}, Lcom/ibm/icu/text/SimpleDateFormat;->subFormat(Ljava/lang/StringBuffer;CIILjava/text/FieldPosition;Lcom/ibm/icu/util/Calendar;)V

    .line 859
    invoke-virtual {p5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected subFormat(Ljava/lang/StringBuffer;CIILjava/text/FieldPosition;Lcom/ibm/icu/util/Calendar;)V
    .locals 16

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move/from16 v0, p2

    move/from16 v4, p3

    move/from16 v8, p4

    move-object/from16 v9, p5

    move-object/from16 v1, p6

    .line 881
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v10

    .line 882
    invoke-virtual/range {p6 .. p6}, Lcom/ibm/icu/util/Calendar;->getTimeZone()Lcom/ibm/icu/util/TimeZone;

    move-result-object v2

    .line 883
    invoke-virtual/range {p6 .. p6}, Lcom/ibm/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v11

    const/4 v3, -0x1

    const/16 v5, 0x41

    if-gt v5, v0, :cond_0

    const/16 v5, 0x7a

    if-gt v0, v5, :cond_0

    .line 889
    sget-object v5, Lcom/ibm/icu/text/SimpleDateFormat;->PATTERN_CHAR_TO_INDEX:[I

    add-int/lit8 v13, v0, -0x40

    aget v5, v5, v13

    move v13, v5

    goto :goto_0

    :cond_0
    const/4 v13, -0x1

    :goto_0
    if-eq v13, v3, :cond_2e

    .line 898
    sget-object v5, Lcom/ibm/icu/text/SimpleDateFormat;->PATTERN_INDEX_TO_CALENDAR_FIELD:[I

    aget v5, v5, v13

    .line 899
    invoke-virtual {v1, v5}, Lcom/ibm/icu/util/Calendar;->get(I)I

    move-result v5

    .line 901
    invoke-virtual {v6, v0}, Lcom/ibm/icu/text/SimpleDateFormat;->getNumberFormat(C)Lcom/ibm/icu/text/NumberFormat;

    move-result-object v14

    const/4 v15, 0x4

    if-eqz v13, :cond_28

    const/4 v3, 0x2

    const/4 v0, 0x1

    if-eq v13, v0, :cond_26

    if-eq v13, v3, :cond_1f

    if-eq v13, v15, :cond_1d

    const/16 v3, 0x11

    if-eq v13, v3, :cond_1b

    const/16 v3, 0x13

    const/4 v0, 0x7

    if-eq v13, v3, :cond_17

    const/16 v3, 0x8

    if-eq v13, v3, :cond_14

    const/16 v3, 0x9

    if-eq v13, v3, :cond_13

    const/16 v3, 0xe

    if-eq v13, v3, :cond_12

    const/16 v3, 0xf

    if-eq v13, v3, :cond_10

    const/4 v3, 0x0

    packed-switch v13, :pswitch_data_0

    const v11, 0x7fffffff

    move-object/from16 v0, p0

    move-object v1, v14

    move-object/from16 v2, p1

    move v3, v5

    move/from16 v4, p3

    move v5, v11

    .line 1105
    invoke-virtual/range {v0 .. v5}, Lcom/ibm/icu/text/SimpleDateFormat;->zeroPaddingNumber(Lcom/ibm/icu/text/NumberFormat;Ljava/lang/StringBuffer;III)V

    goto/16 :goto_9

    :pswitch_0
    const/4 v0, 0x1

    if-ne v4, v0, :cond_1

    .line 1083
    invoke-direct/range {p0 .. p0}, Lcom/ibm/icu/text/SimpleDateFormat;->tzFormat()Lcom/ibm/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Lcom/ibm/icu/text/TimeZoneFormat$Style;->SPECIFIC_SHORT:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v2, v11, v12}, Lcom/ibm/icu/text/TimeZoneFormat;->format(Lcom/ibm/icu/text/TimeZoneFormat$Style;Lcom/ibm/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_1
    if-ne v4, v15, :cond_2

    .line 1086
    invoke-direct/range {p0 .. p0}, Lcom/ibm/icu/text/SimpleDateFormat;->tzFormat()Lcom/ibm/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Lcom/ibm/icu/text/TimeZoneFormat$Style;->GENERIC_LOCATION:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v2, v11, v12}, Lcom/ibm/icu/text/TimeZoneFormat;->format(Lcom/ibm/icu/text/TimeZoneFormat$Style;Lcom/ibm/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v3

    .line 1088
    :cond_2
    :goto_1
    invoke-virtual {v7, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto/16 :goto_9

    :pswitch_1
    if-lt v4, v15, :cond_3

    .line 1073
    iget-object v0, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v0, v0, Lcom/ibm/icu/text/DateFormatSymbols;->standaloneQuarters:[Ljava/lang/String;

    const/4 v1, 0x3

    div-int/2addr v5, v1

    invoke-static {v0, v5, v7}, Lcom/ibm/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    goto/16 :goto_9

    :cond_3
    const/4 v1, 0x3

    if-ne v4, v1, :cond_4

    .line 1075
    iget-object v0, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v0, v0, Lcom/ibm/icu/text/DateFormatSymbols;->standaloneShortQuarters:[Ljava/lang/String;

    div-int/2addr v5, v1

    invoke-static {v0, v5, v7}, Lcom/ibm/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    goto/16 :goto_9

    .line 1077
    :cond_4
    div-int/2addr v5, v1

    const/4 v0, 0x1

    add-int/lit8 v3, v5, 0x1

    const v5, 0x7fffffff

    move-object/from16 v0, p0

    move-object v1, v14

    move-object/from16 v2, p1

    move/from16 v4, p3

    invoke-virtual/range {v0 .. v5}, Lcom/ibm/icu/text/SimpleDateFormat;->zeroPaddingNumber(Lcom/ibm/icu/text/NumberFormat;Ljava/lang/StringBuffer;III)V

    goto/16 :goto_9

    :pswitch_2
    if-lt v4, v15, :cond_5

    .line 1064
    iget-object v0, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v0, v0, Lcom/ibm/icu/text/DateFormatSymbols;->quarters:[Ljava/lang/String;

    const/4 v1, 0x3

    div-int/2addr v5, v1

    invoke-static {v0, v5, v7}, Lcom/ibm/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    goto/16 :goto_9

    :cond_5
    const/4 v1, 0x3

    if-ne v4, v1, :cond_6

    .line 1066
    iget-object v0, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v0, v0, Lcom/ibm/icu/text/DateFormatSymbols;->shortQuarters:[Ljava/lang/String;

    div-int/2addr v5, v1

    invoke-static {v0, v5, v7}, Lcom/ibm/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    goto/16 :goto_9

    .line 1068
    :cond_6
    div-int/2addr v5, v1

    const/4 v0, 0x1

    add-int/lit8 v3, v5, 0x1

    const v5, 0x7fffffff

    move-object/from16 v0, p0

    move-object v1, v14

    move-object/from16 v2, p1

    move/from16 v4, p3

    invoke-virtual/range {v0 .. v5}, Lcom/ibm/icu/text/SimpleDateFormat;->zeroPaddingNumber(Lcom/ibm/icu/text/NumberFormat;Ljava/lang/StringBuffer;III)V

    goto/16 :goto_9

    :pswitch_3
    const/4 v0, 0x5

    if-ne v4, v0, :cond_7

    .line 1053
    iget-object v0, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v0, v0, Lcom/ibm/icu/text/DateFormatSymbols;->standaloneNarrowMonths:[Ljava/lang/String;

    invoke-static {v0, v5, v7}, Lcom/ibm/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    goto/16 :goto_9

    :cond_7
    if-ne v4, v15, :cond_8

    .line 1055
    iget-object v0, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v0, v0, Lcom/ibm/icu/text/DateFormatSymbols;->standaloneMonths:[Ljava/lang/String;

    invoke-static {v0, v5, v7}, Lcom/ibm/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    goto/16 :goto_9

    :cond_8
    const/4 v0, 0x3

    if-ne v4, v0, :cond_9

    .line 1057
    iget-object v0, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v0, v0, Lcom/ibm/icu/text/DateFormatSymbols;->standaloneShortMonths:[Ljava/lang/String;

    invoke-static {v0, v5, v7}, Lcom/ibm/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    goto/16 :goto_9

    :cond_9
    const/4 v0, 0x1

    add-int/lit8 v3, v5, 0x1

    const v5, 0x7fffffff

    move-object/from16 v0, p0

    move-object v1, v14

    move-object/from16 v2, p1

    move/from16 v4, p3

    .line 1059
    invoke-virtual/range {v0 .. v5}, Lcom/ibm/icu/text/SimpleDateFormat;->zeroPaddingNumber(Lcom/ibm/icu/text/NumberFormat;Ljava/lang/StringBuffer;III)V

    goto/16 :goto_9

    :pswitch_4
    const/4 v2, 0x3

    if-ge v4, v2, :cond_a

    const/4 v4, 0x1

    const v11, 0x7fffffff

    move-object/from16 v0, p0

    move-object v1, v14

    move-object/from16 v2, p1

    move v3, v5

    move v5, v11

    .line 1037
    invoke-virtual/range {v0 .. v5}, Lcom/ibm/icu/text/SimpleDateFormat;->zeroPaddingNumber(Lcom/ibm/icu/text/NumberFormat;Ljava/lang/StringBuffer;III)V

    goto/16 :goto_9

    .line 1042
    :cond_a
    invoke-virtual {v1, v0}, Lcom/ibm/icu/util/Calendar;->get(I)I

    move-result v0

    const/4 v1, 0x5

    if-ne v4, v1, :cond_b

    .line 1044
    iget-object v1, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v1, v1, Lcom/ibm/icu/text/DateFormatSymbols;->standaloneNarrowWeekdays:[Ljava/lang/String;

    invoke-static {v1, v0, v7}, Lcom/ibm/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    goto/16 :goto_9

    :cond_b
    if-ne v4, v15, :cond_c

    .line 1046
    iget-object v1, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v1, v1, Lcom/ibm/icu/text/DateFormatSymbols;->standaloneWeekdays:[Ljava/lang/String;

    invoke-static {v1, v0, v7}, Lcom/ibm/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    goto/16 :goto_9

    .line 1048
    :cond_c
    iget-object v1, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v1, v1, Lcom/ibm/icu/text/DateFormatSymbols;->standaloneShortWeekdays:[Ljava/lang/String;

    invoke-static {v1, v0, v7}, Lcom/ibm/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    goto/16 :goto_9

    :pswitch_5
    const/4 v0, 0x1

    if-ne v4, v0, :cond_d

    .line 1027
    invoke-direct/range {p0 .. p0}, Lcom/ibm/icu/text/SimpleDateFormat;->tzFormat()Lcom/ibm/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Lcom/ibm/icu/text/TimeZoneFormat$Style;->GENERIC_SHORT:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v2, v11, v12}, Lcom/ibm/icu/text/TimeZoneFormat;->format(Lcom/ibm/icu/text/TimeZoneFormat$Style;Lcom/ibm/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_d
    if-ne v4, v15, :cond_e

    .line 1030
    invoke-direct/range {p0 .. p0}, Lcom/ibm/icu/text/SimpleDateFormat;->tzFormat()Lcom/ibm/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Lcom/ibm/icu/text/TimeZoneFormat$Style;->GENERIC_LONG:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v2, v11, v12}, Lcom/ibm/icu/text/TimeZoneFormat;->format(Lcom/ibm/icu/text/TimeZoneFormat$Style;Lcom/ibm/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v3

    .line 1032
    :cond_e
    :goto_2
    invoke-virtual {v7, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto/16 :goto_9

    :pswitch_6
    if-ge v4, v15, :cond_f

    .line 1016
    invoke-direct/range {p0 .. p0}, Lcom/ibm/icu/text/SimpleDateFormat;->tzFormat()Lcom/ibm/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Lcom/ibm/icu/text/TimeZoneFormat$Style;->RFC822:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v2, v11, v12}, Lcom/ibm/icu/text/TimeZoneFormat;->format(Lcom/ibm/icu/text/TimeZoneFormat$Style;Lcom/ibm/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    .line 1019
    :cond_f
    invoke-direct/range {p0 .. p0}, Lcom/ibm/icu/text/SimpleDateFormat;->tzFormat()Lcom/ibm/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Lcom/ibm/icu/text/TimeZoneFormat$Style;->LOCALIZED_GMT:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v2, v11, v12}, Lcom/ibm/icu/text/TimeZoneFormat;->format(Lcom/ibm/icu/text/TimeZoneFormat$Style;Lcom/ibm/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v0

    .line 1021
    :goto_3
    invoke-virtual {v7, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto/16 :goto_9

    :cond_10
    if-nez v5, :cond_11

    const/16 v0, 0xa

    .line 996
    invoke-virtual {v1, v0}, Lcom/ibm/icu/util/Calendar;->getLeastMaximum(I)I

    move-result v0

    const/4 v1, 0x1

    add-int/lit8 v3, v0, 0x1

    const v5, 0x7fffffff

    move-object/from16 v0, p0

    move-object v1, v14

    move-object/from16 v2, p1

    move/from16 v4, p3

    invoke-virtual/range {v0 .. v5}, Lcom/ibm/icu/text/SimpleDateFormat;->zeroPaddingNumber(Lcom/ibm/icu/text/NumberFormat;Ljava/lang/StringBuffer;III)V

    goto/16 :goto_9

    :cond_11
    const v11, 0x7fffffff

    move-object/from16 v0, p0

    move-object v1, v14

    move-object/from16 v2, p1

    move v3, v5

    move/from16 v4, p3

    move v5, v11

    .line 1000
    invoke-virtual/range {v0 .. v5}, Lcom/ibm/icu/text/SimpleDateFormat;->zeroPaddingNumber(Lcom/ibm/icu/text/NumberFormat;Ljava/lang/StringBuffer;III)V

    goto/16 :goto_9

    .line 992
    :cond_12
    iget-object v0, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v0, v0, Lcom/ibm/icu/text/DateFormatSymbols;->ampms:[Ljava/lang/String;

    invoke-static {v0, v5, v7}, Lcom/ibm/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    goto/16 :goto_9

    :cond_13
    :goto_4
    const/4 v0, 0x5

    goto :goto_6

    .line 958
    :cond_14
    iget-object v0, v6, Lcom/ibm/icu/text/SimpleDateFormat;->numberFormat:Lcom/ibm/icu/text/NumberFormat;

    const/4 v1, 0x3

    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/ibm/icu/text/NumberFormat;->setMinimumIntegerDigits(I)V

    .line 959
    iget-object v0, v6, Lcom/ibm/icu/text/SimpleDateFormat;->numberFormat:Lcom/ibm/icu/text/NumberFormat;

    const v1, 0x7fffffff

    invoke-virtual {v0, v1}, Lcom/ibm/icu/text/NumberFormat;->setMaximumIntegerDigits(I)V

    const/4 v0, 0x1

    if-ne v4, v0, :cond_15

    .line 961
    div-int/lit8 v5, v5, 0x64

    goto :goto_5

    :cond_15
    const/4 v0, 0x2

    if-ne v4, v0, :cond_16

    .line 963
    div-int/lit8 v5, v5, 0xa

    .line 965
    :cond_16
    :goto_5
    new-instance v0, Ljava/text/FieldPosition;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Ljava/text/FieldPosition;-><init>(I)V

    .line 966
    iget-object v1, v6, Lcom/ibm/icu/text/SimpleDateFormat;->numberFormat:Lcom/ibm/icu/text/NumberFormat;

    int-to-long v2, v5

    invoke-virtual {v1, v2, v3, v7, v0}, Lcom/ibm/icu/text/NumberFormat;->format(JLjava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;

    const/4 v2, 0x3

    if-le v4, v2, :cond_2b

    .line 968
    iget-object v1, v6, Lcom/ibm/icu/text/SimpleDateFormat;->numberFormat:Lcom/ibm/icu/text/NumberFormat;

    add-int/lit8 v2, v4, -0x3

    invoke-virtual {v1, v2}, Lcom/ibm/icu/text/NumberFormat;->setMinimumIntegerDigits(I)V

    .line 969
    iget-object v1, v6, Lcom/ibm/icu/text/SimpleDateFormat;->numberFormat:Lcom/ibm/icu/text/NumberFormat;

    const-wide/16 v2, 0x0

    invoke-virtual {v1, v2, v3, v7, v0}, Lcom/ibm/icu/text/NumberFormat;->format(JLjava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;

    goto/16 :goto_9

    :cond_17
    const/4 v2, 0x3

    if-ge v4, v2, :cond_18

    const v11, 0x7fffffff

    move-object/from16 v0, p0

    move-object v1, v14

    move-object/from16 v2, p1

    move v3, v5

    move/from16 v4, p3

    move v5, v11

    .line 975
    invoke-virtual/range {v0 .. v5}, Lcom/ibm/icu/text/SimpleDateFormat;->zeroPaddingNumber(Lcom/ibm/icu/text/NumberFormat;Ljava/lang/StringBuffer;III)V

    goto/16 :goto_9

    .line 980
    :cond_18
    invoke-virtual {v1, v0}, Lcom/ibm/icu/util/Calendar;->get(I)I

    move-result v5

    goto :goto_4

    :goto_6
    if-ne v4, v0, :cond_19

    .line 984
    iget-object v0, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v0, v0, Lcom/ibm/icu/text/DateFormatSymbols;->narrowWeekdays:[Ljava/lang/String;

    invoke-static {v0, v5, v7}, Lcom/ibm/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    goto/16 :goto_9

    :cond_19
    if-ne v4, v15, :cond_1a

    .line 986
    iget-object v0, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v0, v0, Lcom/ibm/icu/text/DateFormatSymbols;->weekdays:[Ljava/lang/String;

    invoke-static {v0, v5, v7}, Lcom/ibm/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    goto/16 :goto_9

    .line 988
    :cond_1a
    iget-object v0, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v0, v0, Lcom/ibm/icu/text/DateFormatSymbols;->shortWeekdays:[Ljava/lang/String;

    invoke-static {v0, v5, v7}, Lcom/ibm/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    goto/16 :goto_9

    :cond_1b
    if-ge v4, v15, :cond_1c

    .line 1006
    invoke-direct/range {p0 .. p0}, Lcom/ibm/icu/text/SimpleDateFormat;->tzFormat()Lcom/ibm/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Lcom/ibm/icu/text/TimeZoneFormat$Style;->SPECIFIC_SHORT_COMMONLY_USED:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v2, v11, v12}, Lcom/ibm/icu/text/TimeZoneFormat;->format(Lcom/ibm/icu/text/TimeZoneFormat$Style;Lcom/ibm/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v0

    goto :goto_7

    .line 1008
    :cond_1c
    invoke-direct/range {p0 .. p0}, Lcom/ibm/icu/text/SimpleDateFormat;->tzFormat()Lcom/ibm/icu/text/TimeZoneFormat;

    move-result-object v0

    sget-object v1, Lcom/ibm/icu/text/TimeZoneFormat$Style;->SPECIFIC_LONG:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0, v1, v2, v11, v12}, Lcom/ibm/icu/text/TimeZoneFormat;->format(Lcom/ibm/icu/text/TimeZoneFormat$Style;Lcom/ibm/icu/util/TimeZone;J)Ljava/lang/String;

    move-result-object v0

    .line 1010
    :goto_7
    invoke-virtual {v7, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto/16 :goto_9

    :cond_1d
    if-nez v5, :cond_1e

    const/16 v0, 0xb

    .line 948
    invoke-virtual {v1, v0}, Lcom/ibm/icu/util/Calendar;->getMaximum(I)I

    move-result v0

    const/4 v1, 0x1

    add-int/lit8 v3, v0, 0x1

    const v5, 0x7fffffff

    move-object/from16 v0, p0

    move-object v1, v14

    move-object/from16 v2, p1

    move/from16 v4, p3

    invoke-virtual/range {v0 .. v5}, Lcom/ibm/icu/text/SimpleDateFormat;->zeroPaddingNumber(Lcom/ibm/icu/text/NumberFormat;Ljava/lang/StringBuffer;III)V

    goto/16 :goto_9

    :cond_1e
    const v11, 0x7fffffff

    move-object/from16 v0, p0

    move-object v1, v14

    move-object/from16 v2, p1

    move v3, v5

    move/from16 v4, p3

    move v5, v11

    .line 952
    invoke-virtual/range {v0 .. v5}, Lcom/ibm/icu/text/SimpleDateFormat;->zeroPaddingNumber(Lcom/ibm/icu/text/NumberFormat;Ljava/lang/StringBuffer;III)V

    goto/16 :goto_9

    .line 927
    :cond_1f
    invoke-virtual/range {p6 .. p6}, Lcom/ibm/icu/util/Calendar;->getType()Ljava/lang/String;

    move-result-object v0

    const-string v2, "hebrew"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    const/4 v0, 0x1

    .line 928
    invoke-virtual {v1, v0}, Lcom/ibm/icu/util/Calendar;->get(I)I

    move-result v1

    invoke-static {v1}, Lcom/ibm/icu/util/HebrewCalendar;->isLeapYear(I)Z

    move-result v0

    const/4 v1, 0x6

    if-eqz v0, :cond_20

    if-ne v5, v1, :cond_20

    const/4 v2, 0x3

    if-lt v4, v2, :cond_21

    const/16 v5, 0xd

    goto :goto_8

    :cond_20
    const/4 v2, 0x3

    :cond_21
    :goto_8
    if-nez v0, :cond_22

    if-lt v5, v1, :cond_22

    if-ge v4, v2, :cond_22

    add-int/lit8 v5, v5, -0x1

    :cond_22
    const/4 v0, 0x5

    if-ne v4, v0, :cond_23

    .line 937
    iget-object v0, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v0, v0, Lcom/ibm/icu/text/DateFormatSymbols;->narrowMonths:[Ljava/lang/String;

    invoke-static {v0, v5, v7}, Lcom/ibm/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    goto/16 :goto_9

    :cond_23
    if-ne v4, v15, :cond_24

    .line 939
    iget-object v0, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v0, v0, Lcom/ibm/icu/text/DateFormatSymbols;->months:[Ljava/lang/String;

    invoke-static {v0, v5, v7}, Lcom/ibm/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    goto/16 :goto_9

    :cond_24
    const/4 v0, 0x3

    if-ne v4, v0, :cond_25

    .line 941
    iget-object v0, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v0, v0, Lcom/ibm/icu/text/DateFormatSymbols;->shortMonths:[Ljava/lang/String;

    invoke-static {v0, v5, v7}, Lcom/ibm/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    goto :goto_9

    :cond_25
    const/4 v0, 0x1

    add-int/lit8 v3, v5, 0x1

    const v5, 0x7fffffff

    move-object/from16 v0, p0

    move-object v1, v14

    move-object/from16 v2, p1

    move/from16 v4, p3

    .line 943
    invoke-virtual/range {v0 .. v5}, Lcom/ibm/icu/text/SimpleDateFormat;->zeroPaddingNumber(Lcom/ibm/icu/text/NumberFormat;Ljava/lang/StringBuffer;III)V

    goto :goto_9

    :cond_26
    const/4 v0, 0x2

    if-ne v4, v0, :cond_27

    const/4 v4, 0x2

    const/4 v11, 0x2

    move-object/from16 v0, p0

    move-object v1, v14

    move-object/from16 v2, p1

    move v3, v5

    move v5, v11

    .line 921
    invoke-virtual/range {v0 .. v5}, Lcom/ibm/icu/text/SimpleDateFormat;->zeroPaddingNumber(Lcom/ibm/icu/text/NumberFormat;Ljava/lang/StringBuffer;III)V

    goto :goto_9

    :cond_27
    const v11, 0x7fffffff

    move-object/from16 v0, p0

    move-object v1, v14

    move-object/from16 v2, p1

    move v3, v5

    move/from16 v4, p3

    move v5, v11

    .line 923
    invoke-virtual/range {v0 .. v5}, Lcom/ibm/icu/text/SimpleDateFormat;->zeroPaddingNumber(Lcom/ibm/icu/text/NumberFormat;Ljava/lang/StringBuffer;III)V

    goto :goto_9

    :cond_28
    const/4 v0, 0x5

    if-ne v4, v0, :cond_29

    .line 906
    iget-object v0, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v0, v0, Lcom/ibm/icu/text/DateFormatSymbols;->narrowEras:[Ljava/lang/String;

    invoke-static {v0, v5, v7}, Lcom/ibm/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    goto :goto_9

    :cond_29
    if-ne v4, v15, :cond_2a

    .line 908
    iget-object v0, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v0, v0, Lcom/ibm/icu/text/DateFormatSymbols;->eraNames:[Ljava/lang/String;

    invoke-static {v0, v5, v7}, Lcom/ibm/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    goto :goto_9

    .line 910
    :cond_2a
    iget-object v0, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v0, v0, Lcom/ibm/icu/text/DateFormatSymbols;->eras:[Ljava/lang/String;

    invoke-static {v0, v5, v7}, Lcom/ibm/icu/text/SimpleDateFormat;->safeAppend([Ljava/lang/String;ILjava/lang/StringBuffer;)V

    .line 1110
    :cond_2b
    :goto_9
    invoke-virtual/range {p5 .. p5}, Ljava/text/FieldPosition;->getBeginIndex()I

    move-result v0

    invoke-virtual/range {p5 .. p5}, Ljava/text/FieldPosition;->getEndIndex()I

    move-result v1

    if-ne v0, v1, :cond_2d

    .line 1111
    invoke-virtual/range {p5 .. p5}, Ljava/text/FieldPosition;->getField()I

    move-result v0

    sget-object v1, Lcom/ibm/icu/text/SimpleDateFormat;->PATTERN_INDEX_TO_DATE_FORMAT_FIELD:[I

    aget v1, v1, v13

    if-ne v0, v1, :cond_2c

    .line 1112
    invoke-virtual {v9, v8}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    .line 1113
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    add-int/2addr v0, v8

    sub-int/2addr v0, v10

    invoke-virtual {v9, v0}, Ljava/text/FieldPosition;->setEndIndex(I)V

    goto :goto_a

    .line 1114
    :cond_2c
    invoke-virtual/range {p5 .. p5}, Ljava/text/FieldPosition;->getFieldAttribute()Ljava/text/Format$Field;

    move-result-object v0

    sget-object v1, Lcom/ibm/icu/text/SimpleDateFormat;->PATTERN_INDEX_TO_DATE_FORMAT_ATTRIBUTE:[Lcom/ibm/icu/text/DateFormat$Field;

    aget-object v1, v1, v13

    if-ne v0, v1, :cond_2d

    .line 1116
    invoke-virtual {v9, v8}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    .line 1117
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    add-int/2addr v0, v8

    sub-int/2addr v0, v10

    invoke-virtual {v9, v0}, Ljava/text/FieldPosition;->setEndIndex(I)V

    :cond_2d
    :goto_a
    return-void

    .line 893
    :cond_2e
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Illegal pattern character \'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v0, "\' in \""

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v6, Lcom/ibm/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x22

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_c

    :goto_b
    throw v1

    :goto_c
    goto :goto_b

    :pswitch_data_0
    .packed-switch 0x17
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected subParse(Ljava/lang/String;ICIZZ[ZLcom/ibm/icu/util/Calendar;)I
    .locals 17

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move/from16 v0, p3

    move/from16 v8, p4

    move/from16 v9, p6

    move-object/from16 v10, p8

    .line 1823
    new-instance v11, Ljava/text/ParsePosition;

    const/4 v12, 0x0

    invoke-direct {v11, v12}, Ljava/text/ParsePosition;-><init>(I)V

    const/4 v1, -0x1

    const/16 v2, 0x41

    if-gt v2, v0, :cond_0

    const/16 v2, 0x7a

    if-gt v0, v2, :cond_0

    .line 1828
    sget-object v2, Lcom/ibm/icu/text/SimpleDateFormat;->PATTERN_CHAR_TO_INDEX:[I

    add-int/lit8 v3, v0, -0x40

    aget v2, v2, v3

    move v13, v2

    goto :goto_0

    :cond_0
    const/4 v13, -0x1

    :goto_0
    if-ne v13, v1, :cond_1

    move/from16 v1, p2

    neg-int v0, v1

    return v0

    :cond_1
    move/from16 v1, p2

    .line 1835
    invoke-virtual {v6, v0}, Lcom/ibm/icu/text/SimpleDateFormat;->getNumberFormat(C)Lcom/ibm/icu/text/NumberFormat;

    move-result-object v14

    .line 1837
    sget-object v0, Lcom/ibm/icu/text/SimpleDateFormat;->PATTERN_INDEX_TO_CALENDAR_FIELD:[I

    aget v15, v0, v13

    move v5, v1

    .line 1842
    :goto_1
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lt v5, v0, :cond_2

    neg-int v0, v5

    return v0

    .line 1845
    :cond_2
    invoke-static {v7, v5}, Lcom/ibm/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result v0

    .line 1846
    invoke-static {v0}, Lcom/ibm/icu/lang/UCharacter;->isUWhiteSpace(I)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-static {v0}, Lcom/ibm/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_2

    .line 1849
    :cond_3
    invoke-static {v0}, Lcom/ibm/icu/text/UTF16;->getCharCount(I)I

    move-result v0

    add-int/2addr v5, v0

    goto :goto_1

    .line 1851
    :cond_4
    :goto_2
    invoke-virtual {v11, v5}, Ljava/text/ParsePosition;->setIndex(I)V

    const/16 v4, 0x8

    const/16 v3, 0xf

    const/4 v2, 0x4

    const/4 v1, 0x2

    const/4 v0, 0x1

    if-eq v13, v2, :cond_7

    if-eq v13, v3, :cond_7

    if-ne v13, v1, :cond_5

    if-le v8, v1, :cond_7

    :cond_5
    if-eq v13, v0, :cond_7

    if-ne v13, v4, :cond_6

    goto :goto_3

    :cond_6
    move v12, v5

    const/4 v0, 0x0

    goto :goto_5

    :cond_7
    :goto_3
    if-eqz p5, :cond_9

    add-int v0, v5, v8

    .line 1866
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v1

    if-le v0, v1, :cond_8

    neg-int v0, v5

    return v0

    :cond_8
    const/4 v1, 0x1

    move-object/from16 v0, p0

    const/4 v12, 0x1

    move-object/from16 v1, p1

    move/from16 v2, p4

    move-object v3, v11

    move/from16 v4, p6

    move v12, v5

    move-object v5, v14

    .line 1867
    invoke-direct/range {v0 .. v5}, Lcom/ibm/icu/text/SimpleDateFormat;->parseInt(Ljava/lang/String;ILjava/text/ParsePosition;ZLcom/ibm/icu/text/NumberFormat;)Ljava/lang/Number;

    move-result-object v0

    goto :goto_4

    :cond_9
    move v12, v5

    .line 1869
    invoke-direct {v6, v7, v11, v9, v14}, Lcom/ibm/icu/text/SimpleDateFormat;->parseInt(Ljava/lang/String;Ljava/text/ParsePosition;ZLcom/ibm/icu/text/NumberFormat;)Ljava/lang/Number;

    move-result-object v0

    :goto_4
    if-nez v0, :cond_a

    neg-int v0, v12

    return v0

    .line 1874
    :cond_a
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    :goto_5
    if-eqz v13, :cond_3c

    const/4 v1, 0x1

    if-eq v13, v1, :cond_36

    const/4 v1, 0x2

    if-eq v13, v1, :cond_31

    const/4 v1, 0x4

    if-eq v13, v1, :cond_2f

    const/16 v2, 0x11

    if-eq v13, v2, :cond_2a

    const/16 v2, 0xe

    const/4 v3, 0x3

    const/16 v4, 0x8

    if-eq v13, v4, :cond_26

    const/16 v4, 0x9

    if-eq v13, v4, :cond_24

    if-eq v13, v2, :cond_23

    const/16 v2, 0xf

    if-eq v13, v2, :cond_21

    packed-switch v13, :pswitch_data_0

    if-eqz p5, :cond_c

    add-int v5, v12, v8

    .line 2169
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v0

    if-le v5, v0, :cond_b

    neg-int v0, v12

    return v0

    :cond_b
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p4

    move-object v3, v11

    move/from16 v4, p6

    move-object v5, v14

    .line 2170
    invoke-direct/range {v0 .. v5}, Lcom/ibm/icu/text/SimpleDateFormat;->parseInt(Ljava/lang/String;ILjava/text/ParsePosition;ZLcom/ibm/icu/text/NumberFormat;)Ljava/lang/Number;

    move-result-object v0

    goto :goto_6

    .line 2172
    :cond_c
    invoke-direct {v6, v7, v11, v9, v14}, Lcom/ibm/icu/text/SimpleDateFormat;->parseInt(Ljava/lang/String;Ljava/text/ParsePosition;ZLcom/ibm/icu/text/NumberFormat;)Ljava/lang/Number;

    move-result-object v0

    :goto_6
    if-eqz v0, :cond_d

    .line 2175
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {v10, v15, v0}, Lcom/ibm/icu/util/Calendar;->set(II)V

    .line 2176
    invoke-virtual {v11}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    return v0

    :cond_d
    neg-int v0, v12

    return v0

    .line 2094
    :pswitch_0
    new-instance v0, Lcom/ibm/icu/util/Output;

    invoke-direct {v0}, Lcom/ibm/icu/util/Output;-><init>()V

    if-ge v8, v1, :cond_e

    .line 2096
    sget-object v1, Lcom/ibm/icu/text/TimeZoneFormat$Style;->SPECIFIC_SHORT:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    goto :goto_7

    :cond_e
    sget-object v1, Lcom/ibm/icu/text/TimeZoneFormat$Style;->GENERIC_LOCATION:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    .line 2097
    :goto_7
    invoke-direct/range {p0 .. p0}, Lcom/ibm/icu/text/SimpleDateFormat;->tzFormat()Lcom/ibm/icu/text/TimeZoneFormat;

    move-result-object v2

    invoke-virtual {v2, v1, v7, v11, v0}, Lcom/ibm/icu/text/TimeZoneFormat;->parse(Lcom/ibm/icu/text/TimeZoneFormat$Style;Ljava/lang/String;Ljava/text/ParsePosition;Lcom/ibm/icu/util/Output;)Lcom/ibm/icu/util/TimeZone;

    move-result-object v1

    if-eqz v1, :cond_11

    .line 2099
    iget-object v2, v0, Lcom/ibm/icu/util/Output;->value:Ljava/lang/Object;

    sget-object v3, Lcom/ibm/icu/text/TimeZoneFormat$TimeType;->STANDARD:Lcom/ibm/icu/text/TimeZoneFormat$TimeType;

    if-ne v2, v3, :cond_f

    const/4 v2, 0x1

    .line 2100
    iput v2, v6, Lcom/ibm/icu/text/SimpleDateFormat;->tztype:I

    goto :goto_8

    .line 2101
    :cond_f
    iget-object v0, v0, Lcom/ibm/icu/util/Output;->value:Ljava/lang/Object;

    sget-object v2, Lcom/ibm/icu/text/TimeZoneFormat$TimeType;->DAYLIGHT:Lcom/ibm/icu/text/TimeZoneFormat$TimeType;

    if-ne v0, v2, :cond_10

    const/4 v2, 0x2

    .line 2102
    iput v2, v6, Lcom/ibm/icu/text/SimpleDateFormat;->tztype:I

    .line 2104
    :cond_10
    :goto_8
    invoke-virtual {v10, v1}, Lcom/ibm/icu/util/Calendar;->setTimeZone(Lcom/ibm/icu/util/TimeZone;)V

    .line 2105
    invoke-virtual {v11}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    return v0

    :cond_11
    neg-int v0, v12

    return v0

    :pswitch_1
    const/4 v2, 0x2

    if-gt v8, v2, :cond_12

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x3

    .line 2135
    invoke-virtual {v10, v2, v0}, Lcom/ibm/icu/util/Calendar;->set(II)V

    .line 2136
    invoke-virtual {v11}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    return v0

    :cond_12
    const/4 v0, 0x2

    .line 2141
    iget-object v1, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v1, v1, Lcom/ibm/icu/text/DateFormatSymbols;->standaloneQuarters:[Ljava/lang/String;

    move-object/from16 p2, p0

    move-object/from16 p3, p1

    move/from16 p4, v12

    move/from16 p5, v0

    move-object/from16 p6, v1

    move-object/from16 p7, p8

    invoke-virtual/range {p2 .. p7}, Lcom/ibm/icu/text/SimpleDateFormat;->matchQuarterString(Ljava/lang/String;II[Ljava/lang/String;Lcom/ibm/icu/util/Calendar;)I

    move-result v0

    if-lez v0, :cond_13

    return v0

    :cond_13
    const/4 v0, 0x2

    .line 2146
    iget-object v1, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v1, v1, Lcom/ibm/icu/text/DateFormatSymbols;->standaloneShortQuarters:[Ljava/lang/String;

    move-object/from16 p2, p0

    move-object/from16 p3, p1

    move/from16 p4, v12

    move/from16 p5, v0

    move-object/from16 p6, v1

    move-object/from16 p7, p8

    invoke-virtual/range {p2 .. p7}, Lcom/ibm/icu/text/SimpleDateFormat;->matchQuarterString(Ljava/lang/String;II[Ljava/lang/String;Lcom/ibm/icu/util/Calendar;)I

    move-result v0

    return v0

    :pswitch_2
    const/4 v1, 0x2

    if-gt v8, v1, :cond_14

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x3

    .line 2114
    invoke-virtual {v10, v1, v0}, Lcom/ibm/icu/util/Calendar;->set(II)V

    .line 2115
    invoke-virtual {v11}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    return v0

    :cond_14
    const/4 v0, 0x2

    .line 2120
    iget-object v1, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v1, v1, Lcom/ibm/icu/text/DateFormatSymbols;->quarters:[Ljava/lang/String;

    move-object/from16 p2, p0

    move-object/from16 p3, p1

    move/from16 p4, v12

    move/from16 p5, v0

    move-object/from16 p6, v1

    move-object/from16 p7, p8

    invoke-virtual/range {p2 .. p7}, Lcom/ibm/icu/text/SimpleDateFormat;->matchQuarterString(Ljava/lang/String;II[Ljava/lang/String;Lcom/ibm/icu/util/Calendar;)I

    move-result v0

    if-lez v0, :cond_15

    return v0

    :cond_15
    const/4 v0, 0x2

    .line 2125
    iget-object v1, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v1, v1, Lcom/ibm/icu/text/DateFormatSymbols;->shortQuarters:[Ljava/lang/String;

    move-object/from16 p2, p0

    move-object/from16 p3, p1

    move/from16 p4, v12

    move/from16 p5, v0

    move-object/from16 p6, v1

    move-object/from16 p7, p8

    invoke-virtual/range {p2 .. p7}, Lcom/ibm/icu/text/SimpleDateFormat;->matchQuarterString(Ljava/lang/String;II[Ljava/lang/String;Lcom/ibm/icu/util/Calendar;)I

    move-result v0

    return v0

    :pswitch_3
    const/4 v1, 0x2

    if-gt v8, v1, :cond_16

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    .line 1970
    invoke-virtual {v10, v1, v0}, Lcom/ibm/icu/util/Calendar;->set(II)V

    .line 1971
    invoke-virtual {v11}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    return v0

    :cond_16
    const/4 v0, 0x2

    .line 1976
    iget-object v1, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v1, v1, Lcom/ibm/icu/text/DateFormatSymbols;->standaloneMonths:[Ljava/lang/String;

    move-object/from16 p2, p0

    move-object/from16 p3, p1

    move/from16 p4, v12

    move/from16 p5, v0

    move-object/from16 p6, v1

    move-object/from16 p7, p8

    invoke-virtual/range {p2 .. p7}, Lcom/ibm/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Lcom/ibm/icu/util/Calendar;)I

    move-result v0

    if-lez v0, :cond_17

    return v0

    :cond_17
    const/4 v0, 0x2

    .line 1981
    iget-object v1, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v1, v1, Lcom/ibm/icu/text/DateFormatSymbols;->standaloneShortMonths:[Ljava/lang/String;

    move-object/from16 p2, p0

    move-object/from16 p3, p1

    move/from16 p4, v12

    move/from16 p5, v0

    move-object/from16 p6, v1

    move-object/from16 p7, p8

    invoke-virtual/range {p2 .. p7}, Lcom/ibm/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Lcom/ibm/icu/util/Calendar;)I

    move-result v0

    return v0

    :pswitch_4
    const/4 v0, 0x7

    .line 2025
    iget-object v1, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v1, v1, Lcom/ibm/icu/text/DateFormatSymbols;->standaloneWeekdays:[Ljava/lang/String;

    move-object/from16 p2, p0

    move-object/from16 p3, p1

    move/from16 p4, v12

    move/from16 p5, v0

    move-object/from16 p6, v1

    move-object/from16 p7, p8

    invoke-virtual/range {p2 .. p7}, Lcom/ibm/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Lcom/ibm/icu/util/Calendar;)I

    move-result v0

    if-lez v0, :cond_18

    return v0

    :cond_18
    const/4 v0, 0x7

    .line 2030
    iget-object v1, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v1, v1, Lcom/ibm/icu/text/DateFormatSymbols;->standaloneShortWeekdays:[Ljava/lang/String;

    move-object/from16 p2, p0

    move-object/from16 p3, p1

    move/from16 p4, v12

    move/from16 p5, v0

    move-object/from16 p6, v1

    move-object/from16 p7, p8

    invoke-virtual/range {p2 .. p7}, Lcom/ibm/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Lcom/ibm/icu/util/Calendar;)I

    move-result v0

    return v0

    .line 2077
    :pswitch_5
    new-instance v0, Lcom/ibm/icu/util/Output;

    invoke-direct {v0}, Lcom/ibm/icu/util/Output;-><init>()V

    if-ge v8, v1, :cond_19

    .line 2079
    sget-object v1, Lcom/ibm/icu/text/TimeZoneFormat$Style;->GENERIC_SHORT:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    goto :goto_9

    :cond_19
    sget-object v1, Lcom/ibm/icu/text/TimeZoneFormat$Style;->GENERIC_LONG:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    .line 2080
    :goto_9
    invoke-direct/range {p0 .. p0}, Lcom/ibm/icu/text/SimpleDateFormat;->tzFormat()Lcom/ibm/icu/text/TimeZoneFormat;

    move-result-object v2

    invoke-virtual {v2, v1, v7, v11, v0}, Lcom/ibm/icu/text/TimeZoneFormat;->parse(Lcom/ibm/icu/text/TimeZoneFormat$Style;Ljava/lang/String;Ljava/text/ParsePosition;Lcom/ibm/icu/util/Output;)Lcom/ibm/icu/util/TimeZone;

    move-result-object v1

    if-eqz v1, :cond_1c

    .line 2082
    iget-object v2, v0, Lcom/ibm/icu/util/Output;->value:Ljava/lang/Object;

    sget-object v3, Lcom/ibm/icu/text/TimeZoneFormat$TimeType;->STANDARD:Lcom/ibm/icu/text/TimeZoneFormat$TimeType;

    if-ne v2, v3, :cond_1a

    const/4 v2, 0x1

    .line 2083
    iput v2, v6, Lcom/ibm/icu/text/SimpleDateFormat;->tztype:I

    goto :goto_a

    .line 2084
    :cond_1a
    iget-object v0, v0, Lcom/ibm/icu/util/Output;->value:Ljava/lang/Object;

    sget-object v2, Lcom/ibm/icu/text/TimeZoneFormat$TimeType;->DAYLIGHT:Lcom/ibm/icu/text/TimeZoneFormat$TimeType;

    if-ne v0, v2, :cond_1b

    const/4 v0, 0x2

    .line 2085
    iput v0, v6, Lcom/ibm/icu/text/SimpleDateFormat;->tztype:I

    .line 2087
    :cond_1b
    :goto_a
    invoke-virtual {v10, v1}, Lcom/ibm/icu/util/Calendar;->setTimeZone(Lcom/ibm/icu/util/TimeZone;)V

    .line 2088
    invoke-virtual {v11}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    return v0

    :cond_1c
    neg-int v0, v12

    return v0

    .line 2061
    :pswitch_6
    new-instance v0, Lcom/ibm/icu/util/Output;

    invoke-direct {v0}, Lcom/ibm/icu/util/Output;-><init>()V

    if-ge v8, v1, :cond_1d

    .line 2062
    sget-object v1, Lcom/ibm/icu/text/TimeZoneFormat$Style;->RFC822:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    goto :goto_b

    :cond_1d
    sget-object v1, Lcom/ibm/icu/text/TimeZoneFormat$Style;->LOCALIZED_GMT:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    .line 2063
    :goto_b
    invoke-direct/range {p0 .. p0}, Lcom/ibm/icu/text/SimpleDateFormat;->tzFormat()Lcom/ibm/icu/text/TimeZoneFormat;

    move-result-object v2

    invoke-virtual {v2, v1, v7, v11, v0}, Lcom/ibm/icu/text/TimeZoneFormat;->parse(Lcom/ibm/icu/text/TimeZoneFormat$Style;Ljava/lang/String;Ljava/text/ParsePosition;Lcom/ibm/icu/util/Output;)Lcom/ibm/icu/util/TimeZone;

    move-result-object v1

    if-eqz v1, :cond_20

    .line 2065
    iget-object v2, v0, Lcom/ibm/icu/util/Output;->value:Ljava/lang/Object;

    sget-object v3, Lcom/ibm/icu/text/TimeZoneFormat$TimeType;->STANDARD:Lcom/ibm/icu/text/TimeZoneFormat$TimeType;

    if-ne v2, v3, :cond_1e

    const/4 v2, 0x1

    .line 2066
    iput v2, v6, Lcom/ibm/icu/text/SimpleDateFormat;->tztype:I

    goto :goto_c

    .line 2067
    :cond_1e
    iget-object v0, v0, Lcom/ibm/icu/util/Output;->value:Ljava/lang/Object;

    sget-object v2, Lcom/ibm/icu/text/TimeZoneFormat$TimeType;->DAYLIGHT:Lcom/ibm/icu/text/TimeZoneFormat$TimeType;

    if-ne v0, v2, :cond_1f

    const/4 v0, 0x2

    .line 2068
    iput v0, v6, Lcom/ibm/icu/text/SimpleDateFormat;->tztype:I

    .line 2070
    :cond_1f
    :goto_c
    invoke-virtual {v10, v1}, Lcom/ibm/icu/util/Calendar;->setTimeZone(Lcom/ibm/icu/util/TimeZone;)V

    .line 2071
    invoke-virtual {v11}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    return v0

    :cond_20
    neg-int v0, v12

    return v0

    :cond_21
    const/16 v1, 0xa

    .line 2038
    invoke-virtual {v10, v1}, Lcom/ibm/icu/util/Calendar;->getLeastMaximum(I)I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    if-ne v0, v2, :cond_22

    const/4 v12, 0x0

    goto :goto_d

    :cond_22
    move v12, v0

    .line 2041
    :goto_d
    invoke-virtual {v10, v1, v12}, Lcom/ibm/icu/util/Calendar;->set(II)V

    .line 2042
    invoke-virtual {v11}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    return v0

    :cond_23
    const/16 v0, 0x9

    .line 2035
    iget-object v1, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v1, v1, Lcom/ibm/icu/text/DateFormatSymbols;->ampms:[Ljava/lang/String;

    move-object/from16 p2, p0

    move-object/from16 p3, p1

    move/from16 p4, v12

    move/from16 p5, v0

    move-object/from16 p6, v1

    move-object/from16 p7, p8

    invoke-virtual/range {p2 .. p7}, Lcom/ibm/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Lcom/ibm/icu/util/Calendar;)I

    move-result v0

    return v0

    :cond_24
    const/4 v0, 0x7

    .line 2013
    iget-object v1, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v1, v1, Lcom/ibm/icu/text/DateFormatSymbols;->weekdays:[Ljava/lang/String;

    move-object/from16 p2, p0

    move-object/from16 p3, p1

    move/from16 p4, v12

    move/from16 p5, v0

    move-object/from16 p6, v1

    move-object/from16 p7, p8

    invoke-virtual/range {p2 .. p7}, Lcom/ibm/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Lcom/ibm/icu/util/Calendar;)I

    move-result v0

    if-lez v0, :cond_25

    return v0

    :cond_25
    const/4 v0, 0x7

    .line 2018
    iget-object v1, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v1, v1, Lcom/ibm/icu/text/DateFormatSymbols;->shortWeekdays:[Ljava/lang/String;

    move-object/from16 p2, p0

    move-object/from16 p3, p1

    move/from16 p4, v12

    move/from16 p5, v0

    move-object/from16 p6, v1

    move-object/from16 p7, p8

    invoke-virtual/range {p2 .. p7}, Lcom/ibm/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Lcom/ibm/icu/util/Calendar;)I

    move-result v0

    return v0

    .line 1994
    :cond_26
    invoke-virtual {v11}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    sub-int/2addr v1, v12

    if-ge v1, v3, :cond_27

    :goto_e
    if-ge v1, v3, :cond_29

    mul-int/lit8 v0, v0, 0xa

    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    :cond_27
    move v4, v1

    const/4 v1, 0x1

    :goto_f
    if-le v4, v3, :cond_28

    mul-int/lit8 v1, v1, 0xa

    add-int/lit8 v4, v4, -0x1

    goto :goto_f

    :cond_28
    shr-int/lit8 v3, v1, 0x1

    add-int/2addr v0, v3

    .line 2006
    div-int/2addr v0, v1

    .line 2008
    :cond_29
    invoke-virtual {v10, v2, v0}, Lcom/ibm/icu/util/Calendar;->set(II)V

    .line 2009
    invoke-virtual {v11}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    return v0

    .line 2045
    :cond_2a
    new-instance v0, Lcom/ibm/icu/util/Output;

    invoke-direct {v0}, Lcom/ibm/icu/util/Output;-><init>()V

    if-ge v8, v1, :cond_2b

    .line 2046
    sget-object v1, Lcom/ibm/icu/text/TimeZoneFormat$Style;->SPECIFIC_SHORT_COMMONLY_USED:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    goto :goto_10

    :cond_2b
    sget-object v1, Lcom/ibm/icu/text/TimeZoneFormat$Style;->SPECIFIC_LONG:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    .line 2047
    :goto_10
    invoke-direct/range {p0 .. p0}, Lcom/ibm/icu/text/SimpleDateFormat;->tzFormat()Lcom/ibm/icu/text/TimeZoneFormat;

    move-result-object v2

    invoke-virtual {v2, v1, v7, v11, v0}, Lcom/ibm/icu/text/TimeZoneFormat;->parse(Lcom/ibm/icu/text/TimeZoneFormat$Style;Ljava/lang/String;Ljava/text/ParsePosition;Lcom/ibm/icu/util/Output;)Lcom/ibm/icu/util/TimeZone;

    move-result-object v1

    if-eqz v1, :cond_2e

    .line 2049
    iget-object v2, v0, Lcom/ibm/icu/util/Output;->value:Ljava/lang/Object;

    sget-object v3, Lcom/ibm/icu/text/TimeZoneFormat$TimeType;->STANDARD:Lcom/ibm/icu/text/TimeZoneFormat$TimeType;

    if-ne v2, v3, :cond_2c

    const/4 v2, 0x1

    .line 2050
    iput v2, v6, Lcom/ibm/icu/text/SimpleDateFormat;->tztype:I

    goto :goto_11

    .line 2051
    :cond_2c
    iget-object v0, v0, Lcom/ibm/icu/util/Output;->value:Ljava/lang/Object;

    sget-object v2, Lcom/ibm/icu/text/TimeZoneFormat$TimeType;->DAYLIGHT:Lcom/ibm/icu/text/TimeZoneFormat$TimeType;

    if-ne v0, v2, :cond_2d

    const/4 v0, 0x2

    .line 2052
    iput v0, v6, Lcom/ibm/icu/text/SimpleDateFormat;->tztype:I

    .line 2054
    :cond_2d
    :goto_11
    invoke-virtual {v10, v1}, Lcom/ibm/icu/util/Calendar;->setTimeZone(Lcom/ibm/icu/util/TimeZone;)V

    .line 2055
    invoke-virtual {v11}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    return v0

    :cond_2e
    neg-int v0, v12

    return v0

    :cond_2f
    const/16 v1, 0xb

    .line 1987
    invoke-virtual {v10, v1}, Lcom/ibm/icu/util/Calendar;->getMaximum(I)I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    if-ne v0, v2, :cond_30

    const/4 v12, 0x0

    goto :goto_12

    :cond_30
    move v12, v0

    .line 1990
    :goto_12
    invoke-virtual {v10, v1, v12}, Lcom/ibm/icu/util/Calendar;->set(II)V

    .line 1991
    invoke-virtual {v11}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    return v0

    :cond_31
    if-gt v8, v1, :cond_34

    add-int/lit8 v2, v0, -0x1

    .line 1937
    invoke-virtual {v10, v1, v2}, Lcom/ibm/icu/util/Calendar;->set(II)V

    .line 1942
    invoke-virtual/range {p8 .. p8}, Lcom/ibm/icu/util/Calendar;->getType()Ljava/lang/String;

    move-result-object v1

    const-string v2, "hebrew"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_33

    const/4 v1, 0x6

    if-lt v0, v1, :cond_33

    const/4 v1, 0x1

    .line 1943
    invoke-virtual {v10, v1}, Lcom/ibm/icu/util/Calendar;->isSet(I)Z

    move-result v2

    if-eqz v2, :cond_32

    .line 1944
    invoke-virtual {v10, v1}, Lcom/ibm/icu/util/Calendar;->get(I)I

    move-result v1

    invoke-static {v1}, Lcom/ibm/icu/util/HebrewCalendar;->isLeapYear(I)Z

    move-result v1

    if-nez v1, :cond_33

    const/4 v1, 0x2

    .line 1945
    invoke-virtual {v10, v1, v0}, Lcom/ibm/icu/util/Calendar;->set(II)V

    goto :goto_13

    .line 1948
    :cond_32
    sput-boolean v1, Lcom/ibm/icu/text/SimpleDateFormat;->DelayedHebrewMonthCheck:Z

    .line 1951
    :cond_33
    :goto_13
    invoke-virtual {v11}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    return v0

    :cond_34
    const/4 v0, 0x2

    .line 1956
    iget-object v1, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v1, v1, Lcom/ibm/icu/text/DateFormatSymbols;->months:[Ljava/lang/String;

    move-object/from16 p2, p0

    move-object/from16 p3, p1

    move/from16 p4, v12

    move/from16 p5, v0

    move-object/from16 p6, v1

    move-object/from16 p7, p8

    invoke-virtual/range {p2 .. p7}, Lcom/ibm/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Lcom/ibm/icu/util/Calendar;)I

    move-result v0

    if-lez v0, :cond_35

    return v0

    :cond_35
    const/4 v0, 0x2

    .line 1961
    iget-object v1, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v1, v1, Lcom/ibm/icu/text/DateFormatSymbols;->shortMonths:[Ljava/lang/String;

    move-object/from16 p2, p0

    move-object/from16 p3, p1

    move/from16 p4, v12

    move/from16 p5, v0

    move-object/from16 p6, v1

    move-object/from16 p7, p8

    invoke-virtual/range {p2 .. p7}, Lcom/ibm/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Lcom/ibm/icu/util/Calendar;)I

    move-result v0

    return v0

    :cond_36
    const/4 v1, 0x2

    if-ne v8, v1, :cond_39

    .line 1905
    invoke-virtual {v11}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    sub-int/2addr v2, v12

    if-ne v2, v1, :cond_39

    invoke-virtual {v7, v12}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Lcom/ibm/icu/lang/UCharacter;->isDigit(I)Z

    move-result v1

    if-eqz v1, :cond_39

    const/4 v1, 0x1

    add-int/lit8 v5, v12, 0x1

    invoke-virtual {v7, v5}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Lcom/ibm/icu/lang/UCharacter;->isDigit(I)Z

    move-result v1

    if-eqz v1, :cond_39

    .line 1917
    invoke-direct/range {p0 .. p0}, Lcom/ibm/icu/text/SimpleDateFormat;->getDefaultCenturyStartYear()I

    move-result v1

    const/16 v2, 0x64

    rem-int/2addr v1, v2

    const/4 v3, 0x0

    if-ne v0, v1, :cond_37

    const/16 v16, 0x1

    goto :goto_14

    :cond_37
    const/16 v16, 0x0

    .line 1918
    :goto_14
    aput-boolean v16, p7, v3

    .line 1919
    invoke-direct/range {p0 .. p0}, Lcom/ibm/icu/text/SimpleDateFormat;->getDefaultCenturyStartYear()I

    move-result v3

    div-int/2addr v3, v2

    mul-int/lit8 v3, v3, 0x64

    if-ge v0, v1, :cond_38

    goto :goto_15

    :cond_38
    const/4 v2, 0x0

    :goto_15
    add-int/2addr v3, v2

    add-int/2addr v0, v3

    :cond_39
    const/4 v1, 0x1

    .line 1922
    invoke-virtual {v10, v1, v0}, Lcom/ibm/icu/util/Calendar;->set(II)V

    .line 1925
    sget-boolean v2, Lcom/ibm/icu/text/SimpleDateFormat;->DelayedHebrewMonthCheck:Z

    if-eqz v2, :cond_3b

    .line 1926
    invoke-static {v0}, Lcom/ibm/icu/util/HebrewCalendar;->isLeapYear(I)Z

    move-result v0

    if-nez v0, :cond_3a

    const/4 v0, 0x2

    .line 1927
    invoke-virtual {v10, v0, v1}, Lcom/ibm/icu/util/Calendar;->add(II)V

    :cond_3a
    const/4 v0, 0x0

    .line 1929
    sput-boolean v0, Lcom/ibm/icu/text/SimpleDateFormat;->DelayedHebrewMonthCheck:Z

    .line 1931
    :cond_3b
    invoke-virtual {v11}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    return v0

    :cond_3c
    const/4 v1, 0x4

    const/4 v0, 0x5

    if-ne v8, v0, :cond_3d

    const/4 v0, 0x0

    .line 1882
    iget-object v1, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v1, v1, Lcom/ibm/icu/text/DateFormatSymbols;->narrowEras:[Ljava/lang/String;

    move-object/from16 p2, p0

    move-object/from16 p3, p1

    move/from16 p4, v12

    move/from16 p5, v0

    move-object/from16 p6, v1

    move-object/from16 p7, p8

    invoke-virtual/range {p2 .. p7}, Lcom/ibm/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Lcom/ibm/icu/util/Calendar;)I

    move-result v0

    goto :goto_16

    :cond_3d
    if-ne v8, v1, :cond_3e

    const/4 v0, 0x0

    .line 1884
    iget-object v1, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v1, v1, Lcom/ibm/icu/text/DateFormatSymbols;->eraNames:[Ljava/lang/String;

    move-object/from16 p2, p0

    move-object/from16 p3, p1

    move/from16 p4, v12

    move/from16 p5, v0

    move-object/from16 p6, v1

    move-object/from16 p7, p8

    invoke-virtual/range {p2 .. p7}, Lcom/ibm/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Lcom/ibm/icu/util/Calendar;)I

    move-result v0

    goto :goto_16

    :cond_3e
    const/4 v0, 0x0

    .line 1886
    iget-object v1, v6, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v1, v1, Lcom/ibm/icu/text/DateFormatSymbols;->eras:[Ljava/lang/String;

    move-object/from16 p2, p0

    move-object/from16 p3, p1

    move/from16 p4, v12

    move/from16 p5, v0

    move-object/from16 p6, v1

    move-object/from16 p7, p8

    invoke-virtual/range {p2 .. p7}, Lcom/ibm/icu/text/SimpleDateFormat;->matchString(Ljava/lang/String;II[Ljava/lang/String;Lcom/ibm/icu/util/Calendar;)I

    move-result v0

    :goto_16
    neg-int v1, v12

    if-ne v0, v1, :cond_3f

    const/16 v0, -0x7d00

    :cond_3f
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x17
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public toLocalizedPattern()Ljava/lang/String;
    .locals 3

    .line 2287
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    iget-object v1, p0, Lcom/ibm/icu/text/SimpleDateFormat;->formatData:Lcom/ibm/icu/text/DateFormatSymbols;

    iget-object v1, v1, Lcom/ibm/icu/text/DateFormatSymbols;->localPatternChars:Ljava/lang/String;

    const-string v2, "GyMdkHmsSEDFwWahKzYeugAZvcLQqV"

    invoke-direct {p0, v0, v2, v1}, Lcom/ibm/icu/text/SimpleDateFormat;->translatePattern(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toPattern()Ljava/lang/String;
    .locals 1

    .line 2279
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->pattern:Ljava/lang/String;

    return-object v0
.end method

.method protected zeroPaddingNumber(JII)Ljava/lang/String;
    .locals 1

    .line 1326
    iget-object v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->numberFormat:Lcom/ibm/icu/text/NumberFormat;

    invoke-virtual {v0, p3}, Lcom/ibm/icu/text/NumberFormat;->setMinimumIntegerDigits(I)V

    .line 1327
    iget-object p3, p0, Lcom/ibm/icu/text/SimpleDateFormat;->numberFormat:Lcom/ibm/icu/text/NumberFormat;

    invoke-virtual {p3, p4}, Lcom/ibm/icu/text/NumberFormat;->setMaximumIntegerDigits(I)V

    .line 1328
    iget-object p3, p0, Lcom/ibm/icu/text/SimpleDateFormat;->numberFormat:Lcom/ibm/icu/text/NumberFormat;

    invoke-virtual {p3, p1, p2}, Lcom/ibm/icu/text/NumberFormat;->format(J)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected zeroPaddingNumber(Lcom/ibm/icu/text/NumberFormat;Ljava/lang/StringBuffer;III)V
    .locals 1

    .line 1243
    iget-boolean v0, p0, Lcom/ibm/icu/text/SimpleDateFormat;->useLocalZeroPaddingNumberFormat:Z

    if-eqz v0, :cond_0

    if-ltz p3, :cond_0

    .line 1244
    invoke-direct {p0, p2, p3, p4, p5}, Lcom/ibm/icu/text/SimpleDateFormat;->fastZeroPaddingNumber(Ljava/lang/StringBuffer;III)V

    goto :goto_0

    .line 1246
    :cond_0
    invoke-virtual {p1, p4}, Lcom/ibm/icu/text/NumberFormat;->setMinimumIntegerDigits(I)V

    .line 1247
    invoke-virtual {p1, p5}, Lcom/ibm/icu/text/NumberFormat;->setMaximumIntegerDigits(I)V

    int-to-long p3, p3

    .line 1248
    new-instance p5, Ljava/text/FieldPosition;

    const/4 v0, -0x1

    invoke-direct {p5, v0}, Ljava/text/FieldPosition;-><init>(I)V

    invoke-virtual {p1, p3, p4, p2, p5}, Lcom/ibm/icu/text/NumberFormat;->format(JLjava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;

    :goto_0
    return-void
.end method
