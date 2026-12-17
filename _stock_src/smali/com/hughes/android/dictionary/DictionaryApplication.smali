.class public Lcom/hughes/android/dictionary/DictionaryApplication;
.super Landroid/app/Application;
.source "DictionaryApplication.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryHistory;,
        Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;
    }
.end annotation


# static fields
.field static DOWNLOADABLE_NAME_TO_INFO:Ljava/util/Map; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/hughes/android/dictionary/DictionaryInfo;",
            ">;"
        }
    .end annotation
.end field

.field static final LOG:Ljava/lang/String; = "QuickDicApp"


# instance fields
.field final collator:Lcom/ibm/icu/text/Collator;

.field defaultLangISO2:Ljava/lang/String;

.field defaultLangName:Ljava/lang/String;

.field private dictDir:Ljava/io/File;

.field dictionaryConfig:Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;

.field dictionaryHistory:Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryHistory;

.field final dictionaryInfoComparator:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/hughes/android/dictionary/DictionaryInfo;",
            ">;"
        }
    .end annotation
.end field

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
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 43
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    const/4 v0, 0x0

    .line 88
    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->dictionaryConfig:Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;

    .line 90
    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->dictionaryHistory:Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryHistory;

    .line 94
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    .line 95
    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->defaultLangISO2:Ljava/lang/String;

    .line 97
    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->defaultLangName:Ljava/lang/String;

    .line 99
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->fileToNameCache:Ljava/util/Map;

    .line 101
    invoke-static {}, Lcom/ibm/icu/text/Collator;->getInstance()Lcom/ibm/icu/text/Collator;

    move-result-object v0

    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->collator:Lcom/ibm/icu/text/Collator;

    .line 103
    new-instance v0, Lcom/hughes/android/dictionary/DictionaryApplication$1;

    invoke-direct {v0, p0}, Lcom/hughes/android/dictionary/DictionaryApplication$1;-><init>(Lcom/hughes/android/dictionary/DictionaryApplication;)V

    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->uncompressedFilenameComparator:Ljava/util/Comparator;

    .line 127
    new-instance v0, Lcom/hughes/android/dictionary/DictionaryApplication$2;

    invoke-direct {v0, p0}, Lcom/hughes/android/dictionary/DictionaryApplication$2;-><init>(Lcom/hughes/android/dictionary/DictionaryApplication;)V

    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->dictionaryInfoComparator:Ljava/util/Comparator;

    return-void
.end method

