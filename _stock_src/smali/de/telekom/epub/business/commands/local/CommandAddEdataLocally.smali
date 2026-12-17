.class public Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;
.super Ljava/lang/Object;
.source "CommandAddEdataLocally.java"

# interfaces
.implements Lde/telekom/epub/business/commands/Command;
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lde/telekom/epub/business/commands/Command<",
        "Lde/telekom/epub/business/beans/BeanDeliverable;",
        ">;",
        "Lde/telekom/epub/business/commands/ServiceCommand;"
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final copyFileToApplicationFolder:Z

.field private final dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

.field private deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field private docOpenError:Z

.field private filePath:Ljava/lang/String;

.field private isDebugMode:Z

.field private final useLooper:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 82
    const-class v0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ZLde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    const/4 v0, 0x1

    .line 102
    invoke-direct {p0, p1, v0, p2, p3}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;-><init>(Ljava/lang/String;ZZLde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ZZLde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    const/4 v0, 0x0

    .line 88
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->docOpenError:Z

    .line 89
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    iput-boolean v0, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->isDebugMode:Z

    .line 116
    iput-object p1, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->filePath:Ljava/lang/String;

    .line 117
    iput-boolean p2, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->useLooper:Z

    .line 118
    iput-boolean p3, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->copyFileToApplicationFolder:Z

    .line 119
    iput-object p4, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-void
.end method

.method static synthetic access$002(Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;Z)Z
    .locals 0

    .line 80
    iput-boolean p1, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->docOpenError:Z

    return p1
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 80
    sget-object v0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method public static addToFolderNameCollection(Ljava/lang/String;Lde/telekom/epub/business/beans/BeanDeliverable;Z)V
    .locals 8

    .line 146
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_USER_CONTENT_BOOKS:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 148
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 149
    array-length v0, p0

    add-int/lit8 v0, v0, -0x2

    aget-object p0, p0, v0

    const-string v0, "Books"

    .line 150
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Preinstalled"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 152
    invoke-static {p0}, Lde/telekom/epub/business/DataFacade;->getCollection(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 154
    new-instance v0, Lde/telekom/epub/business/beans/BeanCollections;

    invoke-direct {v0}, Lde/telekom/epub/business/beans/BeanCollections;-><init>()V

    .line 155
    invoke-virtual {v0, p0}, Lde/telekom/epub/business/beans/BeanCollections;->setCollectionName(Ljava/lang/String;)V

    .line 156
    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->createCollection(Lde/telekom/epub/business/beans/BeanCollections;)J

    move-result-wide v2

    const/4 p0, 0x1

    goto :goto_1

    .line 158
    :cond_0
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v2

    if-eqz p2, :cond_1

    .line 160
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p0

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v4

    invoke-virtual {p0, v2, v3, v4, v5}, Lde/telekom/epub/persistence/db/DbHelper;->isDeliverableAlreadyInCollection(JJ)Z

    move-result p0

    xor-int/2addr p0, v1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    .line 162
    :goto_0
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanCollections;->isDeleted()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 163
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const/4 v4, 0x0

    .line 164
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v6, "isDeleted"

    invoke-virtual {v0, v6, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 165
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "isIntentionalEmpty"

    invoke-virtual {v0, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 166
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->getDeltaTime()J

    move-result-wide v6

    add-long/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const-string v5, "lastModified"

    invoke-virtual {v0, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 167
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v4

    invoke-virtual {v4, v0, v2, v3}, Lde/telekom/epub/persistence/db/DbHelper;->updateCollection(Landroid/content/ContentValues;J)I

    :cond_2
    :goto_1
    if-eqz p0, :cond_3

    .line 171
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 172
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    xor-int/lit8 p1, p2, 0x1

    .line 173
    invoke-static {v2, v3, p0, p1}, Lde/telekom/epub/business/DataFacade;->addDeliverablesToCollection(JLjava/util/List;Z)V

    :cond_3
    return-void
.end method

.method private getDeliverableWithSameContent(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;
    .locals 0

    .line 537
    invoke-direct {p0, p1}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->selectExistingDeliverable(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p1

    return-object p1
.end method

.method private getUniqueDestinationFileNamePath()Ljava/lang/String;
    .locals 8

    .line 564
    :try_start_0
    sget-object v0, Lde/telekom/epub/utils/SDCardChecker$StorageType;->DOCUMENT:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    invoke-static {v0}, Lde/telekom/epub/utils/SDCardChecker;->getRecommendedStorageDirectoryPath(Lde/telekom/epub/utils/SDCardChecker$StorageType;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 566
    sget-object v1, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->LOG_TAG:Ljava/lang/String;

    .line 567
    invoke-virtual {v0}, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    const-string v2, "Error occurred while trying to copy document to app folder"

    .line 566
    invoke-static {v1, v2, v0}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 568
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_DOCUMENTS:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 570
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->filePath:Ljava/lang/String;

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 572
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 576
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_2

    const/4 v3, 0x0

    move-object v5, v1

    const/4 v4, 0x0

    const/4 v6, 0x0

    .line 578
    :goto_1
    array-length v7, v2

    if-ge v4, v7, :cond_1

    .line 579
    aget-object v7, v2, v4

    .line 580
    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    add-int/lit8 v6, v6, 0x1

    const-string v4, "."

    .line 582
    invoke-virtual {v1, v4}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v4

    .line 583
    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 584
    invoke-virtual {v1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 585
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "_"

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v4, 0x0

    goto :goto_1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    move-object v1, v5

    .line 592
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private insertAuthor(JJLandroid/content/ContentValues;)V
    .locals 8

    .line 603
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v0, p5}, Lde/telekom/epub/persistence/db/DbHelper;->insertAuthor(Landroid/content/ContentValues;)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_1

    const-string v4, "name"

    .line 605
    invoke-virtual {p5, v4}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    .line 607
    iget-object v4, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    const-string v5, "_id"

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/String;

    const/4 v7, 0x0

    aput-object p5, v6, v7

    const-string p5, "name=?"

    invoke-virtual {v4, v5, p5, v6}, Lde/telekom/epub/persistence/db/DbHelper;->selectAuthor([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p5

    .line 609
    invoke-interface {p5}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 610
    invoke-static {p5}, Lde/telekom/epub/business/service/HelperCursorToBean;->authorFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanAuthor;

    move-result-object v0

    .line 611
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanAuthor;->getPrimaryKey()J

    move-result-wide v0

    .line 613
    :cond_0
    invoke-interface {p5}, Landroid/database/Cursor;->close()V

    :cond_1
    cmp-long p5, v0, v2

    if-eqz p5, :cond_2

    .line 616
    new-instance p5, Landroid/content/ContentValues;

    invoke-direct {p5}, Landroid/content/ContentValues;-><init>()V

    .line 617
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "fkeyAuthor"

    invoke-virtual {p5, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 618
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string p2, "fkeyDeliverable"

    invoke-virtual {p5, p2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 619
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string p2, "fkeyPublishing"

    invoke-virtual {p5, p2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 620
    iget-object p1, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {p1, p5}, Lde/telekom/epub/persistence/db/DbHelper;->writeAllAuthorPublishingRelation(Landroid/content/ContentValues;)J

    :cond_2
    return-void
.end method

.method private insertDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;)J
    .locals 2

    .line 626
    invoke-static {p1}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->contentValuesFor(Lde/telekom/epub/business/beans/BeanDeliverable;)Landroid/content/ContentValues;

    move-result-object p1

    .line 627
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->writeDeliverable(Landroid/content/ContentValues;)J

    move-result-wide v0

    return-wide v0
.end method

.method private insertOfflineEdata(Lde/telekom/epub/business/beans/BeanDeliverable;)J
    .locals 3

    .line 632
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 633
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string v1, "fkeyDeliverable"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const/4 p1, 0x0

    .line 634
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v1, "metadataChanged"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 635
    iget-object p1, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {p1, v0}, Lde/telekom/epub/persistence/db/DbHelper;->writeOfflineEdata(Landroid/content/ContentValues;)J

    move-result-wide v0

    return-wide v0
.end method

.method private insertPublishing(Lde/telekom/epub/business/beans/BeanDeliverable;)J
    .locals 3

    .line 646
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 647
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "title"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 648
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v1

    const-string/jumbo v2, "type"

    if-nez v1, :cond_0

    .line 649
    sget-object v1, Lde/telekom/epub/business/types/PublishingType;->EDATA:Lde/telekom/epub/business/types/PublishingType;

    invoke-virtual {v1}, Lde/telekom/epub/business/types/PublishingType;->getIntValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_0

    .line 651
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/business/types/PublishingType;->getIntValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 653
    :goto_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object p1

    const-string v1, "publishingId"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 654
    iget-object p1, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    const-string v1, "publishings"

    invoke-virtual {p1, v1, v0}, Lde/telekom/epub/persistence/db/DbHelper;->insert(Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v0

    return-wide v0
.end method

.method private readMetadata(Lde/telekom/epub/business/types/DocumentType;)Lde/telekom/epub/business/beans/BeanEpubMetadata;
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "file://"

    .line 377
    iget-boolean v3, v1, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->isDebugMode:Z

    if-eqz v3, :cond_0

    .line 378
    sget-object v3, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "parsing file: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->filePath:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v3, 0x0

    .line 383
    iget-object v4, v1, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanDeliverable;->getScaledcoverUrl()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-nez v4, :cond_1

    const/4 v4, 0x1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    .line 384
    :goto_0
    sget-object v7, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    if-eq v0, v7, :cond_11

    sget-object v7, Lde/telekom/epub/business/types/DocumentType;->acsm:Lde/telekom/epub/business/types/DocumentType;

    if-ne v0, v7, :cond_2

    goto/16 :goto_5

    .line 393
    :cond_2
    sget-object v7, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    if-ne v0, v7, :cond_7

    .line 394
    new-instance v3, Ljava/io/File;

    iget-object v7, v1, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->filePath:Ljava/lang/String;

    invoke-direct {v3, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 395
    invoke-static {v3}, Lde/telekom/epub/ui/utils/EpubParser;->getEpubMetaData(Ljava/io/File;)Lde/telekom/epub/business/beans/BeanEpubMetadata;

    move-result-object v7

    if-eqz v7, :cond_5

    .line 396
    invoke-virtual {v7}, Lde/telekom/epub/business/beans/BeanEpubMetadata;->getAdobeEncryptionStatus()I

    move-result v8

    if-eq v8, v6, :cond_5

    if-eqz v4, :cond_3

    .line 398
    invoke-virtual {v7}, Lde/telekom/epub/business/beans/BeanEpubMetadata;->getEpubCoverFilePath()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_3

    .line 400
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v10, Lde/telekom/epub/application/SDCardHelper;->FILE_BITMAP_ORIGINAL:Ljava/io/File;

    invoke-virtual {v10}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v10, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v1, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v10}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableIdSanitized()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 401
    invoke-static {v3, v8, v9}, Lde/telekom/epub/ui/utils/EpubParser;->storeCoverOriginalSize(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 402
    invoke-virtual {v7, v6, v9}, Lde/telekom/epub/business/beans/BeanEpubMetadata;->setIsExtractedCover(ZLjava/lang/String;)V

    .line 406
    :cond_3
    invoke-virtual {v7, v4}, Lde/telekom/epub/business/beans/BeanEpubMetadata;->gotAllData(Z)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 407
    iget-boolean v0, v1, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->isDebugMode:Z

    if-eqz v0, :cond_4

    .line 408
    sget-object v0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->LOG_TAG:Ljava/lang/String;

    const-string v2, "got all data from epub parser"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    return-object v7

    .line 413
    :cond_5
    iget-boolean v3, v1, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->isDebugMode:Z

    if-eqz v3, :cond_6

    .line 414
    sget-object v3, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "got not all data from epub parser - proceed with the RMSDK way: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v1, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->filePath:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    move-object v3, v7

    :cond_7
    if-nez v3, :cond_8

    .line 422
    new-instance v3, Lde/telekom/epub/business/beans/BeanEpubMetadata;

    invoke-direct {v3}, Lde/telekom/epub/business/beans/BeanEpubMetadata;-><init>()V

    .line 425
    :cond_8
    iget-boolean v7, v1, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->useLooper:Z

    if-eqz v7, :cond_9

    .line 426
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 429
    :cond_9
    new-instance v7, Lde/telekom/epub/dom/rmsdk/RMDocument;

    invoke-direct {v7}, Lde/telekom/epub/dom/rmsdk/RMDocument;-><init>()V

    .line 430
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v8

    invoke-virtual {v8}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getRMEventHandler()Lde/telekom/epub/dom/rmsdk/RMEventHandler;

    move-result-object v8

    .line 431
    new-instance v9, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally$1;

    invoke-direct {v9, v1}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally$1;-><init>(Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;)V

    invoke-virtual {v8, v9}, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->addErrorEventListener(Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMErrorEventListener;)V

    .line 450
    :try_start_0
    iget-object v8, v1, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->filePath:Ljava/lang/String;

    invoke-virtual {v8, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_a

    iget-object v2, v1, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->filePath:Ljava/lang/String;

    :goto_1
    move-object v9, v2

    goto :goto_2

    :cond_a
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->filePath:Ljava/lang/String;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :goto_2
    const-string v10, ""

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x1

    move-object v8, v7

    .line 451
    invoke-virtual/range {v8 .. v13}, Lde/telekom/epub/dom/rmsdk/RMDocument;->open(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Z)Z

    move-result v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v2, :cond_10

    .line 458
    iget-boolean v2, v1, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->docOpenError:Z

    if-eqz v2, :cond_b

    goto/16 :goto_4

    .line 468
    :cond_b
    invoke-virtual {v7}, Lde/telekom/epub/dom/rmsdk/RMDocument;->getPageCount()D

    move-result-wide v8

    double-to-int v2, v8

    .line 469
    invoke-virtual {v3, v2}, Lde/telekom/epub/business/beans/BeanEpubMetadata;->setPageCount(I)V

    if-eqz v4, :cond_d

    .line 471
    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanEpubMetadata;->isCoverExtracted()Z

    move-result v2

    if-nez v2, :cond_d

    .line 473
    :try_start_1
    invoke-virtual {v7}, Lde/telekom/epub/dom/rmsdk/RMDocument;->getCurrentPageHeight()D

    move-result-wide v8

    double-to-int v2, v8

    .line 474
    invoke-virtual {v7}, Lde/telekom/epub/dom/rmsdk/RMDocument;->getCurrentPageWidth()D

    move-result-wide v8

    double-to-int v4, v8

    .line 476
    new-instance v6, Lde/telekom/epub/dom/Tile;

    const-wide/16 v11, 0x0

    const/16 v13, 0x3e8

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v20, 0x0

    move-object v10, v6

    move/from16 v18, v4

    move/from16 v19, v2

    invoke-direct/range {v10 .. v20}, Lde/telekom/epub/dom/Tile;-><init>(DIIIIIIIZ)V

    .line 477
    new-instance v2, Lde/telekom/epub/dom/rmsdk/RMRenderer;

    invoke-direct {v2}, Lde/telekom/epub/dom/rmsdk/RMRenderer;-><init>()V

    .line 478
    invoke-virtual {v7, v5}, Lde/telekom/epub/dom/rmsdk/RMDocument;->showPageNumbers(Z)V

    .line 479
    new-instance v4, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;

    const-class v5, Landroid/graphics/Bitmap;

    invoke-direct {v4, v5, v2, v7, v6}, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;-><init>(Ljava/lang/Class;Lde/telekom/epub/dom/interfaces/Renderer;Lde/telekom/epub/dom/interfaces/Document;Lde/telekom/epub/dom/Tile;)V

    .line 481
    invoke-virtual {v4}, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->executeCommand()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    .line 482
    sget-object v4, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    if-ne v0, v4, :cond_c

    .line 483
    iget-object v0, v1, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableIdSanitized()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->saveScreenShot(Landroid/graphics/Bitmap;Ljava/lang/String;)V

    .line 485
    :cond_c
    invoke-virtual {v3, v2}, Lde/telekom/epub/business/beans/BeanEpubMetadata;->setCoverScreenshotBitmap(Landroid/graphics/Bitmap;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    .line 487
    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 490
    :cond_d
    :goto_3
    invoke-virtual {v7}, Lde/telekom/epub/dom/rmsdk/RMDocument;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lde/telekom/epub/business/beans/BeanEpubMetadata;->setTitle(Ljava/lang/String;)V

    .line 491
    invoke-virtual {v7}, Lde/telekom/epub/dom/rmsdk/RMDocument;->getAuthor()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lde/telekom/epub/business/beans/BeanEpubMetadata;->setAuthorName(Ljava/lang/String;)V

    .line 492
    invoke-virtual {v7}, Lde/telekom/epub/dom/rmsdk/RMDocument;->getLoanID()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lde/telekom/epub/business/beans/BeanEpubMetadata;->setLoanId(Ljava/lang/String;)V

    .line 493
    invoke-virtual {v7}, Lde/telekom/epub/dom/rmsdk/RMDocument;->getExpirationDate()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lde/telekom/epub/business/beans/BeanEpubMetadata;->setLoanExpirationDate(J)V

    .line 494
    iget-boolean v0, v1, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->isDebugMode:Z

    if-eqz v0, :cond_e

    .line 495
    sget-object v0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "document.getExpirationDate(): "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Lde/telekom/epub/dom/rmsdk/RMDocument;->getExpirationDate()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " ("

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v4, Ljava/util/Date;

    invoke-virtual {v7}, Lde/telekom/epub/dom/rmsdk/RMDocument;->getExpirationDate()J

    move-result-wide v5

    invoke-direct {v4, v5, v6}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 496
    sget-object v0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "document.getLoanID(): "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Lde/telekom/epub/dom/rmsdk/RMDocument;->getLoanID()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 498
    :cond_e
    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanEpubMetadata;->getToc()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_f

    .line 499
    invoke-virtual {v7}, Lde/telekom/epub/dom/rmsdk/RMDocument;->prepareTocFromOutside()Ljava/util/List;

    move-result-object v0

    invoke-virtual {v3, v0}, Lde/telekom/epub/business/beans/BeanEpubMetadata;->setToc(Ljava/util/List;)V

    .line 522
    :cond_f
    invoke-virtual {v7}, Lde/telekom/epub/dom/rmsdk/RMDocument;->close()V

    goto :goto_6

    :cond_10
    :goto_4
    if-eqz v4, :cond_13

    .line 462
    invoke-virtual {v3, v6}, Lde/telekom/epub/business/beans/BeanEpubMetadata;->setIsDefaultCover(Z)V

    goto :goto_6

    .line 453
    :catch_0
    new-instance v0, Lde/telekom/epub/business/exceptions/BackendException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "unable to open document "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->filePath:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 385
    :cond_11
    :goto_5
    new-instance v3, Lde/telekom/epub/business/beans/BeanEpubMetadata;

    invoke-direct {v3}, Lde/telekom/epub/business/beans/BeanEpubMetadata;-><init>()V

    .line 386
    sget-object v2, Lde/telekom/epub/business/types/DocumentType;->acsm:Lde/telekom/epub/business/types/DocumentType;

    if-ne v0, v2, :cond_12

    .line 387
    invoke-virtual {v3, v6}, Lde/telekom/epub/business/beans/BeanEpubMetadata;->setAdobeEncryptionStatus(I)V

    :cond_12
    if-eqz v4, :cond_13

    .line 390
    invoke-virtual {v3, v6}, Lde/telekom/epub/business/beans/BeanEpubMetadata;->setIsDefaultCover(Z)V

    :cond_13
    :goto_6
    return-object v3
.end method

.method private saveScreenShot(Landroid/graphics/Bitmap;Ljava/lang/String;)V
    .locals 5

    const/4 v0, 0x0

    .line 661
    :try_start_0
    new-instance v1, Ljava/io/BufferedOutputStream;

    new-instance v2, Ljava/io/FileOutputStream;

    new-instance v3, Ljava/io/File;

    sget-object v4, Lde/telekom/epub/application/SDCardHelper;->FILE_SCREENSHOTS:Ljava/io/File;

    invoke-direct {v3, v4, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 662
    :try_start_1
    sget-object p2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v0, 0x50

    invoke-virtual {p1, p2, v0, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 668
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catchall_0
    move-exception p1

    move-object v0, v1

    goto :goto_0

    :catchall_1
    move-exception p1

    .line 664
    :goto_0
    :try_start_3
    sget-object p2, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "failed storing screenshot: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v0, :cond_0

    .line 668
    :try_start_4
    invoke-virtual {v0}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :cond_0
    :goto_1
    return-void

    :catchall_2
    move-exception p1

    if-eqz v0, :cond_1

    :try_start_5
    invoke-virtual {v0}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    .line 672
    :catch_1
    :cond_1
    throw p1
.end method

.method private selectExistingDeliverable(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 679
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p1

    const/4 v1, 0x0

    const-string v2, "contentChecksum=?"

    invoke-virtual {p1, v1, v2, v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->selectDeliverables([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 681
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 682
    invoke-static {p1}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverableFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    .line 684
    :cond_0
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    return-object v1
.end method

.method private storeCoverScaled(Lde/telekom/epub/business/beans/BeanEpubMetadata;)Z
    .locals 7

    const-string v0, "Store cover screenshot: Error on closing fileOutpustream "

    .line 337
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanEpubMetadata;->getCoverScreenshotBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    const/4 v1, 0x1

    if-eqz p1, :cond_3

    .line 339
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    .line 340
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    .line 339
    invoke-static {v2, v3}, Lde/telekom/epub/utils/Utils;->calculateThumbnailDimensions(II)Landroid/graphics/Rect;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 342
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v3

    .line 343
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    .line 344
    iget-boolean v4, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->isDebugMode:Z

    if-eqz v4, :cond_0

    .line 345
    sget-object v4, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "thumbnailWidth = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", thumbnailHeight = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 347
    :cond_0
    invoke-static {p1, v3, v2, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 350
    :cond_1
    iget-object v2, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lde/telekom/epub/persistence/BitmapManager;->generateUriFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 354
    :try_start_0
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 355
    :try_start_1
    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v3, 0x64

    invoke-virtual {p1, v2, v3, v4}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 356
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->flush()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 363
    :try_start_2
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V

    .line 364
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto/16 :goto_4

    :catch_0
    move-exception p1

    .line 367
    sget-object v2, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    :catchall_0
    move-exception v1

    move-object v3, v4

    goto :goto_1

    :catch_1
    move-exception v1

    move-object v3, v4

    goto :goto_0

    :catchall_1
    move-exception v1

    goto :goto_1

    :catch_2
    move-exception v1

    .line 359
    :goto_0
    :try_start_3
    sget-object v2, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->LOG_TAG:Ljava/lang/String;

    const-string v4, "failed saving cover"

    invoke-static {v2, v4, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v3, :cond_3

    .line 363
    :try_start_4
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 364
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_3

    :catch_3
    move-exception p1

    .line 367
    sget-object v1, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    :goto_1
    if-eqz v3, :cond_2

    .line 363
    :try_start_5
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 364
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_4

    goto :goto_2

    :catch_4
    move-exception p1

    .line 367
    sget-object v2, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 370
    :cond_2
    :goto_2
    throw v1

    :cond_3
    :goto_3
    const/4 v1, 0x0

    :goto_4
    return v1
.end method

.method private updateDatabase(Lde/telekom/epub/business/beans/BeanEpubMetadata;)V
    .locals 7

    .line 308
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->insertPublishing(Lde/telekom/epub/business/beans/BeanDeliverable;)J

    move-result-wide v4

    .line 309
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0, v4, v5}, Lde/telekom/epub/business/beans/BeanDeliverable;->setFKeyPublishing(J)V

    .line 310
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->insertDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;)J

    move-result-wide v2

    .line 311
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0, v2, v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPrimaryKey(J)V

    .line 313
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->insertOfflineEdata(Lde/telekom/epub/business/beans/BeanDeliverable;)J

    move-result-wide v0

    .line 314
    iget-object v6, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v6, v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setOfflineEdataPrimaryKey(J)V

    .line 316
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanEpubMetadata;->getAuthorName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 317
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 318
    new-instance v6, Landroid/content/ContentValues;

    invoke-direct {v6}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "name"

    .line 319
    invoke-virtual {v6, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 320
    invoke-static {v0, v1, v1}, Lde/telekom/epub/utils/Utils;->getAuthorString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "sortableName"

    invoke-virtual {v6, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    move-object v1, p0

    .line 321
    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->insertAuthor(JJLandroid/content/ContentValues;)V

    .line 324
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanEpubMetadata;->getToc()Ljava/util/List;

    move-result-object p1

    .line 325
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lde/telekom/epub/business/DataFacade;->storeTocEntries(Ljava/util/List;J)V

    return-void
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public execute()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 136
    invoke-virtual {p0}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->executeCommand()Lde/telekom/epub/business/beans/BeanDeliverable;

    return-void
.end method

.method public executeCommand()Lde/telekom/epub/business/beans/BeanDeliverable;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 184
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->filePath:Ljava/lang/String;

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_13

    .line 187
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-nez v0, :cond_0

    .line 188
    new-instance v0, Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 190
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 191
    iget-object v2, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 192
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 193
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "edata_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 194
    iget-object v3, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v3, v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->setDeliverableId(Ljava/lang/String;)V

    .line 196
    :cond_2
    iget-object v3, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v3, v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPurchaseDate(J)V

    .line 197
    iget-object v3, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v3, v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPublicationDate(J)V

    .line 199
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->filePath:Ljava/lang/String;

    invoke-static {v0}, Lde/telekom/epub/utils/SDCardChecker;->isOnInternalSdcard(Ljava/lang/String;)Z

    move-result v0

    .line 200
    invoke-static {v0}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishDirectoryAvailability(Z)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 203
    iget-boolean v0, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->copyFileToApplicationFolder:Z

    if-eqz v0, :cond_3

    .line 205
    invoke-direct {p0}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->getUniqueDestinationFileNamePath()Ljava/lang/String;

    move-result-object v0

    .line 207
    :try_start_0
    new-instance v1, Ljava/io/File;

    iget-object v3, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->filePath:Ljava/lang/String;

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v3}, Lde/telekom/epub/utils/Utils;->copy(Ljava/io/File;Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 208
    iput-object v0, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->filePath:Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 211
    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 216
    :cond_3
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->filePath:Ljava/lang/String;

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->USER_CONTENT_FOLDER_NAME_BOOKS_PREINSTALLED:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    new-instance v0, Ljava/io/File;

    iget-object v3, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->filePath:Ljava/lang/String;

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 217
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-lez v0, :cond_8

    .line 218
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->filePath:Ljava/lang/String;

    invoke-static {v0}, Lde/telekom/epub/utils/ChecksumGenerator;->getMD5Checksum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 219
    iget-object v3, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v3, v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->setContentChecksum(Ljava/lang/String;)V

    .line 221
    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->getDeliverableWithSameContent(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 223
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContent()Z

    move-result v2

    const-string v3, "contentPath"

    if-nez v2, :cond_4

    .line 225
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 226
    iget-object v4, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->filePath:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    iget-object v4, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v5

    invoke-virtual {v4, v2, v5, v6}, Lde/telekom/epub/persistence/db/DbHelper;->updateDeliverable(Landroid/content/ContentValues;J)I

    .line 228
    iget-object v2, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->filePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->setContentPath(Ljava/lang/String;)V

    .line 234
    :cond_4
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->filePath:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 235
    :cond_5
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 236
    iget-object v4, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->filePath:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 237
    iget-object v3, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v4

    invoke-virtual {v3, v2, v4, v5}, Lde/telekom/epub/persistence/db/DbHelper;->updateDeliverable(Landroid/content/ContentValues;J)I

    .line 238
    iget-object v2, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->filePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->setContentPath(Ljava/lang/String;)V

    .line 242
    :cond_6
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 243
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "hidden"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 244
    iget-object v3, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v4

    invoke-virtual {v3, v2, v4, v5}, Lde/telekom/epub/persistence/db/DbHelper;->updateDeliverable(Landroid/content/ContentValues;J)I

    .line 245
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setHidden(Z)V

    .line 246
    iget-boolean v1, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->isDebugMode:Z

    if-eqz v1, :cond_7

    .line 247
    sget-object v1, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->LOG_TAG:Ljava/lang/String;

    const-string v2, "edata deliverable already exists"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    return-object v0

    .line 252
    :cond_8
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v3, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->filePath:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->setContentPath(Ljava/lang/String;)V

    .line 253
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setCurrentDisplayedPageNumber(I)V

    .line 254
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->filePath:Ljava/lang/String;

    invoke-static {v0}, Lde/telekom/epub/business/types/DocumentType;->fromName(Ljava/lang/String;)Lde/telekom/epub/business/types/DocumentType;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 256
    iget-object v3, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/types/DocumentType;->toInt()I

    move-result v4

    invoke-virtual {v3, v4}, Lde/telekom/epub/business/beans/BeanDeliverable;->setType(I)V

    .line 258
    :cond_9
    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->readMetadata(Lde/telekom/epub/business/types/DocumentType;)Lde/telekom/epub/business/beans/BeanEpubMetadata;

    move-result-object v0

    .line 259
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanEpubMetadata;->getVersion()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_a

    const-string v4, "3"

    .line 261
    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    .line 262
    iget-object v4, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v4, v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->setShowEpub3Warning(I)V

    .line 265
    :cond_a
    iget-object v3, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanEpubMetadata;->isDefaultCover()Z

    move-result v4

    invoke-virtual {v3, v4}, Lde/telekom/epub/business/beans/BeanDeliverable;->setDefaultCover(Z)V

    .line 266
    iget-object v3, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanEpubMetadata;->getPageCount()I

    move-result v4

    invoke-virtual {v3, v4}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPageCount(I)V

    .line 270
    iget-object v3, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanEpubMetadata;->getLoanId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lde/telekom/epub/business/beans/BeanDeliverable;->setLoanId(Ljava/lang/String;)V

    .line 271
    iget-object v3, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanEpubMetadata;->getLoanExpirationDate()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lde/telekom/epub/business/beans/BeanDeliverable;->setLoanExpirationDate(J)V

    .line 272
    iget-object v3, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v3

    const-string v4, "lcpl"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 274
    :try_start_1
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string/jumbo v4, "yyyy-MM-dd\'T\'HH:mm:ssZ"

    invoke-direct {v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->getExpireDate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    .line 275
    iget-object v5, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v5, v3, v4}, Lde/telekom/epub/business/beans/BeanDeliverable;->setLoanExpirationDate(J)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/text/ParseException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v3

    .line 279
    invoke-virtual {v3}, Ljava/text/ParseException;->printStackTrace()V

    goto :goto_1

    :catch_2
    move-exception v3

    .line 277
    invoke-virtual {v3}, Lorg/json/JSONException;->printStackTrace()V

    .line 282
    :cond_b
    :goto_1
    iget-object v3, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanEpubMetadata;->getAdobeEncryptionStatus()I

    move-result v4

    invoke-virtual {v3, v4}, Lde/telekom/epub/business/beans/BeanDeliverable;->setAdobeDrmStatus(I)V

    .line 284
    iget-object v3, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_c

    iget-object v3, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_f

    .line 285
    :cond_c
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanEpubMetadata;->getTitle()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_d

    .line 286
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_e

    .line 287
    :cond_d
    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->filePath:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    .line 289
    :cond_e
    iget-object v4, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v4, v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->setTitle(Ljava/lang/String;)V

    .line 292
    :cond_f
    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->storeCoverScaled(Lde/telekom/epub/business/beans/BeanEpubMetadata;)Z

    move-result v3

    if-eqz v3, :cond_10

    .line 293
    iget-object v3, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v3, v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->setScaledcoverUrl(Ljava/lang/String;)V

    .line 294
    iget-object v3, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v3, v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->setFrontcoverUrl(Ljava/lang/String;)V

    .line 297
    :cond_10
    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->updateDatabase(Lde/telekom/epub/business/beans/BeanEpubMetadata;)V

    .line 298
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->filePath:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {v0, v2, v1}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->addToFolderNameCollection(Ljava/lang/String;Lde/telekom/epub/business/beans/BeanDeliverable;Z)V

    .line 300
    iget-boolean v0, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->isDebugMode:Z

    if-eqz v0, :cond_11

    .line 301
    sget-object v0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "filename = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->filePath:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    sget-object v0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->LOG_TAG:Ljava/lang/String;

    iget-object v1, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->toStringVerbose()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    :cond_11
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-object v0

    .line 201
    :cond_12
    new-instance v0, Lde/telekom/epub/business/exceptions/BackendNoSDCardException;

    invoke-direct {v0}, Lde/telekom/epub/business/exceptions/BackendNoSDCardException;-><init>()V

    throw v0

    .line 185
    :cond_13
    new-instance v0, Lde/telekom/epub/business/exceptions/BackendException;

    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "filepath expected"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public bridge synthetic executeCommand()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    .line 80
    invoke-virtual {p0}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->executeCommand()Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    return-object v0
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 598
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
