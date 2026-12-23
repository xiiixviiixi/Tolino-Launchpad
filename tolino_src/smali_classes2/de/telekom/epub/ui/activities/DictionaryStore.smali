.class final Lde/telekom/epub/ui/activities/DictionaryStore;
.super Ljava/lang/Object;
.source "DictionaryStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/DictionaryStore$Info;,
        Lde/telekom/epub/ui/activities/DictionaryStore$Entry;
    }
.end annotation


# static fields
.field private static final CACHE:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lde/telekom/epub/ui/activities/StarDict;",
            ">;"
        }
    .end annotation
.end field

.field private static final LOCK:Ljava/lang/Object;

.field private static final PREFS:Ljava/lang/String; = "native_reader_dicts"

.field private static final TAG:Ljava/lang/String; = "TOLINO_NATIVE"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 24
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/activities/DictionaryStore;->LOCK:Ljava/lang/Object;

    .line 25
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/activities/DictionaryStore;->CACHE:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addUnique(Ljava/util/List;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 224
    if-eqz p1, :cond_13

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_13

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_13

    .line 225
    :cond_f
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 226
    return-void

    .line 224
    :cond_13
    :goto_13
    return-void
.end method

.method private static candidates(Ljava/lang/String;)Ljava/util/List;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 206
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 207
    invoke-static {v0, p0}, Lde/telekom/epub/ui/activities/DictionaryStore;->addUnique(Ljava/util/List;Ljava/lang/String;)V

    .line 208
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 209
    invoke-static {v0, p0}, Lde/telekom/epub/ui/activities/DictionaryStore;->addUnique(Ljava/util/List;Ljava/lang/String;)V

    .line 210
    const-string v1, "\'s"

    const-string v2, "\u2019s"

    const-string v3, "s"

    const-string v4, "es"

    const-string v5, "ies"

    const-string v6, "ed"

    const-string v7, "d"

    const-string v8, "ing"

    const-string v9, "ly"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v1

    .line 211
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_29
    const/16 v4, 0x9

    if-ge v3, v4, :cond_98

    .line 212
    aget-object v4, v1, v3

    .line 213
    invoke-virtual {p0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_95

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v5, v6

    const/4 v6, 0x2

    if-lt v5, v6, :cond_95

    .line 214
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v5, v6

    invoke-virtual {p0, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 215
    invoke-static {v0, v5}, Lde/telekom/epub/ui/activities/DictionaryStore;->addUnique(Ljava/util/List;Ljava/lang/String;)V

    .line 216
    const-string v6, "ies"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6f

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "y"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lde/telekom/epub/ui/activities/DictionaryStore;->addUnique(Ljava/util/List;Ljava/lang/String;)V

    .line 217
    :cond_6f
    const-string v6, "ing"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_7f

    const-string v6, "ed"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_95

    :cond_7f
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "e"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lde/telekom/epub/ui/activities/DictionaryStore;->addUnique(Ljava/util/List;Ljava/lang/String;)V

    .line 211
    :cond_95
    add-int/lit8 v3, v3, 0x1

    goto :goto_29

    .line 220
    :cond_98
    return-object v0
.end method

.method static closeAll()V
    .registers 3

    .line 164
    sget-object v0, Lde/telekom/epub/ui/activities/DictionaryStore;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 165
    :try_start_3
    sget-object v1, Lde/telekom/epub/ui/activities/DictionaryStore;->CACHE:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/activities/StarDict;
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_26

    .line 166
    :try_start_19
    invoke-virtual {v2}, Lde/telekom/epub/ui/activities/StarDict;->close()V
    :try_end_1c
    .catchall {:try_start_19 .. :try_end_1c} :catchall_1d

    goto :goto_1e

    :catchall_1d
    move-exception v2

    .line 167
    :goto_1e
    goto :goto_d

    .line 168
    :cond_1f
    :try_start_1f
    sget-object v1, Lde/telekom/epub/ui/activities/DictionaryStore;->CACHE:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 169
    monitor-exit v0

    .line 170
    return-void

    .line 169
    :catchall_26
    move-exception v1

    monitor-exit v0
    :try_end_28
    .catchall {:try_start_1f .. :try_end_28} :catchall_26

    goto :goto_2a

    :goto_29
    throw v1

    :goto_2a
    goto :goto_29
.end method

.method static dictDir()Ljava/io/File;
    .registers 3

    .line 52
    new-instance v0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "Dictionaries"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static get(Landroid/content/Context;Ljava/lang/String;)Lde/telekom/epub/ui/activities/StarDict;
    .registers 7

    .line 177
    sget-object p0, Lde/telekom/epub/ui/activities/DictionaryStore;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 178
    :try_start_3
    sget-object v0, Lde/telekom/epub/ui/activities/DictionaryStore;->CACHE:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/activities/StarDict;

    .line 179
    if-eqz v1, :cond_f

    monitor-exit p0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_50

    return-object v1

    .line 181
    :cond_f
    :try_start_f
    new-instance v1, Ljava/io/File;

    invoke-static {}, Lde/telekom/epub/ui/activities/DictionaryStore;->dictDir()Ljava/io/File;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".ifo"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lde/telekom/epub/ui/activities/StarDict;->open(Ljava/io/File;)Lde/telekom/epub/ui/activities/StarDict;

    move-result-object v1

    .line 182
    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_32
    .catchall {:try_start_f .. :try_end_32} :catchall_34

    .line 183
    :try_start_32
    monitor-exit p0

    return-object v1

    .line 184
    :catchall_34
    move-exception v0

    .line 185
    const-string v1, "TOLINO_NATIVE"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cannot open dictionary "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 186
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    .line 188
    :catchall_50
    move-exception p1

    monitor-exit p0
    :try_end_52
    .catchall {:try_start_32 .. :try_end_52} :catchall_50

    throw p1
.end method

.method private static isWordChar(C)Z
    .registers 2

    .line 202
    invoke-static {p0}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v0

    if-nez v0, :cond_15

    const/16 v0, 0x27

    if-eq p0, v0, :cond_15

    const/16 v0, 0x2019

    if-eq p0, v0, :cond_15

    const/16 v0, 0x2d

    if-ne p0, v0, :cond_13

    goto :goto_15

    :cond_13
    const/4 p0, 0x0

    goto :goto_16

    :cond_15
    :goto_15
    const/4 p0, 0x1

    :goto_16
    return p0
.end method

.method static list(Landroid/content/Context;)Ljava/util/List;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/activities/DictionaryStore$Info;",
            ">;"
        }
    .end annotation

    .line 56
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "native_reader_dicts"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 57
    const-string v0, "order"

    const-string v2, ""

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/activities/DictionaryStore;->splitLines(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 58
    new-instance v3, Ljava/util/HashSet;

    const-string v4, "disabled"

    invoke-interface {p0, v4, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/telekom/epub/ui/activities/DictionaryStore;->splitLines(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v3, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 59
    new-instance p0, Ljava/util/LinkedHashMap;

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 60
    invoke-static {}, Lde/telekom/epub/ui/activities/DictionaryStore;->dictDir()Ljava/io/File;

    move-result-object v2

    .line 61
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    .line 62
    if-eqz v4, :cond_e4

    .line 63
    new-instance v5, Lde/telekom/epub/ui/activities/DictionaryStore$1;

    invoke-direct {v5}, Lde/telekom/epub/ui/activities/DictionaryStore$1;-><init>()V

    invoke-static {v4, v5}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 69
    const/4 v5, 0x0

    :goto_3e
    array-length v6, v4

    if-ge v5, v6, :cond_e4

    .line 70
    aget-object v6, v4, v5

    .line 71
    if-eqz v6, :cond_e0

    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v7

    if-nez v7, :cond_4d

    goto/16 :goto_e0

    .line 72
    :cond_4d
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    .line 73
    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    const-string v9, ".ifo"

    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_61

    goto/16 :goto_e0

    .line 74
    :cond_61
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    add-int/lit8 v8, v8, -0x4

    invoke-virtual {v7, v1, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 75
    new-instance v8, Ljava/io/File;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ".idx"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v2, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 76
    new-instance v9, Ljava/io/File;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ".dict"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v2, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 77
    new-instance v10, Ljava/io/File;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, ".dict.dz"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v2, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 78
    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v11

    if-eqz v11, :cond_e0

    invoke-virtual {v8}, Ljava/io/File;->canRead()Z

    move-result v8

    if-nez v8, :cond_c0

    goto :goto_e0

    .line 79
    :cond_c0
    invoke-virtual {v9}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_cc

    invoke-virtual {v9}, Ljava/io/File;->canRead()Z

    move-result v8

    if-nez v8, :cond_d9

    :cond_cc
    invoke-virtual {v10}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_e0

    invoke-virtual {v10}, Ljava/io/File;->canRead()Z

    move-result v8

    if-nez v8, :cond_d9

    goto :goto_e0

    .line 80
    :cond_d9
    invoke-static {v6, v7}, Lde/telekom/epub/ui/activities/StarDict;->readBookName(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {p0, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    :cond_e0
    :goto_e0
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_3e

    .line 83
    :cond_e4
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 84
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 85
    nop

    :goto_ef
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-ge v1, v5, :cond_121

    .line 86
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 87
    invoke-interface {p0, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_11e

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_11e

    .line 88
    new-instance v6, Lde/telekom/epub/ui/activities/DictionaryStore$Info;

    invoke-interface {p0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-interface {v3, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    xor-int/lit8 v8, v8, 0x1

    invoke-direct {v6, v5, v7, v8}, Lde/telekom/epub/ui/activities/DictionaryStore$Info;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 89
    invoke-interface {v4, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 85
    :cond_11e
    add-int/lit8 v1, v1, 0x1

    goto :goto_ef

    .line 92
    :cond_121
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_129
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_156

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 93
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 94
    invoke-interface {v4, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_155

    new-instance v5, Lde/telekom/epub/ui/activities/DictionaryStore$Info;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {v3, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    xor-int/lit8 v6, v6, 0x1

    invoke-direct {v5, v1, v0, v6}, Lde/telekom/epub/ui/activities/DictionaryStore$Info;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 95
    :cond_155
    goto :goto_129

    .line 96
    :cond_156
    return-object v2
.end method

.method static lookup(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/activities/DictionaryStore$Entry;",
            ">;"
        }
    .end annotation

    .line 135
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 136
    invoke-static {p1}, Lde/telekom/epub/ui/activities/DictionaryStore;->normalizeWord(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 137
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_10

    return-object v0

    .line 138
    :cond_10
    invoke-static {p1}, Lde/telekom/epub/ui/activities/DictionaryStore;->candidates(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 139
    invoke-static {p0}, Lde/telekom/epub/ui/activities/DictionaryStore;->list(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 140
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_1a
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_8c

    .line 141
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/ui/activities/DictionaryStore$Info;

    .line 142
    iget-boolean v5, v4, Lde/telekom/epub/ui/activities/DictionaryStore$Info;->enabled:Z

    if-nez v5, :cond_2b

    goto :goto_89

    .line 143
    :cond_2b
    iget-object v5, v4, Lde/telekom/epub/ui/activities/DictionaryStore$Info;->base:Ljava/lang/String;

    invoke-static {p0, v5}, Lde/telekom/epub/ui/activities/DictionaryStore;->get(Landroid/content/Context;Ljava/lang/String;)Lde/telekom/epub/ui/activities/StarDict;

    move-result-object v5

    .line 144
    if-nez v5, :cond_34

    goto :goto_89

    .line 145
    :cond_34
    const/4 v6, 0x0

    :goto_35
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_89

    .line 146
    nop

    .line 148
    :try_start_3c
    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v5, v7}, Lde/telekom/epub/ui/activities/StarDict;->lookup(Ljava/lang/String;)Ljava/util/List;

    move-result-object v7
    :try_end_46
    .catchall {:try_start_3c .. :try_end_46} :catchall_47

    .line 151
    goto :goto_63

    .line 149
    :catchall_47
    move-exception v7

    .line 150
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "lookup failed in "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v4, Lde/telekom/epub/ui/activities/DictionaryStore$Info;->base:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "TOLINO_NATIVE"

    invoke-static {v9, v8, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v7, 0x0

    .line 152
    :goto_63
    if-eqz v7, :cond_86

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_86

    .line 153
    const/4 v5, 0x0

    :goto_6c
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_85

    .line 154
    new-instance v6, Lde/telekom/epub/ui/activities/DictionaryStore$Entry;

    iget-object v8, v4, Lde/telekom/epub/ui/activities/DictionaryStore$Info;->bookName:Ljava/lang/String;

    invoke-interface {v7, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-direct {v6, v8, v9}, Lde/telekom/epub/ui/activities/DictionaryStore$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 153
    add-int/lit8 v5, v5, 0x1

    goto :goto_6c

    .line 156
    :cond_85
    goto :goto_89

    .line 145
    :cond_86
    add-int/lit8 v6, v6, 0x1

    goto :goto_35

    .line 140
    :cond_89
    :goto_89
    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    .line 160
    :cond_8c
    return-object v0
.end method

.method static move(Landroid/content/Context;Ljava/lang/String;I)V
    .registers 7

    .line 100
    invoke-static {p0}, Lde/telekom/epub/ui/activities/DictionaryStore;->list(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 101
    nop

    .line 102
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_7
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_20

    .line 103
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/activities/DictionaryStore$Info;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/DictionaryStore$Info;->base:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1d

    .line 104
    nop

    .line 105
    goto :goto_21

    .line 102
    :cond_1d
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_20
    const/4 v2, -0x1

    .line 108
    :goto_21
    add-int/2addr p2, v2

    .line 109
    if-ltz v2, :cond_76

    if-ltz p2, :cond_76

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    if-lt p2, p1, :cond_2d

    goto :goto_76

    .line 110
    :cond_2d
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/activities/DictionaryStore$Info;

    .line 111
    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/activities/DictionaryStore$Info;

    invoke-interface {v0, v2, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 112
    invoke-interface {v0, p2, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 113
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 114
    nop

    :goto_45
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p2

    if-ge v1, p2, :cond_60

    .line 115
    if-lez v1, :cond_52

    const/16 p2, 0xa

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 116
    :cond_52
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/ui/activities/DictionaryStore$Info;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/DictionaryStore$Info;->base:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    add-int/lit8 v1, v1, 0x1

    goto :goto_45

    .line 118
    :cond_60
    invoke-static {p0}, Lde/telekom/epub/ui/activities/DictionaryStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p2, "order"

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 119
    return-void

    .line 109
    :cond_76
    :goto_76
    return-void
.end method

.method private static normalizeWord(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 192
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 193
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 194
    nop

    .line 195
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    .line 196
    :goto_f
    if-ge v1, v0, :cond_1e

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lde/telekom/epub/ui/activities/DictionaryStore;->isWordChar(C)Z

    move-result v2

    if-nez v2, :cond_1e

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 197
    :cond_1e
    :goto_1e
    if-le v0, v1, :cond_2f

    add-int/lit8 v2, v0, -0x1

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lde/telekom/epub/ui/activities/DictionaryStore;->isWordChar(C)Z

    move-result v2

    if-nez v2, :cond_2f

    add-int/lit8 v0, v0, -0x1

    goto :goto_1e

    .line 198
    :cond_2f
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 173
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "native_reader_dicts"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static setEnabled(Landroid/content/Context;Ljava/lang/String;Z)V
    .registers 6

    .line 122
    invoke-static {p0}, Lde/telekom/epub/ui/activities/DictionaryStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 123
    new-instance v0, Ljava/util/HashSet;

    const-string v1, ""

    const-string v2, "disabled"

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/ui/activities/DictionaryStore;->splitLines(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 124
    if-eqz p2, :cond_1b

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_1e

    .line 125
    :cond_1b
    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 126
    :goto_1e
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 127
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_27
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_42

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 128
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_3e

    const/16 v1, 0xa

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 129
    :cond_3e
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 130
    goto :goto_27

    .line 131
    :cond_42
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 132
    return-void
.end method

.method private static splitLines(Ljava/lang/String;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 229
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 230
    if-eqz p0, :cond_31

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    goto :goto_31

    .line 231
    :cond_e
    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 232
    const/4 v1, 0x0

    :goto_15
    array-length v2, p0

    if-ge v1, v2, :cond_30

    .line 233
    aget-object v2, p0, v1

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 234
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2d

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2d

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 232
    :cond_2d
    add-int/lit8 v1, v1, 0x1

    goto :goto_15

    .line 236
    :cond_30
    return-object v0

    .line 230
    :cond_31
    :goto_31
    return-object v0
.end method
