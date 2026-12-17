.class public Lde/telekom/epub/ui/controller/EpubTouchSelectionController;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "EpubTouchSelectionController.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static final MOVE_HANDLE_SELECTION_THRESHOLD_TIME:I = 0x14

.field public static final STATE_CREATE:I = 0x4

.field public static final STATE_EDIT:I = 0x3

.field public static final STATE_END_SELECTION:I = 0x2

.field public static final STATE_PASSTHRU:I = 0x0

.field public static final STATE_SELECTION:I = 0x1

.field private static final STATE_SELECTION_CHANGE_END:I = 0x5

.field private static final STATE_SELECTION_CHANGE_START:I = 0x6


# instance fields
.field private final contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

.field private currentMarkIndex:I

.field private documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

.field private endLoc:Lde/telekom/epub/dom/interfaces/Location;

.field private final endSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

.field private final epubActivity:Lde/telekom/epub/ui/activities/EpubViewerActivity;

.field private lastMoveTime:J

.field private final mDefaultGestureDetector:Landroid/view/GestureDetector;

.field private final selInfo:Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;

.field private startLoc:Lde/telekom/epub/dom/interfaces/Location;

.field private final startSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

.field private state:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 56
    const-class v0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    .line 57
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;Lde/telekom/epub/ui/views/MovableImageView;Lde/telekom/epub/ui/views/MovableImageView;)V
    .locals 1

    .line 86
    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    const/4 v0, 0x0

    .line 58
    iput v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->state:I

    const/4 v0, -0x1

    .line 63
    iput v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->currentMarkIndex:I

    .line 66
    new-instance v0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;

    invoke-direct {v0}, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->selInfo:Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;

    .line 87
    iput-object p1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->epubActivity:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    .line 88
    new-instance v0, Landroid/view/GestureDetector;

    invoke-direct {v0, p1, p0}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->mDefaultGestureDetector:Landroid/view/GestureDetector;

    .line 89
    iput-object p2, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    .line 90
    iput-object p3, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    .line 91
    iput-object p4, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    return-void
.end method

