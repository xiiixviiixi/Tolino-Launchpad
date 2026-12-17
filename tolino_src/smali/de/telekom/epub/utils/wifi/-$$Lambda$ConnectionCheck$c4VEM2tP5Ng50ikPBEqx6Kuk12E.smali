.class public final synthetic Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$c4VEM2tP5Ng50ikPBEqx6Kuk12E;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$c4VEM2tP5Ng50ikPBEqx6Kuk12E;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$c4VEM2tP5Ng50ikPBEqx6Kuk12E;

    invoke-direct {v0}, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$c4VEM2tP5Ng50ikPBEqx6Kuk12E;-><init>()V

    sput-object v0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$c4VEM2tP5Ng50ikPBEqx6Kuk12E;->INSTANCE:Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$c4VEM2tP5Ng50ikPBEqx6Kuk12E;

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

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {p1}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->lambda$hasConnectionSilent$7(Ljava/lang/Boolean;)V

    return-void
.end method
