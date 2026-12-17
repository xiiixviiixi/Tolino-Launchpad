.class public final Lde/telekom/epub/business/beans/BeanComment;
.super Lde/telekom/epub/business/beans/BeanBookmark;
.source "BeanComment.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/beans/BeanComment$CommentColor;
    }
.end annotation


# static fields
.field private static final serialVersionUID:J = -0x2340958353d93b4bL


# instance fields
.field private deleted:Z

.field private deliverableId:Ljava/lang/String;

.field private deliverablePrimaryKey:J

.field private dirty:Z

.field private endPosition:Ljava/lang/String;

.field private id:J

.field private lastEdited:J

.field private markedBookText:Ljava/lang/String;

.field private markerColor:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

.field private markerComment:Ljava/lang/String;

.field private markerSection:Ljava/lang/String;

.field private markerTitle:Ljava/lang/String;

.field private number:I

.field private primaryKey:J

.field private revision:Ljava/lang/String;

.field private startPosition:Ljava/lang/String;

.field private uuid:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 12
    invoke-direct {p0}, Lde/telekom/epub/business/beans/BeanBookmark;-><init>()V

    const/4 v0, 0x0

    .line 136
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanComment;->markerSection:Ljava/lang/String;

    .line 144
    sget-object v1, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->YELLOW:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    iput-object v1, p0, Lde/telekom/epub/business/beans/BeanComment;->markerColor:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    const-wide/16 v1, -0x1

    .line 148
    iput-wide v1, p0, Lde/telekom/epub/business/beans/BeanComment;->primaryKey:J

    .line 149
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanComment;->revision:Ljava/lang/String;

    .line 150
    iput-wide v1, p0, Lde/telekom/epub/business/beans/BeanComment;->id:J

    const/4 v0, 0x0

    .line 151
    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanComment;->dirty:Z

    .line 152
    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanComment;->deleted:Z

    return-void
.end method


# virtual methods
.method public comparePosition(Lde/telekom/epub/business/beans/BeanComment;)Z
    .locals 2

    .line 454
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanComment;->getStartPosition()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanComment;->getStartPosition()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanComment;->getEndPosition()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanComment;->getEndPosition()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    .line 159
    instance-of v0, p1, Lde/telekom/epub/business/beans/BeanComment;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 160
    check-cast p1, Lde/telekom/epub/business/beans/BeanComment;

    .line 162
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanComment;->startPosition:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v2, p0, Lde/telekom/epub/business/beans/BeanComment;->endPosition:Ljava/lang/String;

    if-eqz v2, :cond_0

    iget-object v2, p1, Lde/telekom/epub/business/beans/BeanComment;->startPosition:Ljava/lang/String;

    if-eqz v2, :cond_0

    iget-object v3, p1, Lde/telekom/epub/business/beans/BeanComment;->endPosition:Ljava/lang/String;

    if-eqz v3, :cond_0

    .line 164
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanComment;->endPosition:Ljava/lang/String;

    iget-object p1, p1, Lde/telekom/epub/business/beans/BeanComment;->endPosition:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public getBookmarkPrimaryKey()J
    .locals 2

    .line 176
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanComment;->primaryKey:J

    return-wide v0
.end method

.method public getBookmarkType()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public getDeliverableId()Ljava/lang/String;
    .locals 1

    .line 195
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanComment;->deliverableId:Ljava/lang/String;

    return-object v0
.end method

.method public getDeliverablePrimaryKey()J
    .locals 2

    .line 213
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanComment;->deliverablePrimaryKey:J

    return-wide v0
.end method

.method public getDocumentPosition()Ljava/lang/String;
    .locals 1

    .line 222
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanComment;->startPosition:Ljava/lang/String;

    return-object v0
.end method

.method public getEndPosition()Ljava/lang/String;
    .locals 1

    .line 232
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanComment;->endPosition:Ljava/lang/String;

    return-object v0
.end method

.method public getId()J
    .locals 2

    .line 23
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanComment;->id:J

    return-wide v0
.end method

.method public getLastEdited()J
    .locals 2

    .line 242
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanComment;->lastEdited:J

    return-wide v0
.end method

.method public getMarkedBookText()Ljava/lang/String;
    .locals 1

    .line 252
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanComment;->markedBookText:Ljava/lang/String;

    return-object v0
.end method

.method public getMarkerColor()Lde/telekom/epub/business/beans/BeanComment$CommentColor;
    .locals 1

    .line 262
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanComment;->markerColor:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    return-object v0
.end method

.method public getMarkerComment()Ljava/lang/String;
    .locals 1

    .line 272
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanComment;->markerComment:Ljava/lang/String;

    return-object v0
.end method

.method public getMarkerSection()Ljava/lang/String;
    .locals 1

    .line 280
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanComment;->markerSection:Ljava/lang/String;

    return-object v0
.end method

.method public getMarkerTitle()Ljava/lang/String;
    .locals 1

    .line 290
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanComment;->markerTitle:Ljava/lang/String;

    return-object v0
.end method

.method public getNumber()I
    .locals 1

    .line 300
    iget v0, p0, Lde/telekom/epub/business/beans/BeanComment;->number:I

    return v0
