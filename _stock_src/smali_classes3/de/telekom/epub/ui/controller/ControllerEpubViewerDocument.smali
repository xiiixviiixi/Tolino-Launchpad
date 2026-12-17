.class public final Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;
.super Ljava/lang/Object;
.source "ControllerEpubViewerDocument.java"


# static fields
.field public static final COMMENT_HIGHTLIGHT_COLOR:Ljava/lang/String; = "0xCCCCCC"

.field public static final COMMENT_NOTE_COLOR:Ljava/lang/String; = "0xA5A5A5"

.field private static final LOG_TAG:Ljava/lang/String; = "ControllerEpubViewerDocument"

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final context:Lde/telekom/epub/ui/activities/BasicViewerActivity;

.field private currentLocationAfterRotation:Lde/telekom/epub/dom/interfaces/Location;

.field private final deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field private document:Lde/telekom/epub/dom/interfaces/Document;

.field private final epubView:Lde/telekom/epub/ui/views/EpubView;

.field private final highlightController:Lde/telekom/epub/ui/controller/ControllerHighlights;

.field private lastRecomputeSelStartEndRect:Landroid/graphics/RectF;

.field private rmRenderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 42
    const-class v0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    .line 43
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/dom/interfaces/Document;Lde/telekom/epub/ui/views/EpubView;)V
    .locals 1

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 39
    iput-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->document:Lde/telekom/epub/dom/interfaces/Document;

    .line 40
    iput-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->rmRenderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    .line 41
    iput-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->currentLocationAfterRotation:Lde/telekom/epub/dom/interfaces/Location;

    .line 68
    iput-object p1, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->context:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    .line 69
    iput-object p3, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->document:Lde/telekom/epub/dom/interfaces/Document;

    .line 70
    iput-object p4, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->epubView:Lde/telekom/epub/ui/views/EpubView;

    .line 73
    new-instance p4, Lde/telekom/epub/dom/rmsdk/RMRenderer;

    invoke-direct {p4}, Lde/telekom/epub/dom/rmsdk/RMRenderer;-><init>()V

    iput-object p4, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->rmRenderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    if-eqz p3, :cond_0

    const/4 p4, 0x0

    .line 77
    invoke-interface {p3, p4}, Lde/telekom/epub/dom/interfaces/Document;->showPageNumbers(Z)V

    .line 81
    :cond_0
    iput-object p2, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 84
    new-instance p3, Lde/telekom/epub/ui/controller/ControllerHighlights;

    invoke-direct {p3, p1, p2}, Lde/telekom/epub/ui/controller/ControllerHighlights;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    iput-object p3, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->highlightController:Lde/telekom/epub/ui/controller/ControllerHighlights;

    if-eqz p2, :cond_1

    .line 86
    invoke-direct {p0}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->loadHighlights()V

    .line 90
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->rmRenderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    const-string p2, "0xCCCCCC"

    invoke-virtual {p1, p2}, Lde/telekom/epub/dom/rmsdk/RMRenderer;->setSelectionColor(Ljava/lang/String;)V

    return-void
.end method

.method private getIncreaseOfHighestCommentNumber()I
    .locals 4

    .line 472
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->highlightController:Lde/telekom/epub/ui/controller/ControllerHighlights;

    const/4 v1, -0x1

    if-eqz v0, :cond_1

    .line 473
    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerHighlights;->getAllHighlights()Ljava/util/ArrayList;

    move-result-object v0

    .line 474
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanComment;

    if-eqz v2, :cond_0

    .line 475
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanComment;->getNumber()I

    move-result v3

    if-le v3, v1, :cond_0

    .line 476
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanComment;->getNumber()I

    move-result v1

    goto :goto_0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    return v1
.end method

