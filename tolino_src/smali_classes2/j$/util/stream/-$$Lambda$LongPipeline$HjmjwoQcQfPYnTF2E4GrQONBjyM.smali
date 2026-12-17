.class public final synthetic Lj$/util/stream/-$$Lambda$LongPipeline$HjmjwoQcQfPYnTF2E4GrQONBjyM;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lj$/util/function/LongUnaryOperator;


# static fields
.field public static final synthetic INSTANCE:Lj$/util/stream/-$$Lambda$LongPipeline$HjmjwoQcQfPYnTF2E4GrQONBjyM;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lj$/util/stream/-$$Lambda$LongPipeline$HjmjwoQcQfPYnTF2E4GrQONBjyM;

    invoke-direct {v0}, Lj$/util/stream/-$$Lambda$LongPipeline$HjmjwoQcQfPYnTF2E4GrQONBjyM;-><init>()V

    sput-object v0, Lj$/util/stream/-$$Lambda$LongPipeline$HjmjwoQcQfPYnTF2E4GrQONBjyM;->INSTANCE:Lj$/util/stream/-$$Lambda$LongPipeline$HjmjwoQcQfPYnTF2E4GrQONBjyM;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic andThen(Lj$/util/function/LongUnaryOperator;)Lj$/util/function/LongUnaryOperator;
    .locals 0

    invoke-static {p0, p1}, Lj$/util/function/LongUnaryOperator$-CC;->$default$andThen(Lj$/util/function/LongUnaryOperator;Lj$/util/function/LongUnaryOperator;)Lj$/util/function/LongUnaryOperator;

    move-result-object p1

    return-object p1
.end method

.method public final applyAsLong(J)J
    .locals 0

    invoke-static {}, Lj$/util/stream/LongPipeline;->lambda$count$4()J

    const-wide/16 p1, 0x1

    return-wide p1
.end method

.method public synthetic compose(Lj$/util/function/LongUnaryOperator;)Lj$/util/function/LongUnaryOperator;
    .locals 0

    invoke-static {p0, p1}, Lj$/util/function/LongUnaryOperator$-CC;->$default$compose(Lj$/util/function/LongUnaryOperator;Lj$/util/function/LongUnaryOperator;)Lj$/util/function/LongUnaryOperator;

    move-result-object p1

    return-object p1
.end method
