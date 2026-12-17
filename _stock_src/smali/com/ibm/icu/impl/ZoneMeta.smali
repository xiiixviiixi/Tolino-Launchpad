.class public final Lcom/ibm/icu/impl/ZoneMeta;
.super Ljava/lang/Object;
.source "ZoneMeta.java"


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final ASSERT:Z = false

.field private static CANONICAL_ID_CACHE:Lcom/ibm/icu/impl/ICUCache; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/ibm/icu/impl/ICUCache<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static REF_CANONICAL_SYSTEM_LOCATION_ZONES:Ljava/lang/ref/SoftReference; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/SoftReference<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private static REF_CANONICAL_SYSTEM_ZONES:Ljava/lang/ref/SoftReference; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/SoftReference<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private static REF_SYSTEM_ZONES:Ljava/lang/ref/SoftReference; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/SoftReference<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private static REGION_CACHE:Lcom/ibm/icu/impl/ICUCache; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/ibm/icu/impl/ICUCache<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static SINGLE_COUNTRY_CACHE:Lcom/ibm/icu/impl/ICUCache; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/ibm/icu/impl/ICUCache<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static SYSTEM_ZONE_CACHE:Lcom/ibm/icu/impl/ICUCache; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/ibm/icu/impl/ICUCache<",
            "Ljava/lang/String;",
            "Lcom/ibm/icu/util/TimeZone;",
            ">;"
        }
    .end annotation
.end field

