.class public final synthetic Lj$/util/stream/-$$Lambda$DoublePipeline$btJQIF5a5bk658mbj9AIl0UV19Q;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lj$/util/function/ObjDoubleConsumer;


# static fields
.field public static final synthetic INSTANCE:Lj$/util/stream/-$$Lambda$DoublePipeline$btJQIF5a5bk658mbj9AIl0UV19Q;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lj$/util/stream/-$$Lambda$DoublePipeline$btJQIF5a5bk658mbj9AIl0UV19Q;

    invoke-direct {v0}, Lj$/util/stream/-$$Lambda$DoublePipeline$btJQIF5a5bk658mbj9AIl0UV19Q;-><init>()V

    sput-object v0, Lj$/util/stream/-$$Lambda$DoublePipeline$btJQIF5a5bk658mbj9AIl0UV19Q;->INSTANCE:Lj$/util/stream/-$$Lambda$DoublePipeline$btJQIF5a5bk658mbj9AIl0UV19Q;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;D)V
    .locals 0

    check-cast p1, [D

    invoke-static {p1, p2, p3}, Lj$/util/stream/DoublePipeline;->lambda$sum$2([DD)V

    return-void
.end method
