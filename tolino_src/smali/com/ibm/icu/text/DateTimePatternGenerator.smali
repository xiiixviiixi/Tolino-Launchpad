.class public Lcom/ibm/icu/text/DateTimePatternGenerator;
.super Ljava/lang/Object;
.source "DateTimePatternGenerator.java"

# interfaces
.implements Lcom/ibm/icu/util/Freezable;
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;,
        Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;,
        Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;,
        Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithMatcher;,
        Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;,
        Lcom/ibm/icu/text/DateTimePatternGenerator$VariableField;,
        Lcom/ibm/icu/text/DateTimePatternGenerator$PatternInfo;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/ibm/icu/util/Freezable<",
        "Lcom/ibm/icu/text/DateTimePatternGenerator;",
        ">;",
        "Ljava/lang/Cloneable;"
    }
.end annotation


# static fields
.field private static CANONICAL_ITEMS:[Ljava/lang/String; = null

.field private static CANONICAL_SET:Ljava/util/Set; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static CLDR_FIELD_APPEND:[Ljava/lang/String; = null

.field private static CLDR_FIELD_NAME:[Ljava/lang/String; = null

.field private static final DATE_MASK:I = 0x3ff

.field public static final DAY:I = 0x7

.field public static final DAYPERIOD:I = 0xa

.field public static final DAY_OF_WEEK_IN_MONTH:I = 0x9

.field public static final DAY_OF_YEAR:I = 0x8

.field private static final DELTA:I = 0x10

.field private static DTPNG_CACHE:Lcom/ibm/icu/impl/ICUCache; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/ibm/icu/impl/ICUCache<",
            "Ljava/lang/String;",
            "Lcom/ibm/icu/text/DateTimePatternGenerator;",
            ">;"
        }
    .end annotation
.end field

.field public static final ERA:I = 0x0

.field private static final EXTRA_FIELD:I = 0x10000

.field private static FIELD_NAME:[Ljava/lang/String; = null

.field private static final FRACTIONAL_MASK:I = 0x4000

.field public static final FRACTIONAL_SECOND:I = 0xe

.field public static final HOUR:I = 0xb

.field private static final LONG:I = -0x103

.field public static final MATCH_ALL_FIELDS_LENGTH:I = 0xffff

.field public static final MATCH_HOUR_FIELD_LENGTH:I = 0x800

.field public static final MATCH_MINUTE_FIELD_LENGTH:I = 0x1000

.field public static final MATCH_NO_OPTIONS:I = 0x0

.field public static final MATCH_SECOND_FIELD_LENGTH:I = 0x2000

.field public static final MINUTE:I = 0xc

.field private static final MISSING_FIELD:I = 0x1000

.field public static final MONTH:I = 0x3

.field private static final NARROW:I = -0x101

.field private static final NONE:I = 0x0

.field private static final NUMERIC:I = 0x100

.field public static final QUARTER:I = 0x2

.field public static final SECOND:I = 0xd

.field private static final SECOND_AND_FRACTIONAL_MASK:I = 0x6000

.field private static final SHORT:I = -0x102

.field private static final TIME_MASK:I = 0xfc00

.field public static final TYPE_LIMIT:I = 0x10

.field public static final WEEKDAY:I = 0x6

.field public static final WEEK_OF_MONTH:I = 0x5

.field public static final WEEK_OF_YEAR:I = 0x4

.field public static final YEAR:I = 0x1

.field public static final ZONE:I = 0xf

.field private static types:[[I


# instance fields
.field private transient _distanceInfo:Lcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;

.field private appendItemFormats:[Ljava/lang/String;

.field private appendItemNames:[Ljava/lang/String;

.field private basePattern_pattern:Ljava/util/TreeMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeMap<",
            "Ljava/lang/String;",
            "Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;",
            ">;"
        }
    .end annotation
.end field

.field private cldrAvailableFormatKeys:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private transient current:Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

.field private dateTimeFormat:Ljava/lang/String;

.field private decimal:Ljava/lang/String;

.field private defaultHourFormatChar:C

.field private transient fp:Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

.field private frozen:Z

.field private skeleton2pattern:Ljava/util/TreeMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeMap<",
            "Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;",
            "Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 17

    .line 1528
    new-instance v0, Lcom/ibm/icu/impl/SimpleCache;

    invoke-direct {v0}, Lcom/ibm/icu/impl/SimpleCache;-><init>()V

    sput-object v0, Lcom/ibm/icu/text/DateTimePatternGenerator;->DTPNG_CACHE:Lcom/ibm/icu/impl/ICUCache;

    const-string v1, "Era"

    const-string v2, "Year"

    const-string v3, "Quarter"

    const-string v4, "Month"

    const-string v5, "Week"

    const-string v6, "*"

    const-string v7, "Day-Of-Week"

    const-string v8, "Day"

    const-string v9, "*"

    const-string v10, "*"

    const-string v11, "*"

    const-string v12, "Hour"

    const-string v13, "Minute"

    const-string v14, "Second"

    const-string v15, "*"

    const-string v16, "Timezone"

    .line 1768
    filled-new-array/range {v1 .. v16}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ibm/icu/text/DateTimePatternGenerator;->CLDR_FIELD_APPEND:[Ljava/lang/String;

    const-string v1, "era"

    const-string/jumbo v2, "year"

    const-string v3, "*"

    const-string v4, "month"

    const-string/jumbo v5, "week"

    const-string v6, "*"

    const-string/jumbo v7, "weekday"

    const-string v8, "day"

    const-string v9, "*"

    const-string v10, "*"

    const-string v11, "dayperiod"

    const-string v12, "hour"

    const-string v13, "minute"

    const-string v14, "second"

    const-string v15, "*"

    const-string/jumbo v16, "zone"

    .line 1774
    filled-new-array/range {v1 .. v16}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ibm/icu/text/DateTimePatternGenerator;->CLDR_FIELD_NAME:[Ljava/lang/String;

    const-string v1, "Era"

    const-string v2, "Year"

    const-string v3, "Quarter"

    const-string v4, "Month"

    const-string v5, "Week_in_Year"

    const-string v6, "Week_in_Month"

    const-string v7, "Weekday"

    const-string v8, "Day"

    const-string v9, "Day_Of_Year"

    const-string v10, "Day_of_Week_in_Month"

    const-string v11, "Dayperiod"

    const-string v12, "Hour"

    const-string v13, "Minute"

    const-string v14, "Second"

    const-string v15, "Fractional_Second"

    const-string v16, "Zone"

    .line 1780
    filled-new-array/range {v1 .. v16}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ibm/icu/text/DateTimePatternGenerator;->FIELD_NAME:[Ljava/lang/String;

    const-string v1, "G"

    const-string/jumbo v2, "y"

    const-string v3, "Q"

    const-string v4, "M"

    const-string/jumbo v5, "w"

    const-string v6, "W"

    const-string v7, "E"

    const-string v8, "d"

    const-string v9, "D"

    const-string v10, "F"

    const-string v11, "H"

    const-string v12, "m"

    const-string v13, "s"

    const-string v14, "S"

    const-string/jumbo v15, "v"

    .line 1787
    filled-new-array/range {v1 .. v15}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ibm/icu/text/DateTimePatternGenerator;->CANONICAL_ITEMS:[Ljava/lang/String;

    .line 1793
    new-instance v0, Ljava/util/HashSet;

    sget-object v1, Lcom/ibm/icu/text/DateTimePatternGenerator;->CANONICAL_ITEMS:[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/ibm/icu/text/DateTimePatternGenerator;->CANONICAL_SET:Ljava/util/Set;

    const/16 v0, 0x36

    new-array v0, v0, [[I

    const/4 v1, 0x5

    new-array v2, v1, [I

    .line 1852
    fill-array-data v2, :array_0

    const/4 v3, 0x0

    aput-object v2, v0, v3

    const/4 v2, 0x4

    new-array v3, v2, [I

    fill-array-data v3, :array_1

    const/4 v4, 0x1

    aput-object v3, v0, v4

    new-array v3, v1, [I

    fill-array-data v3, :array_2

    const/4 v4, 0x2

    aput-object v3, v0, v4

    new-array v3, v1, [I

    fill-array-data v3, :array_3

    const/4 v4, 0x3

    aput-object v3, v0, v4

    new-array v3, v1, [I

    fill-array-data v3, :array_4

    aput-object v3, v0, v2

    new-array v3, v1, [I

    fill-array-data v3, :array_5

    aput-object v3, v0, v1

    new-array v3, v2, [I

    fill-array-data v3, :array_6

    const/4 v4, 0x6

    aput-object v3, v0, v4

    new-array v3, v2, [I

    fill-array-data v3, :array_7

    const/4 v4, 0x7

    aput-object v3, v0, v4

    new-array v3, v1, [I

    fill-array-data v3, :array_8

    const/16 v4, 0x8

    aput-object v3, v0, v4

    new-array v3, v2, [I

    fill-array-data v3, :array_9

    const/16 v4, 0x9

    aput-object v3, v0, v4

    new-array v3, v2, [I

    fill-array-data v3, :array_a

    const/16 v4, 0xa

    aput-object v3, v0, v4

    new-array v3, v1, [I

    fill-array-data v3, :array_b

    const/16 v4, 0xb

    aput-object v3, v0, v4

    new-array v3, v2, [I

    fill-array-data v3, :array_c

    const/16 v4, 0xc

    aput-object v3, v0, v4

    new-array v3, v2, [I

    fill-array-data v3, :array_d

    const/16 v4, 0xd

    aput-object v3, v0, v4

    new-array v3, v2, [I

    fill-array-data v3, :array_e

    const/16 v4, 0xe

    aput-object v3, v0, v4

    new-array v3, v1, [I

    fill-array-data v3, :array_f

    const/16 v4, 0xf

    aput-object v3, v0, v4

    new-array v3, v2, [I

    fill-array-data v3, :array_10

    const/16 v4, 0x10

    aput-object v3, v0, v4

    new-array v3, v2, [I

    fill-array-data v3, :array_11

    const/16 v4, 0x11

    aput-object v3, v0, v4

    new-array v3, v2, [I

    fill-array-data v3, :array_12

    const/16 v4, 0x12

    aput-object v3, v0, v4

    new-array v3, v1, [I

    fill-array-data v3, :array_13

    const/16 v4, 0x13

    aput-object v3, v0, v4

    new-array v3, v1, [I

    fill-array-data v3, :array_14

    const/16 v4, 0x14

    aput-object v3, v0, v4

    new-array v3, v2, [I

    fill-array-data v3, :array_15

    const/16 v4, 0x15

    aput-object v3, v0, v4

    new-array v3, v1, [I

    fill-array-data v3, :array_16

    const/16 v4, 0x16

    aput-object v3, v0, v4

    new-array v3, v2, [I

    fill-array-data v3, :array_17

    const/16 v4, 0x17

    aput-object v3, v0, v4

    new-array v3, v2, [I

    fill-array-data v3, :array_18

    const/16 v4, 0x18

    aput-object v3, v0, v4

    new-array v3, v1, [I

    fill-array-data v3, :array_19

    const/16 v4, 0x19

    aput-object v3, v0, v4

    new-array v3, v2, [I

    fill-array-data v3, :array_1a

    const/16 v4, 0x1a

    aput-object v3, v0, v4

    new-array v3, v2, [I

    fill-array-data v3, :array_1b

    const/16 v4, 0x1b

    aput-object v3, v0, v4

    new-array v3, v2, [I

    fill-array-data v3, :array_1c

    const/16 v4, 0x1c

    aput-object v3, v0, v4

    new-array v3, v1, [I

    fill-array-data v3, :array_1d

    const/16 v4, 0x1d

    aput-object v3, v0, v4

    new-array v3, v2, [I

    fill-array-data v3, :array_1e

    const/16 v4, 0x1e

    aput-object v3, v0, v4

    new-array v3, v2, [I

    fill-array-data v3, :array_1f

    const/16 v4, 0x1f

    aput-object v3, v0, v4

    new-array v3, v2, [I

    fill-array-data v3, :array_20

    const/16 v4, 0x20

    aput-object v3, v0, v4

    new-array v3, v1, [I

    fill-array-data v3, :array_21

    const/16 v4, 0x21

    aput-object v3, v0, v4

    new-array v3, v1, [I

    fill-array-data v3, :array_22

    const/16 v4, 0x22

    aput-object v3, v0, v4

    new-array v3, v2, [I

    fill-array-data v3, :array_23

    const/16 v4, 0x23

    aput-object v3, v0, v4

    new-array v3, v1, [I

    fill-array-data v3, :array_24

    const/16 v4, 0x24

    aput-object v3, v0, v4

    new-array v3, v2, [I

    fill-array-data v3, :array_25

    const/16 v4, 0x25

    aput-object v3, v0, v4

    new-array v3, v1, [I

    fill-array-data v3, :array_26

    const/16 v4, 0x26

    aput-object v3, v0, v4

    new-array v3, v1, [I

    fill-array-data v3, :array_27

    const/16 v4, 0x27

    aput-object v3, v0, v4

    new-array v3, v1, [I

    fill-array-data v3, :array_28

    const/16 v4, 0x28

    aput-object v3, v0, v4

    new-array v3, v1, [I

    fill-array-data v3, :array_29

    const/16 v4, 0x29

    aput-object v3, v0, v4

    new-array v3, v1, [I

    fill-array-data v3, :array_2a

    const/16 v4, 0x2a

    aput-object v3, v0, v4

    new-array v3, v1, [I

    fill-array-data v3, :array_2b

    const/16 v4, 0x2b

    aput-object v3, v0, v4

    new-array v3, v1, [I

    fill-array-data v3, :array_2c

    const/16 v4, 0x2c

    aput-object v3, v0, v4

    new-array v3, v1, [I

    fill-array-data v3, :array_2d

    const/16 v4, 0x2d

    aput-object v3, v0, v4

    new-array v3, v2, [I

    fill-array-data v3, :array_2e

    const/16 v4, 0x2e

    aput-object v3, v0, v4

    new-array v3, v2, [I

    fill-array-data v3, :array_2f

    const/16 v4, 0x2f

    aput-object v3, v0, v4

    new-array v3, v1, [I

    fill-array-data v3, :array_30

    const/16 v4, 0x30

    aput-object v3, v0, v4

    new-array v3, v2, [I

    fill-array-data v3, :array_31

    const/16 v4, 0x31

    aput-object v3, v0, v4

    new-array v3, v1, [I

    fill-array-data v3, :array_32

    const/16 v4, 0x32

    aput-object v3, v0, v4

    new-array v3, v2, [I

    fill-array-data v3, :array_33

    const/16 v4, 0x33

    aput-object v3, v0, v4

    new-array v1, v1, [I

    fill-array-data v1, :array_34

    const/16 v3, 0x34

    aput-object v1, v0, v3

    new-array v1, v2, [I

    fill-array-data v1, :array_35

    const/16 v2, 0x35

    aput-object v1, v0, v2

    sput-object v0, Lcom/ibm/icu/text/DateTimePatternGenerator;->types:[[I

    return-void

    :array_0
    .array-data 4
        0x47
        0x0
        -0x102
        0x1
        0x3
    .end array-data

    :array_1
    .array-data 4
        0x47
        0x0
        -0x103
        0x4
    .end array-data

    :array_2
    .array-data 4
        0x79
        0x1
        0x100
        0x1
        0x14
    .end array-data

    :array_3
    .array-data 4
        0x59
        0x1
        0x110
        0x1
        0x14
    .end array-data

    :array_4
    .array-data 4
        0x75
        0x1
        0x120
        0x1
        0x14
    .end array-data

    :array_5
    .array-data 4
        0x51
        0x2
        0x100
        0x1
        0x2
    .end array-data

    :array_6
    .array-data 4
        0x51
        0x2
        -0x102
        0x3
    .end array-data

    :array_7
    .array-data 4
        0x51
        0x2
        -0x103
        0x4
    .end array-data

    :array_8
    .array-data 4
        0x71
        0x2
        0x110
        0x1
        0x2
    .end array-data

    :array_9
    .array-data 4
        0x71
        0x2
        -0xf2
        0x3
    .end array-data

    :array_a
    .array-data 4
        0x71
        0x2
        -0xf3
        0x4
    .end array-data

    :array_b
    .array-data 4
        0x4d
        0x3
        0x100
        0x1
        0x2
    .end array-data

    :array_c
    .array-data 4
        0x4d
        0x3
        -0x102
        0x3
    .end array-data

    :array_d
    .array-data 4
        0x4d
        0x3
        -0x103
        0x4
    .end array-data

    :array_e
    .array-data 4
        0x4d
        0x3
        -0x101
        0x5
    .end array-data

    :array_f
    .array-data 4
        0x4c
        0x3
        0x110
        0x1
        0x2
    .end array-data

    :array_10
    .array-data 4
        0x4c
        0x3
        -0x112
        0x3
    .end array-data

    :array_11
    .array-data 4
        0x4c
        0x3
        -0x113
        0x4
    .end array-data

    :array_12
    .array-data 4
        0x4c
        0x3
        -0x111
        0x5
    .end array-data

    :array_13
    .array-data 4
        0x6c
        0x3
        0x110
        0x1
        0x1
    .end array-data

    :array_14
    .array-data 4
        0x77
        0x4
        0x100
        0x1
        0x2
    .end array-data

    :array_15
    .array-data 4
        0x57
        0x5
        0x110
        0x1
    .end array-data

    :array_16
    .array-data 4
        0x45
        0x6
        -0x102
        0x1
        0x3
    .end array-data

    :array_17
    .array-data 4
        0x45
        0x6
        -0x103
        0x4
    .end array-data

    :array_18
    .array-data 4
        0x45
        0x6
        -0x101
        0x5
    .end array-data

    :array_19
    .array-data 4
        0x63
        0x6
        0x120
        0x1
        0x2
    .end array-data

    :array_1a
    .array-data 4
        0x63
        0x6
        -0x122
        0x3
    .end array-data

    :array_1b
    .array-data 4
        0x63
        0x6
        -0x123
        0x4
    .end array-data

    :array_1c
    .array-data 4
        0x63
        0x6
        -0x121
        0x5
    .end array-data

    :array_1d
    .array-data 4
        0x65
        0x6
        0x110
        0x1
        0x2
    .end array-data

    :array_1e
    .array-data 4
        0x65
        0x6
        -0x112
        0x3
    .end array-data

    :array_1f
    .array-data 4
        0x65
        0x6
        -0x113
        0x4
    .end array-data

    :array_20
    .array-data 4
        0x65
        0x6
        -0x111
        0x5
    .end array-data

    :array_21
    .array-data 4
        0x64
        0x7
        0x100
        0x1
        0x2
    .end array-data

    :array_22
    .array-data 4
        0x44
        0x8
        0x110
        0x1
        0x3
    .end array-data

    :array_23
    .array-data 4
        0x46
        0x9
        0x120
        0x1
    .end array-data

    :array_24
    .array-data 4
        0x67
        0x7
        0x130
        0x1
        0x14
    .end array-data

    :array_25
    .array-data 4
        0x61
        0xa
        -0x102
        0x1
    .end array-data

    :array_26
    .array-data 4
        0x48
        0xb
        0x1a0
        0x1
        0x2
    .end array-data

    :array_27
    .array-data 4
        0x6b
        0xb
        0x1b0
        0x1
        0x2
    .end array-data

    :array_28
    .array-data 4
        0x68
        0xb
        0x100
        0x1
        0x2
    .end array-data

    :array_29
    .array-data 4
        0x4b
        0xb
        0x110
        0x1
        0x2
    .end array-data

    :array_2a
    .array-data 4
        0x6d
        0xc
        0x100
        0x1
        0x2
    .end array-data

    :array_2b
    .array-data 4
        0x73
        0xd
        0x100
        0x1
        0x2
    .end array-data

    :array_2c
    .array-data 4
        0x53
        0xe
        0x110
        0x1
        0x3e8
    .end array-data

    :array_2d
    .array-data 4
        0x41
        0xd
        0x120
        0x1
        0x3e8
    .end array-data

    :array_2e
    .array-data 4
        0x76
        0xf
        -0x122
        0x1
    .end array-data

    :array_2f
    .array-data 4
        0x76
        0xf
        -0x123
        0x4
    .end array-data

    :array_30
    .array-data 4
        0x7a
        0xf
        -0x102
        0x1
        0x3
    .end array-data

    :array_31
    .array-data 4
        0x7a
        0xf
        -0x103
        0x4
    .end array-data

    :array_32
    .array-data 4
        0x5a
        0xf
        -0x112
        0x1
        0x3
    .end array-data

    :array_33
    .array-data 4
        0x5a
        0xf
        -0x113
        0x4
    .end array-data

    :array_34
    .array-data 4
        0x56
        0xf
        -0x112
        0x1
        0x3
    .end array-data

    :array_35
    .array-data 4
        0x56
        0xf
        -0x113
        0x4
    .end array-data
.end method

.method protected constructor <init>()V
    .locals 6

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1503
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->skeleton2pattern:Ljava/util/TreeMap;

    .line 1504
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->basePattern_pattern:Ljava/util/TreeMap;

    const-string v0, "?"

    .line 1505
    iput-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->decimal:Ljava/lang/String;

    const-string/jumbo v0, "{1} {0}"

    .line 1506
    iput-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->dateTimeFormat:Ljava/lang/String;

    const/16 v0, 0x10

    new-array v1, v0, [Ljava/lang/String;

    .line 1507
    iput-object v1, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->appendItemFormats:[Ljava/lang/String;

    new-array v1, v0, [Ljava/lang/String;

    .line 1508
    iput-object v1, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->appendItemNames:[Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 1511
    iget-object v3, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->appendItemFormats:[Ljava/lang/String;

    const-string/jumbo v4, "{0} \u251c{2}: {1}\u2524"

    aput-object v4, v3, v2

    .line 1512
    iget-object v3, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->appendItemNames:[Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "F"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const/16 v0, 0x48

    .line 1515
    iput-char v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->defaultHourFormatChar:C

    .line 1518
    iput-boolean v1, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->frozen:Z

    .line 1520
    new-instance v0, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;-><init>(Lcom/ibm/icu/text/DateTimePatternGenerator$1;)V

    iput-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->current:Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    .line 1521
    new-instance v0, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-direct {v0}, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->fp:Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    .line 1522
    new-instance v0, Lcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;

    invoke-direct {v0, v1}, Lcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;-><init>(Lcom/ibm/icu/text/DateTimePatternGenerator$1;)V

    iput-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->_distanceInfo:Lcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;

    .line 1611
    invoke-direct {p0}, Lcom/ibm/icu/text/DateTimePatternGenerator;->complete()V

    .line 1794
    new-instance v0, Ljava/util/HashSet;

    const/16 v1, 0x14

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    iput-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->cldrAvailableFormatKeys:Ljava/util/Set;

    return-void
.end method

.method static synthetic access$300(Ljava/lang/String;Z)I
    .locals 0

    .line 88
    invoke-static {p0, p1}, Lcom/ibm/icu/text/DateTimePatternGenerator;->getCanonicalIndex(Ljava/lang/String;Z)I

    move-result p0

    return p0
.end method

.method static synthetic access$400()[[I
    .locals 1

    .line 88
    sget-object v0, Lcom/ibm/icu/text/DateTimePatternGenerator;->types:[[I

    return-object v0
.end method

.method static synthetic access$500()[Ljava/lang/String;
    .locals 1

    .line 88
    sget-object v0, Lcom/ibm/icu/text/DateTimePatternGenerator;->CANONICAL_ITEMS:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$900(I)Ljava/lang/String;
    .locals 0

    .line 88
    invoke-static {p0}, Lcom/ibm/icu/text/DateTimePatternGenerator;->showMask(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private addPatternWithSkeleton(Ljava/lang/String;Ljava/lang/String;ZLcom/ibm/icu/text/DateTimePatternGenerator$PatternInfo;)Lcom/ibm/icu/text/DateTimePatternGenerator;
    .locals 6

    .line 499
    invoke-direct {p0}, Lcom/ibm/icu/text/DateTimePatternGenerator;->checkFrozen()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    if-nez p2, :cond_0

    .line 502
    new-instance v2, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    invoke-direct {v2, v0}, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;-><init>(Lcom/ibm/icu/text/DateTimePatternGenerator$1;)V

    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->fp:Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-virtual {v2, p1, v0, v1}, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;->set(Ljava/lang/String;Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;Z)Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    move-result-object v0

    goto :goto_0

    .line 504
    :cond_0
    new-instance v2, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    invoke-direct {v2, v0}, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;-><init>(Lcom/ibm/icu/text/DateTimePatternGenerator$1;)V

    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->fp:Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-virtual {v2, p2, v0, v1}, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;->set(Ljava/lang/String;Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;Z)Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    move-result-object v0

    .line 506
    :goto_0
    invoke-virtual {v0}, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;->getBasePattern()Ljava/lang/String;

    move-result-object v2

    .line 507
    iget-object v3, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->basePattern_pattern:Ljava/util/TreeMap;

    invoke-virtual {v3, v2}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;

    const/4 v4, 0x1

    if-eqz v3, :cond_2

    .line 509
    iput v4, p4, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternInfo;->status:I

    .line 510
    iget-object v5, v3, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;->pattern:Ljava/lang/String;

    iput-object v5, p4, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternInfo;->conflictingPattern:Ljava/lang/String;

    if-eqz p3, :cond_1

    if-eqz p2, :cond_2

    .line 511
    iget-boolean v3, v3, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;->skeletonWasSpecified:Z

    if-eqz v3, :cond_2

    :cond_1
    return-object p0

    .line 513
    :cond_2
    iget-object v3, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->skeleton2pattern:Ljava/util/TreeMap;

    invoke-virtual {v3, v0}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;

    if-eqz v3, :cond_4

    const/4 v5, 0x2

    .line 515
    iput v5, p4, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternInfo;->status:I

    .line 516
    iget-object v5, v3, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;->pattern:Ljava/lang/String;

    iput-object v5, p4, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternInfo;->conflictingPattern:Ljava/lang/String;

    if-eqz p3, :cond_3

    if-eqz p2, :cond_4

    .line 517
    iget-boolean p3, v3, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;->skeletonWasSpecified:Z

    if-eqz p3, :cond_4

    :cond_3
    return-object p0

    .line 519
    :cond_4
    iput v1, p4, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternInfo;->status:I

    const-string p3, ""

    .line 520
    iput-object p3, p4, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternInfo;->conflictingPattern:Ljava/lang/String;

    .line 521
    new-instance p3, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;

    if-eqz p2, :cond_5

    const/4 v1, 0x1

    :cond_5
    invoke-direct {p3, p1, v1}, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;-><init>(Ljava/lang/String;Z)V

    .line 522
    iget-object p1, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->skeleton2pattern:Ljava/util/TreeMap;

    invoke-virtual {p1, v0, p3}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 523
    iget-object p1, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->basePattern_pattern:Ljava/util/TreeMap;

    invoke-virtual {p1, v2, p3}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method private adjustFieldTypes(Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithMatcher;Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;ZI)Ljava/lang/String;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p4

    .line 1655
    iget-object v3, v0, Lcom/ibm/icu/text/DateTimePatternGenerator;->fp:Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    iget-object v4, v1, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithMatcher;->pattern:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->set(Ljava/lang/String;)Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    .line 1656
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 1657
    iget-object v4, v0, Lcom/ibm/icu/text/DateTimePatternGenerator;->fp:Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-virtual {v4}, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->getItems()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_c

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 1658
    instance-of v6, v5, Ljava/lang/String;

    if-eqz v6, :cond_0

    .line 1659
    iget-object v6, v0, Lcom/ibm/icu/text/DateTimePatternGenerator;->fp:Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v6, v5}, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->quoteLiteral(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1661
    :cond_0
    check-cast v5, Lcom/ibm/icu/text/DateTimePatternGenerator$VariableField;

    .line 1662
    invoke-virtual {v5}, Lcom/ibm/icu/text/DateTimePatternGenerator$VariableField;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1668
    invoke-virtual {v5}, Lcom/ibm/icu/text/DateTimePatternGenerator$VariableField;->getType()I

    move-result v7

    const/16 v8, 0xd

    if-eqz p3, :cond_1

    if-ne v7, v8, :cond_1

    .line 1671
    invoke-static/range {p2 .. p2}, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;->access$600(Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;)[Ljava/lang/String;

    move-result-object v5

    const/16 v7, 0xe

    aget-object v5, v5, v7

    .line 1672
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/ibm/icu/text/DateTimePatternGenerator;->decimal:Ljava/lang/String;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto/16 :goto_4

    .line 1673
    :cond_1
    invoke-static/range {p2 .. p2}, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;->access$700(Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;)[I

    move-result-object v9

    aget v9, v9, v7

    if-eqz v9, :cond_b

    .line 1698
    invoke-static/range {p2 .. p2}, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;->access$600(Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;)[Ljava/lang/String;

    move-result-object v9

    aget-object v9, v9, v7

    .line 1699
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    const/4 v11, 0x0

    .line 1700
    invoke-virtual {v9, v11}, Ljava/lang/String;->charAt(I)C

    move-result v12

    const/16 v13, 0x45

    const/4 v14, 0x3

    if-ne v12, v13, :cond_2

    if-ge v10, v14, :cond_2

    const/4 v10, 0x3

    .line 1704
    :cond_2
    iget-object v12, v1, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithMatcher;->matcherWithSkeleton:Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    const/16 v13, 0xb

    if-ne v7, v13, :cond_3

    and-int/lit16 v15, v2, 0x800

    if-eqz v15, :cond_5

    :cond_3
    const/16 v15, 0xc

    if-ne v7, v15, :cond_4

    and-int/lit16 v15, v2, 0x1000

    if-eqz v15, :cond_5

    :cond_4
    if-ne v7, v8, :cond_6

    and-int/lit16 v8, v2, 0x2000

    if-nez v8, :cond_6

    .line 1708
    :cond_5
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v10

    goto :goto_1

    :cond_6
    if-eqz v12, :cond_9

    .line 1710
    invoke-virtual {v12, v7}, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;->origStringForField(I)Ljava/lang/String;

    move-result-object v8

    .line 1711
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    .line 1712
    invoke-virtual {v5}, Lcom/ibm/icu/text/DateTimePatternGenerator$VariableField;->isNumeric()Z

    move-result v5

    .line 1713
    invoke-virtual {v12, v7}, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;->fieldIsNumeric(I)Z

    move-result v12

    if-eq v8, v10, :cond_8

    if-eqz v5, :cond_7

    if-eqz v12, :cond_8

    :cond_7
    if-eqz v12, :cond_9

    if-nez v5, :cond_9

    .line 1716
    :cond_8
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v10

    :cond_9
    :goto_1
    if-eq v7, v13, :cond_a

    if-eq v7, v14, :cond_a

    const/4 v5, 0x6

    if-eq v7, v5, :cond_a

    .line 1719
    invoke-virtual {v9, v11}, Ljava/lang/String;->charAt(I)C

    move-result v5

    goto :goto_2

    :cond_a
    invoke-virtual {v6, v11}, Ljava/lang/String;->charAt(I)C

    move-result v5

    :goto_2
    const-string v6, ""

    :goto_3
    if-lez v10, :cond_b

    .line 1721
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v10, v10, -0x1

    goto :goto_3

    .line 1723
    :cond_b
    :goto_4
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_0

    .line 1727
    :cond_c
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private checkFrozen()V
    .locals 2

    .line 1531
    invoke-virtual {p0}, Lcom/ibm/icu/text/DateTimePatternGenerator;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1532
    :cond_0
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Attempt to modify frozen object"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private complete()V
    .locals 5

    .line 1602
    new-instance v0, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternInfo;

    invoke-direct {v0}, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternInfo;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 1604
    :goto_0
    sget-object v3, Lcom/ibm/icu/text/DateTimePatternGenerator;->CANONICAL_ITEMS:[Ljava/lang/String;

    array-length v4, v3

    if-ge v2, v4, :cond_0

    .line 1606
    aget-object v3, v3, v2

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3, v1, v0}, Lcom/ibm/icu/text/DateTimePatternGenerator;->addPattern(Ljava/lang/String;ZLcom/ibm/icu/text/DateTimePatternGenerator$PatternInfo;)Lcom/ibm/icu/text/DateTimePatternGenerator;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private getAppendFormat(I)Ljava/lang/String;
    .locals 1

    .line 1573
    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->appendItemFormats:[Ljava/lang/String;

    aget-object p1, v0, p1

    return-object p1
.end method

.method private static getAppendFormatNumber(Ljava/lang/String;)I
    .locals 3

    const/4 v0, 0x0

    .line 349
    :goto_0
    sget-object v1, Lcom/ibm/icu/text/DateTimePatternGenerator;->CLDR_FIELD_APPEND:[Ljava/lang/String;

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 350
    aget-object v1, v1, v0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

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

.method private getAppendName(I)Ljava/lang/String;
    .locals 3

    .line 1570
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->appendItemNames:[Ljava/lang/String;

    aget-object p1, v2, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getBestAppending(Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;ILcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;I)Ljava/lang/String;
    .locals 8

    if-eqz p2, :cond_1

    .line 1543
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/ibm/icu/text/DateTimePatternGenerator;->getBestRaw(Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;ILcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;)Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithMatcher;

    move-result-object v0

    const/4 v1, 0x0

    .line 1544
    invoke-direct {p0, v0, p1, v1, p5}, Lcom/ibm/icu/text/DateTimePatternGenerator;->adjustFieldTypes(Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithMatcher;Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;ZI)Ljava/lang/String;

    move-result-object v2

    .line 1546
    :goto_0
    iget v3, p3, Lcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;->missingFieldMask:I

    if-eqz v3, :cond_2

    .line 1550
    iget v3, p3, Lcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;->missingFieldMask:I

    const/16 v4, 0x6000

    and-int/2addr v3, v4

    const/16 v5, 0x4000

    const/4 v6, 0x1

    if-ne v3, v5, :cond_0

    and-int/lit16 v3, p2, 0x6000

    if-ne v3, v4, :cond_0

    .line 1552
    iput-object v2, v0, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithMatcher;->pattern:Ljava/lang/String;

    .line 1553
    invoke-direct {p0, v0, p1, v6, p5}, Lcom/ibm/icu/text/DateTimePatternGenerator;->adjustFieldTypes(Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithMatcher;Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;ZI)Ljava/lang/String;

    move-result-object v2

    .line 1554
    iget v3, p3, Lcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;->missingFieldMask:I

    and-int/lit16 v3, v3, -0x4001

    iput v3, p3, Lcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;->missingFieldMask:I

    goto :goto_0

    .line 1558
    :cond_0
    iget v3, p3, Lcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;->missingFieldMask:I

    .line 1559
    iget v4, p3, Lcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;->missingFieldMask:I

    invoke-direct {p0, p1, v4, p3, p4}, Lcom/ibm/icu/text/DateTimePatternGenerator;->getBestRaw(Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;ILcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;)Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithMatcher;

    move-result-object v4

    .line 1560
    invoke-direct {p0, v4, p1, v1, p5}, Lcom/ibm/icu/text/DateTimePatternGenerator;->adjustFieldTypes(Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithMatcher;Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;ZI)Ljava/lang/String;

    move-result-object v4

    .line 1561
    iget v5, p3, Lcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;->missingFieldMask:I

    xor-int/lit8 v5, v5, -0x1

    and-int/2addr v3, v5

    .line 1562
    invoke-direct {p0, v3}, Lcom/ibm/icu/text/DateTimePatternGenerator;->getTopBitNumber(I)I

    move-result v3

    .line 1563
    invoke-direct {p0, v3}, Lcom/ibm/icu/text/DateTimePatternGenerator;->getAppendFormat(I)Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x3

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v2, v7, v1

    aput-object v4, v7, v6

    const/4 v2, 0x2

    invoke-direct {p0, v3}, Lcom/ibm/icu/text/DateTimePatternGenerator;->getAppendName(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v7, v2

    invoke-static {v5, v7}, Lcom/ibm/icu/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :cond_2
    return-object v2
.end method

.method private getBestPattern(Ljava/lang/String;Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;I)Ljava/lang/String;
    .locals 9

    const-string v0, "j"

    .line 404
    iget-char v1, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->defaultHourFormatChar:C

    invoke-static {v1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 407
    monitor-enter p0

    .line 408
    :try_start_0
    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->current:Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    iget-object v1, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->fp:Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;->set(Ljava/lang/String;Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;Z)Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    .line 409
    iget-object p1, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->current:Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    const/4 v0, -0x1

    iget-object v1, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->_distanceInfo:Lcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;

    invoke-direct {p0, p1, v0, v1, p2}, Lcom/ibm/icu/text/DateTimePatternGenerator;->getBestRaw(Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;ILcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;)Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithMatcher;

    move-result-object p1

    .line 410
    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->_distanceInfo:Lcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;

    iget v0, v0, Lcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;->missingFieldMask:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->_distanceInfo:Lcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;

    iget v0, v0, Lcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;->extraFieldMask:I

    if-nez v0, :cond_0

    .line 412
    iget-object p2, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->current:Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    invoke-direct {p0, p1, p2, v2, p3}, Lcom/ibm/icu/text/DateTimePatternGenerator;->adjustFieldTypes(Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithMatcher;Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;ZI)Ljava/lang/String;

    move-result-object p1

    monitor-exit p0

    return-object p1

    .line 414
    :cond_0
    iget-object p1, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->current:Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    invoke-virtual {p1}, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;->getFieldMask()I

    move-result p1

    .line 417
    iget-object v4, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->current:Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    and-int/lit16 v5, p1, 0x3ff

    iget-object v6, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->_distanceInfo:Lcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;

    move-object v3, p0

    move-object v7, p2

    move v8, p3

    invoke-direct/range {v3 .. v8}, Lcom/ibm/icu/text/DateTimePatternGenerator;->getBestAppending(Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;ILcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;I)Ljava/lang/String;

    move-result-object v0

    .line 418
    iget-object v4, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->current:Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    const v1, 0xfc00

    and-int v5, p1, v1

    iget-object v6, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->_distanceInfo:Lcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;

    move-object v3, p0

    move-object v7, p2

    move v8, p3

    invoke-direct/range {v3 .. v8}, Lcom/ibm/icu/text/DateTimePatternGenerator;->getBestAppending(Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;ILcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;I)Ljava/lang/String;

    move-result-object p1

    .line 419
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_2

    if-nez p1, :cond_1

    const-string p1, ""

    :cond_1
    return-object p1

    :cond_2
    if-nez p1, :cond_3

    return-object v0

    .line 423
    :cond_3
    invoke-virtual {p0}, Lcom/ibm/icu/text/DateTimePatternGenerator;->getDateTimeFormat()Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x2

    new-array p3, p3, [Ljava/lang/Object;

    aput-object p1, p3, v2

    const/4 p1, 0x1

    aput-object v0, p3, p1

    invoke-static {p2, p3}, Lcom/ibm/icu/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :catchall_0
    move-exception p1

    .line 419
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private getBestRaw(Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;ILcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;)Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithMatcher;
    .locals 8

    .line 1621
    new-instance v0, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithMatcher;

    const-string v1, ""

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithMatcher;-><init>(Ljava/lang/String;Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;)V

    .line 1622
    new-instance v1, Lcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;

    invoke-direct {v1, v2}, Lcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;-><init>(Lcom/ibm/icu/text/DateTimePatternGenerator$1;)V

    .line 1623
    iget-object v3, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->skeleton2pattern:Ljava/util/TreeMap;

    invoke-virtual {v3}, Ljava/util/TreeMap;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const v4, 0x7fffffff

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    .line 1624
    invoke-virtual {v5, p4}, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_0

    .line 1627
    :cond_1
    invoke-virtual {p1, v5, p2, v1}, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;->getDistance(Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;ILcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;)I

    move-result v6

    if-ge v6, v4, :cond_0

    .line 1632
    iget-object v4, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->skeleton2pattern:Ljava/util/TreeMap;

    invoke-virtual {v4, v5}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;

    .line 1633
    iget-object v7, v4, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;->pattern:Ljava/lang/String;

    iput-object v7, v0, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithMatcher;->pattern:Ljava/lang/String;

    .line 1636
    iget-boolean v4, v4, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;->skeletonWasSpecified:Z

    if-eqz v4, :cond_2

    .line 1637
    iput-object v5, v0, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithMatcher;->matcherWithSkeleton:Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    goto :goto_1

    .line 1639
    :cond_2
    iput-object v2, v0, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithMatcher;->matcherWithSkeleton:Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    .line 1641
    :goto_1
    invoke-virtual {p3, v1}, Lcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;->setTo(Lcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;)V

    if-nez v6, :cond_3

    goto :goto_2

    :cond_3
    move v4, v6

    goto :goto_0

    :cond_4
    :goto_2
    return-object v0
.end method

.method private static getCanonicalIndex(Ljava/lang/String;Z)I
    .locals 8

    .line 1829
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v2, 0x0

    .line 1833
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x1

    :goto_0
    if-ge v5, v0, :cond_2

    .line 1836
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-eq v6, v3, :cond_1

    return v1

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    const/4 v5, -0x1

    .line 1841
    :goto_1
    sget-object v6, Lcom/ibm/icu/text/DateTimePatternGenerator;->types:[[I

    array-length v7, v6

    if-ge p0, v7, :cond_6

    .line 1842
    aget-object v6, v6, p0

    .line 1843
    aget v7, v6, v2

    if-eq v7, v3, :cond_3

    goto :goto_3

    :cond_3
    const/4 v5, 0x3

    .line 1845
    aget v5, v6, v5

    if-le v5, v0, :cond_4

    goto :goto_2

    .line 1846
    :cond_4
    array-length v5, v6

    sub-int/2addr v5, v4

    aget v5, v6, v5

    if-ge v5, v0, :cond_5

    :goto_2
    move v5, p0

    :goto_3
    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    :cond_5
    return p0

    :cond_6
    if-eqz p1, :cond_7

    goto :goto_4

    :cond_7
    move v1, v5

    :goto_4
    return v1
.end method

.method public static getEmptyInstance()Lcom/ibm/icu/text/DateTimePatternGenerator;
    .locals 1

    .line 98
    new-instance v0, Lcom/ibm/icu/text/DateTimePatternGenerator;

    invoke-direct {v0}, Lcom/ibm/icu/text/DateTimePatternGenerator;-><init>()V

    return-object v0
.end method

.method private static getFilteredPattern(Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;Ljava/util/BitSet;)Ljava/lang/String;
    .locals 4

    .line 328
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 329
    :goto_0
    invoke-static {p0}, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->access$000(Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 330
    invoke-virtual {p1, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 331
    :cond_0
    invoke-static {p0}, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->access$000(Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 332
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_1

    .line 333
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->quoteLiteral(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 335
    :cond_1
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 338
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getFrozenInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/DateTimePatternGenerator;
    .locals 17

    move-object/from16 v0, p0

    const-string v1, "availableFormats"

    .line 137
    invoke-virtual/range {p0 .. p0}, Lcom/ibm/icu/util/ULocale;->toString()Ljava/lang/String;

    move-result-object v2

    .line 138
    sget-object v3, Lcom/ibm/icu/text/DateTimePatternGenerator;->DTPNG_CACHE:Lcom/ibm/icu/impl/ICUCache;

    invoke-interface {v3, v2}, Lcom/ibm/icu/impl/ICUCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ibm/icu/text/DateTimePatternGenerator;

    if-eqz v3, :cond_0

    return-object v3

    .line 142
    :cond_0
    new-instance v3, Lcom/ibm/icu/text/DateTimePatternGenerator;

    invoke-direct {v3}, Lcom/ibm/icu/text/DateTimePatternGenerator;-><init>()V

    .line 143
    new-instance v4, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternInfo;

    invoke-direct {v4}, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternInfo;-><init>()V

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_0
    const/4 v8, 0x3

    if-gt v7, v8, :cond_3

    .line 147
    invoke-static {v7, v0}, Lcom/ibm/icu/text/DateFormat;->getDateInstance(ILcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/DateFormat;

    move-result-object v9

    check-cast v9, Lcom/ibm/icu/text/SimpleDateFormat;

    .line 148
    invoke-virtual {v9}, Lcom/ibm/icu/text/SimpleDateFormat;->toPattern()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9, v6, v4}, Lcom/ibm/icu/text/DateTimePatternGenerator;->addPattern(Ljava/lang/String;ZLcom/ibm/icu/text/DateTimePatternGenerator$PatternInfo;)Lcom/ibm/icu/text/DateTimePatternGenerator;

    .line 149
    invoke-static {v7, v0}, Lcom/ibm/icu/text/DateFormat;->getTimeInstance(ILcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/DateFormat;

    move-result-object v9

    check-cast v9, Lcom/ibm/icu/text/SimpleDateFormat;

    .line 150
    invoke-virtual {v9}, Lcom/ibm/icu/text/SimpleDateFormat;->toPattern()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10, v6, v4}, Lcom/ibm/icu/text/DateTimePatternGenerator;->addPattern(Ljava/lang/String;ZLcom/ibm/icu/text/DateTimePatternGenerator$PatternInfo;)Lcom/ibm/icu/text/DateTimePatternGenerator;

    if-ne v7, v8, :cond_2

    .line 154
    invoke-virtual {v9}, Lcom/ibm/icu/text/SimpleDateFormat;->toPattern()Ljava/lang/String;

    move-result-object v5

    .line 158
    new-instance v8, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-direct {v8}, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;-><init>()V

    .line 159
    invoke-virtual {v8, v5}, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->set(Ljava/lang/String;)Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    .line 160
    invoke-virtual {v8}, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->getItems()Ljava/util/List;

    move-result-object v8

    const/4 v9, 0x0

    .line 161
    :goto_1
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v10

    if-ge v9, v10, :cond_2

    .line 162
    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    .line 163
    instance-of v11, v10, Lcom/ibm/icu/text/DateTimePatternGenerator$VariableField;

    if-eqz v11, :cond_1

    .line 164
    check-cast v10, Lcom/ibm/icu/text/DateTimePatternGenerator$VariableField;

    .line 165
    invoke-virtual {v10}, Lcom/ibm/icu/text/DateTimePatternGenerator$VariableField;->getType()I

    move-result v11

    const/16 v12, 0xb

    if-ne v11, v12, :cond_1

    .line 166
    invoke-virtual {v10}, Lcom/ibm/icu/text/DateTimePatternGenerator$VariableField;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/String;->charAt(I)C

    move-result v8

    iput-char v8, v3, Lcom/ibm/icu/text/DateTimePatternGenerator;->defaultHourFormatChar:C

    goto :goto_2

    :cond_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_2
    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_3
    const-string v7, "com/ibm/icu/impl/data/icudt48b"

    .line 174
    invoke-static {v7, v0}, Lcom/ibm/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v8

    check-cast v8, Lcom/ibm/icu/impl/ICUResourceBundle;

    .line 175
    invoke-virtual {v8}, Lcom/ibm/icu/impl/ICUResourceBundle;->getULocale()Lcom/ibm/icu/util/ULocale;

    move-result-object v9

    const-string v10, "calendar"

    .line 177
    invoke-virtual {v0, v10}, Lcom/ibm/icu/util/ULocale;->getKeywordValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x1

    if-nez v11, :cond_4

    .line 179
    invoke-static {v10, v0, v12}, Lcom/ibm/icu/util/Calendar;->getKeywordValuesForLocale(Ljava/lang/String;Lcom/ibm/icu/util/ULocale;Z)[Ljava/lang/String;

    move-result-object v11

    .line 180
    aget-object v11, v11, v6

    :cond_4
    if-nez v11, :cond_5

    const-string v11, "gregorian"

    .line 186
    :cond_5
    invoke-virtual {v8, v10}, Lcom/ibm/icu/impl/ICUResourceBundle;->getWithFallback(Ljava/lang/String;)Lcom/ibm/icu/impl/ICUResourceBundle;

    move-result-object v8

    .line 187
    invoke-virtual {v8, v11}, Lcom/ibm/icu/impl/ICUResourceBundle;->getWithFallback(Ljava/lang/String;)Lcom/ibm/icu/impl/ICUResourceBundle;

    move-result-object v8

    :try_start_0
    const-string v13, "appendItems"

    .line 193
    invoke-virtual {v8, v13}, Lcom/ibm/icu/impl/ICUResourceBundle;->getWithFallback(Ljava/lang/String;)Lcom/ibm/icu/impl/ICUResourceBundle;

    move-result-object v13

    const/4 v14, 0x0

    .line 194
    :goto_3
    invoke-virtual {v13}, Lcom/ibm/icu/impl/ICUResourceBundle;->getSize()I

    move-result v15

    if-ge v14, v15, :cond_6

    .line 195
    invoke-virtual {v13, v14}, Lcom/ibm/icu/impl/ICUResourceBundle;->get(I)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v15

    check-cast v15, Lcom/ibm/icu/impl/ICUResourceBundle;

    .line 196
    invoke-virtual {v13, v14}, Lcom/ibm/icu/impl/ICUResourceBundle;->get(I)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Lcom/ibm/icu/util/UResourceBundle;->getKey()Ljava/lang/String;

    move-result-object v16

    .line 197
    invoke-virtual {v15}, Lcom/ibm/icu/impl/ICUResourceBundle;->getString()Ljava/lang/String;

    move-result-object v15

    .line 198
    invoke-static/range {v16 .. v16}, Lcom/ibm/icu/text/DateTimePatternGenerator;->getAppendFormatNumber(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v3, v6, v15}, Lcom/ibm/icu/text/DateTimePatternGenerator;->setAppendItemFormat(ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v14, v14, 0x1

    const/4 v6, 0x0

    goto :goto_3

    :catch_0
    :cond_6
    :try_start_1
    const-string v6, "fields"

    .line 205
    invoke-virtual {v8, v6}, Lcom/ibm/icu/impl/ICUResourceBundle;->getWithFallback(Ljava/lang/String;)Lcom/ibm/icu/impl/ICUResourceBundle;

    move-result-object v6

    const/4 v13, 0x0

    :goto_4
    const/16 v14, 0x10

    if-ge v13, v14, :cond_8

    .line 208
    invoke-static {v13}, Lcom/ibm/icu/text/DateTimePatternGenerator;->isCLDRFieldName(I)Z

    move-result v14

    if-eqz v14, :cond_7

    .line 209
    sget-object v14, Lcom/ibm/icu/text/DateTimePatternGenerator;->CLDR_FIELD_NAME:[Ljava/lang/String;

    aget-object v14, v14, v13

    invoke-virtual {v6, v14}, Lcom/ibm/icu/impl/ICUResourceBundle;->getWithFallback(Ljava/lang/String;)Lcom/ibm/icu/impl/ICUResourceBundle;

    move-result-object v14

    const-string v15, "dn"

    .line 210
    invoke-virtual {v14, v15}, Lcom/ibm/icu/impl/ICUResourceBundle;->getWithFallback(Ljava/lang/String;)Lcom/ibm/icu/impl/ICUResourceBundle;

    move-result-object v14

    .line 211
    invoke-virtual {v14}, Lcom/ibm/icu/impl/ICUResourceBundle;->getString()Ljava/lang/String;

    move-result-object v14

    .line 213
    invoke-virtual {v3, v13, v14}, Lcom/ibm/icu/text/DateTimePatternGenerator;->setAppendItemName(ILjava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :cond_7
    add-int/lit8 v13, v13, 0x1

    goto :goto_4

    .line 221
    :catch_1
    :cond_8
    :try_start_2
    invoke-virtual {v8, v1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getWithFallback(Ljava/lang/String;)Lcom/ibm/icu/impl/ICUResourceBundle;

    move-result-object v6

    const/4 v8, 0x0

    .line 223
    :goto_5
    invoke-virtual {v6}, Lcom/ibm/icu/impl/ICUResourceBundle;->getSize()I

    move-result v13

    if-ge v8, v13, :cond_9

    .line 224
    invoke-virtual {v6, v8}, Lcom/ibm/icu/impl/ICUResourceBundle;->get(I)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v13

    invoke-virtual {v13}, Lcom/ibm/icu/util/UResourceBundle;->getKey()Ljava/lang/String;

    move-result-object v13

    .line 225
    invoke-virtual {v6, v8}, Lcom/ibm/icu/impl/ICUResourceBundle;->get(I)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v14

    invoke-virtual {v14}, Lcom/ibm/icu/util/UResourceBundle;->getString()Ljava/lang/String;

    move-result-object v14

    .line 227
    invoke-direct {v3, v13}, Lcom/ibm/icu/text/DateTimePatternGenerator;->setAvailableFormat(Ljava/lang/String;)V

    .line 230
    invoke-direct {v3, v14, v13, v12, v4}, Lcom/ibm/icu/text/DateTimePatternGenerator;->addPatternWithSkeleton(Ljava/lang/String;Ljava/lang/String;ZLcom/ibm/icu/text/DateTimePatternGenerator$PatternInfo;)Lcom/ibm/icu/text/DateTimePatternGenerator;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    :catch_2
    nop

    .line 236
    :cond_9
    invoke-virtual {v9}, Lcom/ibm/icu/util/ULocale;->getFallback()Lcom/ibm/icu/util/ULocale;

    move-result-object v9

    if-eqz v9, :cond_b

    .line 237
    invoke-static {v7, v9}, Lcom/ibm/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v6

    check-cast v6, Lcom/ibm/icu/impl/ICUResourceBundle;

    .line 238
    invoke-virtual {v6, v10}, Lcom/ibm/icu/impl/ICUResourceBundle;->getWithFallback(Ljava/lang/String;)Lcom/ibm/icu/impl/ICUResourceBundle;

    move-result-object v6

    .line 239
    invoke-virtual {v6, v11}, Lcom/ibm/icu/impl/ICUResourceBundle;->getWithFallback(Ljava/lang/String;)Lcom/ibm/icu/impl/ICUResourceBundle;

    move-result-object v6

    .line 241
    :try_start_3
    invoke-virtual {v6, v1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getWithFallback(Ljava/lang/String;)Lcom/ibm/icu/impl/ICUResourceBundle;

    move-result-object v6

    const/4 v8, 0x0

    .line 243
    :goto_6
    invoke-virtual {v6}, Lcom/ibm/icu/impl/ICUResourceBundle;->getSize()I

    move-result v13

    if-ge v8, v13, :cond_9

    .line 244
    invoke-virtual {v6, v8}, Lcom/ibm/icu/impl/ICUResourceBundle;->get(I)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v13

    invoke-virtual {v13}, Lcom/ibm/icu/util/UResourceBundle;->getKey()Ljava/lang/String;

    move-result-object v13

    .line 245
    invoke-virtual {v6, v8}, Lcom/ibm/icu/impl/ICUResourceBundle;->get(I)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v14

    invoke-virtual {v14}, Lcom/ibm/icu/util/UResourceBundle;->getString()Ljava/lang/String;

    move-result-object v14

    .line 247
    invoke-direct {v3, v13}, Lcom/ibm/icu/text/DateTimePatternGenerator;->isAvailableFormatSet(Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_a

    .line 248
    invoke-direct {v3, v13}, Lcom/ibm/icu/text/DateTimePatternGenerator;->setAvailableFormat(Ljava/lang/String;)V

    .line 251
    invoke-direct {v3, v14, v13, v12, v4}, Lcom/ibm/icu/text/DateTimePatternGenerator;->addPatternWithSkeleton(Ljava/lang/String;Ljava/lang/String;ZLcom/ibm/icu/text/DateTimePatternGenerator$PatternInfo;)Lcom/ibm/icu/text/DateTimePatternGenerator;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    :cond_a
    add-int/lit8 v8, v8, 0x1

    goto :goto_6

    :cond_b
    if-eqz v5, :cond_c

    .line 262
    invoke-static {v3, v4, v5}, Lcom/ibm/icu/text/DateTimePatternGenerator;->hackTimes(Lcom/ibm/icu/text/DateTimePatternGenerator;Lcom/ibm/icu/text/DateTimePatternGenerator$PatternInfo;Ljava/lang/String;)V

    .line 265
    :cond_c
    invoke-static/range {p0 .. p0}, Lcom/ibm/icu/util/Calendar;->getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/Calendar;

    move-result-object v1

    const/4 v4, 0x2

    invoke-static {v1, v0, v4}, Lcom/ibm/icu/util/Calendar;->getDateTimePattern(Lcom/ibm/icu/util/Calendar;Lcom/ibm/icu/util/ULocale;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcom/ibm/icu/text/DateTimePatternGenerator;->setDateTimeFormat(Ljava/lang/String;)V

    .line 268
    new-instance v1, Lcom/ibm/icu/text/DecimalFormatSymbols;

    invoke-direct {v1, v0}, Lcom/ibm/icu/text/DecimalFormatSymbols;-><init>(Lcom/ibm/icu/util/ULocale;)V

    .line 269
    invoke-virtual {v1}, Lcom/ibm/icu/text/DecimalFormatSymbols;->getDecimalSeparator()C

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/ibm/icu/text/DateTimePatternGenerator;->setDecimal(Ljava/lang/String;)V

    .line 272
    invoke-virtual {v3}, Lcom/ibm/icu/text/DateTimePatternGenerator;->freeze()Lcom/ibm/icu/text/DateTimePatternGenerator;

    .line 273
    sget-object v0, Lcom/ibm/icu/text/DateTimePatternGenerator;->DTPNG_CACHE:Lcom/ibm/icu/impl/ICUCache;

    invoke-interface {v0, v2, v3}, Lcom/ibm/icu/impl/ICUCache;->put(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v3
.end method

.method public static getInstance()Lcom/ibm/icu/text/DateTimePatternGenerator;
    .locals 1

    .line 114
    sget-object v0, Lcom/ibm/icu/util/ULocale$Category;->FORMAT:Lcom/ibm/icu/util/ULocale$Category;

    invoke-static {v0}, Lcom/ibm/icu/util/ULocale;->getDefault(Lcom/ibm/icu/util/ULocale$Category;)Lcom/ibm/icu/util/ULocale;

    move-result-object v0

    invoke-static {v0}, Lcom/ibm/icu/text/DateTimePatternGenerator;->getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/DateTimePatternGenerator;

    move-result-object v0

    return-object v0
.end method

.method public static getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/DateTimePatternGenerator;
    .locals 0

    .line 123
    invoke-static {p0}, Lcom/ibm/icu/text/DateTimePatternGenerator;->getFrozenInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/DateTimePatternGenerator;

    move-result-object p0

    invoke-virtual {p0}, Lcom/ibm/icu/text/DateTimePatternGenerator;->cloneAsThawed()Lcom/ibm/icu/text/DateTimePatternGenerator;

    move-result-object p0

    return-object p0
.end method

.method private static getName(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x1

    .line 1812
    invoke-static {p0, v0}, Lcom/ibm/icu/text/DateTimePatternGenerator;->getCanonicalIndex(Ljava/lang/String;Z)I

    move-result p0

    .line 1813
    sget-object v1, Lcom/ibm/icu/text/DateTimePatternGenerator;->FIELD_NAME:[Ljava/lang/String;

    sget-object v2, Lcom/ibm/icu/text/DateTimePatternGenerator;->types:[[I

    aget-object v3, v2, p0

    aget v3, v3, v0

    aget-object v1, v1, v3

    .line 1814
    aget-object p0, v2, p0

    const/4 v2, 0x2

    aget p0, p0, v2

    if-gez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    neg-int p0, p0

    :cond_1
    if-gez p0, :cond_2

    .line 1817
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":S"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 1818
    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":N"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_1
    return-object p0
.end method

.method private getSet(Ljava/lang/String;)Ljava/util/TreeSet;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/TreeSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1471
    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->fp:Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->set(Ljava/lang/String;)Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->getItems()Ljava/util/List;

    move-result-object p1

    .line 1472
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    .line 1473
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 1474
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "G"

    .line 1475
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "a"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 1478
    :cond_1
    invoke-virtual {v0, v1}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private getTopBitNumber(I)I
    .locals 1

    const/4 v0, 0x0

    :goto_0
    if-eqz p1, :cond_0

    ushr-int/lit8 p1, p1, 0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method private static hackTimes(Lcom/ibm/icu/text/DateTimePatternGenerator;Lcom/ibm/icu/text/DateTimePatternGenerator$PatternInfo;Ljava/lang/String;)V
    .locals 7

    .line 278
    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->fp:Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-virtual {v0, p2}, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->set(Ljava/lang/String;)Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    .line 279
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 282
    :goto_0
    iget-object v3, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->fp:Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-static {v3}, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->access$000(Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/16 v4, 0x73

    if-ge v1, v3, :cond_5

    .line 283
    iget-object v3, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->fp:Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-static {v3}, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->access$000(Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 284
    instance-of v5, v3, Ljava/lang/String;

    if-eqz v5, :cond_0

    if-eqz v2, :cond_4

    .line 286
    iget-object v4, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->fp:Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->quoteLiteral(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 289
    :cond_0
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x6d

    if-ne v5, v6, :cond_1

    .line 292
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    if-ne v5, v4, :cond_3

    if-nez v2, :cond_2

    goto :goto_2

    .line 297
    :cond_2
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 298
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2, v0, p1}, Lcom/ibm/icu/text/DateTimePatternGenerator;->addPattern(Ljava/lang/String;ZLcom/ibm/icu/text/DateTimePatternGenerator$PatternInfo;)Lcom/ibm/icu/text/DateTimePatternGenerator;

    goto :goto_2

    :cond_3
    if-nez v2, :cond_5

    const/16 v3, 0x7a

    if-eq v5, v3, :cond_5

    const/16 v3, 0x5a

    if-eq v5, v3, :cond_5

    const/16 v3, 0x76

    if-eq v5, v3, :cond_5

    const/16 v3, 0x56

    if-ne v5, v3, :cond_4

    goto :goto_2

    :cond_4
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 307
    :cond_5
    :goto_2
    new-instance p2, Ljava/util/BitSet;

    invoke-direct {p2}, Ljava/util/BitSet;-><init>()V

    .line 308
    new-instance v1, Ljava/util/BitSet;

    invoke-direct {v1}, Ljava/util/BitSet;-><init>()V

    const/4 v2, 0x0

    .line 309
    :goto_3
    iget-object v3, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->fp:Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-static {v3}, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->access$000(Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_9

    .line 310
    iget-object v3, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->fp:Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-static {v3}, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->access$000(Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 311
    instance-of v5, v3, Lcom/ibm/icu/text/DateTimePatternGenerator$VariableField;

    if-eqz v5, :cond_8

    .line 312
    invoke-virtual {p2, v2}, Ljava/util/BitSet;->set(I)V

    .line 313
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq v3, v4, :cond_6

    const/16 v5, 0x53

    if-ne v3, v5, :cond_8

    .line 315
    :cond_6
    invoke-virtual {v1, v2}, Ljava/util/BitSet;->set(I)V

    add-int/lit8 v3, v2, -0x1

    :goto_4
    if-ltz v3, :cond_8

    .line 317
    invoke-virtual {p2, v3}, Ljava/util/BitSet;->get(I)Z

    move-result v5

    if-eqz v5, :cond_7

    goto :goto_5

    .line 318
    :cond_7
    invoke-virtual {v1, v2}, Ljava/util/BitSet;->set(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_8
    :goto_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 323
    :cond_9
    iget-object p2, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->fp:Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-static {p2, v1}, Lcom/ibm/icu/text/DateTimePatternGenerator;->getFilteredPattern(Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;Ljava/util/BitSet;)Ljava/lang/String;

    move-result-object p2

    .line 324
    invoke-virtual {p0, p2, v0, p1}, Lcom/ibm/icu/text/DateTimePatternGenerator;->addPattern(Ljava/lang/String;ZLcom/ibm/icu/text/DateTimePatternGenerator$PatternInfo;)Lcom/ibm/icu/text/DateTimePatternGenerator;

    return-void
.end method

.method private isAvailableFormatSet(Ljava/lang/String;)Z
    .locals 1

    .line 996
    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->cldrAvailableFormatKeys:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method private static isCLDRFieldName(I)Z
    .locals 2

    const/4 v0, 0x0

    if-gez p0, :cond_0

    const/16 v1, 0x10

    if-lt p0, v1, :cond_0

    return v0

    .line 360
    :cond_0
    sget-object v1, Lcom/ibm/icu/text/DateTimePatternGenerator;->CLDR_FIELD_NAME:[Ljava/lang/String;

    aget-object p0, v1, p0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v1, 0x2a

    if-ne p0, v1, :cond_1

    return v0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public static isSingleField(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    .line 966
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x1

    .line 967
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_1

    .line 968
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v4, v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method private setAvailableFormat(Ljava/lang/String;)V
    .locals 1

    .line 980
    invoke-direct {p0}, Lcom/ibm/icu/text/DateTimePatternGenerator;->checkFrozen()V

    .line 981
    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->cldrAvailableFormatKeys:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private static showMask(I)Ljava/lang/String;
    .locals 3

    const-string v0, ""

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x10

    if-ge v1, v2, :cond_2

    const/4 v2, 0x1

    shl-int/2addr v2, v1

    and-int/2addr v2, p0

    if-nez v2, :cond_0

    goto :goto_1

    .line 1762
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " | "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1763
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/ibm/icu/text/DateTimePatternGenerator;->FIELD_NAME:[Ljava/lang/String;

    aget-object v0, v0, v1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method


# virtual methods
.method public addPattern(Ljava/lang/String;ZLcom/ibm/icu/text/DateTimePatternGenerator$PatternInfo;)Lcom/ibm/icu/text/DateTimePatternGenerator;
    .locals 1

    const/4 v0, 0x0

    .line 483
    invoke-direct {p0, p1, v0, p2, p3}, Lcom/ibm/icu/text/DateTimePatternGenerator;->addPatternWithSkeleton(Ljava/lang/String;Ljava/lang/String;ZLcom/ibm/icu/text/DateTimePatternGenerator$PatternInfo;)Lcom/ibm/icu/text/DateTimePatternGenerator;

    move-result-object p1

    return-object p1
.end method

.method public clone()Ljava/lang/Object;
    .locals 3

    .line 1033
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/text/DateTimePatternGenerator;

    check-cast v0, Lcom/ibm/icu/text/DateTimePatternGenerator;

    .line 1034
    iget-object v1, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->skeleton2pattern:Ljava/util/TreeMap;

    invoke-virtual {v1}, Ljava/util/TreeMap;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/TreeMap;

    iput-object v1, v0, Lcom/ibm/icu/text/DateTimePatternGenerator;->skeleton2pattern:Ljava/util/TreeMap;

    .line 1035
    iget-object v1, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->basePattern_pattern:Ljava/util/TreeMap;

    invoke-virtual {v1}, Ljava/util/TreeMap;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/TreeMap;

    iput-object v1, v0, Lcom/ibm/icu/text/DateTimePatternGenerator;->basePattern_pattern:Ljava/util/TreeMap;

    .line 1036
    iget-object v1, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->appendItemFormats:[Ljava/lang/String;

    invoke-virtual {v1}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    iput-object v1, v0, Lcom/ibm/icu/text/DateTimePatternGenerator;->appendItemFormats:[Ljava/lang/String;

    .line 1037
    iget-object v1, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->appendItemNames:[Ljava/lang/String;

    invoke-virtual {v1}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    iput-object v1, v0, Lcom/ibm/icu/text/DateTimePatternGenerator;->appendItemNames:[Ljava/lang/String;

    .line 1038
    new-instance v1, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;-><init>(Lcom/ibm/icu/text/DateTimePatternGenerator$1;)V

    iput-object v1, v0, Lcom/ibm/icu/text/DateTimePatternGenerator;->current:Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    .line 1039
    new-instance v1, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-direct {v1}, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;-><init>()V

    iput-object v1, v0, Lcom/ibm/icu/text/DateTimePatternGenerator;->fp:Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    .line 1040
    new-instance v1, Lcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;

    invoke-direct {v1, v2}, Lcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;-><init>(Lcom/ibm/icu/text/DateTimePatternGenerator$1;)V

    iput-object v1, v0, Lcom/ibm/icu/text/DateTimePatternGenerator;->_distanceInfo:Lcom/ibm/icu/text/DateTimePatternGenerator$DistanceInfo;

    const/4 v1, 0x0

    .line 1042
    iput-boolean v1, v0, Lcom/ibm/icu/text/DateTimePatternGenerator;->frozen:Z
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 1046
    :catch_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Internal Error"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public cloneAsThawed()Lcom/ibm/icu/text/DateTimePatternGenerator;
    .locals 2

    .line 1021
    invoke-virtual {p0}, Lcom/ibm/icu/text/DateTimePatternGenerator;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/text/DateTimePatternGenerator;

    check-cast v0, Lcom/ibm/icu/text/DateTimePatternGenerator;

    const/4 v1, 0x0

    .line 1022
    iput-boolean v1, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->frozen:Z

    return-object v0
.end method

.method public bridge synthetic cloneAsThawed()Ljava/lang/Object;
    .locals 1

    .line 88
    invoke-virtual {p0}, Lcom/ibm/icu/text/DateTimePatternGenerator;->cloneAsThawed()Lcom/ibm/icu/text/DateTimePatternGenerator;

    move-result-object v0

    return-object v0
.end method

.method public freeze()Lcom/ibm/icu/text/DateTimePatternGenerator;
    .locals 1

    const/4 v0, 0x1

    .line 1012
    iput-boolean v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->frozen:Z

    return-object p0
.end method

.method public bridge synthetic freeze()Ljava/lang/Object;
    .locals 1

    .line 88
    invoke-virtual {p0}, Lcom/ibm/icu/text/DateTimePatternGenerator;->freeze()Lcom/ibm/icu/text/DateTimePatternGenerator;

    move-result-object v0

    return-object v0
.end method

.method public getAppendItemFormat(I)Ljava/lang/String;
    .locals 1

    .line 926
    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->appendItemFormats:[Ljava/lang/String;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public getAppendItemName(I)Ljava/lang/String;
    .locals 1

    .line 954
    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->appendItemNames:[Ljava/lang/String;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public getBaseSkeleton(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 569
    monitor-enter p0

    .line 570
    :try_start_0
    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->current:Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    iget-object v1, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->fp:Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;->set(Ljava/lang/String;Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;Z)Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    .line 571
    iget-object p1, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->current:Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    invoke-virtual {p1}, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;->getBasePattern()Ljava/lang/String;

    move-result-object p1

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 572
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public getBaseSkeletons(Ljava/util/Set;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 611
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    .line 613
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->basePattern_pattern:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-object p1
.end method

.method public getBestPattern(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 378
    invoke-direct {p0, p1, v0, v1}, Lcom/ibm/icu/text/DateTimePatternGenerator;->getBestPattern(Ljava/lang/String;Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getBestPattern(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 394
    invoke-direct {p0, p1, v0, p2}, Lcom/ibm/icu/text/DateTimePatternGenerator;->getBestPattern(Ljava/lang/String;Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getDateTimeFormat()Ljava/lang/String;
    .locals 1

    .line 685
    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->dateTimeFormat:Ljava/lang/String;

    return-object v0
.end method

.method public getDecimal()Ljava/lang/String;
    .locals 1

    .line 710
    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->decimal:Ljava/lang/String;

    return-object v0
.end method

.method public getFields(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 1746
    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->fp:Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->set(Ljava/lang/String;)Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    .line 1747
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1748
    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->fp:Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    invoke-virtual {v0}, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->getItems()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 1749
    instance-of v2, v1, Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 1750
    iget-object v2, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->fp:Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;->quoteLiteral(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1752
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "{"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/ibm/icu/text/DateTimePatternGenerator;->getName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "}"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1755
    :cond_1
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getRedundants(Ljava/util/Collection;)Ljava/util/Collection;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 726
    monitor-enter p0

    if-nez p1, :cond_0

    .line 728
    :try_start_0
    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 730
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->skeleton2pattern:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    .line 731
    iget-object v2, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->skeleton2pattern:Ljava/util/TreeMap;

    invoke-virtual {v2, v1}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;

    .line 732
    iget-object v2, v2, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;->pattern:Ljava/lang/String;

    .line 733
    sget-object v3, Lcom/ibm/icu/text/DateTimePatternGenerator;->CANONICAL_SET:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    .line 736
    :cond_2
    invoke-virtual {v1}, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-direct {p0, v3, v1, v4}, Lcom/ibm/icu/text/DateTimePatternGenerator;->getBestPattern(Ljava/lang/String;Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;I)Ljava/lang/String;

    move-result-object v1

    .line 737
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 738
    invoke-interface {p1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 762
    :cond_3
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 763
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method public getSkeleton(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 536
    monitor-enter p0

    .line 537
    :try_start_0
    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->current:Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    iget-object v1, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->fp:Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;->set(Ljava/lang/String;Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;Z)Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    .line 538
    iget-object p1, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->current:Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    invoke-virtual {p1}, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;->toString()Ljava/lang/String;

    move-result-object p1

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 539
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public getSkeletonAllowingDuplicates(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 550
    monitor-enter p0

    .line 551
    :try_start_0
    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->current:Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    iget-object v1, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->fp:Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    const/4 v2, 0x1

    invoke-virtual {v0, p1, v1, v2}, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;->set(Ljava/lang/String;Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;Z)Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    .line 552
    iget-object p1, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->current:Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    invoke-virtual {p1}, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;->toString()Ljava/lang/String;

    move-result-object p1

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 553
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public getSkeletons(Ljava/util/Map;)Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 592
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 594
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->skeleton2pattern:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    .line 595
    iget-object v2, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->skeleton2pattern:Ljava/util/TreeMap;

    invoke-virtual {v2, v1}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;

    .line 596
    iget-object v2, v2, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithSkeletonFlag;->pattern:Ljava/lang/String;

    .line 597
    sget-object v3, Lcom/ibm/icu/text/DateTimePatternGenerator;->CANONICAL_SET:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    .line 600
    :cond_1
    invoke-virtual {v1}, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_2
    return-object p1
.end method

.method public isFrozen()Z
    .locals 1

    .line 1004
    iget-boolean v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->frozen:Z

    return v0
.end method

.method public replaceFieldTypes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 630
    invoke-virtual {p0, p1, p2, v0}, Lcom/ibm/icu/text/DateTimePatternGenerator;->replaceFieldTypes(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public replaceFieldTypes(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .locals 3

    .line 649
    monitor-enter p0

    .line 650
    :try_start_0
    new-instance v0, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithMatcher;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithMatcher;-><init>(Ljava/lang/String;Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;)V

    .line 651
    iget-object p1, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->current:Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    iget-object v1, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->fp:Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;

    const/4 v2, 0x0

    invoke-virtual {p1, p2, v1, v2}, Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;->set(Ljava/lang/String;Lcom/ibm/icu/text/DateTimePatternGenerator$FormatParser;Z)Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;

    move-result-object p1

    invoke-direct {p0, v0, p1, v2, p3}, Lcom/ibm/icu/text/DateTimePatternGenerator;->adjustFieldTypes(Lcom/ibm/icu/text/DateTimePatternGenerator$PatternWithMatcher;Lcom/ibm/icu/text/DateTimePatternGenerator$DateTimeMatcher;ZI)Ljava/lang/String;

    move-result-object p1

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 652
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public setAppendItemFormat(ILjava/lang/String;)V
    .locals 1

    .line 913
    invoke-direct {p0}, Lcom/ibm/icu/text/DateTimePatternGenerator;->checkFrozen()V

    .line 914
    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->appendItemFormats:[Ljava/lang/String;

    aput-object p2, v0, p1

    return-void
.end method

.method public setAppendItemName(ILjava/lang/String;)V
    .locals 1

    .line 941
    invoke-direct {p0}, Lcom/ibm/icu/text/DateTimePatternGenerator;->checkFrozen()V

    .line 942
    iget-object v0, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->appendItemNames:[Ljava/lang/String;

    aput-object p2, v0, p1

    return-void
.end method

.method public setDateTimeFormat(Ljava/lang/String;)V
    .locals 0

    .line 674
    invoke-direct {p0}, Lcom/ibm/icu/text/DateTimePatternGenerator;->checkFrozen()V

    .line 675
    iput-object p1, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->dateTimeFormat:Ljava/lang/String;

    return-void
.end method

.method public setDecimal(Ljava/lang/String;)V
    .locals 0

    .line 700
    invoke-direct {p0}, Lcom/ibm/icu/text/DateTimePatternGenerator;->checkFrozen()V

    .line 701
    iput-object p1, p0, Lcom/ibm/icu/text/DateTimePatternGenerator;->decimal:Ljava/lang/String;

    return-void
.end method

.method public skeletonsAreSimilar(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    .line 1449
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 1453
    :cond_0
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/DateTimePatternGenerator;->getSet(Ljava/lang/String;)Ljava/util/TreeSet;

    move-result-object p1

    .line 1454
    invoke-direct {p0, p2}, Lcom/ibm/icu/text/DateTimePatternGenerator;->getSet(Ljava/lang/String;)Ljava/util/TreeSet;

    move-result-object p2

    .line 1455
    invoke-virtual {p1}, Ljava/util/TreeSet;->size()I

    move-result v0

    invoke-virtual {p2}, Ljava/util/TreeSet;->size()I

    move-result v2

    const/4 v3, 0x0

    if-eq v0, v2, :cond_1

    return v3

    .line 1458
    :cond_1
    invoke-virtual {p2}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object p2

    .line 1459
    invoke-virtual {p1}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1460
    invoke-static {v0, v3}, Lcom/ibm/icu/text/DateTimePatternGenerator;->getCanonicalIndex(Ljava/lang/String;Z)I

    move-result v0

    .line 1461
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1462
    invoke-static {v2, v3}, Lcom/ibm/icu/text/DateTimePatternGenerator;->getCanonicalIndex(Ljava/lang/String;Z)I

    move-result v2

    .line 1463
    sget-object v4, Lcom/ibm/icu/text/DateTimePatternGenerator;->types:[[I

    aget-object v0, v4, v0

    aget v0, v0, v1

    aget-object v2, v4, v2

    aget v2, v2, v1

    if-eq v0, v2, :cond_2

    return v3

    :cond_3
    return v1
.end method
