.class public final Lde/telekom/epub/business/BookFileTracker;
.super Ljava/lang/Object;
.source "BookFileTracker.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/BookFileTracker$Event;,
        Lde/telekom/epub/business/BookFileTracker$EventType;,
        Lde/telekom/epub/business/BookFileTracker$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBookFileTracker.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BookFileTracker.kt\nde/telekom/epub/business/BookFileTracker\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,389:1\n764#2:390\n855#2,2:391\n*S KotlinDebug\n*F\n+ 1 BookFileTracker.kt\nde/telekom/epub/business/BookFileTracker\n*L\n335#1:390\n335#1:391,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000Z\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\t\u0018\u00002\u00020\u0001:\u0002\"#B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0006\u0010\u0010\u001a\u00020\u0011J\u0006\u0010\u0012\u001a\u00020\u0013J\u001c\u0010\u0014\u001a\u000e\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u00160\u00152\u0006\u0010\u0017\u001a\u00020\u0018H\u0002J\u0018\u0010\u0019\u001a\u00020\u00162\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u0011H\u0002J\u0018\u0010\u001d\u001a\u00020\u00162\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u0011H\u0002J\u0018\u0010\u001e\u001a\u00020\u00162\u0006\u0010\u001f\u001a\u00020\u00132\u0006\u0010\u001a\u001a\u00020\u001bH\u0002J\u0006\u0010 \u001a\u00020\u0016J\u0006\u0010!\u001a\u00020\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006$"
    }
    d2 = {
        "Lde/telekom/epub/business/BookFileTracker;",
        "",
        "application",
        "Lde/telekom/epub/application/EPubApplication;",
        "(Lde/telekom/epub/application/EPubApplication;)V",
        "disposable",
        "Lio/reactivex/rxjava3/disposables/Disposable;",
        "eventBus",
        "Lio/reactivex/rxjava3/subjects/PublishSubject;",
        "Lde/telekom/epub/business/BookFileTracker$Event;",
        "executor",
        "Lde/telekom/epub/business/CommandQueueExecutor;",
        "fontImporter",
        "Lde/telekom/epub/business/FontImporter;",
        "observer",
        "Lde/telekom/epub/business/RecursiveFileObserver;",
        "finished",
        "",
        "getQueueLen",
        "",
        "makeCallback",
        "Lkotlin/Function1;",
        "",
        "eventType",
        "Lde/telekom/epub/business/BookFileTracker$EventType;",
        "onCreate",
        "path",
        "Ljava/io/File;",
        "isDirectory",
        "onDelete",
        "onEvent",
        "event",
        "start",
        "stop",
        "Event",
        "EventType",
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


# instance fields
.field private final application:Lde/telekom/epub/application/EPubApplication;

.field private final disposable:Lio/reactivex/rxjava3/disposables/Disposable;

.field private eventBus:Lio/reactivex/rxjava3/subjects/PublishSubject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/rxjava3/subjects/PublishSubject<",
            "Lde/telekom/epub/business/BookFileTracker$Event;",
            ">;"
        }
    .end annotation
.end field

.field private final executor:Lde/telekom/epub/business/CommandQueueExecutor;

.field private final fontImporter:Lde/telekom/epub/business/FontImporter;

.field private observer:Lde/telekom/epub/business/RecursiveFileObserver;


