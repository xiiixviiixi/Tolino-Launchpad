.class public final synthetic Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$5scFiGHLro17eNOYUm1gf2XOOuQ;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$5scFiGHLro17eNOYUm1gf2XOOuQ;->f$0:Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$5scFiGHLro17eNOYUm1gf2XOOuQ;->f$0:Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;

    check-cast p1, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;

    invoke-virtual {v0, p1}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->lambda$performSyncOperations$8$CommandPutSyncAll(Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;)Lorg/reactivestreams/Publisher;

    move-result-object p1

    return-object p1
.end method