.end method

.method public getPrimaryKey()J
    .locals 2

    .line 309
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanComment;->primaryKey:J

    return-wide v0
.end method

.method public getRevision()Ljava/lang/String;
    .locals 1

    .line 15
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanComment;->revision:Ljava/lang/String;

    return-object v0
.end method

.method public getStartPosition()Ljava/lang/String;
    .locals 1

    .line 319
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanComment;->startPosition:Ljava/lang/String;

    return-object v0
.end method

.method public getUuid()Ljava/lang/String;
    .locals 1

    .line 204
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanComment;->uuid:Ljava/lang/String;

    return-object v0
.end method

.method public hasSetCommentToHighlight()Z
    .locals 1

    .line 337
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanComment;->markerComment:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public hashCode()I
    .locals 2

    .line 328
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanComment;->startPosition:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    iget-object v1, p0, Lde/telekom/epub/business/beans/BeanComment;->endPosition:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    xor-int/2addr v0, v1

    return v0
.end method

.method public isDeleted()Z
    .locals 1

    .line 39
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanComment;->deleted:Z

    return v0
.end method

.method public isDirty()Z
    .locals 1

    .line 31
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanComment;->dirty:Z

    return v0
.end method

.method public setDeleted(Z)V
    .locals 0

    .line 43
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanComment;->deleted:Z

    return-void
.end method

.method public setDeliverableId(Ljava/lang/String;)V
    .locals 0

    .line 345
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanComment;->deliverableId:Ljava/lang/String;

    return-void
.end method

.method public setDeliverablePrimaryKey(J)V
    .locals 0

    .line 363
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanComment;->deliverablePrimaryKey:J

    return-void
.end method

.method public setDirty(Z)V
    .locals 0

    .line 35
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanComment;->dirty:Z

    return-void
.end method

.method public setId(J)V
    .locals 0

    .line 27
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanComment;->id:J

    return-void
.end method

.method public setLastEdited(J)V
    .locals 0

    .line 371
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanComment;->lastEdited:J

    return-void
.end method

.method public setMarkedBookText(Ljava/lang/String;)V
    .locals 0

    .line 379
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanComment;->markedBookText:Ljava/lang/String;

    return-void
.end method

.method public setMarkerColor(Lde/telekom/epub/business/beans/BeanComment$CommentColor;)V
    .locals 0

    .line 390
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanComment;->markerColor:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    return-void
.end method

.method public setMarkerComment(Ljava/lang/String;)V
    .locals 0

    .line 398
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanComment;->markerComment:Ljava/lang/String;

    return-void
.end method

.method public setMarkerSection(Ljava/lang/String;)V
    .locals 0

    .line 406
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanComment;->markerSection:Ljava/lang/String;

    return-void
.end method

.method public setMarkerTitle(Ljava/lang/String;)V
    .locals 0

    .line 414
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanComment;->markerTitle:Ljava/lang/String;

    return-void
.end method

.method public setNumber(I)V
    .locals 0

    .line 422
    iput p1, p0, Lde/telekom/epub/business/beans/BeanComment;->number:I

    return-void
.end method

.method public setPrimaryKey(J)V
    .locals 0

    .line 431
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanComment;->primaryKey:J

    return-void
.end method

.method public setRange(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 440
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 443
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanComment;->startPosition:Ljava/lang/String;

    .line 444
    iput-object p2, p0, Lde/telekom/epub/business/beans/BeanComment;->endPosition:Ljava/lang/String;

    return-void

    .line 441
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Start and End can NOT be the same."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setRevision(Ljava/lang/String;)V
    .locals 0

    .line 19
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanComment;->revision:Ljava/lang/String;

    return-void
.end method

.method public setUuid(Ljava/lang/String;)V
    .locals 0

    .line 352
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanComment;->uuid:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 465
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "BeanComment:{"

    .line 466
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "; "

    .line 467
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "deliverableID:"

    .line 468
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lde/telekom/epub/business/beans/BeanComment;->deliverableId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 469
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string/jumbo v2, "uuid:"

    .line 470
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lde/telekom/epub/business/beans/BeanComment;->uuid:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 471
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "markerSection:"

    .line 472
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lde/telekom/epub/business/beans/BeanComment;->markerSection:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 473
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "markerTitle:"

    .line 474
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lde/telekom/epub/business/beans/BeanComment;->markerTitle:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 475
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string/jumbo v2, "startPosition:"

    .line 476
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lde/telekom/epub/business/beans/BeanComment;->startPosition:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 477
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "endPosition:"

    .line 478
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lde/telekom/epub/business/beans/BeanComment;->endPosition:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 479
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "markerComment:"

    .line 480
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lde/telekom/epub/business/beans/BeanComment;->markerComment:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 481
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "markerColor:"

    .line 482
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lde/telekom/epub/business/beans/BeanComment;->markerColor:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    .line 483
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "markedBookText:"

    .line 484
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lde/telekom/epub/business/beans/BeanComment;->markedBookText:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 485
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string/jumbo v1, "}; "

    .line 486
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 487
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
