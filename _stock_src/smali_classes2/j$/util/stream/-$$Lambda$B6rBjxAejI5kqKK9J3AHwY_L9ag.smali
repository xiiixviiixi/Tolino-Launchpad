.class public final synthetic Lj$/util/stream/-$$Lambda$B6rBjxAejI5kqKK9J3AHwY_L9ag;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lj$/util/function/LongFunction;


# static fields
.field public static final synthetic INSTANCE:Lj$/util/stream/-$$Lambda$B6rBjxAejI5kqKK9J3AHwY_L9ag;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lj$/util/stream/-$$Lambda$B6rBjxAejI5kqKK9J3AHwY_L9ag;

    invoke-direct {v0}, Lj$/util/stream/-$$Lambda$B6rBjxAejI5kqKK9J3AHwY_L9ag;-><init>()V

    sput-object v0, Lj$/util/stream/-$$Lambda$B6rBjxAejI5kqKK9J3AHwY_L9ag;->INSTANCE:Lj$/util/stream/-$$Lambda$B6rBjxAejI5kqKK9J3AHwY_L9ag;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(J)Ljava/lang/Object;
    .locals 0

    invoke-static {p1, p2}, Lj$/util/stream/Nodes;->intBuilder(J)Lj$/util/stream/Node$Builder$OfInt;

    move-result-object p1

    return-object p1
.end method
