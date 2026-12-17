.class public final synthetic Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRemoteInventory$AMyl6PsA9w-R1IjNp1j2D_eXqsc;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/BooleanSupplier;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRemoteInventory$AMyl6PsA9w-R1IjNp1j2D_eXqsc;->f$0:Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;

    return-void
.end method


# virtual methods
.method public final getAsBoolean()Z
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRemoteInventory$AMyl6PsA9w-R1IjNp1j2D_eXqsc;->f$0:Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;

    invoke-virtual {v0}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->lambda$actualExecute$3$CommandGetRemoteInventory()Z

    move-result v0

    return v0
.end method
