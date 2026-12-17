.class public abstract Lcom/ibm/icu/util/Calendar;
.super Ljava/lang/Object;
.source "Calendar.java"

# interfaces
.implements Ljava/io/Serializable;
.implements Ljava/lang/Cloneable;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ibm/icu/util/Calendar$WeekData;,
        Lcom/ibm/icu/util/Calendar$FormatConfiguration;,
        Lcom/ibm/icu/util/Calendar$PatternData;,
        Lcom/ibm/icu/util/Calendar$CalendarShim;,
        Lcom/ibm/icu/util/Calendar$CalendarFactory;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/io/Serializable;",
        "Ljava/lang/Cloneable;",
        "Ljava/lang/Comparable<",
        "Lcom/ibm/icu/util/Calendar;",
        ">;"
    }
.end annotation


# static fields
.field public static final AM:I = 0x0

.field public static final AM_PM:I = 0x9

.field public static final APRIL:I = 0x3

.field public static final AUGUST:I = 0x7

.field protected static final BASE_FIELD_COUNT:I = 0x17

.field private static final CALTYPE_BUDDHIST:I = 0x2

.field private static final CALTYPE_CHINESE:I = 0x8

.field private static final CALTYPE_COPTIC:I = 0xa

.field private static final CALTYPE_ETHIOPIC:I = 0xb

.field private static final CALTYPE_ETHIOPIC_AMETE_ALEM:I = 0xc

.field private static final CALTYPE_GREGORIAN:I = 0x0

.field private static final CALTYPE_HEBREW:I = 0x7

.field private static final CALTYPE_INDIAN:I = 0x9

.field private static final CALTYPE_ISLAMIC:I = 0x6

.field private static final CALTYPE_ISLAMIC_CIVIL:I = 0x5

.field private static final CALTYPE_ISO8601:I = 0xd

.field private static final CALTYPE_JAPANESE:I = 0x1

.field private static final CALTYPE_PERSIAN:I = 0x4

.field private static final CALTYPE_ROC:I = 0x3

.field private static final CALTYPE_UNKNOWN:I = -0x1

.field public static final DATE:I = 0x5

