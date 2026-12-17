.class public final synthetic Lj$/util/stream/-$$Lambda$DoublePipeline$V2mM4_kocaa0EZ7g04Qc6_Yd13E;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lj$/util/function/DoubleToLongFunction;


# static fields
.field public static final synthetic INSTANCE:Lj$/util/stream/-$$Lambda$DoublePipeline$V2mM4_kocaa0EZ7g04Qc6_Yd13E;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lj$/util/stream/-$$Lambda$DoublePipeline$V2mM4_kocaa0EZ7g04Qc6_Yd13E;

    invoke-direct {v0}, Lj$/util/stream/-$$Lambda$DoublePipeline$V2mM4_kocaa0EZ7g04Qc6_Yd13E;-><init>()V

    sput-object v0, Lj$/util/stream/-$$Lambda$DoublePipeline$V2mM4_kocaa0EZ7g04Qc6_Yd13E;->INSTANCE:Lj$/util/stream/-$$Lambda$DoublePipeline$V2mM4_kocaa0EZ7g04Qc6_Yd13E;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyAsLong(D)J
    .locals 0

    invoke-static {}, Lj$/util/stream/DoublePipeline;->lambda$count$7()J

    const-wide/16 p1, 0x1

    return-wide p1
.end method