.method static declared-synchronized staticInit(Landroid/content/Context;)V
    .locals 4

    const-class v0, Lcom/hughes/android/dictionary/DictionaryApplication;

    monitor-enter v0

    .line 67
    :try_start_0
    sget-object v1, Lcom/hughes/android/dictionary/DictionaryApplication;->DOWNLOADABLE_NAME_TO_INFO:Ljava/util/Map;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 68
    monitor-exit v0

    return-void

    .line 70
    :cond_0
    :try_start_1
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v1, Lcom/hughes/android/dictionary/DictionaryApplication;->DOWNLOADABLE_NAME_TO_INFO:Ljava/util/Map;

    .line 71
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v3, Lcom/hughes/android/dictionary/R$raw;->dictionary_info:I

    invoke-virtual {p0, v3}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object p0

    invoke-direct {v2, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 75
    :cond_1
    :goto_0
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    const-string v2, "#"

    .line 76
    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_2

    goto :goto_0

    .line 79
    :cond_2
    new-instance v2, Lcom/hughes/android/dictionary/DictionaryInfo;

    invoke-direct {v2, p0}, Lcom/hughes/android/dictionary/DictionaryInfo;-><init>(Ljava/lang/String;)V

    .line 80
    sget-object p0, Lcom/hughes/android/dictionary/DictionaryApplication;->DOWNLOADABLE_NAME_TO_INFO:Ljava/util/Map;

    iget-object v3, v2, Lcom/hughes/android/dictionary/DictionaryInfo;->uncompressedFilename:Ljava/lang/String;

    invoke-interface {p0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 82
    :cond_3
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catch_0
    move-exception p0

    :try_start_3
    const-string v1, "QuickDicApp"

    const-string v2, "Failed to load downloadable dictionary lists."

    .line 84
    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 86
    :goto_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    goto :goto_3

    :goto_2
    throw p0

    :goto_3
    goto :goto_2
.end method


# virtual methods
.method public backgroundUpdateDictionaries(Ljava/lang/Runnable;)V
    .locals 2

    .line 147
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/hughes/android/dictionary/DictionaryApplication$3;

    invoke-direct {v1, p0, p1}, Lcom/hughes/android/dictionary/DictionaryApplication$3;-><init>(Lcom/hughes/android/dictionary/DictionaryApplication;Ljava/lang/Runnable;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 211
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public declared-synchronized deleteDictionary(Lcom/hughes/android/dictionary/DictionaryInfo;)V
    .locals 2

    monitor-enter p0

    .line 216
    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->dictionaryConfig:Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;

    iget-object v0, v0, Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;->dictionaryFilesOrdered:Ljava/util/List;

    iget-object v1, p1, Lcom/hughes/android/dictionary/DictionaryInfo;->uncompressedFilename:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 219
    :cond_0
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->dictionaryConfig:Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;

    iget-object v0, v0, Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;->dictionaryInfoCache:Ljava/util/Map;

    iget-object v1, p1, Lcom/hughes/android/dictionary/DictionaryInfo;->uncompressedFilename:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 220
    iget-object p1, p1, Lcom/hughes/android/dictionary/DictionaryInfo;->uncompressedFilename:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/DictionaryApplication;->getPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 221
    invoke-static {}, Lcom/hughes/android/util/PersistentObjectCache;->getInstance()Lcom/hughes/android/util/PersistentObjectCache;

    move-result-object p1

    const-string v0, "dictionaryConfigs2"

    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->dictionaryConfig:Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;

    invoke-virtual {p1, v0, v1}, Lcom/hughes/android/util/PersistentObjectCache;->write(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 222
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

.method public declared-synchronized getAllDictionaries()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/hughes/android/dictionary/DictionaryInfo;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 226
    :try_start_0
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryApplication;->getUsableDicts()Ljava/util/List;

    move-result-object v0

    .line 229
    new-instance v1, Ljava/util/LinkedHashMap;

    sget-object v2, Lcom/hughes/android/dictionary/DictionaryApplication;->DOWNLOADABLE_NAME_TO_INFO:Ljava/util/Map;

    invoke-direct {v1, v2}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    .line 231
    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    iget-object v3, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->dictionaryConfig:Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;

    iget-object v3, v3, Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;->dictionaryFilesOrdered:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 232
    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 233
    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->dictionaryInfoComparator:Ljava/util/Comparator;

    invoke-static {v2, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 234
    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 236
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getDictDir()Ljava/io/File;
    .locals 2

    monitor-enter p0

    .line 244
    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v1, "/sdcard/quickDic/"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->dictDir:Ljava/io/File;

    .line 245
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 247
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->dictDir:Ljava/io/File;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getDictionaryName(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    monitor-enter p0

    .line 252
    :try_start_0
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 253
    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->defaultLangISO2:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 254
    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->defaultLangISO2:Ljava/lang/String;

    .line 255
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->fileToNameCache:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const/4 v0, 0x0

    .line 256
    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->defaultLangName:Ljava/lang/String;

    .line 258
    :cond_0
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->defaultLangName:Ljava/lang/String;

    if-nez v0, :cond_1

    .line 259
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->defaultLangISO2:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/hughes/android/dictionary/DictionaryApplication;->getLanguageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->defaultLangName:Ljava/lang/String;

    .line 262
    :cond_1
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->fileToNameCache:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_2

    .line 264
    monitor-exit p0

    return-object v0

    .line 267
    :cond_2
    :try_start_1
    sget-object v0, Lcom/hughes/android/dictionary/DictionaryApplication;->DOWNLOADABLE_NAME_TO_INFO:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hughes/android/dictionary/DictionaryInfo;

    if-eqz v0, :cond_7

    .line 269
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 273
    iget-object v2, v0, Lcom/hughes/android/dictionary/DictionaryInfo;->indexInfos:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-le v2, v4, :cond_3

    iget-object v2, v0, Lcom/hughes/android/dictionary/DictionaryInfo;->indexInfos:Ljava/util/List;

    .line 274
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;

    iget-object v2, v2, Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;->shortName:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    iget-object v5, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->defaultLangISO2:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 275
    iget-object v2, v0, Lcom/hughes/android/dictionary/DictionaryInfo;->indexInfos:Ljava/util/List;

    invoke-static {v2, v3, v4}, Lcom/hughes/util/ListUtil;->swap(Ljava/util/List;II)V

    const/4 v2, 0x1

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    :goto_0
    const/4 v5, 0x0

    .line 278
    :goto_1
    iget-object v6, v0, Lcom/hughes/android/dictionary/DictionaryInfo;->indexInfos:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_5

    if-lez v5, :cond_4

    const-string v6, "-"

    .line 280
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 282
    :cond_4
    iget-object v6, v0, Lcom/hughes/android/dictionary/DictionaryInfo;->indexInfos:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;

    iget-object v6, v6, Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;->shortName:Ljava/lang/String;

    invoke-virtual {p0, v6}, Lcom/hughes/android/dictionary/DictionaryApplication;->getLanguageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_5
    if-eqz v2, :cond_6

    .line 285
    iget-object v0, v0, Lcom/hughes/android/dictionary/DictionaryInfo;->indexInfos:Ljava/util/List;

    invoke-static {v0, v3, v4}, Lcom/hughes/util/ListUtil;->swap(Ljava/util/List;II)V

    .line 287
    :cond_6
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_7
    const-string v0, ".quickdic"

    const-string v1, ""

    .line 289
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 291
    :goto_2
    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->fileToNameCache:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 292
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception p1

    monitor-exit p0

    goto :goto_4

    :goto_3
    throw p1

    :goto_4
    goto :goto_3
.end method

.method public getDownloadable(Ljava/lang/String;)Lcom/hughes/android/dictionary/DictionaryInfo;
    .locals 1

    .line 297
    sget-object v0, Lcom/hughes/android/dictionary/DictionaryApplication;->DOWNLOADABLE_NAME_TO_INFO:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hughes/android/dictionary/DictionaryInfo;

    return-object p1
.end method

.method public getLanguageName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 303
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    if-eqz v0, :cond_0

    .line 304
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iget v0, v0, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;->nameId:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method public getPath(Ljava/lang/String;)Ljava/io/File;
    .locals 2

    .line 311
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryApplication;->getDictDir()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public declared-synchronized getUsableDicts()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/hughes/android/dictionary/DictionaryInfo;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 316
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->dictionaryConfig:Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;

    iget-object v1, v1, Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;->dictionaryFilesOrdered:Ljava/util/List;

    .line 317
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 318
    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->dictionaryConfig:Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;

    iget-object v1, v1, Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;->dictionaryFilesOrdered:Ljava/util/List;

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

    .line 319
    iget-object v3, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->dictionaryConfig:Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;

    iget-object v3, v3, Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;->dictionaryInfoCache:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hughes/android/dictionary/DictionaryInfo;

    if-eqz v2, :cond_0

    .line 321
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 324
    :cond_1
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

.method public declared-synchronized isDictionaryOnDevice(Ljava/lang/String;)Z
    .locals 1

    monitor-enter p0

    .line 329
    :try_start_0
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->dictionaryConfig:Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;

    iget-object v0, v0, Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;->dictionaryInfoCache:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized moveDictionaryToTop(Lcom/hughes/android/dictionary/DictionaryInfo;)V
    .locals 2

    monitor-enter p0

    .line 334
    :try_start_0
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->dictionaryConfig:Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;

    iget-object v0, v0, Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;->dictionaryFilesOrdered:Ljava/util/List;

    iget-object v1, p1, Lcom/hughes/android/dictionary/DictionaryInfo;->uncompressedFilename:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 335
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->dictionaryConfig:Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;

    iget-object v0, v0, Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;->dictionaryFilesOrdered:Ljava/util/List;

    const/4 v1, 0x0

    iget-object p1, p1, Lcom/hughes/android/dictionary/DictionaryInfo;->uncompressedFilename:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 336
    invoke-static {}, Lcom/hughes/android/util/PersistentObjectCache;->getInstance()Lcom/hughes/android/util/PersistentObjectCache;

    move-result-object p1

    const-string v0, "dictionaryConfigs2"

    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->dictionaryConfig:Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;

    invoke-virtual {p1, v0, v1}, Lcom/hughes/android/util/PersistentObjectCache;->write(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 337
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public onCreate()V
    .locals 3

    .line 342
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    const-string v0, "QuickDic"

    const-string v1, "Application: onCreate"

    .line 343
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 344
    invoke-static {v0}, Lcom/hughes/android/dictionary/engine/TransliteratorManager;->init(Lcom/hughes/android/dictionary/engine/TransliteratorManager$Callback;)Z

    .line 345
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hughes/android/dictionary/DictionaryApplication;->staticInit(Landroid/content/Context;)V

    .line 348
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hughes/android/util/PersistentObjectCache;->init(Landroid/content/Context;)Lcom/hughes/android/util/PersistentObjectCache;

    move-result-object v0

    const-class v1, Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;

    const-string v2, "dictionaryConfigs2"

    invoke-virtual {v0, v2, v1}, Lcom/hughes/android/util/PersistentObjectCache;->read(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;

    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->dictionaryConfig:Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;

    if-nez v0, :cond_0

    .line 351
    new-instance v0, Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;

    invoke-direct {v0}, Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;-><init>()V

    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryApplication;->dictionaryConfig:Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;

    :cond_0
    return-void
.end method

.method public updateAvailable(Lcom/hughes/android/dictionary/DictionaryInfo;)Z
    .locals 4

    .line 357
    sget-object v0, Lcom/hughes/android/dictionary/DictionaryApplication;->DOWNLOADABLE_NAME_TO_INFO:Ljava/util/Map;

    iget-object v1, p1, Lcom/hughes/android/dictionary/DictionaryInfo;->uncompressedFilename:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hughes/android/dictionary/DictionaryInfo;

    if-eqz v0, :cond_0

    .line 358
    iget-wide v0, v0, Lcom/hughes/android/dictionary/DictionaryInfo;->creationMillis:J

    iget-wide v2, p1, Lcom/hughes/android/dictionary/DictionaryInfo;->creationMillis:J

    cmp-long p1, v0, v2

    if-lez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
