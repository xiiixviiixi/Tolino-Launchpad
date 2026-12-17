.class public final synthetic Lj$/util/stream/-$$Lambda$IntPipeline$Q_Wb7uDnZZMCasMbsGNAwSlprMo;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lj$/util/function/IntToLongFunction;


# static fields
.field public static final synthetic INSTANCE:Lj$/util/stream/-$$Lambda$IntPipeline$Q_Wb7uDnZZMCasMbsGNAwSlprMo;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lj$/util/stream/-$$Lambda$IntPipeline$Q_Wb7uDnZZMCasMbsGNAwSlprMo;

    invoke-direct {v0}, Lj$/util/stream/-$$Lambda$IntPipeline$Q_Wb7uDnZZMCasMbsGNAwSlprMo;-><init>()V

    sput-object v0, Lj$/util/stream/-$$Lambda$IntPipeline$Q_Wb7uDnZZMCasMbsGNAwSlprMo;->INSTANCE:Lj$/util/stream/-$$Lambda$IntPipeline$Q_Wb7uDnZZMCasMbsGNAwSlprMo;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyAsLong(I)J
    .locals 2

    invoke-static {}, Lj$/util/stream/IntPipeline;->lambda$count$1()J

    const-wide/16 v0, 0x1

    return-wide v0
.end method
