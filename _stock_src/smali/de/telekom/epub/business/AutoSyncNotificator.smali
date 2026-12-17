.class public final Lde/telekom/epub/business/AutoSyncNotificator;
.super Ljava/lang/Object;
.source "AutoSyncManager.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J0\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u00082\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\u000b2\u0006\u0010\r\u001a\u00020\u000eH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000f"
    }
    d2 = {
        "Lde/telekom/epub/business/AutoSyncNotificator;",
        "",
        "application",
        "Lde/telekom/epub/application/EPubApplication;",
        "(Lde/telekom/epub/application/EPubApplication;)V",
        "showNotification",
        "",
        "icon",
        "",
        "altIcon",
        "text",
        "",
        "contentText",
        "timeout",
        "",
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


# direct methods
.method public constructor <init>(Lde/telekom/epub/application/EPubApplication;)V
    .locals 2

    const-string v0, "application"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/AutoSyncNotificator;->application:Lde/telekom/epub/application/EPubApplication;

    .line 60
    invoke-virtual {p1}, Lde/telekom/epub/application/EPubApplication;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 61
    iget-object v0, p0, Lde/telekom/epub/business/AutoSyncNotificator;->application:Lde/telekom/epub/application/EPubApplication;

    invoke-virtual {v0}, Lde/telekom/epub/application/EPubApplication;->bus()Lde/telekom/epub/utils/RxBus;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/utils/RxBus;->toObservable()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 62
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 63
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 64
    new-instance v1, Lde/telekom/epub/business/-$$Lambda$AutoSyncNotificator$_V3hnBICNvwnXykAgqa6CpRR3jg;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/business/-$$Lambda$AutoSyncNotificator$_V3hnBICNvwnXykAgqa6CpRR3jg;-><init>(Lde/telekom/epub/business/AutoSyncNotificator;Landroid/content/res/Resources;)V

    sget-object p1, Lde/telekom/epub/business/-$$Lambda$AutoSyncNotificator$g9sghVTM1XwTFlmxTvZfkA5n9D0;->INSTANCE:Lde/telekom/epub/business/-$$Lambda$AutoSyncNotificator$g9sghVTM1XwTFlmxTvZfkA5n9D0;

    invoke-virtual {v0, v1, p1}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    return-void
.end method

.method private static final _init_$lambda-0(Lde/telekom/epub/business/AutoSyncNotificator;Landroid/content/res/Resources;Ljava/lang/Object;)V
    .locals 7

    const-string/jumbo v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 66
    instance-of v0, p2, Lde/telekom/epub/business/AutoSyncManager$Events$AutoSyncStarted;

    if-eqz v0, :cond_0

    const v2, 0x7f070113

    const v3, 0x7f020009

    const p2, 0x7f0e00d2

    .line 71
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-string p2, "resources.getString(R.st\u2026ation_sync_started_title)"

    invoke-static {v4, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const p2, 0x7f0e00d1

    .line 72
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-string p1, "resources.getString(R.st\u2026ication_sync_started_msg)"

    invoke-static {v5, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v6, 0x0

    move-object v1, p0

    .line 68
    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/business/AutoSyncNotificator;->showNotification(IILjava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0

    .line 76
    :cond_0
    instance-of v0, p2, Lde/telekom/epub/business/AutoSyncManager$Events$AutoSyncFailed;

    if-eqz v0, :cond_1

    const v2, 0x7f070114

    const v3, 0x7f02000a

    const p2, 0x7f0e05b7

    .line 81
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-string v0, "resources.getString(R.st\u2026ng.statusbar_sync_failed)"

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 82
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v6, 0x1

    move-object v1, p0

    .line 78
    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/business/AutoSyncNotificator;->showNotification(IILjava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0

    .line 86
    :cond_1
    instance-of p2, p2, Lde/telekom/epub/business/AutoSyncManager$Events$AutoSyncFinished;

    if-eqz p2, :cond_2

    const v1, 0x7f070115

    const v2, 0x7f02000b

    const p2, 0x7f0e05b8

    .line 91
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v0, "resources.getString(R.st\u2026tatusbar_sync_successful)"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 92
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v5, 0x1

    move-object v0, p0

    .line 88
    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/business/AutoSyncNotificator;->showNotification(IILjava/lang/String;Ljava/lang/String;Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method private static final _init_$lambda-1(Ljava/lang/Throwable;)V
    .locals 1

    .line 97
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    invoke-virtual {v0, p0}, Ltimber/log/Timber$Forest;->e(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$_V3hnBICNvwnXykAgqa6CpRR3jg(Lde/telekom/epub/business/AutoSyncNotificator;Landroid/content/res/Resources;Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lde/telekom/epub/business/AutoSyncNotificator;->_init_$lambda-0(Lde/telekom/epub/business/AutoSyncNotificator;Landroid/content/res/Resources;Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$g9sghVTM1XwTFlmxTvZfkA5n9D0(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/business/AutoSyncNotificator;->_init_$lambda-1(Ljava/lang/Throwable;)V

    return-void
.end method

.method private final showNotification(IILjava/lang/String;Ljava/lang/String;Z)V
    .locals 7

    if-eqz p5, :cond_0

    .line 44
    sget-object p5, Lde/telekom/epub/business/AutoSyncNotificator$showNotification$func$1;->INSTANCE:Lde/telekom/epub/business/AutoSyncNotificator$showNotification$func$1;

    check-cast p5, Lkotlin/reflect/KFunction;

    goto :goto_0

    .line 46
    :cond_0
    sget-object p5, Lde/telekom/epub/business/AutoSyncNotificator$showNotification$func$2;->INSTANCE:Lde/telekom/epub/business/AutoSyncNotificator$showNotification$func$2;

    check-cast p5, Lkotlin/reflect/KFunction;

    .line 49
    :goto_0
    move-object v0, p5

    check-cast v0, Lkotlin/jvm/functions/Function6;

    .line 50
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result p5

    if-eqz p5, :cond_1

    goto :goto_1

    :cond_1
    move p1, p2

    :goto_1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 54
    iget-object p1, p0, Lde/telekom/epub/business/AutoSyncNotificator;->application:Lde/telekom/epub/application/EPubApplication;

    invoke-virtual {p1}, Lde/telekom/epub/application/EPubApplication;->getCurrentActivity()Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v5

    const/4 p1, 0x1

    .line 55
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v3, "PagePlace"

    move-object v2, p3

    move-object v4, p4

    .line 49
    invoke-interface/range {v0 .. v6}, Lkotlin/jvm/functions/Function6;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
