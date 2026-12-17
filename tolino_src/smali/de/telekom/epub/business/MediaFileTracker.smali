.class public final Lde/telekom/epub/business/MediaFileTracker;
.super Ljava/lang/Object;
.source "MediaFileTracker.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/MediaFileTracker$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u0000 \u000c2\u00020\u0001:\u0001\u000cB\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R<\u0010\u0005\u001a0\u0012\u000c\u0012\n \u0008*\u0004\u0018\u00010\u00070\u0007 \u0008*\u0017\u0012\u000c\u0012\n \u0008*\u0004\u0018\u00010\u00070\u0007\u0018\u00010\u0006\u00a2\u0006\u0002\u0008\t0\u0006\u00a2\u0006\u0002\u0008\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\r"
    }
    d2 = {
        "Lde/telekom/epub/business/MediaFileTracker;",
        "",
        "application",
        "Lde/telekom/epub/application/EPubApplication;",
        "(Lde/telekom/epub/application/EPubApplication;)V",
        "bus",
        "Lio/reactivex/rxjava3/subjects/PublishSubject;",
        "",
        "kotlin.jvm.PlatformType",
        "Lio/reactivex/rxjava3/annotations/NonNull;",
        "observer",
        "Lde/telekom/epub/business/RecursiveFileObserver;",
        "Companion",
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
.field public static final Companion:Lde/telekom/epub/business/MediaFileTracker$Companion;

.field private static final WATCH_PATH:Ljava/io/File;


# instance fields
.field private final application:Lde/telekom/epub/application/EPubApplication;

.field private final bus:Lio/reactivex/rxjava3/subjects/PublishSubject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/rxjava3/subjects/PublishSubject<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final observer:Lde/telekom/epub/business/RecursiveFileObserver;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lde/telekom/epub/business/MediaFileTracker$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lde/telekom/epub/business/MediaFileTracker$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lde/telekom/epub/business/MediaFileTracker;->Companion:Lde/telekom/epub/business/MediaFileTracker$Companion;

    .line 28
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    sput-object v0, Lde/telekom/epub/business/MediaFileTracker;->WATCH_PATH:Ljava/io/File;

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/application/EPubApplication;)V
    .locals 3

    const-string v0, "application"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/MediaFileTracker;->application:Lde/telekom/epub/application/EPubApplication;

    .line 25
    invoke-static {}, Lio/reactivex/rxjava3/subjects/PublishSubject;->create()Lio/reactivex/rxjava3/subjects/PublishSubject;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/business/MediaFileTracker;->bus:Lio/reactivex/rxjava3/subjects/PublishSubject;

    .line 34
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0xa

    invoke-virtual {p1, v1, v2, v0}, Lio/reactivex/rxjava3/subjects/PublishSubject;->throttleLatest(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 35
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 36
    new-instance v0, Lde/telekom/epub/business/-$$Lambda$MediaFileTracker$jQkb35i8KFhSLq93LjN5gTL3NeE;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/-$$Lambda$MediaFileTracker$jQkb35i8KFhSLq93LjN5gTL3NeE;-><init>(Lde/telekom/epub/business/MediaFileTracker;)V

    sget-object v1, Lde/telekom/epub/business/-$$Lambda$MediaFileTracker$HSNory1Kt0_J_pa8lHyemi4sxlQ;->INSTANCE:Lde/telekom/epub/business/-$$Lambda$MediaFileTracker$HSNory1Kt0_J_pa8lHyemi4sxlQ;

    invoke-virtual {p1, v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    .line 47
    new-instance p1, Lde/telekom/epub/business/RecursiveFileObserver;

    new-instance v0, Lde/telekom/epub/business/MediaFileTracker$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/MediaFileTracker$3;-><init>(Lde/telekom/epub/business/MediaFileTracker;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    const/16 v1, 0xfc8

    invoke-direct {p1, v1, v0}, Lde/telekom/epub/business/RecursiveFileObserver;-><init>(ILkotlin/jvm/functions/Function2;)V

    iput-object p1, p0, Lde/telekom/epub/business/MediaFileTracker;->observer:Lde/telekom/epub/business/RecursiveFileObserver;

    .line 51
    sget-object v0, Lde/telekom/epub/business/MediaFileTracker;->WATCH_PATH:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0

    const-string v1, "WATCH_PATH.absoluteFile"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/business/RecursiveFileObserver;->addDirectory(Ljava/io/File;)V

    .line 52
    iget-object p1, p0, Lde/telekom/epub/business/MediaFileTracker;->observer:Lde/telekom/epub/business/RecursiveFileObserver;

    invoke-virtual {p1}, Lde/telekom/epub/business/RecursiveFileObserver;->startWatching()V

    return-void
.end method

.method private static final _init_$lambda-0(Lde/telekom/epub/business/MediaFileTracker;Lkotlin/Unit;)V
    .locals 3

    const-string/jumbo p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.MEDIA_SCANNER_SCAN_FILE"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 39
    new-instance v0, Ljava/io/File;

    const-string v1, "/"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    .line 40
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 41
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string v2, "Triggering rescan %s"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 42
    iget-object p0, p0, Lde/telekom/epub/business/MediaFileTracker;->application:Lde/telekom/epub/application/EPubApplication;

    invoke-virtual {p0}, Lde/telekom/epub/application/EPubApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method private static final _init_$lambda-1(Ljava/lang/Throwable;)V
    .locals 1

    .line 43
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    invoke-virtual {v0, p0}, Ltimber/log/Timber$Forest;->e(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static final synthetic access$getBus$p(Lde/telekom/epub/business/MediaFileTracker;)Lio/reactivex/rxjava3/subjects/PublishSubject;
    .locals 0

    .line 23
    iget-object p0, p0, Lde/telekom/epub/business/MediaFileTracker;->bus:Lio/reactivex/rxjava3/subjects/PublishSubject;

    return-object p0
.end method

.method public static final synthetic access$getWATCH_PATH$cp()Ljava/io/File;
    .locals 1

    .line 23
    sget-object v0, Lde/telekom/epub/business/MediaFileTracker;->WATCH_PATH:Ljava/io/File;

    return-object v0
.end method

.method public static synthetic lambda$HSNory1Kt0_J_pa8lHyemi4sxlQ(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/business/MediaFileTracker;->_init_$lambda-1(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$jQkb35i8KFhSLq93LjN5gTL3NeE(Lde/telekom/epub/business/MediaFileTracker;Lkotlin/Unit;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/business/MediaFileTracker;->_init_$lambda-0(Lde/telekom/epub/business/MediaFileTracker;Lkotlin/Unit;)V

    return-void
.end method
