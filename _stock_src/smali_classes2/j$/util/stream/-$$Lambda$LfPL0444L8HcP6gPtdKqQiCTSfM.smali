.class public final synthetic Lj$/util/stream/-$$Lambda$LfPL0444L8HcP6gPtdKqQiCTSfM;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lj$/util/function/LongFunction;


# static fields
.field public static final synthetic INSTANCE:Lj$/util/stream/-$$Lambda$LfPL0444L8HcP6gPtdKqQiCTSfM;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lj$/util/stream/-$$Lambda$LfPL0444L8HcP6gPtdKqQiCTSfM;

    invoke-direct {v0}, Lj$/util/stream/-$$Lambda$LfPL0444L8HcP6gPtdKqQiCTSfM;-><init>()V

    sput-object v0, Lj$/util/stream/-$$Lambda$LfPL0444L8HcP6gPtdKqQiCTSfM;->INSTANCE:Lj$/util/stream/-$$Lambda$LfPL0444L8HcP6gPtdKqQiCTSfM;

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

    invoke-static {p1, p2}, Lj$/util/stream/Nodes;->doubleBuilder(J)Lj$/util/stream/Node$Builder$OfDouble;

    move-result-object p1

    return-object p1
.end method
