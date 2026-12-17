.class public final synthetic Lj$/util/stream/-$$Lambda$StreamSpliterators$SliceSpliterator$OfInt$GDCU9wlqIN8f-np3lkzlBdIGmvc;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lj$/util/function/IntConsumer;


# static fields
.field public static final synthetic INSTANCE:Lj$/util/stream/-$$Lambda$StreamSpliterators$SliceSpliterator$OfInt$GDCU9wlqIN8f-np3lkzlBdIGmvc;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lj$/util/stream/-$$Lambda$StreamSpliterators$SliceSpliterator$OfInt$GDCU9wlqIN8f-np3lkzlBdIGmvc;

    invoke-direct {v0}, Lj$/util/stream/-$$Lambda$StreamSpliterators$SliceSpliterator$OfInt$GDCU9wlqIN8f-np3lkzlBdIGmvc;-><init>()V

    sput-object v0, Lj$/util/stream/-$$Lambda$StreamSpliterators$SliceSpliterator$OfInt$GDCU9wlqIN8f-np3lkzlBdIGmvc;->INSTANCE:Lj$/util/stream/-$$Lambda$StreamSpliterators$SliceSpliterator$OfInt$GDCU9wlqIN8f-np3lkzlBdIGmvc;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(I)V
    .locals 0

    invoke-static {}, Lj$/util/stream/StreamSpliterators$SliceSpliterator$OfInt;->lambda$emptyConsumer$0()V

    return-void
.end method

.method public synthetic andThen(Lj$/util/function/IntConsumer;)Lj$/util/function/IntConsumer;
    .locals 0

    invoke-static {p0, p1}, Lj$/util/function/IntConsumer$-CC;->$default$andThen(Lj$/util/function/IntConsumer;Lj$/util/function/IntConsumer;)Lj$/util/function/IntConsumer;

    move-result-object p1

    return-object p1
.end method