.method private loadHighlights()V
    .locals 12

    .line 605
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-nez v0, :cond_0

    return-void

    .line 609
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->getCommentsByDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/util/List;

    move-result-object v0

    .line 616
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_5

    .line 618
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/business/beans/BeanComment;

    if-eqz v3, :cond_4

    .line 619
    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanComment;->isDeleted()Z

    move-result v4

    if-nez v4, :cond_4

    .line 621
    iget-object v4, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanComment;->getStartPosition()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Lde/telekom/epub/dom/interfaces/Document;->getLocationFromBookmark(Ljava/lang/String;)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v6

    if-eqz v6, :cond_4

    .line 623
    iget-object v4, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanComment;->getEndPosition()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Lde/telekom/epub/dom/interfaces/Document;->getLocationFromBookmark(Ljava/lang/String;)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v10

    if-eqz v10, :cond_3

    .line 625
    iget-object v4, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->rmRenderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    sget-object v5, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;->HT_ANNOTATION:Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    invoke-virtual {v4, v5, v6, v10}, Lde/telekom/epub/dom/rmsdk/RMRenderer;->addHighlight(Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)I

    move-result v11

    const/4 v4, -0x1

    if-eq v11, v4, :cond_2

    .line 627
    sget-object v4, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->YELLOW:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->getHexColor()Ljava/lang/String;

    move-result-object v4

    .line 628
    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanComment;->hasSetCommentToHighlight()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 629
    sget-object v4, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->MAGENTA:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->getHexColor()Ljava/lang/String;

    move-result-object v4

    .line 631
    :cond_1
    iget-object v5, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->rmRenderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    sget-object v7, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;->HT_ANNOTATION:Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    invoke-virtual {v5, v7, v11, v4}, Lde/telekom/epub/dom/rmsdk/RMRenderer;->setHighlightColor(Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;ILjava/lang/String;)V

    .line 632
    iget-object v4, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->highlightController:Lde/telekom/epub/ui/controller/ControllerHighlights;

    const/4 v9, 0x0

    move v5, v11

    move-object v7, v10

    move-object v8, v3

    invoke-virtual/range {v4 .. v9}, Lde/telekom/epub/ui/controller/ControllerHighlights;->addHighlight(ILde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/business/beans/BeanComment;Z)Z

    move-result v4

    if-nez v4, :cond_4

    .line 634
    iget-object v4, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->rmRenderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    sget-object v5, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;->HT_ANNOTATION:Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    invoke-virtual {v4, v5, v11}, Lde/telekom/epub/dom/rmsdk/RMRenderer;->removeHighlight(Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;I)V

    .line 635
    invoke-interface {v10}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    const/4 v4, 0x1

    .line 636
    invoke-virtual {p0, v3, v4}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->updateHighlight(Lde/telekom/epub/business/beans/BeanComment;Z)V

    goto :goto_1

    .line 641
    :cond_2
    invoke-interface {v10}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    goto :goto_1

    .line 644
    :cond_3
    invoke-interface {v6}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    :cond_4
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    return-void
.end method

.method private releaseCurrentLocationAfterRotation()V
    .locals 1

    .line 698
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->currentLocationAfterRotation:Lde/telekom/epub/dom/interfaces/Location;

    if-eqz v0, :cond_0

    .line 699
    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    const/4 v0, 0x0

    .line 700
    iput-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->currentLocationAfterRotation:Lde/telekom/epub/dom/interfaces/Location;

    :cond_0
    return-void
.end method

