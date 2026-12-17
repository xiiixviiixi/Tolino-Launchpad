.class public final synthetic Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$9sjFJcfwCCWrUCwyGcBks7P1JBI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

.field public final synthetic f$1:Lio/reactivex/rxjava3/disposables/Disposable;

.field public final synthetic f$2:Lde/telekom/epub/business/TransferHandle;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Lio/reactivex/rxjava3/disposables/Disposable;Lde/telekom/epub/business/TransferHandle;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$9sjFJcfwCCWrUCwyGcBks7P1JBI;->f$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$9sjFJcfwCCWrUCwyGcBks7P1JBI;->f$1:Lio/reactivex/rxjava3/disposables/Disposable;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$9sjFJcfwCCWrUCwyGcBks7P1JBI;->f$2:Lde/telekom/epub/business/TransferHandle;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 3

    iget-object v0, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$9sjFJcfwCCWrUCwyGcBks7P1JBI;->f$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$9sjFJcfwCCWrUCwyGcBks7P1JBI;->f$1:Lio/reactivex/rxjava3/disposables/Disposable;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$9sjFJcfwCCWrUCwyGcBks7P1JBI;->f$2:Lde/telekom/epub/business/TransferHandle;

    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {v0, v1, v2, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->lambda$startDownload$3$BasicContentActivity(Lio/reactivex/rxjava3/disposables/Disposable;Lde/telekom/epub/business/TransferHandle;Ljava/lang/Throwable;)V

    return-void
.end method
