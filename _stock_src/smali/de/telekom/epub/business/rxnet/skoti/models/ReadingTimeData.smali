.class public Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;
.super Ljava/lang/Object;
.source "ReadingTimeData.java"


# instance fields
.field items:Ljava/util/List;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "items"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;->items:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;",
            ">;)V"
        }
    .end annotation

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;->items:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addJournal(Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;)V
    .locals 1

    .line 30
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public getItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;",
            ">;"
        }
    .end annotation

    .line 22
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;->items:Ljava/util/List;

    return-object v0
.end method

.method public setItems(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;",
            ">;)V"
        }
    .end annotation

    .line 26
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;->items:Ljava/util/List;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 35
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ReadingJournalData{journals="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;->items:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
