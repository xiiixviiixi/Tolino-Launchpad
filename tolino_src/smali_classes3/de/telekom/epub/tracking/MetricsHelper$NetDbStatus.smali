.class Lde/telekom/epub/tracking/MetricsHelper$NetDbStatus;
.super Ljava/lang/Object;
.source "MetricsHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/tracking/MetricsHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NetDbStatus"
.end annotation


# instance fields
.field final firstSentMetricId:J

.field final httpCode:I

.field final lastSentMetricId:J


# direct methods
.method public constructor <init>(IJJ)V
    .locals 0

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    iput p1, p0, Lde/telekom/epub/tracking/MetricsHelper$NetDbStatus;->httpCode:I

    .line 81
    iput-wide p2, p0, Lde/telekom/epub/tracking/MetricsHelper$NetDbStatus;->firstSentMetricId:J

    .line 82
    iput-wide p4, p0, Lde/telekom/epub/tracking/MetricsHelper$NetDbStatus;->lastSentMetricId:J

    return-void
.end method
