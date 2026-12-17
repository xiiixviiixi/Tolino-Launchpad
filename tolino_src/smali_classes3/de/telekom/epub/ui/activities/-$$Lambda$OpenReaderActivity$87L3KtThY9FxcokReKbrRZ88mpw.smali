.class public final synthetic Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$87L3KtThY9FxcokReKbrRZ88mpw;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

.field public final synthetic f$1:Lde/telekom/epub/business/TransferHandle;

.field public final synthetic f$2:Lio/reactivex/rxjava3/disposables/Disposable;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;Lde/telekom/epub/business/TransferHandle;Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$87L3KtThY9FxcokReKbrRZ88mpw;->f$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$87L3KtThY9FxcokReKbrRZ88mpw;->f$1:Lde/telekom/epub/business/TransferHandle;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$87L3KtThY9FxcokReKbrRZ88mpw;->f$2:Lio/reactivex/rxjava3/disposables/Disposable;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 3

    iget-object v0, p0, Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$87L3KtThY9FxcokReKbrRZ88mpw;->f$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$87L3KtThY9FxcokReKbrRZ88mpw;->f$1:Lde/telekom/epub/business/TransferHandle;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$87L3KtThY9FxcokReKbrRZ88mpw;->f$2:Lio/reactivex/rxjava3/disposables/Disposable;

    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {v0, v1, v2, p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->lambda$null$3$OpenReaderActivity(Lde/telekom/epub/business/TransferHandle;Lio/reactivex/rxjava3/disposables/Disposable;Ljava/lang/Throwable;)V

    return-void
.end method
