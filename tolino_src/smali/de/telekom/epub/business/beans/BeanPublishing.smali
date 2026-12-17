.class public Lde/telekom/epub/business/beans/BeanPublishing;
.super Ljava/lang/Object;
.source "BeanPublishing.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x8145e3f02bbee2fL


# instance fields
.field private deliverables:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation
.end field

.field private frontcoverUrl:Ljava/lang/String;

.field private lastBoughtDate:J

.field private primaryKey:J

.field private publisher:Ljava/lang/String;

.field private publishingDate:J

.field private publishingId:Ljava/lang/String;

.field private scaledcoverUrl:Ljava/lang/String;

.field private title:Ljava/lang/String;

.field private type:Lde/telekom/epub/business/types/PublishingType;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 23
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanPublishing;->title:Ljava/lang/String;

    .line 24
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/business/beans/BeanPublishing;->deliverables:Ljava/util/List;

    const-wide/16 v1, -0x1

    .line 29
    iput-wide v1, p0, Lde/telekom/epub/business/beans/BeanPublishing;->publishingDate:J

    .line 32
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanPublishing;->publishingId:Ljava/lang/String;

    .line 33
    iput-wide v1, p0, Lde/telekom/epub/business/beans/BeanPublishing;->primaryKey:J

    return-void
.end method

.method private initLatestPublishingDateOfDeliverables()V
    .locals 7

    const-wide/16 v0, 0x0

    .line 185
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanPublishing;->publishingDate:J

    .line 186
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanPublishing;->deliverables:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 187
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDate()J

    move-result-wide v2

    iget-wide v4, p0, Lde/telekom/epub/business/beans/BeanPublishing;->publishingDate:J

    cmp-long v6, v2, v4

    if-lez v6, :cond_0

    .line 188
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDate()J

    move-result-wide v1

    iput-wide v1, p0, Lde/telekom/epub/business/beans/BeanPublishing;->publishingDate:J

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public addDeliverables(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)V"
        }
    .end annotation

    .line 44
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanPublishing;->deliverables:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 45
    invoke-direct {p0}, Lde/telekom/epub/business/beans/BeanPublishing;->initLatestPublishingDateOfDeliverables()V

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    .line 60
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v1

    .line 63
    :cond_2
    check-cast p1, Lde/telekom/epub/business/beans/BeanPublishing;

    .line 64
    iget-object v2, p0, Lde/telekom/epub/business/beans/BeanPublishing;->publishingId:Ljava/lang/String;

    if-nez v2, :cond_3

    .line 65
    iget-object p1, p1, Lde/telekom/epub/business/beans/BeanPublishing;->publishingId:Ljava/lang/String;

    if-eqz p1, :cond_4

    return v1

    .line 68
    :cond_3
    iget-object p1, p1, Lde/telekom/epub/business/beans/BeanPublishing;->publishingId:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    return v1

    :cond_4
    return v0
.end method

.method public getDeliverables()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 81
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanPublishing;->deliverables:Ljava/util/List;

    return-object v0
.end method

.method public getFrontcoverUrl()Ljava/lang/String;
    .locals 1

    .line 91
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanPublishing;->frontcoverUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getLastBoughtDate()J
    .locals 2

    .line 101
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanPublishing;->lastBoughtDate:J

    return-wide v0
.end method

.method public getPrimaryKey()J
    .locals 2

    .line 111
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanPublishing;->primaryKey:J

    return-wide v0
.end method

.method public getPublisher()Ljava/lang/String;
    .locals 1

    .line 119
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanPublishing;->publisher:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    .line 120
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanPublishing;->publisher:Ljava/lang/String;

    .line 122
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanPublishing;->publisher:Ljava/lang/String;

    return-object v0
.end method

.method public getPublishingDate()J
    .locals 5

    .line 130
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanPublishing;->publishingDate:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 131
    invoke-direct {p0}, Lde/telekom/epub/business/beans/BeanPublishing;->initLatestPublishingDateOfDeliverables()V

    .line 133
    :cond_0
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanPublishing;->publishingDate:J

    return-wide v0
.end method

.method public getPublishingId()Ljava/lang/String;
    .locals 1

    .line 138
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanPublishing;->publishingId:Ljava/lang/String;

    return-object v0
.end method

.method public getScaledcoverUrl()Ljava/lang/String;
    .locals 1

    .line 148
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanPublishing;->scaledcoverUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 158
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanPublishing;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Lde/telekom/epub/business/types/PublishingType;
    .locals 1

    .line 168
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanPublishing;->type:Lde/telekom/epub/business/types/PublishingType;

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    .line 179
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanPublishing;->publishingId:Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_0
    const/16 v1, 0x1f

    add-int/2addr v1, v0

    return v1
.end method

.method public setDeliverable(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 202
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanPublishing;->deliverables:Ljava/util/List;

    return-void

    .line 200
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter deliverables is not allowed to be null."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setFrontcoverUrl(Ljava/lang/String;)V
    .locals 0

    .line 213
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanPublishing;->frontcoverUrl:Ljava/lang/String;

    return-void
.end method

.method public setLastBoughtDate(J)V
    .locals 0

    .line 221
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanPublishing;->lastBoughtDate:J

    return-void
.end method

.method public setPrimaryKey(J)V
    .locals 0

    .line 232
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanPublishing;->primaryKey:J

    return-void
.end method

.method public setPublisher(Ljava/lang/String;)V
    .locals 0

    .line 241
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanPublishing;->publisher:Ljava/lang/String;

    return-void
.end method

.method public setPublishingId(Ljava/lang/String;)V
    .locals 0

    .line 246
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanPublishing;->publishingId:Ljava/lang/String;

    return-void
.end method

.method public setScaledcoverUrl(Ljava/lang/String;)V
    .locals 0

    .line 257
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanPublishing;->scaledcoverUrl:Ljava/lang/String;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 266
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanPublishing;->title:Ljava/lang/String;

    return-void
.end method

.method public setType(Lde/telekom/epub/business/types/PublishingType;)V
    .locals 0

    .line 279
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanPublishing;->type:Lde/telekom/epub/business/types/PublishingType;

    return-void
.end method
