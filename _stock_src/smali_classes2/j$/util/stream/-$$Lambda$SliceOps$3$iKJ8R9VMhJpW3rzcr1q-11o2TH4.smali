.class public final synthetic Lj$/util/stream/-$$Lambda$SliceOps$3$iKJ8R9VMhJpW3rzcr1q-11o2TH4;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lj$/util/function/IntFunction;


# static fields
.field public static final synthetic INSTANCE:Lj$/util/stream/-$$Lambda$SliceOps$3$iKJ8R9VMhJpW3rzcr1q-11o2TH4;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lj$/util/stream/-$$Lambda$SliceOps$3$iKJ8R9VMhJpW3rzcr1q-11o2TH4;

    invoke-direct {v0}, Lj$/util/stream/-$$Lambda$SliceOps$3$iKJ8R9VMhJpW3rzcr1q-11o2TH4;-><init>()V

    sput-object v0, Lj$/util/stream/-$$Lambda$SliceOps$3$iKJ8R9VMhJpW3rzcr1q-11o2TH4;->INSTANCE:Lj$/util/stream/-$$Lambda$SliceOps$3$iKJ8R9VMhJpW3rzcr1q-11o2TH4;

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

    invoke-static {p1}, Lj$/util/stream/SliceOps$3;->lambda$opEvaluateParallelLazy$0(I)[Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method
