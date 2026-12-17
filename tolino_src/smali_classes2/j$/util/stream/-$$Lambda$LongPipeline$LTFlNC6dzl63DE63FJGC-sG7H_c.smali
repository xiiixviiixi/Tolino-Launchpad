.class public final synthetic Lj$/util/stream/-$$Lambda$LongPipeline$LTFlNC6dzl63DE63FJGC-sG7H_c;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lj$/util/function/IntFunction;


# static fields
.field public static final synthetic INSTANCE:Lj$/util/stream/-$$Lambda$LongPipeline$LTFlNC6dzl63DE63FJGC-sG7H_c;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lj$/util/stream/-$$Lambda$LongPipeline$LTFlNC6dzl63DE63FJGC-sG7H_c;

    invoke-direct {v0}, Lj$/util/stream/-$$Lambda$LongPipeline$LTFlNC6dzl63DE63FJGC-sG7H_c;-><init>()V

    sput-object v0, Lj$/util/stream/-$$Lambda$LongPipeline$LTFlNC6dzl63DE63FJGC-sG7H_c;->INSTANCE:Lj$/util/stream/-$$Lambda$LongPipeline$LTFlNC6dzl63DE63FJGC-sG7H_c;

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

    invoke-static {p1}, Lj$/util/stream/LongPipeline;->lambda$toArray$6(I)[Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method
