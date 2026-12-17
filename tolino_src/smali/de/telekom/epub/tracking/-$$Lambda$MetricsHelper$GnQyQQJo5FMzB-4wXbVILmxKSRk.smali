.class public final synthetic Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$GnQyQQJo5FMzB-4wXbVILmxKSRk;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$GnQyQQJo5FMzB-4wXbVILmxKSRk;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$GnQyQQJo5FMzB-4wXbVILmxKSRk;

    invoke-direct {v0}, Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$GnQyQQJo5FMzB-4wXbVILmxKSRk;-><init>()V

    sput-object v0, Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$GnQyQQJo5FMzB-4wXbVILmxKSRk;->INSTANCE:Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$GnQyQQJo5FMzB-4wXbVILmxKSRk;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Ljava/lang/Integer;

    invoke-static {p1}, Lde/telekom/epub/tracking/MetricsHelper;->lambda$sendMetrics$2(Ljava/lang/Integer;)V

    return-void
.end method
