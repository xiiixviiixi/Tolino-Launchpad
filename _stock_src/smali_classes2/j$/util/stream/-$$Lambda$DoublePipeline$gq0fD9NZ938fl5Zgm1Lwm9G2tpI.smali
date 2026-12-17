.class public final synthetic Lj$/util/stream/-$$Lambda$DoublePipeline$gq0fD9NZ938fl5Zgm1Lwm9G2tpI;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lj$/util/function/ToDoubleFunction;


# static fields
.field public static final synthetic INSTANCE:Lj$/util/stream/-$$Lambda$DoublePipeline$gq0fD9NZ938fl5Zgm1Lwm9G2tpI;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lj$/util/stream/-$$Lambda$DoublePipeline$gq0fD9NZ938fl5Zgm1Lwm9G2tpI;

    invoke-direct {v0}, Lj$/util/stream/-$$Lambda$DoublePipeline$gq0fD9NZ938fl5Zgm1Lwm9G2tpI;-><init>()V

    sput-object v0, Lj$/util/stream/-$$Lambda$DoublePipeline$gq0fD9NZ938fl5Zgm1Lwm9G2tpI;->INSTANCE:Lj$/util/stream/-$$Lambda$DoublePipeline$gq0fD9NZ938fl5Zgm1Lwm9G2tpI;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyAsDouble(Ljava/lang/Object;)D
    .locals 2

    check-cast p1, Ljava/lang/Double;

    invoke-static {p1}, Lj$/util/stream/DoublePipeline;->lambda$distinct$0(Ljava/lang/Double;)D

    move-result-wide v0

    return-wide v0
.end method
