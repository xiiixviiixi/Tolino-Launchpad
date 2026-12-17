.class public final synthetic Lj$/util/stream/-$$Lambda$Node$fa69PlTVbbnR3yr46T9Wo0_bIhg;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lj$/util/function/Consumer;


# static fields
.field public static final synthetic INSTANCE:Lj$/util/stream/-$$Lambda$Node$fa69PlTVbbnR3yr46T9Wo0_bIhg;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lj$/util/stream/-$$Lambda$Node$fa69PlTVbbnR3yr46T9Wo0_bIhg;

    invoke-direct {v0}, Lj$/util/stream/-$$Lambda$Node$fa69PlTVbbnR3yr46T9Wo0_bIhg;-><init>()V

    sput-object v0, Lj$/util/stream/-$$Lambda$Node$fa69PlTVbbnR3yr46T9Wo0_bIhg;->INSTANCE:Lj$/util/stream/-$$Lambda$Node$fa69PlTVbbnR3yr46T9Wo0_bIhg;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 0

    invoke-static {}, Lj$/util/stream/Node$-CC;->lambda$truncate$0()V

    return-void
.end method

.method public synthetic andThen(Lj$/util/function/Consumer;)Lj$/util/function/Consumer;
    .locals 0

    invoke-static {p0, p1}, Lj$/util/function/Consumer$-CC;->$default$andThen(Lj$/util/function/Consumer;Lj$/util/function/Consumer;)Lj$/util/function/Consumer;

    move-result-object p1

    return-object p1
.end method
