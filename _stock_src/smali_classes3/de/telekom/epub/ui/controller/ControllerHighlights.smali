.class public Lde/telekom/epub/ui/controller/ControllerHighlights;
.super Ljava/lang/Object;
.source "ControllerHighlights.java"


# instance fields
.field private final annotations:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/business/beans/BeanComment;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Lde/telekom/epub/ui/activities/BasicViewerActivity;

.field private final deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field private final startEndLocations:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[",
            "Lde/telekom/epub/dom/interfaces/Location;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/controller/ControllerHighlights;->annotations:Ljava/util/ArrayList;

    .line 41
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/controller/ControllerHighlights;->startEndLocations:Ljava/util/ArrayList;

    .line 48
    iput-object p1, p0, Lde/telekom/epub/ui/controller/ControllerHighlights;->context:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    .line 49
    iput-object p2, p0, Lde/telekom/epub/ui/controller/ControllerHighlights;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/controller/ControllerHighlights;)Lde/telekom/epub/ui/activities/BasicViewerActivity;
    .locals 0

    .line 32
    iget-object p0, p0, Lde/telekom/epub/ui/controller/ControllerHighlights;->context:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/controller/ControllerHighlights;)Lde/telekom/epub/business/beans/BeanDeliverable;
    .locals 0

    .line 32
    iget-object p0, p0, Lde/telekom/epub/ui/controller/ControllerHighlights;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-object p0
.end method

