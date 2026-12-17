.class public final synthetic Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$38x54PCEIh93X5KySOfVfb-MfWM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;

.field public final synthetic f$1:J

.field public final synthetic f$2:Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;JLde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$38x54PCEIh93X5KySOfVfb-MfWM;->f$0:Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;

    iput-wide p2, p0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$38x54PCEIh93X5KySOfVfb-MfWM;->f$1:J

    iput-object p4, p0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$38x54PCEIh93X5KySOfVfb-MfWM;->f$2:Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$38x54PCEIh93X5KySOfVfb-MfWM;->f$0:Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;

    iget-wide v1, p0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$38x54PCEIh93X5KySOfVfb-MfWM;->f$1:J

    iget-object v3, p0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$38x54PCEIh93X5KySOfVfb-MfWM;->f$2:Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;

    check-cast p1, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;

    invoke-virtual {v0, v1, v2, v3, p1}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->lambda$performSyncOperations$7$CommandPutSyncAll(JLde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;)Lorg/reactivestreams/Publisher;

    move-result-object p1

    return-object p1
.end method
