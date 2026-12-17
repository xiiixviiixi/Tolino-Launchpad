.class public Lde/telekom/epub/business/commands/local/CommandFindLocalFiles;
.super Ljava/lang/Object;
.source "CommandFindLocalFiles.java"

# interfaces
.implements Lde/telekom/epub/business/commands/Command;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/commands/local/CommandFindLocalFiles$FilenameFilterToImport;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lde/telekom/epub/business/commands/Command<",
        "Ljava/util/List<",
        "Ljava/lang/String;",
        ">;>;"
    }
.end annotation


# static fields
.field public static final searchFoldersWithSubdirectories:[Ljava/lang/String;

.field public static final searchFoldersWithoutSubdirectories:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/String;

    .line 122
    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_USER_CONTENT_DOWNLOADS:Ljava/io/File;

    .line 123
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_USER_CONTENT_BOOKS:Ljava/io/File;

    .line 124
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    .line 125
    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardExtRoot()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles;->getFilePathWithoutTrailingSlash(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x2

    aput-object v1, v0, v4

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 126
    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardRoot()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "Digital Editions"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x3

    aput-object v1, v0, v4

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_DOCUMENTS:Ljava/io/File;

    .line 127
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x4

    aput-object v1, v0, v4

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_EPUBDIR:Ljava/io/File;

    .line 128
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x5

    aput-object v1, v0, v4

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_PDFDIR:Ljava/io/File;

    .line 129
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x6

    aput-object v1, v0, v4

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_EXTRACTS:Ljava/io/File;

    .line 130
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x7

    aput-object v1, v0, v4

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_TXTDIR:Ljava/io/File;

    .line 131
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0x8

    aput-object v1, v0, v4

    sput-object v0, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles;->searchFoldersWithSubdirectories:[Ljava/lang/String;

    new-array v0, v3, [Ljava/lang/String;

    .line 144
    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardRoot()Ljava/lang/String;

    move-result-object v1

    .line 143
    invoke-static {v1}, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles;->getFilePathWithoutTrailingSlash(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v2

    sput-object v0, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles;->searchFoldersWithoutSubdirectories:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 159
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private getDeliverablesWithRemovedContentPath()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 229
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->selectDeliverablesWithRemovedContentPath()Landroid/database/Cursor;

    move-result-object v0

    .line 230
    invoke-static {v0}, Lde/telekom/epub/business/service/HelperCursorToBean;->edataDeliverablesFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object v1

    .line 231
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    return-object v1
.end method

.method private getDocumentDeliverablesWithContentPath()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 243
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->selectDocumentDeliverablesWithContentPath()Landroid/database/Cursor;

    move-result-object v0

    .line 244
    invoke-static {v0}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverablesFrom(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object v1

    .line 245
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    return-object v1
.end method

.method private getFileList(Ljava/lang/String;Ljava/util/List;Ljava/io/FilenameFilter;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/io/FilenameFilter;",
            ")V"
        }
    .end annotation

    .line 251
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 252
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 253
    invoke-virtual {v0, p3}, Ljava/io/File;->list(Ljava/io/FilenameFilter;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    new-array v0, v1, [Ljava/lang/String;

    .line 257
    :cond_0
    array-length v2, v0

    :goto_0
    if-ge v1, v2, :cond_2

    aget-object v3, v0, v1

    .line 258
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 259
    invoke-direct {p0, v3, p2, p3}, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles;->getFileList(Ljava/lang/String;Ljava/util/List;Ljava/io/FilenameFilter;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 262
    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p3

    if-eqz p3, :cond_2

    .line 263
    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    return-void
.end method

.method private static getFilePathWithoutTrailingSlash(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 149
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 150
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private prepareFileList()Ljava/util/Set;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 273
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 275
    sget-object v1, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles;->searchFoldersWithSubdirectories:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_0

    aget-object v5, v1, v4

    .line 276
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 277
    new-instance v7, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles$FilenameFilterToImport;

    const/4 v8, 0x1

    invoke-direct {v7, p0, v8}, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles$FilenameFilterToImport;-><init>(Lde/telekom/epub/business/commands/local/CommandFindLocalFiles;Z)V

    invoke-direct {p0, v5, v6, v7}, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles;->getFileList(Ljava/lang/String;Ljava/util/List;Ljava/io/FilenameFilter;)V

    .line 278
    invoke-interface {v0, v6}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 280
    :cond_0
    sget-object v1, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles;->searchFoldersWithoutSubdirectories:[Ljava/lang/String;

    array-length v2, v1

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    .line 281
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 282
    new-instance v7, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles$FilenameFilterToImport;

    invoke-direct {v7, p0, v3}, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles$FilenameFilterToImport;-><init>(Lde/telekom/epub/business/commands/local/CommandFindLocalFiles;Z)V

    invoke-direct {p0, v5, v6, v7}, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles;->getFileList(Ljava/lang/String;Ljava/util/List;Ljava/io/FilenameFilter;)V

    .line 283
    invoke-interface {v0, v6}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 286
    :cond_1
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object v1
.end method

.method private restoreDeliverableContentPath(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 6

    .line 296
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 297
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    .line 299
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    const/4 v4, 0x0

    .line 300
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "hidden"

    invoke-virtual {v3, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 301
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v4

    const-string v5, "contentPath"

    invoke-virtual {v3, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 302
    invoke-virtual {v0, v3, v1, v2}, Lde/telekom/epub/persistence/db/DbHelper;->updateDeliverable(Landroid/content/ContentValues;J)I

    .line 305
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    const/4 v4, -0x1

    .line 306
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "contentRemovalDate"

    invoke-virtual {v3, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 307
    invoke-virtual {v0, v3, v1, v2}, Lde/telekom/epub/persistence/db/DbHelper;->updateOfflineEdata(Landroid/content/ContentValues;J)I

    .line 309
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getRemovedContentId()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-lez p1, :cond_0

    .line 311
    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/persistence/db/DbHelper;->deleteContentPathToRemovedSdCardByPrimaryKey(J)I

    :cond_0
    return-void
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public bridge synthetic executeCommand()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    .line 38
    invoke-virtual {p0}, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles;->executeCommand()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public executeCommand()Ljava/util/List;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    .line 177
    invoke-direct {p0}, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles;->prepareFileList()Ljava/util/Set;

    move-result-object v0

    .line 179
    invoke-direct {p0}, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles;->getDeliverablesWithRemovedContentPath()Ljava/util/List;

    move-result-object v1

    .line 180
    invoke-direct {p0}, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles;->getDocumentDeliverablesWithContentPath()Ljava/util/List;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 183
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/persistence/db/DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 184
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 186
    :try_start_0
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v3, 0x0

    :goto_0
    move-object v4, v3

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 187
    invoke-virtual {v5}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v7

    .line 188
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 189
    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1

    .line 191
    invoke-virtual {v5}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentRemovalDate()J

    move-result-wide v7

    const-wide/16 v10, 0x0

    cmp-long v4, v7, v10

    if-gtz v4, :cond_2

    invoke-virtual {v5}, Lde/telekom/epub/business/beans/BeanDeliverable;->getRemovedContentId()J

    move-result-wide v7

    cmp-long v4, v7, v10

    if-lez v4, :cond_3

    .line 192
    :cond_2
    invoke-direct {p0, v5}, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles;->restoreDeliverableContentPath(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    :cond_3
    move-object v4, v9

    :cond_4
    if-eqz v4, :cond_0

    .line 198
    invoke-interface {v0, v4}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 199
    invoke-virtual {v5}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v5, v6}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->addToFolderNameCollection(Ljava/lang/String;Lde/telekom/epub/business/beans/BeanDeliverable;Z)V

    goto :goto_0

    .line 203
    :cond_5
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 205
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 208
    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    .line 209
    sget-object v2, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR_EXT:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    .line 210
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 211
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v6

    :goto_1
    if-ltz v0, :cond_8

    .line 213
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_6

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 214
    :cond_6
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_7
    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    .line 217
    :cond_8
    new-instance v0, Lde/telekom/epub/business/types/ComparatorFileName;

    invoke-direct {v0}, Lde/telekom/epub/business/types/ComparatorFileName;-><init>()V

    invoke-static {v3, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v3

    :catchall_0
    move-exception v0

    .line 205
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 206
    goto :goto_3

    :goto_2
    throw v0

    :goto_3
    goto :goto_2
.end method
