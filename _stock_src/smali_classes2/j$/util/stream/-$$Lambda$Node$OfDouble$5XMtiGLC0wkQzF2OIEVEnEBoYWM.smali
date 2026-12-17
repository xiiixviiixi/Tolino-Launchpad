.class public final synthetic Lj$/util/stream/-$$Lambda$Node$OfDouble$5XMtiGLC0wkQzF2OIEVEnEBoYWM;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lj$/util/function/DoubleConsumer;


# static fields
.field public static final synthetic INSTANCE:Lj$/util/stream/-$$Lambda$Node$OfDouble$5XMtiGLC0wkQzF2OIEVEnEBoYWM;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lj$/util/stream/-$$Lambda$Node$OfDouble$5XMtiGLC0wkQzF2OIEVEnEBoYWM;

    invoke-direct {v0}, Lj$/util/stream/-$$Lambda$Node$OfDouble$5XMtiGLC0wkQzF2OIEVEnEBoYWM;-><init>()V

    sput-object v0, Lj$/util/stream/-$$Lambda$Node$OfDouble$5XMtiGLC0wkQzF2OIEVEnEBoYWM;->INSTANCE:Lj$/util/stream/-$$Lambda$Node$OfDouble$5XMtiGLC0wkQzF2OIEVEnEBoYWM;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(D)V
    .locals 0

    invoke-static {}, Lj$/util/stream/Node$OfDouble$-CC;->lambda$truncate$0()V

    return-void
.end method

.method public synthetic andThen(Lj$/util/function/DoubleConsumer;)Lj$/util/function/DoubleConsumer;
    .locals 0

    invoke-static {p0, p1}, Lj$/util/function/DoubleConsumer$-CC;->$default$andThen(Lj$/util/function/DoubleConsumer;Lj$/util/function/DoubleConsumer;)Lj$/util/function/DoubleConsumer;

    move-result-object p1

    return-object p1
.end method
