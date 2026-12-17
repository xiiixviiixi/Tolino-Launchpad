.class public Lde/telekom/epub/business/beans/BeanCollectionDeliverable;
.super Ljava/lang/Object;
.source "BeanCollectionDeliverable.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x400ddf7042c58bf4L


# instance fields
.field private dirty:Z

.field private fKeyCollection:J

.field private fKeyDeliverable:J

.field private fKeyUuid:J

.field private isDeleted:Z

.field private modified:J

.field private primaryKey:J

.field private revision:Ljava/lang/String;

.field private serverId:J


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 19
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->primaryKey:J

    .line 20
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->fKeyDeliverable:J

    .line 21
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->fKeyUuid:J

    .line 22
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->fKeyCollection:J

    .line 24
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->serverId:J

    const/4 v2, 0x0

    .line 25
    iput-object v2, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->revision:Ljava/lang/String;

    const/4 v2, 0x0

    .line 26
    iput-boolean v2, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->dirty:Z

    .line 30
    iput-boolean v2, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->isDeleted:Z

    .line 31
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->modified:J

    return-void
.end method

.method public constructor <init>(JJ)V
    .locals 3

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 19
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->primaryKey:J

    .line 20
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->fKeyDeliverable:J

    .line 21
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->fKeyUuid:J

    .line 22
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->fKeyCollection:J

    .line 24
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->serverId:J

    const/4 v2, 0x0

    .line 25
    iput-object v2, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->revision:Ljava/lang/String;

    const/4 v2, 0x0

    .line 26
    iput-boolean v2, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->dirty:Z

    .line 30
    iput-boolean v2, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->isDeleted:Z

    .line 31
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->modified:J

    .line 37
    iput-wide p3, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->fKeyCollection:J

    .line 38
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->fKeyDeliverable:J

    .line 39
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->getDeltaTime()J

    move-result-wide p3

    add-long/2addr p1, p3

    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->modified:J

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    .line 56
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v1

    .line 59
    :cond_2
    check-cast p1, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;

    .line 60
    iget-wide v2, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->fKeyCollection:J

    iget-wide v4, p1, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->fKeyCollection:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_3

    return v1

    .line 63
    :cond_3
    iget-wide v2, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->fKeyDeliverable:J

    iget-wide v4, p1, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->fKeyDeliverable:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_4

    return v1

    .line 69
    :cond_4
    iget-wide v2, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->primaryKey:J

    iget-wide v4, p1, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->primaryKey:J

    cmp-long p1, v2, v4

    if-eqz p1, :cond_5

    return v1

    :cond_5
    return v0
.end method

.method public getModified()J
    .locals 2

    .line 191
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->modified:J

    return-wide v0
.end method

.method public getPrimaryKey()J
    .locals 2

    .line 104
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->primaryKey:J

    return-wide v0
.end method

.method public getRevision()Ljava/lang/String;
    .locals 1

    .line 167
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->revision:Ljava/lang/String;

    return-object v0
.end method

.method public getServerId()J
    .locals 2

    .line 159
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->serverId:J

    return-wide v0
.end method

.method public getfKeyCollection()J
    .locals 2

    .line 80
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->fKeyCollection:J

    return-wide v0
.end method

.method public getfKeyDeliverable()J
    .locals 2

    .line 88
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->fKeyDeliverable:J

    return-wide v0
.end method

.method public getfKeyUuid()J
    .locals 2

    .line 96
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->fKeyUuid:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 7

    .line 117
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->fKeyCollection:J

    const/16 v2, 0x20

    ushr-long v3, v0, v2

    xor-long/2addr v0, v3

    long-to-int v1, v0

    const/16 v0, 0x1f

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    .line 118
    iget-wide v3, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->fKeyDeliverable:J

    ushr-long v5, v3, v2

    xor-long/2addr v3, v5

    long-to-int v4, v3

    add-int/2addr v1, v4

    mul-int/lit8 v1, v1, 0x1f

    .line 119
    iget-wide v3, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->primaryKey:J

    ushr-long v5, v3, v2

    xor-long/2addr v3, v5

    long-to-int v0, v3

    add-int/2addr v1, v0

    return v1
.end method

.method public isDeleted()Z
    .locals 1

    .line 183
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->isDeleted:Z

    return v0
.end method

.method public isDirty()Z
    .locals 1

    .line 175
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->dirty:Z

    return v0
.end method

.method public setDeleted(Z)V
    .locals 0

    .line 187
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->isDeleted:Z

    return-void
.end method

.method public setDirty(Z)V
    .locals 0

    .line 179
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->dirty:Z

    return-void
.end method

.method public setModified(J)V
    .locals 0

    .line 195
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->modified:J

    return-void
.end method

.method public setPrimaryKey(J)V
    .locals 0

    .line 155
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->primaryKey:J

    return-void
.end method

.method public setRevision(Ljava/lang/String;)V
    .locals 0

    .line 171
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->revision:Ljava/lang/String;

    return-void
.end method

.method public setServerId(J)V
    .locals 0

    .line 163
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->serverId:J

    return-void
.end method

.method public setfKeyCollection(J)V
    .locals 0

    .line 129
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->fKeyCollection:J

    return-void
.end method

.method public setfKeyDeliverable(J)V
    .locals 0

    .line 138
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->fKeyDeliverable:J

    return-void
.end method

.method public setfKeyUuid(J)V
    .locals 0

    .line 146
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanCollectionDeliverable;->fKeyUuid:J

    return-void
.end method
