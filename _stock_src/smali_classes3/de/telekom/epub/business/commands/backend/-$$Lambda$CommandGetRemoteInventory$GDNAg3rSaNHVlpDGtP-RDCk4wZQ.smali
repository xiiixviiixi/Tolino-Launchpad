.class public final synthetic Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRemoteInventory$GDNAg3rSaNHVlpDGtP-RDCk4wZQ;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Predicate;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRemoteInventory$GDNAg3rSaNHVlpDGtP-RDCk4wZQ;->f$0:Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRemoteInventory$GDNAg3rSaNHVlpDGtP-RDCk4wZQ;->f$0:Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;

    check-cast p1, Lretrofit2/Response;

    invoke-virtual {v0, p1}, Lde/telekom/epub/business/commands/backend/CommandGetRemoteInventory;->lambda$actualExecute$1$CommandGetRemoteInventory(Lretrofit2/Response;)Z

    move-result p1

    return p1
.end method
