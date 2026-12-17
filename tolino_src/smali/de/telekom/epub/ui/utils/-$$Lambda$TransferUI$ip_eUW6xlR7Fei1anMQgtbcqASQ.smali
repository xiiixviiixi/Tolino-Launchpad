.class public final synthetic Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$ip_eUW6xlR7Fei1anMQgtbcqASQ;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/ui/dialog/TransferDialog;

.field public final synthetic f$1:Lio/reactivex/rxjava3/disposables/CompositeDisposable;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/ui/dialog/TransferDialog;Lio/reactivex/rxjava3/disposables/CompositeDisposable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$ip_eUW6xlR7Fei1anMQgtbcqASQ;->f$0:Lde/telekom/epub/ui/dialog/TransferDialog;

    iput-object p2, p0, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$ip_eUW6xlR7Fei1anMQgtbcqASQ;->f$1:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$ip_eUW6xlR7Fei1anMQgtbcqASQ;->f$0:Lde/telekom/epub/ui/dialog/TransferDialog;

    iget-object v1, p0, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$ip_eUW6xlR7Fei1anMQgtbcqASQ;->f$1:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-static {v0, v1, p1}, Lde/telekom/epub/ui/utils/TransferUI;->lambda$ip_eUW6xlR7Fei1anMQgtbcqASQ(Lde/telekom/epub/ui/dialog/TransferDialog;Lio/reactivex/rxjava3/disposables/CompositeDisposable;Ljava/lang/Object;)V

    return-void
.end method