.method private removeAllHighlights()V
    .locals 1

    .line 706
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->highlightController:Lde/telekom/epub/ui/controller/ControllerHighlights;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerHighlights;->getAllHighlights()Ljava/util/ArrayList;

    move-result-object v0

    .line 707
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_0

    .line 709
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->removeHighlight(I)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public addPersistentHighlight(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Ljava/lang/String;I)I
    .locals 9

    .line 109
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const/4 v1, -0x1

    if-eqz v0, :cond_6

    if-eqz p1, :cond_6

    if-eqz p2, :cond_6

    .line 110
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 111
    sget-object p1, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->TAG:Ljava/lang/String;

    const-string p2, "you cannot add selection with twice the same location,stupid"

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_2

    .line 117
    :cond_0
    invoke-interface {p1, p2}, Lde/telekom/epub/dom/interfaces/Location;->compare(Lde/telekom/epub/dom/interfaces/Location;)I

    move-result v0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2

    const/4 v2, 0x3

    if-ne v0, v2, :cond_1

    goto :goto_0

    :cond_1
    move-object v5, p1

    move-object v6, p2

    goto :goto_1

    :cond_2
    :goto_0
    move-object v6, p1

    move-object v5, p2

    .line 123
    :goto_1
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->rmRenderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    sget-object p2, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;->HT_ANNOTATION:Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    invoke-virtual {p1, p2, v5, v6}, Lde/telekom/epub/dom/rmsdk/RMRenderer;->addHighlight(Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)I

    move-result p1

    if-le p1, v1, :cond_5

    .line 126
    sget-object p2, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->YELLOW:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    if-eqz p4, :cond_3

    .line 128
    invoke-static {p4}, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->getById(I)Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    move-result-object p2

    .line 131
    :cond_3
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->getHexColor()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p0, p1, p4}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->changeHighlightColor(ILjava/lang/String;)V

    .line 133
    new-instance v7, Lde/telekom/epub/business/beans/BeanComment;

    invoke-direct {v7}, Lde/telekom/epub/business/beans/BeanComment;-><init>()V

    .line 134
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, p4, v0}, Lde/telekom/epub/business/beans/BeanComment;->setRange(Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    invoke-virtual {p0, v5, v6}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->getTextBetween(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)Ljava/lang/String;

    move-result-object p4

    if-nez p4, :cond_4

    const-string p4, ""

    .line 139
    :cond_4
    invoke-virtual {v7, p4}, Lde/telekom/epub/business/beans/BeanComment;->setMarkedBookText(Ljava/lang/String;)V

    .line 140
    invoke-virtual {v7, p3}, Lde/telekom/epub/business/beans/BeanComment;->setMarkerComment(Ljava/lang/String;)V

    .line 141
    invoke-virtual {v7, p2}, Lde/telekom/epub/business/beans/BeanComment;->setMarkerColor(Lde/telekom/epub/business/beans/BeanComment$CommentColor;)V

    .line 142
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->getDeltaTime()J

    move-result-wide v2

    add-long/2addr p2, v2

    invoke-virtual {v7, p2, p3}, Lde/telekom/epub/business/beans/BeanComment;->setLastEdited(J)V

    .line 143
    iget-object p2, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v7, p2}, Lde/telekom/epub/business/beans/BeanComment;->setDeliverableId(Ljava/lang/String;)V

    .line 144
    iget-object p2, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getUuid()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v7, p2}, Lde/telekom/epub/business/beans/BeanComment;->setUuid(Ljava/lang/String;)V

    .line 145
    iget-object p2, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide p2

    invoke-virtual {v7, p2, p3}, Lde/telekom/epub/business/beans/BeanComment;->setDeliverablePrimaryKey(J)V

    .line 146
    invoke-direct {p0}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->getIncreaseOfHighestCommentNumber()I

    move-result p2

    invoke-virtual {v7, p2}, Lde/telekom/epub/business/beans/BeanComment;->setNumber(I)V

    const/4 p2, 0x1

    .line 147
    invoke-virtual {v7, p2}, Lde/telekom/epub/business/beans/BeanComment;->setDirty(Z)V

    .line 148
    iget-object v3, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->highlightController:Lde/telekom/epub/ui/controller/ControllerHighlights;

    const/4 v8, 0x1

    move v4, p1

    invoke-virtual/range {v3 .. v8}, Lde/telekom/epub/ui/controller/ControllerHighlights;->addHighlight(ILde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/business/beans/BeanComment;Z)Z

    move-result p2

    if-nez p2, :cond_5

    .line 150
    iget-object p2, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->rmRenderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    sget-object p3, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;->HT_ANNOTATION:Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    invoke-virtual {p2, p3, p1}, Lde/telekom/epub/dom/rmsdk/RMRenderer;->removeHighlight(Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;I)V

    .line 152
    sget-object p1, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->TAG:Ljava/lang/String;

    const-string p2, "adding highlight failed"

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_5
    move v1, p1

    :cond_6
    :goto_2
    return v1
.end method

