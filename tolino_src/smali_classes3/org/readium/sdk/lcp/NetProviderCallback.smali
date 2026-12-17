.class public Lorg/readium/sdk/lcp/NetProviderCallback;
.super Ljava/lang/Object;
.source "NetProviderCallback.java"

# interfaces
.implements Lcom/koushikdutta/ion/ProgressCallback;
.implements Lcom/koushikdutta/async/future/FutureCallback;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/koushikdutta/ion/ProgressCallback;",
        "Lcom/koushikdutta/async/future/FutureCallback<",
        "Ljava/io/File;",
        ">;"
    }
.end annotation


# instance fields
.field private hasEnded:Z

.field private hasStarted:Z

.field private final nativePtr:J

.field private final requestPtr:J


# direct methods
.method constructor <init>(JJ)V
    .locals 1

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 51
    iput-boolean v0, p0, Lorg/readium/sdk/lcp/NetProviderCallback;->hasStarted:Z

    .line 52
    iput-boolean v0, p0, Lorg/readium/sdk/lcp/NetProviderCallback;->hasEnded:Z

    .line 55
    iput-wide p1, p0, Lorg/readium/sdk/lcp/NetProviderCallback;->nativePtr:J

    .line 56
    iput-wide p3, p0, Lorg/readium/sdk/lcp/NetProviderCallback;->requestPtr:J

    return-void
.end method

.method private checkStart()V
    .locals 4

    .line 60
    iget-boolean v0, p0, Lorg/readium/sdk/lcp/NetProviderCallback;->hasStarted:Z

    if-nez v0, :cond_0

    .line 61
    iget-wide v0, p0, Lorg/readium/sdk/lcp/NetProviderCallback;->nativePtr:J

    iget-wide v2, p0, Lorg/readium/sdk/lcp/NetProviderCallback;->requestPtr:J

    invoke-direct {p0, v0, v1, v2, v3}, Lorg/readium/sdk/lcp/NetProviderCallback;->nativeOnRequestStarted(JJ)V

    const/4 v0, 0x1

    .line 62
    iput-boolean v0, p0, Lorg/readium/sdk/lcp/NetProviderCallback;->hasStarted:Z

    :cond_0
    return-void
.end method

.method private native nativeOnRequestCanceled(JJ)V
.end method

.method private native nativeOnRequestEnded(JJLjava/lang/String;)V
.end method

.method private native nativeOnRequestProgressed(JJF)V
.end method

.method private native nativeOnRequestStarted(JJ)V
.end method


# virtual methods
.method public onCompleted(Ljava/lang/Exception;Ljava/io/File;)V
    .locals 8

    .line 68
    invoke-direct {p0}, Lorg/readium/sdk/lcp/NetProviderCallback;->checkStart()V

    .line 69
    iget-boolean v0, p0, Lorg/readium/sdk/lcp/NetProviderCallback;->hasEnded:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 72
    iput-boolean v0, p0, Lorg/readium/sdk/lcp/NetProviderCallback;->hasEnded:Z

    .line 73
    instance-of v0, p1, Ljava/util/concurrent/CancellationException;

    if-eqz v0, :cond_1

    .line 75
    iget-wide p1, p0, Lorg/readium/sdk/lcp/NetProviderCallback;->nativePtr:J

    iget-wide v0, p0, Lorg/readium/sdk/lcp/NetProviderCallback;->requestPtr:J

    invoke-direct {p0, p1, p2, v0, v1}, Lorg/readium/sdk/lcp/NetProviderCallback;->nativeOnRequestCanceled(JJ)V

    goto :goto_0

    .line 76
    :cond_1
    instance-of v0, p1, Ljava/util/concurrent/TimeoutException;

    if-eqz v0, :cond_2

    .line 78
    iget-wide p1, p0, Lorg/readium/sdk/lcp/NetProviderCallback;->nativePtr:J

    iget-wide v0, p0, Lorg/readium/sdk/lcp/NetProviderCallback;->requestPtr:J

    invoke-direct {p0, p1, p2, v0, v1}, Lorg/readium/sdk/lcp/NetProviderCallback;->nativeOnRequestCanceled(JJ)V

    goto :goto_0

    :cond_2
    if-nez p1, :cond_3

    if-eqz p2, :cond_3

    .line 80
    iget-wide v3, p0, Lorg/readium/sdk/lcp/NetProviderCallback;->nativePtr:J

    iget-wide v5, p0, Lorg/readium/sdk/lcp/NetProviderCallback;->requestPtr:J

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lorg/readium/sdk/lcp/NetProviderCallback;->nativeOnRequestEnded(JJLjava/lang/String;)V

    goto :goto_0

    .line 83
    :cond_3
    iget-wide p1, p0, Lorg/readium/sdk/lcp/NetProviderCallback;->nativePtr:J

    iget-wide v0, p0, Lorg/readium/sdk/lcp/NetProviderCallback;->requestPtr:J

    invoke-direct {p0, p1, p2, v0, v1}, Lorg/readium/sdk/lcp/NetProviderCallback;->nativeOnRequestCanceled(JJ)V

    :goto_0
    return-void
.end method

.method public bridge synthetic onCompleted(Ljava/lang/Exception;Ljava/lang/Object;)V
    .locals 0

    .line 39
    check-cast p2, Ljava/io/File;

    invoke-virtual {p0, p1, p2}, Lorg/readium/sdk/lcp/NetProviderCallback;->onCompleted(Ljava/lang/Exception;Ljava/io/File;)V

    return-void
.end method

.method public onProgress(JJ)V
    .locals 6

    .line 89
    invoke-direct {p0}, Lorg/readium/sdk/lcp/NetProviderCallback;->checkStart()V

    cmp-long v0, p3, p1

    if-gez v0, :cond_0

    const-wide/16 p3, 0x2

    mul-long p3, p3, p1

    :cond_0
    long-to-float p1, p1

    long-to-float p2, p3

    div-float v5, p1, p2

    .line 96
    iget-wide v1, p0, Lorg/readium/sdk/lcp/NetProviderCallback;->nativePtr:J

    iget-wide v3, p0, Lorg/readium/sdk/lcp/NetProviderCallback;->requestPtr:J

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lorg/readium/sdk/lcp/NetProviderCallback;->nativeOnRequestProgressed(JJF)V

    return-void
.end method
