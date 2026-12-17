.class public Lde/telekom/epub/business/beans/BeanSearchResult;
.super Ljava/lang/Object;
.source "BeanSearchResult.java"


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private authorFirstName:Ljava/lang/String;

.field private authorLastName:Ljava/lang/String;

.field private authorName:Ljava/lang/String;

.field private contentPath:Ljava/lang/String;

.field private deliverableId:Ljava/lang/String;

.field private deliverablePrimaryKey:J

.field private frontCoverImageUrl:Ljava/lang/String;

.field private isFinishedReading:Z

.field private pkOfflineEdata:J

.field private publishingType:Lde/telekom/epub/business/types/PublishingType;

.field private scaledCoverImageUrl:Ljava/lang/String;

.field private title:Ljava/lang/String;

.field private type:I


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 18
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->deliverablePrimaryKey:J

    const/4 v0, 0x0

    .line 19
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->deliverableId:Ljava/lang/String;

    .line 20
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->title:Ljava/lang/String;

    .line 21
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->scaledCoverImageUrl:Ljava/lang/String;

    .line 22
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->frontCoverImageUrl:Ljava/lang/String;

    .line 23
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->authorName:Ljava/lang/String;

    .line 24
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->authorFirstName:Ljava/lang/String;

    .line 25
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->authorLastName:Ljava/lang/String;

    .line 26
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->publishingType:Lde/telekom/epub/business/types/PublishingType;

    const/4 v1, -0x1

    .line 27
    iput v1, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->type:I

    const-wide/16 v1, -0x2

    .line 28
    iput-wide v1, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->pkOfflineEdata:J

    .line 29
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->contentPath:Ljava/lang/String;

    const/4 v0, 0x0

    .line 30
    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->isFinishedReading:Z

    return-void
.end method


# virtual methods
.method public getAuthorFirstName()Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->authorFirstName:Ljava/lang/String;

    return-object v0
.end method

.method public getAuthorLastName()Ljava/lang/String;
    .locals 1

    .line 50
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->authorLastName:Ljava/lang/String;

    return-object v0
.end method

.method public getAuthorName()Ljava/lang/String;
    .locals 1

    .line 59
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->authorName:Ljava/lang/String;

    return-object v0
.end method

.method public getContentPath()Ljava/lang/String;
    .locals 1

    .line 228
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->contentPath:Ljava/lang/String;

    return-object v0
.end method

.method public getDeliverableId()Ljava/lang/String;
    .locals 1

    .line 68
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->deliverableId:Ljava/lang/String;

    return-object v0
.end method

.method public getDeliverablePrimaryKey()J
    .locals 2

    .line 77
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->deliverablePrimaryKey:J

    return-wide v0
.end method

.method public getFrontCoverImageUrl()Ljava/lang/String;
    .locals 1

    .line 87
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->frontCoverImageUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getOfflineEdataPrimaryKey()J
    .locals 2

    .line 220
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->pkOfflineEdata:J

    return-wide v0
.end method

.method public getPublishingType()Lde/telekom/epub/business/types/PublishingType;
    .locals 1

    .line 96
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->publishingType:Lde/telekom/epub/business/types/PublishingType;

    return-object v0
.end method

.method public getScaledCoverImageUrl()Ljava/lang/String;
    .locals 1

    .line 105
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->scaledCoverImageUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 114
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getType()I
    .locals 1

    .line 119
    iget v0, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->type:I

    return v0
.end method

.method public isFinishedReading()Z
    .locals 1

    .line 33
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->isFinishedReading:Z

    return v0
.end method

.method public isOfflineEdata()Z
    .locals 5

    .line 124
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->pkOfflineEdata:J

    const-wide/16 v2, -0x2

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->deliverablePrimaryKey:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 125
    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->getOfflineEdataPrimaryKey(J)J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->pkOfflineEdata:J

    .line 127
    :cond_0
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->pkOfflineEdata:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setAuthorFirstName(Ljava/lang/String;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->authorFirstName:Ljava/lang/String;

    return-void
.end method

.method public setAuthorLastName(Ljava/lang/String;)V
    .locals 0

    .line 145
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->authorLastName:Ljava/lang/String;

    return-void
.end method

.method public setAuthorName(Ljava/lang/String;)V
    .locals 0

    .line 154
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->authorName:Ljava/lang/String;

    return-void
.end method

.method public setContentPath(Ljava/lang/String;)V
    .locals 0

    .line 224
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->contentPath:Ljava/lang/String;

    return-void
.end method

.method public setDeliverableId(Ljava/lang/String;)V
    .locals 0

    .line 163
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->deliverableId:Ljava/lang/String;

    return-void
.end method

.method public setDeliverablePrimaryKey(J)V
    .locals 0

    .line 172
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->deliverablePrimaryKey:J

    return-void
.end method

.method public setFinishedReading(Z)V
    .locals 0

    .line 203
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->isFinishedReading:Z

    return-void
.end method

.method public setFrontCoverImageUrl(Ljava/lang/String;)V
    .locals 0

    .line 181
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->frontCoverImageUrl:Ljava/lang/String;

    return-void
.end method

.method public setPublishingType(Lde/telekom/epub/business/types/PublishingType;)V
    .locals 0

    .line 190
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->publishingType:Lde/telekom/epub/business/types/PublishingType;

    return-void
.end method

.method public setScaledCoverImageUrl(Ljava/lang/String;)V
    .locals 0

    .line 199
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->scaledCoverImageUrl:Ljava/lang/String;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 211
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->title:Ljava/lang/String;

    return-void
.end method

.method public setType(I)V
    .locals 0

    .line 216
    iput p1, p0, Lde/telekom/epub/business/beans/BeanSearchResult;->type:I

    return-void
.end method
