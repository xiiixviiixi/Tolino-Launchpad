.class public final Lcom/ibm/icu/util/LocaleData;
.super Ljava/lang/Object;
.source "LocaleData.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ibm/icu/util/LocaleData$PaperSize;,
        Lcom/ibm/icu/util/LocaleData$MeasurementSystem;
    }
.end annotation


# static fields
.field public static final ALT_QUOTATION_END:I = 0x3

.field public static final ALT_QUOTATION_START:I = 0x2

.field public static final DELIMITER_COUNT:I = 0x4

.field public static final ES_AUXILIARY:I = 0x1

.field public static final ES_COUNT:I = 0x4

.field public static final ES_CURRENCY:I = 0x3

.field public static final ES_INDEX:I = 0x2

.field public static final ES_STANDARD:I = 0x0

.field private static final LOCALE_DISPLAY_PATTERN:Ljava/lang/String; = "localeDisplayPattern"

.field private static final MEASUREMENT_SYSTEM:Ljava/lang/String; = "MeasurementSystem"

.field private static final PAPER_SIZE:Ljava/lang/String; = "PaperSize"

.field private static final PATTERN:Ljava/lang/String; = "pattern"

.field public static final QUOTATION_END:I = 0x1

.field public static final QUOTATION_START:I = 0x0

.field private static final SEPARATOR:Ljava/lang/String; = "separator"

.field private static gCLDRVersion:Lcom/ibm/icu/util/VersionInfo;


# instance fields
.field private bundle:Lcom/ibm/icu/impl/ICUResourceBundle;

.field private langBundle:Lcom/ibm/icu/impl/ICUResourceBundle;

.field private noSubstitute:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getCLDRVersion()Lcom/ibm/icu/util/VersionInfo;
    .locals 3

    .line 378
    sget-object v0, Lcom/ibm/icu/util/LocaleData;->gCLDRVersion:Lcom/ibm/icu/util/VersionInfo;

    if-nez v0, :cond_0

    .line 380
    sget-object v0, Lcom/ibm/icu/impl/ICUResourceBundle;->ICU_DATA_CLASS_LOADER:Ljava/lang/ClassLoader;

    const-string v1, "com/ibm/icu/impl/data/icudt48b"

    const-string/jumbo v2, "supplementalData"

    invoke-static {v1, v2, v0}, Lcom/ibm/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v0

    const-string v1, "cldrVersion"

    .line 381
    invoke-virtual {v0, v1}, Lcom/ibm/icu/util/UResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v0

    .line 382
    invoke-virtual {v0}, Lcom/ibm/icu/util/UResourceBundle;->getString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ibm/icu/util/VersionInfo;->getInstance(Ljava/lang/String;)Lcom/ibm/icu/util/VersionInfo;

    move-result-object v0

    sput-object v0, Lcom/ibm/icu/util/LocaleData;->gCLDRVersion:Lcom/ibm/icu/util/VersionInfo;

    .line 384
    :cond_0
    sget-object v0, Lcom/ibm/icu/util/LocaleData;->gCLDRVersion:Lcom/ibm/icu/util/VersionInfo;

    return-object v0
.end method

.method public static getExemplarSet(Lcom/ibm/icu/util/ULocale;I)Lcom/ibm/icu/text/UnicodeSet;
    .locals 1

    .line 114
    invoke-static {p0}, Lcom/ibm/icu/util/LocaleData;->getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/LocaleData;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/ibm/icu/util/LocaleData;->getExemplarSet(II)Lcom/ibm/icu/text/UnicodeSet;

    move-result-object p0

    return-object p0
.end method

.method public static getExemplarSet(Lcom/ibm/icu/util/ULocale;II)Lcom/ibm/icu/text/UnicodeSet;
    .locals 0

    .line 135
    invoke-static {p0}, Lcom/ibm/icu/util/LocaleData;->getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/LocaleData;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/ibm/icu/util/LocaleData;->getExemplarSet(II)Lcom/ibm/icu/text/UnicodeSet;

    move-result-object p0

    return-object p0
.end method

.method public static final getInstance()Lcom/ibm/icu/util/LocaleData;
    .locals 1

    .line 200
    sget-object v0, Lcom/ibm/icu/util/ULocale$Category;->FORMAT:Lcom/ibm/icu/util/ULocale$Category;

    invoke-static {v0}, Lcom/ibm/icu/util/ULocale;->getDefault(Lcom/ibm/icu/util/ULocale$Category;)Lcom/ibm/icu/util/ULocale;

    move-result-object v0

    invoke-static {v0}, Lcom/ibm/icu/util/LocaleData;->getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/LocaleData;

    move-result-object v0

    return-object v0
