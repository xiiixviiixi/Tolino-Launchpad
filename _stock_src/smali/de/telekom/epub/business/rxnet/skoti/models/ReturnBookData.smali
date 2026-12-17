.class public Lde/telekom/epub/business/rxnet/skoti/models/ReturnBookData;
.super Ljava/lang/Object;
.source "ReturnBookData.java"


# instance fields
.field private stableBookId:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "stable_book_id"
    .end annotation
.end field

.field private tolinoBookshelfId:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "tolino_bookshelf_id"
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReturnBookData;->tolinoBookshelfId:Ljava/lang/String;

    .line 15
    iput-object p2, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReturnBookData;->stableBookId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getStableBookId()Ljava/lang/String;
    .locals 1

    .line 27
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReturnBookData;->stableBookId:Ljava/lang/String;

    return-object v0
.end method

.method public getTolinoBookshelfId()Ljava/lang/String;
    .locals 1

    .line 19
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReturnBookData;->tolinoBookshelfId:Ljava/lang/String;

    return-object v0
.end method

.method public setStableBookId(Ljava/lang/String;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReturnBookData;->stableBookId:Ljava/lang/String;

    return-void
.end method

.method public setTolinoBookshelfId(Ljava/lang/String;)V
    .locals 0

    .line 23
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReturnBookData;->tolinoBookshelfId:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 36
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ReturnBookData{tolinoBookshelfId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReturnBookData;->tolinoBookshelfId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", stableBookId=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/business/rxnet/skoti/models/ReturnBookData;->stableBookId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