.field private static ZONEIDS:[Ljava/lang/String; = null

.field private static final ZONEINFORESNAME:Ljava/lang/String; = "zoneinfo64"

.field private static final kCUSTOM_TZ_PREFIX:Ljava/lang/String; = "GMT"

.field private static final kGMT_ID:Ljava/lang/String; = "GMT"

.field private static final kMAX_CUSTOM_HOUR:I = 0x17

.field private static final kMAX_CUSTOM_MIN:I = 0x3b

.field private static final kMAX_CUSTOM_SEC:I = 0x3b

.field private static final kNAMES:Ljava/lang/String; = "Names"

.field private static final kREGIONS:Ljava/lang/String; = "Regions"

.field private static final kWorld:Ljava/lang/String; = "001"

.field private static final kZONES:Ljava/lang/String; = "Zones"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 338
    new-instance v0, Lcom/ibm/icu/impl/SimpleCache;

    invoke-direct {v0}, Lcom/ibm/icu/impl/SimpleCache;-><init>()V

    sput-object v0, Lcom/ibm/icu/impl/ZoneMeta;->CANONICAL_ID_CACHE:Lcom/ibm/icu/impl/ICUCache;

    .line 339
    new-instance v0, Lcom/ibm/icu/impl/SimpleCache;

    invoke-direct {v0}, Lcom/ibm/icu/impl/SimpleCache;-><init>()V

    sput-object v0, Lcom/ibm/icu/impl/ZoneMeta;->REGION_CACHE:Lcom/ibm/icu/impl/ICUCache;

    .line 340
    new-instance v0, Lcom/ibm/icu/impl/SimpleCache;

    invoke-direct {v0}, Lcom/ibm/icu/impl/SimpleCache;-><init>()V

    sput-object v0, Lcom/ibm/icu/impl/ZoneMeta;->SINGLE_COUNTRY_CACHE:Lcom/ibm/icu/impl/ICUCache;

    .line 490
    new-instance v0, Lcom/ibm/icu/impl/SimpleCache;

    invoke-direct {v0}, Lcom/ibm/icu/impl/SimpleCache;-><init>()V

    sput-object v0, Lcom/ibm/icu/impl/ZoneMeta;->SYSTEM_ZONE_CACHE:Lcom/ibm/icu/impl/ICUCache;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized countEquivalentIDs(Ljava/lang/String;)I
    .locals 2

    const-class v0, Lcom/ibm/icu/impl/ZoneMeta;

    monitor-enter v0

    const/4 v1, 0x0

    .line 222
    :try_start_0
    invoke-static {v1, p0}, Lcom/ibm/icu/impl/ZoneMeta;->openOlsonResource(Lcom/ibm/icu/util/UResourceBundle;Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p0

    const-string v1, "links"

    .line 223
    invoke-virtual {p0, v1}, Lcom/ibm/icu/util/UResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p0

    .line 224
    invoke-virtual {p0}, Lcom/ibm/icu/util/UResourceBundle;->getIntVector()[I

    move-result-object p0

    .line 225
    array-length p0, p0
    :try_end_0
    .catch Ljava/util/MissingResourceException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    :catch_0
    const/4 p0, 0x0

    .line 229
    :goto_0
    monitor-exit v0

    return p0
.end method

.method static formatCustomID(IIIZ)Ljava/lang/String;
    .locals 2

    .line 710
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "GMT"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez p0, :cond_0

    if-eqz p1, :cond_5

    :cond_0
    if-eqz p3, :cond_1

    const/16 p3, 0x2d

    .line 713
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    const/16 p3, 0x2b

    .line 715
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_0
    const/16 p3, 0x30

    const/16 v1, 0xa

    if-ge p0, v1, :cond_2

    .line 719
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 721
    :cond_2
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p0, 0x3a

    .line 722
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-ge p1, v1, :cond_3

    .line 724
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 726
    :cond_3
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_5

    .line 730
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-ge p2, v1, :cond_4

    .line 732
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 734
    :cond_4
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 737
    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getAvailableIDs(Lcom/ibm/icu/util/TimeZone$SystemTimeZoneType;Ljava/lang/String;Ljava/lang/Integer;)Ljava/util/Set;
    .locals 3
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

    .line 158
    sget-object v0, Lcom/ibm/icu/impl/ZoneMeta$1;->$SwitchMap$com$ibm$icu$util$TimeZone$SystemTimeZoneType:[I

    invoke-virtual {p0}, Lcom/ibm/icu/util/TimeZone$SystemTimeZoneType;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    .line 166
    invoke-static {}, Lcom/ibm/icu/impl/ZoneMeta;->getCanonicalSystemLocationZIDs()Ljava/util/Set;

    move-result-object p0

    goto :goto_0

    .line 170
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Unknown SystemTimeZoneType"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 163
    :cond_1
    invoke-static {}, Lcom/ibm/icu/impl/ZoneMeta;->getCanonicalSystemZIDs()Ljava/util/Set;

    move-result-object p0

    goto :goto_0

    .line 160
    :cond_2
    invoke-static {}, Lcom/ibm/icu/impl/ZoneMeta;->getSystemZIDs()Ljava/util/Set;

    move-result-object p0

    :goto_0
    if-nez p1, :cond_3

    if-nez p2, :cond_3

    return-object p0

    :cond_3
    if-eqz p1, :cond_4

    .line 178
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 182
    :cond_4
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    .line 183
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_5
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz p1, :cond_6

    .line 185
    invoke-static {v1}, Lcom/ibm/icu/impl/ZoneMeta;->getRegion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 186
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    goto :goto_1

    :cond_6
    if-eqz p2, :cond_7

    .line 192
    invoke-static {v1}, Lcom/ibm/icu/impl/ZoneMeta;->getSystemTimeZone(Ljava/lang/String;)Lcom/ibm/icu/util/TimeZone;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 193
    invoke-virtual {v2}, Lcom/ibm/icu/util/TimeZone;->getRawOffset()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    goto :goto_1

    .line 197
    :cond_7
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 199
    :cond_8
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_9

    .line 200
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p0

    return-object p0

    .line 203
    :cond_9
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public static getCanonicalCLDRID(Lcom/ibm/icu/util/TimeZone;)Ljava/lang/String;
    .locals 1

    .line 343
    instance-of v0, p0, Lcom/ibm/icu/impl/OlsonTimeZone;

    if-eqz v0, :cond_0

    .line 344
    check-cast p0, Lcom/ibm/icu/impl/OlsonTimeZone;

    invoke-virtual {p0}, Lcom/ibm/icu/impl/OlsonTimeZone;->getCanonicalID()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 346
    :cond_0
    invoke-virtual {p0}, Lcom/ibm/icu/util/TimeZone;->getID()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/ibm/icu/impl/ZoneMeta;->getCanonicalCLDRID(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getCanonicalCLDRID(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    const-string v0, "com/ibm/icu/impl/data/icudt48b"

    .line 357
    sget-object v1, Lcom/ibm/icu/impl/ZoneMeta;->CANONICAL_ID_CACHE:Lcom/ibm/icu/impl/ICUCache;

    invoke-interface {v1, p0}, Lcom/ibm/icu/impl/ICUCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_3

    .line 359
    invoke-static {p0}, Lcom/ibm/icu/impl/ZoneMeta;->getZoneIndex(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_2

    :try_start_0
    const-string/jumbo v3, "zoneinfo64"

    .line 362
    sget-object v4, Lcom/ibm/icu/impl/ICUResourceBundle;->ICU_DATA_CLASS_LOADER:Ljava/lang/ClassLoader;

    invoke-static {v0, v3, v4}, Lcom/ibm/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v3

    const-string v4, "Zones"

    .line 364
    invoke-virtual {v3, v4}, Lcom/ibm/icu/util/UResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v3

    .line 365
    invoke-virtual {v3, v2}, Lcom/ibm/icu/util/UResourceBundle;->get(I)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v2

    .line 366
    invoke-virtual {v2}, Lcom/ibm/icu/util/UResourceBundle;->getType()I

    move-result v3

    const/4 v4, 0x7

    if-ne v3, v4, :cond_0

    .line 368
    invoke-virtual {v2}, Lcom/ibm/icu/util/UResourceBundle;->getInt()I

    move-result v2

    invoke-static {v2}, Lcom/ibm/icu/impl/ZoneMeta;->getZoneID(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    move-object v1, v2

    goto :goto_0

    :cond_0
    move-object v1, p0

    :cond_1
    :goto_0
    const-string v2, "keyTypeData"

    .line 376
    sget-object v3, Lcom/ibm/icu/impl/ICUResourceBundle;->ICU_DATA_CLASS_LOADER:Ljava/lang/ClassLoader;

    invoke-static {v0, v2, v3}, Lcom/ibm/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v0

    const-string/jumbo v2, "typeAlias"

    .line 378
    invoke-virtual {v0, v2}, Lcom/ibm/icu/util/UResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v0

    const-string/jumbo v2, "timezone"

    .line 379
    invoke-virtual {v0, v2}, Lcom/ibm/icu/util/UResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v0

    const/16 v2, 0x2f

    const/16 v3, 0x3a

    .line 380
    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/ibm/icu/util/UResourceBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/util/MissingResourceException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_2

    move-object v1, v0

    goto :goto_1

    :catch_0
    nop

    :cond_2
    :goto_1
    if-eqz v1, :cond_3

    .line 389
    sget-object v0, Lcom/ibm/icu/impl/ZoneMeta;->CANONICAL_ID_CACHE:Lcom/ibm/icu/impl/ICUCache;

    invoke-interface {v0, p0, v1}, Lcom/ibm/icu/impl/ICUCache;->put(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_3
    return-object v1
.end method

.method public static getCanonicalCountry(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 427
    invoke-static {p0}, Lcom/ibm/icu/impl/ZoneMeta;->getRegion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string v0, "001"

    .line 428
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    :cond_0
    return-object p0
.end method

.method private static declared-synchronized getCanonicalSystemLocationZIDs()Ljava/util/Set;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/ibm/icu/impl/ZoneMeta;

    monitor-enter v0

    const/4 v1, 0x0

    .line 124
    :try_start_0
    sget-object v2, Lcom/ibm/icu/impl/ZoneMeta;->REF_CANONICAL_SYSTEM_LOCATION_ZONES:Ljava/lang/ref/SoftReference;

    if-eqz v2, :cond_0

    .line 125
    sget-object v1, Lcom/ibm/icu/impl/ZoneMeta;->REF_CANONICAL_SYSTEM_LOCATION_ZONES:Ljava/lang/ref/SoftReference;

    invoke-virtual {v1}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    :cond_0
    if-nez v1, :cond_4

    .line 128
    new-instance v1, Ljava/util/TreeSet;

    invoke-direct {v1}, Ljava/util/TreeSet;-><init>()V

    .line 129
    invoke-static {}, Lcom/ibm/icu/impl/ZoneMeta;->getZoneIDs()[Ljava/lang/String;

    move-result-object v2

    .line 130
    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_3

    aget-object v5, v2, v4

    const-string v6, "Etc/Unknown"

    .line 132
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_1

    .line 135
    :cond_1
    invoke-static {v5}, Lcom/ibm/icu/impl/ZoneMeta;->getCanonicalCLDRID(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 136
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 137
    invoke-static {v5}, Lcom/ibm/icu/impl/ZoneMeta;->getRegion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_2

    const-string v7, "001"

    .line 138
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 139
    invoke-interface {v1, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 143
    :cond_3
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    .line 144
    new-instance v2, Ljava/lang/ref/SoftReference;

    invoke-direct {v2, v1}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Lcom/ibm/icu/impl/ZoneMeta;->REF_CANONICAL_SYSTEM_LOCATION_ZONES:Ljava/lang/ref/SoftReference;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 146
    :cond_4
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    goto :goto_3

    :goto_2
    throw v1

    :goto_3
    goto :goto_2
.end method

.method private static declared-synchronized getCanonicalSystemZIDs()Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/ibm/icu/impl/ZoneMeta;

    monitor-enter v0

    const/4 v1, 0x0

    .line 92
    :try_start_0
    sget-object v2, Lcom/ibm/icu/impl/ZoneMeta;->REF_CANONICAL_SYSTEM_ZONES:Ljava/lang/ref/SoftReference;

    if-eqz v2, :cond_0

    .line 93
    sget-object v1, Lcom/ibm/icu/impl/ZoneMeta;->REF_CANONICAL_SYSTEM_ZONES:Ljava/lang/ref/SoftReference;

    invoke-virtual {v1}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    :cond_0
    if-nez v1, :cond_4

    .line 96
    new-instance v1, Ljava/util/TreeSet;

    invoke-direct {v1}, Ljava/util/TreeSet;-><init>()V

    .line 97
    invoke-static {}, Lcom/ibm/icu/impl/ZoneMeta;->getZoneIDs()[Ljava/lang/String;

    move-result-object v2

    .line 98
    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_3

    aget-object v5, v2, v4

    const-string v6, "Etc/Unknown"

    .line 100
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_1

    .line 103
    :cond_1
    invoke-static {v5}, Lcom/ibm/icu/impl/ZoneMeta;->getCanonicalCLDRID(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 104
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 105
    invoke-interface {v1, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 108
    :cond_3
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    .line 109
    new-instance v2, Ljava/lang/ref/SoftReference;

    invoke-direct {v2, v1}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Lcom/ibm/icu/impl/ZoneMeta;->REF_CANONICAL_SYSTEM_ZONES:Ljava/lang/ref/SoftReference;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 111
    :cond_4
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    goto :goto_3

    :goto_2
    throw v1

    :goto_3
    goto :goto_2
.end method

.method public static getCustomID(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    const/4 v0, 0x4

    new-array v0, v0, [I

    .line 544
    invoke-static {p0, v0}, Lcom/ibm/icu/impl/ZoneMeta;->parseCustomID(Ljava/lang/String;[I)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    .line 545
    aget v1, v0, p0

    const/4 v2, 0x2

    aget v2, v0, v2

    const/4 v3, 0x3

    aget v3, v0, v3

    const/4 v4, 0x0

    aget v0, v0, v4

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-static {v1, v2, v3, p0}, Lcom/ibm/icu/impl/ZoneMeta;->formatCustomID(IIIZ)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getCustomTimeZone(I)Lcom/ibm/icu/util/TimeZone;
    .locals 4

    if-gez p0, :cond_0

    const/4 v0, 0x1

    neg-int v1, p0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    move v1, p0

    .line 689
    :goto_0
    rem-int/lit16 v2, v1, 0x3e8

    .line 693
    div-int/lit16 v1, v1, 0x3e8

    .line 694
    rem-int/lit8 v2, v1, 0x3c

    .line 695
    div-int/lit8 v1, v1, 0x3c

    .line 696
    rem-int/lit8 v3, v1, 0x3c

    .line 697
    div-int/lit8 v1, v1, 0x3c

    .line 700
    invoke-static {v1, v3, v2, v0}, Lcom/ibm/icu/impl/ZoneMeta;->formatCustomID(IIIZ)Ljava/lang/String;

    move-result-object v0

    .line 702
    new-instance v1, Lcom/ibm/icu/util/SimpleTimeZone;

    invoke-direct {v1, p0, v0}, Lcom/ibm/icu/util/SimpleTimeZone;-><init>(ILjava/lang/String;)V

    return-object v1
.end method

.method public static getCustomTimeZone(Ljava/lang/String;)Lcom/ibm/icu/util/TimeZone;
    .locals 8

    const/4 v0, 0x4

    new-array v0, v0, [I

    .line 527
    invoke-static {p0, v0}, Lcom/ibm/icu/impl/ZoneMeta;->parseCustomID(Ljava/lang/String;[I)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    .line 528
    aget v1, v0, p0

    const/4 v2, 0x2

    aget v3, v0, v2

    const/4 v4, 0x3

    aget v5, v0, v4

    const/4 v6, 0x0

    aget v7, v0, v6

    if-gez v7, :cond_0

    const/4 v7, 0x1

    goto :goto_0

    :cond_0
    const/4 v7, 0x0

    :goto_0
    invoke-static {v1, v3, v5, v7}, Lcom/ibm/icu/impl/ZoneMeta;->formatCustomID(IIIZ)Ljava/lang/String;

    move-result-object v1

    .line 529
    aget v3, v0, v6

    aget p0, v0, p0

    mul-int/lit8 p0, p0, 0x3c

    aget v2, v0, v2

    add-int/2addr p0, v2

    mul-int/lit8 p0, p0, 0x3c

    aget v0, v0, v4

    add-int/2addr p0, v0

    mul-int v3, v3, p0

    mul-int/lit16 v3, v3, 0x3e8

    .line 530
    new-instance p0, Lcom/ibm/icu/util/SimpleTimeZone;

    invoke-direct {p0, v3, v1}, Lcom/ibm/icu/util/SimpleTimeZone;-><init>(ILjava/lang/String;)V

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static declared-synchronized getEquivalentID(Ljava/lang/String;I)Ljava/lang/String;
    .locals 4

    const-class v0, Lcom/ibm/icu/impl/ZoneMeta;

    monitor-enter v0

    :try_start_0
    const-string v1, ""
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, -0x1

    if-ltz p1, :cond_0

    const/4 v3, 0x0

    .line 256
    :try_start_1
    invoke-static {v3, p0}, Lcom/ibm/icu/impl/ZoneMeta;->openOlsonResource(Lcom/ibm/icu/util/UResourceBundle;Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p0

    const-string v3, "links"

    .line 257
    invoke-virtual {p0, v3}, Lcom/ibm/icu/util/UResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p0

    .line 258
    invoke-virtual {p0}, Lcom/ibm/icu/util/UResourceBundle;->getIntVector()[I

    move-result-object p0

    .line 259
    array-length v3, p0

    if-ge p1, v3, :cond_0

    .line 260
    aget p0, p0, p1
    :try_end_1
    .catch Ljava/util/MissingResourceException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move v2, p0

    goto :goto_0

    :catch_0
    nop

    :cond_0
    :goto_0
    if-ltz v2, :cond_1

    .line 268
    :try_start_2
    invoke-static {v2}, Lcom/ibm/icu/impl/ZoneMeta;->getZoneID(I)Ljava/lang/String;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p0, :cond_1

    move-object v1, p0

    .line 273
    :cond_1
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static getRegion(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 400
    sget-object v0, Lcom/ibm/icu/impl/ZoneMeta;->REGION_CACHE:Lcom/ibm/icu/impl/ICUCache;

    invoke-interface {v0, p0}, Lcom/ibm/icu/impl/ICUCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_1

    .line 402
    invoke-static {p0}, Lcom/ibm/icu/impl/ZoneMeta;->getZoneIndex(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_1

    :try_start_0
    const-string v2, "com/ibm/icu/impl/data/icudt48b"

    const-string/jumbo v3, "zoneinfo64"

    .line 405
    sget-object v4, Lcom/ibm/icu/impl/ICUResourceBundle;->ICU_DATA_CLASS_LOADER:Ljava/lang/ClassLoader;

    invoke-static {v2, v3, v4}, Lcom/ibm/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v2

    const-string v3, "Regions"

    .line 407
    invoke-virtual {v2, v3}, Lcom/ibm/icu/util/UResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v2

    .line 408
    invoke-virtual {v2}, Lcom/ibm/icu/util/UResourceBundle;->getSize()I

    move-result v3

    if-ge v1, v3, :cond_0

    .line 409
    invoke-virtual {v2, v1}, Lcom/ibm/icu/util/UResourceBundle;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/util/MissingResourceException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    :cond_0
    :goto_0
    if-eqz v0, :cond_1

    .line 415
    sget-object v1, Lcom/ibm/icu/impl/ZoneMeta;->REGION_CACHE:Lcom/ibm/icu/impl/ICUCache;

    invoke-interface {v1, p0, v0}, Lcom/ibm/icu/impl/ICUCache;->put(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_1
    return-object v0
.end method

.method public static getSingleCountry(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 441
    invoke-static {p0}, Lcom/ibm/icu/impl/ZoneMeta;->getCanonicalCountry(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 443
    sget-object v2, Lcom/ibm/icu/impl/ZoneMeta;->SINGLE_COUNTRY_CACHE:Lcom/ibm/icu/impl/ICUCache;

    invoke-interface {v2, p0}, Lcom/ibm/icu/impl/ICUCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    if-nez v2, :cond_1

    .line 445
    sget-object v2, Lcom/ibm/icu/util/TimeZone$SystemTimeZoneType;->CANONICAL_LOCATION:Lcom/ibm/icu/util/TimeZone$SystemTimeZoneType;

    invoke-static {v2, v0, v1}, Lcom/ibm/icu/util/TimeZone;->getAvailableIDs(Lcom/ibm/icu/util/TimeZone$SystemTimeZoneType;Ljava/lang/String;Ljava/lang/Integer;)Ljava/util/Set;

    move-result-object v2

    .line 447
    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    const/4 v3, 0x1

    if-gt v2, v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 448
    sget-object v3, Lcom/ibm/icu/impl/ZoneMeta;->SINGLE_COUNTRY_CACHE:Lcom/ibm/icu/impl/ICUCache;

    invoke-interface {v3, p0, v2}, Lcom/ibm/icu/impl/ICUCache;->put(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 450
    :cond_1
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-nez p0, :cond_2

    move-object v0, v1

    :cond_2
    return-object v0
.end method

.method public static getSystemTimeZone(Ljava/lang/String;)Lcom/ibm/icu/util/TimeZone;
    .locals 3

    .line 498
    sget-object v0, Lcom/ibm/icu/impl/ZoneMeta;->SYSTEM_ZONE_CACHE:Lcom/ibm/icu/impl/ICUCache;

    invoke-interface {v0, p0}, Lcom/ibm/icu/impl/ICUCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/util/TimeZone;

    if-nez v0, :cond_0

    :try_start_0
    const-string v0, "com/ibm/icu/impl/data/icudt48b"

    const-string/jumbo v1, "zoneinfo64"

    .line 501
    sget-object v2, Lcom/ibm/icu/impl/ICUResourceBundle;->ICU_DATA_CLASS_LOADER:Ljava/lang/ClassLoader;

    invoke-static {v0, v1, v2}, Lcom/ibm/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v0

    .line 503
    invoke-static {v0, p0}, Lcom/ibm/icu/impl/ZoneMeta;->openOlsonResource(Lcom/ibm/icu/util/UResourceBundle;Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v1

    .line 504
    new-instance v2, Lcom/ibm/icu/impl/OlsonTimeZone;

    invoke-direct {v2, v0, v1, p0}, Lcom/ibm/icu/impl/OlsonTimeZone;-><init>(Lcom/ibm/icu/util/UResourceBundle;Lcom/ibm/icu/util/UResourceBundle;Ljava/lang/String;)V

    .line 505
    sget-object v0, Lcom/ibm/icu/impl/ZoneMeta;->SYSTEM_ZONE_CACHE:Lcom/ibm/icu/impl/ICUCache;

    invoke-interface {v0, p0, v2}, Lcom/ibm/icu/impl/ICUCache;->put(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v2

    goto :goto_0

    :catch_0
    const/4 p0, 0x0

    return-object p0

    .line 510
    :cond_0
    :goto_0
    invoke-virtual {v0}, Lcom/ibm/icu/util/TimeZone;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/ibm/icu/util/TimeZone;

    return-object p0
.end method

.method private static declared-synchronized getSystemZIDs()Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/ibm/icu/impl/ZoneMeta;

    monitor-enter v0

    const/4 v1, 0x0

    .line 65
    :try_start_0
    sget-object v2, Lcom/ibm/icu/impl/ZoneMeta;->REF_SYSTEM_ZONES:Ljava/lang/ref/SoftReference;

    if-eqz v2, :cond_0

    .line 66
    sget-object v1, Lcom/ibm/icu/impl/ZoneMeta;->REF_SYSTEM_ZONES:Ljava/lang/ref/SoftReference;

    invoke-virtual {v1}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    :cond_0
    if-nez v1, :cond_3

    .line 69
    new-instance v1, Ljava/util/TreeSet;

    invoke-direct {v1}, Ljava/util/TreeSet;-><init>()V

    .line 70
    invoke-static {}, Lcom/ibm/icu/impl/ZoneMeta;->getZoneIDs()[Ljava/lang/String;

    move-result-object v2

    .line 71
    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, v2, v4

    const-string v6, "Etc/Unknown"

    .line 73
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_1

    .line 76
    :cond_1
    invoke-interface {v1, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 78
    :cond_2
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    .line 79
    new-instance v2, Ljava/lang/ref/SoftReference;

    invoke-direct {v2, v1}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Lcom/ibm/icu/impl/ZoneMeta;->REF_SYSTEM_ZONES:Ljava/lang/ref/SoftReference;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 81
    :cond_3
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    goto :goto_3

    :goto_2
    throw v1

    :goto_3
    goto :goto_2
.end method

.method private static getZoneID(I)Ljava/lang/String;
    .locals 2

    if-ltz p0, :cond_0

    .line 300
    invoke-static {}, Lcom/ibm/icu/impl/ZoneMeta;->getZoneIDs()[Ljava/lang/String;

    move-result-object v0

    .line 301
    array-length v1, v0

    if-ge p0, v1, :cond_0

    .line 302
    aget-object p0, v0, p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static declared-synchronized getZoneIDs()[Ljava/lang/String;
    .locals 4

    const-class v0, Lcom/ibm/icu/impl/ZoneMeta;

    monitor-enter v0

    .line 282
    :try_start_0
    sget-object v1, Lcom/ibm/icu/impl/ZoneMeta;->ZONEIDS:[Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    :try_start_1
    const-string v1, "com/ibm/icu/impl/data/icudt48b"

    const-string/jumbo v2, "zoneinfo64"

    .line 284
    sget-object v3, Lcom/ibm/icu/impl/ICUResourceBundle;->ICU_DATA_CLASS_LOADER:Ljava/lang/ClassLoader;

    invoke-static {v1, v2, v3}, Lcom/ibm/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v1

    const-string v2, "Names"

    .line 286
    invoke-virtual {v1, v2}, Lcom/ibm/icu/util/UResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v1

    .line 287
    invoke-virtual {v1}, Lcom/ibm/icu/util/UResourceBundle;->getStringArray()[Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/ibm/icu/impl/ZoneMeta;->ZONEIDS:[Ljava/lang/String;
    :try_end_1
    .catch Ljava/util/MissingResourceException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 292
    :catch_0
    :cond_0
    :try_start_2
    sget-object v1, Lcom/ibm/icu/impl/ZoneMeta;->ZONEIDS:[Ljava/lang/String;

    if-nez v1, :cond_1

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    .line 293
    sput-object v1, Lcom/ibm/icu/impl/ZoneMeta;->ZONEIDS:[Ljava/lang/String;

    .line 295
    :cond_1
    sget-object v1, Lcom/ibm/icu/impl/ZoneMeta;->ZONEIDS:[Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static getZoneIndex(Ljava/lang/String;)I
    .locals 5

    .line 311
    invoke-static {}, Lcom/ibm/icu/impl/ZoneMeta;->getZoneIDs()[Ljava/lang/String;

    move-result-object v0

    .line 312
    array-length v1, v0

    if-lez v1, :cond_3

    const/4 v1, 0x0

    .line 314
    array-length v2, v0

    const v3, 0x7fffffff

    :goto_0
    add-int v4, v1, v2

    .line 318
    div-int/lit8 v4, v4, 0x2

    if-ne v3, v4, :cond_0

    goto :goto_2

    .line 323
    :cond_0
    aget-object v3, v0, v4

    invoke-virtual {p0, v3}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_1

    goto :goto_3

    :cond_1
    if-gez v3, :cond_2

    move v2, v4

    goto :goto_1

    :cond_2
    move v1, v4

    :goto_1
    move v3, v4

    goto :goto_0

    :cond_3
    :goto_2
    const/4 v4, -0x1

    :goto_3
    return v4
.end method

.method public static openOlsonResource(Lcom/ibm/icu/util/UResourceBundle;Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;
    .locals 3

    .line 468
    invoke-static {p1}, Lcom/ibm/icu/impl/ZoneMeta;->getZoneIndex(Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x0

    if-ltz p1, :cond_2

    if-nez p0, :cond_0

    :try_start_0
    const-string p0, "com/ibm/icu/impl/data/icudt48b"

    const-string/jumbo v1, "zoneinfo64"

    .line 472
    sget-object v2, Lcom/ibm/icu/impl/ICUResourceBundle;->ICU_DATA_CLASS_LOADER:Ljava/lang/ClassLoader;

    invoke-static {p0, v1, v2}, Lcom/ibm/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p0

    :cond_0
    const-string v1, "Zones"

    .line 475
    invoke-virtual {p0, v1}, Lcom/ibm/icu/util/UResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p0

    .line 476
    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/UResourceBundle;->get(I)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p1

    .line 477
    invoke-virtual {p1}, Lcom/ibm/icu/util/UResourceBundle;->getType()I

    move-result v1

    const/4 v2, 0x7

    if-ne v1, v2, :cond_1

    .line 479
    invoke-virtual {p1}, Lcom/ibm/icu/util/UResourceBundle;->getInt()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/UResourceBundle;->get(I)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p0
    :try_end_0
    .catch Ljava/util/MissingResourceException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, p0

    goto :goto_0

    :cond_1
    move-object v0, p1

    :catch_0
    :cond_2
    :goto_0
    return-object v0
.end method

.method static parseCustomID(Ljava/lang/String;[I)Z
    .locals 13

    .line 562
    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz p0, :cond_11

    .line 564
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x3

    if-le v2, v3, :cond_11

    const-string v2, "GMT"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 566
    new-instance v0, Ljava/text/ParsePosition;

    invoke-direct {v0, v3}, Ljava/text/ParsePosition;-><init>(I)V

    .line 572
    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v4, 0x2d

    const/4 v5, 0x1

    if-ne v2, v4, :cond_0

    const/4 v2, -0x1

    goto :goto_0

    .line 574
    :cond_0
    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v4, 0x2b

    if-eq v2, v4, :cond_1

    return v1

    :cond_1
    const/4 v2, 0x1

    .line 577
    :goto_0
    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v4

    add-int/2addr v4, v5

    invoke-virtual {v0, v4}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 579
    invoke-static {}, Lcom/ibm/icu/text/NumberFormat;->getInstance()Lcom/ibm/icu/text/NumberFormat;

    move-result-object v4

    .line 580
    invoke-virtual {v4, v5}, Lcom/ibm/icu/text/NumberFormat;->setParseIntegerOnly(Z)V

    .line 583
    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v6

    .line 585
    invoke-virtual {v4, p0, v0}, Lcom/ibm/icu/text/NumberFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Number;

    move-result-object v7

    .line 586
    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v8

    if-ne v8, v6, :cond_2

    return v1

    .line 589
    :cond_2
    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    .line 591
    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v8

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v9

    const/4 v10, 0x4

    const/4 v11, 0x2

    if-ge v8, v9, :cond_8

    .line 592
    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v8

    sub-int/2addr v8, v6

    if-gt v8, v11, :cond_7

    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v6

    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v8, 0x3a

    if-eq v6, v8, :cond_3

    goto :goto_1

    .line 597
    :cond_3
    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v6

    add-int/2addr v6, v5

    invoke-virtual {v0, v6}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 598
    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v6

    .line 599
    invoke-virtual {v4, p0, v0}, Lcom/ibm/icu/text/NumberFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Number;

    move-result-object v9

    .line 600
    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v12

    sub-int/2addr v12, v6

    if-eq v12, v11, :cond_4

    return v1

    .line 604
    :cond_4
    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v6

    .line 605
    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v9

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v12

    if-ge v9, v12, :cond_c

    .line 606
    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v9

    invoke-virtual {p0, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    if-eq v9, v8, :cond_5

    return v1

    .line 610
    :cond_5
    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v8

    add-int/2addr v8, v5

    invoke-virtual {v0, v8}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 611
    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v8

    .line 612
    invoke-virtual {v4, p0, v0}, Lcom/ibm/icu/text/NumberFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Number;

    move-result-object v4

    .line 613
    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v9

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-ne v9, p0, :cond_7

    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result p0

    sub-int/2addr p0, v8

    if-eq p0, v11, :cond_6

    goto :goto_1

    .line 617
    :cond_6
    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_2

    :cond_7
    :goto_1
    return v1

    .line 629
    :cond_8
    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result p0

    sub-int/2addr p0, v6

    if-lez p0, :cond_11

    const/4 v0, 0x6

    if-ge v0, p0, :cond_9

    goto :goto_3

    :cond_9
    if-eq p0, v3, :cond_b

    if-eq p0, v10, :cond_b

    const/4 v4, 0x5

    if-eq p0, v4, :cond_a

    if-eq p0, v0, :cond_a

    const/4 p0, 0x0

    const/4 v6, 0x0

    goto :goto_2

    .line 646
    :cond_a
    rem-int/lit8 p0, v7, 0x64

    .line 647
    div-int/lit8 v0, v7, 0x64

    rem-int/lit8 v6, v0, 0x64

    .line 648
    div-int/lit16 v7, v7, 0x2710

    goto :goto_2

    .line 641
    :cond_b
    rem-int/lit8 v6, v7, 0x64

    .line 642
    div-int/lit8 v7, v7, 0x64

    :cond_c
    const/4 p0, 0x0

    :goto_2
    const/16 v0, 0x17

    if-gt v7, v0, :cond_11

    const/16 v0, 0x3b

    if-gt v6, v0, :cond_11

    if-gt p0, v0, :cond_11

    if-eqz p1, :cond_10

    .line 655
    array-length v0, p1

    if-lt v0, v5, :cond_d

    .line 656
    aput v2, p1, v1

    .line 658
    :cond_d
    array-length v0, p1

    if-lt v0, v11, :cond_e

    .line 659
    aput v7, p1, v5

    .line 661
    :cond_e
    array-length v0, p1

    if-lt v0, v3, :cond_f

    .line 662
    aput v6, p1, v11

    .line 664
    :cond_f
    array-length v0, p1

    if-lt v0, v10, :cond_10

    .line 665
    aput p0, p1, v3

    :cond_10
    return v5

    :cond_11
    :goto_3
    return v1
.end method
