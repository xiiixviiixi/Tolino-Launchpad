.class public Lde/telekom/epub/business/beans/BeanCollections;
.super Ljava/lang/Object;
.source "BeanCollections.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x400ddf7042c58bf4L


# instance fields
.field private asterixId:I

.field private category:Ljava/lang/String;

.field private deliverables:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation
.end field

.field private hasDownloadableDeliverables:Ljava/lang/Boolean;

.field private hasUploadableDeliverables:Ljava/lang/Boolean;

.field private isDeleted:Z

.field private isIntentionalEmpty:Z

.field private lastStackOrder:I

.field private mItemCount:I

.field private mLastModified:J

.field private mName:Ljava/lang/String;

.field private mPrimaryKey:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 25
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->mPrimaryKey:J

    .line 27
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->mLastModified:J

    const-string v0, "collection"

    .line 28
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->category:Ljava/lang/String;

    const/4 v0, 0x0

    .line 29
    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->isIntentionalEmpty:Z

    .line 30
    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->isDeleted:Z

    const/4 v0, -0x1

    .line 31
    iput v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->asterixId:I

    .line 33
    iput v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->mItemCount:I

    .line 38
    iput v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->lastStackOrder:I

    const/4 v0, 0x0

    .line 39
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->hasDownloadableDeliverables:Ljava/lang/Boolean;

    .line 40
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->hasUploadableDeliverables:Ljava/lang/Boolean;

    return-void
.end method