.method public addSelection(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Ljava/lang/String;)I
    .locals 9

    const/4 v0, -0x1

    if-eqz p1, :cond_4

    if-eqz p2, :cond_4

    .line 173
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 174
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result p1

    if-nez p1, :cond_4

    .line 175
    sget-object p1, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->TAG:Ljava/lang/String;

    const-string p2, "you cannot add selection with twice the same location,stupid"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 182
    :cond_0
    invoke-interface {p1, p2}, Lde/telekom/epub/dom/interfaces/Location;->compare(Lde/telekom/epub/dom/interfaces/Location;)I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_2

    const/4 v2, 0x3

    if-ne v1, v2, :cond_1

    goto :goto_0

    :cond_1
    move-object v5, p1

    move-object v6, p2

    goto :goto_1

    :cond_2
    :goto_0
    move-object v6, p1

    move-object v5, p2

    .line 188
    :goto_1
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->rmRenderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    sget-object p2, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;->HT_ANNOTATION:Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    invoke-virtual {p1, p2, v5, v6}, Lde/telekom/epub/dom/rmsdk/RMRenderer;->addHighlight(Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)I

    move-result p1

    .line 189
    invoke-virtual {p0, p1, p3}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->changeHighlightColor(ILjava/lang/String;)V

    if-eq p1, v0, :cond_3

    .line 192
    iget-object v3, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->highlightController:Lde/telekom/epub/ui/controller/ControllerHighlights;

    const/4 v7, 0x0

    const/4 v8, 0x0

    move v4, p1

    invoke-virtual/range {v3 .. v8}, Lde/telekom/epub/ui/controller/ControllerHighlights;->addHighlight(ILde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/business/beans/BeanComment;Z)Z

    move-result p2

    if-nez p2, :cond_3

    .line 194
    iget-object p2, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->rmRenderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    sget-object p3, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;->HT_ANNOTATION:Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    invoke-virtual {p2, p3, p1}, Lde/telekom/epub/dom/rmsdk/RMRenderer;->removeHighlight(Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;I)V

    .line 196
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result p1

    if-nez p1, :cond_4

    .line 197
    sget-object p1, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->TAG:Ljava/lang/String;

    const-string p2, "adding selection highlight failed"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :cond_3
    move v0, p1

    :cond_4
    :goto_2
    return v0
.end method

.method public addSelectionToHighlightController(ILde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)Z
    .locals 6

    .line 219
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->highlightController:Lde/telekom/epub/ui/controller/ControllerHighlights;

    const/4 v4, 0x0

    const/4 v5, 0x0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-virtual/range {v0 .. v5}, Lde/telekom/epub/ui/controller/ControllerHighlights;->addHighlight(ILde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/business/beans/BeanComment;Z)Z

    move-result p1

    return p1
.end method

.method public changeHighlightColor(ILjava/lang/String;)V
    .locals 2

    .line 233
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->rmRenderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    sget-object v1, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;->HT_ANNOTATION:Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    invoke-virtual {v0, v1, p1, p2}, Lde/telekom/epub/dom/rmsdk/RMRenderer;->setHighlightColor(Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;ILjava/lang/String;)V

    return-void
.end method

.method public changePersistentHighlight(ILjava/lang/String;I)V
    .locals 3

    .line 248
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->getHighlight(I)Lde/telekom/epub/business/beans/BeanComment;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 251
    sget-object v1, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->YELLOW:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    if-eqz p3, :cond_0

    .line 253
    invoke-static {p3}, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->getById(I)Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    move-result-object v1

    .line 256
    :cond_0
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->getHexColor()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p1, p3}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->changeHighlightColor(ILjava/lang/String;)V

    .line 258
    invoke-virtual {v0, p2}, Lde/telekom/epub/business/beans/BeanComment;->setMarkerComment(Ljava/lang/String;)V

    const-string p1, ""

    .line 259
    invoke-virtual {v0, p1}, Lde/telekom/epub/business/beans/BeanComment;->setMarkerTitle(Ljava/lang/String;)V

    .line 260
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanComment;->setMarkerColor(Lde/telekom/epub/business/beans/BeanComment$CommentColor;)V

    .line 261
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->getDeltaTime()J

    move-result-wide v1

    add-long/2addr p1, v1

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/business/beans/BeanComment;->setLastEdited(J)V

    const/4 p1, 0x1

    .line 262
    invoke-virtual {v0, p1}, Lde/telekom/epub/business/beans/BeanComment;->setDirty(Z)V

    .line 263
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->highlightController:Lde/telekom/epub/ui/controller/ControllerHighlights;

    if-eqz p1, :cond_1

    .line 264
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/controller/ControllerHighlights;->updatePersistedHighlight(Lde/telekom/epub/business/beans/BeanComment;)V

    :cond_1
    return-void
