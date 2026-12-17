.class public final synthetic Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$uH-uytY6NHIH_RYq-hVedSkE1Fo;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Action;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/ui/dialog/TransferDialog;

.field public final synthetic f$1:Lio/reactivex/rxjava3/disposables/CompositeDisposable;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/ui/dialog/TransferDialog;Lio/reactivex/rxjava3/disposables/CompositeDisposable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$uH-uytY6NHIH_RYq-hVedSkE1Fo;->f$0:Lde/telekom/epub/ui/dialog/TransferDialog;

    iput-object p2, p0, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$uH-uytY6NHIH_RYq-hVedSkE1Fo;->f$1:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$uH-uytY6NHIH_RYq-hVedSkE1Fo;->f$0:Lde/telekom/epub/ui/dialog/TransferDialog;

    iget-object v1, p0, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$uH-uytY6NHIH_RYq-hVedSkE1Fo;->f$1:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/utils/TransferUI;->lambda$uH-uytY6NHIH_RYq-hVedSkE1Fo(Lde/telekom/epub/ui/dialog/TransferDialog;Lio/reactivex/rxjava3/disposables/CompositeDisposable;)V

    return-void
.end method
