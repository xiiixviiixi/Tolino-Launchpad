.class public Lde/telekom/epub/skoti/persistence/SkotiChapterData;
.super Ljava/lang/Object;
.source "SkotiChapterData.java"


# instance fields
.field private chapterNr:J

.field private charLength:J

.field private charPosition:J

.field private primaryKey:I

.field private stableBookID:Ljava/lang/String;

.field private wordCount:J


# direct methods
.method public constructor <init>(Ljava/lang/String;JJJJ)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->stableBookID:Ljava/lang/String;

    .line 33
    iput-wide p2, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->chapterNr:J

    .line 34
    iput-wide p4, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->wordCount:J

    .line 35
    iput-wide p6, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->charLength:J

    .line 36
    iput-wide p8, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->charPosition:J

    const/4 p1, 0x0

    .line 37
    iput p1, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->primaryKey:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;JJJJI)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->stableBookID:Ljava/lang/String;

    .line 43
    iput-wide p2, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->chapterNr:J

    .line 44
    iput-wide p4, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->wordCount:J

    .line 45
    iput-wide p6, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->charLength:J

    .line 46
    iput-wide p8, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->charPosition:J

    .line 47
    iput p10, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->primaryKey:I

    return-void
.end method


# virtual methods
.method public getChapterNr()J
    .locals 2

    .line 79
    iget-wide v0, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->chapterNr:J

    return-wide v0
.end method

.method public getCharLength()J
    .locals 2

    .line 87
    iget-wide v0, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->charLength:J

    return-wide v0
.end method

.method public getCharPosition()J
    .locals 2

    .line 91
    iget-wide v0, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->charPosition:J

    return-wide v0
.end method

.method public getPrimaryKey()I
    .locals 1

    .line 75
    iget v0, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->primaryKey:I

    return v0
.end method

.method public getStableBookID()Ljava/lang/String;
    .locals 1

    .line 83
    iget-object v0, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->stableBookID:Ljava/lang/String;

    return-object v0
.end method

.method public getWordCount()J
    .locals 2

    .line 95
    iget-wide v0, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->wordCount:J

    return-wide v0
.end method

.method public setChapterNr(J)V
    .locals 0

    .line 59
    iput-wide p1, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->chapterNr:J

    return-void
.end method

.method public setCharLength(J)V
    .locals 0

    .line 63
    iput-wide p1, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->charLength:J

    return-void
.end method

.method public setCharPosition(J)V
    .locals 0

    .line 67
    iput-wide p1, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->charPosition:J

    return-void
.end method

.method public setPrimaryKey(I)V
    .locals 0

    .line 51
    iput p1, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->primaryKey:I

    return-void
.end method

.method public setStableBookID(Ljava/lang/String;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->stableBookID:Ljava/lang/String;

    return-void
.end method

.method public setWordCount(J)V
    .locals 0

    .line 71
    iput-wide p1, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->wordCount:J

    return-void
.end method
