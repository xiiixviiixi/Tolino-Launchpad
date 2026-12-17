.class public final synthetic Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$dx-VWTG0-ZCX8eF9VDOJZLF-aSE;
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

    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$dx-VWTG0-ZCX8eF9VDOJZLF-aSE;->f$0:Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$dx-VWTG0-ZCX8eF9VDOJZLF-aSE;->f$0:Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;

    check-cast p1, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;

    invoke-static {v0, p1}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->lambda$dx-VWTG0-ZCX8eF9VDOJZLF-aSE(Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;)Lio/reactivex/rxjava3/core/Flowable;

    move-result-object p1

    check-cast p1, Lorg/reactivestreams/Publisher;

    return-object p1
.end method
