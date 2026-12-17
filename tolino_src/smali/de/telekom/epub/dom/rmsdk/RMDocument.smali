.class public Lde/telekom/epub/dom/rmsdk/RMDocument;
.super Ljava/lang/Object;
.source "RMDocument.java"

# interfaces
.implements Lde/telekom/epub/dom/interfaces/Document;


# instance fields
.field private count:I

.field private currentLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

.field private currentPagePosition:D

.field private docName:Ljava/lang/String;

.field private loc:Lde/telekom/epub/dom/interfaces/Location;

.field private locPage:D

.field private locStr:Ljava/lang/String;

.field private final locationMonitor:Ljava/lang/Object;

.field private open:Z

.field private pageCount:D

.field private screenBeginningLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

.field private screenEndLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

.field private toc:Lde/telekom/epub/dom/interfaces/TocItem;

.field private tocEntries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanTocEntry;",
            ">;"
        }
    .end annotation
.end field

.field private tocEntryCurrent:Lde/telekom/epub/business/beans/BeanTocEntry;

.field private tocEntryCurrentIndex:I

.field private tocEntryNext:Lde/telekom/epub/business/beans/BeanTocEntry;

.field private tocEntryPrevious:Lde/telekom/epub/business/beans/BeanTocEntry;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 32
    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->docName:Ljava/lang/String;

    const/4 v1, 0x0

    .line 33
    iput-boolean v1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->open:Z

    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    .line 34
    iput-wide v2, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->pageCount:D

    .line 35
    iput-wide v2, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->currentPagePosition:D

    .line 37
    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntries:Ljava/util/List;

    .line 38
    iput v1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntryCurrentIndex:I

    .line 44
    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->currentLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 50
    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->screenBeginningLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 56
    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->screenEndLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 57
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->locationMonitor:Ljava/lang/Object;

    return-void
.end method

.method private createBeanTocEntry(Lde/telekom/epub/dom/interfaces/TocItem;IZ)Lde/telekom/epub/business/beans/BeanTocEntry;
    .locals 6

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 85
    :cond_0
    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/TocItem;->getLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->loc:Lde/telekom/epub/dom/interfaces/Location;

    .line 86
    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->locStr:Ljava/lang/String;

    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    .line 87
    iput-wide v2, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->locPage:D

    if-eqz v1, :cond_2

    .line 89
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->locStr:Ljava/lang/String;

    if-eqz p3, :cond_1

    .line 91
    iget-object p3, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->loc:Lde/telekom/epub/dom/interfaces/Location;

    invoke-interface {p3}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->locPage:D

    .line 93
    :cond_1
    iget-object p3, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->loc:Lde/telekom/epub/dom/interfaces/Location;

    invoke-interface {p3}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    .line 95
    :cond_2
    new-instance p3, Lde/telekom/epub/business/beans/BeanTocEntry;

    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/TocItem;->getTitle()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->locStr:Ljava/lang/String;

    iget-wide v4, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->locPage:D

    move-object v0, p3

    move v1, p2

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/business/beans/BeanTocEntry;-><init>(ILjava/lang/String;Ljava/lang/String;D)V

    return-object p3
.end method

