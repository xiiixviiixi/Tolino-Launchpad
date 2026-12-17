.class Lde/telekom/epub/utils/Benchmarker$PageTurn;
.super Ljava/lang/Object;
.source "Benchmarker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/utils/Benchmarker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "PageTurn"
.end annotation


# instance fields
.field chapter:Ljava/lang/String;

.field ended:J

.field pagenumber:I

.field started:J

.field type:Ljava/lang/String;

.field viewport:I


# direct methods
.method constructor <init>()V
    .locals 0

    .line 138
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method getDuration()J
    .locals 4

    .line 150
    iget-wide v0, p0, Lde/telekom/epub/utils/Benchmarker$PageTurn;->ended:J

    iget-wide v2, p0, Lde/telekom/epub/utils/Benchmarker$PageTurn;->started:J

    sub-long/2addr v0, v2

    return-wide v0
.end method
