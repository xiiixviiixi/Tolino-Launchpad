.class public final synthetic Lj$/util/stream/-$$Lambda$ReferencePipeline$n3O_UMTjTSOeDSKD1yhh_2N2rRU;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lj$/util/function/IntFunction;


# static fields
.field public static final synthetic INSTANCE:Lj$/util/stream/-$$Lambda$ReferencePipeline$n3O_UMTjTSOeDSKD1yhh_2N2rRU;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lj$/util/stream/-$$Lambda$ReferencePipeline$n3O_UMTjTSOeDSKD1yhh_2N2rRU;

    invoke-direct {v0}, Lj$/util/stream/-$$Lambda$ReferencePipeline$n3O_UMTjTSOeDSKD1yhh_2N2rRU;-><init>()V

    sput-object v0, Lj$/util/stream/-$$Lambda$ReferencePipeline$n3O_UMTjTSOeDSKD1yhh_2N2rRU;->INSTANCE:Lj$/util/stream/-$$Lambda$ReferencePipeline$n3O_UMTjTSOeDSKD1yhh_2N2rRU;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(I)Ljava/lang/Object;
    .locals 0

    invoke-static {p1}, Lj$/util/stream/ReferencePipeline;->lambda$toArray$0(I)[Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
