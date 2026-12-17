.class final Lde/telekom/epub/business/Upload;
.super Ljava/lang/Object;
.source "DeliverableTransferManager.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000d\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0003\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0007\u0008\u00c2\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u001a\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008H\u0002J\u0018\u0010\t\u001a\u00020\u00042\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u0005\u001a\u00020\u0006H\u0002J\u0010\u0010\u000c\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0002J\u0012\u0010\r\u001a\u00020\u000e2\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008H\u0002J\u0018\u0010\u000f\u001a\u00020\u00042\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0011H\u0002J$\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u00182\u000c\u0010\u0019\u001a\u0008\u0012\u0004\u0012\u00020\u001b0\u001aJ \u0010\u001c\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u001d\u001a\u00020\u00082\u0006\u0010\u001e\u001a\u00020\u0008H\u0002J\u0018\u0010\u001f\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010 \u001a\u00020!H\u0002J9\u0010\"\u001a\u00020#2\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u001d\u001a\u00020\u00082\u0006\u0010\u001e\u001a\u00020\u00082\u0008\u0010$\u001a\u0004\u0018\u00010\u00082\u0008\u0010%\u001a\u0004\u0018\u00010#H\u0002\u00a2\u0006\u0002\u0010&J \u0010\'\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u001d\u001a\u00020\u00082\u0006\u0010\u001e\u001a\u00020\u0008H\u0002J\"\u0010(\u001a\u00020#2\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u001d\u001a\u00020\u00082\u0008\u0010$\u001a\u0004\u0018\u00010\u0008H\u0002J\u0010\u0010)\u001a\u00020\u00142\u0006\u0010\u0017\u001a\u00020\u0018H\u0002\u00a8\u0006*"
    }
    d2 = {
        "Lde/telekom/epub/business/Upload;",
        "",
        "()V",
        "assignOrInsertAuthor",
        "",
        "deliverable",
        "Lde/telekom/epub/business/beans/BeanDeliverable;",
        "authorName",
        "",
        "cleanup",
        "throwable",
        "",
        "deleteOfflineEdata",
        "insertAuthor",
        "Lde/telekom/epub/business/beans/BeanAuthor;",
        "insertAuthorRelations",
        "pkAuthor",
        "",
        "pkDeliverable",
        "start",
        "Lio/reactivex/rxjava3/core/Completable;",
        "httpTransferManager",
        "Lde/telekom/epub/business/HttpTransferManager;",
        "task",
        "Lde/telekom/epub/business/TransferHandle;",
        "auth",
        "Lio/reactivex/rxjava3/core/Observable;",
        "",
        "updateComments",
        "deliverableId",
        "uuid",
        "updateDatabaseAfterUpload",
        "contentValues",
        "Landroid/content/ContentValues;",
        "updateDeliverable",
        "",
        "title",
        "contentFormat",
        "(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)I",
        "updateDogears",
        "updatePublishing",
        "uploadFile",
        "ePub_V200_eInk_api19Release"
    }
    k = 0x1
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# static fields
.field public static final INSTANCE:Lde/telekom/epub/business/Upload;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/business/Upload;

    invoke-direct {v0}, Lde/telekom/epub/business/Upload;-><init>()V

    sput-object v0, Lde/telekom/epub/business/Upload;->INSTANCE:Lde/telekom/epub/business/Upload;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 356
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final assignOrInsertAuthor(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;)V
    .locals 5

    if-eqz p2, :cond_3

    .line 502
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_3

    .line 503
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthors()Ljava/util/List;

    move-result-object v0

    const-string v3, "deliverable.authors"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 504
    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    xor-int/2addr v0, v2

    if-nez v0, :cond_3

    .line 508
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    const/4 v3, 0x0

    new-array v2, v2, [Ljava/lang/String;

    aput-object p2, v2, v1

    const-string v1, "name=?"

    invoke-virtual {v0, v3, v1, v2}, Lde/telekom/epub/persistence/db/DbHelper;->selectAuthor([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    const-string v1, "getInstance().selectAuth\u2026  )\n                    )"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 513
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 514
    invoke-static {v0}, Lde/telekom/epub/business/service/HelperCursorToBean;->authorFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanAuthor;

    move-result-object p2

    const-string/jumbo v1, "{\n                    He\u2026cursor)\n                }"

    .line 513
    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    .line 516
    :cond_1
    invoke-direct {p0, p2}, Lde/telekom/epub/business/Upload;->insertAuthor(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanAuthor;

    move-result-object p2

    .line 518
    :goto_1
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 519
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanAuthor;->getPrimaryKey()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_2

    .line 521
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v2

    invoke-direct {p0, v0, v1, v2, v3}, Lde/telekom/epub/business/Upload;->insertAuthorRelations(JJ)V

    .line 523
    :cond_2
    invoke-virtual {p1, p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->addAuthor(Lde/telekom/epub/business/beans/BeanAuthor;)V

    :cond_3
    return-void
.end method

.method private final cleanup(Ljava/lang/Throwable;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    .line 592
    sget-object p2, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    invoke-virtual {p2, p1}, Ltimber/log/Timber$Forest;->e(Ljava/lang/Throwable;)V

    return-void
.end method

.method private final deleteOfflineEdata(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 3

    .line 564
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isOfflineEdata()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 565
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 567
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "fkeyDeliverable="

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->stringPlus(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 565
    invoke-virtual {v0, v2, v1, v2}, Lde/telekom/epub/persistence/db/DbHelper;->selectOfflineEdata([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    const-string v1, "getInstance().selectOffl\u2026ryKey, null\n            )"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 569
    invoke-static {v0}, Lde/telekom/epub/business/service/HelperCursorToBean;->offlineEdataFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanOfflineEdata;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 571
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isDefaultCover()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getScaledcoverUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 572
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getScaledcoverUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/persistence/BitmapManager;->generateUriFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 575
    new-instance v1, Lde/telekom/epub/business/commands/backend/CommandUploadCoverImage;

    invoke-direct {v1, v0, p1}, Lde/telekom/epub/business/commands/backend/CommandUploadCoverImage;-><init>(Ljava/lang/String;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    check-cast v1, Lde/telekom/epub/business/commands/Command;

    .line 577
    :try_start_0
    invoke-interface {v1}, Lde/telekom/epub/business/commands/Command;->executeCommand()Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 580
    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 584
    :cond_0
    :goto_0
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getOfflineEdataPrimaryKey()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/persistence/db/DbHelper;->deleteOfflineEdata(J)I

    :cond_1
    return-void
.end method

.method private final insertAuthor(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanAuthor;
    .locals 6

    .line 529
    new-instance v0, Lde/telekom/epub/business/beans/BeanAuthor;

    invoke-direct {v0}, Lde/telekom/epub/business/beans/BeanAuthor;-><init>()V

    if-eqz p1, :cond_0

    .line 531
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    const-string v2, "name"

    .line 532
    invoke-virtual {v1, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 535
    invoke-static {p1, v2, v2}, Lde/telekom/epub/utils/Utils;->getAuthorString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "sortableName"

    .line 533
    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 537
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v2

    invoke-virtual {v2, v1}, Lde/telekom/epub/persistence/db/DbHelper;->insertAuthor(Landroid/content/ContentValues;)J

    move-result-wide v1

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    .line 539
    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/business/beans/BeanAuthor;->setPrimaryKey(J)V

    .line 540
    invoke-virtual {v0, p1}, Lde/telekom/epub/business/beans/BeanAuthor;->setName(Ljava/lang/String;)V

    :cond_0
    return-object v0
.end method

.method private final insertAuthorRelations(JJ)V
    .locals 1

    .line 553
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 554
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string p2, "fkeyAuthor"

    invoke-virtual {v0, p2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 557
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string p2, "fkeyDeliverable"

    .line 555
    invoke-virtual {v0, p2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const/4 p1, -0x1

    .line 559
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "fkeyPublishing"

    invoke-virtual {v0, p2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 560
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p1

    invoke-virtual {p1, v0}, Lde/telekom/epub/persistence/db/DbHelper;->writeAllAuthorPublishingRelation(Landroid/content/ContentValues;)J

    return-void
.end method

.method public static synthetic lambda$82H90D0St97uFGs_yN3kC8GyU1g(Lde/telekom/epub/business/TransferHandle;Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/business/Upload;->start$lambda-3(Lde/telekom/epub/business/TransferHandle;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$aTrEx6dRvgMfW-IAMJwJ1BCkLZs(Lde/telekom/epub/business/TransferHandle;Lretrofit2/Response;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/business/Upload;->uploadFile$lambda-1(Lde/telekom/epub/business/TransferHandle;Lretrofit2/Response;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$ebH2rTY7Qm4yMmvLlKKqtsw15KI(Lde/telekom/epub/business/TransferHandle;Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/CompletableSource;
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/business/Upload;->start$lambda-2(Lde/telekom/epub/business/TransferHandle;Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/CompletableSource;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$fRL0DZGvxc7Wy-Tmd9Vru_yYQjI(Lde/telekom/epub/business/TransferHandle;Lkotlin/Pair;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/business/Upload;->uploadFile$lambda-0(Lde/telekom/epub/business/TransferHandle;Lkotlin/Pair;)V

    return-void
.end method

.method private static final start$lambda-2(Lde/telekom/epub/business/TransferHandle;Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/CompletableSource;
    .locals 0

    const-string p1, "$task"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 602
    sget-object p1, Lde/telekom/epub/business/Upload;->INSTANCE:Lde/telekom/epub/business/Upload;

    invoke-direct {p1, p0}, Lde/telekom/epub/business/Upload;->uploadFile(Lde/telekom/epub/business/TransferHandle;)Lio/reactivex/rxjava3/core/Completable;

    move-result-object p0

    check-cast p0, Lio/reactivex/rxjava3/core/CompletableSource;

    return-object p0
.end method

.method private static final start$lambda-3(Lde/telekom/epub/business/TransferHandle;Ljava/lang/Throwable;)V
    .locals 2

    const-string v0, "$task"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 603
    sget-object v0, Lde/telekom/epub/business/Upload;->INSTANCE:Lde/telekom/epub/business/Upload;

    const-string v1, "it"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lde/telekom/epub/business/TransferHandle;->getDeliverable()Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p0

    invoke-direct {v0, p1, p0}, Lde/telekom/epub/business/Upload;->cleanup(Ljava/lang/Throwable;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method private final updateComments(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 449
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "deliverableId"

    .line 450
    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo p2, "uuid"

    .line 451
    invoke-virtual {v0, p2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 452
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p2

    .line 453
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    invoke-virtual {p2, v0, v1, v2}, Lde/telekom/epub/persistence/db/DbHelper;->updateCommentsByFkeyDeliverable(Landroid/content/ContentValues;J)I

    return-void
.end method

.method private final updateDatabaseAfterUpload(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/content/ContentValues;)V
    .locals 8

    const-string v0, "deliverableId"

    .line 407
    invoke-virtual {p2, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "contentValues.getAsStrin\u2026liverable.DELIVERABLE_ID)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v1, "uuid"

    .line 408
    invoke-virtual {p2, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v1, "contentValues.getAsString(TableDeliverable.UUID)"

    invoke-static {v7, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v1, "title"

    .line 409
    invoke-virtual {p2, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v1, "contentValues.getAsString(TableDeliverable.TITLE)"

    invoke-static {v5, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "contentFormat"

    .line 410
    invoke-virtual {p2, v1}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "contentValues.getAsInteg\u2026liverable.CONTENT_FORMAT)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 412
    invoke-virtual {p1, v7}, Lde/telekom/epub/business/beans/BeanDeliverable;->setUuid(Ljava/lang/String;)V

    .line 413
    invoke-direct {p0, p1, v0, v5}, Lde/telekom/epub/business/Upload;->updatePublishing(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Ljava/lang/String;)I

    .line 414
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, v0

    move-object v4, v7

    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/business/Upload;->updateDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)I

    .line 415
    invoke-direct {p0, p1, v0, v7}, Lde/telekom/epub/business/Upload;->updateComments(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Ljava/lang/String;)V

    .line 416
    invoke-direct {p0, p1, v0, v7}, Lde/telekom/epub/business/Upload;->updateDogears(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "name"

    .line 420
    invoke-virtual {p2, v0}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 421
    invoke-virtual {p2, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "contentValues.getAsString(TableAuthor.NAME)"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 422
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/business/Upload;->assignOrInsertAuthor(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private final updateDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)I
    .locals 2

    .line 464
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "deliverableId"

    .line 465
    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v1, "uuid"

    .line 466
    invoke-virtual {v0, v1, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 467
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object p3

    if-nez p3, :cond_0

    if-eqz p4, :cond_0

    const-string p3, ""

    invoke-static {p3, p4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_0

    const-string/jumbo p3, "title"

    .line 468
    invoke-virtual {v0, p3, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 469
    invoke-virtual {p1, p4}, Lde/telekom/epub/business/beans/BeanDeliverable;->setTitle(Ljava/lang/String;)V

    :cond_0
    if-eqz p5, :cond_1

    const-string p3, "contentFormat"

    .line 472
    invoke-virtual {v0, p3, p5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 473
    invoke-virtual {p5}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-virtual {p1, p3}, Lde/telekom/epub/business/beans/BeanDeliverable;->setType(I)V

    .line 475
    :cond_1
    invoke-virtual {p1, p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->setDeliverableId(Ljava/lang/String;)V

    .line 476
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p2

    .line 477
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide p3

    invoke-virtual {p2, v0, p3, p4}, Lde/telekom/epub/persistence/db/DbHelper;->updateDeliverable(Landroid/content/ContentValues;J)I

    move-result p1

    return p1
.end method

.method private final updateDogears(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 434
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "deliverableId"

    .line 435
    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo p2, "uuid"

    .line 436
    invoke-virtual {v0, p2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 437
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p2

    .line 438
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    invoke-virtual {p2, v0, v1, v2}, Lde/telekom/epub/persistence/db/DbHelper;->updateDogearsByFkeyDeliverable(Landroid/content/ContentValues;J)I

    return-void
.end method

.method private final updatePublishing(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Ljava/lang/String;)I
    .locals 3

    .line 486
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "publishingId"

    .line 487
    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 488
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_0

    if-eqz p3, :cond_0

    const-string p2, ""

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    const-string/jumbo p2, "title"

    .line 489
    invoke-virtual {v0, p2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 491
    :cond_0
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p2

    .line 492
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFKeyPublishing()J

    move-result-wide v1

    invoke-virtual {p2, v0, v1, v2}, Lde/telekom/epub/persistence/db/DbHelper;->updatePublishing(Landroid/content/ContentValues;J)I

    move-result p1

    return p1
.end method

.method private final uploadFile(Lde/telekom/epub/business/TransferHandle;)Lio/reactivex/rxjava3/core/Completable;
    .locals 8

    .line 358
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getFileUploadUrl()Ljava/lang/String;

    move-result-object v0

    .line 359
    invoke-virtual {p1}, Lde/telekom/epub/business/TransferHandle;->getDeliverable()Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v1

    .line 360
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v2

    .line 362
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 363
    invoke-static {v3}, Lde/telekom/epub/business/rxnet/ApiClient;->getMediaType(Ljava/io/File;)Lokhttp3/MediaType;

    move-result-object v1

    .line 364
    new-instance v4, Lde/telekom/epub/business/rxnet/progress/ProgressEmittingRequestBody;

    const-string v5, "mediaType"

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v4, v1, v3}, Lde/telekom/epub/business/rxnet/progress/ProgressEmittingRequestBody;-><init>(Lokhttp3/MediaType;Ljava/io/File;)V

    .line 365
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    move-object v3, v4

    check-cast v3, Lokhttp3/RequestBody;

    const-string v5, "file"

    invoke-static {v5, v1, v3}, Lokhttp3/MultipartBody$Part;->createFormData(Ljava/lang/String;Ljava/lang/String;Lokhttp3/RequestBody;)Lokhttp3/MultipartBody$Part;

    move-result-object v1

    .line 366
    invoke-virtual {v4}, Lde/telekom/epub/business/rxnet/progress/ProgressEmittingRequestBody;->contentLength()J

    move-result-wide v5

    .line 368
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 369
    invoke-virtual {v2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v7, "transactionId"

    invoke-virtual {v3, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "filesize"

    .line 370
    invoke-virtual {v2, v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v2

    .line 371
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "JSONObject()\n           \u2026)\n            .toString()"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 373
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 374
    move-object v5, v3

    check-cast v5, Ljava/util/Map;

    const/4 v6, 0x0

    invoke-static {v6, v2}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;Ljava/lang/String;)Lokhttp3/RequestBody;

    move-result-object v2

    const-string v6, "create(null, controlData)"

    invoke-static {v2, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "control"

    invoke-interface {v5, v6, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo v2, "url"

    .line 376
    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lde/telekom/epub/business/DeliverableTransferManagerKt;->buildUploadHeaders()Ljava/util/HashMap;

    move-result-object v2

    invoke-static {v0, v2}, Lde/telekom/epub/business/rxnet/files/FileApiClient;->createMultipartGenericClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/files/FileApiInterface;

    move-result-object v2

    .line 378
    invoke-virtual {v4}, Lde/telekom/epub/business/rxnet/progress/ProgressEmittingRequestBody;->getProgressSubject()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object v4

    invoke-virtual {v4}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->onErrorComplete()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v4

    new-instance v5, Lde/telekom/epub/business/-$$Lambda$Upload$fRL0DZGvxc7Wy-Tmd9Vru_yYQjI;

    invoke-direct {v5, p1}, Lde/telekom/epub/business/-$$Lambda$Upload$fRL0DZGvxc7Wy-Tmd9Vru_yYQjI;-><init>(Lde/telekom/epub/business/TransferHandle;)V

    invoke-virtual {v4, v5}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    .line 388
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v2, v0, v3, v1}, Lde/telekom/epub/business/rxnet/files/FileApiInterface;->postMultipartData(Ljava/lang/String;Ljava/util/HashMap;Ljava/util/List;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/core/Observable;->firstElement()Lio/reactivex/rxjava3/core/Maybe;

    move-result-object v0

    .line 389
    new-instance v1, Lde/telekom/epub/business/-$$Lambda$Upload$aTrEx6dRvgMfW-IAMJwJ1BCkLZs;

    invoke-direct {v1, p1}, Lde/telekom/epub/business/-$$Lambda$Upload$aTrEx6dRvgMfW-IAMJwJ1BCkLZs;-><init>(Lde/telekom/epub/business/TransferHandle;)V

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Maybe;->map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object p1

    .line 400
    invoke-virtual {p1}, Lio/reactivex/rxjava3/core/Maybe;->ignoreElement()Lio/reactivex/rxjava3/core/Completable;

    move-result-object p1

    const-string v0, "client.postMultipartData\u2026        }.ignoreElement()"

    .line 388
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method private static final uploadFile$lambda-0(Lde/telekom/epub/business/TransferHandle;Lkotlin/Pair;)V
    .locals 6

    const-string v0, "$task"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 379
    invoke-virtual {p0}, Lde/telekom/epub/business/TransferHandle;->getSubject()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object v0

    .line 380
    new-instance v1, Lde/telekom/epub/business/DeliverableTransferProgress;

    .line 381
    invoke-virtual {p0}, Lde/telekom/epub/business/TransferHandle;->getDeliverable()Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p0

    .line 382
    invoke-virtual {p1}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    long-to-int v3, v2

    .line 383
    invoke-virtual {p1}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    long-to-int p1, v4

    .line 380
    invoke-direct {v1, p0, v3, p1}, Lde/telekom/epub/business/DeliverableTransferProgress;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;II)V

    .line 379
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->onNext(Ljava/lang/Object;)V

    return-void
.end method

.method private static final uploadFile$lambda-1(Lde/telekom/epub/business/TransferHandle;Lretrofit2/Response;)Lkotlin/Unit;
    .locals 3

    const-string v0, "$task"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 391
    invoke-virtual {p1}, Lretrofit2/Response;->isSuccessful()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 392
    invoke-virtual {p1}, Lretrofit2/Response;->body()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p1, Lokhttp3/ResponseBody;

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p1

    .line 393
    invoke-static {p1}, Lde/telekom/epub/business/parser/JsonParser;->parseUploadResponse(Ljava/lang/String;)Landroid/content/ContentValues;

    move-result-object p1

    .line 395
    sget-object v0, Lde/telekom/epub/business/Upload;->INSTANCE:Lde/telekom/epub/business/Upload;

    invoke-virtual {p0}, Lde/telekom/epub/business/TransferHandle;->getDeliverable()Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    const-string v2, "contentValues"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v1, p1}, Lde/telekom/epub/business/Upload;->updateDatabaseAfterUpload(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/content/ContentValues;)V

    .line 396
    sget-object p1, Lde/telekom/epub/business/Upload;->INSTANCE:Lde/telekom/epub/business/Upload;

    invoke-virtual {p0}, Lde/telekom/epub/business/TransferHandle;->getDeliverable()Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p0

    invoke-direct {p1, p0}, Lde/telekom/epub/business/Upload;->deleteOfflineEdata(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    goto :goto_1

    .line 398
    :cond_0
    sget-object p0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    invoke-virtual {p1}, Lretrofit2/Response;->errorBody()Lokhttp3/ResponseBody;

    move-result-object p1

    if-nez p1, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p1

    :goto_0
    const-string v0, "Error during upload: "

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->stringPlus(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Ltimber/log/Timber$Forest;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 400
    :goto_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final start(Lde/telekom/epub/business/HttpTransferManager;Lde/telekom/epub/business/TransferHandle;Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Completable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/HttpTransferManager;",
            "Lde/telekom/epub/business/TransferHandle;",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Ljava/lang/Boolean;",
            ">;)",
            "Lio/reactivex/rxjava3/core/Completable;"
        }
    .end annotation

    const-string v0, "httpTransferManager"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo p1, "task"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "auth"

    invoke-static {p3, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 601
    new-instance p1, Lde/telekom/epub/business/-$$Lambda$Upload$ebH2rTY7Qm4yMmvLlKKqtsw15KI;

    invoke-direct {p1, p2}, Lde/telekom/epub/business/-$$Lambda$Upload$ebH2rTY7Qm4yMmvLlKKqtsw15KI;-><init>(Lde/telekom/epub/business/TransferHandle;)V

    invoke-virtual {p3, p1}, Lio/reactivex/rxjava3/core/Observable;->flatMapCompletable(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Completable;

    move-result-object p1

    .line 603
    new-instance p3, Lde/telekom/epub/business/-$$Lambda$Upload$82H90D0St97uFGs_yN3kC8GyU1g;

    invoke-direct {p3, p2}, Lde/telekom/epub/business/-$$Lambda$Upload$82H90D0St97uFGs_yN3kC8GyU1g;-><init>(Lde/telekom/epub/business/TransferHandle;)V

    invoke-virtual {p1, p3}, Lio/reactivex/rxjava3/core/Completable;->doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Completable;

    move-result-object p1

    const-string p2, "auth.flatMapCompletable \u2026p(it, task.deliverable) }"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method
