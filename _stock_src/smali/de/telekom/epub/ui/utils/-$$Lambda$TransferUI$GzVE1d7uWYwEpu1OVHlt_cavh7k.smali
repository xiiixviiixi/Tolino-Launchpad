.class public final synthetic Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$GzVE1d7uWYwEpu1OVHlt_cavh7k;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Action;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Lde/telekom/epub/ui/dialog/TransferDialog;


# direct methods
.method public synthetic constructor <init>(ZLde/telekom/epub/ui/dialog/TransferDialog;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$GzVE1d7uWYwEpu1OVHlt_cavh7k;->f$0:Z

    iput-object p2, p0, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$GzVE1d7uWYwEpu1OVHlt_cavh7k;->f$1:Lde/telekom/epub/ui/dialog/TransferDialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-boolean v0, p0, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$GzVE1d7uWYwEpu1OVHlt_cavh7k;->f$0:Z

    iget-object v1, p0, Lde/telekom/epub/ui/utils/-$$Lambda$TransferUI$GzVE1d7uWYwEpu1OVHlt_cavh7k;->f$1:Lde/telekom/epub/ui/dialog/TransferDialog;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/utils/TransferUI;->lambda$GzVE1d7uWYwEpu1OVHlt_cavh7k(ZLde/telekom/epub/ui/dialog/TransferDialog;)V

    return-void
.end method
