.class public Lde/telekom/epub/business/beans/BeanBookmarkBrowser;
.super Ljava/lang/Object;
.source "BeanBookmarkBrowser.java"


# instance fields
.field private creationDate:J

.field private lastUsageDate:J

.field private primaryKey:J

.field private title:Ljava/lang/String;

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 6
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->primaryKey:J

    const-wide/16 v0, 0x0

    .line 7
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->creationDate:J

    .line 8
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->lastUsageDate:J

    const/4 v0, 0x0

    .line 9
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->title:Ljava/lang/String;

    .line 10
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->url:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getCreationDate()J
    .locals 2

    .line 14
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->creationDate:J

    return-wide v0
.end method

.method public getLastUsageDate()J
    .locals 2

    .line 24
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->lastUsageDate:J

    return-wide v0
.end method

.method public getPrimaryKey()J
    .locals 2

    .line 34
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->primaryKey:J

    return-wide v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 44
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    .line 54
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->url:Ljava/lang/String;

    return-object v0
.end method

.method public setCreationDate(J)V
    .locals 0

    .line 19
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->creationDate:J

    return-void
.end method

.method public setLastUsageDate(J)V
    .locals 0

    .line 29
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->lastUsageDate:J

    return-void
.end method

.method public setPrimaryKey(J)V
    .locals 0

    .line 39
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->primaryKey:J

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->title:Ljava/lang/String;

    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->url:Ljava/lang/String;

    return-void
.end method
