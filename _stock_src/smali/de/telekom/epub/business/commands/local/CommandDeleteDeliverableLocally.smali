.class public Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;
.super Ljava/lang/Object;
.source "CommandDeleteDeliverableLocally.java"

# interfaces
.implements Lde/telekom/epub/business/commands/Command;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lde/telekom/epub/business/commands/Command<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field private compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

.field private final dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

.field private deleteContentFileOnly:Z

.field private final deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field private final isExtract:Z


# direct methods
.method public constructor <init>(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    const/4 v0, 0x0

    .line 50
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deleteContentFileOnly:Z

    .line 54
    iput-object p1, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 55
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->isExtract:Z

    .line 56
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deleteContentFileOnly:Z

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/business/beans/BeanDeliverable;Z)V
    .locals 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    const/4 v0, 0x0

    .line 50
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deleteContentFileOnly:Z

    .line 63
    iput-object p1, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 64
    iput-boolean p2, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->isExtract:Z

    .line 65
    iput-boolean v0, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deleteContentFileOnly:Z

    return-void
.end method

.method private cleanUpAsterix(J)V
    .locals 4

    .line 255
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/persistence/db/DbHelper;->getAsterixId(J)J

    move-result-wide v0

    .line 257
    iget-object v2, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v2, p1, p2}, Lde/telekom/epub/persistence/db/DbHelper;->deleteDeliverableFromAsterix(J)V

    const-wide/16 p1, -0x1

    cmp-long v2, v0, p1

    if-eqz v2, :cond_0

    .line 258
    iget-object p1, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->existsAsterixDeliverableEntry(J)Z

    move-result p1

    if-nez p1, :cond_0

    .line 260
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 262
    iget-object p2, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {p2, v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->getAsterixCollectionById(J)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 263
    iget-object p2, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {p2, p1}, Lde/telekom/epub/persistence/db/DbHelper;->deleteCollections(Ljava/util/List;)V

    .line 265
    iget-object p1, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->deleteAsterix(J)V

    :cond_0
    return-void
.end method

.method private deleteAuthorDeliverableRelations(J)Ljava/util/Set;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 78
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/persistence/db/DbHelper;->selectAuthorByDeliverableKey(J)Landroid/database/Cursor;

    move-result-object v0

    .line 79
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 80
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    const-string v2, "fkeyAuthor"

    .line 82
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    .line 83
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    .line 84
    iget-object v4, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v4, v2, v3, p1, p2}, Lde/telekom/epub/persistence/db/DbHelper;->deleteAuthorRelationsDeliverable(JJ)V

    .line 85
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 86
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 88
    :cond_1
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    return-object v1
.end method

.method private deleteAuthorPublishingRelations(J)Ljava/util/Set;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 100
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/persistence/db/DbHelper;->selectAuthorByPublishingKey(J)Landroid/database/Cursor;

    move-result-object v0

    .line 101
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 102
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    const-string v2, "fkeyAuthor"

    .line 104
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    .line 105
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    .line 106
    iget-object v4, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v4, v2, v3, p1, p2}, Lde/telekom/epub/persistence/db/DbHelper;->deleteAuthorRelationsPublishing(JJ)V

    .line 107
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 108
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 110
    :cond_1
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    return-object v1
.end method

