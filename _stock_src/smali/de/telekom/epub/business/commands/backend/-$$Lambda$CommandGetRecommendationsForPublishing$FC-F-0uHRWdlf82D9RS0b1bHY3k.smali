.class public final synthetic Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRecommendationsForPublishing$FC-F-0uHRWdlf82D9RS0b1bHY3k;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRecommendationsForPublishing$FC-F-0uHRWdlf82D9RS0b1bHY3k;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRecommendationsForPublishing$FC-F-0uHRWdlf82D9RS0b1bHY3k;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRecommendationsForPublishing$FC-F-0uHRWdlf82D9RS0b1bHY3k;-><init>()V

    sput-object v0, Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRecommendationsForPublishing$FC-F-0uHRWdlf82D9RS0b1bHY3k;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$CommandGetRecommendationsForPublishing$FC-F-0uHRWdlf82D9RS0b1bHY3k;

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

    check-cast p1, Lretrofit2/Response;

    invoke-static {p1}, Lde/telekom/epub/business/commands/backend/CommandGetRecommendationsForPublishing;->lambda$getHomeScreenRecos$0(Lretrofit2/Response;)Lio/reactivex/rxjava3/core/ObservableSource;

    move-result-object p1

    return-object p1
.end method
