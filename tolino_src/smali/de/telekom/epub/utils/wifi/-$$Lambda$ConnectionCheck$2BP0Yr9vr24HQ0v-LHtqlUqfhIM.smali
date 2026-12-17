.class public final synthetic Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$2BP0Yr9vr24HQ0v-LHtqlUqfhIM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$2BP0Yr9vr24HQ0v-LHtqlUqfhIM;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$2BP0Yr9vr24HQ0v-LHtqlUqfhIM;

    invoke-direct {v0}, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$2BP0Yr9vr24HQ0v-LHtqlUqfhIM;-><init>()V

    sput-object v0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$2BP0Yr9vr24HQ0v-LHtqlUqfhIM;->INSTANCE:Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$2BP0Yr9vr24HQ0v-LHtqlUqfhIM;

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

    invoke-static {p1}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->lambda$isOnline$10(Lretrofit2/Response;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
