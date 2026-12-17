.class public Lde/telekom/epub/business/beans/BeanDogear;
.super Lde/telekom/epub/business/beans/BeanBookmark;
.source "BeanDogear.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = -0xd2f9cc708196ea9L


# instance fields
.field private deleted:Z

.field private deliverableId:Ljava/lang/String;

.field private deliverablePrimaryKey:J

.field private dirty:Z

.field private id:J

.field private modified:J

.field private name:Ljava/lang/String;

.field private position:Ljava/lang/String;

.field private primaryKey:J

.field private revision:Ljava/lang/String;

.field private uuid:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 36
    invoke-direct {p0}, Lde/telekom/epub/business/beans/BeanBookmark;-><init>()V

    const-wide/16 v0, -0x1

    .line 15
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDogear;->primaryKey:J

    .line 16
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDogear;->deliverablePrimaryKey:J

    const/4 v2, 0x0

    .line 17
    iput-object v2, p0, Lde/telekom/epub/business/beans/BeanDogear;->deliverableId:Ljava/lang/String;

    .line 18
    iput-object v2, p0, Lde/telekom/epub/business/beans/BeanDogear;->uuid:Ljava/lang/String;

    .line 21
    iput-object v2, p0, Lde/telekom/epub/business/beans/BeanDogear;->revision:Ljava/lang/String;

    .line 22
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDogear;->id:J

    const-string v2, ""

    .line 24
    iput-object v2, p0, Lde/telekom/epub/business/beans/BeanDogear;->position:Ljava/lang/String;

    .line 25
    iput-object v2, p0, Lde/telekom/epub/business/beans/BeanDogear;->name:Ljava/lang/String;

    .line 26
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDogear;->modified:J

    const/4 v0, 0x0

    .line 28
    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDogear;->dirty:Z

    .line 29
    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDogear;->deleted:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLjava/lang/String;I)V
    .locals 3

    .line 42
    invoke-direct {p0}, Lde/telekom/epub/business/beans/BeanBookmark;-><init>()V

    const-wide/16 v0, -0x1

    .line 15
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDogear;->primaryKey:J

    .line 16
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDogear;->deliverablePrimaryKey:J

    const/4 v2, 0x0

    .line 17
    iput-object v2, p0, Lde/telekom/epub/business/beans/BeanDogear;->deliverableId:Ljava/lang/String;

    .line 18
    iput-object v2, p0, Lde/telekom/epub/business/beans/BeanDogear;->uuid:Ljava/lang/String;

    .line 21
    iput-object v2, p0, Lde/telekom/epub/business/beans/BeanDogear;->revision:Ljava/lang/String;

    .line 22
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDogear;->id:J

    const-string v2, ""

    .line 24
    iput-object v2, p0, Lde/telekom/epub/business/beans/BeanDogear;->position:Ljava/lang/String;

    .line 25
    iput-object v2, p0, Lde/telekom/epub/business/beans/BeanDogear;->name:Ljava/lang/String;

    .line 26
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDogear;->modified:J

    const/4 v0, 0x0

    .line 28
    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDogear;->dirty:Z

    .line 29
    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDogear;->deleted:Z

    .line 43
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDogear;->deliverableId:Ljava/lang/String;

    .line 44
    iput-object p4, p0, Lde/telekom/epub/business/beans/BeanDogear;->position:Ljava/lang/String;

    if-nez p3, :cond_0

    move-object p3, v2

    .line 45
    :cond_0
    iput-object p3, p0, Lde/telekom/epub/business/beans/BeanDogear;->name:Ljava/lang/String;

    .line 46
    iput-wide p5, p0, Lde/telekom/epub/business/beans/BeanDogear;->deliverablePrimaryKey:J

    .line 47
    iput-wide p7, p0, Lde/telekom/epub/business/beans/BeanDogear;->modified:J

    .line 48
    iput-boolean p9, p0, Lde/telekom/epub/business/beans/BeanDogear;->dirty:Z

    .line 49
    iput-object p10, p0, Lde/telekom/epub/business/beans/BeanDogear;->revision:Ljava/lang/String;

    int-to-long p3, p11

    .line 50
    iput-wide p3, p0, Lde/telekom/epub/business/beans/BeanDogear;->id:J

    .line 51
    iput-object p2, p0, Lde/telekom/epub/business/beans/BeanDogear;->uuid:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getBookmarkPrimaryKey()J
    .locals 2

    .line 60
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDogear;->primaryKey:J

    return-wide v0
.end method

.method public getBookmarkType()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getDeliverableId()Ljava/lang/String;
    .locals 1

    .line 192
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDogear;->deliverableId:Ljava/lang/String;

    return-object v0
.end method

.method public getDeliverablePrimaryKey()J
    .locals 2

    .line 77
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDogear;->deliverablePrimaryKey:J

    return-wide v0
.end method

.method public getDocumentPosition()Ljava/lang/String;
    .locals 1

    .line 86
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDogear;->position:Ljava/lang/String;

    return-object v0
.end method

.method public getId()J
    .locals 2

    .line 176
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDogear;->id:J

    return-wide v0
.end method

.method public getModified()J
    .locals 2

    .line 152
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDogear;->modified:J

    return-wide v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 94
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDogear;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPosition()Ljava/lang/String;
    .locals 1

    .line 102
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDogear;->position:Ljava/lang/String;

    return-object v0
.end method

.method public getPrimaryKey()J
    .locals 2

    .line 110
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDogear;->primaryKey:J

    return-wide v0
.end method

.method public getRevision()Ljava/lang/String;
    .locals 1

    .line 168
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDogear;->revision:Ljava/lang/String;

    return-object v0
.end method

.method public getUuid()Ljava/lang/String;
    .locals 1

    .line 200
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDogear;->uuid:Ljava/lang/String;

    return-object v0
.end method

.method public isDeleted()Z
    .locals 1

    .line 184
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDogear;->deleted:Z

    return v0
.end method

.method public isDirty()Z
    .locals 1

    .line 160
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDogear;->dirty:Z

    return v0
.end method

.method public setDeleted(Z)V
    .locals 0

    .line 188
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanDogear;->deleted:Z

    return-void
.end method

.method public setDeliverableId(Ljava/lang/String;)V
    .locals 0

    .line 196
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDogear;->deliverableId:Ljava/lang/String;

    return-void
.end method

.method public setDeliverablePrimaryKey(J)V
    .locals 0

    .line 120
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanDogear;->deliverablePrimaryKey:J

    return-void
.end method

.method public setDirty(Z)V
    .locals 0

    .line 164
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanDogear;->dirty:Z

    return-void
.end method

.method public setId(J)V
    .locals 0

    .line 180
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanDogear;->id:J

    return-void
.end method

.method public setModified(J)V
    .locals 0

    .line 156
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanDogear;->modified:J

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    if-nez p1, :cond_0

    const-string p1, ""

    .line 129
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDogear;->name:Ljava/lang/String;

    return-void
.end method

.method public setPosition(Ljava/lang/String;)V
    .locals 0

    .line 138
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDogear;->position:Ljava/lang/String;

    return-void
.end method

.method public setPrimaryKey(J)V
    .locals 0

    .line 147
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanDogear;->primaryKey:J

    return-void
.end method

.method public setRevision(Ljava/lang/String;)V
    .locals 0

    .line 172
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDogear;->revision:Ljava/lang/String;

    return-void
.end method

.method public setUuid(Ljava/lang/String;)V
    .locals 0

    .line 204
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDogear;->uuid:Ljava/lang/String;

    return-void
.end method
