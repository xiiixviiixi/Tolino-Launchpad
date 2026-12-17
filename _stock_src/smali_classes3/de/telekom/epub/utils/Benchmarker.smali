.class public Lde/telekom/epub/utils/Benchmarker;
.super Ljava/lang/Object;
.source "Benchmarker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/utils/Benchmarker$PageTurn;
    }
.end annotation


# static fields
.field public static final ENABLED:Z = false

.field public static PAGE_TURN_TYPE_NEXT:Ljava/lang/String; = "NEXT"

.field public static PAGE_TURN_TYPE_PREV:Ljava/lang/String; = "PREV"

.field private static bookInfo:Ljava/lang/String; = ""

.field private static currentPageTurnStartTime:J

.field private static currentPageTurnType:Ljava/lang/String;

.field private static openBookDone:J

.field private static openBookStart:J

.field private static pageturns:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/utils/Benchmarker$PageTurn;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lde/telekom/epub/utils/Benchmarker;->pageturns:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static endBenchmark()V
    .locals 0

    return-void
.end method

.method public static endPageTurn(IILjava/lang/String;)V
    .locals 0

    return-void
.end method

.method private static getAverage()J
    .locals 6

    .line 110
    sget-object v0, Lde/telekom/epub/utils/Benchmarker;->pageturns:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/utils/Benchmarker$PageTurn;

    .line 111
    iget-object v5, v3, Lde/telekom/epub/utils/Benchmarker$PageTurn;->type:Ljava/lang/String;

    if-eqz v5, :cond_0

    iget-object v5, v3, Lde/telekom/epub/utils/Benchmarker$PageTurn;->type:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-le v5, v4, :cond_0

    .line 112
    invoke-virtual {v3}, Lde/telekom/epub/utils/Benchmarker$PageTurn;->getDuration()J

    move-result-wide v3

    add-long/2addr v1, v3

    goto :goto_0

    .line 115
    :cond_1
    sget-object v0, Lde/telekom/epub/utils/Benchmarker;->pageturns:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    sget-object v0, Lde/telekom/epub/utils/Benchmarker;->pageturns:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    :goto_1
    int-to-long v3, v4

    div-long/2addr v1, v3

    return-wide v1
.end method

.method private static getFastest()J
    .locals 7

    .line 130
    sget-object v0, Lde/telekom/epub/utils/Benchmarker;->pageturns:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/32 v1, 0x5f55dd4

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/utils/Benchmarker$PageTurn;

    .line 131
    invoke-virtual {v3}, Lde/telekom/epub/utils/Benchmarker$PageTurn;->getDuration()J

    move-result-wide v4

    cmp-long v6, v1, v4

    if-lez v6, :cond_0

    iget-object v4, v3, Lde/telekom/epub/utils/Benchmarker$PageTurn;->type:Ljava/lang/String;

    if-eqz v4, :cond_0

    .line 132
    invoke-virtual {v3}, Lde/telekom/epub/utils/Benchmarker$PageTurn;->getDuration()J

    move-result-wide v1

    goto :goto_0

    :cond_1
    return-wide v1
.end method

.method private static getSlowest()J
    .locals 7

    .line 120
    sget-object v0, Lde/telekom/epub/utils/Benchmarker;->pageturns:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/utils/Benchmarker$PageTurn;

    .line 121
    invoke-virtual {v3}, Lde/telekom/epub/utils/Benchmarker$PageTurn;->getDuration()J

    move-result-wide v4

    cmp-long v6, v1, v4

    if-gez v6, :cond_0

    iget-object v4, v3, Lde/telekom/epub/utils/Benchmarker$PageTurn;->type:Ljava/lang/String;

    if-eqz v4, :cond_0

    .line 122
    invoke-virtual {v3}, Lde/telekom/epub/utils/Benchmarker$PageTurn;->getDuration()J

    move-result-wide v1

    goto :goto_0

    :cond_1
    return-wide v1
.end method

.method private static reset()V
    .locals 3

    const-wide/16 v0, -0x1

    .line 101
    sput-wide v0, Lde/telekom/epub/utils/Benchmarker;->openBookStart:J

    .line 102
    sput-wide v0, Lde/telekom/epub/utils/Benchmarker;->openBookDone:J

    .line 103
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    sput-object v2, Lde/telekom/epub/utils/Benchmarker;->pageturns:Ljava/util/List;

    .line 104
    sput-wide v0, Lde/telekom/epub/utils/Benchmarker;->currentPageTurnStartTime:J

    const-string v0, ""

    .line 105
    sput-object v0, Lde/telekom/epub/utils/Benchmarker;->currentPageTurnType:Ljava/lang/String;

    return-void
.end method

.method public static setBookInfo(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public static setOpenBookDone()V
    .locals 0

    return-void
.end method

.method public static setOpenBookStart()V
    .locals 0

    return-void
.end method

.method public static startPageTurn(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method private static writeToFile(JLjava/lang/String;)V
    .locals 3

    .line 92
    :try_start_0
    new-instance v0, Ljava/io/PrintWriter;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/sdcard/benchmark_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, ".txt"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/PrintWriter;-><init>(Ljava/lang/String;)V

    .line 93
    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 94
    invoke-virtual {v0}, Ljava/io/PrintWriter;->close()V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 96
    invoke-virtual {p0}, Ljava/io/FileNotFoundException;->printStackTrace()V

    :goto_0
    return-void
.end method
