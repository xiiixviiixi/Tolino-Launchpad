.class public final synthetic Lj$/util/stream/-$$Lambda$SliceOps$T0eS2B9nWeCpmA7G2QlMnW3G2UA;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lj$/util/function/IntFunction;


# static fields
.field public static final synthetic INSTANCE:Lj$/util/stream/-$$Lambda$SliceOps$T0eS2B9nWeCpmA7G2QlMnW3G2UA;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lj$/util/stream/-$$Lambda$SliceOps$T0eS2B9nWeCpmA7G2QlMnW3G2UA;

    invoke-direct {v0}, Lj$/util/stream/-$$Lambda$SliceOps$T0eS2B9nWeCpmA7G2QlMnW3G2UA;-><init>()V

    sput-object v0, Lj$/util/stream/-$$Lambda$SliceOps$T0eS2B9nWeCpmA7G2QlMnW3G2UA;->INSTANCE:Lj$/util/stream/-$$Lambda$SliceOps$T0eS2B9nWeCpmA7G2QlMnW3G2UA;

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

    invoke-static {p1}, Lj$/util/stream/SliceOps;->lambda$castingArray$0(I)[Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
