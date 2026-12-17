.class public final synthetic Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$S6lT9jvFd_C2aH9mYP8SaS5tjqQ;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$S6lT9jvFd_C2aH9mYP8SaS5tjqQ;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$S6lT9jvFd_C2aH9mYP8SaS5tjqQ;

    invoke-direct {v0}, Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$S6lT9jvFd_C2aH9mYP8SaS5tjqQ;-><init>()V

    sput-object v0, Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$S6lT9jvFd_C2aH9mYP8SaS5tjqQ;->INSTANCE:Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$S6lT9jvFd_C2aH9mYP8SaS5tjqQ;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lde/telekom/epub/tracking/MetricsHelper$NetDbStatus;

    invoke-static {p1}, Lde/telekom/epub/tracking/MetricsHelper;->lambda$S6lT9jvFd_C2aH9mYP8SaS5tjqQ(Lde/telekom/epub/tracking/MetricsHelper$NetDbStatus;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    check-cast p1, Lio/reactivex/rxjava3/core/ObservableSource;

    return-object p1
.end method
