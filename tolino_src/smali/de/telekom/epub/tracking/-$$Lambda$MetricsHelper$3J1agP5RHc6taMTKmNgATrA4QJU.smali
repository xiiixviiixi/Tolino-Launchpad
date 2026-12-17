.class public final synthetic Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$3J1agP5RHc6taMTKmNgATrA4QJU;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$3J1agP5RHc6taMTKmNgATrA4QJU;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$3J1agP5RHc6taMTKmNgATrA4QJU;

    invoke-direct {v0}, Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$3J1agP5RHc6taMTKmNgATrA4QJU;-><init>()V

    sput-object v0, Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$3J1agP5RHc6taMTKmNgATrA4QJU;->INSTANCE:Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$3J1agP5RHc6taMTKmNgATrA4QJU;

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

    check-cast p1, Ljava/util/List;

    invoke-static {p1}, Lde/telekom/epub/tracking/MetricsHelper;->lambda$sendMetrics$1(Ljava/util/List;)Lio/reactivex/rxjava3/core/ObservableSource;

    move-result-object p1

    return-object p1
.end method
