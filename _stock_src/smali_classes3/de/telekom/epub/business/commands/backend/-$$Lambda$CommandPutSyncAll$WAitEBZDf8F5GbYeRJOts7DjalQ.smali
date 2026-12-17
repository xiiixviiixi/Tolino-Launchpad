.class public final synthetic Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$WAitEBZDf8F5GbYeRJOts7DjalQ;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:J


# direct methods
.method public synthetic constructor <init>(J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$WAitEBZDf8F5GbYeRJOts7DjalQ;->f$0:J

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    iget-wide v0, p0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandPutSyncAll$WAitEBZDf8F5GbYeRJOts7DjalQ;->f$0:J

    check-cast p1, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;

    invoke-static {v0, v1, p1}, Lde/telekom/epub/business/commands/backend/CommandPutSyncAll;->lambda$handleSyncProblems$2(JLde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;)V

    return-void
.end method
