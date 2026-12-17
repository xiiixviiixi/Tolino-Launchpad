.class public final synthetic Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$U-5SxzurBelCtlDQWcoxLyIwsfg;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/ui/dialog/TransferDialog;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/ui/dialog/TransferDialog;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$U-5SxzurBelCtlDQWcoxLyIwsfg;->f$0:Lde/telekom/epub/ui/dialog/TransferDialog;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$U-5SxzurBelCtlDQWcoxLyIwsfg;->f$0:Lde/telekom/epub/ui/dialog/TransferDialog;

    check-cast p1, Lde/telekom/epub/business/DeliverableTransferProgress;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/utils/TransferUI;->lambda$U-5SxzurBelCtlDQWcoxLyIwsfg(Lde/telekom/epub/ui/dialog/TransferDialog;Lde/telekom/epub/business/DeliverableTransferProgress;)V

    return-void
.end method
