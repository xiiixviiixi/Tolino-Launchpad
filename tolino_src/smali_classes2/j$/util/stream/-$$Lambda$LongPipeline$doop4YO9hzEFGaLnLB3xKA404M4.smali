.class public final synthetic Lj$/util/stream/-$$Lambda$LongPipeline$doop4YO9hzEFGaLnLB3xKA404M4;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lj$/util/function/ToLongFunction;


# static fields
.field public static final synthetic INSTANCE:Lj$/util/stream/-$$Lambda$LongPipeline$doop4YO9hzEFGaLnLB3xKA404M4;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lj$/util/stream/-$$Lambda$LongPipeline$doop4YO9hzEFGaLnLB3xKA404M4;

    invoke-direct {v0}, Lj$/util/stream/-$$Lambda$LongPipeline$doop4YO9hzEFGaLnLB3xKA404M4;-><init>()V

    sput-object v0, Lj$/util/stream/-$$Lambda$LongPipeline$doop4YO9hzEFGaLnLB3xKA404M4;->INSTANCE:Lj$/util/stream/-$$Lambda$LongPipeline$doop4YO9hzEFGaLnLB3xKA404M4;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyAsLong(Ljava/lang/Object;)J
    .locals 2

    check-cast p1, Ljava/lang/Long;

    invoke-static {p1}, Lj$/util/stream/LongPipeline;->lambda$distinct$0(Ljava/lang/Long;)J

    move-result-wide v0

    return-wide v0
.end method
