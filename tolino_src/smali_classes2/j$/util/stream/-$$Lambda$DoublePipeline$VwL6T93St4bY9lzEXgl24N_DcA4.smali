.class public final synthetic Lj$/util/stream/-$$Lambda$DoublePipeline$VwL6T93St4bY9lzEXgl24N_DcA4;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lj$/util/function/IntFunction;


# static fields
.field public static final synthetic INSTANCE:Lj$/util/stream/-$$Lambda$DoublePipeline$VwL6T93St4bY9lzEXgl24N_DcA4;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lj$/util/stream/-$$Lambda$DoublePipeline$VwL6T93St4bY9lzEXgl24N_DcA4;

    invoke-direct {v0}, Lj$/util/stream/-$$Lambda$DoublePipeline$VwL6T93St4bY9lzEXgl24N_DcA4;-><init>()V

    sput-object v0, Lj$/util/stream/-$$Lambda$DoublePipeline$VwL6T93St4bY9lzEXgl24N_DcA4;->INSTANCE:Lj$/util/stream/-$$Lambda$DoublePipeline$VwL6T93St4bY9lzEXgl24N_DcA4;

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

    invoke-static {p1}, Lj$/util/stream/DoublePipeline;->lambda$toArray$9(I)[Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method
