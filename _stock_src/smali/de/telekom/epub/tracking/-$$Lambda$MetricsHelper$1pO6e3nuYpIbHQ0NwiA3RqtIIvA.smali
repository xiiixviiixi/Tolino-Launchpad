.class public final synthetic Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$1pO6e3nuYpIbHQ0NwiA3RqtIIvA;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$1pO6e3nuYpIbHQ0NwiA3RqtIIvA;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$1pO6e3nuYpIbHQ0NwiA3RqtIIvA;

    invoke-direct {v0}, Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$1pO6e3nuYpIbHQ0NwiA3RqtIIvA;-><init>()V

    sput-object v0, Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$1pO6e3nuYpIbHQ0NwiA3RqtIIvA;->INSTANCE:Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$1pO6e3nuYpIbHQ0NwiA3RqtIIvA;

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

    invoke-static {p1}, Lde/telekom/epub/tracking/MetricsHelper;->lambda$1pO6e3nuYpIbHQ0NwiA3RqtIIvA(Ljava/util/List;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    check-cast p1, Lio/reactivex/rxjava3/core/ObservableSource;

    return-object p1
.end method
