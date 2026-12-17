.class public final synthetic Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ACih0_iAPhilJW5Iq1EF59YFZgs;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ACih0_iAPhilJW5Iq1EF59YFZgs;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ACih0_iAPhilJW5Iq1EF59YFZgs;

    invoke-direct {v0}, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ACih0_iAPhilJW5Iq1EF59YFZgs;-><init>()V

    sput-object v0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ACih0_iAPhilJW5Iq1EF59YFZgs;->INSTANCE:Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ACih0_iAPhilJW5Iq1EF59YFZgs;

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

    check-cast p1, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    invoke-static {p1}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->lambda$hasConnectionSilent$6(Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
