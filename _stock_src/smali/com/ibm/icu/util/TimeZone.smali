.class public abstract Lcom/ibm/icu/util/TimeZone;
.super Ljava/lang/Object;
.source "TimeZone.java"

# interfaces
.implements Ljava/io/Serializable;
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ibm/icu/util/TimeZone$SystemTimeZoneType;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field public static final GENERIC_LOCATION:I = 0x7

.field public static final LONG:I = 0x1

.field public static final LONG_GENERIC:I = 0x3

.field public static final LONG_GMT:I = 0x5

.field public static final SHORT:I = 0x0

.field public static final SHORT_COMMONLY_USED:I = 0x6

.field public static final SHORT_GENERIC:I = 0x2

.field public static final SHORT_GMT:I = 0x4

.field public static final TIMEZONE_ICU:I = 0x0

.field public static final TIMEZONE_JDK:I = 0x1

.field private static TZDATA_VERSION:Ljava/lang/String; = null

.field private static final TZIMPL_CONFIG_ICU:Ljava/lang/String; = "ICU"

.field private static final TZIMPL_CONFIG_JDK:Ljava/lang/String; = "JDK"

.field private static final TZIMPL_CONFIG_KEY:Ljava/lang/String; = "com.ibm.icu.util.TimeZone.DefaultTimeZoneType"

.field private static TZ_IMPL:I = 0x0

.field public static TimeZoneLogger:Lcom/ibm/icu/impl/ICULogger; = null

.field public static final UNKNOWN_ZONE_ID:Ljava/lang/String; = "Etc/Unknown"

.field private static defaultZone:Lcom/ibm/icu/util/TimeZone; = null

.field private static final serialVersionUID:J = -0xa5690eb38a351bfL


