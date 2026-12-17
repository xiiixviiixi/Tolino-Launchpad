.class final Lde/telekom/epub/business/Download;
.super Ljava/lang/Object;
.source "DeliverableTransferManager.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/Download$WhenMappings;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000j\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010%\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0007\u0008\u00c2\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0002J \u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000eH\u0002JH\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u000e2\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00172\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u001a2\u0006\u0010\u0005\u001a\u00020\u0006H\u0002J\u0016\u0010\u001c\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u001d2\u0006\u0010\u0005\u001a\u00020\u0006H\u0002J$\u0010\u001e\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\u001f2\u0006\u0010 \u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0017H\u0002J\u0010\u0010!\u001a\u00020\u001a2\u0006\u0010\u0005\u001a\u00020\u0006H\u0002J\u0010\u0010\"\u001a\u00020\u001a2\u0006\u0010\u0005\u001a\u00020\u0006H\u0002J \u0010#\u001a\u00020\u00042\u0006\u0010$\u001a\u00020\u000e2\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010%\u001a\u00020&H\u0002J \u0010\'\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010(\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000eH\u0002J$\u0010)\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00142\u000c\u0010*\u001a\u0008\u0012\u0004\u0012\u00020\u00170\u001dJ\u0018\u0010+\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010,\u001a\u00020\u000eH\u0002\u00a8\u0006-"
    }
    d2 = {
        "Lde/telekom/epub/business/Download;",
        "",
        "()V",
        "cleanup",
        "",
        "deliverable",
        "Lde/telekom/epub/business/beans/BeanDeliverable;",
        "convertToDownloadDbEntity",
        "Lde/telekom/epub/persistence/db/DownloadInfo;",
        "netDownloadInfo",
        "Lde/telekom/epub/business/rxnet/inventory/DownloadModels$NetDownloadInfo;",
        "deliverableId",
        "",
        "uuid",
        "",
        "downloadFile",
        "Lio/reactivex/rxjava3/core/Completable;",
        "httpTransferManager",
        "Lde/telekom/epub/business/HttpTransferManager;",
        "task",
        "Lde/telekom/epub/business/TransferHandle;",
        "url",
        "isAuthRequired",
        "",
        "isLcpFile",
        "tempTargetPath",
        "Ljava/io/File;",
        "resultPath",
        "fetchDownloadInfoFlow",
        "Lio/reactivex/rxjava3/core/Observable;",
        "genHeaders",
        "",
        "isAuthorisationRequested",
        "getTargetFilePath",
        "getTempPath",
        "handleLcp",
        "newPath",
        "contentValues",
        "Landroid/content/ContentValues;",
        "persistDownloadInfo",
        "primaryKey",
        "start",
        "auth",
        "updateDatabase",
        "path",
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
.field public static final INSTANCE:Lde/telekom/epub/business/Download;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/business/Download;

    invoke-direct {v0}, Lde/telekom/epub/business/Download;-><init>()V

    sput-object v0, Lde/telekom/epub/business/Download;->INSTANCE:Lde/telekom/epub/business/Download;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final cleanup(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 2

    .line 292
    invoke-direct {p0, p1}, Lde/telekom/epub/business/Download;->getTargetFilePath(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    .line 295
    invoke-virtual {p1, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setContentPath(Ljava/lang/String;)V

    .line 297
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 298
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_0
    return-void
.end method

.method private final convertToDownloadDbEntity(Lde/telekom/epub/business/rxnet/inventory/DownloadModels$NetDownloadInfo;JLjava/lang/String;)Lde/telekom/epub/persistence/db/DownloadInfo;
    .locals 1

    .line 150
    new-instance v0, Lde/telekom/epub/persistence/db/DownloadInfo;

    invoke-direct {v0}, Lde/telekom/epub/persistence/db/DownloadInfo;-><init>()V

    .line 151
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {v0, p2}, Lde/telekom/epub/persistence/db/DownloadInfo;->setDeliverableId(Ljava/lang/Long;)V

    .line 152
    invoke-virtual {v0, p4}, Lde/telekom/epub/persistence/db/DownloadInfo;->setUuid(Ljava/lang/String;)V

    .line 153
    invoke-virtual {p1}, Lde/telekom/epub/business/rxnet/inventory/DownloadModels$NetDownloadInfo;->getContentUrl()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lde/telekom/epub/persistence/db/DownloadInfo;->setContentUrl(Ljava/lang/String;)V

    .line 154
    invoke-virtual {p1}, Lde/telekom/epub/business/rxnet/inventory/DownloadModels$NetDownloadInfo;->getFileSize()J

    move-result-wide p2

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {v0, p2}, Lde/telekom/epub/persistence/db/DownloadInfo;->setFileSize(Ljava/lang/Long;)V

    .line 155
    invoke-virtual {p1}, Lde/telekom/epub/business/rxnet/inventory/DownloadModels$NetDownloadInfo;->getLocation()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lde/telekom/epub/persistence/db/DownloadInfo;->setLocation(Ljava/lang/String;)V

    .line 156
    invoke-virtual {p1}, Lde/telekom/epub/business/rxnet/inventory/DownloadModels$NetDownloadInfo;->getFormat()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lde/telekom/epub/persistence/db/DownloadInfo;->setFormat(Ljava/lang/String;)V

    .line 157
    invoke-virtual {p1}, Lde/telekom/epub/business/rxnet/inventory/DownloadModels$NetDownloadInfo;->getTrackNo()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p2}, Lde/telekom/epub/persistence/db/DownloadInfo;->setTrackNo(Ljava/lang/Integer;)V

    .line 158
    invoke-virtual {p1}, Lde/telekom/epub/business/rxnet/inventory/DownloadModels$NetDownloadInfo;->getEncryptionInfo()Lde/telekom/epub/business/rxnet/inventory/DownloadModels$EncryptionInfo;

    move-result-object p2

    const/4 p3, 0x0

    if-nez p2, :cond_0

    move-object p2, p3

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lde/telekom/epub/business/rxnet/inventory/DownloadModels$EncryptionInfo;->getEncryptionType()Ljava/lang/String;

    move-result-object p2

    :goto_0
    invoke-virtual {v0, p2}, Lde/telekom/epub/persistence/db/DownloadInfo;->setEncryptionType(Ljava/lang/String;)V

    .line 159
    invoke-virtual {p1}, Lde/telekom/epub/business/rxnet/inventory/DownloadModels$NetDownloadInfo;->getEncryptionInfo()Lde/telekom/epub/business/rxnet/inventory/DownloadModels$EncryptionInfo;

    move-result-object p2

    if-nez p2, :cond_1

    move-object p2, p3

    goto :goto_1

    :cond_1
    invoke-virtual {p2}, Lde/telekom/epub/business/rxnet/inventory/DownloadModels$EncryptionInfo;->getEncryptionKey()Ljava/lang/String;

    move-result-object p2

    :goto_1
    invoke-virtual {v0, p2}, Lde/telekom/epub/persistence/db/DownloadInfo;->setEncryptionKey(Ljava/lang/String;)V

    .line 160
    invoke-virtual {p1}, Lde/telekom/epub/business/rxnet/inventory/DownloadModels$NetDownloadInfo;->getEncryptionInfo()Lde/telekom/epub/business/rxnet/inventory/DownloadModels$EncryptionInfo;

    move-result-object p2

    if-nez p2, :cond_2

    move-object p2, p3

    goto :goto_2

    :cond_2
    invoke-virtual {p2}, Lde/telekom/epub/business/rxnet/inventory/DownloadModels$EncryptionInfo;->getInitializationVector()Ljava/lang/String;

    move-result-object p2

    :goto_2
    invoke-virtual {v0, p2}, Lde/telekom/epub/persistence/db/DownloadInfo;->setInitializationVector(Ljava/lang/String;)V

    .line 161
    invoke-virtual {p1}, Lde/telekom/epub/business/rxnet/inventory/DownloadModels$NetDownloadInfo;->getEncryptionInfo()Lde/telekom/epub/business/rxnet/inventory/DownloadModels$EncryptionInfo;

    move-result-object p2

    if-nez p2, :cond_3

    move-object p2, p3

    goto :goto_3

    :cond_3
    invoke-virtual {p2}, Lde/telekom/epub/business/rxnet/inventory/DownloadModels$EncryptionInfo;->getAlgorithm()Ljava/lang/String;

    move-result-object p2

    :goto_3
    invoke-virtual {v0, p2}, Lde/telekom/epub/persistence/db/DownloadInfo;->setAlgorithm(Ljava/lang/String;)V

    .line 162
    invoke-virtual {p1}, Lde/telekom/epub/business/rxnet/inventory/DownloadModels$NetDownloadInfo;->getEncryptionInfo()Lde/telekom/epub/business/rxnet/inventory/DownloadModels$EncryptionInfo;

    move-result-object p1

    if-nez p1, :cond_4

    goto :goto_4

    :cond_4
    invoke-virtual {p1}, Lde/telekom/epub/business/rxnet/inventory/DownloadModels$EncryptionInfo;->getDrmKeys()Ljava/util/Map;

    move-result-object p3

    :goto_4
    invoke-virtual {v0, p3}, Lde/telekom/epub/persistence/db/DownloadInfo;->setDrmKeys(Ljava/util/Map;)V

    return-object v0
.end method

.method private final downloadFile(Lde/telekom/epub/business/HttpTransferManager;Lde/telekom/epub/business/TransferHandle;Ljava/lang/String;ZZLjava/io/File;Ljava/io/File;Lde/telekom/epub/business/beans/BeanDeliverable;)Lio/reactivex/rxjava3/core/Completable;
    .locals 0

    .line 204
    invoke-direct {p0, p4, p5}, Lde/telekom/epub/business/Download;->genHeaders(ZZ)Ljava/util/Map;

    move-result-object p4

    .line 205
    invoke-static {p4}, Lokhttp3/Headers;->of(Ljava/util/Map;)Lokhttp3/Headers;

    move-result-object p4

    const-string p5, "headers"

    .line 207
    invoke-static {p4, p5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Lde/telekom/epub/business/TransferHandle;->getPriority()Z

    move-result p5

    invoke-virtual {p1, p3, p6, p4, p5}, Lde/telekom/epub/business/HttpTransferManager;->addDownload(Ljava/lang/String;Ljava/io/File;Lokhttp3/Headers;Z)Lde/telekom/epub/business/HttpTransferHandle;

    move-result-object p3

    .line 209
    invoke-virtual {p2}, Lde/telekom/epub/business/TransferHandle;->getPriority()Z

    move-result p4

    if-eqz p4, :cond_0

    .line 210
    invoke-virtual {p1}, Lde/telekom/epub/business/HttpTransferManager;->cancelNonPriority()V

    .line 213
    :cond_0
    invoke-virtual {p3}, Lde/telekom/epub/business/HttpTransferHandle;->getProgress()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object p1

    new-instance p4, Lde/telekom/epub/business/-$$Lambda$Download$MQ5gSW7gAmelinXejaCl-uu4a2Q;

    invoke-direct {p4, p2}, Lde/telekom/epub/business/-$$Lambda$Download$MQ5gSW7gAmelinXejaCl-uu4a2Q;-><init>(Lde/telekom/epub/business/TransferHandle;)V

    invoke-virtual {p1, p4}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->doOnNext(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 222
    new-instance p4, Lde/telekom/epub/business/-$$Lambda$Download$TxTwzoAKs2P2NVW3hrr38_OZa_M;

    invoke-direct {p4, p6, p7, p8, p2}, Lde/telekom/epub/business/-$$Lambda$Download$TxTwzoAKs2P2NVW3hrr38_OZa_M;-><init>(Ljava/io/File;Ljava/io/File;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/TransferHandle;)V

    invoke-virtual {p1, p4}, Lio/reactivex/rxjava3/core/Observable;->doOnComplete(Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 233
    new-instance p2, Lde/telekom/epub/business/-$$Lambda$Download$AIXZfmUJ7JQHZdrPc9hVW-aNuQo;

    invoke-direct {p2, p3}, Lde/telekom/epub/business/-$$Lambda$Download$AIXZfmUJ7JQHZdrPc9hVW-aNuQo;-><init>(Lde/telekom/epub/business/HttpTransferHandle;)V

    invoke-virtual {p1, p2}, Lio/reactivex/rxjava3/core/Observable;->doOnDispose(Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 234
    invoke-virtual {p1}, Lio/reactivex/rxjava3/core/Observable;->ignoreElements()Lio/reactivex/rxjava3/core/Completable;

    move-result-object p1

    const-string p2, "handle.progress.doOnNext\u2026        .ignoreElements()"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method private static final downloadFile$lambda-2(Lde/telekom/epub/business/TransferHandle;Lde/telekom/epub/business/TransferProgress;)V
    .locals 6

    const-string v0, "$task"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 214
    invoke-virtual {p0}, Lde/telekom/epub/business/TransferHandle;->getSubject()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object v0

    .line 215
    new-instance v1, Lde/telekom/epub/business/DeliverableTransferProgress;

    .line 216
    invoke-virtual {p0}, Lde/telekom/epub/business/TransferHandle;->getDeliverable()Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p0

    .line 217
    invoke-virtual {p1}, Lde/telekom/epub/business/TransferProgress;->getBytesTransferred()J

    move-result-wide v2

    long-to-int v3, v2

    .line 218
    invoke-virtual {p1}, Lde/telekom/epub/business/TransferProgress;->getBytesTotal()J

    move-result-wide v4

    long-to-int p1, v4

    .line 215
    invoke-direct {v1, p0, v3, p1}, Lde/telekom/epub/business/DeliverableTransferProgress;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;II)V

    .line 214
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->onNext(Ljava/lang/Object;)V

    return-void
.end method

.method private static final downloadFile$lambda-3(Ljava/io/File;Ljava/io/File;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/TransferHandle;)V
    .locals 4

    const-string v0, "$tempTargetPath"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$resultPath"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$deliverable"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$task"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 223
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Moving "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v3}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 224
    invoke-virtual {p0, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 225
    sget-object p0, Lde/telekom/epub/business/Download;->INSTANCE:Lde/telekom/epub/business/Download;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const-string v0, "resultPath.absolutePath"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p2, p1}, Lde/telekom/epub/business/Download;->updateDatabase(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;)V

    .line 226
    sget-object p0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    .line 228
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object v0

    aput-object v0, p1, v2

    .line 229
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    aput-object p2, p1, v0

    const-string p2, "Downloaded deliverable: id = %s, title = %s"

    .line 226
    invoke-virtual {p0, p2, p1}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 231
    invoke-virtual {p3}, Lde/telekom/epub/business/TransferHandle;->getSubject()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object p0

    invoke-virtual {p0}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->onComplete()V

    return-void
.end method

.method private static final downloadFile$lambda-4(Lde/telekom/epub/business/HttpTransferHandle;)V
    .locals 1

    const-string v0, "$handle"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 233
    invoke-virtual {p0}, Lde/telekom/epub/business/HttpTransferHandle;->abort()V

    return-void
.end method

.method private final fetchDownloadInfoFlow(Lde/telekom/epub/business/beans/BeanDeliverable;)Lio/reactivex/rxjava3/core/Observable;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ")",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Lde/telekom/epub/persistence/db/DownloadInfo;",
            ">;"
        }
    .end annotation

    .line 94
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    const-string v2, "just(downloadInfo)"

    if-ne v0, v1, :cond_0

    .line 95
    new-instance v0, Lde/telekom/epub/persistence/db/DownloadInfo;

    invoke-direct {v0}, Lde/telekom/epub/persistence/db/DownloadInfo;-><init>()V

    .line 96
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->getEpubDownloadLink(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lde/telekom/epub/persistence/db/DownloadInfo;->setContentUrl(Ljava/lang/String;)V

    .line 97
    invoke-static {v0}, Lio/reactivex/rxjava3/core/Observable;->just(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    .line 98
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentPreview()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 99
    new-instance v0, Lde/telekom/epub/persistence/db/DownloadInfo;

    invoke-direct {v0}, Lde/telekom/epub/persistence/db/DownloadInfo;-><init>()V

    .line 100
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPreviewUrl()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lde/telekom/epub/persistence/db/DownloadInfo;->setContentUrl(Ljava/lang/String;)V

    .line 101
    invoke-static {v0}, Lio/reactivex/rxjava3/core/Observable;->just(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    .line 103
    :cond_1
    invoke-static {p1}, Lde/telekom/epub/business/rxnet/inventory/InventoryApiClient;->getDownloadInfo(Lde/telekom/epub/business/beans/BeanDeliverable;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/-$$Lambda$Download$6Oy-1SUepgBoC6hncyCmUVFHkcM;->INSTANCE:Lde/telekom/epub/business/-$$Lambda$Download$6Oy-1SUepgBoC6hncyCmUVFHkcM;

    .line 104
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->doOnNext(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 107
    new-instance v1, Lde/telekom/epub/business/-$$Lambda$Download$kvPQb4ImuXey8ZBIH2TTXdNGB-o;

    invoke-direct {v1, p1}, Lde/telekom/epub/business/-$$Lambda$Download$kvPQb4ImuXey8ZBIH2TTXdNGB-o;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    const-string v0, "getDownloadInfo(delivera\u2026rable.uuid)\n            }"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method private static final fetchDownloadInfoFlow$lambda-0(Lretrofit2/Response;)V
    .locals 1

    .line 105
    invoke-virtual {p0}, Lretrofit2/Response;->raw()Lokhttp3/Response;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Response;->request()Lokhttp3/Request;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/HttpUrl;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lretrofit2/Response;->code()I

    move-result p0

    invoke-static {v0, p0}, Lde/telekom/epub/business/http/HttpUtils;->checkServerResponseRx(Ljava/lang/String;I)V

    return-void
.end method

.method private static final fetchDownloadInfoFlow$lambda-1(Lde/telekom/epub/business/beans/BeanDeliverable;Lretrofit2/Response;)Lde/telekom/epub/persistence/db/DownloadInfo;
    .locals 4

    const-string v0, "$deliverable"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 108
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    const-string v1, "downloadInfo v1 "

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->stringPlus(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 109
    sget-object v0, Lde/telekom/epub/business/Download;->INSTANCE:Lde/telekom/epub/business/Download;

    invoke-virtual {p1}, Lretrofit2/Response;->body()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v1, "downloadInfo.body()!!"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lde/telekom/epub/business/rxnet/inventory/DownloadModels$NetDownloadInfo;

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getUuid()Ljava/lang/String;

    move-result-object p0

    const-string v3, "deliverable.uuid"

    invoke-static {p0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, p1, v1, v2, p0}, Lde/telekom/epub/business/Download;->persistDownloadInfo(Lde/telekom/epub/business/rxnet/inventory/DownloadModels$NetDownloadInfo;JLjava/lang/String;)Lde/telekom/epub/persistence/db/DownloadInfo;

    move-result-object p0

    return-object p0
.end method

.method private final genHeaders(ZZ)Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZ)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 170
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    if-eqz p1, :cond_1

    .line 173
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object p1

    .line 174
    invoke-virtual {p1}, Lde/telekom/epub/business/TokenManager;->isAuthenticated()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 177
    invoke-virtual {p1}, Lde/telekom/epub/business/TokenManager;->getAccessToken()Ljava/lang/String;

    move-result-object p1

    const-string v1, "securityToken"

    .line 178
    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v1, "t_auth_token"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    invoke-static {}, Lde/telekom/epub/application/Globals;->getUniqueDeviceId()Ljava/lang/String;

    move-result-object p1

    const-string v1, "getUniqueDeviceId()"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "hardware_id"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 182
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p1

    .line 183
    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getResellerIdStringValue()Ljava/lang/String;

    move-result-object p1

    const-string v1, "getInstance()\n          \u2026   .resellerIdStringValue"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "m_id"

    .line 181
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 175
    :cond_0
    new-instance p1, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;

    invoke-direct {p1}, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;-><init>()V

    throw p1

    :cond_1
    :goto_0
    if-eqz p2, :cond_2

    const-string p1, "Accept"

    const-string p2, "application/json"

    .line 187
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    return-object v0
.end method

.method private final getTargetFilePath(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/io/File;
    .locals 5

    .line 58
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 59
    sget-object v1, Lde/telekom/epub/business/Download$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Lde/telekom/epub/business/types/DocumentType;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_4

    const/4 v2, 0x2

    if-eq v1, v2, :cond_3

    const/4 v2, 0x3

    const-string v3, "getRecommendedStorageDir\u2026pe.DOCUMENT).absolutePath"

    if-eq v1, v2, :cond_2

    const/4 v2, 0x4

    if-eq v1, v2, :cond_1

    const/4 v2, 0x5

    if-ne v1, v2, :cond_0

    .line 64
    sget-object v1, Lde/telekom/epub/utils/SDCardChecker$StorageType;->DOCUMENT:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    invoke-static {v1}, Lde/telekom/epub/utils/SDCardChecker;->getRecommendedStorageDirectoryPath(Lde/telekom/epub/utils/SDCardChecker$StorageType;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    .line 63
    :cond_1
    sget-object v1, Lde/telekom/epub/utils/SDCardChecker$StorageType;->TXT:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    invoke-static {v1}, Lde/telekom/epub/utils/SDCardChecker;->getRecommendedStorageDirectoryPath(Lde/telekom/epub/utils/SDCardChecker$StorageType;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "getRecommendedStorageDir\u2026ageType.TXT).absolutePath"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    .line 62
    :cond_2
    sget-object v1, Lde/telekom/epub/utils/SDCardChecker$StorageType;->DOCUMENT:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    invoke-static {v1}, Lde/telekom/epub/utils/SDCardChecker;->getRecommendedStorageDirectoryPath(Lde/telekom/epub/utils/SDCardChecker$StorageType;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    .line 61
    :cond_3
    sget-object v1, Lde/telekom/epub/utils/SDCardChecker$StorageType;->EPUB:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    invoke-static {v1}, Lde/telekom/epub/utils/SDCardChecker;->getRecommendedStorageDirectoryPath(Lde/telekom/epub/utils/SDCardChecker$StorageType;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "getRecommendedStorageDir\u2026geType.EPUB).absolutePath"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    .line 60
    :cond_4
    sget-object v1, Lde/telekom/epub/utils/SDCardChecker$StorageType;->PDF:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    invoke-static {v1}, Lde/telekom/epub/utils/SDCardChecker;->getRecommendedStorageDirectoryPath(Lde/telekom/epub/utils/SDCardChecker$StorageType;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "getRecommendedStorageDir\u2026ageType.PDF).absolutePath"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 67
    :goto_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v2

    sget-object v3, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    const/16 v4, 0x2e

    if-ne v2, v3, :cond_5

    .line 69
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableIdSanitized()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sget-object p1, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {p1}, Lde/telekom/epub/business/types/DocumentType;->getFileExt()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 71
    :cond_5
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableIdSanitized()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lde/telekom/epub/business/types/DocumentType;->getFileExt()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v2

    :goto_1
    return-object v0
.end method

.method private final getTempPath(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/io/File;
    .locals 9

    .line 78
    invoke-direct {p0, p1}, Lde/telekom/epub/business/Download;->getTargetFilePath(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/io/File;

    move-result-object v0

    .line 80
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 82
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object p1

    sget-object v2, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    if-ne p1, v2, :cond_0

    .line 83
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v2, "targetPath.name"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v3, p1

    check-cast v3, Ljava/lang/CharSequence;

    const/16 v4, 0x2e

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x6

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlin/text/StringsKt;->lastIndexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result p1

    .line 84
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    const-string v0, "(this as java.lang.Strin\u2026ing(startIndex, endIndex)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "epub"

    .line 85
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->stringPlus(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 87
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    .line 90
    :goto_0
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v3, 0x2e

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ".tmp"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private final handleLcp(Ljava/lang/String;Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/content/ContentValues;)V
    .locals 4

    .line 274
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/utils/LcpRustDecryptor;->injectLicenseNative(Ljava/lang/String;Ljava/lang/String;)V

    .line 275
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->getExpireDateAsLong(Ljava/lang/String;)J

    move-result-wide v0

    .line 276
    sget-object v2, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v2}, Lde/telekom/epub/business/types/DocumentType;->toInt()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "contentFormat"

    invoke-virtual {p3, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 277
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "loanExpirationDate"

    invoke-virtual {p3, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 279
    new-instance p3, Ljava/io/File;

    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3}, Ljava/io/File;->delete()Z

    .line 280
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v2

    .line 282
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p3

    invoke-virtual {p3, v2, v3}, Lde/telekom/epub/persistence/db/DbHelper;->deleteDeliverable(J)I

    .line 285
    new-instance p3, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {p3, p1, v2, v2, v3}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;-><init>(Ljava/lang/String;ZZLde/telekom/epub/business/beans/BeanDeliverable;)V

    invoke-virtual {p3}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->executeCommand()Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p1

    const-string p3, "CommandAddEdataLocally(n\u2026e, null).executeCommand()"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 286
    invoke-virtual {p2, p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->updateValuesTo(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 287
    invoke-virtual {p2, v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setLoanExpirationDate(J)V

    return-void
.end method

.method public static synthetic lambda$6Oy-1SUepgBoC6hncyCmUVFHkcM(Lretrofit2/Response;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/business/Download;->fetchDownloadInfoFlow$lambda-0(Lretrofit2/Response;)V

    return-void
.end method

.method public static synthetic lambda$8lQ1wLDfIMYeFOXedwgM_FsrGis(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/business/Download;->start$lambda-7(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$AIXZfmUJ7JQHZdrPc9hVW-aNuQo(Lde/telekom/epub/business/HttpTransferHandle;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/business/Download;->downloadFile$lambda-4(Lde/telekom/epub/business/HttpTransferHandle;)V

    return-void
.end method

.method public static synthetic lambda$MQ5gSW7gAmelinXejaCl-uu4a2Q(Lde/telekom/epub/business/TransferHandle;Lde/telekom/epub/business/TransferProgress;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/business/Download;->downloadFile$lambda-2(Lde/telekom/epub/business/TransferHandle;Lde/telekom/epub/business/TransferProgress;)V

    return-void
.end method

.method public static synthetic lambda$TxTwzoAKs2P2NVW3hrr38_OZa_M(Ljava/io/File;Ljava/io/File;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/TransferHandle;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lde/telekom/epub/business/Download;->downloadFile$lambda-3(Ljava/io/File;Ljava/io/File;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/TransferHandle;)V

    return-void
.end method

.method public static synthetic lambda$clA5DlcR7QQg97KBqDJmPeIjCOE(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/business/Download;->start$lambda-5(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$f9TxCRMqr_J1bVrDhhiVBfNykLM(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/io/File;Ljava/io/File;Lde/telekom/epub/business/HttpTransferManager;Lde/telekom/epub/business/TransferHandle;Lde/telekom/epub/persistence/db/DownloadInfo;)Lio/reactivex/rxjava3/core/CompletableSource;
    .locals 0

    invoke-static/range {p0 .. p5}, Lde/telekom/epub/business/Download;->start$lambda-6(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/io/File;Ljava/io/File;Lde/telekom/epub/business/HttpTransferManager;Lde/telekom/epub/business/TransferHandle;Lde/telekom/epub/persistence/db/DownloadInfo;)Lio/reactivex/rxjava3/core/CompletableSource;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$kvPQb4ImuXey8ZBIH2TTXdNGB-o(Lde/telekom/epub/business/beans/BeanDeliverable;Lretrofit2/Response;)Lde/telekom/epub/persistence/db/DownloadInfo;
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/business/Download;->fetchDownloadInfoFlow$lambda-1(Lde/telekom/epub/business/beans/BeanDeliverable;Lretrofit2/Response;)Lde/telekom/epub/persistence/db/DownloadInfo;

    move-result-object p0

    return-object p0
.end method

.method private final persistDownloadInfo(Lde/telekom/epub/business/rxnet/inventory/DownloadModels$NetDownloadInfo;JLjava/lang/String;)Lde/telekom/epub/persistence/db/DownloadInfo;
    .locals 18

    .line 118
    invoke-direct/range {p0 .. p4}, Lde/telekom/epub/business/Download;->convertToDownloadDbEntity(Lde/telekom/epub/business/rxnet/inventory/DownloadModels$NetDownloadInfo;JLjava/lang/String;)Lde/telekom/epub/persistence/db/DownloadInfo;

    move-result-object v0

    .line 119
    invoke-static {}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getInstance()Lde/telekom/epub/persistence/db/RoomDbHelper;

    move-result-object v1

    .line 120
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DownloadInfo;->getUuid()Ljava/lang/String;

    move-result-object v2

    const-string v3, "dbDownloadInfo.uuid"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const-string v3, "dbDownloadInfo.deliverableId"

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getDownloadInfoDao()Lde/telekom/epub/persistence/db/DownloadInfoDao;

    move-result-object v2

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DownloadInfo;->getUuid()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Lde/telekom/epub/persistence/db/DownloadInfoDao;->doesEntryExistUuid(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 121
    :cond_1
    invoke-virtual {v1}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getDownloadInfoDao()Lde/telekom/epub/persistence/db/DownloadInfoDao;

    move-result-object v2

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DownloadInfo;->getDeliverableId()Ljava/lang/Long;

    move-result-object v4

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    invoke-interface {v2, v4, v5}, Lde/telekom/epub/persistence/db/DownloadInfoDao;->doesEntryExist(J)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 123
    :cond_2
    invoke-virtual {v1}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getDownloadInfoDao()Lde/telekom/epub/persistence/db/DownloadInfoDao;

    move-result-object v4

    .line 124
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DownloadInfo;->getUuid()Ljava/lang/String;

    move-result-object v5

    .line 125
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DownloadInfo;->getDeliverableId()Ljava/lang/Long;

    move-result-object v1

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    .line 126
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DownloadInfo;->getContentUrl()Ljava/lang/String;

    move-result-object v8

    .line 127
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DownloadInfo;->getFileSize()Ljava/lang/Long;

    move-result-object v9

    .line 128
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DownloadInfo;->getLocation()Ljava/lang/String;

    move-result-object v10

    .line 129
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DownloadInfo;->getFormat()Ljava/lang/String;

    move-result-object v11

    .line 130
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DownloadInfo;->getTrackNo()Ljava/lang/Integer;

    move-result-object v12

    .line 131
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DownloadInfo;->getEncryptionType()Ljava/lang/String;

    move-result-object v13

    .line 132
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DownloadInfo;->getEncryptionKey()Ljava/lang/String;

    move-result-object v14

    .line 133
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DownloadInfo;->getInitializationVector()Ljava/lang/String;

    move-result-object v15

    .line 134
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DownloadInfo;->getAlgorithm()Ljava/lang/String;

    move-result-object v16

    .line 135
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DownloadInfo;->getDrmKeys()Ljava/util/Map;

    move-result-object v17

    .line 123
    invoke-interface/range {v4 .. v17}, Lde/telekom/epub/persistence/db/DownloadInfoDao;->updateAllFields(Ljava/lang/String;JLjava/lang/String;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_1

    .line 139
    :cond_3
    invoke-virtual {v1}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getDownloadInfoDao()Lde/telekom/epub/persistence/db/DownloadInfoDao;

    move-result-object v1

    invoke-interface {v1, v0}, Lde/telekom/epub/persistence/db/DownloadInfoDao;->insert(Lde/telekom/epub/persistence/db/DownloadInfo;)V

    :goto_1
    return-object v0
.end method

.method private static final start$lambda-5(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0

    const-string p1, "$deliverable"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 312
    sget-object p1, Lde/telekom/epub/business/Download;->INSTANCE:Lde/telekom/epub/business/Download;

    invoke-direct {p1, p0}, Lde/telekom/epub/business/Download;->fetchDownloadInfoFlow(Lde/telekom/epub/business/beans/BeanDeliverable;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    check-cast p0, Lio/reactivex/rxjava3/core/ObservableSource;

    return-object p0
.end method

.method private static final start$lambda-6(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/io/File;Ljava/io/File;Lde/telekom/epub/business/HttpTransferManager;Lde/telekom/epub/business/TransferHandle;Lde/telekom/epub/persistence/db/DownloadInfo;)Lio/reactivex/rxjava3/core/CompletableSource;
    .locals 10

    const-string v0, "$deliverable"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$tempTargetPath"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$resultPath"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$httpTransferManager"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$task"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 314
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Downloading "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " to "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " then moving to "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Object;

    invoke-virtual {v0, v3, v5}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 318
    invoke-virtual {p5}, Lde/telekom/epub/persistence/db/DownloadInfo;->getLocation()Ljava/lang/String;

    move-result-object v0

    const-string v3, "bosh"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    .line 321
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v0

    sget-object v3, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    if-ne v0, v3, :cond_0

    const/4 v0, 0x1

    const/4 v9, 0x1

    goto :goto_0

    :cond_0
    const/4 v9, 0x0

    .line 323
    :goto_0
    sget-object v0, Lde/telekom/epub/business/Download;->INSTANCE:Lde/telekom/epub/business/Download;

    .line 326
    invoke-virtual {p5}, Lde/telekom/epub/persistence/db/DownloadInfo;->getContentUrl()Ljava/lang/String;

    move-result-object v3

    const-string v4, "downloadInfo.contentUrl"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v1, p3

    move-object v2, p4

    move v4, v5

    move v5, v9

    move-object v6, p1

    move-object v7, p2

    move-object v8, p0

    .line 323
    invoke-direct/range {v0 .. v8}, Lde/telekom/epub/business/Download;->downloadFile(Lde/telekom/epub/business/HttpTransferManager;Lde/telekom/epub/business/TransferHandle;Ljava/lang/String;ZZLjava/io/File;Ljava/io/File;Lde/telekom/epub/business/beans/BeanDeliverable;)Lio/reactivex/rxjava3/core/Completable;

    move-result-object v0

    check-cast v0, Lio/reactivex/rxjava3/core/CompletableSource;

    return-object v0
.end method

.method private static final start$lambda-7(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/Throwable;)V
    .locals 3

    const-string v0, "$deliverable"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 335
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "Error during deliverable transfer"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Forest;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 336
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 337
    sget-object p1, Lde/telekom/epub/business/Download;->INSTANCE:Lde/telekom/epub/business/Download;

    invoke-direct {p1, p0}, Lde/telekom/epub/business/Download;->cleanup(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method private final updateDatabase(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;)V
    .locals 5

    .line 241
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 243
    sget-object p1, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Object;

    const-string v0, "Deliverable has invalid primary key, aborting"

    invoke-virtual {p1, v0, p2}, Ltimber/log/Timber$Forest;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 247
    :cond_0
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 249
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v3

    sget-object v4, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    if-ne v3, v4, :cond_1

    .line 250
    invoke-direct {p0, p2, p1, v2}, Lde/telekom/epub/business/Download;->handleLcp(Ljava/lang/String;Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/content/ContentValues;)V

    .line 251
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v0

    .line 254
    :cond_1
    invoke-virtual {p1, p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->setContentPath(Ljava/lang/String;)V

    const-string p1, "contentPath"

    .line 255
    invoke-virtual {v2, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 262
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p1

    .line 263
    invoke-virtual {p1, v2, v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->updateDeliverable(Landroid/content/ContentValues;J)I

    move-result p1

    if-lez p1, :cond_2

    return-void

    .line 265
    :cond_2
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Failed to update deliverable in database"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final start(Lde/telekom/epub/business/HttpTransferManager;Lde/telekom/epub/business/TransferHandle;Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Completable;
    .locals 8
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

    const-string/jumbo v0, "task"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "auth"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 308
    invoke-virtual {p2}, Lde/telekom/epub/business/TransferHandle;->getDeliverable()Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    .line 309
    invoke-direct {p0, v0}, Lde/telekom/epub/business/Download;->getTempPath(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/io/File;

    move-result-object v3

    .line 310
    invoke-direct {p0, v0}, Lde/telekom/epub/business/Download;->getTargetFilePath(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/io/File;

    move-result-object v4

    .line 312
    new-instance v1, Lde/telekom/epub/business/-$$Lambda$Download$clA5DlcR7QQg97KBqDJmPeIjCOE;

    invoke-direct {v1, v0}, Lde/telekom/epub/business/-$$Lambda$Download$clA5DlcR7QQg97KBqDJmPeIjCOE;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    invoke-virtual {p3, v1}, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p3

    .line 313
    new-instance v7, Lde/telekom/epub/business/-$$Lambda$Download$f9TxCRMqr_J1bVrDhhiVBfNykLM;

    move-object v1, v7

    move-object v2, v0

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/business/-$$Lambda$Download$f9TxCRMqr_J1bVrDhhiVBfNykLM;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/io/File;Ljava/io/File;Lde/telekom/epub/business/HttpTransferManager;Lde/telekom/epub/business/TransferHandle;)V

    invoke-virtual {p3, v7}, Lio/reactivex/rxjava3/core/Observable;->flatMapCompletable(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Completable;

    move-result-object p1

    .line 334
    new-instance p2, Lde/telekom/epub/business/-$$Lambda$Download$8lQ1wLDfIMYeFOXedwgM_FsrGis;

    invoke-direct {p2, v0}, Lde/telekom/epub/business/-$$Lambda$Download$8lQ1wLDfIMYeFOXedwgM_FsrGis;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    invoke-virtual {p1, p2}, Lio/reactivex/rxjava3/core/Completable;->doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Completable;

    move-result-object p1

    const-string p2, "auth.flatMap { fetchDown\u2026eliverable)\n            }"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method
