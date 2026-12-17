.class public final synthetic Lde/telekom/epub/ui/dialog/-$$Lambda$TransferDialog$kEU6DQ2W2-GW2vK-RpRNI59rxgQ;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/business/DeliverableTransferProgress;

.field public final synthetic f$1:Lde/telekom/epub/ui/dialog/TransferDialog;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/business/DeliverableTransferProgress;Lde/telekom/epub/ui/dialog/TransferDialog;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/dialog/-$$Lambda$TransferDialog$kEU6DQ2W2-GW2vK-RpRNI59rxgQ;->f$0:Lde/telekom/epub/business/DeliverableTransferProgress;

    iput-object p2, p0, Lde/telekom/epub/ui/dialog/-$$Lambda$TransferDialog$kEU6DQ2W2-GW2vK-RpRNI59rxgQ;->f$1:Lde/telekom/epub/ui/dialog/TransferDialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/-$$Lambda$TransferDialog$kEU6DQ2W2-GW2vK-RpRNI59rxgQ;->f$0:Lde/telekom/epub/business/DeliverableTransferProgress;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/-$$Lambda$TransferDialog$kEU6DQ2W2-GW2vK-RpRNI59rxgQ;->f$1:Lde/telekom/epub/ui/dialog/TransferDialog;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/dialog/TransferDialog;->lambda$kEU6DQ2W2-GW2vK-RpRNI59rxgQ(Lde/telekom/epub/business/DeliverableTransferProgress;Lde/telekom/epub/ui/dialog/TransferDialog;)V

    return-void
.end method