.method private documentHitTest(Landroid/graphics/PointF;Z)Lde/telekom/epub/dom/interfaces/Location;
    .locals 4

    .line 113
    iget-object p2, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->convertPointFromScreenToDocument(Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 116
    iget-object p2, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {p2}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->getRMRenderer()Lde/telekom/epub/dom/rmsdk/RMRenderer;

    move-result-object p2

    .line 117
    iget v0, p1, Landroid/graphics/PointF;->x:F

    float-to-double v0, v0

    iget p1, p1, Landroid/graphics/PointF;->y:F

    float-to-double v2, p1

    invoke-virtual {p2, v0, v1, v2, v3}, Lde/telekom/epub/dom/rmsdk/RMRenderer;->hitTest(DD)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method private documentHitTest(Landroid/graphics/PointF;ZI)Lde/telekom/epub/dom/interfaces/Location;
    .locals 6

    .line 125
    iget-object p2, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->convertPointFromScreenToDocument(Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 128
    iget-object p2, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {p2}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->getRMRenderer()Lde/telekom/epub/dom/rmsdk/RMRenderer;

    move-result-object v0

    .line 129
    iget p2, p1, Landroid/graphics/PointF;->x:F

    float-to-double v1, p2

    iget p1, p1, Landroid/graphics/PointF;->y:F

    float-to-double v3, p1

    move v5, p3

    invoke-virtual/range {v0 .. v5}, Lde/telekom/epub/dom/rmsdk/RMRenderer;->hitTest(DDI)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method private getYWithOffsetFromIndicators(Landroid/view/MotionEvent;)F
    .locals 2

    .line 192
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 194
    iget v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->state:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_0

    .line 195
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/MovableImageView;->getImageHeight()I

    move-result v0

    iget-object v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/MovableImageView;->getImagePaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    .line 196
    invoke-virtual {v1}, Lde/telekom/epub/ui/views/MovableImageView;->getImagePaddingTop()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    add-float/2addr p1, v0

    goto :goto_0

    .line 198
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/MovableImageView;->getImageHeight()I

    move-result v0

    iget-object v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/MovableImageView;->getImagePaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    .line 199
    invoke-virtual {v1}, Lde/telekom/epub/ui/views/MovableImageView;->getImagePaddingTop()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    sub-float/2addr p1, v0

    :goto_0
    return p1
.end method

.method private handleSelectionEvent(Landroid/view/MotionEvent;Z)Z
    .locals 7

    .line 206
    iget v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->state:I

    const/4 v1, 0x0

    const/4 v2, 0x5

    const/4 v3, 0x6

    const/4 v4, 0x1

    if-eq v0, v3, :cond_1

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    if-ne v0, v4, :cond_8

    .line 242
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->selectWord(Landroid/view/MotionEvent;Z)I

    return v4

    .line 209
    :cond_1
    :goto_0
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->getYWithOffsetFromIndicators(Landroid/view/MotionEvent;)F

    move-result v0

    .line 212
    new-instance v5, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-direct {v5, p1, v0}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-direct {p0, v5, v4}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentHitTest(Landroid/graphics/PointF;Z)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 213
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endLoc:Lde/telekom/epub/dom/interfaces/Location;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startLoc:Lde/telekom/epub/dom/interfaces/Location;

    if-eqz v0, :cond_8

    .line 215
    invoke-interface {p1, v0}, Lde/telekom/epub/dom/interfaces/Location;->compare(Lde/telekom/epub/dom/interfaces/Location;)I

    move-result v0

    .line 216
    iget-object v5, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endLoc:Lde/telekom/epub/dom/interfaces/Location;

    invoke-interface {p1, v5}, Lde/telekom/epub/dom/interfaces/Location;->compare(Lde/telekom/epub/dom/interfaces/Location;)I

    move-result v5

    const/4 v6, -0x1

    if-eq v0, v6, :cond_2

    const/4 v6, -0x2

    if-eq v0, v6, :cond_2

    if-nez v0, :cond_3

    .line 217
    :cond_2
    iget v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->state:I

    if-ne v0, v2, :cond_3

    .line 221
    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    return v1

    :cond_3
    const/4 v0, 0x2

    if-eq v5, v0, :cond_4

    const/4 v0, 0x3

    if-eq v5, v0, :cond_4

    if-nez v5, :cond_5

    .line 223
    :cond_4
    iget v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->state:I

    if-ne v0, v3, :cond_5

    .line 227
    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    return v1

    .line 229
    :cond_5
    iget v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->state:I

    if-ne v0, v3, :cond_6

    .line 230
    iput-object p1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startLoc:Lde/telekom/epub/dom/interfaces/Location;

    goto :goto_1

    :cond_6
    if-ne v0, v2, :cond_7

    .line 232
    iput-object p1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endLoc:Lde/telekom/epub/dom/interfaces/Location;

    goto :goto_1

    .line 234
    :cond_7
    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    .line 236
    :goto_1
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->updateSelection(Z)V

    .line 237
    invoke-direct {p0}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->updateIndicators()V

    return v4

    :cond_8
    return v1
.end method

.method private initComplete()Z
    .locals 3

    .line 317
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->getRMRenderer()Lde/telekom/epub/dom/rmsdk/RMRenderer;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    .line 320
    :cond_0
    sget-object v0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "init error: documentControll>>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "<<"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method private resetState()V
    .locals 1

    const/4 v0, 0x0

    .line 546
    iput v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->state:I

    return-void
.end method

.method private declared-synchronized selectWord(Landroid/view/MotionEvent;Z)I
    .locals 4

    monitor-enter p0

    .line 558
    :try_start_0
    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-direct {v0, v1, p1}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 p1, 0x0

    invoke-direct {p0, v0, p1}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentHitTest(Landroid/graphics/PointF;Z)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v0

    const/4 v1, -0x1

    if-eqz v0, :cond_3

    .line 561
    iget v2, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->currentMarkIndex:I

    iget-object v3, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->selInfo:Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;

    invoke-interface {v0, v2, v3, p1}, Lde/telekom/epub/dom/interfaces/Location;->selectWordWithoutImage(ILde/telekom/epub/dom/rmsdk/RMSelectionInfo;Z)I

    move-result p1

    .line 562
    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    if-eq p1, v1, :cond_2

    .line 567
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    iget v2, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->currentMarkIndex:I

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->removeSelectionFromHighlightController(I)V

    .line 569
    iput p1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->currentMarkIndex:I

    .line 572
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->selInfo:Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->getStartLoc()Lde/telekom/epub/dom/rmsdk/RMLocation;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startLoc:Lde/telekom/epub/dom/interfaces/Location;

    .line 573
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->selInfo:Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->getEndLoc()Lde/telekom/epub/dom/rmsdk/RMLocation;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endLoc:Lde/telekom/epub/dom/interfaces/Location;

    .line 576
    iget-object v2, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    iget-object v3, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startLoc:Lde/telekom/epub/dom/interfaces/Location;

    invoke-virtual {v2, p1, v3, v0}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->addSelectionToHighlightController(ILde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)Z

    move-result p1

    if-eqz p1, :cond_1

    if-eqz p2, :cond_0

    .line 579
    iget-object p1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {p1}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->computeTiles()V

    goto :goto_0

    .line 581
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    iget-object p2, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->selInfo:Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->recomputeTileSubcontent(Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;)V

    goto :goto_0

    .line 585
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    iget p2, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->currentMarkIndex:I

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->removeSelectionFromRMSDK(I)V

    const/4 p1, 0x0

    .line 588
    iput-object p1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startLoc:Lde/telekom/epub/dom/interfaces/Location;

    .line 589
    iput-object p1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endLoc:Lde/telekom/epub/dom/interfaces/Location;

    .line 591
    iput v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->currentMarkIndex:I

    .line 594
    iget-object p1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {p1}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->computeTiles()V

    .line 595
    sget-object p1, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->LOG_TAG:Ljava/lang/String;

    const-string p2, "wasn\'t able to add selection!!!"

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    .line 598
    :cond_2
    :goto_0
    iget p1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->currentMarkIndex:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return p1

    .line 600
    :cond_3
    monitor-exit p0

    return v1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private showContextMenu()V
    .locals 6

    .line 618
    new-instance v0, Landroid/graphics/PointF;

    iget-object v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/MovableImageView;->getCurrentXPosition()I

    move-result v1

    iget-object v2, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    .line 619
    invoke-virtual {v2}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->getContextMenu()Lde/telekom/epub/ui/views/ContextMenu;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/ui/views/ContextMenu;->getHandle()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    add-int/2addr v1, v2

    int-to-float v1, v1

    iget-object v2, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    .line 620
    invoke-virtual {v2}, Lde/telekom/epub/ui/views/MovableImageView;->getCurrentYPosition()I

    move-result v2

    int-to-float v2, v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    .line 621
    iget v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->state:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 623
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    iget v3, v0, Landroid/graphics/PointF;->x:F

    float-to-int v3, v3

    iget v4, v0, Landroid/graphics/PointF;->y:F

    float-to-int v4, v4

    const/4 v5, 0x0

    invoke-virtual {v1, v3, v4, v5, v2}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->showContextMenu(IILandroid/graphics/Rect;Z)Z

    move-result v1

    .line 626
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    .line 627
    iget-object v4, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-virtual {v4}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->getContextMenu()Lde/telekom/epub/ui/views/ContextMenu;

    move-result-object v4

    invoke-virtual {v4}, Lde/telekom/epub/ui/views/ContextMenu;->getHandle()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    if-eqz v1, :cond_2

    .line 629
    iget-object v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {v1, v3}, Lde/telekom/epub/ui/views/MovableImageView;->intersects(Landroid/graphics/Rect;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 630
    iget-object v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/MovableImageView;->getCurrentXPosition()I

    move-result v1

    iget-object v3, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-virtual {v3}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->getContextMenu()Lde/telekom/epub/ui/views/ContextMenu;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/ui/views/ContextMenu;->getHandle()Landroid/view/View;

    move-result-object v3

    .line 631
    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    if-le v1, v3, :cond_1

    .line 632
    iget-object v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/MovableImageView;->getCurrentXPosition()I

    move-result v1

    iget-object v3, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    .line 633
    invoke-virtual {v3}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->getContextMenu()Lde/telekom/epub/ui/views/ContextMenu;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/ui/views/ContextMenu;->getHandle()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    sub-int/2addr v1, v3

    int-to-float v1, v1

    iput v1, v0, Landroid/graphics/PointF;->x:F

    goto :goto_1

    .line 635
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/MovableImageView;->getCurrentXPosition()I

    move-result v1

    iget-object v3, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    .line 636
    invoke-virtual {v3}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->getContextMenu()Lde/telekom/epub/ui/views/ContextMenu;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/ui/views/ContextMenu;->getHandle()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    add-int/2addr v1, v3

    int-to-float v1, v1

    iput v1, v0, Landroid/graphics/PointF;->x:F

    .line 638
    :goto_1
    iget-object v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    iget v3, v0, Landroid/graphics/PointF;->x:F

    float-to-int v3, v3

    iget v0, v0, Landroid/graphics/PointF;->y:F

    float-to-int v0, v0

    invoke-virtual {v1, v3, v0, v5, v2}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->showContextMenu(IILandroid/graphics/Rect;Z)Z

    goto :goto_3

    .line 641
    :cond_2
    iget-object v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {v1, v3}, Lde/telekom/epub/ui/views/MovableImageView;->intersects(Landroid/graphics/Rect;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 642
    iget-object v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/MovableImageView;->getCurrentXPosition()I

    move-result v1

    iget-object v3, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-virtual {v3}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->getContextMenu()Lde/telekom/epub/ui/views/ContextMenu;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/ui/views/ContextMenu;->getHandle()Landroid/view/View;

    move-result-object v3

    .line 643
    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    if-le v1, v3, :cond_3

    .line 644
    iget-object v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/MovableImageView;->getCurrentXPosition()I

    move-result v1

    iget-object v3, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    .line 645
    invoke-virtual {v3}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->getContextMenu()Lde/telekom/epub/ui/views/ContextMenu;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/ui/views/ContextMenu;->getHandle()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    sub-int/2addr v1, v3

    int-to-float v1, v1

    iput v1, v0, Landroid/graphics/PointF;->x:F

    goto :goto_2

    .line 647
    :cond_3
    iget-object v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/MovableImageView;->getCurrentXPosition()I

    move-result v1

    iget-object v3, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    .line 648
    invoke-virtual {v3}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->getContextMenu()Lde/telekom/epub/ui/views/ContextMenu;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/ui/views/ContextMenu;->getHandle()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    add-int/2addr v1, v3

    int-to-float v1, v1

    iput v1, v0, Landroid/graphics/PointF;->x:F

    .line 650
    :goto_2
    iget-object v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    iget v3, v0, Landroid/graphics/PointF;->x:F

    float-to-int v3, v3

    iget v0, v0, Landroid/graphics/PointF;->y:F

    float-to-int v0, v0

    invoke-virtual {v1, v3, v0, v5, v2}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->showContextMenu(IILandroid/graphics/Rect;Z)Z

    :cond_4
    :goto_3
    return-void
.end method

.method private updateIndicators()V
    .locals 6

    .line 658
    iget v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->currentMarkIndex:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 659
    new-instance v0, Landroid/graphics/PointF;

    iget-object v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->selInfo:Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;

    invoke-virtual {v1}, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->getNewSelStartX()F

    move-result v1

    iget-object v2, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->selInfo:Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;

    invoke-virtual {v2}, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->getNewSelStartY()F

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    .line 667
    new-instance v1, Landroid/graphics/PointF;

    iget-object v2, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->selInfo:Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;

    invoke-virtual {v2}, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->getNewSelEndX()F

    move-result v2

    iget-object v3, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->selInfo:Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;

    invoke-virtual {v3}, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->getNewSelEndY()F

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/graphics/PointF;-><init>(FF)V

    .line 669
    iget-object v2, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {v2, v0}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->convertPointFromDocumentToScreen(Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object v0

    .line 670
    iget-object v2, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {v2, v1}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->convertPointFromDocumentToScreen(Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object v1

    .line 672
    sget-boolean v2, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v2, :cond_0

    .line 673
    sget-object v2, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "startSelectionIndicator.getImageWidth():"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {v4}, Lde/telekom/epub/ui/views/MovableImageView;->getImageWidth()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " getImageHeight():"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {v4}, Lde/telekom/epub/ui/views/MovableImageView;->getImageHeight()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " getImagePaddingLeft():"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {v4}, Lde/telekom/epub/ui/views/MovableImageView;->getImagePaddingLeft()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " getImagePaddingTop():"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {v4}, Lde/telekom/epub/ui/views/MovableImageView;->getImagePaddingTop()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " getImagePaddingRight():"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {v4}, Lde/telekom/epub/ui/views/MovableImageView;->getImagePaddingRight()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " getImagePaddingBottom():"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {v4}, Lde/telekom/epub/ui/views/MovableImageView;->getImagePaddingBottom()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 674
    sget-object v2, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "selInfo="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->selInfo:Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 685
    :cond_0
    iget-object v2, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    iget v3, v0, Landroid/graphics/PointF;->x:F

    float-to-int v3, v3

    iget v0, v0, Landroid/graphics/PointF;->y:F

    float-to-int v0, v0

    iget-object v4, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    .line 686
    invoke-virtual {v4}, Lde/telekom/epub/ui/views/MovableImageView;->getImageHeight()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    iget-object v5, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {v5}, Lde/telekom/epub/ui/views/MovableImageView;->getImagePaddingBottom()I

    move-result v5

    sub-int/2addr v4, v5

    const/4 v5, 0x0

    .line 685
    invoke-virtual {v2, v3, v0, v5, v4}, Lde/telekom/epub/ui/views/MovableImageView;->moveTo(IIII)V

    .line 687
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    iget v2, v1, Landroid/graphics/PointF;->x:F

    float-to-int v2, v2

    iget v1, v1, Landroid/graphics/PointF;->y:F

    float-to-int v1, v1

    iget-object v3, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    .line 688
    invoke-virtual {v3}, Lde/telekom/epub/ui/views/MovableImageView;->getImageHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    iget-object v4, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {v4}, Lde/telekom/epub/ui/views/MovableImageView;->getImagePaddingTop()I

    move-result v4

    sub-int/2addr v3, v4

    neg-int v3, v3

    .line 687
    invoke-virtual {v0, v2, v1, v5, v3}, Lde/telekom/epub/ui/views/MovableImageView;->moveTo(IIII)V

    :cond_1
    return-void
.end method

.method private declared-synchronized updateSelection(Z)V
    .locals 8

    monitor-enter p0

    .line 706
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startLoc:Lde/telekom/epub/dom/interfaces/Location;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endLoc:Lde/telekom/epub/dom/interfaces/Location;

    if-eqz v0, :cond_2

    iget v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->currentMarkIndex:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    .line 708
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->getRMRenderer()Lde/telekom/epub/dom/rmsdk/RMRenderer;

    move-result-object v2

    iget v3, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->currentMarkIndex:I

    iget-object v4, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startLoc:Lde/telekom/epub/dom/interfaces/Location;

    iget-object v5, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endLoc:Lde/telekom/epub/dom/interfaces/Location;

    iget-object v6, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->selInfo:Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Lde/telekom/epub/dom/rmsdk/RMRenderer;->updateSelectionWithoutImage(ILde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;Z)I

    move-result v0

    if-eq v0, v1, :cond_2

    .line 713
    iget-object v2, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    iget v3, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->currentMarkIndex:I

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->removeSelectionFromHighlightController(I)V

    .line 715
    iput v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->currentMarkIndex:I

    .line 718
    iget-object v2, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->selInfo:Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;

    invoke-virtual {v2}, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->getStartLoc()Lde/telekom/epub/dom/rmsdk/RMLocation;

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startLoc:Lde/telekom/epub/dom/interfaces/Location;

    .line 719
    iget-object v2, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->selInfo:Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;

    invoke-virtual {v2}, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->getEndLoc()Lde/telekom/epub/dom/rmsdk/RMLocation;

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endLoc:Lde/telekom/epub/dom/interfaces/Location;

    .line 722
    iget-object v3, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    iget-object v4, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startLoc:Lde/telekom/epub/dom/interfaces/Location;

    invoke-virtual {v3, v0, v4, v2}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->addSelectionToHighlightController(ILde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    .line 725
    iget-object p1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {p1}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->computeTiles()V

    goto :goto_0

    .line 727
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->selInfo:Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->recomputeTileSubcontent(Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;)V

    goto :goto_0

    .line 731
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    iget v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->currentMarkIndex:I

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->removeSelectionFromRMSDK(I)V

    const/4 p1, 0x0

    .line 734
    iput-object p1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startLoc:Lde/telekom/epub/dom/interfaces/Location;

    .line 735
    iput-object p1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endLoc:Lde/telekom/epub/dom/interfaces/Location;

    .line 737
    iput v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->currentMarkIndex:I

    .line 740
    iget-object p1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {p1}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->computeTiles()V

    .line 741
    sget-object p1, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->LOG_TAG:Ljava/lang/String;

    const-string v0, "wasn\'t able to add selection!!!"

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 745
    :cond_2
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method


# virtual methods
.method public abortContextMenu()V
    .locals 2

    .line 104
    sget-object v0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->LOG_TAG:Ljava/lang/String;

    const-string v1, "abortContextMenu "

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    invoke-virtual {p0}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->removeSelectionMarkerByNative()V

    .line 106
    invoke-virtual {p0}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->releaseSelection()V

    .line 107
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-virtual {v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->hideContextMenu()Z

    return-void
.end method

.method public declared-synchronized editState(Lde/telekom/epub/business/beans/BeanComment;)V
    .locals 1

    monitor-enter p0

    .line 142
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->getHighlightIndex(Lde/telekom/epub/business/beans/BeanComment;)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 144
    iput p1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->currentMarkIndex:I

    const/4 p1, 0x3

    .line 145
    iput p1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->state:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 147
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final getCurrentMarkIndex()I
    .locals 1

    .line 156
    iget v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->currentMarkIndex:I

    return v0
.end method

.method public final getEndLoc()Lde/telekom/epub/dom/interfaces/Location;
    .locals 1

    .line 166
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endLoc:Lde/telekom/epub/dom/interfaces/Location;

    return-object v0
.end method

.method public final getStartLoc()Lde/telekom/epub/dom/interfaces/Location;
    .locals 1

    .line 176
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startLoc:Lde/telekom/epub/dom/interfaces/Location;

    return-object v0
.end method

.method public final getState()I
    .locals 1

    .line 186
    iget v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->state:I

    return v0
.end method

.method public hideSelectionIndicator()V
    .locals 2

    .line 253
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MovableImageView;->setVisibility(I)V

    .line 254
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MovableImageView;->setVisibility(I)V

    .line 255
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->epubActivity:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getTilesProvider()Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 256
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->epubActivity:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getTilesProvider()Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->clearCache()V

    :cond_0
    return-void
.end method

.method public isInDefaultState()Z
    .locals 1

    .line 96
    iget v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->state:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 3

    .line 331
    invoke-direct {p0}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->initComplete()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->isInSearchMode()Z

    move-result v0

    if-nez v0, :cond_3

    .line 332
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->epubActivity:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->stopSuspendLeavePreloading(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V

    const/4 v0, 0x1

    .line 333
    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->setEpubDialogOpened(Z)V

    .line 334
    iget v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->state:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_0

    .line 335
    invoke-virtual {p0}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->abortContextMenu()V

    .line 337
    :cond_0
    iget v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->state:I

    if-eq v1, v2, :cond_1

    if-nez v1, :cond_3

    .line 339
    :cond_1
    iput v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->state:I

    const/4 v0, 0x0

    .line 341
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->selectWord(Landroid/view/MotionEvent;Z)I

    .line 343
    invoke-direct {p0}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->updateIndicators()V

    .line 345
    iget p1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->currentMarkIndex:I

    const/4 v1, -0x1

    if-ne p1, v1, :cond_2

    .line 346
    iput v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->state:I

    const/4 p1, 0x0

    .line 347
    iput-object p1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startLoc:Lde/telekom/epub/dom/interfaces/Location;

    .line 348
    iput-object p1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endLoc:Lde/telekom/epub/dom/interfaces/Location;

    goto :goto_0

    .line 350
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/MovableImageView;->setVisibility(I)V

    .line 351
    iget-object p1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/MovableImageView;->setVisibility(I)V

    :cond_3
    :goto_0
    return-void
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 365
    iget v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->state:I

    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_1

    .line 367
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    const/16 v4, 0x8

    invoke-virtual {v0, v4}, Lde/telekom/epub/ui/views/MovableImageView;->setVisibility(I)V

    .line 368
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {v0, v4}, Lde/telekom/epub/ui/views/MovableImageView;->setVisibility(I)V

    .line 373
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->epubActivity:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isInFastmode()Z

    move-result v0

    if-nez v0, :cond_0

    .line 374
    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-direct {v0, v4, p1}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 p1, 0x2

    invoke-direct {p0, v0, v2, p1}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentHitTest(Landroid/graphics/PointF;ZI)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 378
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->getHighlight(Lde/telekom/epub/dom/interfaces/Location;)I

    move-result v0

    .line 380
    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    const/4 p1, -0x1

    if-eq v0, p1, :cond_0

    .line 383
    iget-object p1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->getHighlight(I)Lde/telekom/epub/business/beans/BeanComment;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 386
    iget-object v4, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {v4, v0}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->getHighlightLocations(I)[Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 387
    aget-object v5, v4, v2

    if-eqz v5, :cond_0

    aget-object v5, v4, v3

    if-eqz v5, :cond_0

    .line 388
    iput v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->currentMarkIndex:I

    .line 389
    iput v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->state:I

    .line 392
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    aget-object v1, v4, v2

    aget-object v4, v4, v3

    invoke-virtual {v0, v1, v4}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->getMiddleOfLocations(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)Landroid/graphics/PointF;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 396
    iget-object v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->epubActivity:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/utils/ScreenHelper;->stopSuspendLeavePreloading(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V

    .line 397
    invoke-static {v3}, Lde/telekom/epub/utils/ScreenHelper;->setEpubDialogOpened(Z)V

    .line 398
    iget-object v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    iget v2, v0, Landroid/graphics/PointF;->x:F

    float-to-int v2, v2

    iget v0, v0, Landroid/graphics/PointF;->y:F

    float-to-int v0, v0

    const/4 v4, 0x0

    .line 399
    invoke-virtual {v1, v2, v0, v4, p1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->showContextMenuForEdit(IILandroid/graphics/Rect;Lde/telekom/epub/business/beans/BeanComment;)V

    const/4 v2, 0x1

    :cond_0
    return v2

    :cond_1
    if-eq v0, v1, :cond_2

    if-eq v0, v3, :cond_2

    const/4 v1, 0x4

    if-ne v0, v1, :cond_3

    .line 412
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->hitTest(Landroid/view/MotionEvent;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 413
    invoke-virtual {p0}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->abortContextMenu()V

    return v3

    :cond_3
    return v2
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 12

    .line 430
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->mDefaultGestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 431
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 433
    iget v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->state:I

    const/4 v2, 0x5

    const/4 v3, 0x6

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    if-eq v1, v5, :cond_1

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_6

    :cond_1
    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 440
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 441
    iget-wide v8, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->lastMoveTime:J

    const-wide/16 v10, 0x14

    add-long/2addr v8, v10

    cmp-long v1, v6, v8

    if-lez v1, :cond_6

    .line 442
    invoke-direct {p0, p1, v4}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->handleSelectionEvent(Landroid/view/MotionEvent;Z)Z

    .line 443
    iput-wide v6, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->lastMoveTime:J

    .line 451
    iget v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->state:I

    if-ne v1, v5, :cond_6

    .line 452
    invoke-direct {p0}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->updateIndicators()V

    goto :goto_0

    :cond_2
    if-ne v0, v5, :cond_6

    .line 458
    iget v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->state:I

    if-eq v1, v5, :cond_3

    .line 459
    invoke-direct {p0, p1, v4}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->handleSelectionEvent(Landroid/view/MotionEvent;Z)Z

    .line 462
    :cond_3
    iget v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->state:I

    if-ne v1, v5, :cond_4

    .line 463
    invoke-direct {p0}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->updateIndicators()V

    .line 466
    :cond_4
    iget v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->currentMarkIndex:I

    const/4 v6, -0x1

    if-eq v1, v6, :cond_5

    iget-object v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endLoc:Lde/telekom/epub/dom/interfaces/Location;

    if-eqz v1, :cond_5

    iget-object v6, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startLoc:Lde/telekom/epub/dom/interfaces/Location;

    if-eqz v6, :cond_5

    invoke-virtual {v6, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 467
    iget-object v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {v1, v4}, Lde/telekom/epub/ui/views/MovableImageView;->setVisibility(I)V

    .line 468
    iget-object v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {v1, v4}, Lde/telekom/epub/ui/views/MovableImageView;->setVisibility(I)V

    .line 473
    invoke-direct {p0}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->showContextMenu()V

    .line 475
    iget-object v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {v1}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->computeTiles()V

    const/4 v1, 0x4

    .line 476
    iput v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->state:I

    goto :goto_0

    .line 478
    :cond_5
    iput v4, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->state:I

    .line 479
    iget-object v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    const/16 v6, 0x8

    invoke-virtual {v1, v6}, Lde/telekom/epub/ui/views/MovableImageView;->setVisibility(I)V

    .line 480
    iget-object v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {v1, v6}, Lde/telekom/epub/ui/views/MovableImageView;->setVisibility(I)V

    :cond_6
    :goto_0
    if-nez v0, :cond_8

    .line 492
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/MovableImageView;->wasHit(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 493
    iput v3, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->state:I

    .line 494
    iget-object p1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-virtual {p1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->hideContextMenu()Z

    goto :goto_1

    .line 495
    :cond_7
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endSelectionIndicator:Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/MovableImageView;->wasHit(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 496
    iput v2, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->state:I

    .line 497
    iget-object p1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-virtual {p1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->hideContextMenu()Z

    .line 501
    :cond_8
    :goto_1
    iget p1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->state:I

    if-eqz p1, :cond_9

    const/4 v4, 0x1

    :cond_9
    return v4
.end method

.method public declared-synchronized releaseSelection()V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x0

    .line 511
    :try_start_0
    iput-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->startLoc:Lde/telekom/epub/dom/interfaces/Location;

    .line 512
    iput-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->endLoc:Lde/telekom/epub/dom/interfaces/Location;

    const/4 v0, -0x1

    .line 514
    iput v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->currentMarkIndex:I

    .line 517
    invoke-direct {p0}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->resetState()V

    .line 519
    invoke-virtual {p0}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->hideSelectionIndicator()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 520
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized removeSelectionMarkerByNative()V
    .locals 4

    monitor-enter p0

    .line 527
    :try_start_0
    iget v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->currentMarkIndex:I

    const/4 v1, -0x1

    if-le v0, v1, :cond_1

    .line 528
    iget v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->state:I

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    .line 529
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    iget v3, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->currentMarkIndex:I

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->removeHighlight(I)V

    .line 532
    :cond_0
    iput v1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->currentMarkIndex:I

    .line 534
    iget v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->state:I

    if-eq v0, v2, :cond_1

    .line 535
    iget-object v0, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->computeTiles()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 538
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public setDocumentControll(Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;)V
    .locals 0

    .line 611
    iput-object p1, p0, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->documentControll:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    return-void
.end method
