.class abstract Lj$/util/stream/SortedOps$AbstractIntSortingSink;
.super Lj$/util/stream/Sink$ChainedInt;
.source ""


# instance fields
.field protected cancellationWasRequested:Z


# direct methods
.method constructor <init>(Lj$/util/stream/Sink;)V
    .locals 0

    .line 423
    .local p1, "downstream":Lj$/util/stream/Sink;, "Ljava/util/stream/Sink<-Ljava/lang/Integer;>;"
    invoke-direct {p0, p1}, Lj$/util/stream/Sink$ChainedInt;-><init>(Lj$/util/stream/Sink;)V

    .line 424
    return-void
.end method


# virtual methods
.method public final cancellationRequested()Z
    .locals 1

    .line 428
    const/4 v0, 0x1

    iput-boolean v0, p0, Lj$/util/stream/SortedOps$AbstractIntSortingSink;->cancellationWasRequested:Z

    .line 429
    const/4 v0, 0x0

    return v0
.end method
