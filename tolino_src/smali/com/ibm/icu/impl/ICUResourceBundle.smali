.class public Lcom/ibm/icu/impl/ICUResourceBundle;
.super Lcom/ibm/icu/util/UResourceBundle;
.source "ICUResourceBundle.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ibm/icu/impl/ICUResourceBundle$AvailEntry;
    }
.end annotation


# static fields
.field public static final ALIAS:I = 0x3

.field public static final ARRAY16:I = 0x9

.field private static final DEBUG:Z

.field private static final DEFAULT_TAG:Ljava/lang/String; = "default"

.field public static final FROM_DEFAULT:I = 0x3

.field public static final FROM_FALLBACK:I = 0x1

.field public static final FROM_LOCALE:I = 0x4

.field public static final FROM_ROOT:I = 0x2

.field private static final FULL_LOCALE_NAMES_LIST:Ljava/lang/String; = "fullLocaleNames.lst"

.field private static GET_AVAILABLE_CACHE:Ljava/lang/ref/SoftReference; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/SoftReference<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ibm/icu/impl/ICUResourceBundle$AvailEntry;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final HYPHEN:C = '-'

.field private static final ICUDATA:Ljava/lang/String; = "ICUDATA"

.field public static final ICU_BASE_NAME:Ljava/lang/String; = "com/ibm/icu/impl/data/icudt48b"

.field public static final ICU_BRKITR_BASE_NAME:Ljava/lang/String; = "com/ibm/icu/impl/data/icudt48b/brkitr"

.field public static final ICU_BRKITR_NAME:Ljava/lang/String; = "/brkitr"

.field public static final ICU_BUNDLE:Ljava/lang/String; = "data/icudt48b"

.field public static final ICU_COLLATION_BASE_NAME:Ljava/lang/String; = "com/ibm/icu/impl/data/icudt48b/coll"

.field public static final ICU_CURR_BASE_NAME:Ljava/lang/String; = "com/ibm/icu/impl/data/icudt48b/curr"

.field public static final ICU_DATA_CLASS_LOADER:Ljava/lang/ClassLoader;

.field protected static final ICU_DATA_PATH:Ljava/lang/String; = "com/ibm/icu/impl/"

.field public static final ICU_LANG_BASE_NAME:Ljava/lang/String; = "com/ibm/icu/impl/data/icudt48b/lang"

.field public static final ICU_RBNF_BASE_NAME:Ljava/lang/String; = "com/ibm/icu/impl/data/icudt48b/rbnf"

.field public static final ICU_REGION_BASE_NAME:Ljava/lang/String; = "com/ibm/icu/impl/data/icudt48b/region"

.field private static final ICU_RESOURCE_INDEX:Ljava/lang/String; = "res_index"

.field private static final ICU_RESOURCE_SUFFIX:Ljava/lang/String; = ".res"

.field public static final ICU_TRANSLIT_BASE_NAME:Ljava/lang/String; = "com/ibm/icu/impl/data/icudt48b/translit"

.field public static final ICU_ZONE_BASE_NAME:Ljava/lang/String; = "com/ibm/icu/impl/data/icudt48b/zone"

.field protected static final INSTALLED_LOCALES:Ljava/lang/String; = "InstalledLocales"

.field private static final LOCALE:Ljava/lang/String; = "LOCALE"

.field private static final MAX_INITIAL_LOOKUP_SIZE:I = 0x40

.field private static final NULL_BUNDLE:Lcom/ibm/icu/impl/ICUResourceBundle;

.field public static final RES_BOGUS:I = -0x1

.field private static final RES_PATH_SEP_CHAR:C = '/'

.field private static final RES_PATH_SEP_STR:Ljava/lang/String; = "/"

.field public static final STRING_V2:I = 0x6

.field public static final TABLE16:I = 0x5

.field public static final TABLE32:I = 0x4

.field private static final cache:Lj$/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lcom/ibm/icu/impl/ICUResourceBundle;",
            ">;"
        }
    .end annotation
.end field

.field private static final gPublicTypes:[I


# instance fields
.field protected baseName:Ljava/lang/String;

.field protected key:Ljava/lang/String;

.field protected loader:Ljava/lang/ClassLoader;

.field private loadingStatus:I

.field protected localeID:Ljava/lang/String;

.field protected lookup:Lcom/ibm/icu/impl/ICUCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/ibm/icu/impl/ICUCache<",
            "Ljava/lang/Object;",
            "Lcom/ibm/icu/util/UResourceBundle;",
            ">;"
        }
    .end annotation
.end field

.field protected reader:Lcom/ibm/icu/impl/ICUResourceBundleReader;

.field protected resPath:Ljava/lang/String;

.field protected resource:I

