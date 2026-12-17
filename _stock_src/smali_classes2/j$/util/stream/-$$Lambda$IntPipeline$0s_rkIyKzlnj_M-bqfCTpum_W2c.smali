.class public final synthetic Lj$/util/stream/-$$Lambda$IntPipeline$0s_rkIyKzlnj_M-bqfCTpum_W2c;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lj$/util/function/ObjIntConsumer;


# static fields
.field public static final synthetic INSTANCE:Lj$/util/stream/-$$Lambda$IntPipeline$0s_rkIyKzlnj_M-bqfCTpum_W2c;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lj$/util/stream/-$$Lambda$IntPipeline$0s_rkIyKzlnj_M-bqfCTpum_W2c;

    invoke-direct {v0}, Lj$/util/stream/-$$Lambda$IntPipeline$0s_rkIyKzlnj_M-bqfCTpum_W2c;-><init>()V

    sput-object v0, Lj$/util/stream/-$$Lambda$IntPipeline$0s_rkIyKzlnj_M-bqfCTpum_W2c;->INSTANCE:Lj$/util/stream/-$$Lambda$IntPipeline$0s_rkIyKzlnj_M-bqfCTpum_W2c;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;I)V
    .locals 0

    check-cast p1, [J

    invoke-static {p1, p2}, Lj$/util/stream/IntPipeline;->lambda$average$3([JI)V

    return-void
.end method
