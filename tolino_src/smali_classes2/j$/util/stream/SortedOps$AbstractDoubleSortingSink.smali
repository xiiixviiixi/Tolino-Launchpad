.class abstract Lj$/util/stream/SortedOps$AbstractDoubleSortingSink;
.super Lj$/util/stream/Sink$ChainedDouble;
.source ""


# instance fields
.field protected cancellationWasRequested:Z


# direct methods
.method constructor <init>(Lj$/util/stream/Sink;)V
    .locals 0

    .line 619
    .local p1, "downstream":Lj$/util/stream/Sink;, "Ljava/util/stream/Sink<-Ljava/lang/Double;>;"
    invoke-direct {p0, p1}, Lj$/util/stream/Sink$ChainedDouble;-><init>(Lj$/util/stream/Sink;)V

    .line 620
    return-void
.end method


# virtual methods
.method public final cancellationRequested()Z
    .locals 1

    .line 624
    const/4 v0, 0x1

    iput-boolean v0, p0, Lj$/util/stream/SortedOps$AbstractDoubleSortingSink;->cancellationWasRequested:Z

    .line 625
    const/4 v0, 0x0

    return v0
.end method
