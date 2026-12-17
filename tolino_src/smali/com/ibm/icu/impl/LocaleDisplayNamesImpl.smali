.class public Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;
.super Lcom/ibm/icu/text/LocaleDisplayNames;
.source "LocaleDisplayNamesImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$Cache;,
        Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$Appender;,
        Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTableType;,
        Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$RegionDataTables;,
        Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$LangDataTables;,
        Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$ICUDataTables;,
        Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTables;,
        Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$ICUDataTable;,
        Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;
    }
.end annotation


# static fields
.field private static final cache:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$Cache;


# instance fields
.field private final appender:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$Appender;

.field private final dialectHandling:Lcom/ibm/icu/text/LocaleDisplayNames$DialectHandling;

.field private final format:Lcom/ibm/icu/text/MessageFormat;

.field private final langData:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;

.field private final locale:Lcom/ibm/icu/util/ULocale;

.field private final regionData:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 26
    new-instance v0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$Cache;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$Cache;-><init>(Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$1;)V

    sput-object v0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->cache:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$Cache;

    return-void
.end method

.method public constructor <init>(Lcom/ibm/icu/util/ULocale;Lcom/ibm/icu/text/LocaleDisplayNames$DialectHandling;)V
    .locals 1

    .line 34
    invoke-direct {p0}, Lcom/ibm/icu/text/LocaleDisplayNames;-><init>()V

    .line 35
    iput-object p2, p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->dialectHandling:Lcom/ibm/icu/text/LocaleDisplayNames$DialectHandling;

    .line 36
    sget-object p2, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$LangDataTables;->impl:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTables;

    invoke-virtual {p2, p1}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTables;->get(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;

    move-result-object p2

    iput-object p2, p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->langData:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;

    .line 37
    sget-object p2, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$RegionDataTables;->impl:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTables;

    invoke-virtual {p2, p1}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTables;->get(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;

    move-result-object p1

    iput-object p1, p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->regionData:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;

    .line 38
    sget-object p1, Lcom/ibm/icu/util/ULocale;->ROOT:Lcom/ibm/icu/util/ULocale;

    iget-object p2, p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->langData:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;

    invoke-virtual {p2}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;->getLocale()Lcom/ibm/icu/util/ULocale;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/ibm/icu/util/ULocale;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->regionData:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->langData:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;

    :goto_0
    invoke-virtual {p1}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;->getLocale()Lcom/ibm/icu/util/ULocale;

    move-result-object p1

    iput-object p1, p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->locale:Lcom/ibm/icu/util/ULocale;

    .line 45
    iget-object p1, p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->langData:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;

    const-string p2, "localeDisplayPattern"

    const-string v0, "separator"

    invoke-virtual {p1, p2, v0}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 46
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, ", "

    .line 49
    :cond_1
    new-instance v0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$Appender;

    invoke-direct {v0, p1}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$Appender;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->appender:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$Appender;

    .line 51
    iget-object p1, p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->langData:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;

    const-string v0, "pattern"

    invoke-virtual {p1, p2, v0}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 52
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    const-string/jumbo p1, "{0} ({1})"

    .line 55
    :cond_2
    new-instance p2, Lcom/ibm/icu/text/MessageFormat;

    invoke-direct {p2, p1}, Lcom/ibm/icu/text/MessageFormat;-><init>(Ljava/lang/String;)V

    iput-object p2, p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->format:Lcom/ibm/icu/text/MessageFormat;

    return-void
.end method

.method public static getInstance(Lcom/ibm/icu/util/ULocale;Lcom/ibm/icu/text/LocaleDisplayNames$DialectHandling;)Lcom/ibm/icu/text/LocaleDisplayNames;
    .locals 2

    .line 29
    sget-object v0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->cache:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$Cache;

    monitor-enter v0

    .line 30
    :try_start_0
    sget-object v1, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->cache:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$Cache;

    invoke-virtual {v1, p0, p1}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$Cache;->get(Lcom/ibm/icu/util/ULocale;Lcom/ibm/icu/text/LocaleDisplayNames$DialectHandling;)Lcom/ibm/icu/text/LocaleDisplayNames;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    .line 31
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static haveData(Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTableType;)Z
    .locals 3

    .line 296
    sget-object v0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$1;->$SwitchMap$com$ibm$icu$impl$LocaleDisplayNamesImpl$DataTableType:[I

    invoke-virtual {p0}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTableType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 298
    sget-object p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$RegionDataTables;->impl:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTables;

    instance-of p0, p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$ICUDataTables;

    return p0

    .line 300
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "unknown type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 297
    :cond_1
    sget-object p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$LangDataTables;->impl:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTables;

    instance-of p0, p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$ICUDataTables;

    return p0
.end method

.method private localeDisplayNameInternal(Lcom/ibm/icu/util/ULocale;)Ljava/lang/String;
    .locals 13

    .line 90
    invoke-virtual {p1}, Lcom/ibm/icu/util/ULocale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    .line 95
    invoke-virtual {p1}, Lcom/ibm/icu/util/ULocale;->getBaseName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    const-string v0, "root"

    .line 98
    :cond_0
    invoke-virtual {p1}, Lcom/ibm/icu/util/ULocale;->getScript()Ljava/lang/String;

    move-result-object v1

    .line 99
    invoke-virtual {p1}, Lcom/ibm/icu/util/ULocale;->getCountry()Ljava/lang/String;

    move-result-object v2

    .line 100
    invoke-virtual {p1}, Lcom/ibm/icu/util/ULocale;->getVariant()Ljava/lang/String;

    move-result-object v3

    .line 102
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-lez v4, :cond_1

    const/4 v4, 0x1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    .line 103
    :goto_0
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_2

    const/4 v7, 0x1

    goto :goto_1

    :cond_2
    const/4 v7, 0x0

    .line 104
    :goto_1
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_3

    const/4 v8, 0x1

    goto :goto_2

    :cond_3
    const/4 v8, 0x0

    .line 107
    :goto_2
    iget-object v9, p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->dialectHandling:Lcom/ibm/icu/text/LocaleDisplayNames$DialectHandling;

    sget-object v10, Lcom/ibm/icu/text/LocaleDisplayNames$DialectHandling;->DIALECT_NAMES:Lcom/ibm/icu/text/LocaleDisplayNames$DialectHandling;

    const/4 v11, 0x0

    if-ne v9, v10, :cond_6

    const/16 v9, 0x5f

    if-eqz v4, :cond_4

    if-eqz v7, :cond_4

    .line 110
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 111
    invoke-direct {p0, v10}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->localeIdName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 112
    invoke-virtual {v12, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_4

    const/4 v4, 0x0

    :goto_3
    const/4 v7, 0x0

    goto :goto_4

    :cond_4
    if-eqz v4, :cond_5

    .line 120
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 121
    invoke-direct {p0, v10}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->localeIdName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 122
    invoke-virtual {v12, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_5

    const/4 v4, 0x0

    goto :goto_4

    :cond_5
    if-eqz v7, :cond_6

    .line 129
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 130
    invoke-direct {p0, v9}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->localeIdName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 131
    invoke-virtual {v12, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_6

    goto :goto_3

    :cond_6
    move-object v12, v11

    :goto_4
    if-nez v12, :cond_7

    .line 141
    invoke-direct {p0, v0}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->localeIdName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 144
    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v4, :cond_8

    .line 147
    invoke-virtual {p0, v1}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->scriptDisplayName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_8
    if-eqz v7, :cond_9

    .line 150
    iget-object v1, p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->appender:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$Appender;

    invoke-virtual {p0, v2}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->regionDisplayName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$Appender;->append(Ljava/lang/String;Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    :cond_9
    if-eqz v8, :cond_a

    .line 153
    iget-object v1, p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->appender:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$Appender;

    invoke-virtual {p0, v3}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->variantDisplayName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$Appender;->append(Ljava/lang/String;Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    .line 156
    :cond_a
    invoke-virtual {p1}, Lcom/ibm/icu/util/ULocale;->getKeywords()Ljava/util/Iterator;

    move-result-object v1

    if-eqz v1, :cond_b

    .line 158
    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    .line 159
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 160
    invoke-virtual {p1, v2}, Lcom/ibm/icu/util/ULocale;->getKeywordValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 161
    iget-object v4, p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->appender:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$Appender;

    invoke-virtual {p0, v2}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->keyDisplayName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7, v0}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$Appender;->append(Ljava/lang/String;Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, "="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2, v3}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->keyValueDisplayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 168
    :cond_b
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-lez p1, :cond_c

    .line 169
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    :cond_c
    if-eqz v11, :cond_d

    .line 173
    iget-object p1, p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->format:Lcom/ibm/icu/text/MessageFormat;

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v12, v0, v6

    aput-object v11, v0, v5

    invoke-virtual {p1, v0}, Lcom/ibm/icu/text/MessageFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_d
    return-object v12
.end method

.method private localeIdName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 180
    iget-object v0, p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->langData:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;

    const-string v1, "Languages"

    invoke-virtual {v0, v1, p1}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public getDialectHandling()Lcom/ibm/icu/text/LocaleDisplayNames$DialectHandling;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->dialectHandling:Lcom/ibm/icu/text/LocaleDisplayNames$DialectHandling;

    return-object v0
.end method

.method public getLocale()Lcom/ibm/icu/util/ULocale;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->locale:Lcom/ibm/icu/util/ULocale;

    return-object v0
.end method

.method public keyDisplayName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 214
    iget-object v0, p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->langData:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;

    const-string v1, "Keys"

    invoke-virtual {v0, v1, p1}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public keyValueDisplayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 219
    iget-object v0, p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->langData:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;

    const-string v1, "Types"

    invoke-virtual {v0, v1, p1, p2}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;->get(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public languageDisplayName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "root"

    .line 186
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const/16 v0, 0x5f

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 189
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->langData:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;

    const-string v1, "Languages"

    invoke-virtual {v0, v1, p1}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_1
    :goto_0
    return-object p1
.end method

.method public localeDisplayName(Lcom/ibm/icu/util/ULocale;)Ljava/lang/String;
    .locals 0

    .line 70
    invoke-direct {p0, p1}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->localeDisplayNameInternal(Lcom/ibm/icu/util/ULocale;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public localeDisplayName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 80
    new-instance v0, Lcom/ibm/icu/util/ULocale;

    invoke-direct {v0, p1}, Lcom/ibm/icu/util/ULocale;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->localeDisplayNameInternal(Lcom/ibm/icu/util/ULocale;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public localeDisplayName(Ljava/util/Locale;)Ljava/lang/String;
    .locals 0

    .line 75
    invoke-static {p1}, Lcom/ibm/icu/util/ULocale;->forLocale(Ljava/util/Locale;)Lcom/ibm/icu/util/ULocale;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->localeDisplayNameInternal(Lcom/ibm/icu/util/ULocale;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public regionDisplayName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 204
    iget-object v0, p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->regionData:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;

    const-string v1, "Countries"

    invoke-virtual {v0, v1, p1}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public scriptDisplayName(I)Ljava/lang/String;
    .locals 0

    .line 199
    invoke-static {p1}, Lcom/ibm/icu/lang/UScript;->getShortName(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->scriptDisplayName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public scriptDisplayName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 194
    iget-object v0, p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->langData:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;

    const-string v1, "Scripts"

    invoke-virtual {v0, v1, p1}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public variantDisplayName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 209
    iget-object v0, p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl;->langData:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;

    const-string v1, "Variants"

    invoke-virtual {v0, v1, p1}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
