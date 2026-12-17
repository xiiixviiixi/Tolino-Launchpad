.class public final synthetic Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$Zkn9EPkI-D4dPgfBB_LJrN8KeT8;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$Zkn9EPkI-D4dPgfBB_LJrN8KeT8;->f$0:Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$Zkn9EPkI-D4dPgfBB_LJrN8KeT8;->f$0:Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {v0, p1}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->lambda$performSyncOperations$4(Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;Ljava/lang/Boolean;)Lorg/reactivestreams/Publisher;

    move-result-object p1

    return-object p1
.end method
