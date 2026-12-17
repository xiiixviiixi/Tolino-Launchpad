.class public final synthetic Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRemoteInventory$av7MTQyj0bzbbw1p5YHrBC7lhSw;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRemoteInventory$av7MTQyj0bzbbw1p5YHrBC7lhSw;->f$0:Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRemoteInventory$av7MTQyj0bzbbw1p5YHrBC7lhSw;->f$0:Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;

    check-cast p1, Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;

    invoke-virtual {v0, p1}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->lambda$actualExecute$4$CommandGetRemoteInventory(Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;)V

    return-void
.end method
