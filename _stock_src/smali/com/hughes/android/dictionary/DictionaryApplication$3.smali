.class Lcom/hughes/android/dictionary/DictionaryApplication$3;
.super Ljava/lang/Object;
.source "DictionaryApplication.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hughes/android/dictionary/DictionaryApplication;->backgroundUpdateDictionaries(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hughes/android/dictionary/DictionaryApplication;

.field final synthetic val$onUpdateFinished:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/DictionaryApplication;Ljava/lang/Runnable;)V
    .locals 0

    .line 147
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryApplication$3;->this$0:Lcom/hughes/android/dictionary/DictionaryApplication;

    iput-object p2, p0, Lcom/hughes/android/dictionary/DictionaryApplication$3;->val$onUpdateFinished:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 151
    new-instance v0, Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;

    invoke-direct {v0}, Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;-><init>()V

    .line 152
    monitor-enter p0

    .line 153
    :try_start_0
    iget-object v1, v0, Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;->dictionaryFilesOrdered:Ljava/util/List;

    iget-object v2, p0, Lcom/hughes/android/dictionary/DictionaryApplication$3;->this$0:Lcom/hughes/android/dictionary/DictionaryApplication;

    iget-object v2, v2, Lcom/hughes/android/dictionary/DictionaryApplication;->dictionaryConfig:Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;

    iget-object v2, v2, Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;->dictionaryFilesOrdered:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 154
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 155
    new-instance v1, Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;

    invoke-direct {v1}, Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;-><init>()V

    .line 156
    iget-object v0, v0, Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;->dictionaryFilesOrdered:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 157
    iget-object v3, p0, Lcom/hughes/android/dictionary/DictionaryApplication$3;->this$0:Lcom/hughes/android/dictionary/DictionaryApplication;

    invoke-virtual {v3, v2}, Lcom/hughes/android/dictionary/DictionaryApplication;->getPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    .line 158
    invoke-static {v3}, Lcom/hughes/android/dictionary/engine/Dictionary;->getDictionaryInfo(Ljava/io/File;)Lcom/hughes/android/dictionary/DictionaryInfo;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 160
    iget-object v4, v1, Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;->dictionaryFilesOrdered:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 161
    iget-object v4, v1, Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;->dictionaryInfoCache:Ljava/util/Map;

    invoke-interface {v4, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 167
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 168
    iget-object v2, p0, Lcom/hughes/android/dictionary/DictionaryApplication$3;->this$0:Lcom/hughes/android/dictionary/DictionaryApplication;

    invoke-virtual {v2}, Lcom/hughes/android/dictionary/DictionaryApplication;->getDictDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 170
    array-length v3, v2

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_7

    aget-object v5, v2, v4

    .line 171
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, ".zip"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 172
    sget-object v6, Lcom/hughes/android/dictionary/DictionaryApplication;->DOWNLOADABLE_NAME_TO_INFO:Ljava/util/Map;

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, ".zip"

    const-string v9, ""

    invoke-virtual {v7, v8, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 173
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 176
    :cond_2
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, ".quickdic"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_3

    goto :goto_2

    .line 179
    :cond_3
    iget-object v6, v1, Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;->dictionaryInfoCache:Ljava/util/Map;

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    goto :goto_2

    .line 183
    :cond_4
    invoke-static {v5}, Lcom/hughes/android/dictionary/engine/Dictionary;->getDictionaryInfo(Ljava/io/File;)Lcom/hughes/android/dictionary/DictionaryInfo;

    move-result-object v6

    if-nez v6, :cond_5

    const-string v6, "QuickDicApp"

    .line 185
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Unable to parse dictionary: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 189
    :cond_5
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 190
    iget-object v7, v1, Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;->dictionaryInfoCache:Ljava/util/Map;

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v7, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_6
    const-string v2, "QuickDicApp"

    .line 193
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dictDir is not a diretory: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/hughes/android/dictionary/DictionaryApplication$3;->this$0:Lcom/hughes/android/dictionary/DictionaryApplication;

    invoke-virtual {v4}, Lcom/hughes/android/dictionary/DictionaryApplication;->getDictDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    :cond_7
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_8

    .line 196
    iget-object v2, p0, Lcom/hughes/android/dictionary/DictionaryApplication$3;->this$0:Lcom/hughes/android/dictionary/DictionaryApplication;

    iget-object v2, v2, Lcom/hughes/android/dictionary/DictionaryApplication;->uncompressedFilenameComparator:Ljava/util/Comparator;

    invoke-static {v0, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 197
    iget-object v2, v1, Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;->dictionaryFilesOrdered:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 200
    :cond_8
    invoke-static {}, Lcom/hughes/android/util/PersistentObjectCache;->getInstance()Lcom/hughes/android/util/PersistentObjectCache;

    move-result-object v0

    const-string v2, "dictionaryConfigs2"

    invoke-virtual {v0, v2, v1}, Lcom/hughes/android/util/PersistentObjectCache;->write(Ljava/lang/String;Ljava/lang/Object;)V

    .line 201
    monitor-enter p0

    .line 202
    :try_start_1
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryApplication$3;->this$0:Lcom/hughes/android/dictionary/DictionaryApplication;

    iput-object v1, v0, Lcom/hughes/android/dictionary/DictionaryApplication;->dictionaryConfig:Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;

    .line 203
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 206
    :try_start_2
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryApplication$3;->val$onUpdateFinished:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    const-string v1, "QuickDicApp"

    const-string v2, "Exception running callback."

    .line 208
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_3
    return-void

    :catchall_0
    move-exception v0

    .line 203
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0

    :catchall_1
    move-exception v0

    .line 154
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_5

    :goto_4
    throw v0

    :goto_5
    goto :goto_4
.end method
