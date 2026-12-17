.class public Lcom/ibm/icu/util/IslamicCalendar;
.super Lcom/ibm/icu/util/Calendar;
.source "IslamicCalendar.java"


# static fields
.field public static final DHU_AL_HIJJAH:I = 0xb

.field public static final DHU_AL_QIDAH:I = 0xa

.field private static final HIJRA_MILLIS:J = -0x26ac5419b000L

.field public static final JUMADA_1:I = 0x4

.field public static final JUMADA_2:I = 0x5

.field private static final LIMITS:[[I

.field public static final MUHARRAM:I = 0x0

.field public static final RABI_1:I = 0x2

.field public static final RABI_2:I = 0x3

.field public static final RAJAB:I = 0x6

.field public static final RAMADAN:I = 0x8

.field public static final SAFAR:I = 0x1

.field public static final SHABAN:I = 0x7

.field public static final SHAWWAL:I = 0x9

.field private static astro:Lcom/ibm/icu/impl/CalendarAstronomer; = null

.field private static cache:Lcom/ibm/icu/impl/CalendarCache; = null

.field private static final serialVersionUID:J = -0x56c86ac454dd7c0dL


# instance fields
.field private civil:Z


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/16 v0, 0x16

    new-array v0, v0, [[I

    const/4 v1, 0x4

    new-array v2, v1, [I

    .line 338
    fill-array-data v2, :array_0

    const/4 v3, 0x0

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_1

    const/4 v4, 0x1

    aput-object v2, v0, v4

    new-array v2, v1, [I

    fill-array-data v2, :array_2

    const/4 v4, 0x2

    aput-object v2, v0, v4

    new-array v2, v1, [I

    fill-array-data v2, :array_3

    const/4 v4, 0x3

    aput-object v2, v0, v4

    new-array v2, v3, [I

    aput-object v2, v0, v1

    new-array v2, v1, [I

    fill-array-data v2, :array_4

    const/4 v4, 0x5

    aput-object v2, v0, v4

    new-array v2, v1, [I

    fill-array-data v2, :array_5

    const/4 v4, 0x6

    aput-object v2, v0, v4

    new-array v2, v3, [I

    const/4 v4, 0x7

    aput-object v2, v0, v4

    new-array v2, v1, [I

    fill-array-data v2, :array_6

    const/16 v4, 0x8

    aput-object v2, v0, v4

    new-array v2, v3, [I

    const/16 v4, 0x9

    aput-object v2, v0, v4

    new-array v2, v3, [I

    const/16 v4, 0xa

    aput-object v2, v0, v4

    new-array v2, v3, [I

    const/16 v4, 0xb

    aput-object v2, v0, v4

    new-array v2, v3, [I

    const/16 v4, 0xc

    aput-object v2, v0, v4

    new-array v2, v3, [I

    const/16 v4, 0xd

    aput-object v2, v0, v4

    new-array v2, v3, [I

    const/16 v4, 0xe

    aput-object v2, v0, v4

    new-array v2, v3, [I

    const/16 v4, 0xf

    aput-object v2, v0, v4

    new-array v2, v3, [I

    const/16 v4, 0x10

    aput-object v2, v0, v4

    new-array v2, v1, [I

    fill-array-data v2, :array_7

    const/16 v4, 0x11

    aput-object v2, v0, v4

    new-array v2, v3, [I

    const/16 v4, 0x12

    aput-object v2, v0, v4

    new-array v1, v1, [I

    fill-array-data v1, :array_8

    const/16 v2, 0x13

    aput-object v1, v0, v2

    new-array v1, v3, [I

    const/16 v2, 0x14

    aput-object v1, v0, v2

    new-array v1, v3, [I

    const/16 v2, 0x15

    aput-object v1, v0, v2

    sput-object v0, Lcom/ibm/icu/util/IslamicCalendar;->LIMITS:[[I

    .line 508
    new-instance v0, Lcom/ibm/icu/impl/CalendarAstronomer;

    invoke-direct {v0}, Lcom/ibm/icu/impl/CalendarAstronomer;-><init>()V

    sput-object v0, Lcom/ibm/icu/util/IslamicCalendar;->astro:Lcom/ibm/icu/impl/CalendarAstronomer;

    .line 510
    new-instance v0, Lcom/ibm/icu/impl/CalendarCache;

    invoke-direct {v0}, Lcom/ibm/icu/impl/CalendarCache;-><init>()V

    sput-object v0, Lcom/ibm/icu/util/IslamicCalendar;->cache:Lcom/ibm/icu/impl/CalendarCache;

    return-void

    :array_0
    .array-data 4
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x1
        0x1
        0x4c4b40
        0x4c4b40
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
        0x1
        0x1
        0x32
        0x33
    .end array-data

    :array_4
    .array-data 4
        0x1
        0x1
        0x1d
        0x1e
    .end array-data

    :array_5
    .array-data 4
        0x1
        0x1
        0x162
        0x163
    .end array-data

    :array_6
    .array-data 4
        -0x1
        -0x1
        0x5
        0x5
    .end array-data

    :array_7
    .array-data 4
        0x1
        0x1
        0x4c4b40
        0x4c4b40
    .end array-data

    :array_8
    .array-data 4
        0x1
        0x1
        0x4c4b40
        0x4c4b40
    .end array-data
.end method

.method public constructor <init>()V
    .locals 2

    .line 173
    invoke-static {}, Lcom/ibm/icu/util/TimeZone;->getDefault()Lcom/ibm/icu/util/TimeZone;

    move-result-object v0

    sget-object v1, Lcom/ibm/icu/util/ULocale$Category;->FORMAT:Lcom/ibm/icu/util/ULocale$Category;

    invoke-static {v1}, Lcom/ibm/icu/util/ULocale;->getDefault(Lcom/ibm/icu/util/ULocale$Category;)Lcom/ibm/icu/util/ULocale;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/ibm/icu/util/IslamicCalendar;-><init>(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)V

    return-void
.end method

.method public constructor <init>(III)V
    .locals 2

    .line 266
    invoke-static {}, Lcom/ibm/icu/util/TimeZone;->getDefault()Lcom/ibm/icu/util/TimeZone;

    move-result-object v0

    sget-object v1, Lcom/ibm/icu/util/ULocale$Category;->FORMAT:Lcom/ibm/icu/util/ULocale$Category;

    invoke-static {v1}, Lcom/ibm/icu/util/ULocale;->getDefault(Lcom/ibm/icu/util/ULocale$Category;)Lcom/ibm/icu/util/ULocale;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/ibm/icu/util/Calendar;-><init>(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)V

    const/4 v0, 0x1

    .line 519
    iput-boolean v0, p0, Lcom/ibm/icu/util/IslamicCalendar;->civil:Z

    .line 267
    invoke-virtual {p0, v0, p1}, Lcom/ibm/icu/util/IslamicCalendar;->set(II)V

    const/4 p1, 0x2

    .line 268
    invoke-virtual {p0, p1, p2}, Lcom/ibm/icu/util/IslamicCalendar;->set(II)V

    const/4 p1, 0x5

    .line 269
    invoke-virtual {p0, p1, p3}, Lcom/ibm/icu/util/IslamicCalendar;->set(II)V

    return-void
.end method

.method public constructor <init>(IIIIII)V
    .locals 2

    .line 292
    invoke-static {}, Lcom/ibm/icu/util/TimeZone;->getDefault()Lcom/ibm/icu/util/TimeZone;

    move-result-object v0

    sget-object v1, Lcom/ibm/icu/util/ULocale$Category;->FORMAT:Lcom/ibm/icu/util/ULocale$Category;

    invoke-static {v1}, Lcom/ibm/icu/util/ULocale;->getDefault(Lcom/ibm/icu/util/ULocale$Category;)Lcom/ibm/icu/util/ULocale;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/ibm/icu/util/Calendar;-><init>(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)V

    const/4 v0, 0x1

    .line 519
    iput-boolean v0, p0, Lcom/ibm/icu/util/IslamicCalendar;->civil:Z

    .line 293
    invoke-virtual {p0, v0, p1}, Lcom/ibm/icu/util/IslamicCalendar;->set(II)V

    const/4 p1, 0x2

    .line 294
    invoke-virtual {p0, p1, p2}, Lcom/ibm/icu/util/IslamicCalendar;->set(II)V

    const/4 p1, 0x5

    .line 295
    invoke-virtual {p0, p1, p3}, Lcom/ibm/icu/util/IslamicCalendar;->set(II)V

    const/16 p1, 0xb

    .line 296
    invoke-virtual {p0, p1, p4}, Lcom/ibm/icu/util/IslamicCalendar;->set(II)V

    const/16 p1, 0xc

    .line 297
    invoke-virtual {p0, p1, p5}, Lcom/ibm/icu/util/IslamicCalendar;->set(II)V

    const/16 p1, 0xd

    .line 298
    invoke-virtual {p0, p1, p6}, Lcom/ibm/icu/util/IslamicCalendar;->set(II)V

    return-void
.end method

.method public constructor <init>(Lcom/ibm/icu/util/TimeZone;)V
    .locals 1

    .line 185
    sget-object v0, Lcom/ibm/icu/util/ULocale$Category;->FORMAT:Lcom/ibm/icu/util/ULocale$Category;

    invoke-static {v0}, Lcom/ibm/icu/util/ULocale;->getDefault(Lcom/ibm/icu/util/ULocale$Category;)Lcom/ibm/icu/util/ULocale;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/ibm/icu/util/IslamicCalendar;-><init>(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)V

    return-void
.end method

.method public constructor <init>(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)V
    .locals 0

    .line 236
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/util/Calendar;-><init>(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)V

    const/4 p1, 0x1

    .line 519
    iput-boolean p1, p0, Lcom/ibm/icu/util/IslamicCalendar;->civil:Z

    .line 237
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Lcom/ibm/icu/util/IslamicCalendar;->setTimeInMillis(J)V

    return-void
.end method

.method public constructor <init>(Lcom/ibm/icu/util/TimeZone;Ljava/util/Locale;)V
    .locals 0

    .line 222
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/util/Calendar;-><init>(Lcom/ibm/icu/util/TimeZone;Ljava/util/Locale;)V

    const/4 p1, 0x1

    .line 519
    iput-boolean p1, p0, Lcom/ibm/icu/util/IslamicCalendar;->civil:Z

    .line 223
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Lcom/ibm/icu/util/IslamicCalendar;->setTimeInMillis(J)V

    return-void
.end method

.method public constructor <init>(Lcom/ibm/icu/util/ULocale;)V
    .locals 1

    .line 209
    invoke-static {}, Lcom/ibm/icu/util/TimeZone;->getDefault()Lcom/ibm/icu/util/TimeZone;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/ibm/icu/util/IslamicCalendar;-><init>(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Date;)V
    .locals 2

    .line 249
    invoke-static {}, Lcom/ibm/icu/util/TimeZone;->getDefault()Lcom/ibm/icu/util/TimeZone;

    move-result-object v0

    sget-object v1, Lcom/ibm/icu/util/ULocale$Category;->FORMAT:Lcom/ibm/icu/util/ULocale$Category;

    invoke-static {v1}, Lcom/ibm/icu/util/ULocale;->getDefault(Lcom/ibm/icu/util/ULocale$Category;)Lcom/ibm/icu/util/ULocale;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/ibm/icu/util/Calendar;-><init>(Lcom/ibm/icu/util/TimeZone;Lcom/ibm/icu/util/ULocale;)V

    const/4 v0, 0x1

    .line 519
    iput-boolean v0, p0, Lcom/ibm/icu/util/IslamicCalendar;->civil:Z

    .line 250
    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/IslamicCalendar;->setTime(Ljava/util/Date;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Locale;)V
    .locals 1

    .line 197
    invoke-static {}, Lcom/ibm/icu/util/TimeZone;->getDefault()Lcom/ibm/icu/util/TimeZone;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/ibm/icu/util/IslamicCalendar;-><init>(Lcom/ibm/icu/util/TimeZone;Ljava/util/Locale;)V

    return-void
.end method

.method private static final civilLeapYear(I)Z
    .locals 1

    const/16 v0, 0xb

    mul-int/lit8 p0, p0, 0xb

    add-int/lit8 p0, p0, 0xe

    .line 399
    rem-int/lit8 p0, p0, 0x1e

    if-ge p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private monthStart(II)J
    .locals 4

    .line 425
    div-int/lit8 v0, p2, 0xc

    add-int/2addr p1, v0

    .line 426
    rem-int/lit8 p2, p2, 0xc

    .line 427
    iget-boolean v0, p0, Lcom/ibm/icu/util/IslamicCalendar;->civil:Z

    if-eqz v0, :cond_0

    const-wide v0, 0x403d800000000000L    # 29.5

    int-to-double v2, p2

    .line 428
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-long v0, v0

    add-int/lit8 p2, p1, -0x1

    mul-int/lit16 p2, p2, 0x162

    int-to-long v2, p2

    add-long/2addr v0, v2

    mul-int/lit8 p1, p1, 0xb

    add-int/lit8 p1, p1, 0x3

    int-to-double p1, p1

    const-wide/high16 v2, 0x403e000000000000L    # 30.0

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr p1, v2

    invoke-static {p1, p2}, Ljava/lang/Math;->floor(D)D

    move-result-wide p1

    double-to-long p1, p1

    add-long/2addr v0, p1

    return-wide v0

    :cond_0
    add-int/lit8 p1, p1, -0x1

    mul-int/lit8 p1, p1, 0xc

    add-int/2addr p1, p2

    int-to-long p1, p1

    .line 431
    invoke-static {p1, p2}, Lcom/ibm/icu/util/IslamicCalendar;->trueMonthStart(J)J

    move-result-wide p1

    return-wide p1
.end method

.method static final moonAge(J)D
    .locals 4

    .line 490
    sget-object v0, Lcom/ibm/icu/util/IslamicCalendar;->astro:Lcom/ibm/icu/impl/CalendarAstronomer;

    monitor-enter v0

    .line 491
    :try_start_0
    sget-object v1, Lcom/ibm/icu/util/IslamicCalendar;->astro:Lcom/ibm/icu/impl/CalendarAstronomer;

    invoke-virtual {v1, p0, p1}, Lcom/ibm/icu/impl/CalendarAstronomer;->setTime(J)V

    .line 492
    sget-object p0, Lcom/ibm/icu/util/IslamicCalendar;->astro:Lcom/ibm/icu/impl/CalendarAstronomer;

    invoke-virtual {p0}, Lcom/ibm/icu/impl/CalendarAstronomer;->getMoonAge()D

    move-result-wide p0

    .line 493
    monitor-exit v0

    const-wide v0, 0x4066800000000000L    # 180.0

    mul-double p0, p0, v0

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    div-double/2addr p0, v2

    cmpl-double v2, p0, v0

    if-lez v2, :cond_0

    const-wide v0, 0x4076800000000000L    # 360.0

    sub-double/2addr p0, v0

    :cond_0
    return-wide p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static final trueMonthStart(J)J
    .locals 11

    .line 445
    sget-object v0, Lcom/ibm/icu/util/IslamicCalendar;->cache:Lcom/ibm/icu/impl/CalendarCache;

    invoke-virtual {v0, p0, p1}, Lcom/ibm/icu/impl/CalendarCache;->get(J)J

    move-result-wide v0

    .line 447
    sget-wide v2, Lcom/ibm/icu/impl/CalendarCache;->EMPTY:J

    cmp-long v4, v0, v2

    if-nez v4, :cond_2

    long-to-double v0, p0

    const-wide v2, 0x403d87d4abcb41d5L    # 29.530588853

    .line 450
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-long v0, v0

    const-wide/32 v2, 0x5265c00

    mul-long v0, v0, v2

    const-wide v4, -0x26ac5419b000L

    add-long/2addr v0, v4

    .line 453
    invoke-static {v0, v1}, Lcom/ibm/icu/util/IslamicCalendar;->moonAge(J)D

    .line 455
    invoke-static {v0, v1}, Lcom/ibm/icu/util/IslamicCalendar;->moonAge(J)D

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmpl-double v10, v6, v8

    if-ltz v10, :cond_1

    :cond_0
    sub-long/2addr v0, v2

    .line 459
    invoke-static {v0, v1}, Lcom/ibm/icu/util/IslamicCalendar;->moonAge(J)D

    move-result-wide v6

    cmpl-double v10, v6, v8

    if-gez v10, :cond_0

    goto :goto_0

    :cond_1
    add-long/2addr v0, v2

    .line 466
    invoke-static {v0, v1}, Lcom/ibm/icu/util/IslamicCalendar;->moonAge(J)D

    move-result-wide v6

    cmpg-double v10, v6, v8

    if-ltz v10, :cond_1

    :goto_0
    sub-long/2addr v0, v4

    .line 470
    div-long/2addr v0, v2

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    .line 472
    sget-object v2, Lcom/ibm/icu/util/IslamicCalendar;->cache:Lcom/ibm/icu/impl/CalendarCache;

    invoke-virtual {v2, p0, p1, v0, v1}, Lcom/ibm/icu/impl/CalendarCache;->put(JJ)V

    :cond_2
    return-wide v0
.end method

.method private yearStart(I)J
    .locals 6

    .line 408
    iget-boolean v0, p0, Lcom/ibm/icu/util/IslamicCalendar;->civil:Z

    if-eqz v0, :cond_0

    add-int/lit8 v0, p1, -0x1

    mul-int/lit16 v0, v0, 0x162

    int-to-long v0, v0

    mul-int/lit8 p1, p1, 0xb

    add-int/lit8 p1, p1, 0x3

    int-to-double v2, p1

    const-wide/high16 v4, 0x403e000000000000L    # 30.0

    .line 409
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-long v2, v2

    add-long/2addr v0, v2

    return-wide v0

    :cond_0
    add-int/lit8 p1, p1, -0x1

    mul-int/lit8 p1, p1, 0xc

    int-to-long v0, p1

    .line 411
    invoke-static {v0, v1}, Lcom/ibm/icu/util/IslamicCalendar;->trueMonthStart(J)J

    move-result-wide v0

    return-wide v0
.end method


# virtual methods
.method public getType()Ljava/lang/String;
    .locals 1

    const-string v0, "islamic"

    return-object v0
.end method

.method protected handleComputeFields(I)V
    .locals 9

    const v0, 0x1dbb18

    sub-int/2addr p1, v0

    int-to-long v0, p1

    .line 611
    iget-boolean p1, p0, Lcom/ibm/icu/util/IslamicCalendar;->civil:Z

    const/4 v2, 0x1

    if-eqz p1, :cond_0

    const-wide/16 v3, 0x1e

    mul-long v3, v3, v0

    const-wide/16 v5, 0x2996

    add-long/2addr v3, v5

    long-to-double v3, v3

    const-wide v5, 0x40c4c38000000000L    # 10631.0

    .line 613
    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int p1, v3

    const-wide/16 v3, 0x1d

    sub-long v3, v0, v3

    .line 614
    invoke-direct {p0, p1}, Lcom/ibm/icu/util/IslamicCalendar;->yearStart(I)J

    move-result-wide v5

    sub-long/2addr v3, v5

    long-to-double v3, v3

    const-wide v5, 0x403d800000000000L    # 29.5

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v3, v3

    const/16 v4, 0xb

    .line 615
    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 616
    invoke-direct {p0, p1, v3}, Lcom/ibm/icu/util/IslamicCalendar;->monthStart(II)J

    goto :goto_1

    :cond_0
    long-to-double v3, v0

    const-wide v5, 0x403d87d4abcb41d5L    # 29.530588853

    .line 619
    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int p1, v3

    int-to-double v3, p1

    .line 621
    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v5

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-long v3, v3

    sub-long v3, v0, v3

    const-wide/16 v5, 0x19

    cmp-long v7, v3, v5

    if-ltz v7, :cond_1

    .line 623
    invoke-virtual {p0}, Lcom/ibm/icu/util/IslamicCalendar;->internalGetTimeInMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/ibm/icu/util/IslamicCalendar;->moonAge(J)D

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmpl-double v7, v3, v5

    if-lez v7, :cond_1

    add-int/lit8 p1, p1, 0x1

    :cond_1
    :goto_0
    int-to-long v3, p1

    .line 630
    invoke-static {v3, v4}, Lcom/ibm/icu/util/IslamicCalendar;->trueMonthStart(J)J

    move-result-wide v3

    cmp-long v5, v3, v0

    if-lez v5, :cond_2

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    .line 635
    :cond_2
    div-int/lit8 v3, p1, 0xc

    add-int/2addr v3, v2

    .line 636
    rem-int/lit8 p1, p1, 0xc

    move v8, v3

    move v3, p1

    move p1, v8

    .line 639
    :goto_1
    invoke-direct {p0, p1, v3}, Lcom/ibm/icu/util/IslamicCalendar;->monthStart(II)J

    move-result-wide v4

    sub-long v4, v0, v4

    long-to-int v5, v4

    add-int/2addr v5, v2

    const/4 v4, 0x0

    .line 642
    invoke-direct {p0, p1, v4}, Lcom/ibm/icu/util/IslamicCalendar;->monthStart(II)J

    move-result-wide v6

    sub-long/2addr v0, v6

    const-wide/16 v6, 0x1

    add-long/2addr v0, v6

    long-to-int v1, v0

    .line 644
    invoke-virtual {p0, v4, v4}, Lcom/ibm/icu/util/IslamicCalendar;->internalSet(II)V

    .line 645
    invoke-virtual {p0, v2, p1}, Lcom/ibm/icu/util/IslamicCalendar;->internalSet(II)V

    const/16 v0, 0x13

    .line 646
    invoke-virtual {p0, v0, p1}, Lcom/ibm/icu/util/IslamicCalendar;->internalSet(II)V

    const/4 p1, 0x2

    .line 647
    invoke-virtual {p0, p1, v3}, Lcom/ibm/icu/util/IslamicCalendar;->internalSet(II)V

    const/4 p1, 0x5

    .line 648
    invoke-virtual {p0, p1, v5}, Lcom/ibm/icu/util/IslamicCalendar;->internalSet(II)V

    const/4 p1, 0x6

    .line 649
    invoke-virtual {p0, p1, v1}, Lcom/ibm/icu/util/IslamicCalendar;->internalSet(II)V

    return-void
.end method

.method protected handleComputeMonthStart(IIZ)I
    .locals 0

    .line 570
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/util/IslamicCalendar;->monthStart(II)J

    move-result-wide p1

    long-to-int p2, p1

    const p1, 0x1dbb17

    add-int/2addr p2, p1

    return p2
.end method

.method protected handleGetExtendedYear()I
    .locals 3

    const/16 v0, 0x13

    const/4 v1, 0x1

    .line 582
    invoke-virtual {p0, v0, v1}, Lcom/ibm/icu/util/IslamicCalendar;->newerField(II)I

    move-result v2

    if-ne v2, v0, :cond_0

    .line 583
    invoke-virtual {p0, v0, v1}, Lcom/ibm/icu/util/IslamicCalendar;->internalGet(II)I

    move-result v0

    goto :goto_0

    .line 585
    :cond_0
    invoke-virtual {p0, v1, v1}, Lcom/ibm/icu/util/IslamicCalendar;->internalGet(II)I

    move-result v0

    :goto_0
    return v0
.end method

.method protected handleGetLimit(II)I
    .locals 1

    .line 369
    sget-object v0, Lcom/ibm/icu/util/IslamicCalendar;->LIMITS:[[I

    aget-object p1, v0, p1

    aget p1, p1, p2

    return p1
.end method

.method protected handleGetMonthLength(II)I
    .locals 2

    .line 536
    iget-boolean v0, p0, Lcom/ibm/icu/util/IslamicCalendar;->civil:Z

    if-eqz v0, :cond_0

    add-int/lit8 v0, p2, 0x1

    .line 537
    rem-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0x1d

    const/16 v1, 0xb

    if-ne p2, v1, :cond_1

    .line 538
    invoke-static {p1}, Lcom/ibm/icu/util/IslamicCalendar;->civilLeapYear(I)Z

    move-result p1

    if-eqz p1, :cond_1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    add-int/lit8 p1, p1, -0x1

    mul-int/lit8 p1, p1, 0xc

    add-int/2addr p1, p2

    add-int/lit8 p2, p1, 0x1

    int-to-long v0, p2

    .line 543
    invoke-static {v0, v1}, Lcom/ibm/icu/util/IslamicCalendar;->trueMonthStart(J)J

    move-result-wide v0

    int-to-long p1, p1

    invoke-static {p1, p2}, Lcom/ibm/icu/util/IslamicCalendar;->trueMonthStart(J)J

    move-result-wide p1

    sub-long/2addr v0, p1

    long-to-int v0, v0

    :cond_1
    :goto_0
    return v0
.end method

.method protected handleGetYearLength(I)I
    .locals 4

    .line 553
    iget-boolean v0, p0, Lcom/ibm/icu/util/IslamicCalendar;->civil:Z

    if-eqz v0, :cond_0

    .line 554
    invoke-static {p1}, Lcom/ibm/icu/util/IslamicCalendar;->civilLeapYear(I)Z

    move-result p1

    add-int/lit16 p1, p1, 0x162

    return p1

    :cond_0
    add-int/lit8 p1, p1, -0x1

    mul-int/lit8 p1, p1, 0xc

    add-int/lit8 v0, p1, 0xc

    int-to-long v0, v0

    .line 557
    invoke-static {v0, v1}, Lcom/ibm/icu/util/IslamicCalendar;->trueMonthStart(J)J

    move-result-wide v0

    int-to-long v2, p1

    invoke-static {v2, v3}, Lcom/ibm/icu/util/IslamicCalendar;->trueMonthStart(J)J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-int p1, v0

    return p1
.end method

.method public isCivil()Z
    .locals 1

    .line 328
    iget-boolean v0, p0, Lcom/ibm/icu/util/IslamicCalendar;->civil:Z

    return v0
.end method

.method public setCivil(Z)V
    .locals 2

    .line 311
    iget-boolean v0, p0, Lcom/ibm/icu/util/IslamicCalendar;->civil:Z

    if-eq v0, p1, :cond_0

    .line 314
    invoke-virtual {p0}, Lcom/ibm/icu/util/IslamicCalendar;->getTimeInMillis()J

    move-result-wide v0

    .line 315
    iput-boolean p1, p0, Lcom/ibm/icu/util/IslamicCalendar;->civil:Z

    .line 316
    invoke-virtual {p0}, Lcom/ibm/icu/util/IslamicCalendar;->clear()V

    .line 317
    invoke-virtual {p0, v0, v1}, Lcom/ibm/icu/util/IslamicCalendar;->setTimeInMillis(J)V

    :cond_0
    return-void
.end method
