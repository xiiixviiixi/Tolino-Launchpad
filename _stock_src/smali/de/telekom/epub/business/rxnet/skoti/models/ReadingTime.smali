.class public Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;
.super Ljava/lang/Object;
.source "ReadingTime.java"


# instance fields
.field endWord:I
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "e"
    .end annotation
.end field

.field journalId:I
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "jid"
    .end annotation
.end field

.field percentage:F
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "percentage"
    .end annotation
.end field

.field stableBookId:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "stable_book_id"
    .end annotation
.end field

.field startingWord:I
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "s"
    .end annotation
.end field

.field timestampMillis:J
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "ts"
    .end annotation
.end field

.field tolinoBookshelfId:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "tolino_bookshelf_id"
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;IIIJF)V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->tolinoBookshelfId:Ljava/lang/String;

    .line 49
    iput-object p2, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->stableBookId:Ljava/lang/String;

    .line 50
    iput p3, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->journalId:I

    .line 51
    iput p4, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->startingWord:I

    .line 52
    iput p5, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->endWord:I

    .line 53
    iput-wide p6, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->timestampMillis:J

    .line 54
    iput p8, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->percentage:F

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;IIJF)V
    .locals 0

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->tolinoBookshelfId:Ljava/lang/String;

    .line 61
    iput-object p2, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->stableBookId:Ljava/lang/String;

    const/4 p1, 0x0

    .line 62
    iput p1, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->journalId:I

    .line 63
    iput p3, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->startingWord:I

    .line 64
    iput p4, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->endWord:I

    .line 65
    iput-wide p5, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->timestampMillis:J

    .line 66
    iput p7, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->percentage:F

    return-void
.end method


# virtual methods
.method public getEndWord()I
    .locals 1

    .line 102
    iget v0, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->endWord:I

    return v0
.end method

.method public getJournalId()I
    .locals 1

    .line 86
    iget v0, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->journalId:I

    return v0
.end method

.method public getPercentage()F
    .locals 1

    .line 118
    iget v0, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->percentage:F

    return v0
.end method

.method public getStableBookId()Ljava/lang/String;
    .locals 1

    .line 78
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->stableBookId:Ljava/lang/String;

    return-object v0
.end method

.method public getStartingWord()I
    .locals 1

    .line 94
    iget v0, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->startingWord:I

    return v0
.end method

.method public getTimestampMillis()J
    .locals 2

    .line 110
    iget-wide v0, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->timestampMillis:J

    return-wide v0
.end method

.method public getTolinoBookshelfId()Ljava/lang/String;
    .locals 1

    .line 70
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->tolinoBookshelfId:Ljava/lang/String;

    return-object v0
.end method

.method public setEndWord(I)V
    .locals 0

    .line 106
    iput p1, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->endWord:I

    return-void
.end method

.method public setJournalId(I)V
    .locals 0

    .line 90
    iput p1, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->journalId:I

    return-void
.end method

.method public setPercentage(F)V
    .locals 0

    .line 122
    iput p1, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->percentage:F

    return-void
.end method

.method public setStableBookId(Ljava/lang/String;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->stableBookId:Ljava/lang/String;

    return-void
.end method

.method public setStartingWord(I)V
    .locals 0

    .line 98
    iput p1, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->startingWord:I

    return-void
.end method

.method public setTimestampMillis(J)V
    .locals 0

    .line 114
    iput-wide p1, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->timestampMillis:J

    return-void
.end method

.method public setTolinoBookshelfId(Ljava/lang/String;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->tolinoBookshelfId:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ReadingJournalData{tolinoBookshelfId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->tolinoBookshelfId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", stableBookId=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->stableBookId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", journalId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->journalId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", startingWord="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->startingWord:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", endWord="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->endWord:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", timestampMillis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->timestampMillis:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", percentage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->percentage:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