.method private deleteAuthors(Ljava/util/Set;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .line 121
    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 122
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 123
    iget-object v2, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v2, v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->selectAuthorRelations(J)Landroid/database/Cursor;

    move-result-object v2

    .line 124
    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v3

    if-nez v3, :cond_0

    .line 125
    iget-object v3, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v3, v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->deleteAuthor(J)I

    .line 127
    :cond_0
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private deleteCover()V
    .locals 2

    .line 133
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getScaledcoverUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 135
    invoke-static {}, Lde/telekom/epub/persistence/BitmapManager;->getInstance()Lde/telekom/epub/persistence/BitmapManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lde/telekom/epub/persistence/BitmapManager;->removeEntry(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private deleteDownloadInfo()V
    .locals 3

    .line 140
    invoke-static {}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getInstance()Lde/telekom/epub/persistence/db/RoomDbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getDownloadInfoDao()Lde/telekom/epub/persistence/db/DownloadInfoDao;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    invoke-interface {v0, v1, v2}, Lde/telekom/epub/persistence/db/DownloadInfoDao;->deleteDownloadInfoForDeliverable(J)V

    return-void
.end method

.method private deleteScreenshot(Ljava/lang/String;)V
    .locals 2

    .line 144
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_SCREENSHOTS:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 145
    invoke-static {p1}, Lde/telekom/epub/utils/Utils;->deleteFile(Ljava/lang/String;)Z

    return-void
.end method

.method private deleteSkotiChapterInfo(Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 149
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 150
    invoke-static {}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getInstance()Lde/telekom/epub/persistence/db/RoomDbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getSkotiChapterDataDao()Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao;

    move-result-object v0

    .line 151
    invoke-interface {v0, p1}, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao;->deleteAllChaptersForSkotiBook(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object v0

    .line 152
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Maybe;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/business/commands/local/-$$Lambda$CommandDeleteDeliverableLocally$_R2qyEY0UO7wo0grlI8B1zaSCAw;

    invoke-direct {v1, p1}, Lde/telekom/epub/business/commands/local/-$$Lambda$CommandDeleteDeliverableLocally$_R2qyEY0UO7wo0grlI8B1zaSCAw;-><init>(Ljava/lang/String;)V

    sget-object p1, Lde/telekom/epub/business/commands/local/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;->INSTANCE:Lde/telekom/epub/business/commands/local/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;

    .line 153
    invoke-virtual {v0, v1, p1}, Lio/reactivex/rxjava3/core/Maybe;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    .line 156
    invoke-virtual {p0, p1}, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$deleteSkotiChapterInfo$0(Ljava/lang/String;Ljava/lang/Integer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    aput-object p0, v0, p1

    const-string p0, "room -> %d items related to skotiStableBookId = %s, removed successfully"

    .line 154
    invoke-static {p0, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private removeContentPath(J)V
    .locals 3

    .line 237
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "contentPath"

    const-string v2, ""

    .line 238
    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 239
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    .line 240
    invoke-virtual {v1, v0, p1, p2}, Lde/telekom/epub/persistence/db/DbHelper;->updateDeliverable(Landroid/content/ContentValues;J)I

    return-void
.end method


# virtual methods
.method addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 270
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 271
    :cond_0
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 273
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0, p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method

.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public executeCommand()Ljava/lang/Boolean;
    .locals 11

    .line 165
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v0

    .line 166
    iget-object v2, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFKeyPublishing()J

    move-result-wide v2

    .line 168
    iget-object v4, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContent()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 169
    iget-object v4, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 171
    invoke-static {v4}, Lde/telekom/epub/utils/Utils;->deleteFile(Ljava/lang/String;)Z

    const-string v4, "/sdcard/Digital Editions/manifest.xml"

    .line 173
    invoke-static {v4}, Lde/telekom/epub/utils/Utils;->deleteFile(Ljava/lang/String;)Z

    .line 176
    :cond_0
    iget-object v4, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableIdSanitized()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deleteScreenshot(Ljava/lang/String;)V

    .line 177
    iget-object v4, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v4

    sget-object v5, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    if-ne v4, v5, :cond_1

    .line 178
    iget-object v4, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v4, v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->deletePageDimensions(J)I

    .line 180
    :cond_1
    iget-object v4, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v4, v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->deleteToc(J)V

    .line 182
    iget-boolean v4, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deleteContentFileOnly:Z

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_2

    .line 183
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->removeContentPath(J)V

    goto/16 :goto_1

    .line 185
    :cond_2
    iget-object v4, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v4, v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->deleteContentPathToRemovedSdCard(J)V

    .line 186
    iget-boolean v4, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->isExtract:Z

    if-eqz v4, :cond_3

    .line 187
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v4

    .line 188
    invoke-virtual {v4, v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->deleteExtractPurchaseUrl(J)I

    .line 191
    :cond_3
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 192
    iget-object v7, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    const-string v8, "_id"

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "fkeyPublishing="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    invoke-virtual {v7, v8, v9, v10, v10}, Lde/telekom/epub/persistence/db/DbHelper;->selectDeliverables([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v7

    .line 194
    invoke-interface {v7}, Landroid/database/Cursor;->getCount()I

    move-result v8

    if-ne v8, v6, :cond_4

    .line 195
    invoke-direct {p0, v2, v3}, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deleteAuthorPublishingRelations(J)Ljava/util/Set;

    move-result-object v4

    .line 196
    iget-object v8, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v8, v2, v3}, Lde/telekom/epub/persistence/db/DbHelper;->deletePublishingBy(J)I

    .line 198
    :cond_4
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    .line 200
    iget-object v2, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v2, v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->deleteDeliverable(J)I

    .line 202
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deleteAuthorDeliverableRelations(J)Ljava/util/Set;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 203
    invoke-direct {p0, v4}, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deleteAuthors(Ljava/util/Set;)V

    .line 205
    iget-object v2, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isOfflineEdata()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 206
    iget-object v2, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    iget-object v3, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->getOfflineEdataPrimaryKey()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lde/telekom/epub/persistence/db/DbHelper;->deleteOfflineEdata(J)I

    goto :goto_0

    .line 208
    :cond_5
    invoke-direct {p0}, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deleteDownloadInfo()V

    .line 211
    :goto_0
    invoke-direct {p0}, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deleteCover()V

    new-array v2, v6, [Ljava/lang/String;

    .line 214
    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v5

    .line 215
    iget-object v3, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    const-string v4, "fkeyDeliverable=?"

    invoke-virtual {v3, v4, v2}, Lde/telekom/epub/persistence/db/DbHelper;->deleteDogearsBy(Ljava/lang/String;[Ljava/lang/String;)I

    .line 216
    iget-object v3, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v3, v4, v2}, Lde/telekom/epub/persistence/db/DbHelper;->deleteComments(Ljava/lang/String;[Ljava/lang/String;)I

    .line 217
    iget-object v2, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v2, v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->deleteDeliverableFromCollections(J)I

    .line 219
    iget-object v2, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v2, v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->deleteResellerMapping(J)I

    .line 220
    iget-object v2, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->dbHelper:Lde/telekom/epub/persistence/db/DbHelper;

    invoke-virtual {v2, v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->deleteDictionaryConfiguration(J)I

    .line 222
    iget-object v2, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isAsterixContent()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 223
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->cleanUpAsterix(J)V

    .line 226
    :cond_6
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isSkotiContent()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 227
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getSkotiStableBookId()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deleteSkotiChapterInfo(Ljava/lang/String;)V

    :cond_7
    :goto_1
    new-array v0, v6, [Ljava/lang/Object;

    .line 230
    iget-object v1, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v5

    const-string v1, "reco -> delete of recommendation with pubId: %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 231
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->deletePendingReco(Ljava/lang/String;)V

    .line 232
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v0
.end method

.method public bridge synthetic executeCommand()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    .line 45
    invoke-virtual {p0}, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->executeCommand()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public setDeleteContentFileOnly(Z)V
    .locals 0

    .line 245
    iput-boolean p1, p0, Lde/telekom/epub/business/commands/local/CommandDeleteDeliverableLocally;->deleteContentFileOnly:Z

    return-void
.end method
