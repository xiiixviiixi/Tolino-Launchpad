.class public final synthetic Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$Zhc5tZVYWCEvp9Rce6JFNKRIUdI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Predicate;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$Zhc5tZVYWCEvp9Rce6JFNKRIUdI;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$Zhc5tZVYWCEvp9Rce6JFNKRIUdI;

    invoke-direct {v0}, Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$Zhc5tZVYWCEvp9Rce6JFNKRIUdI;-><init>()V

    sput-object v0, Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$Zhc5tZVYWCEvp9Rce6JFNKRIUdI;->INSTANCE:Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$Zhc5tZVYWCEvp9Rce6JFNKRIUdI;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    check-cast p1, Ljava/util/List;

    invoke-static {p1}, Lde/telekom/epub/tracking/MetricsHelper;->lambda$sendMetrics$0(Ljava/util/List;)Z

    move-result p1

    return p1
.end method
