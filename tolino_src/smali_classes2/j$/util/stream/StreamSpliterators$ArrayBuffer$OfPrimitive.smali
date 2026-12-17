.class abstract Lj$/util/stream/StreamSpliterators$ArrayBuffer$OfPrimitive;
.super Lj$/util/stream/StreamSpliterators$ArrayBuffer;
.source ""


# instance fields
.field index:I


# direct methods
.method constructor <init>()V
    .locals 0

    .line 1473
    .local p0, "this":Lj$/util/stream/StreamSpliterators$ArrayBuffer$OfPrimitive;, "Ljava/util/stream/StreamSpliterators$ArrayBuffer$OfPrimitive<TT_CONS;>;"
    invoke-direct {p0}, Lj$/util/stream/StreamSpliterators$ArrayBuffer;-><init>()V

    return-void
.end method


# virtual methods
.method abstract forEach(Ljava/lang/Object;J)V
.end method

.method reset()V
    .locals 1

    .line 1478
    .local p0, "this":Lj$/util/stream/StreamSpliterators$ArrayBuffer$OfPrimitive;, "Ljava/util/stream/StreamSpliterators$ArrayBuffer$OfPrimitive<TT_CONS;>;"
    const/4 v0, 0x0

    iput v0, p0, Lj$/util/stream/StreamSpliterators$ArrayBuffer$OfPrimitive;->index:I

    .line 1479
    return-void
.end method