.method public static getCollectionNameOfFamily(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    const v0, 0x7f0e0228

    .line 156
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getCollectionNameOfFinishedReadings(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    const v0, 0x7f0e0116

    .line 152
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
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

    .line 69
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v1

    .line 72
    :cond_2
    check-cast p1, Lde/telekom/epub/business/beans/BeanCollections;

    .line 73
    iget v2, p0, Lde/telekom/epub/business/beans/BeanCollections;->mItemCount:I

    iget v3, p1, Lde/telekom/epub/business/beans/BeanCollections;->mItemCount:I

    if-eq v2, v3, :cond_3

    return v1

    .line 76
    :cond_3
    iget-wide v2, p0, Lde/telekom/epub/business/beans/BeanCollections;->mLastModified:J

    iget-wide v4, p1, Lde/telekom/epub/business/beans/BeanCollections;->mLastModified:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_4

    return v1

    .line 79
    :cond_4
    iget-object v2, p0, Lde/telekom/epub/business/beans/BeanCollections;->mName:Ljava/lang/String;

    if-nez v2, :cond_5

    .line 80
    iget-object v2, p1, Lde/telekom/epub/business/beans/BeanCollections;->mName:Ljava/lang/String;

    if-eqz v2, :cond_6

    return v1

    .line 83
    :cond_5
    iget-object v3, p1, Lde/telekom/epub/business/beans/BeanCollections;->mName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    return v1

    .line 86
    :cond_6
    iget-wide v2, p0, Lde/telekom/epub/business/beans/BeanCollections;->mPrimaryKey:J

    iget-wide v4, p1, Lde/telekom/epub/business/beans/BeanCollections;->mPrimaryKey:J

    cmp-long p1, v2, v4

    if-eqz p1, :cond_7

    return v1

    :cond_7
    return v0
.end method

.method public getAsterixId()I
    .locals 1

    .line 262
    iget v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->asterixId:I

    return v0
.end method

.method public getCategory()Ljava/lang/String;
    .locals 1

    .line 242
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->category:Ljava/lang/String;

    return-object v0
.end method

.method public getDeliverablesStacked(Lde/telekom/epub/utils/OrderBy;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/utils/OrderBy;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 220
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->deliverables:Ljava/util/List;

    if-eqz v0, :cond_0

    iget v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->lastStackOrder:I

    invoke-virtual {p1}, Lde/telekom/epub/utils/OrderBy;->getId()I

    move-result v1

    if-eq v0, v1, :cond_3

    .line 221
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/utils/OrderBy;->getId()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->lastStackOrder:I

    .line 223
    sget-object v0, Lde/telekom/epub/utils/OrderBy;->AUTHOR:Lde/telekom/epub/utils/OrderBy;

    const/4 v1, 0x4

    const/4 v2, 0x1

    if-ne p1, v0, :cond_2

    .line 224
    iget-wide v3, p0, Lde/telekom/epub/business/beans/BeanCollections;->mPrimaryKey:J

    const/4 v0, -0x1

    invoke-static {v3, v4, v2, p1, v0}, Lde/telekom/epub/business/DataFacade;->getDeliverablesForCollection(JZLde/telekom/epub/utils/OrderBy;I)Ljava/util/List;

    move-result-object p1

    .line 225
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 226
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanCollections;->deliverables:Ljava/util/List;

    goto :goto_0

    .line 228
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-interface {p1, v2, v1}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->deliverables:Ljava/util/List;

    goto :goto_0

    .line 231
    :cond_2
    iget-wide v3, p0, Lde/telekom/epub/business/beans/BeanCollections;->mPrimaryKey:J

    invoke-static {v3, v4, v2, p1, v1}, Lde/telekom/epub/business/DataFacade;->getDeliverablesForCollection(JZLde/telekom/epub/utils/OrderBy;I)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanCollections;->deliverables:Ljava/util/List;

    .line 234
    :cond_3
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/business/beans/BeanCollections;->deliverables:Ljava/util/List;

    return-object p1
.end method

.method public getItemCount()I
    .locals 2

    .line 97
    iget v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->mItemCount:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 98
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->mPrimaryKey:J

    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->getDeliverableCountOfCollection(J)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->mItemCount:I

    .line 100
    :cond_0
    iget v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->mItemCount:I

    return v0
.end method

.method public getLastModified()J
    .locals 2

    .line 108
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->mLastModified:J

    return-wide v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 116
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->mName:Ljava/lang/String;

    return-object v0
.end method

.method public getPrimaryKey()J
    .locals 2

    .line 124
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->mPrimaryKey:J

    return-wide v0
.end method

.method public hasDownloadableDeliverables()Z
    .locals 2

    .line 43
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->hasDownloadableDeliverables:Ljava/lang/Boolean;

    if-nez v0, :cond_0

    .line 44
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->mPrimaryKey:J

    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->hasCollectionDownloadAbleContent(J)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->hasDownloadableDeliverables:Ljava/lang/Boolean;

    .line 46
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->hasDownloadableDeliverables:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public hasUploadableDeliverables()Z
    .locals 2

    .line 50
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->hasUploadableDeliverables:Ljava/lang/Boolean;

    if-nez v0, :cond_0

    .line 51
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->mPrimaryKey:J

    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->hasCollectionUploadAbleContent(J)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->hasUploadableDeliverables:Ljava/lang/Boolean;

    .line 53
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->hasUploadableDeliverables:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public hashCode()I
    .locals 7

    .line 168
    iget v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->mItemCount:I

    const/16 v1, 0x1f

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 169
    iget-wide v2, p0, Lde/telekom/epub/business/beans/BeanCollections;->mLastModified:J

    const/16 v4, 0x20

    ushr-long v5, v2, v4

    xor-long/2addr v2, v5

    long-to-int v3, v2

    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    .line 170
    iget-object v2, p0, Lde/telekom/epub/business/beans/BeanCollections;->mName:Ljava/lang/String;

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    .line 171
    iget-wide v1, p0, Lde/telekom/epub/business/beans/BeanCollections;->mPrimaryKey:J

    ushr-long v3, v1, v4

    xor-long/2addr v1, v3

    long-to-int v2, v1

    add-int/2addr v0, v2

    return v0
.end method

.method public isCollectionAsterix()Z
    .locals 2

    .line 138
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->category:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v1, "autocollection"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isCollectionOfFinishedReadings()Z
    .locals 2

    .line 133
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->mName:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v1, "##+finished+##"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isDeleted()Z
    .locals 1

    .line 254
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->isDeleted:Z

    return v0
.end method

.method public isFamilyCollection()Z
    .locals 2

    .line 142
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->category:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->mName:Ljava/lang/String;

    const-string v1, "auto_family_collection"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isIntentionalEmpty()Z
    .locals 1

    .line 246
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanCollections;->isIntentionalEmpty:Z

    return v0
.end method

.method public setAsterixId(I)V
    .locals 0

    .line 266
    iput p1, p0, Lde/telekom/epub/business/beans/BeanCollections;->asterixId:I

    return-void
.end method

.method public setCategory(Ljava/lang/String;)V
    .locals 0

    .line 238
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanCollections;->category:Ljava/lang/String;

    return-void
.end method

.method public setCollectionName(Ljava/lang/String;)V
    .locals 0

    .line 181
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanCollections;->mName:Ljava/lang/String;

    return-void
.end method

.method public setIntentionalEmpty(Z)V
    .locals 0

    .line 250
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanCollections;->isIntentionalEmpty:Z

    return-void
.end method

.method public setIsDeleted(Z)Z
    .locals 0

    .line 258
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanCollections;->isDeleted:Z

    return p1
.end method

.method public setItemCount(I)V
    .locals 0

    .line 190
    iput p1, p0, Lde/telekom/epub/business/beans/BeanCollections;->mItemCount:I

    return-void
.end method

.method public setLastModified(J)V
    .locals 0

    .line 199
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanCollections;->mLastModified:J

    return-void
.end method

.method public setPrimaryKey(J)V
    .locals 0

    .line 208
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanCollections;->mPrimaryKey:J

    return-void
.end method