.end method

.method public static final getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/LocaleData;
    .locals 2

    .line 185
    new-instance v0, Lcom/ibm/icu/util/LocaleData;

    invoke-direct {v0}, Lcom/ibm/icu/util/LocaleData;-><init>()V

    const-string v1, "com/ibm/icu/impl/data/icudt48b"

    .line 186
    invoke-static {v1, p0}, Lcom/ibm/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v1

    check-cast v1, Lcom/ibm/icu/impl/ICUResourceBundle;

    iput-object v1, v0, Lcom/ibm/icu/util/LocaleData;->bundle:Lcom/ibm/icu/impl/ICUResourceBundle;

    const-string v1, "com/ibm/icu/impl/data/icudt48b/lang"

    .line 187
    invoke-static {v1, p0}, Lcom/ibm/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p0

    check-cast p0, Lcom/ibm/icu/impl/ICUResourceBundle;

    iput-object p0, v0, Lcom/ibm/icu/util/LocaleData;->langBundle:Lcom/ibm/icu/impl/ICUResourceBundle;

    const/4 p0, 0x0

    .line 188
    iput-boolean p0, v0, Lcom/ibm/icu/util/LocaleData;->noSubstitute:Z

    return-object v0
.end method

.method public static final getMeasurementSystem(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/LocaleData$MeasurementSystem;
    .locals 1

    const-string v0, "com/ibm/icu/impl/data/icudt48b"

    .line 288
    invoke-static {v0, p0}, Lcom/ibm/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p0

    check-cast p0, Lcom/ibm/icu/impl/ICUResourceBundle;

    const-string v0, "MeasurementSystem"

    .line 289
    invoke-virtual {p0, v0}, Lcom/ibm/icu/util/UResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p0

    .line 291
    invoke-virtual {p0}, Lcom/ibm/icu/util/UResourceBundle;->getInt()I

    move-result p0

    .line 292
    sget-object v0, Lcom/ibm/icu/util/LocaleData$MeasurementSystem;->US:Lcom/ibm/icu/util/LocaleData$MeasurementSystem;

    invoke-static {v0, p0}, Lcom/ibm/icu/util/LocaleData$MeasurementSystem;->access$000(Lcom/ibm/icu/util/LocaleData$MeasurementSystem;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 293
    sget-object p0, Lcom/ibm/icu/util/LocaleData$MeasurementSystem;->US:Lcom/ibm/icu/util/LocaleData$MeasurementSystem;

    return-object p0

    .line 295
    :cond_0
    sget-object v0, Lcom/ibm/icu/util/LocaleData$MeasurementSystem;->SI:Lcom/ibm/icu/util/LocaleData$MeasurementSystem;

    invoke-static {v0, p0}, Lcom/ibm/icu/util/LocaleData$MeasurementSystem;->access$000(Lcom/ibm/icu/util/LocaleData$MeasurementSystem;I)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 296
    sget-object p0, Lcom/ibm/icu/util/LocaleData$MeasurementSystem;->SI:Lcom/ibm/icu/util/LocaleData$MeasurementSystem;

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static final getPaperSize(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/LocaleData$PaperSize;
    .locals 3

    const-string v0, "com/ibm/icu/impl/data/icudt48b"

    .line 342
    invoke-static {v0, p0}, Lcom/ibm/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p0

    check-cast p0, Lcom/ibm/icu/impl/ICUResourceBundle;

    const-string v0, "PaperSize"

    .line 343
    invoke-virtual {p0, v0}, Lcom/ibm/icu/util/UResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p0

    .line 344
    invoke-virtual {p0}, Lcom/ibm/icu/util/UResourceBundle;->getIntVector()[I

    move-result-object p0

    .line 345
    new-instance v0, Lcom/ibm/icu/util/LocaleData$PaperSize;

    const/4 v1, 0x0

    aget v1, p0, v1

    const/4 v2, 0x1

    aget p0, p0, v2

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lcom/ibm/icu/util/LocaleData$PaperSize;-><init>(IILcom/ibm/icu/util/LocaleData$1;)V

    return-object v0
.end method


# virtual methods
.method public getDelimiter(I)Ljava/lang/String;
    .locals 4

    const-string v0, "quotationStart"

    const-string v1, "quotationEnd"

    const-string v2, "alternateQuotationStart"

    const-string v3, "alternateQuotationEnd"

    .line 239
    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    .line 244
    iget-object v1, p0, Lcom/ibm/icu/util/LocaleData;->bundle:Lcom/ibm/icu/impl/ICUResourceBundle;

    const-string v2, "delimiters"

    invoke-virtual {v1, v2}, Lcom/ibm/icu/impl/ICUResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v1

    aget-object p1, v0, p1

    invoke-virtual {v1, p1}, Lcom/ibm/icu/util/UResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object p1

    check-cast p1, Lcom/ibm/icu/impl/ICUResourceBundle;

    .line 246
    iget-boolean v0, p0, Lcom/ibm/icu/util/LocaleData;->noSubstitute:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getLoadingStatus()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 249
    :cond_0
    new-instance v0, Ljava/lang/String;

    invoke-virtual {p1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public getExemplarSet(II)Lcom/ibm/icu/text/UnicodeSet;
    .locals 5

    const-string v0, "ExemplarCharacters"

    const-string v1, "AuxExemplarCharacters"

    const-string v2, "ExemplarCharactersIndex"

    const-string v3, "ExemplarCharactersCurrency"

    .line 155
    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x1

    .line 161
    :try_start_0
    iget-object v4, p0, Lcom/ibm/icu/util/LocaleData;->bundle:Lcom/ibm/icu/impl/ICUResourceBundle;

    aget-object v0, v0, p2

    invoke-virtual {v4, v0}, Lcom/ibm/icu/impl/ICUResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/impl/ICUResourceBundle;

    .line 163
    iget-boolean v4, p0, Lcom/ibm/icu/util/LocaleData;->noSubstitute:Z

    if-eqz v4, :cond_0

    invoke-virtual {v0}, Lcom/ibm/icu/impl/ICUResourceBundle;->getLoadingStatus()I

    move-result v4

    if-ne v4, v2, :cond_0

    return-object v1

    .line 166
    :cond_0
    new-instance v4, Lcom/ibm/icu/text/UnicodeSet;

    invoke-virtual {v0}, Lcom/ibm/icu/impl/ICUResourceBundle;->getString()Ljava/lang/String;

    move-result-object v0

    or-int/2addr p1, v3

    invoke-direct {v4, v0, p1}, Lcom/ibm/icu/text/UnicodeSet;-><init>(Ljava/lang/String;I)V
    :try_end_0
    .catch Ljava/util/MissingResourceException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v4

    :catch_0
    move-exception p1

    if-ne p2, v3, :cond_1

    .line 169
    new-instance p1, Lcom/ibm/icu/text/UnicodeSet;

    invoke-direct {p1}, Lcom/ibm/icu/text/UnicodeSet;-><init>()V

    return-object p1

    :cond_1
    if-ne p2, v2, :cond_2

    return-object v1

    .line 173
    :cond_2
    throw p1
.end method

.method public getLocaleDisplayPattern()Ljava/lang/String;
    .locals 2

    .line 354
    iget-object v0, p0, Lcom/ibm/icu/util/LocaleData;->langBundle:Lcom/ibm/icu/impl/ICUResourceBundle;

    const-string v1, "localeDisplayPattern"

    invoke-virtual {v0, v1}, Lcom/ibm/icu/impl/ICUResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/impl/ICUResourceBundle;

    const-string v1, "pattern"

    .line 355
    invoke-virtual {v0, v1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getStringWithFallback(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getLocaleSeparator()Ljava/lang/String;
    .locals 2

    .line 365
    iget-object v0, p0, Lcom/ibm/icu/util/LocaleData;->langBundle:Lcom/ibm/icu/impl/ICUResourceBundle;

    const-string v1, "localeDisplayPattern"

    invoke-virtual {v0, v1}, Lcom/ibm/icu/impl/ICUResourceBundle;->get(Ljava/lang/String;)Lcom/ibm/icu/util/UResourceBundle;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/impl/ICUResourceBundle;

    const-string v1, "separator"

    .line 366
    invoke-virtual {v0, v1}, Lcom/ibm/icu/impl/ICUResourceBundle;->getStringWithFallback(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getNoSubstitute()Z
    .locals 1

    .line 226
    iget-boolean v0, p0, Lcom/ibm/icu/util/LocaleData;->noSubstitute:Z

    return v0
.end method

.method public setNoSubstitute(Z)V
    .locals 0

    .line 213
    iput-boolean p1, p0, Lcom/ibm/icu/util/LocaleData;->noSubstitute:Z

    return-void
.end method
