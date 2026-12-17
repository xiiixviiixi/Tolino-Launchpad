.class public final synthetic Lde/telekom/epub/ui/dialog/-$$Lambda$TransferDialog$O3Fc9-KHxyySoON0O47zQ1xNBAE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/ui/dialog/TransferDialog;

.field public final synthetic f$1:Lde/telekom/epub/business/TransferProgressNextDeliverable;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/ui/dialog/TransferDialog;Lde/telekom/epub/business/TransferProgressNextDeliverable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/dialog/-$$Lambda$TransferDialog$O3Fc9-KHxyySoON0O47zQ1xNBAE;->f$0:Lde/telekom/epub/ui/dialog/TransferDialog;

    iput-object p2, p0, Lde/telekom/epub/ui/dialog/-$$Lambda$TransferDialog$O3Fc9-KHxyySoON0O47zQ1xNBAE;->f$1:Lde/telekom/epub/business/TransferProgressNextDeliverable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/-$$Lambda$TransferDialog$O3Fc9-KHxyySoON0O47zQ1xNBAE;->f$0:Lde/telekom/epub/ui/dialog/TransferDialog;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/-$$Lambda$TransferDialog$O3Fc9-KHxyySoON0O47zQ1xNBAE;->f$1:Lde/telekom/epub/business/TransferProgressNextDeliverable;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/dialog/TransferDialog;->lambda$O3Fc9-KHxyySoON0O47zQ1xNBAE(Lde/telekom/epub/ui/dialog/TransferDialog;Lde/telekom/epub/business/TransferProgressNextDeliverable;)V

    return-void
.end method