# direct methods
.method public constructor <init>(Lde/telekom/epub/application/EPubApplication;)V
    .locals 6

    const-string v0, "application"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 130
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/BookFileTracker;->application:Lde/telekom/epub/application/EPubApplication;

    .line 134
    invoke-static {}, Lio/reactivex/rxjava3/subjects/PublishSubject;->create()Lio/reactivex/rxjava3/subjects/PublishSubject;

    move-result-object p1

    const-string v0, "create()"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lde/telekom/epub/business/BookFileTracker;->eventBus:Lio/reactivex/rxjava3/subjects/PublishSubject;

    .line 136
    new-instance p1, Lde/telekom/epub/business/FontImporter;

    invoke-direct {p1}, Lde/telekom/epub/business/FontImporter;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/BookFileTracker;->fontImporter:Lde/telekom/epub/business/FontImporter;

    .line 137
    new-instance p1, Lde/telekom/epub/business/CommandQueueExecutor;

    new-instance v0, Lde/telekom/epub/business/BookFileTracker$executor$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/BookFileTracker$executor$1;-><init>(Lde/telekom/epub/business/BookFileTracker;)V

    check-cast v0, Lkotlin/jvm/functions/Function1;

    invoke-direct {p1, v0}, Lde/telekom/epub/business/CommandQueueExecutor;-><init>(Lkotlin/jvm/functions/Function1;)V

    iput-object p1, p0, Lde/telekom/epub/business/BookFileTracker;->executor:Lde/telekom/epub/business/CommandQueueExecutor;

    .line 163
    new-instance p1, Lde/telekom/epub/business/RecursiveFileObserver;

    .line 162
    new-instance v0, Lde/telekom/epub/business/BookFileTracker$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/BookFileTracker$1;-><init>(Lde/telekom/epub/business/BookFileTracker;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    const/16 v1, 0x2c8

    .line 163
    invoke-direct {p1, v1, v0}, Lde/telekom/epub/business/RecursiveFileObserver;-><init>(ILkotlin/jvm/functions/Function2;)V

    .line 162
    iput-object p1, p0, Lde/telekom/epub/business/BookFileTracker;->observer:Lde/telekom/epub/business/RecursiveFileObserver;

    .line 165
    sget-object p1, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles;->searchFoldersWithSubdirectories:[Ljava/lang/String;

    const-string v0, "searchFoldersWithSubdirectories"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :cond_0
    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    add-int/lit8 v2, v2, 0x1

    .line 166
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 167
    iget-object v4, p0, Lde/telekom/epub/business/BookFileTracker;->observer:Lde/telekom/epub/business/RecursiveFileObserver;

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Lde/telekom/epub/business/RecursiveFileObserver;->addDirectory(Ljava/io/File;)V

    goto :goto_0

    .line 171
    :cond_1
    sget-object p1, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles;->searchFoldersWithoutSubdirectories:[Ljava/lang/String;

    const-string v0, "searchFoldersWithoutSubdirectories"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    array-length v0, p1

    :cond_2
    :goto_1
    if-ge v1, v0, :cond_3

    aget-object v2, p1, v1

    add-int/lit8 v1, v1, 0x1

    .line 172
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 173
    iget-object v3, p0, Lde/telekom/epub/business/BookFileTracker;->observer:Lde/telekom/epub/business/RecursiveFileObserver;

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lde/telekom/epub/business/RecursiveFileObserver;->addDirectoryNonRecursive(Ljava/io/File;)V

    goto :goto_1

    .line 178
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/business/BookFileTracker;->eventBus:Lio/reactivex/rxjava3/subjects/PublishSubject;

    const-wide/16 v0, 0x5

    .line 179
    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p1, v0, v1, v2}, Lio/reactivex/rxjava3/subjects/PublishSubject;->delay(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 180
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 181
    new-instance v0, Lde/telekom/epub/business/-$$Lambda$BookFileTracker$GSpEp_KlDyburab0A5pnV3t17kY;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/-$$Lambda$BookFileTracker$GSpEp_KlDyburab0A5pnV3t17kY;-><init>(Lde/telekom/epub/business/BookFileTracker;)V

    sget-object v1, Lde/telekom/epub/business/-$$Lambda$BookFileTracker$AKpb-0iMyYs5_7wmLpPcsdu_VsE;->INSTANCE:Lde/telekom/epub/business/-$$Lambda$BookFileTracker$AKpb-0iMyYs5_7wmLpPcsdu_VsE;

    invoke-virtual {p1, v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    const-string v0, "eventBus\n            .de\u2026ath) }, { Timber.e(it) })"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 178
    iput-object p1, p0, Lde/telekom/epub/business/BookFileTracker;->disposable:Lio/reactivex/rxjava3/disposables/Disposable;

    return-void
.end method

.method private static final _init_$lambda-0(Lde/telekom/epub/business/BookFileTracker;Lde/telekom/epub/business/BookFileTracker$Event;)V
    .locals 1

    const-string/jumbo v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 181
    invoke-virtual {p1}, Lde/telekom/epub/business/BookFileTracker$Event;->getEvent()I

    move-result v0

    invoke-virtual {p1}, Lde/telekom/epub/business/BookFileTracker$Event;->getPath()Ljava/io/File;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lde/telekom/epub/business/BookFileTracker;->onEvent(ILjava/io/File;)V

    return-void
.end method

.method private static final _init_$lambda-1(Ljava/lang/Throwable;)V
    .locals 1

    .line 181
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    invoke-virtual {v0, p0}, Ltimber/log/Timber$Forest;->e(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static final synthetic access$getApplication$p(Lde/telekom/epub/business/BookFileTracker;)Lde/telekom/epub/application/EPubApplication;
    .locals 0

    .line 130
    iget-object p0, p0, Lde/telekom/epub/business/BookFileTracker;->application:Lde/telekom/epub/application/EPubApplication;

    return-object p0
.end method

.method public static final synthetic access$getEventBus$p(Lde/telekom/epub/business/BookFileTracker;)Lio/reactivex/rxjava3/subjects/PublishSubject;
    .locals 0

    .line 130
    iget-object p0, p0, Lde/telekom/epub/business/BookFileTracker;->eventBus:Lio/reactivex/rxjava3/subjects/PublishSubject;

    return-object p0
.end method

.method public static synthetic lambda$AKpb-0iMyYs5_7wmLpPcsdu_VsE(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/business/BookFileTracker;->_init_$lambda-1(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$GSpEp_KlDyburab0A5pnV3t17kY(Lde/telekom/epub/business/BookFileTracker;Lde/telekom/epub/business/BookFileTracker$Event;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/business/BookFileTracker;->_init_$lambda-0(Lde/telekom/epub/business/BookFileTracker;Lde/telekom/epub/business/BookFileTracker$Event;)V

    return-void
.end method

.method private final makeCallback(Lde/telekom/epub/business/BookFileTracker$EventType;)Lkotlin/jvm/functions/Function1;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/BookFileTracker$EventType;",
            ")",
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Object;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 192
    sget-object v0, Lde/telekom/epub/business/BookFileTracker$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lde/telekom/epub/business/BookFileTracker$EventType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    const p1, 0x7f0e00d8

    goto :goto_0

    .line 194
    :cond_0
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    :cond_1
    const p1, 0x7f0e00d7

    .line 197
    :goto_0
    new-instance v0, Lde/telekom/epub/business/BookFileTracker$makeCallback$1;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/business/BookFileTracker$makeCallback$1;-><init>(Lde/telekom/epub/business/BookFileTracker;I)V

    check-cast v0, Lkotlin/jvm/functions/Function1;

    return-object v0
.end method

.method private final onCreate(Ljava/io/File;Z)V
    .locals 4

    .line 329
    invoke-virtual {p1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0

    const-string v1, "path.absoluteFile"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    const-string v3, "fonts"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lkotlin/io/FilesKt;->startsWith(Ljava/io/File;Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 330
    iget-object v0, p0, Lde/telekom/epub/business/BookFileTracker;->fontImporter:Lde/telekom/epub/business/FontImporter;

    invoke-virtual {v0}, Lde/telekom/epub/business/FontImporter;->triggerImport()V

    :cond_0
    if-eqz p2, :cond_5

    .line 335
    invoke-static {p1}, Lde/telekom/epub/utils/KotlinUtilsKt;->listDirRecursive(Ljava/io/File;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 390
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    check-cast p2, Ljava/util/Collection;

    .line 391
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/io/File;

    .line 335
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 392
    :cond_2
    check-cast p2, Ljava/util/List;

    .line 390
    check-cast p2, Ljava/lang/Iterable;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    check-cast p1, Ljava/util/Collection;

    .line 391
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_3
    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/io/File;

    .line 335
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/business/types/DocumentType;->isSupported(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 392
    :cond_4
    check-cast p1, Ljava/util/List;

    goto :goto_2

    .line 337
    :cond_5
    invoke-virtual {p1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object p1

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 340
    :goto_2
    new-instance p2, Lde/telekom/epub/business/BookFileTracker$onCreate$command$1;

    invoke-direct {p2, p1}, Lde/telekom/epub/business/BookFileTracker$onCreate$command$1;-><init>(Ljava/util/List;)V

    check-cast p2, Lkotlin/jvm/functions/Function0;

    .line 360
    iget-object p1, p0, Lde/telekom/epub/business/BookFileTracker;->executor:Lde/telekom/epub/business/CommandQueueExecutor;

    sget-object v0, Lde/telekom/epub/business/BookFileTracker$EventType;->ADD:Lde/telekom/epub/business/BookFileTracker$EventType;

    invoke-direct {p0, v0}, Lde/telekom/epub/business/BookFileTracker;->makeCallback(Lde/telekom/epub/business/BookFileTracker$EventType;)Lkotlin/jvm/functions/Function1;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lde/telekom/epub/business/CommandQueueExecutor;->addCommand(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private final onDelete(Ljava/io/File;Z)V
    .locals 4

    .line 286
    new-instance v0, Landroid/content/Intent;

    const-string v1, "de.telekom.epub.intent.BROADCAST_ACTION_KILL_READER"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 287
    iget-object v1, p0, Lde/telekom/epub/business/BookFileTracker;->application:Lde/telekom/epub/application/EPubApplication;

    invoke-virtual {v1, v0}, Lde/telekom/epub/application/EPubApplication;->sendBroadcast(Landroid/content/Intent;)V

    .line 289
    invoke-virtual {p1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0

    const-string v1, "path.absoluteFile"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    const-string v3, "fonts"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lkotlin/io/FilesKt;->startsWith(Ljava/io/File;Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 290
    iget-object v0, p0, Lde/telekom/epub/business/BookFileTracker;->fontImporter:Lde/telekom/epub/business/FontImporter;

    invoke-virtual {v0}, Lde/telekom/epub/business/FontImporter;->triggerImport()V

    .line 293
    :cond_0
    new-instance v0, Lde/telekom/epub/business/BookFileTracker$onDelete$command$1;

    invoke-direct {v0, p2, p1}, Lde/telekom/epub/business/BookFileTracker$onDelete$command$1;-><init>(ZLjava/io/File;)V

    check-cast v0, Lkotlin/jvm/functions/Function0;

    .line 319
    iget-object p1, p0, Lde/telekom/epub/business/BookFileTracker;->executor:Lde/telekom/epub/business/CommandQueueExecutor;

    sget-object p2, Lde/telekom/epub/business/BookFileTracker$EventType;->DELETE:Lde/telekom/epub/business/BookFileTracker$EventType;

    invoke-direct {p0, p2}, Lde/telekom/epub/business/BookFileTracker;->makeCallback(Lde/telekom/epub/business/BookFileTracker$EventType;)Lkotlin/jvm/functions/Function1;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Lde/telekom/epub/business/CommandQueueExecutor;->addCommand(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private final onEvent(ILjava/io/File;)V
    .locals 7

    .line 230
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    const-string v1, ".tolino"

    const-string v2, ".adobe-digital-editions"

    const-string v3, "notes.txt"

    const-string v4, "Books/Preinstalled"

    const-string v5, "posdemo"

    const-string v6, "manga"

    .line 237
    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v1

    .line 232
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 239
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, "Ignoring event on "

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 240
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 241
    invoke-virtual {p2}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v2

    const-string v6, "path.absoluteFile"

    invoke-static {v2, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v5}, Lkotlin/io/FilesKt;->startsWith(Ljava/io/File;Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 242
    sget-object p1, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, ": is inside "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    new-array v0, v4, [Ljava/lang/Object;

    invoke-virtual {p1, p2, v0}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_1
    const-string v0, "$"

    .line 247
    invoke-static {p2, v0}, Lkotlin/io/FilesKt;->startsWith(Ljava/io/File;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "."

    invoke-static {p2, v0}, Lkotlin/io/FilesKt;->startsWith(Ljava/io/File;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto/16 :goto_1

    :cond_2
    const/high16 v0, 0x40000000    # 2.0f

    and-int/2addr v0, p1

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    .line 254
    :goto_0
    invoke-static {}, Lde/telekom/epub/business/types/DocumentType;->supportedTypes()Ljava/util/List;

    move-result-object v2

    if-nez v0, :cond_4

    .line 255
    invoke-static {p2}, Lkotlin/io/FilesKt;->getExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    .line 256
    sget-object p1, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, ": invalid extension"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    new-array v0, v4, [Ljava/lang/Object;

    invoke-virtual {p1, p2, v0}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 257
    sget-object p1, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    const-string p2, "Allowed extensions: "

    invoke-static {p2, v2}, Lkotlin/jvm/internal/Intrinsics;->stringPlus(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    new-array v0, v4, [Ljava/lang/Object;

    invoke-virtual {p1, p2, v0}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_4
    and-int/lit16 v2, p1, 0xfff

    const/16 v3, 0x8

    if-eq v2, v3, :cond_8

    const/16 v3, 0x40

    if-eq v2, v3, :cond_7

    const/16 v3, 0x80

    if-eq v2, v3, :cond_6

    const/16 v3, 0x200

    if-eq v2, v3, :cond_5

    .line 267
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Ignored event: %#h ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p2, 0x29

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v4

    invoke-virtual {v0, p2, v1}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1

    .line 262
    :cond_5
    invoke-direct {p0, p2, v0}, Lde/telekom/epub/business/BookFileTracker;->onDelete(Ljava/io/File;Z)V

    goto :goto_1

    .line 265
    :cond_6
    invoke-direct {p0, p2, v0}, Lde/telekom/epub/business/BookFileTracker;->onCreate(Ljava/io/File;Z)V

    goto :goto_1

    .line 264
    :cond_7
    invoke-direct {p0, p2, v0}, Lde/telekom/epub/business/BookFileTracker;->onDelete(Ljava/io/File;Z)V

    goto :goto_1

    .line 263
    :cond_8
    invoke-direct {p0, p2, v4}, Lde/telekom/epub/business/BookFileTracker;->onCreate(Ljava/io/File;Z)V

    :cond_9
    :goto_1
    return-void
.end method


# virtual methods
.method public final finished()Z
    .locals 1

    .line 382
    iget-object v0, p0, Lde/telekom/epub/business/BookFileTracker;->executor:Lde/telekom/epub/business/CommandQueueExecutor;

    invoke-virtual {v0}, Lde/telekom/epub/business/CommandQueueExecutor;->empty()Z

    move-result v0

    return v0
.end method

.method public final getQueueLen()I
    .locals 1

    .line 386
    iget-object v0, p0, Lde/telekom/epub/business/BookFileTracker;->executor:Lde/telekom/epub/business/CommandQueueExecutor;

    invoke-virtual {v0}, Lde/telekom/epub/business/CommandQueueExecutor;->getQueueLen()I

    move-result v0

    return v0
.end method

.method public final start()V
    .locals 1

    .line 367
    iget-object v0, p0, Lde/telekom/epub/business/BookFileTracker;->observer:Lde/telekom/epub/business/RecursiveFileObserver;

    invoke-virtual {v0}, Lde/telekom/epub/business/RecursiveFileObserver;->startWatching()V

    return-void
.end method

.method public final stop()V
    .locals 1

    .line 378
    iget-object v0, p0, Lde/telekom/epub/business/BookFileTracker;->observer:Lde/telekom/epub/business/RecursiveFileObserver;

    invoke-virtual {v0}, Lde/telekom/epub/business/RecursiveFileObserver;->stopWatching()V

    return-void
.end method
