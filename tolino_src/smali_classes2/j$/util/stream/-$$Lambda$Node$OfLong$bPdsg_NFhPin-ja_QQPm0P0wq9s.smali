.class public final synthetic Lj$/util/stream/-$$Lambda$Node$OfLong$bPdsg_NFhPin-ja_QQPm0P0wq9s;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lj$/util/function/LongConsumer;


# static fields
.field public static final synthetic INSTANCE:Lj$/util/stream/-$$Lambda$Node$OfLong$bPdsg_NFhPin-ja_QQPm0P0wq9s;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lj$/util/stream/-$$Lambda$Node$OfLong$bPdsg_NFhPin-ja_QQPm0P0wq9s;

    invoke-direct {v0}, Lj$/util/stream/-$$Lambda$Node$OfLong$bPdsg_NFhPin-ja_QQPm0P0wq9s;-><init>()V

    sput-object v0, Lj$/util/stream/-$$Lambda$Node$OfLong$bPdsg_NFhPin-ja_QQPm0P0wq9s;->INSTANCE:Lj$/util/stream/-$$Lambda$Node$OfLong$bPdsg_NFhPin-ja_QQPm0P0wq9s;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(J)V
    .locals 0

    invoke-static {}, Lj$/util/stream/Node$OfLong$-CC;->lambda$truncate$0()V

    return-void
.end method

.method public synthetic andThen(Lj$/util/function/LongConsumer;)Lj$/util/function/LongConsumer;
    .locals 0

    invoke-static {p0, p1}, Lj$/util/function/LongConsumer$-CC;->$default$andThen(Lj$/util/function/LongConsumer;Lj$/util/function/LongConsumer;)Lj$/util/function/LongConsumer;

    move-result-object p1

    return-object p1
.end method