.method private generateAndStoreTOC(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 6

    .line 121
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntries:Ljava/util/List;

    if-nez v0, :cond_0

    .line 122
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 123
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getToc()Lde/telekom/epub/dom/rmsdk/RMTocItem;

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->toc:Lde/telekom/epub/dom/interfaces/TocItem;

    .line 124
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntries:Ljava/util/List;

    .line 125
    iget-object v3, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->toc:Lde/telekom/epub/dom/interfaces/TocItem;

    const/4 v4, 0x0

    invoke-direct {p0, v3, v4, v2}, Lde/telekom/epub/dom/rmsdk/RMDocument;->retrievTocChildren(Lde/telekom/epub/dom/interfaces/TocItem;ILjava/util/List;)V

    .line 126
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "time to generate toc: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v0

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "duration"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_0

    .line 128
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 129
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntries:Ljava/util/List;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v4

    invoke-static {v0, v4, v5}, Lde/telekom/epub/business/DataFacade;->storeTocEntries(Ljava/util/List;J)V

    .line 130
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v0, "time to store toc in db: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    invoke-virtual {p1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method private getLocationList([J)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([J)",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Lde/telekom/epub/dom/interfaces/Location;",
            "Lde/telekom/epub/dom/interfaces/Location;",
            ">;>;"
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 274
    array-length v0, p1

    if-eqz v0, :cond_2

    array-length v0, p1

    rem-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_0

    goto :goto_1

    .line 278
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p1

    div-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    .line 279
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_1

    .line 280
    new-instance v2, Lde/telekom/epub/dom/rmsdk/RMLocation;

    aget-wide v3, p1, v1

    invoke-direct {v2, v3, v4}, Lde/telekom/epub/dom/rmsdk/RMLocation;-><init>(J)V

    .line 281
    new-instance v3, Lde/telekom/epub/dom/rmsdk/RMLocation;

    add-int/lit8 v4, v1, 0x1

    aget-wide v4, p1, v4

    invoke-direct {v3, v4, v5}, Lde/telekom/epub/dom/rmsdk/RMLocation;-><init>(J)V

    .line 283
    new-instance v4, Landroid/util/Pair;

    invoke-direct {v4, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    :cond_1
    return-object v0

    :cond_2
    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private releaseCurrentLocations()V
    .locals 2

    .line 627
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->currentLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 628
    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMLocation;->release()V

    .line 629
    iput-object v1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->currentLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 631
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->screenBeginningLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz v0, :cond_1

    .line 632
    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMLocation;->release()V

    .line 633
    iput-object v1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->screenBeginningLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 635
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->screenEndLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz v0, :cond_2

    .line 636
    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMLocation;->release()V

    .line 637
    iput-object v1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->screenEndLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    :cond_2
    return-void
.end method

.method private retrievTocChildren(Lde/telekom/epub/dom/interfaces/TocItem;ILjava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/dom/interfaces/TocItem;",
            "I",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanTocEntry;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 644
    iput v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->count:I

    const/4 v0, 0x1

    .line 645
    invoke-direct {p0, p1, p2, p3, v0}, Lde/telekom/epub/dom/rmsdk/RMDocument;->retrievTocChildrenRecursive(Lde/telekom/epub/dom/interfaces/TocItem;ILjava/util/List;Z)V

    return-void
.end method

.method private retrievTocChildrenRecursive(Lde/telekom/epub/dom/interfaces/TocItem;ILjava/util/List;Z)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/dom/interfaces/TocItem;",
            "I",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanTocEntry;",
            ">;Z)V"
        }
    .end annotation

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 651
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "retrieveTocChildren(%d)"

    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez p1, :cond_0

    return-void

    :cond_0
    if-nez p3, :cond_1

    .line 657
    iget v1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->count:I

    add-int/2addr v1, v0

    iput v1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->count:I

    goto :goto_0

    .line 659
    :cond_1
    invoke-direct {p0, p1, p2, p4}, Lde/telekom/epub/dom/rmsdk/RMDocument;->createBeanTocEntry(Lde/telekom/epub/dom/interfaces/TocItem;IZ)Lde/telekom/epub/business/beans/BeanTocEntry;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 661
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocText()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocUrl()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 662
    invoke-interface {p3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 666
    :cond_2
    :goto_0
    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/TocItem;->getChildCount()I

    move-result v1

    :goto_1
    if-ge v3, v1, :cond_4

    .line 668
    invoke-interface {p1, v3}, Lde/telekom/epub/dom/interfaces/TocItem;->getChild(I)Lde/telekom/epub/dom/interfaces/TocItem;

    move-result-object v2

    if-eqz v2, :cond_3

    add-int/lit8 v4, p2, 0x1

    .line 670
    invoke-direct {p0, v2, v4, p3, p4}, Lde/telekom/epub/dom/rmsdk/RMDocument;->retrievTocChildrenRecursive(Lde/telekom/epub/dom/interfaces/TocItem;ILjava/util/List;Z)V

    .line 672
    invoke-interface {v2}, Lde/telekom/epub/dom/interfaces/TocItem;->release()V

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_4
    return-void
.end method

.method private updateTocPosition()V
    .locals 11

    const/4 v0, 0x0

    .line 754
    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntryPrevious:Lde/telekom/epub/business/beans/BeanTocEntry;

    .line 755
    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntryNext:Lde/telekom/epub/business/beans/BeanTocEntry;

    .line 756
    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntryCurrent:Lde/telekom/epub/business/beans/BeanTocEntry;

    const/4 v1, 0x0

    .line 757
    iput v1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntryCurrentIndex:I

    .line 758
    iget-object v2, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntries:Ljava/util/List;

    if-eqz v2, :cond_6

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    .line 759
    invoke-virtual {p0}, Lde/telekom/epub/dom/rmsdk/RMDocument;->getScreenBeginningLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v2

    if-nez v2, :cond_0

    return-void

    .line 763
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/dom/rmsdk/RMDocument;->getScreenEndLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v3

    if-nez v3, :cond_1

    return-void

    .line 767
    :cond_1
    invoke-interface {v2}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v4

    .line 768
    invoke-interface {v3}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v2

    .line 770
    iget-object v6, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntries:Ljava/util/List;

    invoke-interface {v6, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lde/telekom/epub/business/beans/BeanTocEntry;

    invoke-virtual {v6, p0}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocPage(Lde/telekom/epub/dom/rmsdk/RMDocument;)D

    move-result-wide v6

    cmpg-double v8, v4, v6

    if-gez v8, :cond_3

    .line 771
    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntryPrevious:Lde/telekom/epub/business/beans/BeanTocEntry;

    .line 772
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntries:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanTocEntry;

    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntryNext:Lde/telekom/epub/business/beans/BeanTocEntry;

    .line 773
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntries:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanTocEntry;

    invoke-virtual {v0, p0}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocPage(Lde/telekom/epub/dom/rmsdk/RMDocument;)D

    move-result-wide v0

    cmpl-double v4, v2, v0

    if-lez v4, :cond_2

    .line 774
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntryNext:Lde/telekom/epub/business/beans/BeanTocEntry;

    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntryCurrent:Lde/telekom/epub/business/beans/BeanTocEntry;

    :cond_2
    return-void

    :cond_3
    const/4 v0, -0x1

    .line 779
    :goto_0
    iget-object v6, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntries:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v1, v6, :cond_5

    .line 780
    iget-object v6, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntries:Ljava/util/List;

    invoke-interface {v6, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lde/telekom/epub/business/beans/BeanTocEntry;

    .line 781
    invoke-virtual {v6, p0}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocPage(Lde/telekom/epub/dom/rmsdk/RMDocument;)D

    move-result-wide v7

    cmpl-double v9, v4, v7

    if-lez v9, :cond_4

    .line 782
    iput-object v6, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntryPrevious:Lde/telekom/epub/business/beans/BeanTocEntry;

    .line 783
    iput-object v6, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntryCurrent:Lde/telekom/epub/business/beans/BeanTocEntry;

    .line 784
    iput v1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntryCurrentIndex:I

    add-int/lit8 v0, v1, 0x1

    move v10, v1

    move v1, v0

    move v0, v10

    goto :goto_0

    .line 787
    :cond_4
    invoke-virtual {v6, p0}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocPage(Lde/telekom/epub/dom/rmsdk/RMDocument;)D

    move-result-wide v7

    cmpg-double v9, v4, v7

    if-gtz v9, :cond_5

    invoke-virtual {v6, p0}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocPage(Lde/telekom/epub/dom/rmsdk/RMDocument;)D

    move-result-wide v4

    cmpl-double v7, v2, v4

    if-ltz v7, :cond_5

    .line 788
    iput-object v6, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntryCurrent:Lde/telekom/epub/business/beans/BeanTocEntry;

    .line 789
    iput v1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntryCurrentIndex:I

    :cond_5
    add-int/lit8 v0, v0, 0x1

    .line 795
    iget-object v1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_6

    .line 796
    iget-object v1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntries:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanTocEntry;

    .line 797
    invoke-virtual {v1, p0}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocPage(Lde/telekom/epub/dom/rmsdk/RMDocument;)D

    move-result-wide v4

    cmpg-double v6, v2, v4

    if-gez v6, :cond_5

    .line 798
    iput-object v1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntryNext:Lde/telekom/epub/business/beans/BeanTocEntry;

    :cond_6
    return-void
.end method


# virtual methods
.method public calculatePageNumber(Ljava/lang/String;)D
    .locals 2

    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    if-nez p1, :cond_0

    return-wide v0

    .line 877
    :cond_0
    invoke-virtual {p0, p1}, Lde/telekom/epub/dom/rmsdk/RMDocument;->getLocationFromBookmark(Ljava/lang/String;)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 879
    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v0

    .line 880
    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    :cond_1
    return-wide v0
.end method

.method public close()V
    .locals 2

    .line 68
    iget-boolean v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->open:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 69
    iput-boolean v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->open:Z

    .line 70
    invoke-direct {p0}, Lde/telekom/epub/dom/rmsdk/RMDocument;->releaseCurrentLocations()V

    .line 71
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    monitor-enter v0

    .line 72
    :try_start_0
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->closeDocument()V

    .line 73
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_0
    :goto_0
    return-void
.end method

.method public findText(Ljava/lang/String;Lde/telekom/epub/dom/interfaces/Location;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lde/telekom/epub/dom/interfaces/Location;",
            ")",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Lde/telekom/epub/dom/interfaces/Location;",
            "Lde/telekom/epub/dom/interfaces/Location;",
            ">;>;"
        }
    .end annotation

    .line 104
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    check-cast p2, Lde/telekom/epub/dom/rmsdk/RMLocation;

    invoke-virtual {p2}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPeerAddress()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->findText(Ljava/lang/String;J)[J

    move-result-object p1

    .line 106
    invoke-direct {p0, p1}, Lde/telekom/epub/dom/rmsdk/RMDocument;->getLocationList([J)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public findTextBetween(Ljava/lang/String;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lde/telekom/epub/dom/interfaces/Location;",
            "Lde/telekom/epub/dom/interfaces/Location;",
            ")",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Lde/telekom/epub/dom/interfaces/Location;",
            "Lde/telekom/epub/dom/interfaces/Location;",
            ">;>;"
        }
    .end annotation

    .line 113
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    check-cast p2, Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 114
    invoke-virtual {p2}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPeerAddress()J

    move-result-wide v2

    check-cast p3, Lde/telekom/epub/dom/rmsdk/RMLocation;

    invoke-virtual {p3}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPeerAddress()J

    move-result-wide v4

    move-object v1, p1

    .line 113
    invoke-virtual/range {v0 .. v5}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->findTextBetween(Ljava/lang/String;JJ)[J

    move-result-object p1

    .line 116
    invoke-direct {p0, p1}, Lde/telekom/epub/dom/rmsdk/RMDocument;->getLocationList([J)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public getAuthor()Ljava/lang/String;
    .locals 1

    .line 141
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getAuthor()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCreationDate()Ljava/lang/String;
    .locals 1

    .line 150
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getCreationDate()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentLocation()Lde/telekom/epub/dom/interfaces/Location;
    .locals 1

    .line 178
    invoke-virtual {p0}, Lde/telekom/epub/dom/rmsdk/RMDocument;->isOpen()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 181
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->currentLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-nez v0, :cond_1

    .line 182
    invoke-virtual {p0}, Lde/telekom/epub/dom/rmsdk/RMDocument;->loadLocations()V

    .line 184
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->currentLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    return-object v0
.end method

.method public getCurrentLocationUnmanaged()Lde/telekom/epub/dom/interfaces/Location;
    .locals 3

    .line 195
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    .line 196
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getCurrentPage()D

    move-result-wide v1

    .line 195
    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getLocationFromPagePosition(D)J

    move-result-wide v0

    .line 197
    new-instance v2, Lde/telekom/epub/dom/rmsdk/RMLocation;

    invoke-direct {v2, v0, v1}, Lde/telekom/epub/dom/rmsdk/RMLocation;-><init>(J)V

    return-object v2
.end method

.method public getCurrentPageHeight()D
    .locals 2

    .line 206
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getCurrentHeight()D

    move-result-wide v0

    return-wide v0
.end method

.method public getCurrentPageWidth()D
    .locals 2

    .line 215
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getCurrentWidth()D

    move-result-wide v0

    return-wide v0
.end method

.method public getDocumentCurrentPage()D
    .locals 2

    .line 224
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getCurrentPage()D

    move-result-wide v0

    return-wide v0
.end method

.method public getEndOfDocumentLocation()Lde/telekom/epub/dom/interfaces/Location;
    .locals 4

    .line 237
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getEndOfDocument()J

    move-result-wide v0

    .line 238
    new-instance v2, Lde/telekom/epub/dom/rmsdk/RMLocation;

    new-instance v3, Lde/telekom/epub/dom/rmsdk/NativePointer;

    invoke-direct {v3, v0, v1}, Lde/telekom/epub/dom/rmsdk/NativePointer;-><init>(J)V

    invoke-direct {v2, v3}, Lde/telekom/epub/dom/rmsdk/RMLocation;-><init>(Lde/telekom/epub/dom/rmsdk/NativePointer;)V

    return-object v2
.end method

.method public getExpirationDate()J
    .locals 2

    .line 159
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getExpirationDate()J

    move-result-wide v0

    return-wide v0
.end method

.method public getLanguage()Ljava/lang/String;
    .locals 1

    .line 247
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getLanguage()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getLoanID()Ljava/lang/String;
    .locals 1

    .line 168
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getLoanID()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getLocationFromBookmark(Ljava/lang/String;)Lde/telekom/epub/dom/interfaces/Location;
    .locals 0

    .line 256
    invoke-static {p1}, Lde/telekom/epub/dom/LocationFactory;->createLocationFromBookmark(Ljava/lang/String;)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object p1

    return-object p1
.end method

.method public getLocationFromPagePosition(D)Lde/telekom/epub/dom/interfaces/Location;
    .locals 3

    .line 265
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getLocationFromPagePosition(D)J

    move-result-wide p1

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-eqz v2, :cond_0

    .line 267
    new-instance v0, Lde/telekom/epub/dom/rmsdk/RMLocation;

    new-instance v1, Lde/telekom/epub/dom/rmsdk/NativePointer;

    invoke-direct {v1, p1, p2}, Lde/telekom/epub/dom/rmsdk/NativePointer;-><init>(J)V

    invoke-direct {v0, v1}, Lde/telekom/epub/dom/rmsdk/RMLocation;-><init>(Lde/telekom/epub/dom/rmsdk/NativePointer;)V

    return-object v0

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 295
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->docName:Ljava/lang/String;

    return-object v0
.end method

.method public final getPageCount()D
    .locals 2

    .line 316
    iget-wide v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->pageCount:D

    return-wide v0
.end method

.method public getPageDimension(D)Lde/telekom/epub/dom/PageDimension;
    .locals 1

    .line 325
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getPageDimension(D)Lde/telekom/epub/dom/PageDimension;

    move-result-object p1

    return-object p1
.end method

.method public getScreenBeginningLocation()Lde/telekom/epub/dom/interfaces/Location;
    .locals 1

    .line 346
    invoke-virtual {p0}, Lde/telekom/epub/dom/rmsdk/RMDocument;->isOpen()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 349
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->screenBeginningLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-nez v0, :cond_1

    .line 350
    invoke-virtual {p0}, Lde/telekom/epub/dom/rmsdk/RMDocument;->loadLocations()V

    .line 352
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->screenBeginningLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    return-object v0
.end method

.method public getScreenEndLocation()Lde/telekom/epub/dom/interfaces/Location;
    .locals 1

    .line 361
    invoke-virtual {p0}, Lde/telekom/epub/dom/rmsdk/RMDocument;->isOpen()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 364
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->screenEndLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-nez v0, :cond_1

    .line 365
    invoke-virtual {p0}, Lde/telekom/epub/dom/rmsdk/RMDocument;->loadLocations()V

    .line 367
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->screenEndLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    return-object v0
.end method

.method public getText(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)Ljava/lang/String;
    .locals 0

    .line 376
    check-cast p1, Lde/telekom/epub/dom/rmsdk/RMLocation;

    check-cast p2, Lde/telekom/epub/dom/rmsdk/RMLocation;

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/dom/rmsdk/RMDocument;->getText(Lde/telekom/epub/dom/rmsdk/RMLocation;Lde/telekom/epub/dom/rmsdk/RMLocation;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getText(Lde/telekom/epub/dom/rmsdk/RMLocation;Lde/telekom/epub/dom/rmsdk/RMLocation;)Ljava/lang/String;
    .locals 3

    .line 390
    invoke-virtual {p1, p2}, Lde/telekom/epub/dom/rmsdk/RMLocation;->compare(Lde/telekom/epub/dom/interfaces/Location;)I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 394
    :cond_0
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {p1}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPeerAddress()J

    move-result-wide v1

    invoke-virtual {p2}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPeerAddress()J

    move-result-wide p1

    invoke-virtual {v0, v1, v2, p1, p2}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getText(JJ)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 392
    :cond_1
    :goto_0
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {p2}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPeerAddress()J

    move-result-wide v1

    invoke-virtual {p1}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPeerAddress()J

    move-result-wide p1

    invoke-virtual {v0, v1, v2, p1, p2}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getText(JJ)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 403
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getTitle()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTocEntries(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanTocEntry;",
            ">;"
        }
    .end annotation

    .line 412
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntries:Ljava/util/List;

    if-nez v0, :cond_1

    if-eqz p1, :cond_0

    .line 414
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 415
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v2

    invoke-static {v2, v3}, Lde/telekom/epub/business/DataFacade;->getTocEntries(J)Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntries:Ljava/util/List;

    .line 416
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "time to read toc from db: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v0

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "duration"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 418
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntries:Ljava/util/List;

    if-nez v0, :cond_1

    .line 419
    invoke-direct {p0, p1}, Lde/telekom/epub/dom/rmsdk/RMDocument;->generateAndStoreTOC(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 422
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntries:Ljava/util/List;

    return-object p1
.end method

.method public getTocEntryCurrent(Z)Lde/telekom/epub/business/beans/BeanTocEntry;
    .locals 1

    .line 831
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntryCurrent:Lde/telekom/epub/business/beans/BeanTocEntry;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_1

    .line 832
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/dom/rmsdk/RMDocument;->updateTocPosition()V

    .line 834
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntryCurrent:Lde/telekom/epub/business/beans/BeanTocEntry;

    return-object p1
.end method

.method public getTocEntryCurrentIndex()I
    .locals 1

    .line 866
    iget v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntryCurrentIndex:I

    return v0
.end method

.method public getTocEntryNext(Z)Lde/telekom/epub/business/beans/BeanTocEntry;
    .locals 1

    .line 304
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntryNext:Lde/telekom/epub/business/beans/BeanTocEntry;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_1

    .line 305
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/dom/rmsdk/RMDocument;->updateTocPosition()V

    .line 307
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntryNext:Lde/telekom/epub/business/beans/BeanTocEntry;

    return-object p1
.end method

.method public getTocEntryPrevious(Z)Lde/telekom/epub/business/beans/BeanTocEntry;
    .locals 1

    .line 334
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntryPrevious:Lde/telekom/epub/business/beans/BeanTocEntry;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_1

    .line 335
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/dom/rmsdk/RMDocument;->updateTocPosition()V

    .line 337
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntryPrevious:Lde/telekom/epub/business/beans/BeanTocEntry;

    return-object p1
.end method

.method public getTocPageNext(Z)D
    .locals 2

    .line 843
    invoke-virtual {p0, p1}, Lde/telekom/epub/dom/rmsdk/RMDocument;->getTocEntryNext(Z)Lde/telekom/epub/business/beans/BeanTocEntry;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 845
    invoke-virtual {p1, p0}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocPage(Lde/telekom/epub/dom/rmsdk/RMDocument;)D

    move-result-wide v0

    return-wide v0

    .line 847
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/dom/rmsdk/RMDocument;->getPageCount()D

    move-result-wide v0

    return-wide v0
.end method

.method public getTocPageNextRelativeTo(D)D
    .locals 6

    .line 738
    iget-wide v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->pageCount:D

    .line 739
    iget-object v2, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntries:Ljava/util/List;

    if-eqz v2, :cond_0

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 740
    iget-object v2, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    :goto_0
    if-ltz v2, :cond_0

    .line 741
    iget-object v3, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntries:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/business/beans/BeanTocEntry;

    invoke-virtual {v3, p0}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocPage(Lde/telekom/epub/dom/rmsdk/RMDocument;)D

    move-result-wide v3

    cmpg-double v5, p1, v3

    if-gez v5, :cond_0

    add-int/lit8 v2, v2, -0x1

    move-wide v0, v3

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method public getTocPagePrevious(Z)D
    .locals 2

    .line 857
    invoke-virtual {p0, p1}, Lde/telekom/epub/dom/rmsdk/RMDocument;->getTocEntryPrevious(Z)Lde/telekom/epub/business/beans/BeanTocEntry;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 859
    invoke-virtual {p1, p0}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocPage(Lde/telekom/epub/dom/rmsdk/RMDocument;)D

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getTocPagePreviousRelativeTo(D)D
    .locals 6

    .line 719
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntries:Ljava/util/List;

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 720
    :goto_0
    iget-object v3, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntries:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_0

    .line 721
    iget-object v3, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntries:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/business/beans/BeanTocEntry;

    invoke-virtual {v3, p0}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocPage(Lde/telekom/epub/dom/rmsdk/RMDocument;)D

    move-result-wide v3

    cmpl-double v5, p1, v3

    if-lez v5, :cond_0

    add-int/lit8 v0, v0, 0x1

    move-wide v1, v3

    goto :goto_0

    :cond_0
    return-wide v1
.end method

.method public isOpen()Z
    .locals 1

    .line 431
    iget-boolean v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->open:Z

    return v0
.end method

.method public isPageInLastChapter(D)Z
    .locals 4

    .line 816
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntries:Ljava/util/List;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 817
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanTocEntry;

    if-eqz v0, :cond_0

    .line 818
    invoke-virtual {v0, p0}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocPage(Lde/telekom/epub/dom/rmsdk/RMDocument;)D

    move-result-wide v2

    cmpl-double v0, v2, p1

    if-lez v0, :cond_0

    const/4 v1, 0x0

    :cond_0
    return v1
.end method

.method public loadLocations()V
    .locals 7

    .line 440
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->locationMonitor:Ljava/lang/Object;

    monitor-enter v0

    .line 441
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->screenBeginningLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->screenEndLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->currentLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-nez v1, :cond_4

    .line 442
    :cond_0
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getScreenLocations()[J

    move-result-object v1

    if-eqz v1, :cond_4

    .line 444
    invoke-direct {p0}, Lde/telekom/epub/dom/rmsdk/RMDocument;->releaseCurrentLocations()V

    .line 445
    new-instance v2, Lde/telekom/epub/dom/rmsdk/RMLocation;

    const/4 v3, 0x0

    aget-wide v4, v1, v3

    invoke-direct {v2, v4, v5}, Lde/telekom/epub/dom/rmsdk/RMLocation;-><init>(J)V

    iput-object v2, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->screenBeginningLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 446
    new-instance v2, Lde/telekom/epub/dom/rmsdk/RMLocation;

    const/4 v4, 0x1

    aget-wide v5, v1, v4

    invoke-direct {v2, v5, v6}, Lde/telekom/epub/dom/rmsdk/RMLocation;-><init>(J)V

    iput-object v2, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->screenEndLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 447
    new-instance v2, Lde/telekom/epub/dom/rmsdk/RMLocation;

    const/4 v5, 0x2

    aget-wide v5, v1, v5

    invoke-direct {v2, v5, v6}, Lde/telekom/epub/dom/rmsdk/RMLocation;-><init>(J)V

    iput-object v2, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->currentLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 448
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 449
    iget-object v1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->screenBeginningLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz v1, :cond_1

    const-string v1, "loadLocations(): screenBeginning = %s"

    new-array v2, v4, [Ljava/lang/Object;

    .line 450
    iget-object v5, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->screenBeginningLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    invoke-virtual {v5}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPagePosition()D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v2, v3

    invoke-static {v1, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 452
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->screenEndLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz v1, :cond_2

    const-string v1, "loadLocations(): screenEnd = %s"

    new-array v2, v4, [Ljava/lang/Object;

    .line 453
    iget-object v5, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->screenEndLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    invoke-virtual {v5}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPagePosition()D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v2, v3

    invoke-static {v1, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 455
    :cond_2
    iget-object v1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->currentLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz v1, :cond_3

    const-string v1, "loadLocations(): current = %s"

    new-array v2, v4, [Ljava/lang/Object;

    .line 456
    iget-object v4, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->currentLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    invoke-virtual {v4}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPagePosition()D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 459
    :cond_3
    iget-object v1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->currentLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz v1, :cond_4

    .line 460
    iget-object v1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->currentLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    invoke-virtual {v1}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPagePosition()D

    move-result-wide v1

    iput-wide v1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->currentPagePosition:D

    .line 464
    :cond_4
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public navigateToLocation(Lde/telekom/epub/dom/interfaces/Location;)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 473
    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "navigateToLocation(): location = %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 474
    invoke-direct {p0}, Lde/telekom/epub/dom/rmsdk/RMDocument;->releaseCurrentLocations()V

    .line 475
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->gotoLocation(Lde/telekom/epub/dom/interfaces/Location;)V

    return-void
.end method

.method public navigateToPage(D)Z
    .locals 5

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 484
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "navigateToPage(): page = %s"

    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 485
    invoke-direct {p0}, Lde/telekom/epub/dom/rmsdk/RMDocument;->releaseCurrentLocations()V

    const-wide/16 v1, 0x0

    cmpg-double v4, p1, v1

    if-ltz v4, :cond_1

    .line 486
    invoke-virtual {p0}, Lde/telekom/epub/dom/rmsdk/RMDocument;->getPageCount()D

    move-result-wide v1

    cmpl-double v4, p1, v1

    if-ltz v4, :cond_0

    goto :goto_0

    .line 489
    :cond_0
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->gotoPage(D)V

    return v0

    :cond_1
    :goto_0
    return v3
.end method

.method public nextScreen()V
    .locals 1

    .line 499
    invoke-direct {p0}, Lde/telekom/epub/dom/rmsdk/RMDocument;->releaseCurrentLocations()V

    .line 500
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->nextScreen()V

    return-void
.end method

.method public open(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Z)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 548
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    monitor-enter v0

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    .line 550
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1

    :cond_0
    const-string p2, ""

    const-string v2, "open document with empty password, is this what you want?"

    new-array v3, v1, [Ljava/lang/Object;

    .line 552
    invoke-static {v2, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    if-eqz p1, :cond_6

    .line 554
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_6

    if-eqz p5, :cond_2

    const-string v2, ""

    .line 557
    invoke-virtual {v2, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 558
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v2

    invoke-virtual {v2, p5}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->setCssContent(Ljava/lang/String;)V

    .line 560
    :cond_2
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object p5

    invoke-virtual {p5, p1, p2, p3, p4}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->openDocumentWithKeyAndIV(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_5

    const/4 p1, 0x1

    .line 561
    iput-boolean p1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->open:Z

    .line 562
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getPageCount()D

    move-result-wide p2

    iput-wide p2, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->pageCount:D

    if-eqz p6, :cond_4

    .line 564
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object p2

    iget-object p3, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->currentLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz p3, :cond_3

    iget-object p3, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->currentLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 565
    invoke-virtual {p3}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPagePosition()D

    move-result-wide p3

    goto :goto_0

    :cond_3
    const-wide/16 p3, 0x0

    .line 564
    :goto_0
    invoke-virtual {p2, p3, p4}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->gotoPage(D)V

    .line 567
    :cond_4
    monitor-exit v0

    return p1

    .line 569
    :cond_5
    monitor-exit v0

    return v1

    .line 555
    :cond_6
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "can not open empty/null file URL"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_0
    move-exception p1

    .line 570
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public open(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Z)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 512
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    monitor-enter v0

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    .line 514
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1

    :cond_0
    const-string p2, ""

    const-string v2, "open document with empty password, is this what you want?"

    new-array v3, v1, [Ljava/lang/Object;

    .line 516
    invoke-static {v2, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    if-eqz p1, :cond_6

    .line 518
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_6

    if-eqz p4, :cond_2

    const-string v2, ""

    .line 522
    invoke-virtual {v2, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 523
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v2

    invoke-virtual {v2, p4}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->setCssContent(Ljava/lang/String;)V

    .line 526
    :cond_2
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object p4

    invoke-virtual {p4, p1, p2, p3}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->openDocumentWithPassword(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_5

    const/4 p1, 0x1

    .line 527
    iput-boolean p1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->open:Z

    .line 528
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getPageCount()D

    move-result-wide p2

    iput-wide p2, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->pageCount:D

    if-eqz p5, :cond_4

    .line 530
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object p2

    iget-object p3, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->currentLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz p3, :cond_3

    iget-object p3, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->currentLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 531
    invoke-virtual {p3}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPagePosition()D

    move-result-wide p3

    goto :goto_0

    :cond_3
    const-wide/16 p3, 0x0

    .line 530
    :goto_0
    invoke-virtual {p2, p3, p4}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->gotoPage(D)V

    .line 533
    :cond_4
    monitor-exit v0

    return p1

    .line 535
    :cond_5
    monitor-exit v0

    return v1

    .line 519
    :cond_6
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "can not open empty/null file URL"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_0
    move-exception p1

    .line 536
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public openKoboDRMBook(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Z)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Z)Z"
        }
    .end annotation

    .line 575
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    monitor-enter v0

    if-eqz p1, :cond_5

    .line 576
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    if-eqz p2, :cond_4

    .line 579
    invoke-interface {p2}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    if-eqz p3, :cond_0

    .line 582
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 583
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v1

    invoke-virtual {v1, p3}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->setCssContent(Ljava/lang/String;)V

    .line 585
    :cond_0
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->openKoboDocument(Ljava/lang/String;Ljava/util/Map;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x1

    .line 586
    iput-boolean p1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->open:Z

    .line 587
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getPageCount()D

    move-result-wide p2

    iput-wide p2, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->pageCount:D

    if-eqz p4, :cond_2

    .line 589
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object p2

    iget-object p3, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->currentLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz p3, :cond_1

    iget-object p3, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->currentLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    invoke-virtual {p3}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPagePosition()D

    move-result-wide p3

    goto :goto_0

    :cond_1
    const-wide/16 p3, 0x0

    :goto_0
    invoke-virtual {p2, p3, p4}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->gotoPage(D)V

    .line 591
    :cond_2
    monitor-exit v0

    return p1

    :cond_3
    const/4 p1, 0x0

    .line 593
    monitor-exit v0

    return p1

    .line 580
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "can not open book with kobo drm book -> no keys!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 577
    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "can not open book with empty/null file URL!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_0
    move-exception p1

    .line 594
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public prepareTocFromOutside()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanTocEntry;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "prepareTocFromOutside()"

    .line 602
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 603
    invoke-virtual {p0}, Lde/telekom/epub/dom/rmsdk/RMDocument;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 604
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getToc()Lde/telekom/epub/dom/rmsdk/RMTocItem;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->toc:Lde/telekom/epub/dom/interfaces/TocItem;

    .line 605
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntries:Ljava/util/List;

    .line 606
    iget-object v2, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->toc:Lde/telekom/epub/dom/interfaces/TocItem;

    invoke-direct {p0, v2, v0, v1}, Lde/telekom/epub/dom/rmsdk/RMDocument;->retrievTocChildren(Lde/telekom/epub/dom/interfaces/TocItem;ILjava/util/List;)V

    :cond_0
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "end prepareTocFromOutside()"

    .line 608
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 609
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->tocEntries:Ljava/util/List;

    return-object v0
.end method

.method public previousScreen()V
    .locals 1

    .line 618
    invoke-direct {p0}, Lde/telekom/epub/dom/rmsdk/RMDocument;->releaseCurrentLocations()V

    .line 619
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->previousScreen()V

    return-void
.end method

.method public setCurrentLocation(Lde/telekom/epub/dom/interfaces/Location;)V
    .locals 1

    .line 686
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->locationMonitor:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p1, :cond_0

    .line 688
    :try_start_0
    invoke-direct {p0}, Lde/telekom/epub/dom/rmsdk/RMDocument;->releaseCurrentLocations()V

    .line 690
    :cond_0
    check-cast p1, Lde/telekom/epub/dom/rmsdk/RMLocation;

    iput-object p1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->currentLocation:Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 691
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 700
    iput-object p1, p0, Lde/telekom/epub/dom/rmsdk/RMDocument;->docName:Ljava/lang/String;

    return-void
.end method

.method public showPageNumbers(Z)V
    .locals 1

    .line 709
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->showPageNumbers(Z)V

    return-void
.end method
