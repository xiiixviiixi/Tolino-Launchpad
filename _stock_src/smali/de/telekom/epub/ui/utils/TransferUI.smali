.class public final Lde/telekom/epub/ui/utils/TransferUI;
.super Ljava/lang/Object;
.source "TransferUI.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0003\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0002J \u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000eH\u0002J\u0018\u0010\u000f\u001a\u00020\u00082\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\t\u001a\u00020\nH\u0007J\u0018\u0010\u0012\u001a\u00020\u00042\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\t\u001a\u00020\u0013H\u0007\u00a8\u0006\u0014"
    }
    d2 = {
        "Lde/telekom/epub/ui/utils/TransferUI;",
        "",
        "()V",
        "handleError",
        "",
        "t",
        "",
        "registerProgress",
        "Lio/reactivex/rxjava3/disposables/Disposable;",
        "handle",
        "Lde/telekom/epub/business/TransferHandle;",
        "dialog",
        "Lde/telekom/epub/ui/dialog/TransferDialog;",
        "closeOnFinish",
        "",
        "showDialog",
        "context",
        "Landroid/content/Context;",
        "showMultiDialog",
        "Lde/telekom/epub/business/MultiTransferHandle;",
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
.field public static final INSTANCE:Lde/telekom/epub/ui/utils/TransferUI;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/ui/utils/TransferUI;

    invoke-direct {v0}, Lde/telekom/epub/ui/utils/TransferUI;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/utils/TransferUI;->INSTANCE:Lde/telekom/epub/ui/utils/TransferUI;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final handleError(Ljava/lang/Throwable;)V
    .locals 3

    .line 18
    instance-of v0, p1, Lde/telekom/epub/business/TransferAborted;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 19
    sget-object p1, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "Transfer was aborted"

    invoke-virtual {p1, v1, v0}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 21
    :cond_0
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v1

    const-string p1, "Error during transfer"

    invoke-virtual {v0, p1, v2}, Ltimber/log/Timber$Forest;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public static synthetic lambda$0SuqJ3QtUnhLD5EhsiAS-4xhovo(Lde/telekom/epub/ui/utils/TransferUI;Ljava/lang/Throwable;)V
    .locals 0

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/utils/TransferUI;->handleError(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$0gKeQ7k3n-sXvTQh7zFOjwDgycE(Lde/telekom/epub/ui/dialog/TransferDialog;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/ui/utils/TransferUI;->registerProgress$lambda-5(Lde/telekom/epub/ui/dialog/TransferDialog;)V

    return-void
.end method

.method public static synthetic lambda$1h4a4GJ6EM2uXuYuWutxjksxb4c(Ljava/lang/Object;)Z
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/ui/utils/TransferUI;->showMultiDialog$lambda-0(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$8JGAsdeThgv-13kWpGgVlPkJDmc(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/ui/utils/TransferUI;->showMultiDialog$lambda-1(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$GzVE1d7uWYwEpu1OVHlt_cavh7k(ZLde/telekom/epub/ui/dialog/TransferDialog;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/ui/utils/TransferUI;->registerProgress$lambda-8(ZLde/telekom/epub/ui/dialog/TransferDialog;)V

    return-void
.end method

.method public static synthetic lambda$U-5SxzurBelCtlDQWcoxLyIwsfg(Lde/telekom/epub/ui/dialog/TransferDialog;Lde/telekom/epub/business/DeliverableTransferProgress;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/ui/utils/TransferUI;->registerProgress$lambda-6(Lde/telekom/epub/ui/dialog/TransferDialog;Lde/telekom/epub/business/DeliverableTransferProgress;)V

    return-void
.end method

.method public static synthetic lambda$cZVh3Ahz6d0gIRjlMo87P5QE_Qo(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/ui/utils/TransferUI;->registerProgress$lambda-7(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$ip_eUW6xlR7Fei1anMQgtbcqASQ(Lde/telekom/epub/ui/dialog/TransferDialog;Lio/reactivex/rxjava3/disposables/CompositeDisposable;Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/utils/TransferUI;->showMultiDialog$lambda-2(Lde/telekom/epub/ui/dialog/TransferDialog;Lio/reactivex/rxjava3/disposables/CompositeDisposable;Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$skhlwBD9U5KTpR-3GzAE3D4PgiM(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/ui/utils/TransferUI;->showMultiDialog$lambda-3(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$uH-uytY6NHIH_RYq-hVedSkE1Fo(Lde/telekom/epub/ui/dialog/TransferDialog;Lio/reactivex/rxjava3/disposables/CompositeDisposable;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/ui/utils/TransferUI;->showMultiDialog$lambda-4(Lde/telekom/epub/ui/dialog/TransferDialog;Lio/reactivex/rxjava3/disposables/CompositeDisposable;)V

    return-void
.end method

.method private final registerProgress(Lde/telekom/epub/business/TransferHandle;Lde/telekom/epub/ui/dialog/TransferDialog;Z)Lio/reactivex/rxjava3/disposables/Disposable;
    .locals 3

    .line 65
    invoke-virtual {p1}, Lde/telekom/epub/business/TransferHandle;->getSubject()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object p1

    .line 66
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x64

    invoke-virtual {p1, v1, v2, v0}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->throttleLatest(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 67
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 68
    new-instance v0, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$0SuqJ3QtUnhLD5EhsiAS-4xhovo;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$0SuqJ3QtUnhLD5EhsiAS-4xhovo;-><init>(Lde/telekom/epub/ui/utils/TransferUI;)V

    invoke-virtual {p1, v0}, Lio/reactivex/rxjava3/core/Observable;->doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 69
    new-instance v0, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$0gKeQ7k3n-sXvTQh7zFOjwDgycE;

    invoke-direct {v0, p2}, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$0gKeQ7k3n-sXvTQh7zFOjwDgycE;-><init>(Lde/telekom/epub/ui/dialog/TransferDialog;)V

    invoke-virtual {p1, v0}, Lio/reactivex/rxjava3/core/Observable;->doOnDispose(Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 70
    invoke-virtual {p1}, Lio/reactivex/rxjava3/core/Observable;->onErrorComplete()Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 71
    new-instance v0, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$U-5SxzurBelCtlDQWcoxLyIwsfg;

    invoke-direct {v0, p2}, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$U-5SxzurBelCtlDQWcoxLyIwsfg;-><init>(Lde/telekom/epub/ui/dialog/TransferDialog;)V

    sget-object v1, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$cZVh3Ahz6d0gIRjlMo87P5QE_Qo;->INSTANCE:Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$cZVh3Ahz6d0gIRjlMo87P5QE_Qo;

    new-instance v2, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$GzVE1d7uWYwEpu1OVHlt_cavh7k;

    invoke-direct {v2, p3, p2}, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$GzVE1d7uWYwEpu1OVHlt_cavh7k;-><init>(ZLde/telekom/epub/ui/dialog/TransferDialog;)V

    invoke-virtual {p1, v0, v1, v2}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    const-string p2, "disposable"

    .line 82
    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method private static final registerProgress$lambda-5(Lde/telekom/epub/ui/dialog/TransferDialog;)V
    .locals 1

    const-string v0, "$dialog"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 69
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/TransferDialog;->dismiss()V

    return-void
.end method

.method private static final registerProgress$lambda-6(Lde/telekom/epub/ui/dialog/TransferDialog;Lde/telekom/epub/business/DeliverableTransferProgress;)V
    .locals 1

    const-string v0, "$dialog"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "progress"

    .line 72
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/TransferDialog;->setProgress(Lde/telekom/epub/business/DeliverableTransferProgress;)V

    return-void
.end method

.method private static final registerProgress$lambda-7(Ljava/lang/Throwable;)V
    .locals 1

    .line 75
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    invoke-virtual {v0, p0}, Ltimber/log/Timber$Forest;->e(Ljava/lang/Throwable;)V

    return-void
.end method

.method private static final registerProgress$lambda-8(ZLde/telekom/epub/ui/dialog/TransferDialog;)V
    .locals 1

    const-string v0, "$dialog"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p0, :cond_0

    .line 78
    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/TransferDialog;->dismiss()V

    :cond_0
    return-void
.end method

.method public static final showDialog(Landroid/content/Context;Lde/telekom/epub/business/TransferHandle;)Lio/reactivex/rxjava3/disposables/Disposable;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "context"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "handle"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    new-instance v0, Lde/telekom/epub/ui/dialog/TransferDialog;

    new-instance v1, Lde/telekom/epub/ui/utils/TransferUI$showDialog$dialog$1;

    invoke-direct {v1, p1}, Lde/telekom/epub/ui/utils/TransferUI$showDialog$dialog$1;-><init>(Lde/telekom/epub/business/TransferHandle;)V

    check-cast v1, Lkotlin/jvm/functions/Function0;

    invoke-direct {v0, p0, p1, v1}, Lde/telekom/epub/ui/dialog/TransferDialog;-><init>(Landroid/content/Context;Lde/telekom/epub/business/TransferHandle;Lkotlin/jvm/functions/Function0;)V

    .line 30
    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TransferDialog;->show()V

    .line 32
    sget-object p0, Lde/telekom/epub/ui/utils/TransferUI;->INSTANCE:Lde/telekom/epub/ui/utils/TransferUI;

    const/4 v1, 0x1

    invoke-direct {p0, p1, v0, v1}, Lde/telekom/epub/ui/utils/TransferUI;->registerProgress(Lde/telekom/epub/business/TransferHandle;Lde/telekom/epub/ui/dialog/TransferDialog;Z)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p0

    return-object p0
.end method

.method public static final showMultiDialog(Landroid/content/Context;Lde/telekom/epub/business/MultiTransferHandle;)V
    .locals 4
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "context"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "handle"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    .line 38
    new-instance v1, Lde/telekom/epub/ui/dialog/TransferDialog;

    new-instance v2, Lde/telekom/epub/ui/utils/TransferUI$showMultiDialog$dialog$1;

    invoke-direct {v2, p1}, Lde/telekom/epub/ui/utils/TransferUI$showMultiDialog$dialog$1;-><init>(Lde/telekom/epub/business/MultiTransferHandle;)V

    check-cast v2, Lkotlin/jvm/functions/Function0;

    invoke-direct {v1, p0, p1, v2}, Lde/telekom/epub/ui/dialog/TransferDialog;-><init>(Landroid/content/Context;Lde/telekom/epub/business/MultiTransferHandle;Lkotlin/jvm/functions/Function0;)V

    .line 39
    invoke-virtual {v1}, Lde/telekom/epub/ui/dialog/TransferDialog;->show()V

    .line 41
    invoke-virtual {p1}, Lde/telekom/epub/business/MultiTransferHandle;->getSubject()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object p0

    sget-object p1, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$1h4a4GJ6EM2uXuYuWutxjksxb4c;->INSTANCE:Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$1h4a4GJ6EM2uXuYuWutxjksxb4c;

    .line 42
    invoke-virtual {p0, p1}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->filter(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    .line 43
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    sget-object p1, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$8JGAsdeThgv-13kWpGgVlPkJDmc;->INSTANCE:Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$8JGAsdeThgv-13kWpGgVlPkJDmc;

    .line 44
    invoke-virtual {p0, p1}, Lio/reactivex/rxjava3/core/Observable;->doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    .line 45
    invoke-virtual {p0}, Lio/reactivex/rxjava3/core/Observable;->onErrorComplete()Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    .line 46
    new-instance p1, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$ip_eUW6xlR7Fei1anMQgtbcqASQ;

    invoke-direct {p1, v1, v0}, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$ip_eUW6xlR7Fei1anMQgtbcqASQ;-><init>(Lde/telekom/epub/ui/dialog/TransferDialog;Lio/reactivex/rxjava3/disposables/CompositeDisposable;)V

    sget-object v2, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$skhlwBD9U5KTpR-3GzAE3D4PgiM;->INSTANCE:Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$skhlwBD9U5KTpR-3GzAE3D4PgiM;

    new-instance v3, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$uH-uytY6NHIH_RYq-hVedSkE1Fo;

    invoke-direct {v3, v1, v0}, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$uH-uytY6NHIH_RYq-hVedSkE1Fo;-><init>(Lde/telekom/epub/ui/dialog/TransferDialog;Lio/reactivex/rxjava3/disposables/CompositeDisposable;)V

    invoke-virtual {p0, p1, v2, v3}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p0

    .line 41
    invoke-virtual {v0, p0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method

.method private static final showMultiDialog$lambda-0(Ljava/lang/Object;)Z
    .locals 0

    .line 42
    instance-of p0, p0, Lde/telekom/epub/business/TransferProgressNextDeliverable;

    return p0
.end method

.method private static final showMultiDialog$lambda-1(Ljava/lang/Throwable;)V
    .locals 3

    .line 44
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const-string p0, "Multi-transfer error"

    invoke-virtual {v0, p0, v1}, Ltimber/log/Timber$Forest;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private static final showMultiDialog$lambda-2(Lde/telekom/epub/ui/dialog/TransferDialog;Lio/reactivex/rxjava3/disposables/CompositeDisposable;Ljava/lang/Object;)V
    .locals 2

    const-string v0, "$dialog"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$compositeDisposable"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    .line 48
    check-cast p2, Lde/telekom/epub/business/TransferProgressNextDeliverable;

    .line 49
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/dialog/TransferDialog;->nextDeliverable(Lde/telekom/epub/business/TransferProgressNextDeliverable;)V

    .line 50
    sget-object v0, Lde/telekom/epub/ui/utils/TransferUI;->INSTANCE:Lde/telekom/epub/ui/utils/TransferUI;

    invoke-virtual {p2}, Lde/telekom/epub/business/TransferProgressNextDeliverable;->getHandle()Lde/telekom/epub/business/TransferHandle;

    move-result-object p2

    const/4 v1, 0x0

    invoke-direct {v0, p2, p0, v1}, Lde/telekom/epub/ui/utils/TransferUI;->registerProgress(Lde/telekom/epub/business/TransferHandle;Lde/telekom/epub/ui/dialog/TransferDialog;Z)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p0

    invoke-virtual {p1, p0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void

    .line 48
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "null cannot be cast to non-null type de.telekom.epub.business.TransferProgressNextDeliverable"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static final showMultiDialog$lambda-3(Ljava/lang/Throwable;)V
    .locals 3

    .line 52
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "Should be never called"

    invoke-virtual {v0, p0, v2, v1}, Ltimber/log/Timber$Forest;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private static final showMultiDialog$lambda-4(Lde/telekom/epub/ui/dialog/TransferDialog;Lio/reactivex/rxjava3/disposables/CompositeDisposable;)V
    .locals 1

    const-string v0, "$dialog"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$compositeDisposable"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 54
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/TransferDialog;->dismiss()V

    .line 55
    invoke-virtual {p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V

    return-void
.end method