# instance fields
.field private ID:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 114
    const-class v0, Lcom/ibm/icu/util/TimeZone;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ibm/icu/impl/ICULogger;->getICULogger(Ljava/lang/String;)Lcom/ibm/icu/impl/ICULogger;

    move-result-object v0

    sput-object v0, Lcom/ibm/icu/util/TimeZone;->TimeZoneLogger:Lcom/ibm/icu/impl/ICULogger;

    const/4 v0, 0x0

    .line 1031
    sput-object v0, Lcom/ibm/icu/util/TimeZone;->defaultZone:Lcom/ibm/icu/util/TimeZone;

    .line 1036
    sput-object v0, Lcom/ibm/icu/util/TimeZone;->TZDATA_VERSION:Ljava/lang/String;

    const/4 v0, 0x0

    .line 1041
    sput v0, Lcom/ibm/icu/util/TimeZone;->TZ_IMPL:I

    const-string v0, "com.ibm.icu.util.TimeZone.DefaultTimeZoneType"

    const-string v1, "ICU"

    .line 1051
    invoke-static {v0, v1}, Lcom/ibm/icu/impl/ICUConfig;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "JDK"

    .line 1052
    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 1053
    sput v0, Lcom/ibm/icu/util/TimeZone;->TZ_IMPL:I

    :cond_0
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private _getDisplayName(IZLcom/ibm/icu/util/ULocale;)Ljava/lang/String;
    .locals 11

    if-eqz p3, :cond_16

    const/4 v0, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x7

    const/4 v3, 0x0

    if-eq p1, v2, :cond_d

    if-eq p1, v0, :cond_d

    if-ne p1, v1, :cond_0

    goto/16 :goto_5

    :cond_0
    const/4 v0, 0x4

    const/4 v1, 0x5

    if-eq p1, v1, :cond_9

    if-ne p1, v0, :cond_1

    goto :goto_3

    .line 540
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 541
    invoke-static {p3}, Lcom/ibm/icu/text/TimeZoneNames;->getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/TimeZoneNames;

    move-result-object v2

    if-eqz p1, :cond_6

    const/4 v4, 0x1

    if-eq p1, v4, :cond_4

    const/4 v4, 0x6

    if-eq p1, v4, :cond_2

    goto :goto_1

    :cond_2
    if-eqz p2, :cond_3

    .line 551
    sget-object p1, Lcom/ibm/icu/text/TimeZoneNames$NameType;->SHORT_DAYLIGHT_COMMONLY_USED:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    goto :goto_0

    :cond_3
    sget-object p1, Lcom/ibm/icu/text/TimeZoneNames$NameType;->SHORT_STANDARD_COMMONLY_USED:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    :goto_0
    move-object v3, p1

    goto :goto_1

    :cond_4
    if-eqz p2, :cond_5

    .line 545
    sget-object p1, Lcom/ibm/icu/text/TimeZoneNames$NameType;->LONG_DAYLIGHT:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    goto :goto_0

    :cond_5
    sget-object p1, Lcom/ibm/icu/text/TimeZoneNames$NameType;->LONG_STANDARD:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    goto :goto_0

    :cond_6
    if-eqz p2, :cond_7

    .line 548
    sget-object p1, Lcom/ibm/icu/text/TimeZoneNames$NameType;->SHORT_DAYLIGHT:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    goto :goto_0

    :cond_7
    sget-object p1, Lcom/ibm/icu/text/TimeZoneNames$NameType;->SHORT_STANDARD:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    goto :goto_0

    .line 554
    :goto_1
    invoke-static {p0}, Lcom/ibm/icu/impl/ZoneMeta;->getCanonicalCLDRID(Lcom/ibm/icu/util/TimeZone;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1, v3, v0, v1}, Lcom/ibm/icu/text/TimeZoneNames;->getDisplayName(Ljava/lang/String;Lcom/ibm/icu/text/TimeZoneNames$NameType;J)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_15

    .line 557
    invoke-static {p3}, Lcom/ibm/icu/text/TimeZoneFormat;->getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/TimeZoneFormat;

    move-result-object p1

    if-eqz p2, :cond_8

    .line 558
    invoke-virtual {p0}, Lcom/ibm/icu/util/TimeZone;->useDaylightTime()Z

    move-result p2

    if-eqz p2, :cond_8

    invoke-virtual {p0}, Lcom/ibm/icu/util/TimeZone;->getRawOffset()I

    move-result p2

    invoke-virtual {p0}, Lcom/ibm/icu/util/TimeZone;->getDSTSavings()I

    move-result p3

    add-int/2addr p2, p3

    goto :goto_2

    :cond_8
    invoke-virtual {p0}, Lcom/ibm/icu/util/TimeZone;->getRawOffset()I

    move-result p2

    .line 559
    :goto_2
    invoke-virtual {p1, p2}, Lcom/ibm/icu/text/TimeZoneFormat;->formatOffsetLocalizedGMT(I)Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_8

    .line 525
    :cond_9
    :goto_3
    invoke-static {p3}, Lcom/ibm/icu/text/TimeZoneFormat;->getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/TimeZoneFormat;

    move-result-object p3

    if-eqz p2, :cond_a

    .line 526
    invoke-virtual {p0}, Lcom/ibm/icu/util/TimeZone;->useDaylightTime()Z

    move-result p2

    if-eqz p2, :cond_a

    invoke-virtual {p0}, Lcom/ibm/icu/util/TimeZone;->getRawOffset()I

    move-result p2

    invoke-virtual {p0}, Lcom/ibm/icu/util/TimeZone;->getDSTSavings()I

    move-result v2

    add-int/2addr p2, v2

    goto :goto_4

    :cond_a
    invoke-virtual {p0}, Lcom/ibm/icu/util/TimeZone;->getRawOffset()I

    move-result p2

    :goto_4
    if-eq p1, v0, :cond_c

    if-eq p1, v1, :cond_b

    goto/16 :goto_7

    .line 529
    :cond_b
    invoke-virtual {p3, p2}, Lcom/ibm/icu/text/TimeZoneFormat;->formatOffsetLocalizedGMT(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_7

    .line 532
    :cond_c
    invoke-virtual {p3, p2}, Lcom/ibm/icu/text/TimeZoneFormat;->formatOffsetRFC822(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_7

    .line 498
    :cond_d
    :goto_5
    invoke-static {p3}, Lcom/ibm/icu/text/TimeZoneFormat;->getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/TimeZoneFormat;

    move-result-object p3

    .line 499
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 500
    new-instance v10, Lcom/ibm/icu/util/Output;

    sget-object v4, Lcom/ibm/icu/text/TimeZoneFormat$TimeType;->UNKNOWN:Lcom/ibm/icu/text/TimeZoneFormat$TimeType;

    invoke-direct {v10, v4}, Lcom/ibm/icu/util/Output;-><init>(Ljava/lang/Object;)V

    if-eq p1, v1, :cond_10

    if-eq p1, v0, :cond_f

    if-eq p1, v2, :cond_e

    goto :goto_6

    .line 504
    :cond_e
    sget-object v5, Lcom/ibm/icu/text/TimeZoneFormat$Style;->GENERIC_LOCATION:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    move-object v4, p3

    move-object v6, p0

    move-object v9, v10

    invoke-virtual/range {v4 .. v9}, Lcom/ibm/icu/text/TimeZoneFormat;->format(Lcom/ibm/icu/text/TimeZoneFormat$Style;Lcom/ibm/icu/util/TimeZone;JLcom/ibm/icu/util/Output;)Ljava/lang/String;

    move-result-object v3

    goto :goto_6

    .line 507
    :cond_f
    sget-object v5, Lcom/ibm/icu/text/TimeZoneFormat$Style;->GENERIC_LONG:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    move-object v4, p3

    move-object v6, p0

    move-object v9, v10

    invoke-virtual/range {v4 .. v9}, Lcom/ibm/icu/text/TimeZoneFormat;->format(Lcom/ibm/icu/text/TimeZoneFormat$Style;Lcom/ibm/icu/util/TimeZone;JLcom/ibm/icu/util/Output;)Ljava/lang/String;

    move-result-object v3

    goto :goto_6

    .line 510
    :cond_10
    sget-object v5, Lcom/ibm/icu/text/TimeZoneFormat$Style;->GENERIC_SHORT:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    move-object v4, p3

    move-object v6, p0

    move-object v9, v10

    invoke-virtual/range {v4 .. v9}, Lcom/ibm/icu/text/TimeZoneFormat;->format(Lcom/ibm/icu/text/TimeZoneFormat$Style;Lcom/ibm/icu/util/TimeZone;JLcom/ibm/icu/util/Output;)Ljava/lang/String;

    move-result-object v3

    :goto_6
    if-eqz p2, :cond_11

    .line 517
    iget-object p1, v10, Lcom/ibm/icu/util/Output;->value:Ljava/lang/Object;

    sget-object v0, Lcom/ibm/icu/text/TimeZoneFormat$TimeType;->STANDARD:Lcom/ibm/icu/text/TimeZoneFormat$TimeType;

    if-eq p1, v0, :cond_12

    :cond_11
    if-nez p2, :cond_14

    iget-object p1, v10, Lcom/ibm/icu/util/Output;->value:Ljava/lang/Object;

    sget-object v0, Lcom/ibm/icu/text/TimeZoneFormat$TimeType;->DAYLIGHT:Lcom/ibm/icu/text/TimeZoneFormat$TimeType;

    if-ne p1, v0, :cond_14

    .line 519
    :cond_12
    invoke-virtual {p0}, Lcom/ibm/icu/util/TimeZone;->getRawOffset()I

    move-result p1

    if-eqz p2, :cond_13

    invoke-virtual {p0}, Lcom/ibm/icu/util/TimeZone;->getDSTSavings()I

    move-result p2

    add-int/2addr p1, p2

    .line 520
    :cond_13
    invoke-virtual {p3, p1}, Lcom/ibm/icu/text/TimeZoneFormat;->formatOffsetLocalizedGMT(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_8

    :cond_14
    :goto_7
    move-object p1, v3

    :cond_15
    :goto_8
    return-object p1

    .line 491
    :cond_16
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "locale is null"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    goto :goto_a

    :goto_9
    throw p1

    :goto_a
    goto :goto_9
.end method

.method public static countEquivalentIDs(Ljava/lang/String;)I
    .locals 0

    .line 785
    invoke-static {p0}, Lcom/ibm/icu/impl/ZoneMeta;->countEquivalentIDs(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getAvailableIDs(Lcom/ibm/icu/util/TimeZone$SystemTimeZoneType;Ljava/lang/String;Ljava/lang/Integer;)Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ibm/icu/util/TimeZone$SystemTimeZoneType;",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 717
    invoke-static {p0, p1, p2}, Lcom/ibm/icu/impl/ZoneMeta;->getAvailableIDs(Lcom/ibm/icu/util/TimeZone$SystemTimeZoneType;Ljava/lang/String;Ljava/lang/Integer;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public static getAvailableIDs()[Ljava/lang/String;
    .locals 2

    .line 766
    sget-object v0, Lcom/ibm/icu/util/TimeZone$SystemTimeZoneType;->ANY:Lcom/ibm/icu/util/TimeZone$SystemTimeZoneType;

    const/4 v1, 0x0

    invoke-static {v0, v1, v1}, Lcom/ibm/icu/util/TimeZone;->getAvailableIDs(Lcom/ibm/icu/util/TimeZone$SystemTimeZoneType;Ljava/lang/String;Ljava/lang/Integer;)Ljava/util/Set;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    .line 767
    invoke-interface {v0, v1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method public static getAvailableIDs(I)[Ljava/lang/String;
    .locals 2

    .line 733
    sget-object v0, Lcom/ibm/icu/util/TimeZone$SystemTimeZoneType;->ANY:Lcom/ibm/icu/util/TimeZone$SystemTimeZoneType;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Lcom/ibm/icu/util/TimeZone;->getAvailableIDs(Lcom/ibm/icu/util/TimeZone$SystemTimeZoneType;Ljava/lang/String;Ljava/lang/Integer;)Ljava/util/Set;

    move-result-object p0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    .line 734
    invoke-interface {p0, v0}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method public static getAvailableIDs(Ljava/lang/String;)[Ljava/lang/String;
    .locals 2

    .line 751
    sget-object v0, Lcom/ibm/icu/util/TimeZone$SystemTimeZoneType;->ANY:Lcom/ibm/icu/util/TimeZone$SystemTimeZoneType;

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Lcom/ibm/icu/util/TimeZone;->getAvailableIDs(Lcom/ibm/icu/util/TimeZone$SystemTimeZoneType;Ljava/lang/String;Ljava/lang/Integer;)Ljava/util/Set;

    move-result-object p0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    .line 752
    invoke-interface {p0, v0}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method public static getCanonicalID(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 948
    invoke-static {p0, v0}, Lcom/ibm/icu/util/TimeZone;->getCanonicalID(Ljava/lang/String;[Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getCanonicalID(Ljava/lang/String;[Z)Ljava/lang/String;
    .locals 3

    const-string v0, "Etc/Unknown"

    const/4 v1, 0x0

    if-eqz p0, :cond_2

    .line 966
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_2

    .line 967
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 972
    :cond_0
    invoke-static {p0}, Lcom/ibm/icu/impl/ZoneMeta;->getCanonicalCLDRID(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    .line 976
    :cond_1
    invoke-static {p0}, Lcom/ibm/icu/impl/ZoneMeta;->getCustomID(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    const/4 p0, 0x0

    :goto_1
    if-eqz p1, :cond_3

    .line 981
    aput-boolean p0, p1, v1

    :cond_3
    return-object v0
.end method

.method public static declared-synchronized getDefault()Lcom/ibm/icu/util/TimeZone;
    .locals 3

    const-class v0, Lcom/ibm/icu/util/TimeZone;

    monitor-enter v0

    .line 819
    :try_start_0
    sget-object v1, Lcom/ibm/icu/util/TimeZone;->defaultZone:Lcom/ibm/icu/util/TimeZone;

    if-nez v1, :cond_1

    .line 820
    sget v1, Lcom/ibm/icu/util/TimeZone;->TZ_IMPL:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 821
    new-instance v1, Lcom/ibm/icu/impl/JavaTimeZone;

    invoke-direct {v1}, Lcom/ibm/icu/impl/JavaTimeZone;-><init>()V

    sput-object v1, Lcom/ibm/icu/util/TimeZone;->defaultZone:Lcom/ibm/icu/util/TimeZone;

    goto :goto_0

    .line 823
    :cond_0
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v1

    .line 824
    invoke-virtual {v1}, Ljava/util/TimeZone;->getID()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/ibm/icu/util/TimeZone;->getTimeZone(Ljava/lang/String;)Lcom/ibm/icu/util/TimeZone;

    move-result-object v1

    sput-object v1, Lcom/ibm/icu/util/TimeZone;->defaultZone:Lcom/ibm/icu/util/TimeZone;

    .line 827
    :cond_1
    :goto_0
    sget-object v1, Lcom/ibm/icu/util/TimeZone;->defaultZone:Lcom/ibm/icu/util/TimeZone;

    invoke-virtual {v1}, Lcom/ibm/icu/util/TimeZone;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ibm/icu/util/TimeZone;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static getDefaultTimeZoneType()I
    .locals 1

    .line 697
    sget v0, Lcom/ibm/icu/util/TimeZone;->TZ_IMPL:I

    return v0
.end method

.method public static getEquivalentID(Ljava/lang/String;I)Ljava/lang/String;
    .locals 0

    .line 808
    invoke-static {p0, p1}, Lcom/ibm/icu/impl/ZoneMeta;->getEquivalentID(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getRegion(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, "Etc/Unknown"

    .line 1006
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1007
    invoke-static {p0}, Lcom/ibm/icu/impl/ZoneMeta;->getRegion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    return-object v0

    .line 1011
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown system zone id: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static declared-synchronized getTZDataVersion()Ljava/lang/String;
    .locals 3

    const-class v0, Lcom/ibm/icu/util/TimeZone;

    monitor-enter v0

    .line 929
    :try_start_0
    sget-object v1, Lcom/ibm/icu/util/TimeZone;->TZDATA_VERSION:Ljava/lang/String;

    if-nez v1, :cond_0

    const-string v1, "com/ibm/icu/impl/data/icudt48b"

    const-string/jumbo v2, "zoneinfo64"

    .line 930
    invoke-static {v1, v2}, Lcom/ibm/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v1

    const-string v2, "TZVersion"

    .line 932
    invoke-virtual {v1, v2}, Lcom/ibm/icu/util/UResourceBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/ibm/icu/util/TimeZone;->TZDATA_VERSION:Ljava/lang/String;

    .line 934
    :cond_0
    sget-object v1, Lcom/ibm/icu/util/TimeZone;->TZDATA_VERSION:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized getTimeZone(Ljava/lang/String;)Lcom/ibm/icu/util/TimeZone;
    .locals 2

    const-class v0, Lcom/ibm/icu/util/TimeZone;

    monitor-enter v0

    .line 630
    :try_start_0
    sget v1, Lcom/ibm/icu/util/TimeZone;->TZ_IMPL:I

    invoke-static {p0, v1}, Lcom/ibm/icu/util/TimeZone;->getTimeZone(Ljava/lang/String;I)Lcom/ibm/icu/util/TimeZone;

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

.method public static declared-synchronized getTimeZone(Ljava/lang/String;I)Lcom/ibm/icu/util/TimeZone;
    .locals 3

    const-class v0, Lcom/ibm/icu/util/TimeZone;

    monitor-enter v0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    .line 647
    :try_start_0
    new-instance p1, Lcom/ibm/icu/impl/JavaTimeZone;

    invoke-direct {p1, p0}, Lcom/ibm/icu/impl/JavaTimeZone;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_0
    if-eqz p0, :cond_4

    .line 660
    invoke-static {p0}, Lcom/ibm/icu/impl/ZoneMeta;->getSystemTimeZone(Ljava/lang/String;)Lcom/ibm/icu/util/TimeZone;

    move-result-object p1

    if-nez p1, :cond_1

    .line 663
    invoke-static {p0}, Lcom/ibm/icu/impl/ZoneMeta;->getCustomTimeZone(Ljava/lang/String;)Lcom/ibm/icu/util/TimeZone;

    move-result-object p1

    :cond_1
    if-nez p1, :cond_3

    .line 667
    sget-object p1, Lcom/ibm/icu/util/TimeZone;->TimeZoneLogger:Lcom/ibm/icu/impl/ICULogger;

    if-eqz p1, :cond_2

    sget-object p1, Lcom/ibm/icu/util/TimeZone;->TimeZoneLogger:Lcom/ibm/icu/impl/ICULogger;

    invoke-virtual {p1}, Lcom/ibm/icu/impl/ICULogger;->isLoggingOn()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 668
    sget-object p1, Lcom/ibm/icu/util/TimeZone;->TimeZoneLogger:Lcom/ibm/icu/impl/ICULogger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\" is a bogus id so timezone is falling back to Etc/Unknown(GMT)."

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/ibm/icu/impl/ICULogger;->warning(Ljava/lang/String;)V

    .line 671
    :cond_2
    new-instance p1, Lcom/ibm/icu/util/SimpleTimeZone;

    const/4 p0, 0x0

    const-string v1, "Etc/Unknown"

    invoke-direct {p1, p0, v1}, Lcom/ibm/icu/util/SimpleTimeZone;-><init>(ILjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 674
    :cond_3
    :goto_0
    monitor-exit v0

    return-object p1

    .line 658
    :cond_4
    :try_start_1
    new-instance p0, Ljava/lang/NullPointerException;

    invoke-direct {p0}, Ljava/lang/NullPointerException;-><init>()V

    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_1
    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized setDefault(Lcom/ibm/icu/util/TimeZone;)V
    .locals 5

    const-class v0, Lcom/ibm/icu/util/TimeZone;

    monitor-enter v0

    .line 839
    :try_start_0
    sput-object p0, Lcom/ibm/icu/util/TimeZone;->defaultZone:Lcom/ibm/icu/util/TimeZone;

    .line 841
    instance-of v1, p0, Lcom/ibm/icu/impl/JavaTimeZone;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 842
    check-cast p0, Lcom/ibm/icu/impl/JavaTimeZone;

    invoke-virtual {p0}, Lcom/ibm/icu/impl/JavaTimeZone;->unwrap()Ljava/util/TimeZone;

    move-result-object v2

    goto :goto_1

    :cond_0
    if-eqz p0, :cond_3

    .line 848
    instance-of v1, p0, Lcom/ibm/icu/impl/OlsonTimeZone;

    if-eqz v1, :cond_2

    .line 857
    invoke-virtual {p0}, Lcom/ibm/icu/util/TimeZone;->getID()Ljava/lang/String;

    move-result-object v1

    .line 858
    invoke-static {v1}, Lj$/util/DesugarTimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v3

    .line 859
    invoke-virtual {v3}, Ljava/util/TimeZone;->getID()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    move-object v2, v3

    :cond_2
    :goto_0
    if-nez v2, :cond_3

    .line 865
    invoke-static {p0}, Lcom/ibm/icu/impl/TimeZoneAdapter;->wrap(Lcom/ibm/icu/util/TimeZone;)Ljava/util/TimeZone;

    move-result-object v2

    .line 869
    :cond_3
    :goto_1
    invoke-static {v2}, Ljava/util/TimeZone;->setDefault(Ljava/util/TimeZone;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 870
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized setDefaultTimeZoneType(I)V
    .locals 2

    const-class v0, Lcom/ibm/icu/util/TimeZone;

    monitor-enter v0

    if-eqz p0, :cond_1

    const/4 v1, 0x1

    if-ne p0, v1, :cond_0

    goto :goto_0

    .line 685
    :cond_0
    :try_start_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid timezone type"

    invoke-direct {p0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 687
    :cond_1
    :goto_0
    sput p0, Lcom/ibm/icu/util/TimeZone;->TZ_IMPL:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 688
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 2

    .line 893
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/util/TimeZone;

    .line 894
    iget-object v1, p0, Lcom/ibm/icu/util/TimeZone;->ID:Ljava/lang/String;

    iput-object v1, v0, Lcom/ibm/icu/util/TimeZone;->ID:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 897
    :catch_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    if-ne p0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    if-eqz p1, :cond_2

    .line 907
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 908
    :cond_1
    iget-object v0, p0, Lcom/ibm/icu/util/TimeZone;->ID:Ljava/lang/String;

    check-cast p1, Lcom/ibm/icu/util/TimeZone;

    iget-object p1, p1, Lcom/ibm/icu/util/TimeZone;->ID:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public getDSTSavings()I
    .locals 1

    .line 583
    invoke-virtual {p0}, Lcom/ibm/icu/util/TimeZone;->useDaylightTime()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x36ee80

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final getDisplayName()Ljava/lang/String;
    .locals 3

    .line 386
    sget-object v0, Lcom/ibm/icu/util/ULocale$Category;->DISPLAY:Lcom/ibm/icu/util/ULocale$Category;

    invoke-static {v0}, Lcom/ibm/icu/util/ULocale;->getDefault(Lcom/ibm/icu/util/ULocale$Category;)Lcom/ibm/icu/util/ULocale;

    move-result-object v0

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/ibm/icu/util/TimeZone;->_getDisplayName(IZLcom/ibm/icu/util/ULocale;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getDisplayName(Lcom/ibm/icu/util/ULocale;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x3

    const/4 v1, 0x0

    .line 416
    invoke-direct {p0, v0, v1, p1}, Lcom/ibm/icu/util/TimeZone;->_getDisplayName(IZLcom/ibm/icu/util/ULocale;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getDisplayName(Ljava/util/Locale;)Ljava/lang/String;
    .locals 2

    .line 401
    invoke-static {p1}, Lcom/ibm/icu/util/ULocale;->forLocale(Ljava/util/Locale;)Lcom/ibm/icu/util/ULocale;

    move-result-object p1

    const/4 v0, 0x3

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, p1}, Lcom/ibm/icu/util/TimeZone;->_getDisplayName(IZLcom/ibm/icu/util/ULocale;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getDisplayName(ZI)Ljava/lang/String;
    .locals 1

    .line 435
    sget-object v0, Lcom/ibm/icu/util/ULocale$Category;->DISPLAY:Lcom/ibm/icu/util/ULocale$Category;

    invoke-static {v0}, Lcom/ibm/icu/util/ULocale;->getDefault(Lcom/ibm/icu/util/ULocale$Category;)Lcom/ibm/icu/util/ULocale;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Lcom/ibm/icu/util/TimeZone;->getDisplayName(ZILcom/ibm/icu/util/ULocale;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getDisplayName(ZILcom/ibm/icu/util/ULocale;)Ljava/lang/String;
    .locals 1

    if-ltz p2, :cond_0

    const/4 v0, 0x7

    if-gt p2, v0, :cond_0

    .line 481
    invoke-direct {p0, p2, p1, p3}, Lcom/ibm/icu/util/TimeZone;->_getDisplayName(IZLcom/ibm/icu/util/ULocale;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 478
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Illegal style: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getDisplayName(ZILjava/util/Locale;)Ljava/lang/String;
    .locals 0

    .line 456
    invoke-static {p3}, Lcom/ibm/icu/util/ULocale;->forLocale(Ljava/util/Locale;)Lcom/ibm/icu/util/ULocale;

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/ibm/icu/util/TimeZone;->getDisplayName(ZILcom/ibm/icu/util/ULocale;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getID()Ljava/lang/String;
    .locals 1

    .line 359
    iget-object v0, p0, Lcom/ibm/icu/util/TimeZone;->ID:Ljava/lang/String;

    return-object v0
.end method

.method public abstract getOffset(IIIIII)I
.end method

.method public getOffset(J)I
    .locals 2

    const/4 v0, 0x2

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 279
    invoke-virtual {p0, p1, p2, v1, v0}, Lcom/ibm/icu/util/TimeZone;->getOffset(JZ[I)V

    .line 280
    aget p1, v0, v1

    const/4 p2, 0x1

    aget p2, v0, p2

    add-int/2addr p1, p2

    return p1
.end method

.method public getOffset(JZ[I)V
    .locals 11

    .line 305
    invoke-virtual {p0}, Lcom/ibm/icu/util/TimeZone;->getRawOffset()I

    move-result v0

    const/4 v1, 0x0

    aput v0, p4, v1

    if-nez p3, :cond_0

    .line 307
    aget v0, p4, v1

    int-to-long v2, v0

    add-long/2addr p1, v2

    :cond_0
    const/4 v0, 0x6

    new-array v0, v0, [I

    const/4 v2, 0x0

    .line 324
    :goto_0
    invoke-static {p1, p2, v0}, Lcom/ibm/icu/impl/Grego;->timeToFields(J[I)[I

    const/4 v4, 0x1

    .line 325
    aget v5, v0, v1

    const/4 v10, 0x1

    aget v6, v0, v10

    const/4 v3, 0x2

    aget v7, v0, v3

    const/4 v3, 0x3

    aget v8, v0, v3

    const/4 v3, 0x5

    aget v9, v0, v3

    move-object v3, p0

    invoke-virtual/range {v3 .. v9}, Lcom/ibm/icu/util/TimeZone;->getOffset(IIIIII)I

    move-result v3

    aget v4, p4, v1

    sub-int/2addr v3, v4

    aput v3, p4, v10

    if-nez v2, :cond_2

    if-eqz p3, :cond_2

    .line 329
    aget v3, p4, v10

    if-nez v3, :cond_1

    goto :goto_1

    .line 333
    :cond_1
    aget v3, p4, v10

    int-to-long v3, v3

    sub-long/2addr p1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method public abstract getRawOffset()I
.end method

.method public hasSameRules(Lcom/ibm/icu/util/TimeZone;)Z
    .locals 2

    if-eqz p1, :cond_0

    .line 882
    invoke-virtual {p0}, Lcom/ibm/icu/util/TimeZone;->getRawOffset()I

    move-result v0

    invoke-virtual {p1}, Lcom/ibm/icu/util/TimeZone;->getRawOffset()I

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/ibm/icu/util/TimeZone;->useDaylightTime()Z

    move-result v0

    invoke-virtual {p1}, Lcom/ibm/icu/util/TimeZone;->useDaylightTime()Z

    move-result p1

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public hashCode()I
    .locals 1

    .line 916
    iget-object v0, p0, Lcom/ibm/icu/util/TimeZone;->ID:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public abstract inDaylightTime(Ljava/util/Date;)Z
.end method

.method public setID(Ljava/lang/String;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 372
    iput-object p1, p0, Lcom/ibm/icu/util/TimeZone;->ID:Ljava/lang/String;

    return-void

    :cond_0
    const/4 p1, 0x0

    .line 370
    throw p1
.end method

.method public abstract setRawOffset(I)V
.end method

.method public abstract useDaylightTime()Z
.end method
