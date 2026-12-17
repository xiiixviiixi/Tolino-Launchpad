.class public Lde/telekom/epub/ui/menu/handler/DictionaryManager;
.super Ljava/lang/Object;
.source "DictionaryManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryManagerInitializedListener;,
        Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;
    }
.end annotation


# static fields
.field static DOWNLOADABLE_NAME_TO_INFO:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            ">;"
        }
    .end annotation
.end field

.field static final LOG_TAG:Ljava/lang/String;


# instance fields
.field final collator:Lcom/ibm/icu/text/Collator;

.field private final context:Landroid/content/Context;

.field defaultLangISO2:Ljava/lang/String;

.field defaultLangName:Ljava/lang/String;

.field private dictionaryConfig:Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;

.field final dictionaryInfoComparator:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final documentLanguage:Ljava/lang/String;

.field final fileToNameCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private systemLanguage:Ljava/lang/String;

.field final uncompressedFilenameComparator:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 119
    const-class v0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->LOG_TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 122
    sput-object v0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->DOWNLOADABLE_NAME_TO_INFO:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->defaultLangISO2:Ljava/lang/String;

    const/4 v0, 0x0

    .line 68
    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->defaultLangName:Ljava/lang/String;

    .line 69
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->fileToNameCache:Ljava/util/Map;

    .line 70
    invoke-static {}, Lcom/ibm/icu/text/Collator;->getInstance()Lcom/ibm/icu/text/Collator;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->collator:Lcom/ibm/icu/text/Collator;

    .line 72
    new-instance v1, Lde/telekom/epub/ui/menu/handler/DictionaryManager$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/menu/handler/DictionaryManager$1;-><init>(Lde/telekom/epub/ui/menu/handler/DictionaryManager;)V

    iput-object v1, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->uncompressedFilenameComparator:Ljava/util/Comparator;

    .line 98
    new-instance v1, Lde/telekom/epub/ui/menu/handler/DictionaryManager$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/menu/handler/DictionaryManager$2;-><init>(Lde/telekom/epub/ui/menu/handler/DictionaryManager;)V

    iput-object v1, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->dictionaryInfoComparator:Ljava/util/Comparator;

    .line 123
    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->dictionaryConfig:Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;

    .line 136
    sget-object v1, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->LOG_TAG:Ljava/lang/String;

    const-string v2, "create dictionaryManager"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->context:Landroid/content/Context;

    .line 138
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->systemLanguage:Ljava/lang/String;

    .line 139
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 140
    sget-object p1, Ljava/util/Locale;->GERMAN:Ljava/util/Locale;

    invoke-virtual {p1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->systemLanguage:Ljava/lang/String;

    :cond_0
    if-eqz p2, :cond_1

    .line 143
    iput-object p2, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->documentLanguage:Ljava/lang/String;

    goto :goto_0

    .line 145
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->systemLanguage:Ljava/lang/String;

    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->documentLanguage:Ljava/lang/String;

    .line 147
    :goto_0
    invoke-static {v0}, Lcom/hughes/android/dictionary/engine/TransliteratorManager;->init(Lcom/hughes/android/dictionary/engine/TransliteratorManager$Callback;)Z

    .line 148
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->dictionaryConfig:Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;

    if-nez p1, :cond_2

    .line 149
    new-instance p1, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;

    invoke-direct {p1}, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->dictionaryConfig:Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;

    :cond_2
    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/menu/handler/DictionaryManager;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->initDictionaries()V

    return-void
.end method

.method private checkForDefaultDictionaryOnSameLanguages(Lde/telekom/epub/business/beans/BeanDictionaryInfo;)Z
    .locals 5

    .line 183
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLanguageOne()Ljava/lang/String;

    move-result-object v0

    .line 184
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLanguageTwo()Ljava/lang/String;

    move-result-object v1

    .line 185
    iget-object v2, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->systemLanguage:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->systemLanguage:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 187
    :cond_0
    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v2}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v2

    .line 188
    iget-object v3, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->systemLanguage:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_3

    .line 189
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 190
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->systemLanguage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 191
    invoke-virtual {p1, v4}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setSwap(Z)V

    :cond_2
    return v4

    .line 199
    :cond_3
    sget-object v2, Ljava/util/Locale;->GERMAN:Ljava/util/Locale;

    invoke-virtual {v2}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v2

    .line 200
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_0

    :cond_4
    const/4 p1, 0x0

    return p1

    .line 201
    :cond_5
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->systemLanguage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 202
    invoke-virtual {p1, v4}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setSwap(Z)V

    :cond_6
    return v4