.field static final DATE_PRECEDENCE:[[[I

.field public static final DAY_OF_MONTH:I = 0x5

.field public static final DAY_OF_WEEK:I = 0x7

.field public static final DAY_OF_WEEK_IN_MONTH:I = 0x8

.field public static final DAY_OF_YEAR:I = 0x6

.field public static final DECEMBER:I = 0xb

.field private static final DEFAULT_PATTERNS:[Ljava/lang/String;

.field public static final DOW_LOCAL:I = 0x12

.field static final DOW_PRECEDENCE:[[[I

.field public static final DST_OFFSET:I = 0x10

.field protected static final EPOCH_JULIAN_DAY:I = 0x253d8c

.field public static final ERA:I = 0x0

.field public static final EXTENDED_YEAR:I = 0x13

.field public static final FEBRUARY:I = 0x1

.field private static final FIELD_NAME:[Ljava/lang/String;

.field public static final FRIDAY:I = 0x6

.field protected static final GREATEST_MINIMUM:I = 0x1

.field private static final GREGORIAN_MONTH_COUNT:[[I

.field public static final HOUR:I = 0xa

.field public static final HOUR_OF_DAY:I = 0xb

.field protected static final INTERNALLY_SET:I = 0x1

.field public static final IS_LEAP_MONTH:I = 0x16

.field public static final JANUARY:I = 0x0

.field protected static final JAN_1_1_JULIAN_DAY:I = 0x1a4452

.field public static final JULIAN_DAY:I = 0x14

.field public static final JULY:I = 0x6

.field public static final JUNE:I = 0x5

.field protected static final LEAST_MAXIMUM:I = 0x2

.field private static final LIMITS:[[I

.field public static final MARCH:I = 0x2

.field protected static final MAXIMUM:I = 0x3

.field protected static final MAX_DATE:Ljava/util/Date;

.field protected static final MAX_FIELD_COUNT:I = 0x20

.field protected static final MAX_JULIAN:I = 0x7f000000

.field protected static final MAX_MILLIS:J = 0x28d47dbbf19b000L

.field public static final MAY:I = 0x4

.field public static final MILLISECOND:I = 0xe

.field public static final MILLISECONDS_IN_DAY:I = 0x15

.field protected static final MINIMUM:I = 0x0

.field protected static final MINIMUM_USER_STAMP:I = 0x2

.field public static final MINUTE:I = 0xc

.field protected static final MIN_DATE:Ljava/util/Date;

.field protected static final MIN_JULIAN:I = -0x7f000000

.field protected static final MIN_MILLIS:J = -0x28ec76c40e65000L

.field public static final MONDAY:I = 0x2

.field public static final MONTH:I = 0x2

.field public static final NOVEMBER:I = 0xa

.field public static final OCTOBER:I = 0x9

.field protected static final ONE_DAY:J = 0x5265c00L

.field protected static final ONE_HOUR:I = 0x36ee80

.field protected static final ONE_MINUTE:I = 0xea60

.field protected static final ONE_SECOND:I = 0x3e8

.field protected static final ONE_WEEK:J = 0x240c8400L

.field private static final PATTERN_CACHE:Lcom/ibm/icu/impl/ICUCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/ibm/icu/impl/ICUCache<",
            "Ljava/lang/String;",
            "Lcom/ibm/icu/util/Calendar$PatternData;",
            ">;"
        }
    .end annotation
.end field

.field public static final PM:I = 0x1

.field private static final QUOTE:C = '\''

.field protected static final RESOLVE_REMAP:I = 0x20

.field public static final SATURDAY:I = 0x7

.field public static final SECOND:I = 0xd

.field public static final SEPTEMBER:I = 0x8

.field private static STAMP_MAX:I = 0x0

.field public static final SUNDAY:I = 0x1

.field public static final THURSDAY:I = 0x5

.field public static final TUESDAY:I = 0x3

.field public static final UNDECIMBER:I = 0xc

.field protected static final UNSET:I = 0x0

.field public static final WEDNESDAY:I = 0x4

.field public static final WEEKDAY:I = 0x0

.field public static final WEEKEND:I = 0x1

.field public static final WEEKEND_CEASE:I = 0x3

.field public static final WEEKEND_ONSET:I = 0x2

.field public static final WEEK_OF_MONTH:I = 0x4

.field public static final WEEK_OF_YEAR:I = 0x3

.field public static final YEAR:I = 0x1

.field public static final YEAR_WOY:I = 0x11

.field public static final ZONE_OFFSET:I = 0xf

.field private static cachedLocaleData:Lcom/ibm/icu/impl/ICUCache; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/ibm/icu/impl/ICUCache<",
            "Lcom/ibm/icu/util/ULocale;",
            "Lcom/ibm/icu/util/Calendar$WeekData;",
            ">;"
        }
    .end annotation
.end field

.field private static final calTypes:[Ljava/lang/String;

.field private static final serialVersionUID:J = 0x565b47a9d4dd4fcdL

.field private static shim:Lcom/ibm/icu/util/Calendar$CalendarShim;


# instance fields
.field private actualLocale:Lcom/ibm/icu/util/ULocale;

.field private transient areAllFieldsSet:Z

.field private transient areFieldsSet:Z

.field private transient areFieldsVirtuallySet:Z

.field private transient fields:[I

.field private firstDayOfWeek:I

.field private transient gregorianDayOfMonth:I

.field private transient gregorianDayOfYear:I

.field private transient gregorianMonth:I

.field private transient gregorianYear:I

.field private transient internalSetMask:I

.field private transient isTimeSet:Z

.field private lenient:Z

.field private minimalDaysInFirstWeek:I

.field private transient nextStamp:I

.field private transient stamp:[I

.field private time:J

.field private validLocale:Lcom/ibm/icu/util/ULocale;

.field private weekendCease:I

.field private weekendCeaseMillis:I

.field private weekendOnset:I

.field private weekendOnsetMillis:I

.field private zone:Lcom/ibm/icu/util/TimeZone;


# direct methods
.method static constructor <clinit>()V
    .locals 25

    .line 1219
    new-instance v0, Ljava/util/Date;

    const-wide v1, -0x28ec76c40e65000L

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    sput-object v0, Lcom/ibm/icu/util/Calendar;->MIN_DATE:Ljava/util/Date;

    .line 1241
    new-instance v0, Ljava/util/Date;

    const-wide v1, 0x28d47dbbf19b000L

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    sput-object v0, Lcom/ibm/icu/util/Calendar;->MAX_DATE:Ljava/util/Date;

    .line 1379
    new-instance v0, Lcom/ibm/icu/impl/SimpleCache;

    invoke-direct {v0}, Lcom/ibm/icu/impl/SimpleCache;-><init>()V

    sput-object v0, Lcom/ibm/icu/util/Calendar;->cachedLocaleData:Lcom/ibm/icu/impl/ICUCache;

    const/16 v0, 0x2710

    .line 1659
    sput v0, Lcom/ibm/icu/util/Calendar;->STAMP_MAX:I

    const-string v1, "gregorian"

    const-string v2, "japanese"

    const-string v3, "buddhist"

    const-string v4, "roc"

    const-string v5, "persian"

    const-string v6, "islamic-civil"

    const-string v7, "islamic"

    const-string v8, "hebrew"

    const-string v9, "chinese"

    const-string v10, "indian"

    const-string v11, "coptic"

    const-string v12, "ethiopic"

    const-string v13, "ethiopic-amete-alem"

    const-string v14, "iso8601"

    .line 1661
    filled-new-array/range {v1 .. v14}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ibm/icu/util/Calendar;->calTypes:[Ljava/lang/String;

    .line 3249
    new-instance v0, Lcom/ibm/icu/impl/SimpleCache;

    invoke-direct {v0}, Lcom/ibm/icu/impl/SimpleCache;-><init>()V

    sput-object v0, Lcom/ibm/icu/util/Calendar;->PATTERN_CACHE:Lcom/ibm/icu/impl/ICUCache;

    const-string v1, "HH:mm:ss z"

    const-string v2, "HH:mm:ss z"

    const-string v3, "HH:mm:ss"

    const-string v4, "HH:mm"

    const-string v5, "EEEE, yyyy MMMM dd"

    const-string/jumbo v6, "yyyy MMMM d"

    const-string/jumbo v7, "yyyy MMM d"

    const-string/jumbo v8, "yy/MM/dd"

    const-string/jumbo v9, "{1} {0}"

    const-string/jumbo v10, "{1} {0}"

    const-string/jumbo v11, "{1} {0}"

    const-string/jumbo v12, "{1} {0}"

    const-string/jumbo v13, "{1} {0}"

    .line 3252
    filled-new-array/range {v1 .. v13}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ibm/icu/util/Calendar;->DEFAULT_PATTERNS:[Ljava/lang/String;

    const/16 v0, 0x17

    new-array v0, v0, [[I

    const/4 v1, 0x0

    new-array v2, v1, [I

    aput-object v2, v0, v1

    new-array v2, v1, [I

    const/4 v3, 0x1

    aput-object v2, v0, v3

    new-array v2, v1, [I

    const/4 v4, 0x2

    aput-object v2, v0, v4

    new-array v2, v1, [I

    const/4 v5, 0x3

    aput-object v2, v0, v5

    new-array v2, v1, [I

    const/4 v6, 0x4

    aput-object v2, v0, v6

    new-array v2, v1, [I

    const/4 v7, 0x5

    aput-object v2, v0, v7

    new-array v2, v1, [I

    const/4 v8, 0x6

    aput-object v2, v0, v8

    new-array v2, v6, [I

    .line 3883
    fill-array-data v2, :array_0

    const/4 v9, 0x7

    aput-object v2, v0, v9

    new-array v2, v1, [I

    const/16 v10, 0x8

    aput-object v2, v0, v10

    new-array v2, v6, [I

    fill-array-data v2, :array_1

    const/16 v11, 0x9

    aput-object v2, v0, v11

    new-array v2, v6, [I

    fill-array-data v2, :array_2

    const/16 v12, 0xa

    aput-object v2, v0, v12

    new-array v2, v6, [I

    fill-array-data v2, :array_3

    const/16 v13, 0xb

    aput-object v2, v0, v13

    new-array v2, v6, [I

    fill-array-data v2, :array_4

    const/16 v14, 0xc

    aput-object v2, v0, v14

    new-array v2, v6, [I

    fill-array-data v2, :array_5

    const/16 v15, 0xd

    aput-object v2, v0, v15

    new-array v2, v6, [I

    fill-array-data v2, :array_6

    const/16 v15, 0xe

    aput-object v2, v0, v15

    new-array v2, v6, [I

    fill-array-data v2, :array_7

    const/16 v15, 0xf

    aput-object v2, v0, v15

    new-array v2, v6, [I

    fill-array-data v2, :array_8

    const/16 v15, 0x10

    aput-object v2, v0, v15

    new-array v2, v1, [I

    const/16 v15, 0x11

    aput-object v2, v0, v15

    new-array v2, v6, [I

    fill-array-data v2, :array_9

    const/16 v15, 0x12

    aput-object v2, v0, v15

    new-array v2, v1, [I

    const/16 v16, 0x13

    aput-object v2, v0, v16

    new-array v2, v6, [I

    fill-array-data v2, :array_a

    const/16 v16, 0x14

    aput-object v2, v0, v16

    new-array v2, v6, [I

    fill-array-data v2, :array_b

    const/16 v16, 0x15

    aput-object v2, v0, v16

    new-array v2, v6, [I

    fill-array-data v2, :array_c

    const/16 v16, 0x16

    aput-object v2, v0, v16

    sput-object v0, Lcom/ibm/icu/util/Calendar;->LIMITS:[[I

    new-array v0, v4, [[[I

    new-array v2, v10, [[I

    new-array v13, v3, [I

    aput v7, v13, v1

    aput-object v13, v2, v1

    new-array v13, v4, [I

    .line 4641
    fill-array-data v13, :array_d

    aput-object v13, v2, v3

    new-array v13, v4, [I

    fill-array-data v13, :array_e

    aput-object v13, v2, v4

    new-array v13, v4, [I

    fill-array-data v13, :array_f

    aput-object v13, v2, v5

    new-array v13, v4, [I

    fill-array-data v13, :array_10

    aput-object v13, v2, v6

    new-array v13, v4, [I

    fill-array-data v13, :array_11

    aput-object v13, v2, v7

    new-array v13, v4, [I

    fill-array-data v13, :array_12

    aput-object v13, v2, v8

    new-array v13, v3, [I

    aput v8, v13, v1

    aput-object v13, v2, v9

    aput-object v2, v0, v1

    new-array v2, v7, [[I

    new-array v13, v3, [I

    aput v5, v13, v1

    aput-object v13, v2, v1

    new-array v13, v3, [I

    aput v6, v13, v1

    aput-object v13, v2, v3

    new-array v13, v3, [I

    aput v10, v13, v1

    aput-object v13, v2, v4

    new-array v13, v4, [I

    fill-array-data v13, :array_13

    aput-object v13, v2, v5

    new-array v13, v4, [I

    fill-array-data v13, :array_14

    aput-object v13, v2, v6

    aput-object v2, v0, v3

    sput-object v0, Lcom/ibm/icu/util/Calendar;->DATE_PRECEDENCE:[[[I

    new-array v0, v3, [[[I

    new-array v2, v4, [[I

    new-array v13, v3, [I

    aput v9, v13, v1

    aput-object v13, v2, v1

    new-array v13, v3, [I

    aput v15, v13, v1

    aput-object v13, v2, v3

    aput-object v2, v0, v1

    .line 4661
    sput-object v0, Lcom/ibm/icu/util/Calendar;->DOW_PRECEDENCE:[[[I

    new-array v0, v14, [[I

    new-array v2, v6, [I

    .line 5360
    fill-array-data v2, :array_15

    aput-object v2, v0, v1

    new-array v1, v6, [I

    fill-array-data v1, :array_16

    aput-object v1, v0, v3

    new-array v1, v6, [I

    fill-array-data v1, :array_17

    aput-object v1, v0, v4

    new-array v1, v6, [I

    fill-array-data v1, :array_18

    aput-object v1, v0, v5

    new-array v1, v6, [I

    fill-array-data v1, :array_19

    aput-object v1, v0, v6

    new-array v1, v6, [I

    fill-array-data v1, :array_1a

    aput-object v1, v0, v7

    new-array v1, v6, [I

    fill-array-data v1, :array_1b

    aput-object v1, v0, v8

    new-array v1, v6, [I

    fill-array-data v1, :array_1c

    aput-object v1, v0, v9

    new-array v1, v6, [I

    fill-array-data v1, :array_1d

    aput-object v1, v0, v10

    new-array v1, v6, [I

    fill-array-data v1, :array_1e

    aput-object v1, v0, v11

    new-array v1, v6, [I

    fill-array-data v1, :array_1f

    aput-object v1, v0, v12

    new-array v1, v6, [I

    fill-array-data v1, :array_20

    const/16 v2, 0xb

    aput-object v1, v0, v2

    sput-object v0, Lcom/ibm/icu/util/Calendar;->GREGORIAN_MONTH_COUNT:[[I

    const-string v3, "ERA"

    const-string v4, "YEAR"

    const-string v5, "MONTH"

    const-string v6, "WEEK_OF_YEAR"

    const-string v7, "WEEK_OF_MONTH"

    const-string v8, "DAY_OF_MONTH"

    const-string v9, "DAY_OF_YEAR"

    const-string v10, "DAY_OF_WEEK"

    const-string v11, "DAY_OF_WEEK_IN_MONTH"

    const-string v12, "AM_PM"

    const-string v13, "HOUR"

    const-string v14, "HOUR_OF_DAY"

    const-string v15, "MINUTE"

    const-string v16, "SECOND"

    const-string v17, "MILLISECOND"

    const-string v18, "ZONE_OFFSET"

    const-string v19, "DST_OFFSET"

    const-string v20, "YEAR_WOY"

    const-string v21, "DOW_LOCAL"

    const-string v22, "EXTENDED_YEAR"

    const-string v23, "JULIAN_DAY"

    const-string v24, "MILLISECONDS_IN_DAY"

    .line 5501
    filled-new-array/range {v3 .. v24}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ibm/icu/util/Calendar;->FIELD_NAME:[Ljava/lang/String;

    return-void

    :array_0
    .array-data 4
        0x1
        0x1
        0x7
        0x7
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
        0x1
        0x1
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x0
        0xb
        0xb
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x0
        0x17
        0x17
    .end array-data

    :array_4
    .array-data 4
        0x0
        0x0
        0x3b
        0x3b
    .end array-data

    :array_5
    .array-data 4
        0x0
        0x0
        0x3b
        0x3b
    .end array-data

    :array_6
    .array-data 4
        0x0
        0x0
        0x3e7
        0x3e7
    .end array-data

    :array_7
    .array-data 4
        -0x2932e00
        -0x2932e00
        0x2932e00
        0x2932e00
    .end array-data

    :array_8
    .array-data 4
        0x0
        0x0
        0x36ee80
        0x36ee80
    .end array-data

    :array_9
    .array-data 4
        0x1
        0x1
        0x7
        0x7
    .end array-data

    :array_a
    .array-data 4
        -0x7f000000
        -0x7f000000
        0x7f000000
        0x7f000000
    .end array-data

    :array_b
    .array-data 4
        0x0
        0x0
        0x5265bff
        0x5265bff
    .end array-data

    :array_c
    .array-data 4
        0x0
        0x0
        0x1
        0x1
    .end array-data

    :array_d
    .array-data 4
        0x3
        0x7
    .end array-data

    :array_e
    .array-data 4
        0x4
        0x7
    .end array-data

    :array_f
    .array-data 4
        0x8
        0x7
    .end array-data

    :array_10
    .array-data 4
        0x3
        0x12
    .end array-data

    :array_11
    .array-data 4
        0x4
        0x12
    .end array-data

    :array_12
    .array-data 4
        0x8
        0x12
    .end array-data

    :array_13
    .array-data 4
        0x28
        0x7
    .end array-data

    :array_14
    .array-data 4
        0x28
        0x12
    .end array-data

    :array_15
    .array-data 4
        0x1f
        0x1f
        0x0
        0x0
    .end array-data

    :array_16
    .array-data 4
        0x1c
        0x1d
        0x1f
        0x1f
    .end array-data

    :array_17
    .array-data 4
        0x1f
        0x1f
        0x3b
        0x3c
    .end array-data

    :array_18
    .array-data 4
        0x1e
        0x1e
        0x5a
        0x5b
    .end array-data

    :array_19
    .array-data 4
        0x1f
        0x1f
        0x78
        0x79
    .end array-data

    :array_1a
    .array-data 4
        0x1e
        0x1e
        0x97
        0x98
    .end array-data

    :array_1b
    .array-data 4
        0x1f
        0x1f
        0xb5
        0xb6
    .end array-data

    :array_1c
    .array-data 4
        0x1f
        0x1f
        0xd4
        0xd5
    .end array-data

    :array_1d
    .array-data 4
        0x1e
        0x1e
        0xf3
        0xf4
    .end array-data

    :array_1e
    .array-data 4
        0x1f
        0x1f
        0x111
        0x112
    .end array-data

    :array_1f
    .array-data 4
        0x1e
        0x1e
        0x130
        0x131
    .end array-data

    :array_20
    .array-data 4
        0x1f
        0x1f
        0x14e
        0x14f
    .end array-data
.end method

.method protected constructor <init>()V
    .locals 2

    .line 1495
    invoke-static {}, Lcom/ibm/icu/util/TimeZone;->getDefault()Lcom/ibm/icu/util/TimeZone;

    move-result-object v0

    sget-object v1, Lcom/ibm/icu/util/ULocale$Category;->FORMAT:Lcom/ibm/icu/util/ULocale$Category;

    invoke-static {v1}, Lcom/ibm/icu/util/ULocale;->getDefault(Lcom/ibm/icu/util/ULocale$Category;)Lcom/ibm/icu/util/ULocale;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/ibm/icu/util/Calendar;-><init>(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)V

    return-void
.end method

.method protected constructor <init>(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)V
    .locals 1

    .line 1516
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 1317
    iput-boolean v0, p0, Lcom/ibm/icu/util/Calendar;->lenient:Z

    const/4 v0, 0x2

    .line 1413
    iput v0, p0, Lcom/ibm/icu/util/Calendar;->nextStamp:I

    .line 1517
    iput-object p1, p0, Lcom/ibm/icu/util/Calendar;->zone:Lcom/ibm/icu/util/TimeZone;

    .line 1518
    invoke-direct {p0, p2}, Lcom/ibm/icu/util/Calendar;->setWeekData(Lcom/ibm/icu/util/ULocale;)V

    .line 1519
    invoke-direct {p0}, Lcom/ibm/icu/util/Calendar;->initInternal()V

    return-void
.end method

.method protected constructor <init>(Lcom/ibm/icu/util/TimeZone;Ljava/util/Locale;)V
    .locals 0

    .line 1506
    invoke-static {p2}, Lcom/ibm/icu/util/ULocale;->forLocale(Ljava/util/Locale;)Lcom/ibm/icu/util/ULocale;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/util/Calendar;-><init>(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)V

    return-void
.end method

.method static synthetic access$1000()Lcom/ibm/icu/impl/ICUCache;
    .locals 1

    .line 620
    sget-object v0, Lcom/ibm/icu/util/Calendar;->PATTERN_CACHE:Lcom/ibm/icu/impl/ICUCache;

    return-object v0
.end method

.method static synthetic access$1100()[Ljava/lang/String;
    .locals 1

    .line 620
    sget-object v0, Lcom/ibm/icu/util/Calendar;->DEFAULT_PATTERNS:[Ljava/lang/String;

    return-object v0
.end method

.method private compare(Ljava/lang/Object;)J
    .locals 4

    .line 2278
    instance-of v0, p1, Lcom/ibm/icu/util/Calendar;

    if-eqz v0, :cond_0

    .line 2279
    check-cast p1, Lcom/ibm/icu/util/Calendar;

    invoke-virtual {p1}, Lcom/ibm/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    goto :goto_0

    .line 2280
    :cond_0
    instance-of v0, p1, Ljava/util/Date;

    if-eqz v0, :cond_1

    .line 2281
    check-cast p1, Ljava/util/Date;

    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    .line 2285
    :goto_0
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    return-wide v2

    .line 2283
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "is not a Calendar or Date"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private final computeGregorianAndDOWFields(I)V
    .locals 2

    .line 4483
    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->computeGregorianFields(I)V

    .line 4486
    iget-object v0, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    invoke-static {p1}, Lcom/ibm/icu/util/Calendar;->julianDayToDayOfWeek(I)I

    move-result p1

    const/4 v1, 0x7

    aput p1, v0, v1

    .line 4489
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getFirstDayOfWeek()I

    move-result v0

    sub-int/2addr p1, v0

    const/4 v0, 0x1

    add-int/2addr p1, v0

    if-ge p1, v0, :cond_0

    add-int/lit8 p1, p1, 0x7

    .line 4493
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    const/16 v1, 0x12

    aput p1, v0, v1

    return-void
.end method

.method private final computeWeekFields()V
    .locals 10

    .line 4567
    iget-object v0, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    const/16 v1, 0x13

    aget v1, v0, v1

    const/4 v2, 0x7

    .line 4568
    aget v3, v0, v2

    const/4 v4, 0x6

    .line 4569
    aget v0, v0, v4

    add-int/lit8 v5, v3, 0x7

    .line 4581
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getFirstDayOfWeek()I

    move-result v6

    sub-int/2addr v5, v6

    rem-int/2addr v5, v2

    sub-int v6, v3, v0

    add-int/lit16 v6, v6, 0x1b59

    .line 4582
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getFirstDayOfWeek()I

    move-result v7

    sub-int/2addr v6, v7

    rem-int/2addr v6, v2

    add-int/lit8 v7, v0, -0x1

    add-int/2addr v7, v6

    .line 4583
    div-int/2addr v7, v2

    rsub-int/lit8 v6, v6, 0x7

    .line 4584
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getMinimalDaysInFirstWeek()I

    move-result v8

    if-lt v6, v8, :cond_0

    add-int/lit8 v7, v7, 0x1

    :cond_0
    const/4 v6, 0x1

    if-nez v7, :cond_1

    add-int/lit8 v4, v1, -0x1

    .line 4596
    invoke-virtual {p0, v4}, Lcom/ibm/icu/util/Calendar;->handleGetYearLength(I)I

    move-result v4

    add-int/2addr v0, v4

    .line 4597
    invoke-virtual {p0, v0, v3}, Lcom/ibm/icu/util/Calendar;->weekNumber(II)I

    move-result v7

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 4600
    :cond_1
    invoke-virtual {p0, v1}, Lcom/ibm/icu/util/Calendar;->handleGetYearLength(I)I

    move-result v8

    add-int/lit8 v9, v8, -0x5

    if-lt v0, v9, :cond_3

    add-int v9, v5, v8

    sub-int/2addr v9, v0

    .line 4608
    rem-int/2addr v9, v2

    if-gez v9, :cond_2

    add-int/lit8 v9, v9, 0x7

    :cond_2
    sub-int/2addr v4, v9

    .line 4612
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getMinimalDaysInFirstWeek()I

    move-result v9

    if-lt v4, v9, :cond_3

    add-int/2addr v0, v2

    sub-int/2addr v0, v5

    if-le v0, v8, :cond_3

    add-int/lit8 v1, v1, 0x1

    const/4 v7, 0x1

    .line 4619
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    const/4 v4, 0x3

    aput v7, v0, v4

    const/16 v4, 0x11

    .line 4620
    aput v1, v0, v4

    const/4 v1, 0x5

    .line 4623
    aget v1, v0, v1

    const/4 v4, 0x4

    .line 4624
    invoke-virtual {p0, v1, v3}, Lcom/ibm/icu/util/Calendar;->weekNumber(II)I

    move-result v3

    aput v3, v0, v4

    .line 4625
    iget-object v0, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    const/16 v3, 0x8

    sub-int/2addr v1, v6

    div-int/2addr v1, v2

    add-int/2addr v1, v6

    aput v1, v0, v3

    return-void
.end method

.method static createInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/Calendar;
    .locals 4

    .line 1786
    invoke-static {}, Lcom/ibm/icu/util/TimeZone;->getDefault()Lcom/ibm/icu/util/TimeZone;

    move-result-object v0

    .line 1787
    invoke-static {p0}, Lcom/ibm/icu/util/Calendar;->getCalendarTypeForLocale(Lcom/ibm/icu/util/ULocale;)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-ne v1, v3, :cond_0

    const/4 v1, 0x0

    :cond_0
    packed-switch v1, :pswitch_data_0

    .line 1845
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Unknown calendar type"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1838
    :pswitch_0
    new-instance v1, Lcom/ibm/icu/util/GregorianCalendar;

    invoke-direct {v1, v0, p0}, Lcom/ibm/icu/util/GregorianCalendar;-><init>(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)V

    const/4 p0, 0x2

    .line 1839
    invoke-virtual {v1, p0}, Lcom/ibm/icu/util/Calendar;->setFirstDayOfWeek(I)V

    const/4 p0, 0x4

    .line 1840
    invoke-virtual {v1, p0}, Lcom/ibm/icu/util/Calendar;->setMinimalDaysInFirstWeek(I)V

    goto :goto_0

    .line 1833
    :pswitch_1
    new-instance v1, Lcom/ibm/icu/util/EthiopicCalendar;

    invoke-direct {v1, v0, p0}, Lcom/ibm/icu/util/EthiopicCalendar;-><init>(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)V

    .line 1834
    move-object p0, v1

    check-cast p0, Lcom/ibm/icu/util/EthiopicCalendar;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/ibm/icu/util/EthiopicCalendar;->setAmeteAlemEra(Z)V

    goto :goto_0

    .line 1830
    :pswitch_2
    new-instance v1, Lcom/ibm/icu/util/EthiopicCalendar;

    invoke-direct {v1, v0, p0}, Lcom/ibm/icu/util/EthiopicCalendar;-><init>(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)V

    goto :goto_0

    .line 1827
    :pswitch_3
    new-instance v1, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v1, v0, p0}, Lcom/ibm/icu/util/CopticCalendar;-><init>(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)V

    goto :goto_0

    .line 1824
    :pswitch_4
    new-instance v1, Lcom/ibm/icu/util/IndianCalendar;

    invoke-direct {v1, v0, p0}, Lcom/ibm/icu/util/IndianCalendar;-><init>(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)V

    goto :goto_0

    .line 1821
    :pswitch_5
    new-instance v1, Lcom/ibm/icu/util/ChineseCalendar;

    invoke-direct {v1, v0, p0}, Lcom/ibm/icu/util/ChineseCalendar;-><init>(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)V

    goto :goto_0

    .line 1818
    :pswitch_6
    new-instance v1, Lcom/ibm/icu/util/HebrewCalendar;

    invoke-direct {v1, v0, p0}, Lcom/ibm/icu/util/HebrewCalendar;-><init>(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)V

    goto :goto_0

    .line 1814
    :pswitch_7
    new-instance v1, Lcom/ibm/icu/util/IslamicCalendar;

    invoke-direct {v1, v0, p0}, Lcom/ibm/icu/util/IslamicCalendar;-><init>(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)V

    .line 1815
    move-object p0, v1

    check-cast p0, Lcom/ibm/icu/util/IslamicCalendar;

    invoke-virtual {p0, v2}, Lcom/ibm/icu/util/IslamicCalendar;->setCivil(Z)V

    goto :goto_0

    .line 1811
    :pswitch_8
    new-instance v1, Lcom/ibm/icu/util/IslamicCalendar;

    invoke-direct {v1, v0, p0}, Lcom/ibm/icu/util/IslamicCalendar;-><init>(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)V

    goto :goto_0

    .line 1808
    :pswitch_9
    new-instance v1, Lcom/ibm/icu/util/GregorianCalendar;

    invoke-direct {v1, v0, p0}, Lcom/ibm/icu/util/GregorianCalendar;-><init>(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)V

    goto :goto_0

    .line 1804
    :pswitch_a
    new-instance v1, Lcom/ibm/icu/util/TaiwanCalendar;

    invoke-direct {v1, v0, p0}, Lcom/ibm/icu/util/TaiwanCalendar;-><init>(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)V

    goto :goto_0

    .line 1801
    :pswitch_b
    new-instance v1, Lcom/ibm/icu/util/BuddhistCalendar;

    invoke-direct {v1, v0, p0}, Lcom/ibm/icu/util/BuddhistCalendar;-><init>(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)V

    goto :goto_0

    .line 1798
    :pswitch_c
    new-instance v1, Lcom/ibm/icu/util/JapaneseCalendar;

    invoke-direct {v1, v0, p0}, Lcom/ibm/icu/util/JapaneseCalendar;-><init>(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)V

    goto :goto_0

    .line 1795
    :pswitch_d
    new-instance v1, Lcom/ibm/icu/util/GregorianCalendar;

    invoke-direct {v1, v0, p0}, Lcom/ibm/icu/util/GregorianCalendar;-><init>(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)V

    :goto_0
    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_d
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

.method private static expandOverride(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    const/16 v0, 0x3d

    .line 3379
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_0

    return-object p1

    :cond_0
    const/4 v0, 0x0

    const/16 v1, 0x20

    .line 3384
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 3386
    new-instance v3, Ljava/text/StringCharacterIterator;

    invoke-direct {v3, p0}, Ljava/text/StringCharacterIterator;-><init>(Ljava/lang/String;)V

    .line 3388
    invoke-virtual {v3}, Ljava/text/StringCharacterIterator;->first()C

    move-result p0

    move v1, p0

    const/16 p0, 0x20

    :goto_0
    const v4, 0xffff

    if-eq v1, v4, :cond_4

    const/16 v4, 0x27

    if-ne v1, v4, :cond_1

    xor-int/lit8 p0, v0, 0x1

    move v0, p0

    goto :goto_1

    :cond_1
    if-nez v0, :cond_3

    if-eq v1, p0, :cond_3

    .line 3395
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_2

    const-string p0, ";"

    .line 3396
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3398
    :cond_2
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string p0, "="

    .line 3399
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3400
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3388
    :cond_3
    :goto_1
    invoke-virtual {v3}, Ljava/text/StringCharacterIterator;->next()C

    move-result p0

    move v5, v1

    move v1, p0

    move p0, v5

    goto :goto_0

    .line 3404
    :cond_4
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected static final floorDivide(II)I
    .locals 0

    if-ltz p0, :cond_0

    .line 5446
    div-int/2addr p0, p1

    goto :goto_0

    :cond_0
    add-int/lit8 p0, p0, 0x1

    div-int/2addr p0, p1

    add-int/lit8 p0, p0, -0x1

    :goto_0
    return p0
.end method

.method protected static final floorDivide(II[I)I
    .locals 2

    const/4 v0, 0x0

    if-ltz p0, :cond_0

    .line 5468
    rem-int v1, p0, p1

    aput v1, p2, v0

    .line 5469
    div-int/2addr p0, p1

    return p0

    :cond_0
    add-int/lit8 v1, p0, 0x1

    .line 5471
    div-int/2addr v1, p1

    add-int/lit8 v1, v1, -0x1

    mul-int p1, p1, v1

    sub-int/2addr p0, p1

    .line 5472
    aput p0, p2, v0

    return v1
.end method

.method protected static final floorDivide(JI[I)I
    .locals 7

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    cmp-long v3, p0, v1

    if-ltz v3, :cond_0

    int-to-long v1, p2

    .line 5493
    rem-long v3, p0, v1

    long-to-int p2, v3

    aput p2, p3, v0

    .line 5494
    div-long/2addr p0, v1

    long-to-int p1, p0

    return p1

    :cond_0
    const-wide/16 v1, 0x1

    add-long v3, p0, v1

    int-to-long v5, p2

    .line 5496
    div-long/2addr v3, v5

    sub-long/2addr v3, v1

    long-to-int v1, v3

    mul-int p2, p2, v1

    int-to-long v2, p2

    sub-long/2addr p0, v2

    long-to-int p1, p0

    .line 5497
    aput p1, p3, v0

    return v1
.end method

.method protected static final floorDivide(JJ)J
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-ltz v2, :cond_0

    .line 5427
    div-long/2addr p0, p2

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x1

    add-long/2addr p0, v0

    div-long/2addr p0, p2

    sub-long/2addr p0, v0

    :goto_0
    return-wide p0
.end method

.method private static formatHelper(Lcom/ibm/icu/util/Calendar;Lcom/ibm/icu/util/ULocale;II)Lcom/ibm/icu/text/DateFormat;
    .locals 6

    .line 3270
    invoke-static {p0, p1}, Lcom/ibm/icu/util/Calendar$PatternData;->access$600(Lcom/ibm/icu/util/Calendar;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/Calendar$PatternData;

    move-result-object v0

    const/4 v1, 0x0

    if-ltz p3, :cond_0

    if-ltz p2, :cond_0

    .line 3276
    invoke-static {v0, p2}, Lcom/ibm/icu/util/Calendar$PatternData;->access$700(Lcom/ibm/icu/util/Calendar$PatternData;I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {v0}, Lcom/ibm/icu/util/Calendar$PatternData;->access$800(Lcom/ibm/icu/util/Calendar$PatternData;)[Ljava/lang/String;

    move-result-object v5

    aget-object v5, v5, p3

    aput-object v5, v3, v4

    const/4 v4, 0x1

    invoke-static {v0}, Lcom/ibm/icu/util/Calendar$PatternData;->access$800(Lcom/ibm/icu/util/Calendar$PatternData;)[Ljava/lang/String;

    move-result-object v5

    add-int/lit8 p2, p2, 0x4

    aget-object v5, v5, p2

    aput-object v5, v3, v4

    invoke-static {v2, v3}, Lcom/ibm/icu/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 3282
    invoke-static {v0}, Lcom/ibm/icu/util/Calendar$PatternData;->access$900(Lcom/ibm/icu/util/Calendar$PatternData;)[Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 3283
    invoke-static {v0}, Lcom/ibm/icu/util/Calendar$PatternData;->access$900(Lcom/ibm/icu/util/Calendar$PatternData;)[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, p2

    .line 3284
    invoke-static {v0}, Lcom/ibm/icu/util/Calendar$PatternData;->access$900(Lcom/ibm/icu/util/Calendar$PatternData;)[Ljava/lang/String;

    move-result-object v3

    aget-object v3, v3, p3

    .line 3285
    invoke-static {v0}, Lcom/ibm/icu/util/Calendar$PatternData;->access$800(Lcom/ibm/icu/util/Calendar$PatternData;)[Ljava/lang/String;

    move-result-object v4

    aget-object p2, v4, p2

    invoke-static {v0}, Lcom/ibm/icu/util/Calendar$PatternData;->access$800(Lcom/ibm/icu/util/Calendar$PatternData;)[Ljava/lang/String;

    move-result-object v0

    aget-object p3, v0, p3

    invoke-static {p2, p3, v1, v3}, Lcom/ibm/icu/util/Calendar;->mergeOverrideStrings(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    if-ltz p3, :cond_1

    .line 3291
    invoke-static {v0}, Lcom/ibm/icu/util/Calendar$PatternData;->access$800(Lcom/ibm/icu/util/Calendar$PatternData;)[Ljava/lang/String;

    move-result-object p2

    aget-object v2, p2, p3

    .line 3292
    invoke-static {v0}, Lcom/ibm/icu/util/Calendar$PatternData;->access$900(Lcom/ibm/icu/util/Calendar$PatternData;)[Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 3293
    invoke-static {v0}, Lcom/ibm/icu/util/Calendar$PatternData;->access$900(Lcom/ibm/icu/util/Calendar$PatternData;)[Ljava/lang/String;

    move-result-object p2

    aget-object v1, p2, p3

    goto :goto_0

    :cond_1
    if-ltz p2, :cond_3

    .line 3296
    invoke-static {v0}, Lcom/ibm/icu/util/Calendar$PatternData;->access$800(Lcom/ibm/icu/util/Calendar$PatternData;)[Ljava/lang/String;

    move-result-object p3

    add-int/lit8 p2, p2, 0x4

    aget-object v2, p3, p2

    .line 3297
    invoke-static {v0}, Lcom/ibm/icu/util/Calendar$PatternData;->access$900(Lcom/ibm/icu/util/Calendar$PatternData;)[Ljava/lang/String;

    move-result-object p3

    if-eqz p3, :cond_2

    .line 3298
    invoke-static {v0}, Lcom/ibm/icu/util/Calendar$PatternData;->access$900(Lcom/ibm/icu/util/Calendar$PatternData;)[Ljava/lang/String;

    move-result-object p3

    aget-object v1, p3, p2

    .line 3303
    :cond_2
    :goto_0
    invoke-virtual {p0, v2, v1, p1}, Lcom/ibm/icu/util/Calendar;->handleGetDateFormat(Ljava/lang/String;Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/DateFormat;

    move-result-object p1

    .line 3304
    invoke-virtual {p1, p0}, Lcom/ibm/icu/text/DateFormat;->setCalendar(Lcom/ibm/icu/util/Calendar;)V

    return-object p1

    .line 3301
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "No date or time style specified"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private getActualHelper(III)I
    .locals 4

    if-ne p2, p3, :cond_0

    return p2

    :cond_0
    const/4 v0, 0x1

    if-le p3, p2, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, -0x1

    .line 2511
    :goto_0
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ibm/icu/util/Calendar;

    .line 2515
    invoke-virtual {v2}, Lcom/ibm/icu/util/Calendar;->complete()V

    .line 2517
    invoke-virtual {v2, v0}, Lcom/ibm/icu/util/Calendar;->setLenient(Z)V

    if-gez v1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    .line 2518
    :goto_1
    invoke-virtual {v2, p1, v0}, Lcom/ibm/icu/util/Calendar;->prepareGetActual(IZ)V

    .line 2524
    invoke-virtual {v2, p1, p2}, Lcom/ibm/icu/util/Calendar;->set(II)V

    .line 2530
    invoke-virtual {v2, p1}, Lcom/ibm/icu/util/Calendar;->get(I)I

    move-result v0

    if-eq v0, p2, :cond_3

    const/4 v0, 0x4

    if-eq p1, v0, :cond_3

    if-lez v1, :cond_3

    return p2

    :cond_3
    add-int v0, p2, v1

    .line 2537
    invoke-virtual {v2, p1, v1}, Lcom/ibm/icu/util/Calendar;->add(II)V

    .line 2538
    invoke-virtual {v2, p1}, Lcom/ibm/icu/util/Calendar;->get(I)I

    move-result v3

    if-eq v3, v0, :cond_4

    goto :goto_2

    :cond_4
    move p2, v0

    if-ne v0, p3, :cond_3

    :goto_2
    return p2
.end method

.method public static getAvailableLocales()[Ljava/util/Locale;
    .locals 1

    .line 1715
    sget-object v0, Lcom/ibm/icu/util/Calendar;->shim:Lcom/ibm/icu/util/Calendar$CalendarShim;

    if-nez v0, :cond_0

    .line 1716
    invoke-static {}, Lcom/ibm/icu/impl/ICUResourceBundle;->getAvailableLocales()[Ljava/util/Locale;

    move-result-object v0

    return-object v0

    .line 1718
    :cond_0
    invoke-static {}, Lcom/ibm/icu/util/Calendar;->getShim()Lcom/ibm/icu/util/Calendar$CalendarShim;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ibm/icu/util/Calendar$CalendarShim;->getAvailableLocales()[Ljava/util/Locale;

    move-result-object v0

    return-object v0
.end method

.method public static getAvailableULocales()[Lcom/ibm/icu/util/ULocale;
    .locals 1

    .line 1729
    sget-object v0, Lcom/ibm/icu/util/Calendar;->shim:Lcom/ibm/icu/util/Calendar$CalendarShim;

    if-nez v0, :cond_0

    .line 1730
    invoke-static {}, Lcom/ibm/icu/impl/ICUResourceBundle;->getAvailableULocales()[Lcom/ibm/icu/util/ULocale;

    move-result-object v0

    return-object v0

    .line 1732
    :cond_0
    invoke-static {}, Lcom/ibm/icu/util/Calendar;->getShim()Lcom/ibm/icu/util/Calendar$CalendarShim;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ibm/icu/util/Calendar$CalendarShim;->getAvailableULocales()[Lcom/ibm/icu/util/ULocale;

    move-result-object v0

    return-object v0
.end method

.method private static getCalendarTypeForLocale(Lcom/ibm/icu/util/ULocale;)I
    .locals 3

    .line 1696
    invoke-static {p0}, Lcom/ibm/icu/impl/CalendarUtil;->getCalendarType(Lcom/ibm/icu/util/ULocale;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 1698
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    .line 1699
    :goto_0
    sget-object v1, Lcom/ibm/icu/util/Calendar;->calTypes:[Ljava/lang/String;

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 1700
    aget-object v1, v1, v0

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method public static getDateTimePattern(Lcom/ibm/icu/util/Calendar;Lcom/ibm/icu/util/ULocale;I)Ljava/lang/String;
    .locals 0

    .line 3348
    invoke-static {p0, p1}, Lcom/ibm/icu/util/Calendar$PatternData;->access$600(Lcom/ibm/icu/util/Calendar;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/Calendar$PatternData;

    move-result-object p0

    .line 3349
    invoke-static {p0, p2}, Lcom/ibm/icu/util/Calendar$PatternData;->access$700(Lcom/ibm/icu/util/Calendar$PatternData;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static declared-synchronized getInstance()Lcom/ibm/icu/util/Calendar;
    .locals 2

    const-class v0, Lcom/ibm/icu/util/Calendar;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1582
    :try_start_0
    invoke-static {v1, v1}, Lcom/ibm/icu/util/Calendar;->getInstanceInternal(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/Calendar;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized getInstance(Lcom/ibm/icu/util/TimeZone;)Lcom/ibm/icu/util/Calendar;
    .locals 2

    const-class v0, Lcom/ibm/icu/util/Calendar;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1593
    :try_start_0
    invoke-static {p0, v1}, Lcom/ibm/icu/util/Calendar;->getInstanceInternal(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/Calendar;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized getInstance(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/Calendar;
    .locals 1

    const-class v0, Lcom/ibm/icu/util/Calendar;

    monitor-enter v0

    .line 1639
    :try_start_0
    invoke-static {p0, p1}, Lcom/ibm/icu/util/Calendar;->getInstanceInternal(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/Calendar;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized getInstance(Lcom/ibm/icu/util/TimeZone;Ljava/util/Locale;)Lcom/ibm/icu/util/Calendar;
    .locals 1

    const-class v0, Lcom/ibm/icu/util/Calendar;

    monitor-enter v0

    .line 1627
    :try_start_0
    invoke-static {p1}, Lcom/ibm/icu/util/ULocale;->forLocale(Ljava/util/Locale;)Lcom/ibm/icu/util/ULocale;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/ibm/icu/util/Calendar;->getInstanceInternal(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/Calendar;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/Calendar;
    .locals 2

    const-class v0, Lcom/ibm/icu/util/Calendar;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1615
    :try_start_0
    invoke-static {v1, p0}, Lcom/ibm/icu/util/Calendar;->getInstanceInternal(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/Calendar;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized getInstance(Ljava/util/Locale;)Lcom/ibm/icu/util/Calendar;
    .locals 2

    const-class v0, Lcom/ibm/icu/util/Calendar;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1604
    :try_start_0
    invoke-static {p0}, Lcom/ibm/icu/util/ULocale;->forLocale(Ljava/util/Locale;)Lcom/ibm/icu/util/ULocale;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/ibm/icu/util/Calendar;->getInstanceInternal(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/Calendar;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static getInstanceInternal(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/Calendar;
    .locals 2

    if-nez p1, :cond_0

    .line 1648
    sget-object p1, Lcom/ibm/icu/util/ULocale$Category;->FORMAT:Lcom/ibm/icu/util/ULocale$Category;

    invoke-static {p1}, Lcom/ibm/icu/util/ULocale;->getDefault(Lcom/ibm/icu/util/ULocale$Category;)Lcom/ibm/icu/util/ULocale;

    move-result-object p1

    :cond_0
    if-nez p0, :cond_1

    .line 1651
    invoke-static {}, Lcom/ibm/icu/util/TimeZone;->getDefault()Lcom/ibm/icu/util/TimeZone;

    move-result-object p0

    .line 1653
    :cond_1
    invoke-static {}, Lcom/ibm/icu/util/Calendar;->getShim()Lcom/ibm/icu/util/Calendar$CalendarShim;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/ibm/icu/util/Calendar$CalendarShim;->createInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/Calendar;

    move-result-object p1

    .line 1654
    invoke-virtual {p1, p0}, Lcom/ibm/icu/util/Calendar;->setTimeZone(Lcom/ibm/icu/util/TimeZone;)V

    .line 1655
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/ibm/icu/util/Calendar;->setTimeInMillis(J)V

    return-object p1
.end method

.method public static final getKeywordValuesForLocale(Ljava/lang/String;Lcom/ibm/icu/util/ULocale;Z)[Ljava/lang/String;
    .locals 3

    .line 1947
    invoke-virtual {p1}, Lcom/ibm/icu/util/ULocale;->getCountry()Ljava/lang/String;

    move-result-object p0

    .line 1948
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    .line 1949
    invoke-static {p1}, Lcom/ibm/icu/util/ULocale;->addLikelySubtags(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/ULocale;

    move-result-object p0

    .line 1950
    invoke-virtual {p0}, Lcom/ibm/icu/util/ULocale;->getCountry()Ljava/lang/String;

    move-result-object p0

    .line 1954
    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 1956
    sget-object v0, Lcom/ibm/icu/impl/ICUResourceBundle;->ICU_DATA_CLASS_LOADER:Ljava/lang/ClassLoader;

    const-string v1, "com/ibm/icu/impl/data/icudt48b"

    const-string/jumbo v2, "supplementalData"

    invoke-static {v1, v2, v0}, Lcom/ibm/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v0

    const-string v1, "calendarPreferenceData"

    .line 1960
    invoke-virtual {v0, v1}, Lcom/ibm/icu/util/UResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v0

    .line 1963
    :try_start_0
    invoke-virtual {v0, p0}, Lcom/ibm/icu/util/UResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p0
    :try_end_0
    .catch Ljava/util/MissingResourceException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p0, "001"

    .line 1966
    invoke-virtual {v0, p0}, Lcom/ibm/icu/util/UResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p0

    .line 1969
    :goto_0
    invoke-virtual {p0}, Lcom/ibm/icu/util/UResourceBundle;->getStringArray()[Ljava/lang/String;

    move-result-object p0

    if-eqz p2, :cond_1

    return-object p0

    :cond_1
    const/4 p2, 0x0

    const/4 v0, 0x0

    .line 1976
    :goto_1
    array-length v1, p0

    if-ge v0, v1, :cond_2

    .line 1977
    aget-object v1, p0, v0

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1980
    :cond_2
    :goto_2
    sget-object p0, Lcom/ibm/icu/util/Calendar;->calTypes:[Ljava/lang/String;

    array-length v0, p0

    if-ge p2, v0, :cond_4

    .line 1981
    aget-object p0, p0, p2

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    .line 1982
    sget-object p0, Lcom/ibm/icu/util/Calendar;->calTypes:[Ljava/lang/String;

    aget-object p0, p0, p2

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    .line 1985
    :cond_4
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p0

    new-array p0, p0, [Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method private static getShim()Lcom/ibm/icu/util/Calendar$CalendarShim;
    .locals 2

    .line 1769
    sget-object v0, Lcom/ibm/icu/util/Calendar;->shim:Lcom/ibm/icu/util/Calendar$CalendarShim;

    if-nez v0, :cond_0

    :try_start_0
    const-string v0, "com.ibm.icu.util.CalendarServiceShim"

    .line 1771
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 1772
    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/util/Calendar$CalendarShim;

    sput-object v0, Lcom/ibm/icu/util/Calendar;->shim:Lcom/ibm/icu/util/Calendar$CalendarShim;
    :try_end_0
    .catch Ljava/util/MissingResourceException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1778
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    :catch_1
    move-exception v0

    .line 1775
    throw v0

    .line 1781
    :cond_0
    :goto_0
    sget-object v0, Lcom/ibm/icu/util/Calendar;->shim:Lcom/ibm/icu/util/Calendar$CalendarShim;

    return-object v0
.end method

.method protected static final gregorianMonthLength(II)I
    .locals 1

    .line 5399
    sget-object v0, Lcom/ibm/icu/util/Calendar;->GREGORIAN_MONTH_COUNT:[[I

    aget-object p1, v0, p1

    invoke-static {p0}, Lcom/ibm/icu/util/Calendar;->isGregorianLeapYear(I)Z

    move-result p0

    aget p0, p1, p0

    return p0
.end method

.method protected static final gregorianPreviousMonthLength(II)I
    .locals 0

    if-lez p1, :cond_0

    add-int/lit8 p1, p1, -0x1

    .line 5410
    invoke-static {p0, p1}, Lcom/ibm/icu/util/Calendar;->gregorianMonthLength(II)I

    move-result p0

    goto :goto_0

    :cond_0
    const/16 p0, 0x1f

    :goto_0
    return p0
.end method

.method private initInternal()V
    .locals 4

    .line 1553
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->handleCreateFields()[I

    move-result-object v0

    iput-object v0, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    if-eqz v0, :cond_1

    .line 1556
    array-length v1, v0

    const/16 v2, 0x17

    if-lt v1, v2, :cond_1

    array-length v1, v0

    const/16 v3, 0x20

    if-gt v1, v3, :cond_1

    .line 1561
    array-length v0, v0

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/ibm/icu/util/Calendar;->stamp:[I

    const v0, 0x480067

    .line 1569
    :goto_0
    iget-object v1, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    array-length v1, v1

    if-ge v2, v1, :cond_0

    const/4 v1, 0x1

    shl-int/2addr v1, v2

    or-int/2addr v0, v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1572
    :cond_0
    iput v0, p0, Lcom/ibm/icu/util/Calendar;->internalSetMask:I

    return-void

    .line 1558
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Invalid fields[]"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method protected static final isGregorianLeapYear(I)Z
    .locals 1

    .line 5388
    rem-int/lit8 v0, p0, 0x4

    if-nez v0, :cond_1

    rem-int/lit8 v0, p0, 0x64

    if-nez v0, :cond_0

    rem-int/lit16 p0, p0, 0x190

    if-nez p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method protected static final julianDayToDayOfWeek(I)I
    .locals 1

    add-int/lit8 p0, p0, 0x2

    .line 5549
    rem-int/lit8 p0, p0, 0x7

    const/4 v0, 0x1

    if-ge p0, v0, :cond_0

    add-int/lit8 p0, p0, 0x7

    :cond_0
    return p0
.end method

.method protected static final julianDayToMillis(I)J
    .locals 4

    const v0, 0x253d8c    # 3.419992E-39f

    sub-int/2addr p0, v0

    int-to-long v0, p0

    const-wide/32 v2, 0x5265c00

    mul-long v0, v0, v2

    return-wide v0
.end method

.method private static mergeOverrideStrings(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-nez p2, :cond_0

    if-nez p3, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    if-nez p2, :cond_1

    .line 3360
    invoke-static {p1, p3}, Lcom/ibm/icu/util/Calendar;->expandOverride(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    if-nez p3, :cond_2

    .line 3364
    invoke-static {p0, p2}, Lcom/ibm/icu/util/Calendar;->expandOverride(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3367
    :cond_2
    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    return-object p2

    .line 3371
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0, p2}, Lcom/ibm/icu/util/Calendar;->expandOverride(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ";"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1, p3}, Lcom/ibm/icu/util/Calendar;->expandOverride(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected static final millisToJulianDay(J)I
    .locals 2

    const-wide/32 v0, 0x5265c00

    .line 5529
    invoke-static {p0, p1, v0, v1}, Lcom/ibm/icu/util/Calendar;->floorDivide(JJ)J

    move-result-wide p0

    const-wide/32 v0, 0x253d8c

    add-long/2addr p0, v0

    long-to-int p1, p0

    return p1
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 4393
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 4395
    invoke-direct {p0}, Lcom/ibm/icu/util/Calendar;->initInternal()V

    const/4 p1, 0x1

    .line 4397
    iput-boolean p1, p0, Lcom/ibm/icu/util/Calendar;->isTimeSet:Z

    const/4 v0, 0x0

    .line 4398
    iput-boolean v0, p0, Lcom/ibm/icu/util/Calendar;->areAllFieldsSet:Z

    iput-boolean v0, p0, Lcom/ibm/icu/util/Calendar;->areFieldsSet:Z

    .line 4399
    iput-boolean p1, p0, Lcom/ibm/icu/util/Calendar;->areFieldsVirtuallySet:Z

    const/4 p1, 0x2

    .line 4400
    iput p1, p0, Lcom/ibm/icu/util/Calendar;->nextStamp:I

    return-void
.end method

.method private recalculateStamp()V
    .locals 9

    const/4 v0, 0x1

    .line 1527
    iput v0, p0, Lcom/ibm/icu/util/Calendar;->nextStamp:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 1529
    :goto_0
    iget-object v3, p0, Lcom/ibm/icu/util/Calendar;->stamp:[I

    array-length v3, v3

    if-ge v2, v3, :cond_2

    .line 1530
    sget v3, Lcom/ibm/icu/util/Calendar;->STAMP_MAX:I

    const/4 v4, -0x1

    const/4 v5, 0x0

    .line 1533
    :goto_1
    iget-object v6, p0, Lcom/ibm/icu/util/Calendar;->stamp:[I

    array-length v7, v6

    if-ge v5, v7, :cond_1

    .line 1534
    aget v7, v6, v5

    iget v8, p0, Lcom/ibm/icu/util/Calendar;->nextStamp:I

    if-le v7, v8, :cond_0

    aget v7, v6, v5

    if-ge v7, v3, :cond_0

    .line 1535
    aget v3, v6, v5

    move v4, v5

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    if-ltz v4, :cond_2

    .line 1541
    iget v3, p0, Lcom/ibm/icu/util/Calendar;->nextStamp:I

    add-int/2addr v3, v0

    iput v3, p0, Lcom/ibm/icu/util/Calendar;->nextStamp:I

    aput v3, v6, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1546
    :cond_2
    iget v1, p0, Lcom/ibm/icu/util/Calendar;->nextStamp:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/ibm/icu/util/Calendar;->nextStamp:I

    return-void
.end method

.method static registerFactory(Lcom/ibm/icu/util/Calendar$CalendarFactory;)Ljava/lang/Object;
    .locals 1

    if-eqz p0, :cond_0

    .line 1862
    invoke-static {}, Lcom/ibm/icu/util/Calendar;->getShim()Lcom/ibm/icu/util/Calendar$CalendarShim;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/ibm/icu/util/Calendar$CalendarShim;->registerFactory(Lcom/ibm/icu/util/Calendar$CalendarFactory;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 1860
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "factory must not be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private setWeekData(Lcom/ibm/icu/util/ULocale;)V
    .locals 11

    .line 4289
    sget-object v0, Lcom/ibm/icu/util/Calendar;->cachedLocaleData:Lcom/ibm/icu/impl/ICUCache;

    invoke-interface {v0, p1}, Lcom/ibm/icu/impl/ICUCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/util/Calendar$WeekData;

    if-nez v0, :cond_4

    .line 4301
    new-instance v0, Lcom/ibm/icu/impl/CalendarData;

    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lcom/ibm/icu/impl/CalendarData;-><init>(Lcom/ibm/icu/util/ULocale;Ljava/lang/String;)V

    .line 4302
    invoke-virtual {v0}, Lcom/ibm/icu/impl/CalendarData;->getULocale()Lcom/ibm/icu/util/ULocale;

    move-result-object v1

    invoke-static {v1}, Lcom/ibm/icu/util/ULocale;->minimizeSubtags(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/ULocale;

    move-result-object v1

    .line 4303
    invoke-virtual {v1}, Lcom/ibm/icu/util/ULocale;->getCountry()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_0

    goto/16 :goto_0

    .line 4306
    :cond_0
    invoke-static {v1}, Lcom/ibm/icu/util/ULocale;->addLikelySubtags(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/ULocale;

    move-result-object v2

    .line 4307
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 4308
    invoke-virtual {v1}, Lcom/ibm/icu/util/ULocale;->getLanguage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4309
    invoke-virtual {v1}, Lcom/ibm/icu/util/ULocale;->getScript()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const-string v5, "_"

    if-lez v4, :cond_1

    .line 4310
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/ibm/icu/util/ULocale;->getScript()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4312
    :cond_1
    invoke-virtual {v2}, Lcom/ibm/icu/util/ULocale;->getCountry()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_2

    .line 4313
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/ibm/icu/util/ULocale;->getCountry()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4315
    :cond_2
    invoke-virtual {v1}, Lcom/ibm/icu/util/ULocale;->getVariant()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_3

    .line 4316
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/ibm/icu/util/ULocale;->getVariant()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4318
    :cond_3
    new-instance v1, Lcom/ibm/icu/util/ULocale;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/ibm/icu/util/ULocale;-><init>(Ljava/lang/String;)V

    .line 4321
    :goto_0
    sget-object v2, Lcom/ibm/icu/impl/ICUResourceBundle;->ICU_DATA_CLASS_LOADER:Ljava/lang/ClassLoader;

    const-string v3, "com/ibm/icu/impl/data/icudt48b"

    const-string/jumbo v4, "supplementalData"

    invoke-static {v3, v4, v2}, Lcom/ibm/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v2

    const-string/jumbo v3, "weekData"

    .line 4325
    invoke-virtual {v2, v3}, Lcom/ibm/icu/util/UResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v2

    .line 4328
    :try_start_0
    invoke-virtual {v1}, Lcom/ibm/icu/util/ULocale;->getCountry()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/ibm/icu/util/UResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v1
    :try_end_0
    .catch Ljava/util/MissingResourceException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const-string v1, "001"

    .line 4331
    invoke-virtual {v2, v1}, Lcom/ibm/icu/util/UResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v1

    .line 4334
    :goto_1
    invoke-virtual {v1}, Lcom/ibm/icu/util/UResourceBundle;->getIntVector()[I

    move-result-object v1

    .line 4335
    new-instance v10, Lcom/ibm/icu/util/Calendar$WeekData;

    const/4 v2, 0x0

    aget v3, v1, v2

    const/4 v2, 0x1

    aget v4, v1, v2

    const/4 v2, 0x2

    aget v5, v1, v2

    const/4 v2, 0x3

    aget v6, v1, v2

    const/4 v2, 0x4

    aget v7, v1, v2

    const/4 v2, 0x5

    aget v8, v1, v2

    invoke-virtual {v0}, Lcom/ibm/icu/impl/CalendarData;->getULocale()Lcom/ibm/icu/util/ULocale;

    move-result-object v9

    move-object v2, v10

    invoke-direct/range {v2 .. v9}, Lcom/ibm/icu/util/Calendar$WeekData;-><init>(IIIIIILcom/ibm/icu/util/ULocale;)V

    .line 4338
    sget-object v0, Lcom/ibm/icu/util/Calendar;->cachedLocaleData:Lcom/ibm/icu/impl/ICUCache;

    invoke-interface {v0, p1, v10}, Lcom/ibm/icu/impl/ICUCache;->put(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v0, v10

    .line 4341
    :cond_4
    iget p1, v0, Lcom/ibm/icu/util/Calendar$WeekData;->firstDayOfWeek:I

    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->setFirstDayOfWeek(I)V

    .line 4342
    iget p1, v0, Lcom/ibm/icu/util/Calendar$WeekData;->minimalDaysInFirstWeek:I

    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->setMinimalDaysInFirstWeek(I)V

    .line 4343
    iget p1, v0, Lcom/ibm/icu/util/Calendar$WeekData;->weekendOnset:I

    iput p1, p0, Lcom/ibm/icu/util/Calendar;->weekendOnset:I

    .line 4344
    iget p1, v0, Lcom/ibm/icu/util/Calendar$WeekData;->weekendOnsetMillis:I

    iput p1, p0, Lcom/ibm/icu/util/Calendar;->weekendOnsetMillis:I

    .line 4345
    iget p1, v0, Lcom/ibm/icu/util/Calendar$WeekData;->weekendCease:I

    iput p1, p0, Lcom/ibm/icu/util/Calendar;->weekendCease:I

    .line 4346
    iget p1, v0, Lcom/ibm/icu/util/Calendar$WeekData;->weekendCeaseMillis:I

    iput p1, p0, Lcom/ibm/icu/util/Calendar;->weekendCeaseMillis:I

    .line 4349
    iget-object p1, v0, Lcom/ibm/icu/util/Calendar$WeekData;->actualLocale:Lcom/ibm/icu/util/ULocale;

    .line 4350
    invoke-virtual {p0, p1, p1}, Lcom/ibm/icu/util/Calendar;->setLocale(Lcom/ibm/icu/util/ULocale;Lcom/ibm/icu/util/ULocale;)V

    return-void
.end method

.method static unregister(Ljava/lang/Object;)Z
    .locals 1

    if-eqz p0, :cond_1

    .line 1875
    sget-object v0, Lcom/ibm/icu/util/Calendar;->shim:Lcom/ibm/icu/util/Calendar$CalendarShim;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 1879
    :cond_0
    invoke-virtual {v0, p0}, Lcom/ibm/icu/util/Calendar$CalendarShim;->unregister(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 1872
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "registryKey must not be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private updateTime()V
    .locals 2

    .line 4359
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->computeTime()V

    .line 4363
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->isLenient()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/ibm/icu/util/Calendar;->areAllFieldsSet:Z

    if-nez v0, :cond_1

    :cond_0
    iput-boolean v1, p0, Lcom/ibm/icu/util/Calendar;->areFieldsSet:Z

    :cond_1
    const/4 v0, 0x1

    .line 4364
    iput-boolean v0, p0, Lcom/ibm/icu/util/Calendar;->isTimeSet:Z

    .line 4365
    iput-boolean v1, p0, Lcom/ibm/icu/util/Calendar;->areFieldsVirtuallySet:Z

    return-void
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 4376
    iget-boolean v0, p0, Lcom/ibm/icu/util/Calendar;->isTimeSet:Z

    if-nez v0, :cond_0

    .line 4378
    :try_start_0
    invoke-direct {p0}, Lcom/ibm/icu/util/Calendar;->updateTime()V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 4384
    :catch_0
    :cond_0
    invoke-virtual {p1}, Ljava/io/ObjectOutputStream;->defaultWriteObject()V

    return-void
.end method


# virtual methods
.method public add(II)V
    .locals 7

    if-nez p2, :cond_0

    return-void

    :cond_0
    int-to-long v0, p2

    const/4 v2, 0x1

    const/4 v3, 0x0

    packed-switch p1, :pswitch_data_0

    .line 3073
    :pswitch_0
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Calendar.add("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->fieldName(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ") not supported"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :pswitch_1
    const-wide/16 p1, 0x3e8

    goto :goto_0

    :pswitch_2
    const-wide/32 p1, 0xea60

    goto :goto_0

    :pswitch_3
    const-wide/32 p1, 0x36ee80

    :goto_0
    mul-long v0, v0, p1

    :pswitch_4
    const/4 v2, 0x0

    goto :goto_2

    :pswitch_5
    const-wide/32 p1, 0x2932e00

    goto :goto_1

    :pswitch_6
    const-wide/32 p1, 0x5265c00

    goto :goto_1

    :pswitch_7
    const-wide/32 p1, 0x240c8400

    :goto_1
    mul-long v0, v0, p1

    :goto_2
    const/16 p1, 0xb

    const/16 p2, 0x10

    if-eqz v2, :cond_1

    .line 3084
    invoke-virtual {p0, p2}, Lcom/ibm/icu/util/Calendar;->get(I)I

    move-result v3

    .line 3085
    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v4

    goto :goto_3

    :cond_1
    const/4 v4, 0x0

    .line 3088
    :goto_3
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v5

    add-long/2addr v5, v0

    invoke-virtual {p0, v5, v6}, Lcom/ibm/icu/util/Calendar;->setTimeInMillis(J)V

    if-eqz v2, :cond_2

    .line 3091
    invoke-virtual {p0, p2}, Lcom/ibm/icu/util/Calendar;->get(I)I

    move-result p2

    sub-int/2addr v3, p2

    if-eqz v3, :cond_2

    .line 3100
    iget-wide v0, p0, Lcom/ibm/icu/util/Calendar;->time:J

    int-to-long v2, v3

    add-long/2addr v2, v0

    .line 3101
    invoke-virtual {p0, v2, v3}, Lcom/ibm/icu/util/Calendar;->setTimeInMillis(J)V

    .line 3102
    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->get(I)I

    move-result p1

    if-eq p1, v4, :cond_2

    .line 3103
    invoke-virtual {p0, v0, v1}, Lcom/ibm/icu/util/Calendar;->setTimeInMillis(J)V

    :cond_2
    return-void

    .line 3029
    :pswitch_8
    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->get(I)I

    move-result v0

    add-int/2addr v0, p2

    invoke-virtual {p0, p1, v0}, Lcom/ibm/icu/util/Calendar;->set(II)V

    const/4 p1, 0x5

    .line 3030
    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->pinField(I)V

    return-void

    .line 3021
    :pswitch_9
    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->get(I)I

    move-result v0

    add-int/2addr v0, p2

    invoke-virtual {p0, p1, v0}, Lcom/ibm/icu/util/Calendar;->set(II)V

    .line 3022
    invoke-virtual {p0, v3}, Lcom/ibm/icu/util/Calendar;->pinField(I)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
        :pswitch_8
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_7
        :pswitch_5
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_4
        :pswitch_0
        :pswitch_0
        :pswitch_8
        :pswitch_6
        :pswitch_8
        :pswitch_6
        :pswitch_4
    .end packed-switch
.end method

.method public after(Ljava/lang/Object;)Z
    .locals 4

    .line 2309
    invoke-direct {p0, p1}, Lcom/ibm/icu/util/Calendar;->compare(Ljava/lang/Object;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-lez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public before(Ljava/lang/Object;)Z
    .locals 4

    .line 2297
    invoke-direct {p0, p1}, Lcom/ibm/icu/util/Calendar;->compare(Ljava/lang/Object;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-gez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final clear()V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 2167
    :goto_0
    iget-object v2, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    array-length v3, v2

    if-ge v1, v3, :cond_0

    .line 2168
    iget-object v3, p0, Lcom/ibm/icu/util/Calendar;->stamp:[I

    aput v0, v3, v1

    aput v0, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2170
    :cond_0
    iput-boolean v0, p0, Lcom/ibm/icu/util/Calendar;->areFieldsVirtuallySet:Z

    iput-boolean v0, p0, Lcom/ibm/icu/util/Calendar;->areAllFieldsSet:Z

    iput-boolean v0, p0, Lcom/ibm/icu/util/Calendar;->areFieldsSet:Z

    iput-boolean v0, p0, Lcom/ibm/icu/util/Calendar;->isTimeSet:Z

    return-void
.end method

.method public final clear(I)V
    .locals 2

    .line 2180
    iget-boolean v0, p0, Lcom/ibm/icu/util/Calendar;->areFieldsVirtuallySet:Z

    if-eqz v0, :cond_0

    .line 2181
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->computeFields()V

    .line 2183
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    const/4 v1, 0x0

    aput v1, v0, p1

    .line 2184
    iget-object v0, p0, Lcom/ibm/icu/util/Calendar;->stamp:[I

    aput v1, v0, p1

    .line 2185
    iput-boolean v1, p0, Lcom/ibm/icu/util/Calendar;->areFieldsVirtuallySet:Z

    iput-boolean v1, p0, Lcom/ibm/icu/util/Calendar;->areAllFieldsSet:Z

    iput-boolean v1, p0, Lcom/ibm/icu/util/Calendar;->areFieldsSet:Z

    iput-boolean v1, p0, Lcom/ibm/icu/util/Calendar;->isTimeSet:Z

    return-void
.end method

.method public clone()Ljava/lang/Object;
    .locals 5

    .line 4204
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/util/Calendar;

    .line 4206
    iget-object v1, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    array-length v1, v1

    new-array v1, v1, [I

    iput-object v1, v0, Lcom/ibm/icu/util/Calendar;->fields:[I

    .line 4207
    iget-object v2, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    array-length v2, v2

    new-array v2, v2, [I

    iput-object v2, v0, Lcom/ibm/icu/util/Calendar;->stamp:[I

    .line 4208
    iget-object v2, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    iget-object v3, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    array-length v3, v3

    const/4 v4, 0x0

    invoke-static {v2, v4, v1, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 4209
    iget-object v1, p0, Lcom/ibm/icu/util/Calendar;->stamp:[I

    iget-object v2, v0, Lcom/ibm/icu/util/Calendar;->stamp:[I

    iget-object v3, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    array-length v3, v3

    invoke-static {v1, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 4211
    iget-object v1, p0, Lcom/ibm/icu/util/Calendar;->zone:Lcom/ibm/icu/util/TimeZone;

    invoke-virtual {v1}, Lcom/ibm/icu/util/TimeZone;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ibm/icu/util/TimeZone;

    iput-object v1, v0, Lcom/ibm/icu/util/Calendar;->zone:Lcom/ibm/icu/util/TimeZone;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 4216
    :catch_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public compareTo(Lcom/ibm/icu/util/Calendar;)I
    .locals 4

    .line 3145
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    invoke-virtual {p1}, Lcom/ibm/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-gez p1, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    :cond_0
    cmp-long p1, v0, v2

    if-lez p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 620
    check-cast p1, Lcom/ibm/icu/util/Calendar;

    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->compareTo(Lcom/ibm/icu/util/Calendar;)I

    move-result p1

    return p1
.end method

.method protected complete()V
    .locals 1

    .line 2204
    iget-boolean v0, p0, Lcom/ibm/icu/util/Calendar;->isTimeSet:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/ibm/icu/util/Calendar;->updateTime()V

    .line 2205
    :cond_0
    iget-boolean v0, p0, Lcom/ibm/icu/util/Calendar;->areFieldsSet:Z

    if-nez v0, :cond_1

    .line 2206
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->computeFields()V

    const/4 v0, 0x1

    .line 2207
    iput-boolean v0, p0, Lcom/ibm/icu/util/Calendar;->areFieldsSet:Z

    .line 2208
    iput-boolean v0, p0, Lcom/ibm/icu/util/Calendar;->areAllFieldsSet:Z

    :cond_1
    return-void
.end method

.method protected computeFields()V
    .locals 12

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 4419
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getTimeZone()Lcom/ibm/icu/util/TimeZone;

    move-result-object v1

    iget-wide v2, p0, Lcom/ibm/icu/util/Calendar;->time:J

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4, v0}, Lcom/ibm/icu/util/TimeZone;->getOffset(JZ[I)V

    .line 4420
    iget-wide v1, p0, Lcom/ibm/icu/util/Calendar;->time:J

    aget v3, v0, v4

    int-to-long v5, v3

    add-long/2addr v1, v5

    const/4 v3, 0x1

    aget v5, v0, v3

    int-to-long v5, v5

    add-long/2addr v1, v5

    .line 4423
    iget v5, p0, Lcom/ibm/icu/util/Calendar;->internalSetMask:I

    const/4 v6, 0x0

    .line 4424
    :goto_0
    iget-object v7, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    array-length v7, v7

    if-ge v6, v7, :cond_1

    and-int/lit8 v7, v5, 0x1

    if-nez v7, :cond_0

    .line 4426
    iget-object v7, p0, Lcom/ibm/icu/util/Calendar;->stamp:[I

    aput v3, v7, v6

    goto :goto_1

    .line 4428
    :cond_0
    iget-object v7, p0, Lcom/ibm/icu/util/Calendar;->stamp:[I

    aput v4, v7, v6

    :goto_1
    shr-int/lit8 v5, v5, 0x1

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_1
    const-wide/32 v5, 0x5265c00

    .line 4442
    invoke-static {v1, v2, v5, v6}, Lcom/ibm/icu/util/Calendar;->floorDivide(JJ)J

    move-result-wide v7

    .line 4444
    iget-object v9, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    long-to-int v10, v7

    const v11, 0x253d8c    # 3.419992E-39f

    add-int/2addr v10, v11

    const/16 v11, 0x14

    aput v10, v9, v11

    .line 4446
    aget v9, v9, v11

    invoke-direct {p0, v9}, Lcom/ibm/icu/util/Calendar;->computeGregorianAndDOWFields(I)V

    .line 4452
    iget-object v9, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    aget v9, v9, v11

    invoke-virtual {p0, v9}, Lcom/ibm/icu/util/Calendar;->handleComputeFields(I)V

    .line 4456
    invoke-direct {p0}, Lcom/ibm/icu/util/Calendar;->computeWeekFields()V

    mul-long v7, v7, v5

    sub-long/2addr v1, v7

    long-to-int v2, v1

    .line 4462
    iget-object v1, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    const/16 v5, 0x15

    aput v2, v1, v5

    const/16 v5, 0xe

    .line 4463
    rem-int/lit16 v6, v2, 0x3e8

    aput v6, v1, v5

    .line 4464
    div-int/lit16 v2, v2, 0x3e8

    const/16 v5, 0xd

    .line 4465
    rem-int/lit8 v6, v2, 0x3c

    aput v6, v1, v5

    .line 4466
    div-int/lit8 v2, v2, 0x3c

    .line 4467
    rem-int/lit8 v5, v2, 0x3c

    const/16 v6, 0xc

    aput v5, v1, v6

    .line 4468
    div-int/lit8 v2, v2, 0x3c

    const/16 v5, 0xb

    .line 4469
    aput v2, v1, v5

    const/16 v5, 0x9

    .line 4470
    div-int/lit8 v7, v2, 0xc

    aput v7, v1, v5

    const/16 v5, 0xa

    .line 4471
    rem-int/2addr v2, v6

    aput v2, v1, v5

    const/16 v2, 0xf

    .line 4472
    aget v4, v0, v4

    aput v4, v1, v2

    const/16 v2, 0x10

    .line 4473
    aget v0, v0, v3

    aput v0, v1, v2

    return-void
.end method

.method protected final computeGregorianFields(I)V
    .locals 8

    const v0, 0x1a4452

    sub-int/2addr p1, v0

    int-to-long v0, p1

    const/4 p1, 0x1

    new-array v2, p1, [I

    const v3, 0x23ab1

    .line 4518
    invoke-static {v0, v1, v3, v2}, Lcom/ibm/icu/util/Calendar;->floorDivide(JI[I)I

    move-result v0

    const/4 v1, 0x0

    .line 4519
    aget v3, v2, v1

    const v4, 0x8eac

    invoke-static {v3, v4, v2}, Lcom/ibm/icu/util/Calendar;->floorDivide(II[I)I

    move-result v3

    .line 4520
    aget v4, v2, v1

    const/16 v5, 0x5b5

    invoke-static {v4, v5, v2}, Lcom/ibm/icu/util/Calendar;->floorDivide(II[I)I

    move-result v4

    .line 4521
    aget v5, v2, v1

    const/16 v6, 0x16d

    invoke-static {v5, v6, v2}, Lcom/ibm/icu/util/Calendar;->floorDivide(II[I)I

    move-result v5

    mul-int/lit16 v0, v0, 0x190

    mul-int/lit8 v7, v3, 0x64

    add-int/2addr v0, v7

    const/4 v7, 0x4

    mul-int/lit8 v4, v4, 0x4

    add-int/2addr v0, v4

    add-int/2addr v0, v5

    .line 4523
    aget v2, v2, v1

    if-eq v3, v7, :cond_1

    if-ne v5, v7, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    move v6, v2

    :cond_1
    :goto_0
    and-int/lit8 v2, v0, 0x3

    if-nez v2, :cond_3

    .line 4530
    rem-int/lit8 v2, v0, 0x64

    if-nez v2, :cond_2

    rem-int/lit16 v2, v0, 0x190

    if-nez v2, :cond_3

    :cond_2
    const/4 v2, 0x1

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    :goto_1
    if-eqz v2, :cond_4

    const/16 v3, 0x3c

    goto :goto_2

    :cond_4
    const/16 v3, 0x3b

    :goto_2
    const/4 v4, 0x2

    if-lt v6, v3, :cond_6

    if-eqz v2, :cond_5

    const/4 v1, 0x1

    goto :goto_3

    :cond_5
    const/4 v1, 0x2

    :cond_6
    :goto_3
    add-int/2addr v1, v6

    mul-int/lit8 v1, v1, 0xc

    add-int/lit8 v1, v1, 0x6

    .line 4536
    div-int/lit16 v1, v1, 0x16f

    .line 4537
    sget-object v3, Lcom/ibm/icu/util/Calendar;->GREGORIAN_MONTH_COUNT:[[I

    aget-object v3, v3, v1

    if-eqz v2, :cond_7

    const/4 v4, 0x3

    :cond_7
    aget v2, v3, v4

    sub-int v2, v6, v2

    add-int/2addr v2, p1

    .line 4540
    iput v0, p0, Lcom/ibm/icu/util/Calendar;->gregorianYear:I

    .line 4541
    iput v1, p0, Lcom/ibm/icu/util/Calendar;->gregorianMonth:I

    .line 4542
    iput v2, p0, Lcom/ibm/icu/util/Calendar;->gregorianDayOfMonth:I

    add-int/2addr v6, p1

    .line 4543
    iput v6, p0, Lcom/ibm/icu/util/Calendar;->gregorianDayOfYear:I

    return-void
.end method

.method protected computeGregorianMonthStart(II)I
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ltz p2, :cond_0

    const/16 v2, 0xb

    if-le p2, v2, :cond_1

    :cond_0
    new-array v2, v1, [I

    const/16 v3, 0xc

    .line 5217
    invoke-static {p2, v3, v2}, Lcom/ibm/icu/util/Calendar;->floorDivide(II[I)I

    move-result p2

    add-int/2addr p1, p2

    .line 5218
    aget p2, v2, v0

    .line 5221
    :cond_1
    rem-int/lit8 v2, p1, 0x4

    if-nez v2, :cond_3

    rem-int/lit8 v2, p1, 0x64

    if-nez v2, :cond_2

    rem-int/lit16 v2, p1, 0x190

    if-nez v2, :cond_3

    :cond_2
    const/4 v0, 0x1

    :cond_3
    sub-int/2addr p1, v1

    mul-int/lit16 v2, p1, 0x16d

    const/4 v3, 0x4

    .line 5226
    invoke-static {p1, v3}, Lcom/ibm/icu/util/Calendar;->floorDivide(II)I

    move-result v3

    add-int/2addr v2, v3

    const/16 v3, 0x64

    invoke-static {p1, v3}, Lcom/ibm/icu/util/Calendar;->floorDivide(II)I

    move-result v3

    sub-int/2addr v2, v3

    const/16 v3, 0x190

    invoke-static {p1, v3}, Lcom/ibm/icu/util/Calendar;->floorDivide(II)I

    move-result p1

    add-int/2addr v2, p1

    const p1, 0x1a4452

    add-int/2addr v2, p1

    sub-int/2addr v2, v1

    if-eqz p2, :cond_5

    .line 5232
    sget-object p1, Lcom/ibm/icu/util/Calendar;->GREGORIAN_MONTH_COUNT:[[I

    aget-object p1, p1, p2

    if-eqz v0, :cond_4

    const/4 p2, 0x3

    goto :goto_0

    :cond_4
    const/4 p2, 0x2

    :goto_0
    aget p1, p1, p2

    add-int/2addr v2, p1

    :cond_5
    return v2
.end method

.method protected computeJulianDay()I
    .locals 4

    .line 4952
    iget-object v0, p0, Lcom/ibm/icu/util/Calendar;->stamp:[I

    const/16 v1, 0x14

    aget v0, v0, v1

    const/4 v2, 0x2

    if-lt v0, v2, :cond_0

    const/16 v0, 0x8

    const/4 v2, 0x0

    .line 4953
    invoke-virtual {p0, v2, v0, v2}, Lcom/ibm/icu/util/Calendar;->newestStamp(III)I

    move-result v0

    const/16 v2, 0x11

    const/16 v3, 0x13

    .line 4954
    invoke-virtual {p0, v2, v3, v0}, Lcom/ibm/icu/util/Calendar;->newestStamp(III)I

    move-result v0

    .line 4955
    iget-object v2, p0, Lcom/ibm/icu/util/Calendar;->stamp:[I

    aget v2, v2, v1

    if-gt v0, v2, :cond_0

    .line 4956
    invoke-virtual {p0, v1}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v0

    return v0

    .line 4960
    :cond_0
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getFieldResolutionTable()[[[I

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ibm/icu/util/Calendar;->resolveFields([[[I)I

    move-result v0

    if-gez v0, :cond_1

    const/4 v0, 0x5

    .line 4965
    :cond_1
    invoke-virtual {p0, v0}, Lcom/ibm/icu/util/Calendar;->handleComputeJulianDay(I)I

    move-result v0

    return v0
.end method

.method protected computeMillisInDay()I
    .locals 7

    .line 4889
    iget-object v0, p0, Lcom/ibm/icu/util/Calendar;->stamp:[I

    const/16 v1, 0xb

    aget v2, v0, v1

    const/16 v3, 0xa

    .line 4890
    aget v4, v0, v3

    const/16 v5, 0x9

    aget v0, v0, v5

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    if-le v0, v2, :cond_0

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    const/16 v4, 0xc

    const/4 v6, 0x0

    if-eqz v0, :cond_2

    if-ne v0, v2, :cond_1

    .line 4898
    invoke-virtual {p0, v1}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v0

    add-int/2addr v6, v0

    goto :goto_1

    .line 4902
    :cond_1
    invoke-virtual {p0, v3}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v0

    add-int/2addr v0, v6

    .line 4903
    invoke-virtual {p0, v5}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0xc

    add-int v6, v0, v1

    :cond_2
    :goto_1
    mul-int/lit8 v6, v6, 0x3c

    .line 4910
    invoke-virtual {p0, v4}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v0

    add-int/2addr v6, v0

    mul-int/lit8 v6, v6, 0x3c

    const/16 v0, 0xd

    .line 4912
    invoke-virtual {p0, v0}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v0

    add-int/2addr v6, v0

    mul-int/lit16 v6, v6, 0x3e8

    const/16 v0, 0xe

    .line 4914
    invoke-virtual {p0, v0}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v0

    add-int/2addr v6, v0

    return v6
.end method

.method protected computeTime()V
    .locals 8

    .line 4828
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->isLenient()Z

    move-result v0

    if-nez v0, :cond_0

    .line 4829
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->validateFields()V

    .line 4833
    :cond_0
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->computeJulianDay()I

    move-result v0

    .line 4835
    invoke-static {v0}, Lcom/ibm/icu/util/Calendar;->julianDayToMillis(I)J

    move-result-wide v0

    .line 4844
    iget-object v2, p0, Lcom/ibm/icu/util/Calendar;->stamp:[I

    const/16 v3, 0x15

    aget v2, v2, v3

    const/4 v4, 0x2

    if-lt v2, v4, :cond_1

    const/16 v2, 0x9

    const/16 v5, 0xe

    const/4 v6, 0x0

    invoke-virtual {p0, v2, v5, v6}, Lcom/ibm/icu/util/Calendar;->newestStamp(III)I

    move-result v2

    iget-object v5, p0, Lcom/ibm/icu/util/Calendar;->stamp:[I

    aget v5, v5, v3

    if-gt v2, v5, :cond_1

    .line 4846
    invoke-virtual {p0, v3}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v2

    goto :goto_0

    .line 4848
    :cond_1
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->computeMillisInDay()I

    move-result v2

    .line 4864
    :goto_0
    iget-object v3, p0, Lcom/ibm/icu/util/Calendar;->stamp:[I

    const/16 v5, 0xf

    aget v6, v3, v5

    const/16 v7, 0x10

    if-ge v6, v4, :cond_3

    aget v3, v3, v7

    if-lt v3, v4, :cond_2

    goto :goto_1

    .line 4868
    :cond_2
    invoke-virtual {p0, v0, v1, v2}, Lcom/ibm/icu/util/Calendar;->computeZoneOffset(JI)I

    move-result v3

    goto :goto_2

    .line 4866
    :cond_3
    :goto_1
    invoke-virtual {p0, v5}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v3

    invoke-virtual {p0, v7}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v4

    add-int/2addr v3, v4

    :goto_2
    sub-int/2addr v2, v3

    int-to-long v2, v2

    add-long/2addr v0, v2

    .line 4871
    iput-wide v0, p0, Lcom/ibm/icu/util/Calendar;->time:J

    return-void
.end method

.method protected computeZoneOffset(JI)I
    .locals 4

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 4929
    iget-object v1, p0, Lcom/ibm/icu/util/Calendar;->zone:Lcom/ibm/icu/util/TimeZone;

    int-to-long v2, p3

    add-long/2addr p1, v2

    const/4 p3, 0x1

    invoke-virtual {v1, p1, p2, p3, v0}, Lcom/ibm/icu/util/TimeZone;->getOffset(JZ[I)V

    const/4 p1, 0x0

    .line 4930
    aget p1, v0, p1

    aget p2, v0, p3

    add-int/2addr p1, p2

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 2226
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const/4 v3, 0x0

    if-eq v1, v2, :cond_1

    return v3

    .line 2230
    :cond_1
    check-cast p1, Lcom/ibm/icu/util/Calendar;

    .line 2232
    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->isEquivalentTo(Lcom/ibm/icu/util/Calendar;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    invoke-virtual {p1}, Lcom/ibm/icu/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    cmp-long p1, v1, v4

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public fieldDifference(Ljava/util/Date;I)I
    .locals 10

    .line 3673
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    .line 3674
    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    const/4 p1, 0x1

    const/4 v4, 0x0

    cmp-long v5, v0, v2

    if-gez v5, :cond_5

    const/4 v5, 0x1

    .line 3685
    :goto_0
    invoke-virtual {p0, v0, v1}, Lcom/ibm/icu/util/Calendar;->setTimeInMillis(J)V

    .line 3686
    invoke-virtual {p0, p2, v5}, Lcom/ibm/icu/util/Calendar;->add(II)V

    .line 3687
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v6

    cmp-long v8, v6, v2

    if-nez v8, :cond_0

    return v5

    :cond_0
    cmp-long v8, v6, v2

    if-lez v8, :cond_3

    :goto_1
    sub-int v6, v5, v4

    if-le v6, p1, :cond_b

    add-int v6, v4, v5

    .line 3702
    div-int/lit8 v6, v6, 0x2

    .line 3703
    invoke-virtual {p0, v0, v1}, Lcom/ibm/icu/util/Calendar;->setTimeInMillis(J)V

    .line 3704
    invoke-virtual {p0, p2, v6}, Lcom/ibm/icu/util/Calendar;->add(II)V

    .line 3705
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v7

    cmp-long v9, v7, v2

    if-nez v9, :cond_1

    return v6

    :cond_1
    cmp-long v9, v7, v2

    if-lez v9, :cond_2

    move v5, v6

    goto :goto_1

    :cond_2
    move v4, v6

    goto :goto_1

    :cond_3
    shl-int/lit8 v5, v5, 0x1

    if-ltz v5, :cond_4

    goto :goto_0

    .line 3696
    :cond_4
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_5
    cmp-long v5, v0, v2

    if-lez v5, :cond_b

    const/4 v5, -0x1

    .line 3726
    :goto_2
    invoke-virtual {p0, v0, v1}, Lcom/ibm/icu/util/Calendar;->setTimeInMillis(J)V

    .line 3727
    invoke-virtual {p0, p2, v5}, Lcom/ibm/icu/util/Calendar;->add(II)V

    .line 3728
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v6

    cmp-long v8, v6, v2

    if-nez v8, :cond_6

    return v5

    :cond_6
    cmp-long v8, v6, v2

    if-gez v8, :cond_9

    :goto_3
    sub-int v6, v4, v5

    if-le v6, p1, :cond_b

    add-int v6, v4, v5

    .line 3743
    div-int/lit8 v6, v6, 0x2

    .line 3744
    invoke-virtual {p0, v0, v1}, Lcom/ibm/icu/util/Calendar;->setTimeInMillis(J)V

    .line 3745
    invoke-virtual {p0, p2, v6}, Lcom/ibm/icu/util/Calendar;->add(II)V

    .line 3746
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v7

    cmp-long v9, v7, v2

    if-nez v9, :cond_7

    return v6

    :cond_7
    cmp-long v9, v7, v2

    if-gez v9, :cond_8

    move v5, v6

    goto :goto_3

    :cond_8
    move v4, v6

    goto :goto_3

    :cond_9
    shl-int/lit8 v5, v5, 0x1

    if-eqz v5, :cond_a

    goto :goto_2

    .line 3737
    :cond_a
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    .line 3757
    :cond_b
    invoke-virtual {p0, v0, v1}, Lcom/ibm/icu/util/Calendar;->setTimeInMillis(J)V

    .line 3758
    invoke-virtual {p0, p2, v4}, Lcom/ibm/icu/util/Calendar;->add(II)V

    return v4
.end method

.method protected fieldName(I)Ljava/lang/String;
    .locals 2

    .line 5516
    :try_start_0
    sget-object v0, Lcom/ibm/icu/util/Calendar;->FIELD_NAME:[Ljava/lang/String;

    aget-object p1, v0, p1
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 5518
    :catch_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Field "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final get(I)I
    .locals 1

    .line 2049
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->complete()V

    .line 2050
    iget-object v0, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    aget p1, v0, p1

    return p1
.end method

.method public getActualMaximum(I)I
    .locals 4

    if-eqz p1, :cond_2

    const/16 v0, 0x12

    if-eq p1, v0, :cond_2

    const/4 v0, 0x5

    const/16 v1, 0x13

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x6

    if-eq p1, v0, :cond_0

    const/4 v0, 0x7

    if-eq p1, v0, :cond_2

    const/16 v0, 0x14

    if-eq p1, v0, :cond_2

    const/16 v0, 0x15

    if-eq p1, v0, :cond_2

    packed-switch p1, :pswitch_data_0

    .line 2376
    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->getLeastMaximum(I)I

    move-result v0

    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->getMaximum(I)I

    move-result v1

    invoke-direct {p0, p1, v0, v1}, Lcom/ibm/icu/util/Calendar;->getActualHelper(III)I

    move-result p1

    goto :goto_0

    .line 2350
    :cond_0
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/util/Calendar;

    .line 2351
    invoke-virtual {v0, v3}, Lcom/ibm/icu/util/Calendar;->setLenient(Z)V

    .line 2352
    invoke-virtual {v0, p1, v2}, Lcom/ibm/icu/util/Calendar;->prepareGetActual(IZ)V

    .line 2353
    invoke-virtual {v0, v1}, Lcom/ibm/icu/util/Calendar;->get(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->handleGetYearLength(I)I

    move-result p1

    goto :goto_0

    .line 2341
    :cond_1
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/util/Calendar;

    .line 2342
    invoke-virtual {v0, v3}, Lcom/ibm/icu/util/Calendar;->setLenient(Z)V

    .line 2343
    invoke-virtual {v0, p1, v2}, Lcom/ibm/icu/util/Calendar;->prepareGetActual(IZ)V

    .line 2344
    invoke-virtual {v0, v1}, Lcom/ibm/icu/util/Calendar;->get(I)I

    move-result p1

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/ibm/icu/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/ibm/icu/util/Calendar;->handleGetMonthLength(II)I

    move-result p1

    goto :goto_0

    .line 2371
    :cond_2
    :pswitch_0
    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->getMaximum(I)I

    move-result p1

    :goto_0
    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x9
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public getActualMinimum(I)I
    .locals 2

    packed-switch p1, :pswitch_data_0

    .line 2426
    :pswitch_0
    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->getGreatestMinimum(I)I

    move-result v0

    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->getMinimum(I)I

    move-result v1

    invoke-direct {p0, p1, v0, v1}, Lcom/ibm/icu/util/Calendar;->getActualHelper(III)I

    move-result p1

    goto :goto_0

    .line 2421
    :pswitch_1
    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->getMinimum(I)I

    move-result p1

    :goto_0
    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method public getDateTimeFormat(IILcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/DateFormat;
    .locals 0

    .line 3170
    invoke-static {p0, p3, p1, p2}, Lcom/ibm/icu/util/Calendar;->formatHelper(Lcom/ibm/icu/util/Calendar;Lcom/ibm/icu/util/ULocale;II)Lcom/ibm/icu/text/DateFormat;

    move-result-object p1

    return-object p1
.end method

.method public getDateTimeFormat(IILjava/util/Locale;)Lcom/ibm/icu/text/DateFormat;
    .locals 0

    .line 3160
    invoke-static {p3}, Lcom/ibm/icu/util/ULocale;->forLocale(Ljava/util/Locale;)Lcom/ibm/icu/util/ULocale;

    move-result-object p3

    invoke-static {p0, p3, p1, p2}, Lcom/ibm/icu/util/Calendar;->formatHelper(Lcom/ibm/icu/util/Calendar;Lcom/ibm/icu/util/ULocale;II)Lcom/ibm/icu/text/DateFormat;

    move-result-object p1

    return-object p1
.end method

.method public getDayOfWeekType(I)I
    .locals 4

    const/4 v0, 0x1

    if-lt p1, v0, :cond_7

    const/4 v1, 0x7

    if-gt p1, v1, :cond_7

    .line 4098
    iget v1, p0, Lcom/ibm/icu/util/Calendar;->weekendOnset:I

    iget v2, p0, Lcom/ibm/icu/util/Calendar;->weekendCease:I

    const/4 v3, 0x0

    if-ge v1, v2, :cond_1

    if-lt p1, v1, :cond_0

    if-le p1, v2, :cond_2

    :cond_0
    return v3

    :cond_1
    if-le p1, v2, :cond_2

    if-ge p1, v1, :cond_2

    return v3

    .line 4107
    :cond_2
    iget v1, p0, Lcom/ibm/icu/util/Calendar;->weekendOnset:I

    if-ne p1, v1, :cond_4

    .line 4108
    iget p1, p0, Lcom/ibm/icu/util/Calendar;->weekendOnsetMillis:I

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v0, 0x2

    :goto_0
    return v0

    .line 4110
    :cond_4
    iget v1, p0, Lcom/ibm/icu/util/Calendar;->weekendCease:I

    if-ne p1, v1, :cond_6

    .line 4111
    iget p1, p0, Lcom/ibm/icu/util/Calendar;->weekendCeaseMillis:I

    if-nez p1, :cond_5

    goto :goto_1

    :cond_5
    const/4 v3, 0x3

    :goto_1
    return v3

    :cond_6
    return v0

    .line 4096
    :cond_7
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid day of week"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected getDefaultDayInMonth(II)I
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method protected getDefaultMonthInYear(I)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public getDisplayName(Lcom/ibm/icu/util/ULocale;)Ljava/lang/String;
    .locals 0

    .line 3122
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getDisplayName(Ljava/util/Locale;)Ljava/lang/String;
    .locals 0

    .line 3114
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getFieldCount()I
    .locals 1

    .line 5338
    iget-object v0, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    array-length v0, v0

    return v0
.end method

.method protected getFieldResolutionTable()[[[I
    .locals 1

    .line 4977
    sget-object v0, Lcom/ibm/icu/util/Calendar;->DATE_PRECEDENCE:[[[I

    return-object v0
.end method

.method public getFirstDayOfWeek()I
    .locals 1

    .line 3841
    iget v0, p0, Lcom/ibm/icu/util/Calendar;->firstDayOfWeek:I

    return v0
.end method

.method public final getGreatestMinimum(I)I
    .locals 1

    const/4 v0, 0x1

    .line 4050
    invoke-virtual {p0, p1, v0}, Lcom/ibm/icu/util/Calendar;->getLimit(II)I

    move-result p1

    return p1
.end method

.method protected final getGregorianDayOfMonth()I
    .locals 1

    .line 5328
    iget v0, p0, Lcom/ibm/icu/util/Calendar;->gregorianDayOfMonth:I

    return v0
.end method

.method protected final getGregorianDayOfYear()I
    .locals 1

    .line 5318
    iget v0, p0, Lcom/ibm/icu/util/Calendar;->gregorianDayOfYear:I

    return v0
.end method

.method protected final getGregorianMonth()I
    .locals 1

    .line 5308
    iget v0, p0, Lcom/ibm/icu/util/Calendar;->gregorianMonth:I

    return v0
.end method

.method protected final getGregorianYear()I
    .locals 1

    .line 5298
    iget v0, p0, Lcom/ibm/icu/util/Calendar;->gregorianYear:I

    return v0
.end method

.method public final getLeastMaximum(I)I
    .locals 1

    const/4 v0, 0x2

    .line 4061
    invoke-virtual {p0, p1, v0}, Lcom/ibm/icu/util/Calendar;->getLimit(II)I

    move-result p1

    return p1
.end method

.method protected getLimit(II)I
    .locals 2

    packed-switch p1, :pswitch_data_0

    .line 3981
    :pswitch_0
    invoke-virtual {p0, p1, p2}, Lcom/ibm/icu/util/Calendar;->handleGetLimit(II)I

    move-result p1

    return p1

    .line 3959
    :pswitch_1
    sget-object v0, Lcom/ibm/icu/util/Calendar;->LIMITS:[[I

    aget-object p1, v0, p1

    aget p1, p1, p2

    return p1

    :pswitch_2
    const/4 p1, 0x1

    if-nez p2, :cond_1

    .line 3965
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getMinimalDaysInFirstWeek()I

    move-result p2

    if-ne p2, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    if-ne p2, p1, :cond_2

    goto :goto_0

    .line 3969
    :cond_2
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getMinimalDaysInFirstWeek()I

    move-result p1

    const/4 v0, 0x5

    .line 3970
    invoke-virtual {p0, v0, p2}, Lcom/ibm/icu/util/Calendar;->handleGetLimit(II)I

    move-result v0

    const/4 v1, 0x2

    if-ne p2, v1, :cond_3

    rsub-int/lit8 p1, p1, 0x7

    add-int/2addr v0, p1

    .line 3972
    div-int/lit8 p1, v0, 0x7

    goto :goto_0

    :cond_3
    add-int/lit8 v0, v0, 0x6

    rsub-int/lit8 p1, p1, 0x7

    add-int/2addr v0, p1

    .line 3974
    div-int/lit8 p1, v0, 0x7

    :goto_0
    return p1

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method public final getLocale(Lcom/ibm/icu/util/ULocale$Type;)Lcom/ibm/icu/util/ULocale;
    .locals 1

    .line 5601
    sget-object v0, Lcom/ibm/icu/util/ULocale;->ACTUAL_LOCALE:Lcom/ibm/icu/util/ULocale$Type;

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/ibm/icu/util/Calendar;->actualLocale:Lcom/ibm/icu/util/ULocale;

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/ibm/icu/util/Calendar;->validLocale:Lcom/ibm/icu/util/ULocale;

    :goto_0
    return-object p1
.end method

.method public final getMaximum(I)I
    .locals 1

    const/4 v0, 0x3

    .line 4039
    invoke-virtual {p0, p1, v0}, Lcom/ibm/icu/util/Calendar;->getLimit(II)I

    move-result p1

    return p1
.end method

.method public getMinimalDaysInFirstWeek()I
    .locals 1

    .line 3880
    iget v0, p0, Lcom/ibm/icu/util/Calendar;->minimalDaysInFirstWeek:I

    return v0
.end method

.method public final getMinimum(I)I
    .locals 1

    const/4 v0, 0x0

    .line 4028
    invoke-virtual {p0, p1, v0}, Lcom/ibm/icu/util/Calendar;->getLimit(II)I

    move-result p1

    return p1
.end method

.method protected final getStamp(I)I
    .locals 1

    .line 4743
    iget-object v0, p0, Lcom/ibm/icu/util/Calendar;->stamp:[I

    aget p1, v0, p1

    return p1
.end method

.method public final getTime()Ljava/util/Date;
    .locals 3

    .line 1994
    new-instance v0, Ljava/util/Date;

    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    return-object v0
.end method

.method public getTimeInMillis()J
    .locals 2

    .line 2016
    iget-boolean v0, p0, Lcom/ibm/icu/util/Calendar;->isTimeSet:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/ibm/icu/util/Calendar;->updateTime()V

    .line 2017
    :cond_0
    iget-wide v0, p0, Lcom/ibm/icu/util/Calendar;->time:J

    return-wide v0
.end method

.method public getTimeZone()Lcom/ibm/icu/util/TimeZone;
    .locals 1

    .line 3789
    iget-object v0, p0, Lcom/ibm/icu/util/Calendar;->zone:Lcom/ibm/icu/util/TimeZone;

    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    const-string/jumbo v0, "unknown"

    return-object v0
.end method

.method public getWeekendTransition(I)I
    .locals 1

    .line 4134
    iget v0, p0, Lcom/ibm/icu/util/Calendar;->weekendOnset:I

    if-ne p1, v0, :cond_0

    .line 4135
    iget p1, p0, Lcom/ibm/icu/util/Calendar;->weekendOnsetMillis:I

    return p1

    .line 4136
    :cond_0
    iget v0, p0, Lcom/ibm/icu/util/Calendar;->weekendCease:I

    if-ne p1, v0, :cond_1

    .line 4137
    iget p1, p0, Lcom/ibm/icu/util/Calendar;->weekendCeaseMillis:I

    return p1

    .line 4139
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Not weekend transition day"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected handleComputeFields(I)V
    .locals 3

    .line 5271
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getGregorianMonth()I

    move-result p1

    const/4 v0, 0x2

    invoke-virtual {p0, v0, p1}, Lcom/ibm/icu/util/Calendar;->internalSet(II)V

    .line 5272
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getGregorianDayOfMonth()I

    move-result p1

    const/4 v0, 0x5

    invoke-virtual {p0, v0, p1}, Lcom/ibm/icu/util/Calendar;->internalSet(II)V

    .line 5273
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getGregorianDayOfYear()I

    move-result p1

    const/4 v0, 0x6

    invoke-virtual {p0, v0, p1}, Lcom/ibm/icu/util/Calendar;->internalSet(II)V

    .line 5274
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getGregorianYear()I

    move-result p1

    const/16 v0, 0x13

    .line 5275
    invoke-virtual {p0, v0, p1}, Lcom/ibm/icu/util/Calendar;->internalSet(II)V

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ge p1, v1, :cond_0

    rsub-int/lit8 p1, p1, 0x1

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    .line 5281
    :goto_0
    invoke-virtual {p0, v0, v2}, Lcom/ibm/icu/util/Calendar;->internalSet(II)V

    .line 5282
    invoke-virtual {p0, v1, p1}, Lcom/ibm/icu/util/Calendar;->internalSet(II)V

    return-void
.end method

.method protected handleComputeJulianDay(I)I
    .locals 10

    const/16 v0, 0x8

    const/4 v1, 0x0

    const/4 v2, 0x5

    const/4 v3, 0x1

    if-eq p1, v2, :cond_1

    const/4 v4, 0x4

    if-eq p1, v4, :cond_1

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v4, 0x1

    :goto_1
    const/4 v5, 0x3

    if-ne p1, v5, :cond_2

    const/16 v5, 0x11

    .line 5095
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->handleGetExtendedYear()I

    move-result v6

    invoke-virtual {p0, v5, v6}, Lcom/ibm/icu/util/Calendar;->internalGet(II)I

    move-result v5

    goto :goto_2

    .line 5097
    :cond_2
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->handleGetExtendedYear()I

    move-result v5

    :goto_2
    const/16 v6, 0x13

    .line 5100
    invoke-virtual {p0, v6, v5}, Lcom/ibm/icu/util/Calendar;->internalSet(II)V

    const/4 v6, 0x2

    if-eqz v4, :cond_3

    .line 5102
    invoke-virtual {p0, v5}, Lcom/ibm/icu/util/Calendar;->getDefaultMonthInYear(I)I

    move-result v7

    invoke-virtual {p0, v6, v7}, Lcom/ibm/icu/util/Calendar;->internalGet(II)I

    move-result v7

    goto :goto_3

    :cond_3
    const/4 v7, 0x0

    .line 5106
    :goto_3
    invoke-virtual {p0, v5, v7, v4}, Lcom/ibm/icu/util/Calendar;->handleComputeMonthStart(IIZ)I

    move-result v4

    if-ne p1, v2, :cond_5

    .line 5109
    invoke-virtual {p0, v2}, Lcom/ibm/icu/util/Calendar;->isSet(I)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 5110
    invoke-virtual {p0, v5, v7}, Lcom/ibm/icu/util/Calendar;->getDefaultDayInMonth(II)I

    move-result p1

    invoke-virtual {p0, v2, p1}, Lcom/ibm/icu/util/Calendar;->internalGet(II)I

    move-result p1

    :goto_4
    add-int/2addr v4, p1

    return v4

    .line 5112
    :cond_4
    invoke-virtual {p0, v5, v7}, Lcom/ibm/icu/util/Calendar;->getDefaultDayInMonth(II)I

    move-result p1

    goto :goto_4

    :cond_5
    const/4 v2, 0x6

    if-ne p1, v2, :cond_6

    .line 5117
    invoke-virtual {p0, v2}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result p1

    goto :goto_4

    .line 5120
    :cond_6
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getFirstDayOfWeek()I

    move-result v2

    add-int/lit8 v7, v4, 0x1

    .line 5134
    invoke-static {v7}, Lcom/ibm/icu/util/Calendar;->julianDayToDayOfWeek(I)I

    move-result v7

    sub-int/2addr v7, v2

    if-gez v7, :cond_7

    add-int/lit8 v7, v7, 0x7

    .line 5142
    :cond_7
    sget-object v8, Lcom/ibm/icu/util/Calendar;->DOW_PRECEDENCE:[[[I

    invoke-virtual {p0, v8}, Lcom/ibm/icu/util/Calendar;->resolveFields([[[I)I

    move-result v8

    const/4 v9, 0x7

    if-eq v8, v9, :cond_9

    const/16 v2, 0x12

    if-eq v8, v2, :cond_8

    const/4 v2, 0x0

    goto :goto_5

    .line 5147
    :cond_8
    invoke-virtual {p0, v2}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v2

    sub-int/2addr v2, v3

    goto :goto_5

    .line 5144
    :cond_9
    invoke-virtual {p0, v9}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v8

    sub-int v2, v8, v2

    .line 5150
    :goto_5
    rem-int/2addr v2, v9

    if-gez v2, :cond_a

    add-int/lit8 v2, v2, 0x7

    :cond_a
    rsub-int/lit8 v8, v7, 0x1

    add-int/2addr v8, v2

    if-ne p1, v0, :cond_d

    if-ge v8, v3, :cond_b

    add-int/lit8 v8, v8, 0x7

    .line 5169
    :cond_b
    invoke-virtual {p0, v0, v3}, Lcom/ibm/icu/util/Calendar;->internalGet(II)I

    move-result p1

    if-ltz p1, :cond_c

    goto :goto_6

    .line 5180
    :cond_c
    invoke-virtual {p0, v6, v1}, Lcom/ibm/icu/util/Calendar;->internalGet(II)I

    move-result v0

    .line 5181
    invoke-virtual {p0, v5, v0}, Lcom/ibm/icu/util/Calendar;->handleGetMonthLength(II)I

    move-result v0

    sub-int/2addr v0, v8

    .line 5182
    div-int/2addr v0, v9

    add-int/2addr v0, p1

    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x7

    add-int/2addr v8, v0

    goto :goto_7

    :cond_d
    rsub-int/lit8 v0, v7, 0x7

    .line 5188
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getMinimalDaysInFirstWeek()I

    move-result v1

    if-ge v0, v1, :cond_e

    add-int/lit8 v8, v8, 0x7

    .line 5193
    :cond_e
    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result p1

    :goto_6
    sub-int/2addr p1, v3

    mul-int/lit8 p1, p1, 0x7

    add-int/2addr v8, p1

    :goto_7
    add-int/2addr v4, v8

    return v4
.end method

.method protected abstract handleComputeMonthStart(IIZ)I
.end method

.method protected handleCreateFields()[I
    .locals 1

    const/16 v0, 0x17

    new-array v0, v0, [I

    return-object v0
.end method

.method protected handleGetDateFormat(Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/DateFormat;
    .locals 1

    const/4 v0, 0x0

    .line 3222
    invoke-virtual {p0, p1, v0, p2}, Lcom/ibm/icu/util/Calendar;->handleGetDateFormat(Ljava/lang/String;Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/DateFormat;

    move-result-object p1

    return-object p1
.end method

.method protected handleGetDateFormat(Ljava/lang/String;Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/DateFormat;
    .locals 2

    .line 3238
    new-instance v0, Lcom/ibm/icu/util/Calendar$FormatConfiguration;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ibm/icu/util/Calendar$FormatConfiguration;-><init>(Lcom/ibm/icu/util/Calendar$1;)V

    .line 3239
    invoke-static {v0, p1}, Lcom/ibm/icu/util/Calendar$FormatConfiguration;->access$102(Lcom/ibm/icu/util/Calendar$FormatConfiguration;Ljava/lang/String;)Ljava/lang/String;

    .line 3240
    invoke-static {v0, p2}, Lcom/ibm/icu/util/Calendar$FormatConfiguration;->access$202(Lcom/ibm/icu/util/Calendar$FormatConfiguration;Ljava/lang/String;)Ljava/lang/String;

    .line 3241
    new-instance p1, Lcom/ibm/icu/text/DateFormatSymbols;

    invoke-direct {p1, p0, p3}, Lcom/ibm/icu/text/DateFormatSymbols;-><init>(Lcom/ibm/icu/util/Calendar;Lcom/ibm/icu/util/ULocale;)V

    invoke-static {v0, p1}, Lcom/ibm/icu/util/Calendar$FormatConfiguration;->access$302(Lcom/ibm/icu/util/Calendar$FormatConfiguration;Lcom/ibm/icu/text/DateFormatSymbols;)Lcom/ibm/icu/text/DateFormatSymbols;

    .line 3242
    invoke-static {v0, p3}, Lcom/ibm/icu/util/Calendar$FormatConfiguration;->access$402(Lcom/ibm/icu/util/Calendar$FormatConfiguration;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/ULocale;

    .line 3243
    invoke-static {v0, p0}, Lcom/ibm/icu/util/Calendar$FormatConfiguration;->access$502(Lcom/ibm/icu/util/Calendar$FormatConfiguration;Lcom/ibm/icu/util/Calendar;)Lcom/ibm/icu/util/Calendar;

    .line 3245
    invoke-static {v0}, Lcom/ibm/icu/text/SimpleDateFormat;->getInstance(Lcom/ibm/icu/util/Calendar$FormatConfiguration;)Lcom/ibm/icu/text/SimpleDateFormat;

    move-result-object p1

    return-object p1
.end method

.method protected handleGetDateFormat(Ljava/lang/String;Ljava/lang/String;Ljava/util/Locale;)Lcom/ibm/icu/text/DateFormat;
    .locals 0

    .line 3207
    invoke-static {p3}, Lcom/ibm/icu/util/ULocale;->forLocale(Ljava/util/Locale;)Lcom/ibm/icu/util/ULocale;

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/ibm/icu/util/Calendar;->handleGetDateFormat(Ljava/lang/String;Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/DateFormat;

    move-result-object p1

    return-object p1
.end method

.method protected handleGetDateFormat(Ljava/lang/String;Ljava/util/Locale;)Lcom/ibm/icu/text/DateFormat;
    .locals 1

    .line 3185
    invoke-static {p2}, Lcom/ibm/icu/util/ULocale;->forLocale(Ljava/util/Locale;)Lcom/ibm/icu/util/ULocale;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lcom/ibm/icu/util/Calendar;->handleGetDateFormat(Ljava/lang/String;Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/DateFormat;

    move-result-object p1

    return-object p1
.end method

.method protected abstract handleGetExtendedYear()I
.end method

.method protected abstract handleGetLimit(II)I
.end method

.method protected handleGetMonthLength(II)I
    .locals 2

    add-int/lit8 v0, p2, 0x1

    const/4 v1, 0x1

    .line 5017
    invoke-virtual {p0, p1, v0, v1}, Lcom/ibm/icu/util/Calendar;->handleComputeMonthStart(IIZ)I

    move-result v0

    invoke-virtual {p0, p1, p2, v1}, Lcom/ibm/icu/util/Calendar;->handleComputeMonthStart(IIZ)I

    move-result p1

    sub-int/2addr v0, p1

    return v0
.end method

.method protected handleGetYearLength(I)I
    .locals 2

    add-int/lit8 v0, p1, 0x1

    const/4 v1, 0x0

    .line 5030
    invoke-virtual {p0, v0, v1, v1}, Lcom/ibm/icu/util/Calendar;->handleComputeMonthStart(IIZ)I

    move-result v0

    invoke-virtual {p0, p1, v1, v1}, Lcom/ibm/icu/util/Calendar;->handleComputeMonthStart(IIZ)I

    move-result p1

    sub-int/2addr v0, p1

    return v0
.end method

.method public hashCode()I
    .locals 2

    .line 2265
    iget-boolean v0, p0, Lcom/ibm/icu/util/Calendar;->lenient:Z

    iget v1, p0, Lcom/ibm/icu/util/Calendar;->firstDayOfWeek:I

    shl-int/lit8 v1, v1, 0x1

    or-int/2addr v0, v1

    iget v1, p0, Lcom/ibm/icu/util/Calendar;->minimalDaysInFirstWeek:I

    shl-int/lit8 v1, v1, 0x4

    or-int/2addr v0, v1

    iget-object v1, p0, Lcom/ibm/icu/util/Calendar;->zone:Lcom/ibm/icu/util/TimeZone;

    invoke-virtual {v1}, Lcom/ibm/icu/util/TimeZone;->hashCode()I

    move-result v1

    shl-int/lit8 v1, v1, 0x7

    or-int/2addr v0, v1

    return v0
.end method

.method protected final internalGet(I)I
    .locals 1

    .line 2062
    iget-object v0, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    aget p1, v0, p1

    return p1
.end method

.method protected final internalGet(II)I
    .locals 1

    .line 2076
    iget-object v0, p0, Lcom/ibm/icu/util/Calendar;->stamp:[I

    aget v0, v0, p1

    if-lez v0, :cond_0

    iget-object p2, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    aget p2, p2, p1

    :cond_0
    return p2
.end method

.method protected final internalGetTimeInMillis()J
    .locals 2

    .line 5561
    iget-wide v0, p0, Lcom/ibm/icu/util/Calendar;->time:J

    return-wide v0
.end method

.method protected final internalSet(II)V
    .locals 3

    const/4 v0, 0x1

    shl-int v1, v0, p1

    .line 5352
    iget v2, p0, Lcom/ibm/icu/util/Calendar;->internalSetMask:I

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    .line 5356
    iget-object v1, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    aput p2, v1, p1

    .line 5357
    iget-object p2, p0, Lcom/ibm/icu/util/Calendar;->stamp:[I

    aput v0, p2, p1

    return-void

    .line 5353
    :cond_0
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Subclass cannot set "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->fieldName(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public isEquivalentTo(Lcom/ibm/icu/util/Calendar;)Z
    .locals 2

    .line 2247
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->isLenient()Z

    move-result v0

    invoke-virtual {p1}, Lcom/ibm/icu/util/Calendar;->isLenient()Z

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getFirstDayOfWeek()I

    move-result v0

    invoke-virtual {p1}, Lcom/ibm/icu/util/Calendar;->getFirstDayOfWeek()I

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getMinimalDaysInFirstWeek()I

    move-result v0

    invoke-virtual {p1}, Lcom/ibm/icu/util/Calendar;->getMinimalDaysInFirstWeek()I

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getTimeZone()Lcom/ibm/icu/util/TimeZone;

    move-result-object v0

    invoke-virtual {p1}, Lcom/ibm/icu/util/Calendar;->getTimeZone()Lcom/ibm/icu/util/TimeZone;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ibm/icu/util/TimeZone;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public isLenient()Z
    .locals 1

    .line 3813
    iget-boolean v0, p0, Lcom/ibm/icu/util/Calendar;->lenient:Z

    return v0
.end method

.method public final isSet(I)Z
    .locals 1

    .line 2195
    iget-boolean v0, p0, Lcom/ibm/icu/util/Calendar;->areFieldsVirtuallySet:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/ibm/icu/util/Calendar;->stamp:[I

    aget p1, v0, p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method public isWeekend()Z
    .locals 8

    const/4 v0, 0x7

    .line 4170
    invoke-virtual {p0, v0}, Lcom/ibm/icu/util/Calendar;->get(I)I

    move-result v0

    .line 4171
    invoke-virtual {p0, v0}, Lcom/ibm/icu/util/Calendar;->getDayOfWeekType(I)I

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    const/4 v3, 0x1

    if-eq v1, v3, :cond_2

    const/16 v4, 0xe

    .line 4183
    invoke-virtual {p0, v4}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v4

    const/16 v5, 0xd

    invoke-virtual {p0, v5}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v5

    const/16 v6, 0xc

    invoke-virtual {p0, v6}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v6

    const/16 v7, 0xb

    invoke-virtual {p0, v7}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v7

    mul-int/lit8 v7, v7, 0x3c

    add-int/2addr v6, v7

    mul-int/lit8 v6, v6, 0x3c

    add-int/2addr v5, v6

    mul-int/lit16 v5, v5, 0x3e8

    add-int/2addr v4, v5

    .line 4185
    invoke-virtual {p0, v0}, Lcom/ibm/icu/util/Calendar;->getWeekendTransition(I)I

    move-result v0

    const/4 v5, 0x2

    if-ne v1, v5, :cond_0

    if-lt v4, v0, :cond_1

    goto :goto_0

    :cond_0
    if-ge v4, v0, :cond_1

    :goto_0
    const/4 v2, 0x1

    :cond_1
    return v2

    :cond_2
    return v3

    :cond_3
    return v2
.end method

.method public isWeekend(Ljava/util/Date;)Z
    .locals 0

    .line 4155
    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 4156
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->isWeekend()Z

    move-result p1

    return p1
.end method

.method protected newerField(II)I
    .locals 2

    .line 4752
    iget-object v0, p0, Lcom/ibm/icu/util/Calendar;->stamp:[I

    aget v1, v0, p2

    aget v0, v0, p1

    if-le v1, v0, :cond_0

    return p2

    :cond_0
    return p1
.end method

.method protected newestStamp(III)I
    .locals 2

    :goto_0
    if-gt p1, p2, :cond_1

    .line 4731
    iget-object v0, p0, Lcom/ibm/icu/util/Calendar;->stamp:[I

    aget v1, v0, p1

    if-le v1, p3, :cond_0

    .line 4732
    aget p3, v0, p1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return p3
.end method

.method protected pinField(I)V
    .locals 4

    .line 3507
    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->getActualMaximum(I)I

    move-result v0

    .line 3508
    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->getActualMinimum(I)I

    move-result v1

    .line 3510
    iget-object v2, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    aget v3, v2, p1

    if-le v3, v0, :cond_0

    .line 3511
    invoke-virtual {p0, p1, v0}, Lcom/ibm/icu/util/Calendar;->set(II)V

    goto :goto_0

    .line 3512
    :cond_0
    aget v0, v2, p1

    if-ge v0, v1, :cond_1

    .line 3513
    invoke-virtual {p0, p1, v1}, Lcom/ibm/icu/util/Calendar;->set(II)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected prepareGetActual(IZ)V
    .locals 5

    const/16 v0, 0x15

    const/4 v1, 0x0

    .line 2454
    invoke-virtual {p0, v0, v1}, Lcom/ibm/icu/util/Calendar;->set(II)V

    const/4 v0, 0x1

    if-eq p1, v0, :cond_5

    const/4 v1, 0x2

    const/4 v2, 0x5

    if-eq p1, v1, :cond_4

    const/4 v1, 0x3

    const/4 v3, 0x7

    if-eq p1, v1, :cond_2

    const/4 v4, 0x4

    if-eq p1, v4, :cond_2

    const/16 p2, 0x8

    if-eq p1, p2, :cond_1

    const/16 p2, 0x11

    if-eq p1, p2, :cond_0

    const/16 p2, 0x13

    if-eq p1, p2, :cond_5

    goto :goto_0

    .line 2463
    :cond_0
    invoke-virtual {p0, v1}, Lcom/ibm/icu/util/Calendar;->getGreatestMinimum(I)I

    move-result p2

    invoke-virtual {p0, v1, p2}, Lcom/ibm/icu/util/Calendar;->set(II)V

    goto :goto_0

    .line 2473
    :cond_1
    invoke-virtual {p0, v2, v0}, Lcom/ibm/icu/util/Calendar;->set(II)V

    .line 2474
    invoke-virtual {p0, v3}, Lcom/ibm/icu/util/Calendar;->get(I)I

    move-result p2

    invoke-virtual {p0, v3, p2}, Lcom/ibm/icu/util/Calendar;->set(II)V

    goto :goto_0

    .line 2484
    :cond_2
    iget v1, p0, Lcom/ibm/icu/util/Calendar;->firstDayOfWeek:I

    if-eqz p2, :cond_3

    add-int/lit8 v1, v1, 0x6

    .line 2486
    rem-int/2addr v1, v3

    if-ge v1, v0, :cond_3

    add-int/lit8 v1, v1, 0x7

    .line 2491
    :cond_3
    invoke-virtual {p0, v3, v1}, Lcom/ibm/icu/util/Calendar;->set(II)V

    goto :goto_0

    .line 2467
    :cond_4
    invoke-virtual {p0, v2}, Lcom/ibm/icu/util/Calendar;->getGreatestMinimum(I)I

    move-result p2

    invoke-virtual {p0, v2, p2}, Lcom/ibm/icu/util/Calendar;->set(II)V

    goto :goto_0

    :cond_5
    const/4 p2, 0x6

    .line 2459
    invoke-virtual {p0, p2}, Lcom/ibm/icu/util/Calendar;->getGreatestMinimum(I)I

    move-result v0

    invoke-virtual {p0, p2, v0}, Lcom/ibm/icu/util/Calendar;->set(II)V

    .line 2497
    :goto_0
    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->getGreatestMinimum(I)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/ibm/icu/util/Calendar;->set(II)V

    return-void
.end method

.method protected resolveFields([[[I)I
    .locals 12

    const/4 v0, 0x0

    const/4 v1, -0x1

    const/4 v2, 0x0

    .line 4697
    :goto_0
    array-length v3, p1

    const/16 v4, 0x20

    if-ge v2, v3, :cond_5

    if-gez v1, :cond_5

    .line 4698
    aget-object v3, p1, v2

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 4701
    :goto_1
    array-length v7, v3

    if-ge v5, v7, :cond_4

    .line 4702
    aget-object v7, v3, v5

    .line 4705
    aget v8, v7, v0

    if-lt v8, v4, :cond_0

    const/4 v8, 0x1

    goto :goto_2

    :cond_0
    const/4 v8, 0x0

    :goto_2
    const/4 v9, 0x0

    :goto_3
    array-length v10, v7

    if-ge v8, v10, :cond_2

    .line 4706
    iget-object v10, p0, Lcom/ibm/icu/util/Calendar;->stamp:[I

    aget v11, v7, v8

    aget v10, v10, v11

    if-nez v10, :cond_1

    goto :goto_4

    .line 4711
    :cond_1
    invoke-static {v9, v10}, Ljava/lang/Math;->max(II)I

    move-result v9

    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_2
    if-le v9, v6, :cond_3

    .line 4717
    aget v1, v7, v0

    move v6, v9

    :cond_3
    :goto_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    if-lt v1, v4, :cond_6

    and-int/lit8 v1, v1, 0x1f

    :cond_6
    return v1
.end method

.method public roll(II)V
    .locals 12

    if-nez p2, :cond_0

    return-void

    .line 2660
    :cond_0
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->complete()V

    const-wide/16 v0, 0x0

    const-wide/32 v2, 0x240c8400

    const-wide/32 v4, 0x5265c00

    const/4 v6, 0x2

    const/4 v7, 0x6

    const/4 v8, 0x5

    const/4 v9, 0x1

    const/4 v10, 0x7

    packed-switch p1, :pswitch_data_0

    .line 2936
    :pswitch_0
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Calendar.roll("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->fieldName(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ") not supported"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 2932
    :pswitch_1
    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v0

    add-int/2addr v0, p2

    invoke-virtual {p0, p1, v0}, Lcom/ibm/icu/util/Calendar;->set(II)V

    return-void

    .line 2700
    :pswitch_2
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    .line 2701
    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v2

    .line 2702
    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->getMaximum(I)I

    move-result p1

    add-int/2addr p2, v2

    add-int/2addr p1, v9

    .line 2703
    rem-int/2addr p2, p1

    if-gez p2, :cond_1

    add-int/2addr p2, p1

    :cond_1
    const p1, 0x36ee80

    sub-int/2addr p2, v2

    mul-int p2, p2, p1

    int-to-long p1, p2

    add-long/2addr v0, p1

    .line 2707
    invoke-virtual {p0, v0, v1}, Lcom/ibm/icu/util/Calendar;->setTimeInMillis(J)V

    return-void

    :pswitch_3
    int-to-long p1, p2

    mul-long p1, p1, v2

    .line 2917
    invoke-virtual {p0, v8}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v4

    sub-int/2addr v4, v9

    div-int/2addr v4, v10

    .line 2920
    invoke-virtual {p0, v8}, Lcom/ibm/icu/util/Calendar;->getActualMaximum(I)I

    move-result v5

    invoke-virtual {p0, v8}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v6

    sub-int/2addr v5, v6

    div-int/2addr v5, v10

    .line 2923
    iget-wide v6, p0, Lcom/ibm/icu/util/Calendar;->time:J

    int-to-long v10, v4

    mul-long v10, v10, v2

    sub-long v10, v6, v10

    add-int/2addr v4, v5

    add-int/2addr v4, v9

    int-to-long v4, v4

    mul-long v4, v4, v2

    add-long/2addr v6, p1

    sub-long/2addr v6, v10

    .line 2926
    rem-long/2addr v6, v4

    iput-wide v6, p0, Lcom/ibm/icu/util/Calendar;->time:J

    cmp-long p1, v6, v0

    if-gez p1, :cond_2

    add-long/2addr v6, v4

    .line 2927
    iput-wide v6, p0, Lcom/ibm/icu/util/Calendar;->time:J

    .line 2928
    :cond_2
    iget-wide p1, p0, Lcom/ibm/icu/util/Calendar;->time:J

    add-long/2addr p1, v10

    invoke-virtual {p0, p1, p2}, Lcom/ibm/icu/util/Calendar;->setTimeInMillis(J)V

    return-void

    :pswitch_4
    int-to-long v6, p2

    mul-long v6, v6, v4

    .line 2900
    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result p2

    if-ne p1, v10, :cond_3

    .line 2901
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getFirstDayOfWeek()I

    move-result v9

    :cond_3
    sub-int/2addr p2, v9

    if-gez p2, :cond_4

    add-int/lit8 p2, p2, 0x7

    .line 2903
    :cond_4
    iget-wide v8, p0, Lcom/ibm/icu/util/Calendar;->time:J

    int-to-long p1, p2

    mul-long p1, p1, v4

    sub-long p1, v8, p1

    add-long/2addr v8, v6

    sub-long/2addr v8, p1

    .line 2904
    rem-long/2addr v8, v2

    iput-wide v8, p0, Lcom/ibm/icu/util/Calendar;->time:J

    cmp-long v4, v8, v0

    if-gez v4, :cond_5

    add-long/2addr v8, v2

    .line 2905
    iput-wide v8, p0, Lcom/ibm/icu/util/Calendar;->time:J

    .line 2906
    :cond_5
    iget-wide v0, p0, Lcom/ibm/icu/util/Calendar;->time:J

    add-long/2addr v0, p1

    invoke-virtual {p0, v0, v1}, Lcom/ibm/icu/util/Calendar;->setTimeInMillis(J)V

    return-void

    :pswitch_5
    int-to-long p1, p2

    mul-long p1, p1, v4

    .line 2884
    iget-wide v2, p0, Lcom/ibm/icu/util/Calendar;->time:J

    invoke-virtual {p0, v7}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v6

    sub-int/2addr v6, v9

    int-to-long v8, v6

    mul-long v8, v8, v4

    sub-long/2addr v2, v8

    .line 2885
    invoke-virtual {p0, v7}, Lcom/ibm/icu/util/Calendar;->getActualMaximum(I)I

    move-result v6

    .line 2886
    iget-wide v7, p0, Lcom/ibm/icu/util/Calendar;->time:J

    add-long/2addr v7, p1

    sub-long/2addr v7, v2

    int-to-long p1, v6

    mul-long p1, p1, v4

    rem-long/2addr v7, p1

    iput-wide v7, p0, Lcom/ibm/icu/util/Calendar;->time:J

    cmp-long v4, v7, v0

    if-gez v4, :cond_6

    add-long/2addr v7, p1

    .line 2887
    iput-wide v7, p0, Lcom/ibm/icu/util/Calendar;->time:J

    .line 2888
    :cond_6
    iget-wide p1, p0, Lcom/ibm/icu/util/Calendar;->time:J

    add-long/2addr p1, v2

    invoke-virtual {p0, p1, p2}, Lcom/ibm/icu/util/Calendar;->setTimeInMillis(J)V

    return-void

    .line 2772
    :pswitch_6
    invoke-virtual {p0, v10}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result p1

    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getFirstDayOfWeek()I

    move-result v0

    sub-int/2addr p1, v0

    if-gez p1, :cond_7

    add-int/lit8 p1, p1, 0x7

    .line 2777
    :cond_7
    invoke-virtual {p0, v8}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v0

    sub-int v0, p1, v0

    add-int/2addr v0, v9

    rem-int/2addr v0, v10

    if-gez v0, :cond_8

    add-int/lit8 v0, v0, 0x7

    :cond_8
    rsub-int/lit8 v1, v0, 0x7

    .line 2785
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getMinimalDaysInFirstWeek()I

    move-result v2

    if-ge v1, v2, :cond_9

    rsub-int/lit8 v0, v0, 0x8

    goto :goto_0

    :cond_9
    rsub-int/lit8 v0, v0, 0x1

    .line 2792
    :goto_0
    invoke-virtual {p0, v8}, Lcom/ibm/icu/util/Calendar;->getActualMaximum(I)I

    move-result v1

    .line 2793
    invoke-virtual {p0, v8}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v2

    sub-int v2, v1, v2

    add-int/2addr v2, p1

    rem-int/2addr v2, v10

    add-int/lit8 p1, v1, 0x7

    sub-int/2addr p1, v2

    sub-int/2addr p1, v0

    .line 2804
    invoke-virtual {p0, v8}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v2

    mul-int/lit8 p2, p2, 0x7

    add-int/2addr v2, p2

    sub-int/2addr v2, v0

    rem-int/2addr v2, p1

    if-gez v2, :cond_a

    add-int/2addr v2, p1

    :cond_a
    add-int/2addr v2, v0

    if-ge v2, v9, :cond_b

    goto :goto_1

    :cond_b
    move v9, v2

    :goto_1
    if-le v9, v1, :cond_c

    goto :goto_2

    :cond_c
    move v1, v9

    .line 2819
    :goto_2
    invoke-virtual {p0, v8, v1}, Lcom/ibm/icu/util/Calendar;->set(II)V

    return-void

    .line 2830
    :pswitch_7
    invoke-virtual {p0, v10}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result p1

    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getFirstDayOfWeek()I

    move-result v0

    sub-int/2addr p1, v0

    if-gez p1, :cond_d

    add-int/lit8 p1, p1, 0x7

    .line 2835
    :cond_d
    invoke-virtual {p0, v7}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v0

    sub-int v0, p1, v0

    add-int/2addr v0, v9

    rem-int/2addr v0, v10

    if-gez v0, :cond_e

    add-int/lit8 v0, v0, 0x7

    :cond_e
    rsub-int/lit8 v1, v0, 0x7

    .line 2843
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getMinimalDaysInFirstWeek()I

    move-result v2

    if-ge v1, v2, :cond_f

    rsub-int/lit8 v0, v0, 0x8

    goto :goto_3

    :cond_f
    rsub-int/lit8 v0, v0, 0x1

    .line 2850
    :goto_3
    invoke-virtual {p0, v7}, Lcom/ibm/icu/util/Calendar;->getActualMaximum(I)I

    move-result v1

    .line 2851
    invoke-virtual {p0, v7}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v2

    sub-int v2, v1, v2

    add-int/2addr v2, p1

    rem-int/2addr v2, v10

    add-int/lit8 p1, v1, 0x7

    sub-int/2addr p1, v2

    sub-int/2addr p1, v0

    .line 2862
    invoke-virtual {p0, v7}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v2

    mul-int/lit8 p2, p2, 0x7

    add-int/2addr v2, p2

    sub-int/2addr v2, v0

    rem-int/2addr v2, p1

    if-gez v2, :cond_10

    add-int/2addr v2, p1

    :cond_10
    add-int/2addr v2, v0

    if-ge v2, v9, :cond_11

    goto :goto_4

    :cond_11
    move v9, v2

    :goto_4
    if-le v9, v1, :cond_12

    goto :goto_5

    :cond_12
    move v1, v9

    .line 2875
    :goto_5
    invoke-virtual {p0, v7, v1}, Lcom/ibm/icu/util/Calendar;->set(II)V

    .line 2876
    invoke-virtual {p0, v6}, Lcom/ibm/icu/util/Calendar;->clear(I)V

    return-void

    .line 2717
    :pswitch_8
    invoke-virtual {p0, v6}, Lcom/ibm/icu/util/Calendar;->getActualMaximum(I)I

    move-result p1

    .line 2718
    invoke-virtual {p0, v6}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v0

    add-int/2addr v0, p2

    add-int/2addr p1, v9

    rem-int/2addr v0, p1

    if-gez v0, :cond_13

    add-int/2addr v0, p1

    .line 2723
    :cond_13
    invoke-virtual {p0, v6, v0}, Lcom/ibm/icu/util/Calendar;->set(II)V

    .line 2728
    invoke-virtual {p0, v8}, Lcom/ibm/icu/util/Calendar;->pinField(I)V

    return-void

    .line 2736
    :pswitch_9
    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v0

    add-int/2addr v0, p2

    invoke-virtual {p0, p1, v0}, Lcom/ibm/icu/util/Calendar;->set(II)V

    .line 2737
    invoke-virtual {p0, v6}, Lcom/ibm/icu/util/Calendar;->pinField(I)V

    .line 2738
    invoke-virtual {p0, v8}, Lcom/ibm/icu/util/Calendar;->pinField(I)V

    return-void

    .line 2674
    :pswitch_a
    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->getActualMinimum(I)I

    move-result v0

    .line 2675
    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->getActualMaximum(I)I

    move-result v1

    sub-int/2addr v1, v0

    add-int/2addr v1, v9

    .line 2678
    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v2

    add-int/2addr v2, p2

    sub-int/2addr v2, v0

    .line 2679
    rem-int/2addr v2, v1

    if-gez v2, :cond_14

    add-int/2addr v2, v1

    :cond_14
    add-int/2addr v2, v0

    .line 2685
    invoke-virtual {p0, p1, v2}, Lcom/ibm/icu/util/Calendar;->set(II)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_a
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_a
        :pswitch_2
        :pswitch_2
        :pswitch_a
        :pswitch_a
        :pswitch_a
        :pswitch_0
        :pswitch_0
        :pswitch_9
        :pswitch_4
        :pswitch_9
        :pswitch_1
        :pswitch_a
    .end packed-switch
.end method

.method public final roll(IZ)V
    .locals 0

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, -0x1

    .line 2595
    :goto_0
    invoke-virtual {p0, p1, p2}, Lcom/ibm/icu/util/Calendar;->roll(II)V

    return-void
.end method

.method public final set(II)V
    .locals 2

    .line 2087
    iget-boolean v0, p0, Lcom/ibm/icu/util/Calendar;->areFieldsVirtuallySet:Z

    if-eqz v0, :cond_0

    .line 2088
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->computeFields()V

    .line 2090
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    aput p2, v0, p1

    .line 2092
    iget p2, p0, Lcom/ibm/icu/util/Calendar;->nextStamp:I

    sget v0, Lcom/ibm/icu/util/Calendar;->STAMP_MAX:I

    if-ne p2, v0, :cond_1

    .line 2093
    invoke-direct {p0}, Lcom/ibm/icu/util/Calendar;->recalculateStamp()V

    .line 2095
    :cond_1
    iget-object p2, p0, Lcom/ibm/icu/util/Calendar;->stamp:[I

    iget v0, p0, Lcom/ibm/icu/util/Calendar;->nextStamp:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/ibm/icu/util/Calendar;->nextStamp:I

    aput v0, p2, p1

    const/4 p1, 0x0

    .line 2096
    iput-boolean p1, p0, Lcom/ibm/icu/util/Calendar;->areFieldsVirtuallySet:Z

    iput-boolean p1, p0, Lcom/ibm/icu/util/Calendar;->areFieldsSet:Z

    iput-boolean p1, p0, Lcom/ibm/icu/util/Calendar;->isTimeSet:Z

    return-void
.end method

.method public final set(III)V
    .locals 1

    const/4 v0, 0x1

    .line 2111
    invoke-virtual {p0, v0, p1}, Lcom/ibm/icu/util/Calendar;->set(II)V

    const/4 p1, 0x2

    .line 2112
    invoke-virtual {p0, p1, p2}, Lcom/ibm/icu/util/Calendar;->set(II)V

    const/4 p1, 0x5

    .line 2113
    invoke-virtual {p0, p1, p3}, Lcom/ibm/icu/util/Calendar;->set(II)V

    return-void
.end method

.method public final set(IIIII)V
    .locals 1

    const/4 v0, 0x1

    .line 2130
    invoke-virtual {p0, v0, p1}, Lcom/ibm/icu/util/Calendar;->set(II)V

    const/4 p1, 0x2

    .line 2131
    invoke-virtual {p0, p1, p2}, Lcom/ibm/icu/util/Calendar;->set(II)V

    const/4 p1, 0x5

    .line 2132
    invoke-virtual {p0, p1, p3}, Lcom/ibm/icu/util/Calendar;->set(II)V

    const/16 p1, 0xb

    .line 2133
    invoke-virtual {p0, p1, p4}, Lcom/ibm/icu/util/Calendar;->set(II)V

    const/16 p1, 0xc

    .line 2134
    invoke-virtual {p0, p1, p5}, Lcom/ibm/icu/util/Calendar;->set(II)V

    return-void
.end method

.method public final set(IIIIII)V
    .locals 1

    const/4 v0, 0x1

    .line 2153
    invoke-virtual {p0, v0, p1}, Lcom/ibm/icu/util/Calendar;->set(II)V

    const/4 p1, 0x2

    .line 2154
    invoke-virtual {p0, p1, p2}, Lcom/ibm/icu/util/Calendar;->set(II)V

    const/4 p1, 0x5

    .line 2155
    invoke-virtual {p0, p1, p3}, Lcom/ibm/icu/util/Calendar;->set(II)V

    const/16 p1, 0xb

    .line 2156
    invoke-virtual {p0, p1, p4}, Lcom/ibm/icu/util/Calendar;->set(II)V

    const/16 p1, 0xc

    .line 2157
    invoke-virtual {p0, p1, p5}, Lcom/ibm/icu/util/Calendar;->set(II)V

    const/16 p1, 0xd

    .line 2158
    invoke-virtual {p0, p1, p6}, Lcom/ibm/icu/util/Calendar;->set(II)V

    return-void
.end method

.method public setFirstDayOfWeek(I)V
    .locals 1

    .line 3824
    iget v0, p0, Lcom/ibm/icu/util/Calendar;->firstDayOfWeek:I

    if-eq v0, p1, :cond_1

    const/4 v0, 0x1

    if-lt p1, v0, :cond_0

    const/4 v0, 0x7

    if-gt p1, v0, :cond_0

    .line 3828
    iput p1, p0, Lcom/ibm/icu/util/Calendar;->firstDayOfWeek:I

    const/4 p1, 0x0

    .line 3829
    iput-boolean p1, p0, Lcom/ibm/icu/util/Calendar;->areFieldsSet:Z

    goto :goto_0

    .line 3826
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid day of week"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    return-void
.end method

.method public setLenient(Z)V
    .locals 0

    .line 3804
    iput-boolean p1, p0, Lcom/ibm/icu/util/Calendar;->lenient:Z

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

    .line 5630
    iput-object p1, p0, Lcom/ibm/icu/util/Calendar;->validLocale:Lcom/ibm/icu/util/ULocale;

    .line 5631
    iput-object p2, p0, Lcom/ibm/icu/util/Calendar;->actualLocale:Lcom/ibm/icu/util/ULocale;

    return-void

    .line 5625
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public setMinimalDaysInFirstWeek(I)V
    .locals 2

    const/4 v0, 0x7

    const/4 v1, 0x1

    if-ge p1, v1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    if-le p1, v0, :cond_1

    const/4 p1, 0x7

    .line 3863
    :cond_1
    :goto_0
    iget v0, p0, Lcom/ibm/icu/util/Calendar;->minimalDaysInFirstWeek:I

    if-eq v0, p1, :cond_2

    .line 3864
    iput p1, p0, Lcom/ibm/icu/util/Calendar;->minimalDaysInFirstWeek:I

    const/4 p1, 0x0

    .line 3865
    iput-boolean p1, p0, Lcom/ibm/icu/util/Calendar;->areFieldsSet:Z

    :cond_2
    return-void
.end method

.method public final setTime(Ljava/util/Date;)V
    .locals 2

    .line 2007
    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/ibm/icu/util/Calendar;->setTimeInMillis(J)V

    return-void
.end method

.method public setTimeInMillis(J)V
    .locals 5

    const-wide v0, -0x28ec76c40e65000L

    const-wide v2, 0x28d47dbbf19b000L

    cmp-long v4, p1, v2

    if-lez v4, :cond_0

    move-wide p1, v2

    goto :goto_0

    :cond_0
    cmp-long v2, p1, v0

    if-gez v2, :cond_1

    move-wide p1, v0

    .line 2031
    :cond_1
    :goto_0
    iput-wide p1, p0, Lcom/ibm/icu/util/Calendar;->time:J

    const/4 p1, 0x0

    .line 2032
    iput-boolean p1, p0, Lcom/ibm/icu/util/Calendar;->areAllFieldsSet:Z

    iput-boolean p1, p0, Lcom/ibm/icu/util/Calendar;->areFieldsSet:Z

    const/4 p2, 0x1

    .line 2033
    iput-boolean p2, p0, Lcom/ibm/icu/util/Calendar;->areFieldsVirtuallySet:Z

    iput-boolean p2, p0, Lcom/ibm/icu/util/Calendar;->isTimeSet:Z

    const/4 p2, 0x0

    .line 2035
    :goto_1
    iget-object v0, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    array-length v1, v0

    if-ge p2, v1, :cond_2

    .line 2036
    iget-object v1, p0, Lcom/ibm/icu/util/Calendar;->stamp:[I

    aput p1, v1, p2

    aput p1, v0, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public setTimeZone(Lcom/ibm/icu/util/TimeZone;)V
    .locals 0

    .line 3769
    iput-object p1, p0, Lcom/ibm/icu/util/Calendar;->zone:Lcom/ibm/icu/util/TimeZone;

    const/4 p1, 0x0

    .line 3779
    iput-boolean p1, p0, Lcom/ibm/icu/util/Calendar;->areFieldsSet:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 4230
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4231
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "[time="

    .line 4232
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4233
    iget-boolean v1, p0, Lcom/ibm/icu/util/Calendar;->isTimeSet:Z

    const-string v2, "?"

    if-eqz v1, :cond_0

    iget-wide v3, p0, Lcom/ibm/icu/util/Calendar;->time:J

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",areFieldsSet="

    .line 4234
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4235
    iget-boolean v1, p0, Lcom/ibm/icu/util/Calendar;->areFieldsSet:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ",areAllFieldsSet="

    .line 4236
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4237
    iget-boolean v1, p0, Lcom/ibm/icu/util/Calendar;->areAllFieldsSet:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ",lenient="

    .line 4238
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4239
    iget-boolean v1, p0, Lcom/ibm/icu/util/Calendar;->lenient:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ",zone="

    .line 4240
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4241
    iget-object v1, p0, Lcom/ibm/icu/util/Calendar;->zone:Lcom/ibm/icu/util/TimeZone;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ",firstDayOfWeek="

    .line 4242
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4243
    iget v1, p0, Lcom/ibm/icu/util/Calendar;->firstDayOfWeek:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",minimalDaysInFirstWeek="

    .line 4244
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4245
    iget v1, p0, Lcom/ibm/icu/util/Calendar;->minimalDaysInFirstWeek:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    .line 4246
    :goto_1
    iget-object v3, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    array-length v3, v3

    if-ge v1, v3, :cond_2

    const/16 v3, 0x2c

    .line 4247
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Lcom/ibm/icu/util/Calendar;->fieldName(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x3d

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 4248
    invoke-virtual {p0, v1}, Lcom/ibm/icu/util/Calendar;->isSet(I)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    aget v3, v3, v1

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_1
    move-object v3, v2

    :goto_2
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    const/16 v1, 0x5d

    .line 4250
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 4251
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected validateField(I)V
    .locals 3

    const/4 v0, 0x5

    const/4 v1, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x6

    if-eq p1, v0, :cond_2

    const/16 v0, 0x8

    if-eq p1, v0, :cond_0

    .line 4800
    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->getMinimum(I)I

    move-result v0

    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->getMaximum(I)I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lcom/ibm/icu/util/Calendar;->validateField(III)V

    goto :goto_0

    .line 4794
    :cond_0
    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v0

    if-eqz v0, :cond_1

    .line 4797
    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->getMinimum(I)I

    move-result v0

    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->getMaximum(I)I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lcom/ibm/icu/util/Calendar;->validateField(III)V

    goto :goto_0

    .line 4795
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "DAY_OF_WEEK_IN_MONTH cannot be zero"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 4790
    :cond_2
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->handleGetExtendedYear()I

    move-result v0

    .line 4791
    invoke-virtual {p0, v0}, Lcom/ibm/icu/util/Calendar;->handleGetYearLength(I)I

    move-result v0

    invoke-virtual {p0, p1, v1, v0}, Lcom/ibm/icu/util/Calendar;->validateField(III)V

    goto :goto_0

    .line 4786
    :cond_3
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->handleGetExtendedYear()I

    move-result v0

    const/4 v2, 0x2

    .line 4787
    invoke-virtual {p0, v2}, Lcom/ibm/icu/util/Calendar;->internalGet(I)I

    move-result v2

    invoke-virtual {p0, v0, v2}, Lcom/ibm/icu/util/Calendar;->handleGetMonthLength(II)I

    move-result v0

    invoke-virtual {p0, p1, v1, v0}, Lcom/ibm/icu/util/Calendar;->validateField(III)V

    :goto_0
    return-void
.end method

.method protected final validateField(III)V
    .locals 3

    .line 4814
    iget-object v0, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    aget v0, v0, p1

    if-lt v0, p2, :cond_0

    if-gt v0, p3, :cond_0

    return-void

    .line 4816
    :cond_0
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/Calendar;->fieldName(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x3d

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", valid range="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ".."

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method protected validateFields()V
    .locals 3

    const/4 v0, 0x0

    .line 4767
    :goto_0
    iget-object v1, p0, Lcom/ibm/icu/util/Calendar;->fields:[I

    array-length v1, v1

    if-ge v0, v1, :cond_1

    .line 4768
    iget-object v1, p0, Lcom/ibm/icu/util/Calendar;->stamp:[I

    aget v1, v1, v0

    const/4 v2, 0x2

    if-lt v1, v2, :cond_0

    .line 4769
    invoke-virtual {p0, v0}, Lcom/ibm/icu/util/Calendar;->validateField(I)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method protected final weekNumber(II)I
    .locals 0

    .line 3612
    invoke-virtual {p0, p1, p1, p2}, Lcom/ibm/icu/util/Calendar;->weekNumber(III)I

    move-result p1

    return p1
.end method

.method protected weekNumber(III)I
    .locals 1

    .line 3564
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getFirstDayOfWeek()I

    move-result v0

    sub-int/2addr p3, v0

    sub-int/2addr p3, p2

    add-int/lit8 p3, p3, 0x1

    rem-int/lit8 p3, p3, 0x7

    if-gez p3, :cond_0

    add-int/lit8 p3, p3, 0x7

    :cond_0
    add-int/2addr p1, p3

    add-int/lit8 p1, p1, -0x1

    .line 3570
    div-int/lit8 p1, p1, 0x7

    rsub-int/lit8 p2, p3, 0x7

    .line 3575
    invoke-virtual {p0}, Lcom/ibm/icu/util/Calendar;->getMinimalDaysInFirstWeek()I

    move-result p3

    if-lt p2, p3, :cond_1

    add-int/lit8 p1, p1, 0x1

    :cond_1
    return p1
.end method