.end method

.method public cleanUp()V
    .locals 0

    .line 274
    invoke-direct {p0}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->releaseCurrentLocationAfterRotation()V

    return-void
.end method

.method public cleanupHighlights()V
    .locals 1

    .line 282
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->highlightController:Lde/telekom/epub/ui/controller/ControllerHighlights;

    if-eqz v0, :cond_0

    .line 283
    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerHighlights;->cleanUp()V

    :cond_0
    return-void
.end method

.method public computeTiles()V
    .locals 2

    .line 319
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->epubView:Lde/telekom/epub/ui/views/EpubView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/EpubView;->requestRedraw(Z)V

    return-void
.end method

.method public convertPointFromDocumentToScreen(Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 4

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 334
    :cond_0
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    .line 335
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/EpubView;->getPageBounds()Landroid/graphics/Rect;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 337
    iget v2, p1, Landroid/graphics/PointF;->y:F

    iget v3, v1, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    add-float/2addr v2, v3

    iput v2, v0, Landroid/graphics/PointF;->y:F

    .line 338
    iget p1, p1, Landroid/graphics/PointF;->x:F

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    add-float/2addr p1, v1

    iput p1, v0, Landroid/graphics/PointF;->x:F

    :cond_1
    return-object v0
.end method

.method public convertPointFromScreenToDocument(Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 5

    .line 353
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/EpubView;->getPageBounds()Landroid/graphics/Rect;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 355
    iget v1, v0, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    .line 356
    iget v2, v0, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    .line 357
    iget v3, v0, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    .line 358
    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    if-eqz p1, :cond_0

    .line 359
    iget v4, p1, Landroid/graphics/PointF;->x:F

    cmpl-float v4, v4, v1

    if-ltz v4, :cond_0

    iget v4, p1, Landroid/graphics/PointF;->x:F

    cmpg-float v2, v4, v2

    if-gtz v2, :cond_0

    iget v2, p1, Landroid/graphics/PointF;->y:F

    cmpg-float v0, v2, v0

    if-gtz v0, :cond_0

    iget v0, p1, Landroid/graphics/PointF;->y:F

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_0

    .line 361
    iget v0, p1, Landroid/graphics/PointF;->y:F

    sub-float/2addr v0, v3

    .line 363
    iget p1, p1, Landroid/graphics/PointF;->x:F

    sub-float/2addr p1, v1

    .line 364
    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1, p1, v0}, Landroid/graphics/PointF;-><init>(FF)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public getAllHighlights()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanComment;",
            ">;"
        }
    .end annotation

    .line 377
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->highlightController:Lde/telekom/epub/ui/controller/ControllerHighlights;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerHighlights;->getAllHighlights()Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method

.method public getDocument()Lde/telekom/epub/dom/interfaces/Document;
    .locals 1

    .line 387
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->document:Lde/telekom/epub/dom/interfaces/Document;

    return-object v0
.end method

.method public getHighlight(Lde/telekom/epub/dom/interfaces/Location;)I
    .locals 1

    .line 411
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->highlightController:Lde/telekom/epub/ui/controller/ControllerHighlights;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerHighlights;->getHighlight(Lde/telekom/epub/dom/interfaces/Location;)I

    move-result p1

    return p1
.end method

.method public getHighlight(I)Lde/telekom/epub/business/beans/BeanComment;
    .locals 1

    .line 399
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->highlightController:Lde/telekom/epub/ui/controller/ControllerHighlights;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerHighlights;->getHighlight(I)Lde/telekom/epub/business/beans/BeanComment;

    move-result-object p1

    return-object p1
.end method

