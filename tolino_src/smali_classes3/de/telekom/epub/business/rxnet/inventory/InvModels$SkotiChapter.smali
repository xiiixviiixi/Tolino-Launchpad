.class public final Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;
.super Ljava/lang/Object;
.source "InvModels.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/rxnet/inventory/InvModels;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SkotiChapter"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0014\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B%\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0007J\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0003H\u00c6\u0003J1\u0010\u0016\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u0017\u001a\u00020\u00182\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001a\u001a\u00020\u001bH\u00d6\u0001J\t\u0010\u001c\u001a\u00020\u001dH\u00d6\u0001R\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0008\u0010\t\"\u0004\u0008\n\u0010\u000bR\u001a\u0010\u0006\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\t\"\u0004\u0008\r\u0010\u000bR\u001a\u0010\u0005\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\t\"\u0004\u0008\u000f\u0010\u000bR\u001a\u0010\u0004\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0010\u0010\t\"\u0004\u0008\u0011\u0010\u000b\u00a8\u0006\u001e"
    }
    d2 = {
        "Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;",
        "",
        "chapterNo",
        "",
        "wordCount",
        "charPosition",
        "charLength",
        "(JJJJ)V",
        "getChapterNo",
        "()J",
        "setChapterNo",
        "(J)V",
        "getCharLength",
        "setCharLength",
        "getCharPosition",
        "setCharPosition",
        "getWordCount",
        "setWordCount",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
        "",
        "ePub_V200_eInk_api19Release"
    }
    k = 0x1
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# instance fields
.field private chapterNo:J

.field private charLength:J

.field private charPosition:J

.field private wordCount:J


# direct methods
.method public constructor <init>(JJJJ)V
    .locals 0

    .line 374
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 375
    iput-wide p1, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->chapterNo:J

    .line 376
    iput-wide p3, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->wordCount:J

    .line 377
    iput-wide p5, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->charPosition:J

    .line 378
    iput-wide p7, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->charLength:J

    return-void
.end method

.method public static synthetic copy$default(Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;JJJJILjava/lang/Object;)Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;
    .locals 9

    move-object v0, p0

    and-int/lit8 v1, p9, 0x1

    if-eqz v1, :cond_0

    iget-wide v1, v0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->chapterNo:J

    goto :goto_0

    :cond_0
    move-wide v1, p1

    :goto_0
    and-int/lit8 v3, p9, 0x2

    if-eqz v3, :cond_1

    iget-wide v3, v0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->wordCount:J

    goto :goto_1

    :cond_1
    move-wide v3, p3

    :goto_1
    and-int/lit8 v5, p9, 0x4

    if-eqz v5, :cond_2

    iget-wide v5, v0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->charPosition:J

    goto :goto_2

    :cond_2
    move-wide v5, p5

    :goto_2
    and-int/lit8 v7, p9, 0x8

    if-eqz v7, :cond_3

    iget-wide v7, v0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->charLength:J

    goto :goto_3

    :cond_3
    move-wide/from16 v7, p7

    :goto_3
    move-wide p1, v1

    move-wide p3, v3

    move-wide p5, v5

    move-wide/from16 p7, v7

    invoke-virtual/range {p0 .. p8}, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->copy(JJJJ)Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->chapterNo:J

    return-wide v0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->wordCount:J

    return-wide v0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->charPosition:J

    return-wide v0
.end method

.method public final component4()J
    .locals 2

    iget-wide v0, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->charLength:J

    return-wide v0
.end method

.method public final copy(JJJJ)Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;
    .locals 10

    new-instance v9, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;

    move-object v0, v9

    move-wide v1, p1

    move-wide v3, p3

    move-wide v5, p5

    move-wide/from16 v7, p7

    invoke-direct/range {v0 .. v8}, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;-><init>(JJJJ)V

    return-object v9
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;

    iget-wide v3, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->chapterNo:J

    iget-wide v5, p1, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->chapterNo:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->wordCount:J

    iget-wide v5, p1, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->wordCount:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->charPosition:J

    iget-wide v5, p1, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->charPosition:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget-wide v3, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->charLength:J

    iget-wide v5, p1, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->charLength:J

    cmp-long p1, v3, v5

    if-eqz p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getChapterNo()J
    .locals 2

    .line 375
    iget-wide v0, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->chapterNo:J

    return-wide v0
.end method

.method public final getCharLength()J
    .locals 2

    .line 378
    iget-wide v0, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->charLength:J

    return-wide v0
.end method

.method public final getCharPosition()J
    .locals 2

    .line 377
    iget-wide v0, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->charPosition:J

    return-wide v0
.end method

.method public final getWordCount()J
    .locals 2

    .line 376
    iget-wide v0, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->wordCount:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 3

    iget-wide v0, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->chapterNo:J

    invoke-static {v0, v1}, L$r8$backportedMethods$utility$Long$1$hashCode;->hashCode(J)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->wordCount:J

    invoke-static {v1, v2}, L$r8$backportedMethods$utility$Long$1$hashCode;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->charPosition:J

    invoke-static {v1, v2}, L$r8$backportedMethods$utility$Long$1$hashCode;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->charLength:J

    invoke-static {v1, v2}, L$r8$backportedMethods$utility$Long$1$hashCode;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public final setChapterNo(J)V
    .locals 0

    .line 375
    iput-wide p1, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->chapterNo:J

    return-void
.end method

.method public final setCharLength(J)V
    .locals 0

    .line 378
    iput-wide p1, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->charLength:J

    return-void
.end method

.method public final setCharPosition(J)V
    .locals 0

    .line 377
    iput-wide p1, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->charPosition:J

    return-void
.end method

.method public final setWordCount(J)V
    .locals 0

    .line 376
    iput-wide p1, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->wordCount:J

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SkotiChapter(chapterNo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->chapterNo:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", wordCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->wordCount:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", charPosition="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->charPosition:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", charLength="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;->charLength:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
