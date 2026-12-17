.class public final synthetic Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$18Ov553JUScHr5Hgj5yyMISvMmY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$18Ov553JUScHr5Hgj5yyMISvMmY;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$18Ov553JUScHr5Hgj5yyMISvMmY;

    invoke-direct {v0}, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$18Ov553JUScHr5Hgj5yyMISvMmY;-><init>()V

    sput-object v0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$18Ov553JUScHr5Hgj5yyMISvMmY;->INSTANCE:Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$18Ov553JUScHr5Hgj5yyMISvMmY;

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

    invoke-static {p1}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->lambda$isOnline$12(Lretrofit2/Response;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