.method public static createCommentClippingText(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/beans/BeanComment;Z)Ljava/lang/String;
    .locals 7

    .line 187
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 188
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthorString()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 189
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, " ("

    .line 190
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_0
    const-string p1, "\n"

    .line 192
    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 193
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanComment;->getMarkerComment()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 194
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_2

    const v4, 0x7f0e00e5

    .line 196
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    :cond_2
    const v4, 0x7f0e00e4

    .line 198
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 200
    :goto_1
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanComment;->getDocumentPosition()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->calculatePageNumber(Ljava/lang/String;)D

    move-result-wide v4

    double-to-int v4, v4

    .line 201
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanComment;->getEndPosition()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->calculatePageNumber(Ljava/lang/String;)D

    move-result-wide v5

    double-to-int v5, v5

    const/4 v6, -0x1

    if-eq v4, v6, :cond_4

    if-eq v5, v6, :cond_4

    add-int/2addr v4, v2

    add-int/2addr v5, v2

    const v2, 0x7f0e00e6

    .line 205
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 206
    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    if-eq v4, v5, :cond_3

    const-string v2, "-"

    .line 208
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    :cond_3
    const-string v2, ": "

    .line 210
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_4
    if-eqz v3, :cond_5

    .line 213
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 214
    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_5
    const-string p1, "\""

    .line 216
    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 217
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanComment;->getMarkedBookText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, "\"\n"

    .line 218
    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    if-eqz p3, :cond_6

    const p1, 0x7f0e00e2

    .line 220
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_2

    :cond_6
    const p1, 0x7f0e00e1

    .line 222
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_2
    const p1, 0x7f0e00ad

    .line 224
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 225
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanComment;->getLastEdited()J

    move-result-wide p1

    .line 224
    invoke-static {p0, p1, p2}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuffer;

    const-string p0, "\n\n-----------------------------------\n"

    .line 226
    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 227
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public addHighlight(ILde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/business/beans/BeanComment;Z)Z
    .locals 6

    const/4 v0, 0x0

    if-ltz p1, :cond_8

    .line 73
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerHighlights;->annotations:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-gt p1, v1, :cond_8

    const/4 v1, 0x2

    new-array v1, v1, [Lde/telekom/epub/dom/interfaces/Location;

    const/4 v2, 0x0

    aput-object v2, v1, v0

    const/4 v3, 0x1

    aput-object v2, v1, v3

    if-eqz p2, :cond_1

    if-nez p3, :cond_0

    goto :goto_0

    .line 86
    :cond_0
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lde/telekom/epub/dom/LocationFactory;->createLocationFromBookmark(Ljava/lang/String;)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object p2

    aput-object p2, v1, v0

    .line 87
    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lde/telekom/epub/dom/LocationFactory;->createLocationFromBookmark(Ljava/lang/String;)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object p2

    aput-object p2, v1, v3

    goto :goto_1

    :cond_1
    :goto_0
    if-eqz p4, :cond_2

    .line 82
    invoke-virtual {p4}, Lde/telekom/epub/business/beans/BeanComment;->getStartPosition()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lde/telekom/epub/dom/LocationFactory;->createLocationFromBookmark(Ljava/lang/String;)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object p2

    aput-object p2, v1, v0

    .line 83
    invoke-virtual {p4}, Lde/telekom/epub/business/beans/BeanComment;->getEndPosition()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lde/telekom/epub/dom/LocationFactory;->createLocationFromBookmark(Ljava/lang/String;)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object p2

    aput-object p2, v1, v3

    .line 89
    :cond_2
    :goto_1
    aget-object p2, v1, v0

    if-eqz p2, :cond_8

    aget-object p2, v1, v3

    if-eqz p2, :cond_8

    if-eqz p5, :cond_7

    if-eqz p4, :cond_7

    .line 96
    iget-object p2, p0, Lde/telekom/epub/ui/controller/ControllerHighlights;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {p2}, Lde/telekom/epub/business/DataFacade;->getCommentsByDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/util/List;

    move-result-object p2

    .line 97
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lde/telekom/epub/business/beans/BeanComment;

    .line 98
    invoke-virtual {p4, p3}, Lde/telekom/epub/business/beans/BeanComment;->comparePosition(Lde/telekom/epub/business/beans/BeanComment;)Z

    move-result p5

    if-eqz p5, :cond_3

    .line 100
    invoke-virtual {p4}, Lde/telekom/epub/business/beans/BeanComment;->getMarkerComment()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_4

    invoke-virtual {p4}, Lde/telekom/epub/business/beans/BeanComment;->getMarkerComment()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3}, Lde/telekom/epub/business/beans/BeanComment;->getMarkedBookText()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p2, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    const/4 p2, 0x1

    goto :goto_2

    :cond_4
    const/4 p2, 0x0

    .line 104
    :goto_2
    invoke-virtual {p3}, Lde/telekom/epub/business/beans/BeanComment;->getPrimaryKey()J

    move-result-wide v4

    invoke-virtual {p4, v4, v5}, Lde/telekom/epub/business/beans/BeanComment;->setPrimaryKey(J)V

    .line 105
    invoke-virtual {p3}, Lde/telekom/epub/business/beans/BeanComment;->getRevision()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Lde/telekom/epub/business/beans/BeanComment;->setRevision(Ljava/lang/String;)V

    .line 106
    invoke-virtual {p3}, Lde/telekom/epub/business/beans/BeanComment;->getId()J

    move-result-wide v4

    invoke-virtual {p4, v4, v5}, Lde/telekom/epub/business/beans/BeanComment;->setId(J)V

    const/4 p3, 0x1

    goto :goto_3

    :cond_5
    const/4 p2, 0x0

    const/4 p3, 0x0

    :goto_3
    if-eqz p3, :cond_6

    .line 111
    invoke-virtual {p0, p4, v0}, Lde/telekom/epub/ui/controller/ControllerHighlights;->updateHighlight(Lde/telekom/epub/business/beans/BeanComment;Z)V

    if-eqz p2, :cond_7

    .line 115
    new-instance p2, Ljava/lang/Thread;

    new-instance p3, Lde/telekom/epub/ui/controller/ControllerHighlights$1;

    invoke-direct {p3, p0, p4}, Lde/telekom/epub/ui/controller/ControllerHighlights$1;-><init>(Lde/telekom/epub/ui/controller/ControllerHighlights;Lde/telekom/epub/business/beans/BeanComment;)V

    invoke-direct {p2, p3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 120
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    goto :goto_4

    .line 123
    :cond_6
    invoke-static {p4}, Lde/telekom/epub/business/DataFacade;->addComment(Lde/telekom/epub/business/beans/BeanComment;)J

    move-result-wide p2

    .line 124
    invoke-virtual {p4, p2, p3}, Lde/telekom/epub/business/beans/BeanComment;->setPrimaryKey(J)V

    .line 125
    new-instance p2, Ljava/lang/Thread;

    new-instance p3, Lde/telekom/epub/ui/controller/ControllerHighlights$2;

    invoke-direct {p3, p0, p4}, Lde/telekom/epub/ui/controller/ControllerHighlights$2;-><init>(Lde/telekom/epub/ui/controller/ControllerHighlights;Lde/telekom/epub/business/beans/BeanComment;)V

    invoke-direct {p2, p3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 130
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 134
    :cond_7
    :goto_4
    iget-object p2, p0, Lde/telekom/epub/ui/controller/ControllerHighlights;->startEndLocations:Ljava/util/ArrayList;

    invoke-virtual {p2, p1, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 136
    iget-object p2, p0, Lde/telekom/epub/ui/controller/ControllerHighlights;->annotations:Ljava/util/ArrayList;

    invoke-virtual {p2, p1, p4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    return v3

    :cond_8
    return v0
.end method

.method public cleanUp()V
    .locals 3

    .line 173
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerHighlights;->annotations:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 175
    iget-object v2, p0, Lde/telekom/epub/ui/controller/ControllerHighlights;->annotations:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    .line 176
    iget-object v2, p0, Lde/telekom/epub/ui/controller/ControllerHighlights;->annotations:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 177
    iget-object v2, p0, Lde/telekom/epub/ui/controller/ControllerHighlights;->startEndLocations:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    add-int/lit8 v1, v1, -0x1

    add-int/lit8 v0, v0, -0x1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public getAllHighlights()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/business/beans/BeanComment;",
            ">;"
        }
    .end annotation

    .line 237
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerHighlights;->annotations:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getHighlight(Lde/telekom/epub/dom/interfaces/Location;)I
    .locals 8

    .line 266
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerHighlights;->startEndLocations:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    const/4 v3, 0x0

    const/4 v4, -0x1

    :goto_0
    if-ge v3, v0, :cond_1

    if-ne v4, v2, :cond_1

    .line 270
    iget-object v5, p0, Lde/telekom/epub/ui/controller/ControllerHighlights;->startEndLocations:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Lde/telekom/epub/dom/interfaces/Location;

    if-eqz v5, :cond_0

    .line 271
    aget-object v6, v5, v1

    const/4 v7, 0x1

    aget-object v5, v5, v7

    invoke-static {v6, v5, p1, v7}, Lde/telekom/epub/dom/rmsdk/util/LocationHelper;->isLocationBetween(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Z)Z

    move-result v5

    if-eqz v5, :cond_0

    move v4, v3

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v4
.end method

.method public final getHighlight(I)Lde/telekom/epub/business/beans/BeanComment;
    .locals 1

    if-ltz p1, :cond_0

    .line 249
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerHighlights;->annotations:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 250
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerHighlights;->annotations:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanComment;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getHighlightIndex(Lde/telekom/epub/business/beans/BeanComment;)I
    .locals 1

    .line 322
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerHighlights;->annotations:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public final getHighlightStartEndLocation(I)[Lde/telekom/epub/dom/interfaces/Location;
    .locals 1

    if-ltz p1, :cond_0

    .line 334
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerHighlights;->startEndLocations:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 335
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerHighlights;->startEndLocations:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lde/telekom/epub/dom/interfaces/Location;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public isHighlightedTextOnPage(Lde/telekom/epub/dom/interfaces/Document;)Z
    .locals 8

    .line 290
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerHighlights;->startEndLocations:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 291
    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Document;->getScreenBeginningLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v1

    .line 292
    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Document;->getScreenEndLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_3

    .line 296
    iget-object v4, p0, Lde/telekom/epub/ui/controller/ControllerHighlights;->startEndLocations:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Lde/telekom/epub/dom/interfaces/Location;

    const/4 v5, 0x1

    if-eqz v4, :cond_0

    .line 297
    aget-object v6, v4, v2

    invoke-static {v1, p1, v6, v5}, Lde/telekom/epub/dom/rmsdk/util/LocationHelper;->isLocationBetween(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Z)Z

    move-result v6

    if-eqz v6, :cond_0

    return v5

    :cond_0
    if-eqz v4, :cond_1

    .line 300
    aget-object v6, v4, v5

    invoke-static {v1, p1, v6, v5}, Lde/telekom/epub/dom/rmsdk/util/LocationHelper;->isLocationBetween(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Z)Z

    move-result v6

    if-eqz v6, :cond_1

    return v5

    :cond_1
    if-eqz v4, :cond_2

    .line 304
    aget-object v6, v4, v2

    aget-object v7, v4, v5

    invoke-static {v6, v7, v1, v5}, Lde/telekom/epub/dom/rmsdk/util/LocationHelper;->isLocationBetween(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Z)Z

    move-result v6

    if-eqz v6, :cond_2

    aget-object v6, v4, v2

    aget-object v4, v4, v5

    .line 305
    invoke-static {v6, v4, p1, v5}, Lde/telekom/epub/dom/rmsdk/util/LocationHelper;->isLocationBetween(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Z)Z

    move-result v4

    if-eqz v4, :cond_2

    return v5

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return v2
.end method

.method public removeHighlight(I)V
    .locals 1

    if-ltz p1, :cond_0

    .line 348
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerHighlights;->annotations:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 349
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerHighlights;->annotations:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 350
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerHighlights;->startEndLocations:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public updateHighlight(Lde/telekom/epub/business/beans/BeanComment;Z)V
    .locals 4

    const/4 v0, 0x1

    .line 151
    invoke-virtual {p1, v0}, Lde/telekom/epub/business/beans/BeanComment;->setDirty(Z)V

    .line 152
    invoke-virtual {p1, p2}, Lde/telekom/epub/business/beans/BeanComment;->setDeleted(Z)V

    .line 153
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->getDeltaTime()J

    move-result-wide v2

    add-long/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/business/beans/BeanComment;->setLastEdited(J)V

    .line 155
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanComment;->isDeleted()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanComment;->getRevision()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_0

    .line 157
    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->deleteCommentFromDb(Lde/telekom/epub/business/beans/BeanComment;)V

    .line 158
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/controller/ControllerHighlights;->getHighlightIndex(Lde/telekom/epub/business/beans/BeanComment;)I

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_1

    .line 160
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/controller/ControllerHighlights;->removeHighlight(I)V

    goto :goto_0

    .line 163
    :cond_0
    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->updateComment(Lde/telekom/epub/business/beans/BeanComment;)I

    :cond_1
    :goto_0
    return-void
.end method

.method public updatePersistedHighlight(Lde/telekom/epub/business/beans/BeanComment;)V
    .locals 2

    .line 356
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lde/telekom/epub/ui/controller/ControllerHighlights$3;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/controller/ControllerHighlights$3;-><init>(Lde/telekom/epub/ui/controller/ControllerHighlights;Lde/telekom/epub/business/beans/BeanComment;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 363
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
