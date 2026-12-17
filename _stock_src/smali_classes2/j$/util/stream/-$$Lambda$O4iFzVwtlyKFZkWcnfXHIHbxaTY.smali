.class public final synthetic Lj$/util/stream/-$$Lambda$O4iFzVwtlyKFZkWcnfXHIHbxaTY;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lj$/util/function/BinaryOperator;


# static fields
.field public static final synthetic INSTANCE:Lj$/util/stream/-$$Lambda$O4iFzVwtlyKFZkWcnfXHIHbxaTY;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lj$/util/stream/-$$Lambda$O4iFzVwtlyKFZkWcnfXHIHbxaTY;

    invoke-direct {v0}, Lj$/util/stream/-$$Lambda$O4iFzVwtlyKFZkWcnfXHIHbxaTY;-><init>()V

    sput-object v0, Lj$/util/stream/-$$Lambda$O4iFzVwtlyKFZkWcnfXHIHbxaTY;->INSTANCE:Lj$/util/stream/-$$Lambda$O4iFzVwtlyKFZkWcnfXHIHbxaTY;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic andThen(Lj$/util/function/Function;)Lj$/util/function/BiFunction;
    .locals 0

    invoke-static {p0, p1}, Lj$/util/function/BiFunction$-CC;->$default$andThen(Lj$/util/function/BiFunction;Lj$/util/function/Function;)Lj$/util/function/BiFunction;

    move-result-object p1

    return-object p1
.end method

.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    new-instance v0, Lj$/util/stream/Nodes$ConcNode$OfInt;

    check-cast p1, Lj$/util/stream/Node$OfInt;

    check-cast p2, Lj$/util/stream/Node$OfInt;

    invoke-direct {v0, p1, p2}, Lj$/util/stream/Nodes$ConcNode$OfInt;-><init>(Lj$/util/stream/Node$OfInt;Lj$/util/stream/Node$OfInt;)V

    return-object v0
.end method