.end method

.method private convertDictionaryInfo(Lcom/hughes/android/dictionary/DictionaryInfo;Z)Lde/telekom/epub/business/beans/BeanDictionaryInfo;
    .locals 3

    .line 221
    new-instance v0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-direct {v0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;-><init>()V

    .line 224
    iget-object v1, p1, Lcom/hughes/android/dictionary/DictionaryInfo;->uncompressedFilename:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setFilename(Ljava/lang/String;)V

    .line 226
    iget-object v1, p1, Lcom/hughes/android/dictionary/DictionaryInfo;->indexInfos:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;

    iget-object v1, v1, Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;->shortName:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setLanguageOne(Ljava/lang/String;)V

    .line 227
    iget-object v1, p1, Lcom/hughes/android/dictionary/DictionaryInfo;->indexInfos:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_0

    .line 228
    iget-object p1, p1, Lcom/hughes/android/dictionary/DictionaryInfo;->indexInfos:Ljava/util/List;

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;

    iget-object p1, p1, Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;->shortName:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setLanguageTwo(Ljava/lang/String;)V

    .line 230
    :cond_0
    invoke-virtual {v0, p2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setLocal(Z)V

    return-object v0
.end method

.method public static getLanguageName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 62
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    if-eqz v0, :cond_0

    .line 63
    iget p1, v0, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;->nameId:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method private initDictionaries()V
    .locals 13

    .line 496
    new-instance v0, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;

    invoke-direct {v0}, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;-><init>()V

    .line 497
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/persistence/db/DbHelper;->getDictionaryInfos()Ljava/util/List;

    move-result-object v1

    .line 498
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    .line 499
    iget-object v3, v0, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;->dictionaryFilesOrdered:Ljava/util/List;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getFilename()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 500
    iget-object v3, v0, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;->dictionaryInfoCache:Ljava/util/Map;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getFilename()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 506
    :cond_0
    new-instance v1, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;

    invoke-direct {v1}, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;-><init>()V

    .line 508
    iget-object v2, v0, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;->dictionaryFilesOrdered:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-wide/16 v4, -0x1

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 509
    iget-object v8, v0, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;->dictionaryInfoCache:Ljava/util/Map;

    invoke-interface {v8, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    .line 510
    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isLocal()Z

    move-result v9

    if-eqz v9, :cond_4

    .line 512
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getCompleteFilePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v9

    .line 513
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v10

    if-eqz v10, :cond_2

    .line 515
    invoke-static {v9}, Lcom/hughes/android/dictionary/engine/Dictionary;->getDictionaryInfo(Ljava/io/File;)Lcom/hughes/android/dictionary/DictionaryInfo;

    move-result-object v9

    if-eqz v9, :cond_2

    .line 517
    iget-object v7, v1, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;->dictionaryFilesOrdered:Ljava/util/List;

    invoke-interface {v7, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 518
    iget-object v7, v1, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;->dictionaryInfoCache:Ljava/util/Map;

    invoke-interface {v7, v3, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v7, 0x0

    :cond_2
    if-eqz v7, :cond_1

    .line 526
    invoke-virtual {v8, v6}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setLocal(Z)V

    .line 527
    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getPrimaryKey()J

    move-result-wide v9

    .line 529
    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getDictionaryId()J

    move-result-wide v11

    cmp-long v7, v11, v4

    if-nez v7, :cond_3

    .line 530
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v3

    invoke-virtual {v3, v9, v10}, Lde/telekom/epub/persistence/db/DbHelper;->deleteDictionaryInfo(J)I

    goto :goto_1

    .line 532
    :cond_3
    iget-object v4, v1, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;->dictionaryFilesOrdered:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 533
    iget-object v4, v1, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;->dictionaryInfoCache:Ljava/util/Map;

    invoke-interface {v4, v3, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 534
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    const-string v4, "isLocal"

    .line 535
    invoke-static {v6}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->booleanToInt(Z)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 536
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v4

    invoke-virtual {v4, v9, v10, v3}, Lde/telekom/epub/persistence/db/DbHelper;->updateDictionaryInfo(JLandroid/content/ContentValues;)I

    goto :goto_1

    .line 540
    :cond_4
    iget-object v4, v1, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;->dictionaryFilesOrdered:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 541
    iget-object v4, v1, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;->dictionaryInfoCache:Ljava/util/Map;

    invoke-interface {v4, v3, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_1

    .line 547
    :cond_5
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 548
    sget-object v2, Lde/telekom/epub/application/SDCardHelper;->FILE_DICTIONARIES:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_c

    .line 550
    array-length v3, v2

    :goto_2
    if-ge v6, v3, :cond_d

    aget-object v8, v2, v6

    .line 551
    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    const-string v10, ".zip"

    .line 552
    invoke-virtual {v9, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_6

    .line 554
    iget-object v10, v1, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;->dictionaryFilesOrdered:Ljava/util/List;

    const-string v11, ".zip"

    const-string v12, ""

    invoke-virtual {v9, v11, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6

    .line 555
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    :cond_6
    const-string v10, ".quickdic"

    .line 558
    invoke-virtual {v9, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_7

    goto/16 :goto_4

    .line 561
    :cond_7
    iget-object v10, v1, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;->dictionaryInfoCache:Ljava/util/Map;

    invoke-interface {v10, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_9

    .line 562
    iget-object v8, v1, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;->dictionaryInfoCache:Ljava/util/Map;

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    .line 563
    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isLocal()Z

    move-result v9

    if-nez v9, :cond_b

    .line 564
    invoke-virtual {v8, v7}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setLocal(Z)V

    .line 566
    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getDictionaryId()J

    move-result-wide v9

    cmp-long v11, v9, v4

    if-eqz v11, :cond_8

    .line 567
    invoke-virtual {v8, v7}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setUpdateAvailable(Z)V

    .line 568
    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isUpdateAvailable()Z

    move-result v9

    invoke-virtual {v8, v9}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setShouldShowUpdateDialog(Z)V

    .line 569
    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getDownloadUrl()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setDownloadUrlUpdate(Ljava/lang/String;)V

    .line 570
    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLastModified()J

    move-result-wide v9

    invoke-virtual {v8, v9, v10}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setLastModifiedUpdate(J)V

    .line 571
    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getChecksum()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setChecksumUpdate(Ljava/lang/String;)V

    .line 572
    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getFilename()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setFilenameUpdate(Ljava/lang/String;)V

    .line 573
    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getDownloadFileSize()J

    move-result-wide v9

    invoke-virtual {v8, v9, v10}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setDownloadFileSizeUpdate(J)V

    .line 574
    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getDownloadUrl()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setDownloadUrlUpdate(Ljava/lang/String;)V

    .line 575
    invoke-static {v8}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->contentValuesFor(Lde/telekom/epub/business/beans/BeanDictionaryInfo;)Landroid/content/ContentValues;

    move-result-object v9

    goto :goto_3

    .line 577
    :cond_8
    new-instance v9, Landroid/content/ContentValues;

    invoke-direct {v9}, Landroid/content/ContentValues;-><init>()V

    const-string v10, "isLocal"

    .line 579
    invoke-static {v7}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->booleanToInt(Z)I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 578
    invoke-virtual {v9, v10, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 582
    :goto_3
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v10

    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getPrimaryKey()J

    move-result-wide v11

    invoke-virtual {v10, v11, v12, v9}, Lde/telekom/epub/persistence/db/DbHelper;->updateDictionaryInfo(JLandroid/content/ContentValues;)I

    goto :goto_4

    .line 588
    :cond_9
    invoke-static {v8}, Lcom/hughes/android/dictionary/engine/Dictionary;->getDictionaryInfo(Ljava/io/File;)Lcom/hughes/android/dictionary/DictionaryInfo;

    move-result-object v10

    if-nez v10, :cond_a

    .line 590
    sget-object v9, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Unable to parse dictionary: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v9, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    .line 593
    :cond_a
    invoke-direct {p0, v10, v7}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->convertDictionaryInfo(Lcom/hughes/android/dictionary/DictionaryInfo;Z)Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    move-result-object v8

    .line 595
    invoke-static {v8}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->contentValuesFor(Lde/telekom/epub/business/beans/BeanDictionaryInfo;)Landroid/content/ContentValues;

    move-result-object v10

    .line 596
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v11

    const-string v12, "dictionaryInfos"

    invoke-virtual {v11, v12, v10}, Lde/telekom/epub/persistence/db/DbHelper;->insert(Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v10

    .line 597
    invoke-virtual {v8, v10, v11}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setPrimaryKey(J)V

    .line 598
    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 599
    iget-object v10, v1, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;->dictionaryInfoCache:Ljava/util/Map;

    invoke-interface {v10, v9, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_b
    :goto_4
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_2

    .line 602
    :cond_c
    sget-object v2, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dictDir is not a diretory: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lde/telekom/epub/application/SDCardHelper;->FILE_DICTIONARIES:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 604
    :cond_d
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_e

    .line 606
    iget-object v2, v1, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;->dictionaryFilesOrdered:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 608
    :cond_e
    monitor-enter p0

    .line 609
    :try_start_0
    iput-object v1, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->dictionaryConfig:Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;

    .line 610
    iget-object v0, v1, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;->dictionaryFilesOrdered:Ljava/util/List;

    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->uncompressedFilenameComparator:Ljava/util/Comparator;

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 611
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_6

    :goto_5
    throw v0

    :goto_6
    goto :goto_5
.end method


# virtual methods
.method public areDictionariesAvailable(Z)Z
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 159
    invoke-virtual {p0}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getAllOfflineTranslationDictionaries()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    .line 161
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getAllOfflineWordbooks()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method public backgroundUpdateDictionaries(Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryManagerInitializedListener;)V
    .locals 2

    .line 171
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lde/telekom/epub/ui/menu/handler/DictionaryManager$3;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/menu/handler/DictionaryManager$3;-><init>(Lde/telekom/epub/ui/menu/handler/DictionaryManager;Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryManagerInitializedListener;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 178
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public declared-synchronized deleteDictionary(Lde/telekom/epub/business/beans/BeanDictionaryInfo;)V
    .locals 2

    monitor-enter p0

    .line 236
    :goto_0
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->dictionaryConfig:Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;

    iget-object v0, v0, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;->dictionaryFilesOrdered:Ljava/util/List;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 238
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->dictionaryConfig:Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;

    iget-object v0, v0, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;->dictionaryInfoCache:Ljava/util/Map;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 239
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getFilename()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getCompleteFilePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 240
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method public declared-synchronized getAllOfflineDictionaries()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 249
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->dictionaryConfig:Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;

    iget-object v1, v1, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;->dictionaryFilesOrdered:Ljava/util/List;

    .line 250
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 251
    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->dictionaryConfig:Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;

    iget-object v1, v1, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;->dictionaryFilesOrdered:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 252
    iget-object v3, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->dictionaryConfig:Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;

    iget-object v3, v3, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;->dictionaryInfoCache:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    if-eqz v2, :cond_0

    .line 253
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isLocal()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 254
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 257
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->dictionaryInfoComparator:Ljava/util/Comparator;

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 258
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method public getAllOfflineTranslationDictionaries()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            ">;"
        }
    .end annotation

    .line 269
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 270
    invoke-virtual {p0}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getAllOfflineDictionaries()Ljava/util/List;

    move-result-object v1

    .line 271
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    .line 272
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isTranslationDictionary()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 273
    iget-object v3, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->documentLanguage:Ljava/lang/String;

    iget-object v4, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->systemLanguage:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 274
    iget-object v3, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->systemLanguage:Ljava/lang/String;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLanguageOne()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v3, 0x1

    .line 275
    invoke-virtual {v2, v3}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setSwap(Z)V

    .line 278
    :cond_1
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public getAllOfflineWordbooks()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            ">;"
        }
    .end annotation

    .line 286
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 287
    invoke-virtual {p0}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getAllOfflineDictionaries()Ljava/util/List;

    move-result-object v1

    .line 288
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    .line 289
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isTranslationDictionary()Z

    move-result v3

    if-nez v3, :cond_0

    .line 290
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public getAllTranslationDictionaries()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            ">;"
        }
    .end annotation

    .line 298
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 299
    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->dictionaryConfig:Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;

    iget-object v1, v1, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;->dictionaryFilesOrdered:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 300
    iget-object v3, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->dictionaryConfig:Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;

    iget-object v3, v3, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;->dictionaryInfoCache:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    .line 301
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isTranslationDictionary()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 302
    iget-object v3, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->documentLanguage:Ljava/lang/String;

    iget-object v4, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->systemLanguage:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 303
    iget-object v3, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->systemLanguage:Ljava/lang/String;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLanguageOne()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v3, 0x1

    .line 304
    invoke-virtual {v2, v3}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setSwap(Z)V

    .line 307
    :cond_1
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public getAllWordbooks()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            ">;"
        }
    .end annotation

    .line 315
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 316
    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->dictionaryConfig:Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;

    iget-object v1, v1, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;->dictionaryFilesOrdered:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 317
    iget-object v3, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->dictionaryConfig:Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;

    iget-object v3, v3, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;->dictionaryInfoCache:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    if-eqz v2, :cond_0

    .line 319
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isTranslationDictionary()Z

    move-result v3

    if-nez v3, :cond_0

    .line 320
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public getCompleteFilePath(Ljava/lang/String;)Ljava/io/File;
    .locals 2

    .line 329
    new-instance v0, Ljava/io/File;

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_DICTIONARIES:Ljava/io/File;

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public getDefaultDictionary(Z)Lde/telekom/epub/business/beans/BeanDictionaryInfo;
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_5

    .line 345
    invoke-virtual {p0}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getAllOfflineTranslationDictionaries()Ljava/util/List;

    move-result-object p1

    .line 346
    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->documentLanguage:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->systemLanguage:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 347
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    if-eqz v1, :cond_1

    .line 349
    invoke-direct {p0, v2}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->checkForDefaultDictionaryOnSameLanguages(Lde/telekom/epub/business/beans/BeanDictionaryInfo;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    .line 355
    :cond_1
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLanguageOne()Ljava/lang/String;

    move-result-object v3

    .line 356
    iget-object v4, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->documentLanguage:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    iget-object v4, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->systemLanguage:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 357
    :cond_2
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLanguageTwo()Ljava/lang/String;

    move-result-object v3

    .line 358
    iget-object v4, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->documentLanguage:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    iget-object v4, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->systemLanguage:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 359
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->systemLanguage:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    const/4 p1, 0x1

    .line 360
    invoke-virtual {v2, p1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setSwap(Z)V

    :cond_4
    :goto_0
    move-object v0, v2

    goto :goto_1

    .line 369
    :cond_5
    invoke-virtual {p0}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getAllOfflineWordbooks()Ljava/util/List;

    move-result-object p1

    .line 370
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    .line 371
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLanguageOne()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->documentLanguage:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    move-object v0, v1

    :cond_7
    :goto_1
    return-object v0
.end method

.method public getDefaultSecondLanguageForTranslationDictionary(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 383
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->systemLanguage:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 384
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 385
    sget-object p1, Ljava/util/Locale;->GERMAN:Ljava/util/Locale;

    invoke-virtual {p1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 387
    :cond_0
    sget-object p1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 390
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->systemLanguage:Ljava/lang/String;

    :goto_0
    return-object p1
.end method

.method public declared-synchronized getDictionaryInfo(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDictionaryInfo;
    .locals 1

    monitor-enter p0

    .line 403
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->dictionaryConfig:Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;

    iget-object v0, v0, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;->dictionaryInfoCache:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized getDictionaryName(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    monitor-enter p0

    .line 418
    :try_start_0
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    .line 419
    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->defaultLangISO2:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 420
    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->defaultLangISO2:Ljava/lang/String;

    .line 421
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->fileToNameCache:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const/4 v0, 0x0

    .line 422
    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->defaultLangName:Ljava/lang/String;

    .line 424
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->defaultLangName:Ljava/lang/String;

    if-nez v0, :cond_1

    .line 425
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->defaultLangISO2:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getLanguageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->defaultLangName:Ljava/lang/String;

    .line 427
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->fileToNameCache:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_2

    .line 429
    monitor-exit p0

    return-object v0

    .line 432
    :cond_2
    :try_start_1
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->dictionaryConfig:Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;

    iget-object v0, v0, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;->dictionaryInfoCache:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    if-eqz v0, :cond_6

    .line 434
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    .line 437
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isTranslationDictionary()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLanguageOne()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->defaultLangISO2:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    const/4 v2, 0x1

    :cond_3
    if-eqz v2, :cond_4

    .line 441
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLanguageTwo()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getLanguageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "-"

    .line 442
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 443
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLanguageOne()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getLanguageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 445
    :cond_4
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLanguageOne()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getLanguageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 446
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isTranslationDictionary()Z

    move-result v2

    if-eqz v2, :cond_5

    const-string v2, "-"

    .line 447
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 448
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLanguageTwo()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getLanguageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 451
    :cond_5
    :goto_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_6
    const-string v0, ".quickdic"

    const-string v1, ""

    .line 453
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 455
    :goto_1
    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->fileToNameCache:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 456
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public getDownloadable(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDictionaryInfo;
    .locals 1

    .line 461
    sget-object v0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->DOWNLOADABLE_NAME_TO_INFO:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    return-object p1
.end method

.method public getLanguageName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 467
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    if-eqz v0, :cond_0

    .line 468
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->context:Landroid/content/Context;

    iget v0, v0, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;->nameId:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method public getMissingDictionaryName(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 1

    if-eqz p2, :cond_0

    .line 483
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getDefaultSecondLanguageForTranslationDictionary(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 484
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getLanguageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " - "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getLanguageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 486
    :cond_0
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getLanguageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public initDictionaries(Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryManagerInitializedListener;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 623
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->backgroundUpdateDictionaries(Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryManagerInitializedListener;)V

    goto :goto_0

    .line 625
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->initDictionaries()V

    :goto_0
    return-void
.end method

.method public isDictInfoSwapped(Lde/telekom/epub/business/beans/BeanDictionaryInfo;)Z
    .locals 3

    .line 640
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLanguageOne()Ljava/lang/String;

    move-result-object v0

    .line 641
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getFilename()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 642
    :goto_0
    invoke-virtual {p1, v0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setSwap(Z)V

    return v0
.end method

.method public updateAvailable(Lde/telekom/epub/business/beans/BeanDictionaryInfo;)Z
    .locals 1

    .line 653
    sget-object v0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->DOWNLOADABLE_NAME_TO_INFO:Ljava/util/Map;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getFilename()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    if-eqz p1, :cond_0

    .line 655
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isUpdateAvailable()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public updateInfoForDownloadedDictionary(Lde/telekom/epub/business/beans/BeanDictionaryInfo;Z)V
    .locals 2

    .line 669
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->dictionaryConfig:Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;

    iget-object v0, v0, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryConfig;->dictionaryInfoCache:Ljava/util/Map;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 670
    invoke-static {p1, p2}, Lde/telekom/epub/business/DataFacade;->updateInfoForDownloadedDictionary(Lde/telekom/epub/business/beans/BeanDictionaryInfo;Z)V

    return-void
.end method
