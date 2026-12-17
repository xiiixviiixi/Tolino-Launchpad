.class public Lde/telekom/epub/business/beans/BeanSyncInfo;
.super Ljava/lang/Object;
.source "BeanSyncInfo.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x52235a4bc334df6bL


# instance fields
.field private bookmarkMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private commentsMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanComment;",
            ">;>;"
        }
    .end annotation
.end field

.field private currentSortation:I

.field private dogearsMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDogear;",
            ">;>;"
        }
    .end annotation
.end field

.field private lastModified:J

.field private lastReadDatesMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getBookmarkMap()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 45
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanSyncInfo;->bookmarkMap:Ljava/util/Map;

    return-object v0
.end method

.method public getCommentList(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanComment;",
            ">;"
        }
    .end annotation

    .line 58
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanSyncInfo;->commentsMap:Ljava/util/Map;

    if-eqz v0, :cond_0

    .line 59
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getCommentsMap()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanComment;",
            ">;>;"
        }
    .end annotation

    .line 71
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanSyncInfo;->commentsMap:Ljava/util/Map;

    return-object v0
.end method

.method public getCurrentSortation()I
    .locals 1

    .line 81
    iget v0, p0, Lde/telekom/epub/business/beans/BeanSyncInfo;->currentSortation:I

    return v0
.end method

.method public getDogearList(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDogear;",
            ">;"
        }
    .end annotation

    .line 93
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanSyncInfo;->dogearsMap:Ljava/util/Map;

    if-eqz v0, :cond_0

    .line 94
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getDogearsMap()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDogear;",
            ">;>;"
        }
    .end annotation

    .line 108
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanSyncInfo;->dogearsMap:Ljava/util/Map;

    return-object v0
.end method

.method public getLastModified()J
    .locals 2

    .line 116
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanSyncInfo;->lastModified:J

    return-wide v0
.end method

.method public getLastReadDate(Ljava/lang/String;)J
    .locals 3

    .line 125
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanSyncInfo;->lastReadDatesMap:Ljava/util/Map;

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_0

    .line 126
    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 129
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanSyncInfo;->lastReadDatesMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    :cond_0
    return-wide v1
.end method

.method public getLastReadDatesMap()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 141
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanSyncInfo;->lastReadDatesMap:Ljava/util/Map;

    return-object v0
.end method

.method public getbookmark(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 32
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanSyncInfo;->bookmarkMap:Ljava/util/Map;

    if-eqz v0, :cond_0

    .line 33
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public setBookmarkMap(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 149
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanSyncInfo;->bookmarkMap:Ljava/util/Map;

    return-void
.end method

.method public setCommentsMap(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanComment;",
            ">;>;)V"
        }
    .end annotation

    .line 157
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanSyncInfo;->commentsMap:Ljava/util/Map;

    return-void
.end method

.method public setCurrentSortation(I)V
    .locals 0

    .line 165
    iput p1, p0, Lde/telekom/epub/business/beans/BeanSyncInfo;->currentSortation:I

    return-void
.end method

.method public setDogearsMap(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDogear;",
            ">;>;)V"
        }
    .end annotation

    .line 173
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanSyncInfo;->dogearsMap:Ljava/util/Map;

    return-void
.end method

.method public setLastModified(J)V
    .locals 0

    .line 181
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanSyncInfo;->lastModified:J

    return-void
.end method

.method public setLastReadDatesMap(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .line 189
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanSyncInfo;->lastReadDatesMap:Ljava/util/Map;

    return-void
.end method
