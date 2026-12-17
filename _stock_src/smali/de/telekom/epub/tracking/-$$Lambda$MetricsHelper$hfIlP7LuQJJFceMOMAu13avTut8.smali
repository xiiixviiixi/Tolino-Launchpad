.class public final synthetic Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$hfIlP7LuQJJFceMOMAu13avTut8;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# instance fields
.field public final synthetic f$0:J

.field public final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(JJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$hfIlP7LuQJJFceMOMAu13avTut8;->f$0:J

    iput-wide p3, p0, Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$hfIlP7LuQJJFceMOMAu13avTut8;->f$1:J

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    iget-wide v0, p0, Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$hfIlP7LuQJJFceMOMAu13avTut8;->f$0:J

    iget-wide v2, p0, Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$hfIlP7LuQJJFceMOMAu13avTut8;->f$1:J

    check-cast p1, Lretrofit2/Response;

    invoke-static {v0, v1, v2, v3, p1}, Lde/telekom/epub/tracking/MetricsHelper;->lambda$networkCallFlow$5(JJLretrofit2/Response;)Lde/telekom/epub/tracking/MetricsHelper$NetDbStatus;

    move-result-object p1

    return-object p1
.end method