.method public getHighlightIndex(Lde/telekom/epub/business/beans/BeanComment;)I
    .locals 1

    .line 454
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->highlightController:Lde/telekom/epub/ui/controller/ControllerHighlights;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerHighlights;->getHighlightIndex(Lde/telekom/epub/business/beans/BeanComment;)I

    move-result p1

    return p1
.end method

.method public getHighlightLocations(I)[Lde/telekom/epub/dom/interfaces/Location;
    .locals 1

    .line 466
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->highlightController:Lde/telekom/epub/ui/controller/ControllerHighlights;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerHighlights;->getHighlightStartEndLocation(I)[Lde/telekom/epub/dom/interfaces/Location;

    move-result-object p1

    return-object p1
.end method

.method public getHighlightedText(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)Ljava/lang/String;
    .locals 3

    if-eqz p1, :cond_3

    if-eqz p2, :cond_3

    .line 424
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 425
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result p1

    if-nez p1, :cond_3

    .line 426
    sget-object p1, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->TAG:Ljava/lang/String;

    const-string p2, "you cannot add selection with twice the same location,stupid"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 433
    :cond_0
    invoke-interface {p1, p2}, Lde/telekom/epub/dom/interfaces/Location;->compare(Lde/telekom/epub/dom/interfaces/Location;)I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    :cond_1
    move-object v2, p2

    move-object p2, p1

    move-object p1, v2

    .line 438
    :cond_2
    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->getTextBetween(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getMiddleOfHighlight(Lde/telekom/epub/business/beans/BeanComment;)Landroid/graphics/PointF;
    .locals 2

    .line 493
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanComment;->getStartPosition()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/dom/LocationFactory;->createLocationFromBookmark(Ljava/lang/String;)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v0

    .line 494
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanComment;->getEndPosition()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/dom/LocationFactory;->createLocationFromBookmark(Ljava/lang/String;)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object p1

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    .line 499
    invoke-virtual {p0, v0, p1}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->getMiddleOfLocations(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)Landroid/graphics/PointF;

    move-result-object v1

    .line 500
    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    .line 502
    :cond_0
    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    :cond_1
    return-object v1
.end method

.method public getMiddleOfLocations(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)Landroid/graphics/PointF;
    .locals 3

    .line 519
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    .line 520
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->rmRenderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, p2, v2, v0}, Lde/telekom/epub/dom/rmsdk/RMRenderer;->getMiddleOfLocations(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;ZLandroid/graphics/PointF;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 521
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/EpubView;->getPageBounds()Landroid/graphics/Rect;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 523
    iget p2, p1, Landroid/graphics/Rect;->left:I

    int-to-float p2, p2

    .line 524
    iget p1, p1, Landroid/graphics/Rect;->top:I

    int-to-float p1, p1

    .line 526
    iget v1, v0, Landroid/graphics/PointF;->x:F

    add-float/2addr v1, p2

    iput v1, v0, Landroid/graphics/PointF;->x:F

    .line 527
    iget p2, v0, Landroid/graphics/PointF;->y:F

    add-float/2addr p2, p1

    iput p2, v0, Landroid/graphics/PointF;->y:F

    :cond_0
    return-object v0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public getRMRenderer()Lde/telekom/epub/dom/rmsdk/RMRenderer;
    .locals 1

    .line 541
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->rmRenderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    return-object v0
.end method

.method public getTextBetween(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    .line 557
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz v1, :cond_2

    .line 558
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 559
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result p1

    if-nez p1, :cond_0

    .line 560
    sget-object p1, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->TAG:Ljava/lang/String;

    const-string p2, "you cannot get text with twice the same location,stupid"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-object v0

    .line 566
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0, p1, p2}, Lde/telekom/epub/dom/interfaces/Document;->getText(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)Ljava/lang/String;

    move-result-object v0

    :cond_2
    return-object v0
.end method

.method public isCurrentScreenWithHighlight(Lde/telekom/epub/dom/interfaces/Document;)Z
    .locals 1

    .line 827
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->highlightController:Lde/telekom/epub/ui/controller/ControllerHighlights;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerHighlights;->isHighlightedTextOnPage(Lde/telekom/epub/dom/interfaces/Document;)Z

    move-result p1

    return p1
.end method

.method public isInSearchMode()Z
    .locals 1

    .line 573
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->context:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isInSearchMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isLocationOnCurrentScreen(Lde/telekom/epub/dom/interfaces/Location;)Z
    .locals 3

    .line 587
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->rmRenderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMRenderer;->getScreenBeginning()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 589
    iget-object v2, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->rmRenderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    invoke-virtual {v2}, Lde/telekom/epub/dom/rmsdk/RMRenderer;->getScreenEnd()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 591
    invoke-static {v0, v2, p1}, Lde/telekom/epub/dom/rmsdk/util/LocationHelper;->isLocationBetween(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)Z

    move-result p1

    .line 592
    invoke-interface {v2}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    move v1, p1

    .line 594
    :cond_0
    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    :cond_1
    return v1
.end method

.method public recomputeTileSubcontent(Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;)V
    .locals 12

    .line 659
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-nez v0, :cond_0

    return-void

    .line 662
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/EpubView;->getPageBounds()Landroid/graphics/Rect;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 667
    :cond_1
    iget v5, v0, Landroid/graphics/Rect;->left:I

    .line 668
    iget v6, v0, Landroid/graphics/Rect;->top:I

    .line 669
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->getCurrentLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v0

    if-nez v0, :cond_2

    return-void

    .line 673
    :cond_2
    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v2

    .line 674
    new-instance v0, Lde/telekom/epub/dom/Tile;

    const/16 v4, 0x3e8

    invoke-virtual {p1}, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->getNewSelLeft()F

    move-result v1

    float-to-int v7, v1

    .line 675
    invoke-virtual {p1}, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->getNewSelTop()F

    move-result v1

    float-to-int v8, v1

    invoke-virtual {p1}, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->getNewSelRight()F

    move-result v1

    invoke-virtual {p1}, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->getNewSelLeft()F

    move-result v9

    sub-float/2addr v1, v9

    float-to-int v9, v1

    .line 676
    invoke-virtual {p1}, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->getNewSelBottom()F

    move-result v1

    invoke-virtual {p1}, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->getNewSelTop()F

    move-result v10

    sub-float/2addr v1, v10

    float-to-int v10, v1

    const/4 v11, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v11}, Lde/telekom/epub/dom/Tile;-><init>(DIIIIIIIZ)V

    .line 678
    new-instance v1, Landroid/graphics/RectF;

    invoke-virtual {p1}, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->getNewSelStartX()F

    move-result v2

    invoke-virtual {p1}, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->getNewSelStartY()F

    move-result v3

    .line 679
    invoke-virtual {p1}, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->getNewSelEndX()F

    move-result v4

    invoke-virtual {p1}, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->getNewSelEndY()F

    move-result p1

    invoke-direct {v1, v2, v3, v4, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 681
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->lastRecomputeSelStartEndRect:Landroid/graphics/RectF;

    invoke-virtual {v1, p1}, Landroid/graphics/RectF;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    if-eqz p1, :cond_3

    .line 683
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/EpubView;->requestRedrawTile(Lde/telekom/epub/dom/Tile;)V

    .line 686
    :cond_3
    iput-object v1, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->lastRecomputeSelStartEndRect:Landroid/graphics/RectF;

    return-void
.end method

.method public reloadHighlights()V
    .locals 2

    .line 306
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->highlightController:Lde/telekom/epub/ui/controller/ControllerHighlights;

    if-eqz v0, :cond_0

    .line 307
    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerHighlights;->cleanUp()V

    .line 308
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->epubView:Lde/telekom/epub/ui/views/EpubView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/EpubView;->requestRedraw(Z)V

    :cond_0
    return-void
.end method

.method public reloadHighlightsAfterSyncOnWakeup()V
    .locals 2

    .line 295
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->highlightController:Lde/telekom/epub/ui/controller/ControllerHighlights;

    if-eqz v0, :cond_0

    .line 296
    invoke-direct {p0}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->removeAllHighlights()V

    .line 297
    invoke-direct {p0}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->loadHighlights()V

    .line 298
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->epubView:Lde/telekom/epub/ui/views/EpubView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/EpubView;->requestRedraw(Z)V

    :cond_0
    return-void
.end method

.method public removeHighlight(I)V
    .locals 2

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 722
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->highlightController:Lde/telekom/epub/ui/controller/ControllerHighlights;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerHighlights;->removeHighlight(I)V

    .line 723
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->rmRenderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    sget-object v1, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;->HT_ANNOTATION:Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/dom/rmsdk/RMRenderer;->removeHighlight(Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;I)V

    :cond_0
    return-void
.end method

.method public removeHighlightRenderingOnly(I)V
    .locals 2

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 729
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->rmRenderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    sget-object v1, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;->HT_ANNOTATION:Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/dom/rmsdk/RMRenderer;->removeHighlight(Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;I)V

    :cond_0
    return-void
.end method

.method public removeSelectionFromHighlightController(I)V
    .locals 1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 742
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->highlightController:Lde/telekom/epub/ui/controller/ControllerHighlights;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerHighlights;->removeHighlight(I)V

    :cond_0
    return-void
.end method

.method public removeSelectionFromRMSDK(I)V
    .locals 2

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 755
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->rmRenderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    sget-object v1, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;->HT_ANNOTATION:Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/dom/rmsdk/RMRenderer;->removeHighlight(Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;I)V

    :cond_0
    return-void
.end method

.method public updateHighlight(ILde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Ljava/lang/String;)I
    .locals 9

    const/4 v0, -0x1

    if-eqz p2, :cond_4

    if-eqz p3, :cond_4

    .line 776
    invoke-virtual {p2, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 777
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result p1

    if-nez p1, :cond_4

    .line 778
    sget-object p1, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->TAG:Ljava/lang/String;

    const-string p2, "you cannot add selection with twice the same location,stupid"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 785
    :cond_0
    invoke-interface {p2, p3}, Lde/telekom/epub/dom/interfaces/Location;->compare(Lde/telekom/epub/dom/interfaces/Location;)I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_2

    const/4 v2, 0x3

    if-ne v1, v2, :cond_1

    goto :goto_0

    :cond_1
    move-object v5, p2

    move-object v6, p3

    goto :goto_1

    :cond_2
    :goto_0
    move-object v6, p2

    move-object v5, p3

    .line 791
    :goto_1
    iget-object p2, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->rmRenderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    invoke-virtual {p2, p1, v5, v6, p4}, Lde/telekom/epub/dom/rmsdk/RMRenderer;->changeHighlight(ILde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Ljava/lang/String;)I

    move-result p2

    if-eq p2, v0, :cond_3

    .line 794
    iget-object p3, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->highlightController:Lde/telekom/epub/ui/controller/ControllerHighlights;

    invoke-virtual {p3, p1}, Lde/telekom/epub/ui/controller/ControllerHighlights;->removeHighlight(I)V

    .line 796
    iget-object v3, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->highlightController:Lde/telekom/epub/ui/controller/ControllerHighlights;

    const/4 v7, 0x0

    const/4 v8, 0x0

    move v4, p2

    invoke-virtual/range {v3 .. v8}, Lde/telekom/epub/ui/controller/ControllerHighlights;->addHighlight(ILde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/business/beans/BeanComment;Z)Z

    :cond_3
    move v0, p2

    :cond_4
    :goto_2
    return v0
.end method

.method public updateHighlight(Lde/telekom/epub/business/beans/BeanComment;Z)V
    .locals 1

    .line 691
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->highlightController:Lde/telekom/epub/ui/controller/ControllerHighlights;

    if-eqz v0, :cond_0

    .line 692
    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/ui/controller/ControllerHighlights;->updateHighlight(Lde/telekom/epub/business/beans/BeanComment;Z)V

    :cond_0
    return-void
.end method

.method public updateSelection(ILde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)I
    .locals 1

    const-string v0, "0xCCCCCC"

    .line 816
    invoke-virtual {p0, p1, p2, p3, v0}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->updateHighlight(ILde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Ljava/lang/String;)I

    move-result p1

    return p1
.end method