.field protected ulocale:Lcom/ibm/icu/util/ULocale;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 92
    const-class v0, Lcom/ibm/icu/impl/ICUData;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    if-nez v0, :cond_0

    .line 94
    invoke-static {}, Lcom/ibm/icu/impl/Utility;->getFallbackClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 96
    :cond_0
    sput-object v0, Lcom/ibm/icu/impl/ICUResourceBundle;->ICU_DATA_CLASS_LOADER:Ljava/lang/ClassLoader;

    const-string v0, "localedata"

    .line 501
    invoke-static {v0}, Lcom/ibm/icu/impl/ICUDebug;->enabled(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/ibm/icu/impl/ICUResourceBundle;->DEBUG:Z

    .line 998
    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/ibm/icu/impl/ICUResourceBundle;->cache:Lj$/util/concurrent/ConcurrentHashMap;

    .line 1000
    new-instance v0, Lcom/ibm/icu/impl/ICUResourceBundle$2;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/ibm/icu/impl/ICUResourceBundle$2;-><init>(Lcom/ibm/icu/impl/ICUResourceBundleReader;Ljava/lang/String;Ljava/lang/String;ILcom/ibm/icu/impl/ICUResourceBundle;)V

    sput-object v0, Lcom/ibm/icu/impl/ICUResourceBundle;->NULL_BUNDLE:Lcom/ibm/icu/impl/ICUResourceBundle;

    const/16 v0, 0x10

    new-array v0, v0, [I

    .line 1060
    fill-array-data v0, :array_0

    sput-object v0, Lcom/ibm/icu/impl/ICUResourceBundle;->gPublicTypes:[I

    return-void

    :array_0
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x2
        0x2
        0x0
        0x7
        0x8
        0x8
        -0x1
        -0x1
        -0x1
        -0x1
        0xe
        -0x1
    .end array-data
.end method

.method protected constructor <init>(Lcom/ibm/icu/impl/ICUResourceBundleReader;Ljava/lang/String;Ljava/lang/String;ILcom/ibm/icu/impl/ICUResourceBundle;)V
    .locals 1

    .line 1121
    invoke-direct {p0}, Lcom/ibm/icu/util/UResourceBundle;-><init>()V

    const/4 v0, -0x1

    .line 106
    iput v0, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->loadingStatus:I

    .line 1122
    iput-object p1, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->reader:Lcom/ibm/icu/impl/ICUResourceBundleReader;

    .line 1123
    iput-object p2, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->key:Ljava/lang/String;

    .line 1124
    iput-object p3, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->resPath:Ljava/lang/String;

    .line 1125
    iput p4, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->resource:I

    if-eqz p5, :cond_0

    .line 1127
    iget-object p1, p5, Lcom/ibm/icu/impl/ICUResourceBundle;->baseName:Ljava/lang/String;

    iput-object p1, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->baseName:Ljava/lang/String;

    .line 1128
    iget-object p1, p5, Lcom/ibm/icu/impl/ICUResourceBundle;->localeID:Ljava/lang/String;

    iput-object p1, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->localeID:Ljava/lang/String;

    .line 1129
    iget-object p1, p5, Lcom/ibm/icu/impl/ICUResourceBundle;->ulocale:Lcom/ibm/icu/util/ULocale;

    iput-object p1, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->ulocale:Lcom/ibm/icu/util/ULocale;

    .line 1130
    iget-object p1, p5, Lcom/ibm/icu/impl/ICUResourceBundle;->loader:Ljava/lang/ClassLoader;

    iput-object p1, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->loader:Ljava/lang/ClassLoader;

    .line 1131
    iget-object p1, p5, Lcom/ibm/icu/impl/ICUResourceBundle;->parent:Ljava/util/ResourceBundle;

    iput-object p1, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->parent:Ljava/util/ResourceBundle;

    :cond_0
    return-void
.end method

.method static synthetic access$000()Z
    .locals 1

    .line 37
    sget-boolean v0, Lcom/ibm/icu/impl/ICUResourceBundle;->DEBUG:Z

    return v0
.end method

.method static synthetic access$100(Ljava/lang/String;Ljava/lang/ClassLoader;)[Lcom/ibm/icu/util/ULocale;
    .locals 0

    .line 37
    invoke-static {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->createULocaleList(Ljava/lang/String;Ljava/lang/ClassLoader;)[Lcom/ibm/icu/util/ULocale;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Ljava/lang/String;Ljava/lang/ClassLoader;)[Ljava/util/Locale;
    .locals 0

    .line 37
    invoke-static {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->createLocaleList(Ljava/lang/String;Ljava/lang/ClassLoader;)[Ljava/util/Locale;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/util/Set;
    .locals 0

    .line 37
    invoke-static {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->createLocaleNameSet(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/util/Set;
    .locals 0

    .line 37
    invoke-static {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->createFullLocaleNameSet(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public static createBundle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)Lcom/ibm/icu/impl/ICUResourceBundle;
    .locals 2

    .line 1020
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1021
    sget-object v1, Lcom/ibm/icu/impl/ICUResourceBundle;->cache:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v0}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ibm/icu/impl/ICUResourceBundle;

    if-nez v1, :cond_1

    .line 1023
    invoke-static {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getFullName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1024
    invoke-static {v1, p2}, Lcom/ibm/icu/impl/ICUResourceBundleReader;->getReader(Ljava/lang/String;Ljava/lang/ClassLoader;)Lcom/ibm/icu/impl/ICUResourceBundleReader;

    move-result-object v1

    if-nez v1, :cond_0

    .line 1027
    sget-object p0, Lcom/ibm/icu/impl/ICUResourceBundle;->NULL_BUNDLE:Lcom/ibm/icu/impl/ICUResourceBundle;

    goto :goto_0

    .line 1029
    :cond_0
    invoke-static {v1, p0, p1, p2}, Lcom/ibm/icu/impl/ICUResourceBundle;->getBundle(Lcom/ibm/icu/impl/ICUResourceBundleReader;Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)Lcom/ibm/icu/impl/ICUResourceBundle;

    move-result-object p0

    :goto_0
    move-object v1, p0

    .line 1031
    sget-object p0, Lcom/ibm/icu/impl/ICUResourceBundle;->cache:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, v0, v1}, Lj$/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1033
    :cond_1
    sget-object p0, Lcom/ibm/icu/impl/ICUResourceBundle;->NULL_BUNDLE:Lcom/ibm/icu/impl/ICUResourceBundle;

    if-ne v1, p0, :cond_2

    const/4 v1, 0x0

    :cond_2
    return-object v1
.end method

.method private static final createFullLocaleNameArray(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/ClassLoader;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 561
    new-instance v0, Lcom/ibm/icu/impl/ICUResourceBundle$1;

    invoke-direct {v0, p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle$1;-><init>(Ljava/lang/String;Ljava/lang/ClassLoader;)V

    invoke-static {v0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method private static createFullLocaleNameSet(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/ClassLoader;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 651
    invoke-static {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->createFullLocaleNameArray(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_2

    .line 653
    sget-boolean v0, Lcom/ibm/icu/impl/ICUResourceBundle;->DEBUG:Z

    if-eqz v0, :cond_0

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "createFullLocaleNameArray returned null"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 655
    :cond_0
    invoke-static {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->createLocaleNameSet(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/util/Set;

    move-result-object p0

    .line 656
    sget-object p1, Lcom/ibm/icu/util/ULocale;->ROOT:Lcom/ibm/icu/util/ULocale;

    invoke-virtual {p1}, Lcom/ibm/icu/util/ULocale;->toString()Ljava/lang/String;

    move-result-object p1

    .line 657
    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 659
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 660
    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 661
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    :cond_1
    return-object p0

    .line 665
    :cond_2
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    .line 666
    invoke-interface {p0, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 667
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method private static final createLocaleList(Ljava/lang/String;Ljava/lang/ClassLoader;)[Ljava/util/Locale;
    .locals 0

    .line 533
    invoke-static {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getAvailEntry(Ljava/lang/String;Ljava/lang/ClassLoader;)Lcom/ibm/icu/impl/ICUResourceBundle$AvailEntry;

    move-result-object p0

    invoke-virtual {p0}, Lcom/ibm/icu/impl/ICUResourceBundle$AvailEntry;->getULocaleList()[Lcom/ibm/icu/util/ULocale;

    move-result-object p0

    .line 534
    invoke-static {p0}, Lcom/ibm/icu/impl/ICUResourceBundle;->getLocaleList([Lcom/ibm/icu/util/ULocale;)[Ljava/util/Locale;

    move-result-object p0

    return-object p0
.end method

.method private static final createLocaleNameArray(Ljava/lang/String;Ljava/lang/ClassLoader;)[Ljava/lang/String;
    .locals 3

    const-string v0, "res_index"

    const/4 v1, 0x1

    .line 539
    invoke-static {p0, v0, p1, v1}, Lcom/ibm/icu/util/UResourceBundle;->instantiateBundle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;Z)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p0

    check-cast p0, Lcom/ibm/icu/impl/ICUResourceBundle;

    const-string p1, "InstalledLocales"

    .line 540
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p0

    check-cast p0, Lcom/ibm/icu/impl/ICUResourceBundle;

    .line 541
    invoke-virtual {p0}, Lcom/ibm/icu/impl/ICUResourceBundle;->getSize()I

    move-result p1

    .line 543
    new-array p1, p1, [Ljava/lang/String;

    .line 544
    invoke-virtual {p0}, Lcom/ibm/icu/impl/ICUResourceBundle;->getIterator()Lcom/ibm/icu/util/UResourceBundleIterator;

    move-result-object p0

    .line 545
    invoke-virtual {p0}, Lcom/ibm/icu/util/UResourceBundleIterator;->reset()V

    const/4 v0, 0x0

    .line 546
    :goto_0
    invoke-virtual {p0}, Lcom/ibm/icu/util/UResourceBundleIterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 547
    invoke-virtual {p0}, Lcom/ibm/icu/util/UResourceBundleIterator;->next()Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ibm/icu/util/UResourceBundle;->getKey()Ljava/lang/String;

    move-result-object v1

    const-string v2, "root"

    .line 548
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    add-int/lit8 v1, v0, 0x1

    .line 549
    sget-object v2, Lcom/ibm/icu/util/ULocale;->ROOT:Lcom/ibm/icu/util/ULocale;

    invoke-virtual {v2}, Lcom/ibm/icu/util/ULocale;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, p1, v0

    move v0, v1

    goto :goto_0

    :cond_0
    add-int/lit8 v2, v0, 0x1

    .line 551
    aput-object v1, p1, v0

    move v0, v2

    goto :goto_0

    :cond_1
    return-object p1
.end method

.method private static createLocaleNameSet(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/ClassLoader;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 672
    :try_start_0
    invoke-static {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->createLocaleNameArray(Ljava/lang/String;Ljava/lang/ClassLoader;)[Ljava/lang/String;

    move-result-object p1

    .line 674
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 675
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    .line 676
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0
    :try_end_0
    .catch Ljava/util/MissingResourceException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    nop

    .line 678
    sget-boolean p1, Lcom/ibm/icu/impl/ICUResourceBundle;->DEBUG:Z

    if-eqz p1, :cond_0

    .line 679
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "couldn\'t find index for bundleName: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 680
    invoke-static {}, Ljava/lang/Thread;->dumpStack()V

    .line 683
    :cond_0
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method private static final createULocaleList(Ljava/lang/String;Ljava/lang/ClassLoader;)[Lcom/ibm/icu/util/ULocale;
    .locals 4

    const-string v0, "res_index"

    const/4 v1, 0x1

    .line 512
    invoke-static {p0, v0, p1, v1}, Lcom/ibm/icu/util/UResourceBundle;->instantiateBundle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;Z)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p0

    check-cast p0, Lcom/ibm/icu/impl/ICUResourceBundle;

    const-string p1, "InstalledLocales"

    .line 514
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p0

    check-cast p0, Lcom/ibm/icu/impl/ICUResourceBundle;

    .line 515
    invoke-virtual {p0}, Lcom/ibm/icu/impl/ICUResourceBundle;->getSize()I

    move-result p1

    .line 517
    new-array p1, p1, [Lcom/ibm/icu/util/ULocale;

    .line 518
    invoke-virtual {p0}, Lcom/ibm/icu/impl/ICUResourceBundle;->getIterator()Lcom/ibm/icu/util/UResourceBundleIterator;

    move-result-object p0

    .line 519
    invoke-virtual {p0}, Lcom/ibm/icu/util/UResourceBundleIterator;->reset()V

    const/4 v0, 0x0

    .line 520
    :goto_0
    invoke-virtual {p0}, Lcom/ibm/icu/util/UResourceBundleIterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 521
    invoke-virtual {p0}, Lcom/ibm/icu/util/UResourceBundleIterator;->next()Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ibm/icu/util/UResourceBundle;->getKey()Ljava/lang/String;

    move-result-object v1

    const-string v2, "root"

    .line 522
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    add-int/lit8 v1, v0, 0x1

    .line 523
    sget-object v2, Lcom/ibm/icu/util/ULocale;->ROOT:Lcom/ibm/icu/util/ULocale;

    aput-object v2, p1, v0

    move v0, v1

    goto :goto_0

    :cond_0
    add-int/lit8 v2, v0, 0x1

    .line 525
    new-instance v3, Lcom/ibm/icu/util/ULocale;

    invoke-direct {v3, v1}, Lcom/ibm/icu/util/ULocale;-><init>(Ljava/lang/String;)V

    aput-object v3, p1, v0

    move v0, v2

    goto :goto_0

    :cond_1
    return-object p1
.end method

.method protected static final findResourceWithFallback(Ljava/lang/String;Lcom/ibm/icu/util/UResourceBundle;Lcom/ibm/icu/util/UResourceBundle;)Lcom/ibm/icu/impl/ICUResourceBundle;
    .locals 6

    const/4 v0, 0x0

    if-nez p2, :cond_0

    move-object p2, p1

    :cond_0
    move-object v1, v0

    :goto_0
    if-eqz p1, :cond_6

    .line 765
    check-cast p1, Lcom/ibm/icu/impl/ICUResourceBundle;

    const/16 v2, 0x2f

    .line 766
    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    const/4 v3, -0x1

    const-string v4, "/"

    if-ne v2, v3, :cond_1

    .line 767
    invoke-virtual {p1, p0, v0, p2}, Lcom/ibm/icu/impl/ICUResourceBundle;->handleGet(Ljava/lang/String;Ljava/util/HashMap;Lcom/ibm/icu/util/UResourceBundle;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v1

    check-cast v1, Lcom/ibm/icu/impl/ICUResourceBundle;

    if-eqz v1, :cond_4

    goto :goto_3

    .line 773
    :cond_1
    new-instance v2, Ljava/util/StringTokenizer;

    invoke-direct {v2, p0, v4}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v3, p1

    .line 774
    :goto_1
    invoke-virtual {v2}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 775
    invoke-virtual {v2}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v1

    .line 776
    invoke-virtual {v3, v1, v0, p2}, Lcom/ibm/icu/impl/ICUResourceBundle;->handleGet(Ljava/lang/String;Ljava/util/HashMap;Lcom/ibm/icu/util/UResourceBundle;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lcom/ibm/icu/impl/ICUResourceBundle;

    if-nez v3, :cond_2

    move-object v1, v3

    goto :goto_2

    :cond_2
    move-object v1, v3

    goto :goto_1

    :cond_3
    :goto_2
    if-eqz v1, :cond_4

    goto :goto_3

    .line 787
    :cond_4
    iget-object v2, p1, Lcom/ibm/icu/impl/ICUResourceBundle;->resPath:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_5

    .line 788
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p1, Lcom/ibm/icu/impl/ICUResourceBundle;->resPath:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 791
    :cond_5
    invoke-virtual {p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getParent()Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p1

    goto :goto_0

    :cond_6
    :goto_3
    if-eqz v1, :cond_7

    .line 795
    check-cast p2, Lcom/ibm/icu/impl/ICUResourceBundle;

    invoke-virtual {p2}, Lcom/ibm/icu/impl/ICUResourceBundle;->getLocaleID()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/ibm/icu/impl/ICUResourceBundle;->setLoadingStatus(Ljava/lang/String;)V

    :cond_7
    return-object v1
.end method

.method private getAliasValue(I)Ljava/lang/String;
    .locals 1

    .line 1136
    iget-object v0, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->reader:Lcom/ibm/icu/impl/ICUResourceBundleReader;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/ICUResourceBundleReader;->getAlias(I)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    return-object p1
.end method

.method private static getAvailEntry(Ljava/lang/String;Ljava/lang/ClassLoader;)Lcom/ibm/icu/impl/ICUResourceBundle$AvailEntry;
    .locals 2

    .line 737
    sget-object v0, Lcom/ibm/icu/impl/ICUResourceBundle;->GET_AVAILABLE_CACHE:Ljava/lang/ref/SoftReference;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 738
    invoke-virtual {v0}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    if-eqz v0, :cond_1

    .line 740
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ibm/icu/impl/ICUResourceBundle$AvailEntry;

    goto :goto_0

    :cond_0
    move-object v0, v1

    :cond_1
    :goto_0
    if-nez v1, :cond_3

    .line 745
    new-instance v1, Lcom/ibm/icu/impl/ICUResourceBundle$AvailEntry;

    invoke-direct {v1, p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle$AvailEntry;-><init>(Ljava/lang/String;Ljava/lang/ClassLoader;)V

    if-nez v0, :cond_2

    .line 747
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 748
    invoke-interface {p1, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 749
    new-instance p0, Ljava/lang/ref/SoftReference;

    invoke-direct {p0, p1}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/ibm/icu/impl/ICUResourceBundle;->GET_AVAILABLE_CACHE:Ljava/lang/ref/SoftReference;

    goto :goto_1

    .line 751
    :cond_2
    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    :goto_1
    return-object v1
.end method

.method public static getAvailableLocaleNameSet()Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 424
    sget-object v0, Lcom/ibm/icu/impl/ICUResourceBundle;->ICU_DATA_CLASS_LOADER:Ljava/lang/ClassLoader;

    const-string v1, "com/ibm/icu/impl/data/icudt48b"

    invoke-static {v1, v0}, Lcom/ibm/icu/impl/ICUResourceBundle;->getAvailableLocaleNameSet(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public static getAvailableLocaleNameSet(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/ClassLoader;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 398
    invoke-static {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getAvailEntry(Ljava/lang/String;Ljava/lang/ClassLoader;)Lcom/ibm/icu/impl/ICUResourceBundle$AvailEntry;

    move-result-object p0

    invoke-virtual {p0}, Lcom/ibm/icu/impl/ICUResourceBundle$AvailEntry;->getLocaleNameSet()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public static final getAvailableLocales()[Ljava/util/Locale;
    .locals 2

    .line 456
    sget-object v0, Lcom/ibm/icu/impl/ICUResourceBundle;->ICU_DATA_CLASS_LOADER:Ljava/lang/ClassLoader;

    const-string v1, "com/ibm/icu/impl/data/icudt48b"

    invoke-static {v1, v0}, Lcom/ibm/icu/impl/ICUResourceBundle;->getAvailEntry(Ljava/lang/String;Ljava/lang/ClassLoader;)Lcom/ibm/icu/impl/ICUResourceBundle$AvailEntry;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ibm/icu/impl/ICUResourceBundle$AvailEntry;->getLocaleList()[Ljava/util/Locale;

    move-result-object v0

    return-object v0
.end method

.method public static final getAvailableLocales(Ljava/lang/String;Ljava/lang/ClassLoader;)[Ljava/util/Locale;
    .locals 0

    .line 448
    invoke-static {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getAvailEntry(Ljava/lang/String;Ljava/lang/ClassLoader;)Lcom/ibm/icu/impl/ICUResourceBundle$AvailEntry;

    move-result-object p0

    invoke-virtual {p0}, Lcom/ibm/icu/impl/ICUResourceBundle$AvailEntry;->getLocaleList()[Ljava/util/Locale;

    move-result-object p0

    return-object p0
.end method

.method public static final getAvailableULocales()[Lcom/ibm/icu/util/ULocale;
    .locals 2

    .line 440
    sget-object v0, Lcom/ibm/icu/impl/ICUResourceBundle;->ICU_DATA_CLASS_LOADER:Ljava/lang/ClassLoader;

    const-string v1, "com/ibm/icu/impl/data/icudt48b"

    invoke-static {v1, v0}, Lcom/ibm/icu/impl/ICUResourceBundle;->getAvailableULocales(Ljava/lang/String;Ljava/lang/ClassLoader;)[Lcom/ibm/icu/util/ULocale;

    move-result-object v0

    return-object v0
.end method

.method public static final getAvailableULocales(Ljava/lang/String;Ljava/lang/ClassLoader;)[Lcom/ibm/icu/util/ULocale;
    .locals 0

    .line 432
    invoke-static {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getAvailEntry(Ljava/lang/String;Ljava/lang/ClassLoader;)Lcom/ibm/icu/impl/ICUResourceBundle$AvailEntry;

    move-result-object p0

    invoke-virtual {p0}, Lcom/ibm/icu/impl/ICUResourceBundle$AvailEntry;->getULocaleList()[Lcom/ibm/icu/util/ULocale;

    move-result-object p0

    return-object p0
.end method

.method private static getBundle(Lcom/ibm/icu/impl/ICUResourceBundleReader;Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)Lcom/ibm/icu/impl/ICUResourceBundle;
    .locals 12

    .line 1098
    invoke-virtual {p0}, Lcom/ibm/icu/impl/ICUResourceBundleReader;->getRootResource()I

    move-result v4

    .line 1099
    sget-object v0, Lcom/ibm/icu/impl/ICUResourceBundle;->gPublicTypes:[I

    invoke-static {v4}, Lcom/ibm/icu/impl/ICUResourceBundleReader;->RES_GET_TYPE(I)I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 1100
    new-instance v11, Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceTable;

    const/4 v2, 0x0

    const/4 v5, 0x0

    const-string v3, ""

    move-object v0, v11

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceTable;-><init>(Lcom/ibm/icu/impl/ICUResourceBundleReader;Ljava/lang/String;Ljava/lang/String;ILcom/ibm/icu/impl/ICUResourceBundleImpl;)V

    .line 1104
    iput-object p1, v11, Lcom/ibm/icu/impl/ICUResourceBundleImpl;->baseName:Ljava/lang/String;

    .line 1105
    iput-object p2, v11, Lcom/ibm/icu/impl/ICUResourceBundleImpl;->localeID:Ljava/lang/String;

    .line 1106
    new-instance p0, Lcom/ibm/icu/util/ULocale;

    invoke-direct {p0, p2}, Lcom/ibm/icu/util/ULocale;-><init>(Ljava/lang/String;)V

    iput-object p0, v11, Lcom/ibm/icu/impl/ICUResourceBundleImpl;->ulocale:Lcom/ibm/icu/util/ULocale;

    .line 1107
    iput-object p3, v11, Lcom/ibm/icu/impl/ICUResourceBundleImpl;->loader:Ljava/lang/ClassLoader;

    .line 1108
    iget-object p0, v11, Lcom/ibm/icu/impl/ICUResourceBundleImpl;->reader:Lcom/ibm/icu/impl/ICUResourceBundleReader;

    invoke-virtual {p0}, Lcom/ibm/icu/impl/ICUResourceBundleReader;->getUsesPoolBundle()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 1109
    iget-object p0, v11, Lcom/ibm/icu/impl/ICUResourceBundleImpl;->reader:Lcom/ibm/icu/impl/ICUResourceBundleReader;

    const/4 p2, 0x1

    const-string v0, "pool"

    invoke-static {p1, v0, p3, p2}, Lcom/ibm/icu/impl/ICUResourceBundle;->getBundleInstance(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;Z)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p2

    check-cast p2, Lcom/ibm/icu/impl/ICUResourceBundleImpl;

    iget-object p2, p2, Lcom/ibm/icu/impl/ICUResourceBundleImpl;->reader:Lcom/ibm/icu/impl/ICUResourceBundleReader;

    invoke-virtual {p0, p2}, Lcom/ibm/icu/impl/ICUResourceBundleReader;->setPoolBundleKeys(Lcom/ibm/icu/impl/ICUResourceBundleReader;)V

    :cond_0
    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-string v6, "%%ALIAS"

    move-object v5, v11

    move-object v8, v11

    .line 1112
    invoke-virtual/range {v5 .. v10}, Lcom/ibm/icu/impl/ICUResourceBundleImpl;->handleGetImpl(Ljava/lang/String;Ljava/util/HashMap;Lcom/ibm/icu/util/UResourceBundle;[I[Z)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 1114
    invoke-virtual {p0}, Lcom/ibm/icu/util/UResourceBundle;->getString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/ibm/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p0

    check-cast p0, Lcom/ibm/icu/impl/ICUResourceBundle;

    return-object p0

    :cond_1
    return-object v11

    .line 1102
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Invalid format error"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static getBundleInstance(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;Z)Lcom/ibm/icu/util/UResourceBundle;
    .locals 1

    .line 815
    invoke-static {p0, p1, p2, p3}, Lcom/ibm/icu/impl/ICUResourceBundle;->instantiateBundle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;Z)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p2

    if-eqz p2, :cond_0

    return-object p2

    .line 817
    :cond_0
    new-instance p2, Ljava/util/MissingResourceException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Could not find the bundle "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/"

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".res"

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, ""

    invoke-direct {p2, p0, p1, p1}, Ljava/util/MissingResourceException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    throw p2
.end method

.method public static getFullLocaleNameSet()Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 406
    sget-object v0, Lcom/ibm/icu/impl/ICUResourceBundle;->ICU_DATA_CLASS_LOADER:Ljava/lang/ClassLoader;

    const-string v1, "com/ibm/icu/impl/data/icudt48b"

    invoke-static {v1, v0}, Lcom/ibm/icu/impl/ICUResourceBundle;->getFullLocaleNameSet(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public static getFullLocaleNameSet(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/ClassLoader;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 416
    invoke-static {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getAvailEntry(Ljava/lang/String;Ljava/lang/ClassLoader;)Lcom/ibm/icu/impl/ICUResourceBundle$AvailEntry;

    move-result-object p0

    invoke-virtual {p0}, Lcom/ibm/icu/impl/ICUResourceBundle$AvailEntry;->getFullLocaleNameSet()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public static getFullName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    const-string v0, ".res"

    if-eqz p0, :cond_4

    .line 924
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/16 v1, 0x2e

    .line 930
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    const/4 v3, -0x1

    const/16 v4, 0x2f

    if-ne v2, v3, :cond_2

    .line 931
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-eq v1, v4, :cond_1

    .line 932
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 934
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 937
    :cond_2
    invoke-virtual {p0, v1, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 938
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_3

    .line 939
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 941
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "_"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 925
    :cond_4
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_5

    .line 926
    invoke-static {}, Lcom/ibm/icu/util/ULocale;->getDefault()Lcom/ibm/icu/util/ULocale;

    move-result-object p0

    invoke-virtual {p0}, Lcom/ibm/icu/util/ULocale;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 928
    :cond_5
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final getFunctionalEquivalent(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;Lcom/ibm/icu/util/ULocale;[ZZ)Lcom/ibm/icu/util/ULocale;
    .locals 9

    .line 158
    invoke-virtual {p4, p3}, Lcom/ibm/icu/util/ULocale;->getKeywordValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 159
    invoke-virtual {p4}, Lcom/ibm/icu/util/ULocale;->getBaseName()Ljava/lang/String;

    move-result-object p4

    .line 161
    new-instance v1, Lcom/ibm/icu/util/ULocale;

    invoke-direct {v1, p4}, Lcom/ibm/icu/util/ULocale;-><init>(Ljava/lang/String;)V

    const-string v2, "default"

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_1

    .line 168
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const-string v0, ""

    const/4 v5, 0x1

    .line 177
    :goto_1
    invoke-static {p0, v1}, Lcom/ibm/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v6

    check-cast v6, Lcom/ibm/icu/impl/ICUResourceBundle;

    if-eqz p5, :cond_3

    .line 179
    aput-boolean v4, p5, v4

    .line 180
    invoke-static {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getAvailEntry(Ljava/lang/String;Ljava/lang/ClassLoader;)Lcom/ibm/icu/impl/ICUResourceBundle$AvailEntry;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ibm/icu/impl/ICUResourceBundle$AvailEntry;->getULocaleList()[Lcom/ibm/icu/util/ULocale;

    move-result-object p1

    const/4 v7, 0x0

    .line 181
    :goto_2
    array-length v8, p1

    if-ge v7, v8, :cond_3

    .line 182
    aget-object v8, p1, v7

    invoke-virtual {v1, v8}, Lcom/ibm/icu/util/ULocale;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 183
    aput-boolean v3, p5, v4

    goto :goto_3

    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_3
    :goto_3
    const/4 p1, 0x0

    move-object p5, p1

    move-object v7, p5

    const/4 v1, 0x0

    .line 191
    :cond_4
    :try_start_0
    invoke-virtual {v6, p2}, Lcom/ibm/icu/impl/ICUResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v8

    check-cast v8, Lcom/ibm/icu/impl/ICUResourceBundle;

    .line 192
    invoke-virtual {v8, v2}, Lcom/ibm/icu/impl/ICUResourceBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-ne v5, v3, :cond_5

    move-object v0, v7

    const/4 v5, 0x0

    .line 197
    :cond_5
    invoke-virtual {v6}, Lcom/ibm/icu/impl/ICUResourceBundle;->getULocale()Lcom/ibm/icu/util/ULocale;

    move-result-object p5
    :try_end_0
    .catch Ljava/util/MissingResourceException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    nop

    :goto_4
    if-nez p5, :cond_6

    .line 202
    invoke-virtual {v6}, Lcom/ibm/icu/impl/ICUResourceBundle;->getParent()Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v6

    check-cast v6, Lcom/ibm/icu/impl/ICUResourceBundle;

    add-int/lit8 v1, v1, 0x1

    :cond_6
    if-eqz v6, :cond_7

    if-eqz p5, :cond_4

    .line 208
    :cond_7
    new-instance p5, Lcom/ibm/icu/util/ULocale;

    invoke-direct {p5, p4}, Lcom/ibm/icu/util/ULocale;-><init>(Ljava/lang/String;)V

    .line 209
    invoke-static {p0, p5}, Lcom/ibm/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p5

    check-cast p5, Lcom/ibm/icu/impl/ICUResourceBundle;

    move-object v5, p1

    const/4 v3, 0x0

    .line 213
    :cond_8
    :try_start_1
    invoke-virtual {p5, p2}, Lcom/ibm/icu/impl/ICUResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v6

    check-cast v6, Lcom/ibm/icu/impl/ICUResourceBundle;

    .line 214
    invoke-virtual {v6, v0}, Lcom/ibm/icu/impl/ICUResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    .line 215
    invoke-virtual {v6}, Lcom/ibm/icu/impl/ICUResourceBundle;->getULocale()Lcom/ibm/icu/util/ULocale;

    move-result-object v5

    if-eqz v5, :cond_9

    if-le v3, v1, :cond_9

    .line 220
    invoke-virtual {v6, v2}, Lcom/ibm/icu/impl/ICUResourceBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 221
    invoke-virtual {p5}, Lcom/ibm/icu/impl/ICUResourceBundle;->getULocale()Lcom/ibm/icu/util/ULocale;
    :try_end_1
    .catch Ljava/util/MissingResourceException; {:try_start_1 .. :try_end_1} :catch_1

    move v1, v3

    goto :goto_5

    :catch_1
    nop

    :cond_9
    :goto_5
    if-nez v5, :cond_a

    .line 228
    invoke-virtual {p5}, Lcom/ibm/icu/impl/ICUResourceBundle;->getParent()Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p5

    check-cast p5, Lcom/ibm/icu/impl/ICUResourceBundle;

    add-int/lit8 v3, v3, 0x1

    :cond_a
    if-eqz p5, :cond_b

    if-eqz v5, :cond_8

    :cond_b
    if-nez v5, :cond_11

    if-eqz v7, :cond_11

    .line 233
    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_11

    .line 238
    new-instance p5, Lcom/ibm/icu/util/ULocale;

    invoke-direct {p5, p4}, Lcom/ibm/icu/util/ULocale;-><init>(Ljava/lang/String;)V

    .line 239
    invoke-static {p0, p5}, Lcom/ibm/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p4

    check-cast p4, Lcom/ibm/icu/impl/ICUResourceBundle;

    move-object p5, v7

    .line 244
    :cond_c
    :try_start_2
    invoke-virtual {p4, p2}, Lcom/ibm/icu/impl/ICUResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/impl/ICUResourceBundle;

    .line 245
    invoke-virtual {v0, v7}, Lcom/ibm/icu/impl/ICUResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v3

    .line 248
    invoke-virtual {p4}, Lcom/ibm/icu/impl/ICUResourceBundle;->getULocale()Lcom/ibm/icu/util/ULocale;

    move-result-object v5

    .line 252
    invoke-virtual {v5}, Lcom/ibm/icu/util/ULocale;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3}, Lcom/ibm/icu/util/UResourceBundle;->getLocale()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_d

    move-object v5, p1

    :cond_d
    if-eqz v5, :cond_e

    if-le v4, v1, :cond_e

    .line 259
    invoke-virtual {v0, v2}, Lcom/ibm/icu/impl/ICUResourceBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    .line 260
    invoke-virtual {p4}, Lcom/ibm/icu/impl/ICUResourceBundle;->getULocale()Lcom/ibm/icu/util/ULocale;
    :try_end_2
    .catch Ljava/util/MissingResourceException; {:try_start_2 .. :try_end_2} :catch_2

    move v1, v4

    goto :goto_6

    :catch_2
    nop

    :cond_e
    :goto_6
    if-nez v5, :cond_f

    .line 267
    invoke-virtual {p4}, Lcom/ibm/icu/impl/ICUResourceBundle;->getParent()Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p4

    check-cast p4, Lcom/ibm/icu/impl/ICUResourceBundle;

    add-int/lit8 v4, v4, 0x1

    :cond_f
    if-eqz p4, :cond_10

    if-eqz v5, :cond_c

    :cond_10
    move v3, v4

    move-object v0, v7

    move-object v7, p5

    :cond_11
    const-string p1, "="

    if-eqz v5, :cond_13

    if-eqz p6, :cond_12

    .line 279
    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_12

    if-gt v3, v1, :cond_12

    return-object v5

    .line 284
    :cond_12
    new-instance p0, Lcom/ibm/icu/util/ULocale;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5}, Lcom/ibm/icu/util/ULocale;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, "@"

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ibm/icu/util/ULocale;-><init>(Ljava/lang/String;)V

    return-object p0

    .line 274
    :cond_13
    new-instance p2, Ljava/util/MissingResourceException;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "Could not find locale containing requested or default keyword."

    invoke-direct {p2, p3, p0, p1}, Ljava/util/MissingResourceException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8

    :goto_7
    throw p2

    :goto_8
    goto :goto_7
.end method

.method public static final getKeywordValues(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .locals 7

    .line 296
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 297
    sget-object v1, Lcom/ibm/icu/impl/ICUResourceBundle;->ICU_DATA_CLASS_LOADER:Ljava/lang/ClassLoader;

    invoke-static {p0, v1}, Lcom/ibm/icu/impl/ICUResourceBundle;->createULocaleList(Ljava/lang/String;Ljava/lang/ClassLoader;)[Lcom/ibm/icu/util/ULocale;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 300
    :goto_0
    array-length v4, v1

    if-ge v3, v4, :cond_2

    .line 302
    :try_start_0
    aget-object v4, v1, v3

    invoke-static {p0, v4}, Lcom/ibm/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v4

    .line 304
    invoke-virtual {v4, p1}, Lcom/ibm/icu/util/UResourceBundle;->getObject(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ibm/icu/impl/ICUResourceBundle;

    check-cast v4, Lcom/ibm/icu/impl/ICUResourceBundle;

    .line 305
    invoke-virtual {v4}, Lcom/ibm/icu/impl/ICUResourceBundle;->getKeys()Ljava/util/Enumeration;

    move-result-object v4

    .line 306
    :cond_0
    :goto_1
    invoke-interface {v4}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 307
    invoke-interface {v4}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const-string v6, "default"

    .line 308
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 310
    invoke-interface {v0, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    new-array p0, v2, [Ljava/lang/String;

    .line 319
    invoke-interface {v0, p0}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method public static final getLocaleList([Lcom/ibm/icu/util/ULocale;)[Ljava/util/Locale;
    .locals 5

    .line 467
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 468
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    const/4 v2, 0x0

    .line 469
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_1

    .line 470
    aget-object v3, p0, v2

    invoke-virtual {v3}, Lcom/ibm/icu/util/ULocale;->toLocale()Ljava/util/Locale;

    move-result-object v3

    .line 471
    invoke-virtual {v1, v3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 472
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 473
    invoke-virtual {v1, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 476
    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    new-array p0, p0, [Ljava/util/Locale;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/util/Locale;

    return-object p0
.end method

.method private getNoFallback()Z
    .locals 1

    .line 1091
    iget-object v0, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->reader:Lcom/ibm/icu/impl/ICUResourceBundleReader;

    invoke-virtual {v0}, Lcom/ibm/icu/impl/ICUResourceBundleReader;->getNoFallback()Z

    move-result v0

    return v0
.end method

.method protected static declared-synchronized instantiateBundle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;Z)Lcom/ibm/icu/util/UResourceBundle;
    .locals 12

    const-class v0, Lcom/ibm/icu/impl/ICUResourceBundle;

    monitor-enter v0

    .line 824
    :try_start_0
    invoke-static {}, Lcom/ibm/icu/util/ULocale;->getDefault()Lcom/ibm/icu/util/ULocale;

    move-result-object v1

    const/16 v2, 0x40

    .line 826
    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-ltz v2, :cond_0

    .line 827
    invoke-static {p1}, Lcom/ibm/icu/util/ULocale;->getBaseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 829
    :cond_0
    invoke-static {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getFullName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 830
    invoke-static {p2, v2, v1}, Lcom/ibm/icu/impl/ICUResourceBundle;->loadFromCache(Ljava/lang/ClassLoader;Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v3

    check-cast v3, Lcom/ibm/icu/impl/ICUResourceBundle;

    const/16 v4, 0x2e

    .line 839
    invoke-virtual {p0, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    const/4 v5, -0x1

    if-ne v4, v5, :cond_1

    const-string v4, "root"

    goto :goto_0

    :cond_1
    const-string v4, ""

    .line 840
    :goto_0
    invoke-virtual {v1}, Lcom/ibm/icu/util/ULocale;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, ""

    .line 842
    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    move-object p1, v4

    .line 845
    :cond_2
    sget-boolean v7, Lcom/ibm/icu/impl/ICUResourceBundle;->DEBUG:Z

    if-eqz v7, :cond_3

    sget-object v7, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Creating "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " currently b is "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_3
    if-nez v3, :cond_f

    .line 847
    invoke-static {p0, p1, p2}, Lcom/ibm/icu/impl/ICUResourceBundle;->createBundle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)Lcom/ibm/icu/impl/ICUResourceBundle;

    move-result-object v3

    .line 849
    sget-boolean v7, Lcom/ibm/icu/impl/ICUResourceBundle;->DEBUG:Z

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eqz v7, :cond_5

    sget-object v7, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "The bundle created is: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v11, " and disableFallback="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v11, " and bundle.getNoFallback="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v3, :cond_4

    invoke-direct {v3}, Lcom/ibm/icu/impl/ICUResourceBundle;->getNoFallback()Z

    move-result v11

    if-eqz v11, :cond_4

    const/4 v11, 0x1

    goto :goto_1

    :cond_4
    const/4 v11, 0x0

    :goto_1
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_5
    if-nez p3, :cond_e

    if-eqz v3, :cond_6

    .line 850
    invoke-direct {v3}, Lcom/ibm/icu/impl/ICUResourceBundle;->getNoFallback()Z

    move-result v7

    if-eqz v7, :cond_6

    goto/16 :goto_4

    :cond_6
    const/16 v7, 0x5f

    if-nez v3, :cond_a

    .line 857
    invoke-virtual {p1, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    if-eq v1, v5, :cond_7

    .line 859
    invoke-virtual {p1, v9, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 860
    invoke-static {p0, p1, p2, p3}, Lcom/ibm/icu/impl/ICUResourceBundle;->instantiateBundle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;Z)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p0

    check-cast p0, Lcom/ibm/icu/impl/ICUResourceBundle;

    if-eqz p0, :cond_8

    .line 861
    invoke-virtual {p0}, Lcom/ibm/icu/impl/ICUResourceBundle;->getULocale()Lcom/ibm/icu/util/ULocale;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/ibm/icu/util/ULocale;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 862
    invoke-virtual {p0, v8}, Lcom/ibm/icu/impl/ICUResourceBundle;->setLoadingStatus(I)V

    goto :goto_2

    .line 865
    :cond_7
    invoke-virtual {v6, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    if-ne p1, v5, :cond_9

    .line 866
    invoke-static {p0, v6, p2, p3}, Lcom/ibm/icu/impl/ICUResourceBundle;->instantiateBundle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;Z)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p0

    check-cast p0, Lcom/ibm/icu/impl/ICUResourceBundle;

    if-eqz p0, :cond_8

    const/4 p1, 0x3

    .line 868
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->setLoadingStatus(I)V

    :cond_8
    :goto_2
    move-object v3, p0

    goto :goto_5

    .line 870
    :cond_9
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result p1

    if-eqz p1, :cond_f

    .line 871
    invoke-static {p0, v4, p2}, Lcom/ibm/icu/impl/ICUResourceBundle;->createBundle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)Lcom/ibm/icu/impl/ICUResourceBundle;

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 p1, 0x2

    .line 873
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->setLoadingStatus(I)V

    goto :goto_2

    :cond_a
    const/4 p1, 0x0

    .line 879
    invoke-virtual {v3}, Lcom/ibm/icu/impl/ICUResourceBundle;->getLocaleID()Ljava/lang/String;

    move-result-object v6

    .line 880
    invoke-virtual {v6, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v7

    .line 882
    invoke-static {p2, v2, v1, v3}, Lcom/ibm/icu/impl/ICUResourceBundle;->addToCache(Ljava/lang/ClassLoader;Ljava/lang/String;Lcom/ibm/icu/util/ULocale;Lcom/ibm/icu/util/UResourceBundle;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lcom/ibm/icu/impl/ICUResourceBundle;

    const-string v1, "%%Parent"

    .line 884
    invoke-virtual {v3, v1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getTableResource(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v5, :cond_b

    const-string p1, "%%Parent"

    .line 885
    invoke-virtual {v3, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 886
    invoke-static {p0, p1, p2, p3}, Lcom/ibm/icu/impl/ICUResourceBundle;->instantiateBundle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;Z)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p1

    goto :goto_3

    :cond_b
    if-eq v7, v5, :cond_c

    .line 888
    invoke-virtual {v6, v9, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, p2, p3}, Lcom/ibm/icu/impl/ICUResourceBundle;->instantiateBundle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;Z)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p1

    goto :goto_3

    .line 889
    :cond_c
    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_d

    .line 890
    invoke-static {p0, v4, p2, v8}, Lcom/ibm/icu/impl/ICUResourceBundle;->instantiateBundle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;Z)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p1

    .line 893
    :cond_d
    :goto_3
    invoke-virtual {v3, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_f

    .line 894
    invoke-virtual {v3, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->setParent(Ljava/util/ResourceBundle;)V

    goto :goto_5

    .line 852
    :cond_e
    :goto_4
    invoke-static {p2, v2, v1, v3}, Lcom/ibm/icu/impl/ICUResourceBundle;->addToCache(Ljava/lang/ClassLoader;Ljava/lang/String;Lcom/ibm/icu/util/ULocale;Lcom/ibm/icu/util/UResourceBundle;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 898
    :cond_f
    :goto_5
    monitor-exit v0

    return-object v3

    :catchall_0
    move-exception p0

    monitor-exit v0

    goto :goto_7

    :goto_6
    throw p0

    :goto_7
    goto :goto_6
.end method


# virtual methods
.method public at(I)Lcom/ibm/icu/impl/ICUResourceBundle;
    .locals 1

    const/4 v0, 0x0

    .line 355
    invoke-virtual {p0, p1, v0, p0}, Lcom/ibm/icu/impl/ICUResourceBundle;->handleGet(ILjava/util/HashMap;Lcom/ibm/icu/util/UResourceBundle;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p1

    check-cast p1, Lcom/ibm/icu/impl/ICUResourceBundle;

    return-object p1
.end method

.method public at(Ljava/lang/String;)Lcom/ibm/icu/impl/ICUResourceBundle;
    .locals 2

    .line 360
    instance-of v0, p0, Lcom/ibm/icu/impl/ICUResourceBundleImpl$ResourceTable;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 361
    invoke-virtual {p0, p1, v1, p0}, Lcom/ibm/icu/impl/ICUResourceBundle;->handleGet(Ljava/lang/String;Ljava/util/HashMap;Lcom/ibm/icu/util/UResourceBundle;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p1

    check-cast p1, Lcom/ibm/icu/impl/ICUResourceBundle;

    return-object p1

    :cond_0
    return-object v1
.end method

.method protected createLookupCache()V
    .locals 3

    .line 1260
    new-instance v0, Lcom/ibm/icu/impl/SimpleCache;

    invoke-virtual {p0}, Lcom/ibm/icu/impl/ICUResourceBundle;->getSize()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    const/16 v2, 0x40

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/4 v2, 0x1

    invoke-direct {v0, v2, v1}, Lcom/ibm/icu/impl/SimpleCache;-><init>(II)V

    iput-object v0, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->lookup:Lcom/ibm/icu/impl/ICUCache;

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 803
    :cond_0
    instance-of v1, p1, Lcom/ibm/icu/impl/ICUResourceBundle;

    if-eqz v1, :cond_1

    .line 804
    check-cast p1, Lcom/ibm/icu/impl/ICUResourceBundle;

    .line 805
    invoke-virtual {p0}, Lcom/ibm/icu/impl/ICUResourceBundle;->getBaseName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getBaseName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/ibm/icu/impl/ICUResourceBundle;->getLocaleID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getLocaleID()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    return v0

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method protected findResource(Ljava/lang/String;Ljava/lang/String;ILjava/util/HashMap;Lcom/ibm/icu/util/UResourceBundle;)Lcom/ibm/icu/impl/ICUResourceBundle;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/ibm/icu/util/UResourceBundle;",
            ")",
            "Lcom/ibm/icu/impl/ICUResourceBundle;"
        }
    .end annotation

    .line 1150
    iget-object v0, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->loader:Ljava/lang/ClassLoader;

    .line 1153
    invoke-direct {p0, p3}, Lcom/ibm/icu/impl/ICUResourceBundle;->getAliasValue(I)Ljava/lang/String;

    move-result-object p3

    if-nez p4, :cond_0

    .line 1155
    new-instance p4, Ljava/util/HashMap;

    invoke-direct {p4}, Ljava/util/HashMap;-><init>()V

    .line 1157
    :cond_0
    invoke-virtual {p4, p3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_b

    const-string v1, ""

    .line 1161
    invoke-virtual {p4, p3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v2, 0x2f

    .line 1162
    invoke-virtual {p3, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-nez v3, :cond_3

    .line 1163
    invoke-virtual {p3, v2, v6}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    add-int/lit8 v7, v3, 0x1

    .line 1164
    invoke-virtual {p3, v2, v7}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    .line 1165
    invoke-virtual {p3, v6, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    if-gez v2, :cond_1

    .line 1167
    invoke-virtual {p3, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 1172
    :cond_1
    invoke-virtual {p3, v7, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    add-int/2addr v2, v6

    .line 1173
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {p3, v2, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    move-object v9, v2

    move-object v2, p2

    move-object p2, v9

    :goto_0
    const-string v7, "ICUDATA"

    .line 1176
    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 1178
    sget-object v0, Lcom/ibm/icu/impl/ICUResourceBundle;->ICU_DATA_CLASS_LOADER:Ljava/lang/ClassLoader;

    const-string v3, "com/ibm/icu/impl/data/icudt48b"

    goto :goto_2

    .line 1179
    :cond_2
    invoke-virtual {v3, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    if-le v7, v4, :cond_5

    const/16 v7, 0x2d

    .line 1180
    invoke-virtual {v3, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    if-le v7, v4, :cond_5

    .line 1182
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "com/ibm/icu/impl/data/icudt48b/"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/2addr v7, v6

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v3, v7, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1183
    sget-object v0, Lcom/ibm/icu/impl/ICUResourceBundle;->ICU_DATA_CLASS_LOADER:Ljava/lang/ClassLoader;

    goto :goto_2

    .line 1188
    :cond_3
    invoke-virtual {p3, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-eq v2, v4, :cond_4

    .line 1190
    invoke-virtual {p3, v5, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    add-int/2addr v2, v6

    .line 1191
    invoke-virtual {p3, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    move-object v9, v2

    move-object v2, p2

    move-object p2, v9

    goto :goto_1

    :cond_4
    move-object v2, p3

    .line 1198
    :goto_1
    iget-object v3, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->baseName:Ljava/lang/String;

    :cond_5
    :goto_2
    const-string v4, "LOCALE"

    .line 1202
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v6, 0x0

    if-eqz v4, :cond_6

    .line 1203
    iget-object p2, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->baseName:Ljava/lang/String;

    const/16 p4, 0x8

    .line 1204
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p3, p4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p3

    .line 1205
    check-cast p5, Lcom/ibm/icu/impl/ICUResourceBundle;

    invoke-virtual {p5}, Lcom/ibm/icu/impl/ICUResourceBundle;->getLocaleID()Ljava/lang/String;

    move-result-object p4

    .line 1208
    invoke-static {p2, p4, v0, v5}, Lcom/ibm/icu/impl/ICUResourceBundle;->getBundleInstance(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;Z)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p2

    check-cast p2, Lcom/ibm/icu/impl/ICUResourceBundle;

    if-eqz p2, :cond_9

    .line 1210
    invoke-static {p3, p2, v6}, Lcom/ibm/icu/impl/ICUResourceBundle;->findResourceWithFallback(Ljava/lang/String;Lcom/ibm/icu/util/UResourceBundle;Lcom/ibm/icu/util/UResourceBundle;)Lcom/ibm/icu/impl/ICUResourceBundle;

    move-result-object v6

    goto :goto_5

    :cond_6
    if-nez v2, :cond_7

    .line 1225
    invoke-static {v3, v1, v0, v5}, Lcom/ibm/icu/impl/ICUResourceBundle;->getBundleInstance(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;Z)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p3

    check-cast p3, Lcom/ibm/icu/impl/ICUResourceBundle;

    goto :goto_3

    .line 1228
    :cond_7
    invoke-static {v3, v2, v0, v5}, Lcom/ibm/icu/impl/ICUResourceBundle;->getBundleInstance(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;Z)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p3

    check-cast p3, Lcom/ibm/icu/impl/ICUResourceBundle;

    .line 1232
    :goto_3
    new-instance v0, Ljava/util/StringTokenizer;

    const-string v1, "/"

    invoke-direct {v0, p2, v1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1234
    :goto_4
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p2

    if-eqz p2, :cond_9

    .line 1235
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p2

    .line 1236
    invoke-virtual {p3, p2, p4, p5}, Lcom/ibm/icu/impl/ICUResourceBundle;->get(Ljava/lang/String;Ljava/util/HashMap;Lcom/ibm/icu/util/UResourceBundle;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p2

    move-object v6, p2

    check-cast v6, Lcom/ibm/icu/impl/ICUResourceBundle;

    if-nez v6, :cond_8

    goto :goto_5

    :cond_8
    move-object p3, v6

    goto :goto_4

    :cond_9
    :goto_5
    if-eqz v6, :cond_a

    return-object v6

    .line 1249
    :cond_a
    new-instance p2, Ljava/util/MissingResourceException;

    iget-object p3, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->localeID:Ljava/lang/String;

    iget-object p4, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->baseName:Ljava/lang/String;

    invoke-direct {p2, p3, p4, p1}, Ljava/util/MissingResourceException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    throw p2

    .line 1158
    :cond_b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Circular references in the resource bundles"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_7

    :goto_6
    throw p1

    :goto_7
    goto :goto_6
.end method

.method public findTopLevel(I)Lcom/ibm/icu/impl/ICUResourceBundle;
    .locals 0

    .line 368
    invoke-super {p0, p1}, Lcom/ibm/icu/util/UResourceBundle;->findTopLevel(I)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p1

    check-cast p1, Lcom/ibm/icu/impl/ICUResourceBundle;

    return-object p1
.end method

.method public findTopLevel(Ljava/lang/String;)Lcom/ibm/icu/impl/ICUResourceBundle;
    .locals 0

    .line 373
    invoke-super {p0, p1}, Lcom/ibm/icu/util/UResourceBundle;->findTopLevel(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p1

    check-cast p1, Lcom/ibm/icu/impl/ICUResourceBundle;

    return-object p1
.end method

.method public bridge synthetic findTopLevel(I)Lcom/ibm/icu/util/UResourceBundle;
    .locals 0

    .line 37
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->findTopLevel(I)Lcom/ibm/icu/impl/ICUResourceBundle;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic findTopLevel(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;
    .locals 0

    .line 37
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->findTopLevel(Ljava/lang/String;)Lcom/ibm/icu/impl/ICUResourceBundle;

    move-result-object p1

    return-object p1
.end method

.method public findWithFallback(Ljava/lang/String;)Lcom/ibm/icu/impl/ICUResourceBundle;
    .locals 1

    const/4 v0, 0x0

    .line 383
    invoke-static {p1, p0, v0}, Lcom/ibm/icu/impl/ICUResourceBundle;->findResourceWithFallback(Ljava/lang/String;Lcom/ibm/icu/util/UResourceBundle;Lcom/ibm/icu/util/UResourceBundle;)Lcom/ibm/icu/impl/ICUResourceBundle;

    move-result-object p1

    return-object p1
.end method

.method get(Ljava/lang/String;Ljava/util/HashMap;Lcom/ibm/icu/util/UResourceBundle;)Lcom/ibm/icu/util/UResourceBundle;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/ibm/icu/util/UResourceBundle;",
            ")",
            "Lcom/ibm/icu/util/UResourceBundle;"
        }
    .end annotation

    .line 901
    invoke-virtual {p0, p1, p2, p3}, Lcom/ibm/icu/impl/ICUResourceBundle;->handleGet(Ljava/lang/String;Ljava/util/HashMap;Lcom/ibm/icu/util/UResourceBundle;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/impl/ICUResourceBundle;

    if-nez v0, :cond_2

    .line 903
    invoke-virtual {p0}, Lcom/ibm/icu/impl/ICUResourceBundle;->getParent()Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/impl/ICUResourceBundle;

    if-eqz v0, :cond_0

    .line 906
    invoke-virtual {v0, p1, p2, p3}, Lcom/ibm/icu/impl/ICUResourceBundle;->get(Ljava/lang/String;Ljava/util/HashMap;Lcom/ibm/icu/util/UResourceBundle;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p2

    check-cast p2, Lcom/ibm/icu/impl/ICUResourceBundle;

    move-object v0, p2

    :cond_0
    if-eqz v0, :cond_1

    goto :goto_0

    .line 909
    :cond_1
    invoke-virtual {p0}, Lcom/ibm/icu/impl/ICUResourceBundle;->getBaseName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0}, Lcom/ibm/icu/impl/ICUResourceBundle;->getLocaleID()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Lcom/ibm/icu/impl/ICUResourceBundle;->getFullName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 910
    new-instance p3, Ljava/util/MissingResourceException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Can\'t find resource for bundle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", key "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p3, p2, v0, p1}, Ljava/util/MissingResourceException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    throw p3

    .line 915
    :cond_2
    :goto_0
    check-cast p3, Lcom/ibm/icu/impl/ICUResourceBundle;

    invoke-virtual {p3}, Lcom/ibm/icu/impl/ICUResourceBundle;->getLocaleID()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->setLoadingStatus(Ljava/lang/String;)V

    return-object v0
.end method

.method public getAliasPath()Ljava/lang/String;
    .locals 1

    .line 1406
    iget v0, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->resource:I

    invoke-direct {p0, v0}, Lcom/ibm/icu/impl/ICUResourceBundle;->getAliasValue(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAliasPath(I)Ljava/lang/String;
    .locals 0

    .line 1394
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getTableResource(I)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getAliasValue(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getAliasPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1418
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getTableResource(Ljava/lang/String;)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getAliasValue(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected getBaseName()Ljava/lang/String;
    .locals 1

    .line 1041
    iget-object v0, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->baseName:Ljava/lang/String;

    return-object v0
.end method

.method public getKey()Ljava/lang/String;
    .locals 1

    .line 1057
    iget-object v0, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->key:Ljava/lang/String;

    return-object v0
.end method

.method protected getKey(I)Ljava/lang/String;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public getKeysSafe()Ljava/util/Enumeration;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Enumeration<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1442
    iget v0, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->resource:I

    invoke-static {v0}, Lcom/ibm/icu/impl/ICUResourceBundleReader;->URES_IS_TABLE(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1444
    invoke-virtual {p0}, Lcom/ibm/icu/impl/ICUResourceBundle;->getKeys()Ljava/util/Enumeration;

    move-result-object v0

    return-object v0

    .line 1446
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1447
    invoke-virtual {p0}, Lcom/ibm/icu/impl/ICUResourceBundle;->getSize()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    .line 1450
    invoke-virtual {p0, v2}, Lcom/ibm/icu/impl/ICUResourceBundle;->getKey(I)Ljava/lang/String;

    move-result-object v3

    .line 1451
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1457
    :cond_1
    invoke-static {v0}, Ljava/util/Collections;->enumeration(Ljava/util/Collection;)Ljava/util/Enumeration;

    move-result-object v0

    return-object v0
.end method

.method public getLoadingStatus()I
    .locals 1

    .line 119
    iget v0, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->loadingStatus:I

    return v0
.end method

.method public getLocale()Ljava/util/Locale;
    .locals 1

    .line 487
    invoke-virtual {p0}, Lcom/ibm/icu/impl/ICUResourceBundle;->getULocale()Lcom/ibm/icu/util/ULocale;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ibm/icu/util/ULocale;->toLocale()Ljava/util/Locale;

    move-result-object v0

    return-object v0
.end method

.method protected getLocaleID()Ljava/lang/String;
    .locals 1

    .line 1037
    iget-object v0, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->localeID:Ljava/lang/String;

    return-object v0
.end method

.method public getParent()Lcom/ibm/icu/util/UResourceBundle;
    .locals 1

    .line 1049
    iget-object v0, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->parent:Ljava/util/ResourceBundle;

    check-cast v0, Lcom/ibm/icu/util/UResourceBundle;

    return-object v0
.end method

.method public getResPath()Ljava/lang/String;
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->resPath:Ljava/lang/String;

    return-object v0
.end method

.method public getStringWithFallback(Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/MissingResourceException;
        }
    .end annotation

    .line 388
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getWithFallback(Ljava/lang/String;)Lcom/ibm/icu/impl/ICUResourceBundle;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected getTableResource(I)I
    .locals 0

    const/4 p1, -0x1

    return p1
.end method

.method protected getTableResource(Ljava/lang/String;)I
    .locals 0

    const/4 p1, -0x1

    return p1
.end method

.method public getType()I
    .locals 2

    .line 1083
    sget-object v0, Lcom/ibm/icu/impl/ICUResourceBundle;->gPublicTypes:[I

    iget v1, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->resource:I

    invoke-static {v1}, Lcom/ibm/icu/impl/ICUResourceBundleReader;->RES_GET_TYPE(I)I

    move-result v1

    aget v0, v0, v1

    return v0
.end method

.method public getULocale()Lcom/ibm/icu/util/ULocale;
    .locals 1

    .line 1045
    iget-object v0, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->ulocale:Lcom/ibm/icu/util/ULocale;

    return-object v0
.end method

.method public getWithFallback(Ljava/lang/String;)Lcom/ibm/icu/impl/ICUResourceBundle;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/MissingResourceException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 343
    invoke-static {p1, p0, v0}, Lcom/ibm/icu/impl/ICUResourceBundle;->findResourceWithFallback(Ljava/lang/String;Lcom/ibm/icu/util/UResourceBundle;Lcom/ibm/icu/util/UResourceBundle;)Lcom/ibm/icu/impl/ICUResourceBundle;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 346
    :cond_0
    new-instance v0, Ljava/util/MissingResourceException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Can\'t find resource for bundle "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", key "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/ibm/icu/impl/ICUResourceBundle;->getType()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/ibm/icu/impl/ICUResourceBundle;->getKey()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, p1, v2}, Ljava/util/MissingResourceException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    throw v0
.end method

.method protected handleGet(ILjava/util/HashMap;Lcom/ibm/icu/util/UResourceBundle;)Lcom/ibm/icu/util/UResourceBundle;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/ibm/icu/util/UResourceBundle;",
            ")",
            "Lcom/ibm/icu/util/UResourceBundle;"
        }
    .end annotation

    .line 1284
    iget-object v0, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->lookup:Lcom/ibm/icu/impl/ICUCache;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1285
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 1286
    iget-object v0, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->lookup:Lcom/ibm/icu/impl/ICUCache;

    invoke-interface {v0, v1}, Lcom/ibm/icu/impl/ICUCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/util/UResourceBundle;

    move-object v2, v1

    move-object v1, v0

    move-object v0, v2

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-nez v1, :cond_2

    const/4 v1, 0x1

    new-array v1, v1, [Z

    .line 1290
    invoke-virtual {p0, p1, p2, p3, v1}, Lcom/ibm/icu/impl/ICUResourceBundle;->handleGetImpl(ILjava/util/HashMap;Lcom/ibm/icu/util/UResourceBundle;[Z)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 1291
    iget-object p2, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->lookup:Lcom/ibm/icu/impl/ICUCache;

    if-eqz p2, :cond_1

    const/4 p3, 0x0

    aget-boolean p3, v1, p3

    if-nez p3, :cond_1

    .line 1293
    invoke-virtual {p1}, Lcom/ibm/icu/util/UResourceBundle;->getKey()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p2, p3, p1}, Lcom/ibm/icu/impl/ICUCache;->put(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1294
    iget-object p2, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->lookup:Lcom/ibm/icu/impl/ICUCache;

    invoke-interface {p2, v0, p1}, Lcom/ibm/icu/impl/ICUCache;->put(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_1
    move-object v1, p1

    :cond_2
    return-object v1
.end method

.method protected handleGet(Ljava/lang/String;Ljava/util/HashMap;Lcom/ibm/icu/util/UResourceBundle;)Lcom/ibm/icu/util/UResourceBundle;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/ibm/icu/util/UResourceBundle;",
            ")",
            "Lcom/ibm/icu/util/UResourceBundle;"
        }
    .end annotation

    .line 1265
    iget-object v0, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->lookup:Lcom/ibm/icu/impl/ICUCache;

    if-eqz v0, :cond_0

    .line 1266
    invoke-interface {v0, p1}, Lcom/ibm/icu/impl/ICUCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/util/UResourceBundle;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    const/4 v0, 0x1

    new-array v7, v0, [I

    new-array v0, v0, [Z

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, v7

    move-object v6, v0

    .line 1271
    invoke-virtual/range {v1 .. v6}, Lcom/ibm/icu/impl/ICUResourceBundle;->handleGetImpl(Ljava/lang/String;Ljava/util/HashMap;Lcom/ibm/icu/util/UResourceBundle;[I[Z)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 1272
    iget-object p3, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->lookup:Lcom/ibm/icu/impl/ICUCache;

    if-eqz p3, :cond_1

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    if-nez v0, :cond_1

    .line 1274
    invoke-interface {p3, p1, p2}, Lcom/ibm/icu/impl/ICUCache;->put(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1275
    iget-object p1, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->lookup:Lcom/ibm/icu/impl/ICUCache;

    aget p3, v7, v1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p1, p3, p2}, Lcom/ibm/icu/impl/ICUCache;->put(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_1
    move-object v0, p2

    :cond_2
    return-object v0
.end method

.method protected handleGetImpl(ILjava/util/HashMap;Lcom/ibm/icu/util/UResourceBundle;[Z)Lcom/ibm/icu/util/UResourceBundle;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/ibm/icu/util/UResourceBundle;",
            "[Z)",
            "Lcom/ibm/icu/util/UResourceBundle;"
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method protected handleGetImpl(Ljava/lang/String;Ljava/util/HashMap;Lcom/ibm/icu/util/UResourceBundle;[I[Z)Lcom/ibm/icu/util/UResourceBundle;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/ibm/icu/util/UResourceBundle;",
            "[I[Z)",
            "Lcom/ibm/icu/util/UResourceBundle;"
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method protected handleGetKeys()Ljava/util/Enumeration;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Enumeration<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1467
    invoke-virtual {p0}, Lcom/ibm/icu/impl/ICUResourceBundle;->handleKeySet()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->enumeration(Ljava/util/Collection;)Ljava/util/Enumeration;

    move-result-object v0

    return-object v0
.end method

.method public isAlias()Z
    .locals 2

    .line 1361
    iget v0, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->resource:I

    invoke-static {v0}, Lcom/ibm/icu/impl/ICUResourceBundleReader;->RES_GET_TYPE(I)I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isAlias(I)Z
    .locals 1

    .line 1349
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getTableResource(I)I

    move-result p1

    invoke-static {p1}, Lcom/ibm/icu/impl/ICUResourceBundleReader;->RES_GET_TYPE(I)I

    move-result p1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public isAlias(Ljava/lang/String;)Z
    .locals 1

    .line 1378
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getTableResource(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Lcom/ibm/icu/impl/ICUResourceBundleReader;->RES_GET_TYPE(I)I

    move-result p1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method protected isTopLevelResource()Z
    .locals 1

    .line 1471
    iget-object v0, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->resPath:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setLoadingStatus(I)V
    .locals 0

    .line 109
    iput p1, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->loadingStatus:I

    return-void
.end method

.method public setLoadingStatus(Ljava/lang/String;)V
    .locals 2

    .line 123
    invoke-virtual {p0}, Lcom/ibm/icu/impl/ICUResourceBundle;->getLocaleID()Ljava/lang/String;

    move-result-object v0

    const-string v1, "root"

    .line 124
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p1, 0x2

    .line 125
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->setLoadingStatus(I)V

    goto :goto_0

    .line 126
    :cond_0
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x4

    .line 127
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->setLoadingStatus(I)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    .line 129
    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->setLoadingStatus(I)V

    :goto_0
    return-void
.end method

.method protected setParent(Ljava/util/ResourceBundle;)V
    .locals 0

    .line 1053
    iput-object p1, p0, Lcom/ibm/icu/impl/ICUResourceBundle;->parent:Ljava/util/ResourceBundle;

    return-void
.end method
