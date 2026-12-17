.class public final synthetic Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$pyssVdVMJTrEoU4xq6mBeSSNSto;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$pyssVdVMJTrEoU4xq6mBeSSNSto;->f$0:Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$pyssVdVMJTrEoU4xq6mBeSSNSto;->f$0:Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;

    invoke-static {v0}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->lambda$connectLastValidNetwork$16(Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;)V

    return-void
.end method
