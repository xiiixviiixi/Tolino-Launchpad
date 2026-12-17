.class public Lde/telekom/epub/ui/activities/EpubViewerActivity;
.super Lde/telekom/epub/ui/activities/BasicViewerActivity;
.source "EpubViewerActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/EpubViewerActivity$FastPageTurnFinishedListener;,
        Lde/telekom/epub/ui/activities/EpubViewerActivity$TilesListener;,
        Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;,
        Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;,
        Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToPage;,
        Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;,
        Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;,
        Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;,
        Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;,
        Lde/telekom/epub/ui/activities/EpubViewerActivity$DogearClickListener;,
        Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;,
        Lde/telekom/epub/ui/activities/EpubViewerActivity$OnFinishedMakeViewScreenshotListener;
    }
.end annotation


# static fields
.field private static final DELAY:I = 0x32

.field private static final SURFACE_FLINGER_DELAY:I = 0x7d0


# instance fields
.field public changingFontsInProgress:Z

.field private currentPageImage:Landroid/widget/ImageView;

.field private disableNotStarted:Z

.field protected epubReaderListener:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;

.field private epubView:Lde/telekom/epub/ui/views/EpubView;

.field private firstTimeInit:Z

.field private fontScalingView:Lde/telekom/epub/ui/views/FontScalingView;

.field private inMultiTouchMode:Z

.field private isPinchZoomWindowShown:Z

.field private isStarted:Z

.field private lastTimeSurfaceFlingerActive:J

.field private mUserInteracting:Z

.field private openTask:Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;

.field private pagingInProgress:Z

.field private renderPagesAsync:Z

.field private resetStartPage:Z

.field private searchStartLocation:Ljava/lang/String;

.field private tilesProvider:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

.field private touchSelectionController:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 94
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;-><init>()V

    const/4 v0, 0x0

    .line 1219
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->inMultiTouchMode:Z

    const/4 v1, 0x1

    .line 1220
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->disableNotStarted:Z

    .line 1226
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->pagingInProgress:Z

    .line 1227
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->renderPagesAsync:Z

    const/4 v1, 0x0

    .line 1228
    iput-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->searchStartLocation:Ljava/lang/String;

    const-wide/16 v1, 0x0

    .line 1233
    iput-wide v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->lastTimeSurfaceFlingerActive:J

    .line 1234
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->mUserInteracting:Z

    .line 1235
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->resetStartPage:Z

    .line 1236
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isPinchZoomWindowShown:Z

    .line 1866
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->firstTimeInit:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;
    .locals 0

    .line 94
    iget-object p0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->tilesProvider:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/EpubViewerActivity;Ljava/lang/String;Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;)Z
    .locals 0

    .line 94
    invoke-direct {p0, p1, p2, p3, p4}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->openDocument(Ljava/lang/String;Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/FontScalingView;
    .locals 0

    .line 94
    iget-object p0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->fontScalingView:Lde/telekom/epub/ui/views/FontScalingView;

    return-object p0
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Z
    .locals 0

    .line 94
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isPinchZoomWindowShown:Z

    return p0
.end method

.method static synthetic access$1202(Lde/telekom/epub/ui/activities/EpubViewerActivity;Z)Z
    .locals 0

    .line 94
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isPinchZoomWindowShown:Z

    return p1
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Z
    .locals 0

    .line 94
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->disableNotStarted:Z

    return p0
.end method

.method static synthetic access$1302(Lde/telekom/epub/ui/activities/EpubViewerActivity;Z)Z
    .locals 0

    .line 94
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->disableNotStarted:Z

    return p1
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;
    .locals 0

    .line 94
    iget-object p0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    return-object p0
.end method

.method static synthetic access$2100(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/controller/EpubTouchSelectionController;
    .locals 0

    .line 94
    iget-object p0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->touchSelectionController:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    return-object p0
.end method

.method static synthetic access$2200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Z
    .locals 0

    .line 94
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->resetStartPage:Z

    return p0
.end method

.method static synthetic access$2202(Lde/telekom/epub/ui/activities/EpubViewerActivity;Z)Z
    .locals 0

    .line 94
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->resetStartPage:Z

    return p1
.end method

.method static synthetic access$2302(Lde/telekom/epub/ui/activities/EpubViewerActivity;Z)Z
    .locals 0

    .line 94
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->renderPagesAsync:Z

    return p1
.end method

.method static synthetic access$2400(Lde/telekom/epub/ui/activities/EpubViewerActivity;Ljava/lang/String;Lde/telekom/epub/business/beans/BeanDeliverable;)Z
    .locals 0

    .line 94
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->openDocument(Ljava/lang/String;Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$2502(Lde/telekom/epub/ui/activities/EpubViewerActivity;Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;)Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;
    .locals 0

    .line 94
    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->openTask:Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;

    return-object p1
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Landroid/widget/ImageView;
    .locals 0

    .line 94
    iget-object p0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->currentPageImage:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V
    .locals 0

    .line 94
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->initContextMenuFunctionality()V

    return-void
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/EpubViewerActivity;)J
    .locals 2

    .line 94
    iget-wide v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->lastTimeSurfaceFlingerActive:J

    return-wide v0
.end method

.method static synthetic access$502(Lde/telekom/epub/ui/activities/EpubViewerActivity;J)J
    .locals 0

    .line 94
    iput-wide p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->lastTimeSurfaceFlingerActive:J

    return-wide p1
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Z
    .locals 0

    .line 94
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isStarted:Z

    return p0
.end method

.method static synthetic access$602(Lde/telekom/epub/ui/activities/EpubViewerActivity;Z)Z
    .locals 0

    .line 94
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isStarted:Z

    return p1
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Z
    .locals 0

    .line 94
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->pagingInProgress:Z

    return p0
.end method

.method static synthetic access$802(Lde/telekom/epub/ui/activities/EpubViewerActivity;Z)Z
    .locals 0

    .line 94
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->pagingInProgress:Z

    return p1
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Z
    .locals 0

    .line 94
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->inMultiTouchMode:Z

    return p0
.end method

.method static synthetic access$902(Lde/telekom/epub/ui/activities/EpubViewerActivity;Z)Z
    .locals 0

    .line 94
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->inMultiTouchMode:Z

    return p1
.end method

.method private getCssForDeliverable(Lde/telekom/epub/ui/utils/DocumentFontSettings;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 1934
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 1935
    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->toCss()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, ".*manual_.*\\.epub"

    .line 1936
    invoke-virtual {p2, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "licenses.epub"

    invoke-virtual {p2, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 1937
    :cond_0
    sget-object p1, Lde/telekom/epub/ui/types/FontType;->userfontsMap:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    .line 1938
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/types/FontType;

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/FontType;->getFileRegular()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\') }"

    const-string v3, " @font-face { font-family: \'"

    if-eqz v1, :cond_2

    .line 1939
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "\'; src: url(\'res:///fonts"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/types/FontType;

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/FontType;->getFileRegular()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1940
    :cond_2
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/types/FontType;

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/FontType;->getFileBold()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 1941
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "\'; font-weight: bold; src: url(\'res:///fonts"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/types/FontType;

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/FontType;->getFileBold()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1942
    :cond_3
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/types/FontType;

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/FontType;->getFileItalic()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 1943
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "\'; font-style: italic; src: url(\'res:///fonts"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/types/FontType;

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/FontType;->getFileItalic()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1944
    :cond_4
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/types/FontType;

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/FontType;->getFileBoldItalic()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1945
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "\'; font-style: italic; font-weight: bold; src: url(\'res:///fonts"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/ui/types/FontType;

    invoke-virtual {p2}, Lde/telekom/epub/ui/types/FontType;->getFileBoldItalic()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto/16 :goto_0

    :cond_5
    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 p2, 0x0

    .line 1948
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, p2

    const-string p2, "openDocument(): deliverable css: %s"

    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1949
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getPageCountLocation(Lde/telekom/epub/dom/interfaces/Location;)Lde/telekom/epub/dom/interfaces/Location;
    .locals 6

    if-eqz p1, :cond_0

    .line 1337
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->getScreenEndLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1339
    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v1

    .line 1340
    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v3

    sub-double/2addr v3, v1

    const-wide/16 v1, 0x0

    cmpl-double v5, v3, v1

    if-lez v5, :cond_1

    move-object p1, v0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :cond_1
    :goto_0
    return-object p1
.end method

.method private getPageLocation()Lde/telekom/epub/dom/interfaces/Location;
    .locals 7

    .line 1355
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->getScreenBeginningLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1357
    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v1}, Lde/telekom/epub/dom/interfaces/Document;->getScreenEndLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1359
    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v2

    .line 1360
    invoke-interface {v1}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v4

    sub-double/2addr v4, v2

    const-wide/16 v2, 0x0

    cmpl-double v6, v4, v2

    if-lez v6, :cond_1

    move-object v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return-object v0
.end method

.method private hideContextMenu(Z)Z
    .locals 2

    .line 1774
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->touchSelectionController:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-virtual {v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->hideContextMenu()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1775
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->touchSelectionController:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->abortContextMenu()V

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 1777
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    sget-object v1, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->DEFAULT_UI_MODE:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget v1, v1, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    invoke-static {p1, v0, v1}, Lde/telekom/epub/utils/ScreenHelper;->refreshPartial(Landroid/view/View;ZI)V

    :cond_0
    return v0

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method private initCommonViews()V
    .locals 2

    const v0, 0x7f0802a2

    .line 1398
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/EpubView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    const v0, 0x7f08029f

    .line 1399
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/ContextMenu;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    .line 1400
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    new-instance v1, Lde/telekom/epub/ui/activities/EpubViewerActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity$1;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/EpubView;->setOnRedrawEpubView(Lde/telekom/epub/ui/views/EpubView$OnRedrawEpubView;)V

    .line 1409
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    new-instance v1, Lde/telekom/epub/ui/activities/EpubViewerActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity$2;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/EpubView;->setErrorListener(Lde/telekom/epub/ui/views/EpubView$OnUnrecoverableErrorListener;)V

    const v0, 0x7f0802a3

    .line 1423
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/FontScalingView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->fontScalingView:Lde/telekom/epub/ui/views/FontScalingView;

    const/16 v1, 0x8

    .line 1424
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/FontScalingView;->setVisibility(I)V

    .line 1425
    new-instance v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubReaderListener:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;

    const v0, 0x7f0802a6

    .line 1426
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->currentPageImage:Landroid/widget/ImageView;

    return-void
.end method

.method private initContextMenuFunctionality()V
    .locals 9

    const v0, 0x7f0802a5

    .line 1433
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/MovableImageView;

    const v1, 0x7f0e0333

    const v2, 0x7f0e0332

    const/4 v3, 0x1

    .line 1434
    invoke-static {p0, v1, v2, v3}, Lde/telekom/epub/ui/utils/IconFontUtils;->createLayerDrawable(Landroid/content/Context;IIZ)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MovableImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const v1, 0x7f0802a4

    .line 1435
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/MovableImageView;

    const v2, 0x7f0e0331

    const v4, 0x7f0e0330

    .line 1436
    invoke-static {p0, v2, v4, v3}, Lde/telekom/epub/ui/utils/IconFontUtils;->createLayerDrawable(Landroid/content/Context;IIZ)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/MovableImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1438
    new-instance v2, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    iget-object v5, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v3}, Lde/telekom/epub/dom/interfaces/Document;->getLanguage()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v8, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->rootView:Landroid/view/View;

    move-object v3, v2

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/views/ContextMenu;Ljava/lang/String;Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/view/View;)V

    iput-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    .line 1440
    new-instance v2, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-direct {v2, p0, v3, v0, v1}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;Lde/telekom/epub/ui/views/MovableImageView;Lde/telekom/epub/ui/views/MovableImageView;)V

    iput-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->touchSelectionController:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    .line 1443
    new-instance v0, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-direct {v0, p0, v1, v2, v3}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/dom/interfaces/Document;Lde/telekom/epub/ui/views/EpubView;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    .line 1444
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->touchSelectionController:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->setDocumentControll(Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;)V

    .line 1445
    new-instance v0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->touchSelectionController:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;-><init>(Lde/telekom/epub/ui/controller/EpubTouchSelectionController;Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;)V

    .line 1447
    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->initContextMenu(Landroid/content/Context;Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;)V

    .line 1448
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    new-instance v1, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubReaderListener:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->touchSelectionController:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    invoke-direct {v1, p0, v2, v3}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;Lde/telekom/epub/ui/controller/EpubTouchSelectionController;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/EpubView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private initPagingButtons()V
    .locals 2

    .line 2329
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/EpubViewerActivity$8;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity$8;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    return-void
.end method

.method private initRMSDKFontSettings(Lde/telekom/epub/ui/utils/DocumentFontSettings;)V
    .locals 2

    .line 2092
    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->isPublisherDefault()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2093
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->setDefaultFont()V

    goto :goto_1

    .line 2095
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getTextAlignType()Lde/telekom/epub/ui/types/TextAlignType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/ui/types/TextAlignType;->NONE:Lde/telekom/epub/ui/types/TextAlignType;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/types/TextAlignType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2096
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->setDefaultFont()V

    goto :goto_0

    .line 2098
    :cond_1
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getTextAlignType()Lde/telekom/epub/ui/types/TextAlignType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->setTextAlignType(Lde/telekom/epub/ui/types/TextAlignType;)V

    .line 2100
    :goto_0
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontType()Lde/telekom/epub/ui/types/FontType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->setFontType(Lde/telekom/epub/ui/types/FontType;)V

    .line 2101
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->setLineHeight(Lde/telekom/epub/ui/utils/DocumentFontSettings;)V

    :goto_1
    return-void
.end method

.method private makeViewScreenShot(Landroid/view/View;Ljava/lang/String;Lde/telekom/epub/ui/activities/EpubViewerActivity$OnFinishedMakeViewScreenshotListener;)V
    .locals 10

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string v3, "storing screenshot started on view %s"

    .line 1475
    invoke-static {v3, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1476
    invoke-virtual {p1}, Landroid/view/View;->isDrawingCacheEnabled()Z

    move-result v1

    .line 1477
    invoke-virtual {p1, v0}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    const/4 v3, -0x1

    .line 1478
    invoke-virtual {p1, v3}, Landroid/view/View;->setDrawingCacheBackgroundColor(I)V

    .line 1479
    invoke-virtual {p1}, Landroid/view/View;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object v4

    if-eqz v4, :cond_7

    .line 1482
    :try_start_0
    sget-object v5, Lde/telekom/epub/ui/activities/EpubViewerActivity;->screenshot:Landroid/graphics/Bitmap;

    if-eqz v5, :cond_0

    sget-object v5, Lde/telekom/epub/ui/activities/EpubViewerActivity;->canvas:Landroid/graphics/Canvas;

    if-nez v5, :cond_1

    .line 1483
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v5

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v6

    sget-object v7, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v6, v7}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    sput-object v5, Lde/telekom/epub/ui/activities/EpubViewerActivity;->screenshot:Landroid/graphics/Bitmap;

    .line 1485
    new-instance v5, Landroid/graphics/Canvas;

    sget-object v6, Lde/telekom/epub/ui/activities/EpubViewerActivity;->screenshot:Landroid/graphics/Bitmap;

    invoke-direct {v5, v6}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    sput-object v5, Lde/telekom/epub/ui/activities/EpubViewerActivity;->canvas:Landroid/graphics/Canvas;

    .line 1488
    :cond_1
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v6

    if-ne v5, v6, :cond_2

    const/4 v5, 0x0

    goto :goto_0

    :cond_2
    const/16 v5, -0x12

    .line 1489
    :goto_0
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    sget-object v7, Lde/telekom/epub/ui/activities/EpubViewerActivity;->screenshot:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    if-ne v6, v7, :cond_3

    .line 1490
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    sget-object v7, Lde/telekom/epub/ui/activities/EpubViewerActivity;->screenshot:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    if-eq v6, v7, :cond_4

    :cond_3
    const-string v6, "drawingCache.getWidth(): %s, drawingCache.getHeight(): %s"

    const/4 v7, 0x2

    new-array v8, v7, [Ljava/lang/Object;

    .line 1492
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v2

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v0

    invoke-static {v6, v8}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v6, "screenshot.getWidth(): %s, screenshot.getHeight(): %s"

    new-array v7, v7, [Ljava/lang/Object;

    .line 1493
    sget-object v8, Lde/telekom/epub/ui/activities/EpubViewerActivity;->screenshot:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v2

    sget-object v8, Lde/telekom/epub/ui/activities/EpubViewerActivity;->screenshot:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v0

    invoke-static {v6, v7}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1494
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    sget-object v8, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v7, v8}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v6

    sput-object v6, Lde/telekom/epub/ui/activities/EpubViewerActivity;->screenshot:Landroid/graphics/Bitmap;

    .line 1495
    new-instance v6, Landroid/graphics/Canvas;

    sget-object v7, Lde/telekom/epub/ui/activities/EpubViewerActivity;->screenshot:Landroid/graphics/Bitmap;

    invoke-direct {v6, v7}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    sput-object v6, Lde/telekom/epub/ui/activities/EpubViewerActivity;->canvas:Landroid/graphics/Canvas;

    :cond_4
    if-eqz v5, :cond_5

    .line 1498
    sget-object v6, Lde/telekom/epub/ui/activities/EpubViewerActivity;->canvas:Landroid/graphics/Canvas;

    invoke-virtual {v6, v3}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 1500
    :cond_5
    sget-object v3, Lde/telekom/epub/ui/activities/EpubViewerActivity;->canvas:Landroid/graphics/Canvas;

    const/4 v6, 0x0

    int-to-float v5, v5

    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {v3, v4, v6, v5, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 1501
    invoke-virtual {p1, v1}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    .line 1503
    sget-object p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->screenshot:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_6

    .line 1504
    new-instance p1, Ljava/lang/Thread;

    new-instance v1, Lde/telekom/epub/ui/activities/EpubViewerActivity$3;

    invoke-direct {v1, p0, p2, p3}, Lde/telekom/epub/ui/activities/EpubViewerActivity$3;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;Ljava/lang/String;Lde/telekom/epub/ui/activities/EpubViewerActivity$OnFinishedMakeViewScreenshotListener;)V

    invoke-direct {p1, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1512
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    goto :goto_1

    :cond_6
    if-eqz p3, :cond_7

    .line 1515
    invoke-interface {p3}, Lde/telekom/epub/ui/activities/EpubViewerActivity$OnFinishedMakeViewScreenshotListener;->onFinishedMakeScreenshot()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    new-array p2, v0, [Ljava/lang/Object;

    .line 1520
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    aput-object p1, p2, v2

    const-string p1, "failed storing screenshot: %s"

    invoke-static {p1, p2}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p3, :cond_7

    .line 1522
    invoke-interface {p3}, Lde/telekom/epub/ui/activities/EpubViewerActivity$OnFinishedMakeViewScreenshotListener;->onFinishedMakeScreenshot()V

    :cond_7
    :goto_1
    return-void
.end method

.method private openDocument(Ljava/lang/String;Lde/telekom/epub/business/beans/BeanDeliverable;)Z
    .locals 2

    .line 1953
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2, v1, v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->openDocument(Ljava/lang/String;Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;)Z

    move-result p1

    return p1
.end method

.method private openDocument(Ljava/lang/String;Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;)Z
    .locals 11

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string v3, "openDocument: %s"

    .line 1961
    invoke-static {v3, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1964
    :try_start_0
    new-instance v1, Ljava/io/File;

    new-instance v3, Ljava/net/URI;

    invoke-direct {v3, p1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/net/URI;)V

    .line 1965
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_12

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v3
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_1

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-nez v1, :cond_0

    goto/16 :goto_9

    .line 1974
    :cond_0
    sget-object v1, Lde/telekom/epub/reader/model/EncryptionType;->UNPROTECTED:Lde/telekom/epub/reader/model/EncryptionType;

    if-eqz p2, :cond_3

    .line 1976
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentTolinoEncrypted()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1977
    sget-object v1, Lde/telekom/epub/reader/model/EncryptionType;->TOLINO_ENCRYPTION:Lde/telekom/epub/reader/model/EncryptionType;

    .line 1980
    :cond_1
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentKoboEncrypted()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1981
    sget-object v1, Lde/telekom/epub/reader/model/EncryptionType;->KOBO_ENCRYPTED:Lde/telekom/epub/reader/model/EncryptionType;

    :cond_2
    if-nez p3, :cond_3

    .line 1984
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getBookmarkPosition()Ljava/lang/String;

    move-result-object p3

    :cond_3
    new-array v3, v0, [Ljava/lang/Object;

    aput-object p4, v3, v2

    const-string v4, "openDocument: fontSettings: %s"

    .line 1987
    invoke-static {v4, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1988
    invoke-direct {p0, p4}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->initRMSDKFontSettings(Lde/telekom/epub/ui/utils/DocumentFontSettings;)V

    .line 1989
    new-instance v3, Lde/telekom/epub/dom/rmsdk/RMDocument;

    invoke-direct {v3}, Lde/telekom/epub/dom/rmsdk/RMDocument;-><init>()V

    iput-object v3, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    const/4 v3, 0x0

    .line 1992
    :try_start_1
    sget-object v4, Lde/telekom/epub/ui/activities/EpubViewerActivity$9;->$SwitchMap$de$telekom$epub$reader$model$EncryptionType:[I

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/EncryptionType;->ordinal()I

    move-result v1

    aget v1, v4, v1

    if-eq v1, v0, :cond_6

    const/4 v4, 0x2

    if-eq v1, v4, :cond_5

    const/4 v4, 0x3

    if-eq v1, v4, :cond_4

    goto :goto_0

    .line 2011
    :cond_4
    iget-object v5, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-direct {p0, p4, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getCssForDeliverable(Lde/telekom/epub/ui/utils/DocumentFontSettings;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    move-object v6, p1

    invoke-interface/range {v5 .. v10}, Lde/telekom/epub/dom/interfaces/Document;->open(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Z)Z

    move-result v1

    goto :goto_1

    .line 2005
    :cond_5
    invoke-static {}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getInstance()Lde/telekom/epub/persistence/db/RoomDbHelper;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getDownloadInfoDao()Lde/telekom/epub/persistence/db/DownloadInfoDao;

    move-result-object v1

    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v4

    invoke-interface {v1, v4, v5}, Lde/telekom/epub/persistence/db/DownloadInfoDao;->getDownloadInfoForDeliverable(J)Lde/telekom/epub/persistence/db/DownloadInfo;

    move-result-object v1

    if-eqz v1, :cond_7

    .line 2007
    iget-object v4, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-virtual {v1}, Lde/telekom/epub/persistence/db/DownloadInfo;->getDrmKeys()Ljava/util/Map;

    move-result-object v1

    invoke-direct {p0, p4, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getCssForDeliverable(Lde/telekom/epub/ui/utils/DocumentFontSettings;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, p1, v1, v5, v2}, Lde/telekom/epub/dom/interfaces/Document;->openKoboDRMBook(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v1

    goto :goto_1

    .line 1996
    :cond_6
    invoke-static {p2}, Lde/telekom/epub/utils/DecryptHelper;->handleTolinoEncryption(Lde/telekom/epub/business/beans/BeanDeliverable;)Lde/telekom/epub/reader/model/Crypto;

    move-result-object v1

    if-eqz v1, :cond_7

    .line 1999
    new-instance v6, Ljava/lang/String;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Crypto;->getPw()[B

    move-result-object v4

    invoke-static {v4}, Lde/telekom/epub/utils/Base64Coder;->encode([B)[C

    move-result-object v4

    invoke-direct {v6, v4}, Ljava/lang/String;-><init>([C)V

    .line 2000
    new-instance v7, Ljava/lang/String;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Crypto;->getIv()[B

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/utils/Base64Coder;->encode([B)[C

    move-result-object v1

    invoke-direct {v7, v1}, Ljava/lang/String;-><init>([C)V

    .line 2001
    iget-object v4, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    const/4 v8, 0x0

    invoke-direct {p0, p4, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getCssForDeliverable(Lde/telekom/epub/ui/utils/DocumentFontSettings;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    move-object v5, p1

    invoke-interface/range {v4 .. v10}, Lde/telekom/epub/dom/interfaces/Document;->open(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Z)Z

    move-result v1

    goto :goto_1

    :cond_7
    :goto_0
    const/4 v1, 0x0

    :goto_1
    if-eqz v1, :cond_9

    .line 2018
    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->updateCoverIfNecessary(Lde/telekom/epub/dom/interfaces/Document;)V

    .line 2019
    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-nez p2, :cond_8

    goto :goto_2

    :cond_8
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object p1

    :goto_2
    invoke-interface {v1, p1}, Lde/telekom/epub/dom/interfaces/Document;->setName(Ljava/lang/String;)V

    goto :goto_3

    .line 2021
    :cond_9
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->closingDueToAdobeDrmError:Z

    if-nez p1, :cond_a

    .line 2022
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->deleteDocument()Z

    .line 2024
    :cond_a
    iput-object v3, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    :catch_0
    move-exception p1

    .line 2027
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 2028
    iput-object v3, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    .line 2031
    :goto_3
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz p1, :cond_10

    .line 2032
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->initDogearController()V

    .line 2033
    new-instance p1, Lde/telekom/epub/dom/rmsdk/RMRenderer;

    invoke-direct {p1}, Lde/telekom/epub/dom/rmsdk/RMRenderer;-><init>()V

    .line 2035
    new-instance v1, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-direct {v1, p1, v4}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;-><init>(Lde/telekom/epub/dom/interfaces/Renderer;Lde/telekom/epub/dom/interfaces/Document;)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->tilesProvider:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    .line 2037
    iget-object v4, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    new-instance v5, Lde/telekom/epub/ui/activities/EpubViewerActivity$TilesListener;

    invoke-direct {v5, p0, v3}, Lde/telekom/epub/ui/activities/EpubViewerActivity$TilesListener;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;Lde/telekom/epub/ui/activities/EpubViewerActivity$1;)V

    invoke-virtual {v4, v1, v5}, Lde/telekom/epub/ui/views/EpubView;->setTilesProvider(Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;Lde/telekom/epub/provider/interfaces/TilesProviderListener;)V

    .line 2038
    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-virtual {v1, v4}, Lde/telekom/epub/ui/views/EpubView;->setDocument(Lde/telekom/epub/dom/interfaces/Document;)V

    .line 2039
    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {v1, p1}, Lde/telekom/epub/ui/views/EpubView;->setRenderer(Lde/telekom/epub/dom/rmsdk/RMRenderer;)V

    .line 2040
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {p4}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontSizeCategory()Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/FontSizeCategory;->toPoints()I

    move-result v1

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/views/EpubView;->setFontsize(I)V

    .line 2041
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {p4}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFrameSizeType()Lde/telekom/epub/ui/types/FrameSizeType;

    move-result-object p4

    invoke-virtual {p1, p4}, Lde/telekom/epub/ui/views/EpubView;->setFrameSize(Lde/telekom/epub/ui/types/FrameSizeType;)V

    .line 2042
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    new-instance p4, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    invoke-direct {p4, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    invoke-virtual {p1, p4}, Lde/telekom/epub/ui/views/EpubView;->setOnPageChangedListener(Lde/telekom/epub/ui/interfaces/OnPageChangedListener;)V

    .line 2043
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    new-instance p4, Lde/telekom/epub/ui/activities/EpubViewerActivity$FastPageTurnFinishedListener;

    invoke-direct {p4, p0, v3}, Lde/telekom/epub/ui/activities/EpubViewerActivity$FastPageTurnFinishedListener;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;Lde/telekom/epub/ui/activities/EpubViewerActivity$1;)V

    invoke-virtual {p1, p4}, Lde/telekom/epub/ui/views/EpubView;->setOnFastPageTurnFinishedListener(Lde/telekom/epub/ui/views/EpubView$OnFastPageTurnFinishedListener;)V

    .line 2044
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    new-instance p4, Lde/telekom/epub/ui/activities/EpubViewerActivity$DogearClickListener;

    invoke-direct {p4, p0, v3}, Lde/telekom/epub/ui/activities/EpubViewerActivity$DogearClickListener;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;Lde/telekom/epub/ui/activities/EpubViewerActivity$1;)V

    invoke-virtual {p1, p4}, Lde/telekom/epub/ui/views/EpubView;->setOnDogearClickedListener(Lde/telekom/epub/ui/views/EpubView$OnDogearClickedListener;)V

    .line 2045
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    if-eqz p2, :cond_b

    const/4 p4, 0x1

    goto :goto_4

    :cond_b
    const/4 p4, 0x0

    :goto_4
    invoke-virtual {p1, p4}, Lde/telekom/epub/ui/views/EpubView;->setDogearsEnabled(Z)V

    new-array p1, v0, [Ljava/lang/Object;

    .line 2046
    iget-boolean p4, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->changingFontsInProgress:Z

    invoke-static {p4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p4

    aput-object p4, p1, v2

    const-string p4, "openDocument: changingFontsInProgress: %s"

    invoke-static {p4, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p2, :cond_c

    .line 2049
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object p1

    sget-object p4, Lde/telekom/epub/business/types/PublishingType;->EXTRACT:Lde/telekom/epub/business/types/PublishingType;

    if-ne p1, p4, :cond_c

    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isOfflineEdata()Z

    move-result p1

    if-eqz p1, :cond_c

    const/4 p1, 0x1

    goto :goto_5

    :cond_c
    const/4 p1, 0x0

    .line 2053
    :goto_5
    iget-object p2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/EpubView;->initEpubView(Z)Z

    .line 2055
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    iget-boolean p2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->renderPagesAsync:Z

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/views/EpubView;->setRenderPageAsync(Z)V

    .line 2056
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/views/EpubView;->setControllerDogears(Lde/telekom/epub/ui/controller/ControllerDogears;)V

    if-eqz p3, :cond_d

    .line 2059
    invoke-static {p3}, Lde/telekom/epub/dom/LocationFactory;->createLocationFromBookmark(Ljava/lang/String;)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object p1

    goto :goto_6

    :cond_d
    move-object p1, v3

    :goto_6
    if-eqz p1, :cond_e

    new-array p2, v0, [Ljava/lang/Object;

    aput-object p1, p2, v2

    const-string p3, "openDocument: opening book at Location: %s"

    .line 2062
    invoke-static {p3, p2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2063
    iget-object p2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {p2, p1, v2}, Lde/telekom/epub/ui/views/EpubView;->navigateToLocation(Lde/telekom/epub/dom/interfaces/Location;Z)V

    .line 2064
    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    goto :goto_7

    :cond_e
    new-array p1, v2, [Ljava/lang/Object;

    const-string p2, "openDocument: opening at start page"

    .line 2066
    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2067
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object p1

    const-wide/16 p2, 0x0

    invoke-virtual {p1, p2, p3}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->gotoPage(D)V

    .line 2068
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/EpubView;->previousPage()Z

    :goto_7
    new-array p1, v0, [Ljava/lang/Object;

    .line 2071
    iget-object p2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {p2}, Lde/telekom/epub/dom/interfaces/Document;->getScreenBeginningLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object p2

    aput-object p2, p1, v2

    const-string p2, "openDocument: screen begin: %s"

    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    new-array p1, v0, [Ljava/lang/Object;

    .line 2072
    iget-object p2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {p2}, Lde/telekom/epub/dom/interfaces/Document;->getScreenEndLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object p2

    aput-object p2, p1, v2

    const-string p2, "openDocument: screen end: %s"

    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2074
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {p1, v3}, Lde/telekom/epub/dom/interfaces/Document;->setCurrentLocation(Lde/telekom/epub/dom/interfaces/Location;)V

    .line 2077
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->mainMenuButtonBuyExtract:Landroid/widget/Button;

    if-eqz p1, :cond_10

    .line 2078
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->mainMenuButtonBuyExtract:Landroid/widget/Button;

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setDrawingCacheEnabled(Z)V

    .line 2079
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->mainMenuButtonBuyExtract:Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/widget/Button;->buildDrawingCache()V

    .line 2080
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->mainMenuButtonBuyExtract:Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/widget/Button;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_f

    .line 2081
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p2

    if-nez p2, :cond_f

    .line 2082
    iget-object p2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-static {p1}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/EpubView;->setButtonDrawable(Landroid/graphics/Bitmap;)V

    .line 2084
    :cond_f
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->mainMenuButtonBuyExtract:Landroid/widget/Button;

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setDrawingCacheEnabled(Z)V

    .line 2088
    :cond_10
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz p1, :cond_11

    goto :goto_8

    :cond_11
    const/4 v0, 0x0

    :goto_8
    return v0

    :cond_12
    :goto_9
    :try_start_2
    const-string p2, "openDocument: file does not exist: %s"

    new-array p3, v0, [Ljava/lang/Object;

    aput-object p1, p3, v2

    .line 1966
    invoke-static {p2, p3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/net/URISyntaxException; {:try_start_2 .. :try_end_2} :catch_1

    return v2

    :catch_1
    new-array p2, v0, [Ljava/lang/Object;

    aput-object p1, p2, v2

    const-string p1, "openDocument: error in URI string: %s"

    .line 1970
    invoke-static {p1, p2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return v2
.end method

.method private openDocumentAsync()V
    .locals 2

    .line 2106
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_0

    .line 2107
    invoke-static {}, Lde/telekom/epub/utils/Benchmarker;->setOpenBookStart()V

    .line 2108
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/utils/Benchmarker;->setBookInfo(Ljava/lang/String;)V

    .line 2110
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->openTask:Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;

    if-nez v0, :cond_1

    .line 2111
    new-instance v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;Lde/telekom/epub/ui/activities/EpubViewerActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->openTask:Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    .line 2112
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_1
    return-void
.end method

.method private setCurrrentScreenAndChangeFont(Ljava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;Z)V
    .locals 7

    .line 1718
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/EpubView;->isDrawingCacheEnabled()Z

    move-result v3

    .line 1719
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/EpubView;->setDrawingCacheEnabled(Z)V

    .line 1720
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/EpubView;->setDrawingCacheBackgroundColor(I)V

    .line 1721
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/EpubView;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1723
    sget-object v1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->screenshot:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    sget-object v1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->canvas:Landroid/graphics/Canvas;

    if-nez v1, :cond_1

    .line 1724
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v2

    sget-object v4, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    sput-object v1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->screenshot:Landroid/graphics/Bitmap;

    .line 1726
    new-instance v1, Landroid/graphics/Canvas;

    sget-object v2, Lde/telekom/epub/ui/activities/EpubViewerActivity;->screenshot:Landroid/graphics/Bitmap;

    invoke-direct {v1, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    sput-object v1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->canvas:Landroid/graphics/Canvas;

    .line 1728
    :cond_1
    sget-object v1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->canvas:Landroid/graphics/Canvas;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    const/4 v4, 0x0

    invoke-virtual {v1, v0, v4, v4, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 1729
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->currentPageImage:Landroid/widget/ImageView;

    sget-object v1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->screenshot:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1730
    new-instance v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$4;

    move-object v1, v0

    move-object v2, p0

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/ui/activities/EpubViewerActivity$4;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;ZLjava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;Z)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_2
    return-void
.end method

.method private storeScreenShot(Lde/telekom/epub/ui/activities/EpubViewerActivity$OnFinishedMakeViewScreenshotListener;)V
    .locals 2

    .line 2211
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    .line 2215
    new-instance p1, Lde/telekom/epub/ui/activities/EpubViewerActivity$7;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity$7;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V

    .line 2224
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {v1}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->createBookIdentifier(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->makeViewScreenShot(Landroid/view/View;Ljava/lang/String;Lde/telekom/epub/ui/activities/EpubViewerActivity$OnFinishedMakeViewScreenshotListener;)V

    return-void
.end method

.method private updateCurrentPage()V
    .locals 4

    .line 1744
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz v0, :cond_0

    .line 1745
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->getScreenBeginningLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1747
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getPageCountLocation(Lde/telekom/epub/dom/interfaces/Location;)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v0

    .line 1748
    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v2

    double-to-int v0, v2

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->setCurrentDisplayedPageNumber(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public addSelection(Landroid/util/Pair;)I
    .locals 3

    .line 1264
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    iget-object v1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Lde/telekom/epub/dom/interfaces/Location;

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Lde/telekom/epub/dom/interfaces/Location;

    const-string v2, "0x8A8A8A"

    invoke-virtual {v0, v1, p1, v2}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->addSelection(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method protected checkForDogEarsOnPages(D)V
    .locals 0

    return-void
.end method

.method protected closeDocument()V
    .locals 1

    .line 1282
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->tilesProvider:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    if-eqz v0, :cond_0

    .line 1283
    invoke-virtual {v0}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->stopAllRequests()V

    .line 1285
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    if-eqz v0, :cond_1

    .line 1286
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->cleanUp()V

    .line 1288
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1289
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->close()V

    .line 1291
    :cond_2
    invoke-static {}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->getInstance()Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->clear()V

    return-void
.end method

.method public getControllerSearch()Lde/telekom/epub/search/ControllerSearch;
    .locals 1

    .line 1242
    new-instance v0, Lde/telekom/epub/search/ControllerSearch;

    invoke-direct {v0, p0}, Lde/telekom/epub/search/ControllerSearch;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    return-object v0
.end method

.method public getCurrentPageNumber()I
    .locals 2

    .line 1301
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz v0, :cond_0

    .line 1302
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getPageLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1305
    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v0

    double-to-int v0, v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getDocumentController()Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;
    .locals 1

    .line 2248
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    return-object v0
.end method

.method public getEpubView()Lde/telekom/epub/ui/views/EpubView;
    .locals 1

    .line 1325
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    return-object v0
.end method

.method public getPageCount()D
    .locals 2

    .line 1313
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 1316
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->getPageCount()D

    move-result-wide v0

    return-wide v0
.end method

.method protected getReaderType()I
    .locals 1

    .line 1373
    sget v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->READER_TYPE_EPUB:I

    return v0
.end method

.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f08029e

    return v0
.end method

.method public getTilesProvider()Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;
    .locals 1

    .line 2266
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->tilesProvider:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    return-object v0
.end method

.method public handleStatusbarIsShowing(Z)V
    .locals 1

    .line 1392
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/EpubView;->handleStatusbarIsShowing(Z)V

    .line 1393
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->handleStatusbarIsShowing(Z)V

    return-void
.end method

.method public isInFastmode()Z
    .locals 1

    .line 1458
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/EpubView;->isInFastMode()Z

    move-result v0

    return v0
.end method

.method protected isOnDocumentEndPosition()Z
    .locals 5

    .line 2188
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz v0, :cond_0

    .line 2189
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->getScreenBeginningLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2191
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getPageCountLocation(Lde/telekom/epub/dom/interfaces/Location;)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v0

    .line 2193
    iget-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v3

    double-to-int v0, v3

    add-int/2addr v0, v1

    invoke-virtual {v2, v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->setCurrentDisplayedPageNumber(I)V

    .line 2194
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v2}, Lde/telekom/epub/dom/interfaces/Document;->getPageCount()D

    move-result-wide v2

    double-to-int v2, v2

    invoke-virtual {v0, v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPageCount(I)V

    .line 2195
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getCurrentDisplayedPageNumber()I

    move-result v0

    iget-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPageCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x4

    if-lt v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method protected isTapEnabled()Z
    .locals 4

    .line 1465
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 1466
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-virtual {v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->isInDictionaryMode()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-virtual {v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->isContextMenuVisible()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    .line 1467
    invoke-virtual {v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->isLanguageSelectionDialogShown()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1469
    :goto_0
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isTapEnabled()Z

    move-result v3

    if-eqz v3, :cond_1

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    return v1
.end method

.method public navigateToLocation(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 1533
    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->navigateToLocation(Ljava/lang/String;Z)V

    return-void
.end method

.method public navigateToLocation(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 4

    .line 1553
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/16 v3, 0xb

    if-ge v0, v3, :cond_0

    .line 1554
    new-instance v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;

    invoke-direct {v0, p0, v2, p2}, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;ZLjava/lang/Runnable;)V

    new-array p2, v1, [Ljava/lang/String;

    aput-object p1, p2, v2

    invoke-virtual {v0, p2}, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    .line 1556
    :cond_0
    new-instance v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;

    invoke-direct {v0, p0, v2, p2}, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;ZLjava/lang/Runnable;)V

    sget-object p2, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-array v1, v1, [Ljava/lang/String;

    aput-object p1, v1, v2

    invoke-virtual {v0, p2, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    :goto_0
    return-void
.end method

.method public navigateToLocation(Ljava/lang/String;Z)V
    .locals 5

    .line 1543
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/16 v4, 0xb

    if-ge v0, v4, :cond_0

    .line 1544
    new-instance v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;

    invoke-direct {v0, p0, p2, v3}, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;ZLjava/lang/Runnable;)V

    new-array p2, v2, [Ljava/lang/String;

    aput-object p1, p2, v1

    invoke-virtual {v0, p2}, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    .line 1546
    :cond_0
    new-instance v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;

    invoke-direct {v0, p0, p2, v3}, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;ZLjava/lang/Runnable;)V

    sget-object p2, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-array v2, v2, [Ljava/lang/String;

    aput-object p1, v2, v1

    invoke-virtual {v0, p2, v2}, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    :goto_0
    return-void
.end method

.method public navigateToPage(D)V
    .locals 3

    const-wide/16 v0, 0x0

    cmpg-double v2, p1, v0

    if-gez v2, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 1592
    invoke-virtual {p0, p1, p2, v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->navigateToPage(DZ)V

    return-void
.end method

.method public navigateToPage(DZ)V
    .locals 3

    const-wide/16 v0, 0x0

    cmpg-double v2, p1, v0

    if-gez v2, :cond_0

    return-void

    .line 1576
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isNavigating:Z

    if-nez v0, :cond_1

    .line 1577
    new-instance v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToPage;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToPage;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;Lde/telekom/epub/ui/activities/EpubViewerActivity$1;)V

    .line 1578
    invoke-virtual {v0, p3}, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToPage;->setForceNavigation(Z)V

    const/4 p3, 0x1

    new-array p3, p3, [Ljava/lang/Double;

    const/4 v1, 0x0

    .line 1579
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    aput-object p1, p3, v1

    invoke-virtual {v0, p3}, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToPage;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_1
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    const/16 v0, 0xb

    if-ne p1, v0, :cond_1

    const/4 v0, 0x0

    .line 1602
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->handleStatusbarIsShowing(Z)V

    .line 1603
    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    if-eqz v1, :cond_0

    .line 1604
    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-virtual {v1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->resetDictionaryManager()V

    const/4 v1, -0x1

    if-ne p2, v1, :cond_0

    .line 1606
    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-virtual {v1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->resumeSearch()V

    :cond_0
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "onActivityResult for DICTIONARY_REQUIERED_REQUEST_CODE"

    .line 1609
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1611
    :cond_1
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 2

    .line 1893
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontSizeCategory()Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/FontSizeCategory;->toPoints()I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/EpubView;->setFontsize(I)V

    .line 1894
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/EpubView;->setRenderNextTime(Z)V

    .line 1895
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 1897
    invoke-static {p0}, Lde/telekom/epub/utils/ScreenHelper;->stopSuspendLeavePreloading(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V

    .line 1898
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getCurrentPageLocation()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getCurrentPageNumber()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/ui/views/EpubView;->setStartLocationAndPage(Ljava/lang/String;I)V

    const/4 p1, 0x0

    .line 1899
    sput-object p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->screenshot:Landroid/graphics/Bitmap;

    .line 1900
    sput-object p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->canvas:Landroid/graphics/Canvas;

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    const v0, 0x7f0b0092

    .line 1620
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->setContentView(I)V

    .line 1621
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 1622
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isStarted:Z

    .line 1623
    invoke-static {}, Lde/telekom/epub/provider/cache/BitmapCache;->getInstance()Lde/telekom/epub/provider/cache/BitmapCache;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/provider/cache/BitmapCache;->clear()V

    .line 1624
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->initCommonViews()V

    .line 1625
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/application/Globals$ReaderEngines;->RMSDK:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v0, v0, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    invoke-virtual {p1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setLastUsedRenderingEngine(I)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 1634
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onDestroy()V

    .line 1636
    invoke-static {p0}, Lde/telekom/epub/utils/UtilsCorruptContent;->clearAsync(Landroid/content/Context;)V

    .line 1637
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    if-eqz v0, :cond_0

    .line 1638
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-virtual {v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->cleanupDictionary()V

    :cond_0
    return-void
.end method

.method protected onDocumentLoadingComplete()V
    .locals 2

    .line 1648
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onDocumentLoadingComplete()V

    const-string v0, "EpubViewerActivity"

    const-string v1, "finished loading of the eBook"

    .line 1649
    invoke-static {v0, v1}, Lde/telekom/epub/utils/wifi/PerformanceLoggerUtil;->logEnd(Ljava/lang/String;Ljava/lang/String;)V

    .line 1651
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefReaderShowInfo()Z

    move-result v0

    .line 1653
    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->showFontDialog:Z

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->mUserInteracting:Z

    if-nez v1, :cond_0

    const/4 v0, 0x0

    .line 1654
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->showFontDialog:Z

    .line 1656
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->lastTimeSurfaceFlingerActive:J

    .line 1657
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->showFontDialog()V

    goto :goto_0

    :cond_0
    if-eqz v0, :cond_1

    .line 1659
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->mUserInteracting:Z

    if-nez v0, :cond_1

    .line 1660
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1666
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->lastTimeSurfaceFlingerActive:J

    const/high16 v0, 0x400000

    .line 1667
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->showDialog(I)V

    .line 1670
    :cond_1
    :goto_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->initPagingButtons()V

    const/4 v0, 0x1

    .line 1671
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->firstTimeInit:Z

    .line 1672
    invoke-static {}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->getInstance()Lde/telekom/epub/utils/QuicklyOpenedBookFaker;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->deactivate()V

    .line 1673
    invoke-static {}, Lde/telekom/epub/utils/Benchmarker;->setOpenBookDone()V

    return-void
.end method

.method public onFontChanged(Ljava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;Z)V
    .locals 2

    .line 1689
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onFontChanged(Ljava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;Z)V

    .line 1690
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->fontSettingsDialog:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 1691
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->fontSettingsDialog:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->setIgnoreFurtherInputs(Z)V

    .line 1693
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->changingFontsInProgress:Z

    if-eqz v0, :cond_1

    return-void

    .line 1697
    :cond_1
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->mUserInteracting:Z

    .line 1698
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->changingFontsInProgress:Z

    .line 1700
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/EpubView;->setInitialized(Z)V

    if-nez p3, :cond_2

    .line 1703
    new-instance v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;

    invoke-direct {v0, p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;Ljava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;Z)V

    new-array p1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    .line 1705
    :cond_2
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->setCurrrentScreenAndChangeFont(Ljava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;Z)V

    :goto_0
    return-void
.end method

.method public onFontSizeChanged(Lde/telekom/epub/ui/types/FontSizeCategory;)V
    .locals 2

    .line 1679
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onFontSizeChanged(Lde/telekom/epub/ui/types/FontSizeCategory;)V

    .line 1680
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->onFontChanged(Ljava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;Z)V

    return-void
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 2

    const/4 v0, 0x1

    const/16 v1, 0x54

    if-eq p1, v1, :cond_0

    const/16 v1, 0x42

    if-ne p1, v1, :cond_1

    .line 1760
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    if-eqz v1, :cond_1

    .line 1761
    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-virtual {v1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->startDictionarySearch()Z

    move-result v1

    if-eqz v1, :cond_2

    return v0

    :cond_1
    const/4 v1, 0x4

    if-ne p1, v1, :cond_2

    .line 1764
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isHomeButtonDisabled()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->hideContextMenu(Z)Z

    move-result v1

    if-eqz v1, :cond_2

    return v0

    .line 1767
    :cond_2
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onPageSelectedFromSeekbar(D)V
    .locals 0

    .line 1791
    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->navigateToPage(D)V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 1800
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 1801
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/EpubView;->setCancelRefreshTimer(Z)V

    .line 1802
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/EpubView;->setInFastTurnGestureRunning(Z)V

    .line 1803
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1804
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    if-eqz v0, :cond_0

    .line 1805
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    .line 1806
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/EpubView;->recycleCachedMergedBitmapOfPreloading()V

    .line 1810
    :cond_0
    invoke-static {p0}, Lde/telekom/epub/utils/ScreenHelper;->disable2Stepssuspend(Landroid/content/Context;)V

    .line 1812
    invoke-static {v1}, Lde/telekom/epub/utils/ScreenHelper;->setReadyToSuspendBy3Min(Z)V

    .line 1813
    invoke-static {v1}, Lde/telekom/epub/utils/ScreenHelper;->setEpubDialogOpened(Z)V

    .line 1815
    :cond_1
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->hideContextMenu(Z)Z

    .line 1816
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->tilesProvider:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    if-eqz v0, :cond_2

    .line 1817
    invoke-virtual {v0}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->stopAllRequests()V

    .line 1820
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/EpubView;->clearCachedZoom()V

    .line 1822
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->closingDueToAdobeDrmError:Z

    if-nez v0, :cond_3

    .line 1823
    new-instance v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$5;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity$5;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V

    new-array v1, v1, [Ljava/lang/Void;

    .line 1847
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$5;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 1848
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->closingDueToRmsdkErrorCode:Z

    if-nez v0, :cond_3

    .line 1851
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isFinishingSynchonious:Ljava/util/HashSet;

    const-string v1, "save screenshot"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 1852
    new-instance v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$6;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity$6;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->storeScreenShot(Lde/telekom/epub/ui/activities/EpubViewerActivity$OnFinishedMakeViewScreenshotListener;)V

    .line 1862
    :cond_3
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->deregisterRmsdkErrorEventListener()V

    .line 1863
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 1873
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/EpubView;->setCancelRefreshTimer(Z)V

    .line 1874
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getControlledView()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    move-result-object v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->firstTimeInit:Z

    if-eqz v0, :cond_0

    .line 1875
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->initPagingButtons()V

    .line 1877
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-nez v0, :cond_1

    .line 1878
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->openDocumentAsync()V

    .line 1880
    :cond_1
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onResume()V

    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 0

    .line 1887
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method public onSearchCanceled(Z)V
    .locals 2

    .line 1909
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->searchStartLocation:Ljava/lang/String;

    if-eqz v0, :cond_1

    const-string v1, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz p1, :cond_0

    .line 1911
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->searchStartLocation:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->navigateToLocation(Ljava/lang/String;)V

    :cond_0
    const/4 p1, 0x0

    .line 1913
    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->searchStartLocation:Ljava/lang/String;

    :cond_1
    return-void
.end method

.method public onSearchStart(Ljava/lang/String;)Z
    .locals 0

    .line 1923
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz p1, :cond_0

    .line 1924
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Document;->getScreenBeginningLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1926
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->searchStartLocation:Ljava/lang/String;

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method protected onTriggeredPageTurn(Z)V
    .locals 1

    .line 2271
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/EpubView;->isInFastTurnGestureRunning()Z

    move-result v0

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->pagingInProgress:Z

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isTapEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->isRCActive()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2272
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-virtual {v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->isContextMenuVisible()Z

    move-result v0

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isRecommendationScreenShown:Z

    if-nez v0, :cond_2

    .line 2274
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubReaderListener:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;

    if-eqz v0, :cond_2

    .line 2275
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->hideBackToInternalLinkLocationButton()V

    .line 2276
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->hideForwardToInternalLinkLocationButton()V

    if-eqz p1, :cond_1

    .line 2278
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubReaderListener:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->nextPage()V

    goto :goto_0

    .line 2280
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubReaderListener:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->previousPage()V

    :cond_2
    :goto_0
    return-void
.end method

.method protected postHideMenu()V
    .locals 0

    return-void
.end method

.method protected preShowMenu()V
    .locals 1

    .line 2119
    invoke-static {p0}, Lde/telekom/epub/utils/ScreenHelper;->stopSuspendLeavePreloading(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V

    const/4 v0, 0x1

    .line 2120
    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->setEpubDialogOpened(Z)V

    return-void
.end method

.method public removeHighlight(IZ)V
    .locals 1

    .line 2136
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->removeHighlight(I)V

    if-eqz p2, :cond_0

    .line 2138
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->tilesProvider:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    invoke-virtual {p1}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->stopAllRequests()V

    .line 2139
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->tilesProvider:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    invoke-virtual {p1}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->clearCache()V

    .line 2140
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/EpubView;->prepareTiles()V

    .line 2141
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    const/4 p2, 0x1

    sget-object v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->DEFAULT_UI_MODE:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget v0, v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    invoke-static {p1, p2, v0}, Lde/telekom/epub/utils/ScreenHelper;->refreshPartial(Landroid/view/View;ZI)V

    :cond_0
    return-void
.end method

.method public removeHighlight(Lde/telekom/epub/business/beans/BeanComment;Z)V
    .locals 2

    .line 2152
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->getHighlightIndex(Lde/telekom/epub/business/beans/BeanComment;)I

    move-result v0

    .line 2153
    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->removeHighlight(I)V

    .line 2154
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->updateHighlight(Lde/telekom/epub/business/beans/BeanComment;Z)V

    .line 2155
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {p1}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->computeTiles()V

    if-eqz p2, :cond_0

    .line 2157
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->tilesProvider:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    invoke-virtual {p1}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->stopAllRequests()V

    .line 2158
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->tilesProvider:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    invoke-virtual {p1}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->clearCache()V

    .line 2159
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/EpubView;->prepareTiles()V

    .line 2160
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    sget-object p2, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->DEFAULT_UI_MODE:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget p2, p2, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    invoke-static {p1, v1, p2}, Lde/telekom/epub/utils/ScreenHelper;->refreshPartial(Landroid/view/View;ZI)V

    :cond_0
    return-void
.end method

.method protected setBookmarkForDeliverable()V
    .locals 4

    .line 2169
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz v0, :cond_1

    .line 2170
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->getScreenBeginningLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2172
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2173
    iget-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v2, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setBookmarkPosition(Ljava/lang/String;)V

    .line 2174
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getPageCountLocation(Lde/telekom/epub/dom/interfaces/Location;)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2177
    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v2

    double-to-int v0, v2

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->setCurrentDisplayedPageNumber(I)V

    .line 2180
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v1}, Lde/telekom/epub/dom/interfaces/Document;->getPageCount()D

    move-result-wide v1

    double-to-int v1, v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPageCount(I)V

    :cond_1
    return-void
.end method

.method public setLastTimeSurfaceFlingerActive(J)V
    .locals 0

    .line 1252
    iput-wide p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->lastTimeSurfaceFlingerActive:J

    return-void
.end method

.method public setResetStartPage(Z)V
    .locals 0

    .line 1247
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->resetStartPage:Z

    return-void
.end method

.method public updateContentDescription()V
    .locals 6

    .line 2256
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getCurrentPageNumber()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 2258
    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontType()Lde/telekom/epub/ui/types/FontType;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v1

    .line 2260
    iget-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v2}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontSizeCategory()Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/ui/types/FontSizeCategory;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2262
    iget-object v3, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "pageNr="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ",fontName="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ",fontSize="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lde/telekom/epub/ui/views/EpubView;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public updateDogearVisibility(Lde/telekom/epub/business/beans/BeanDogear;Z)V
    .locals 1

    const/4 v0, 0x1

    .line 2230
    invoke-virtual {p0, p1, p2, v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->updateDogearVisibility(Lde/telekom/epub/business/beans/BeanDogear;ZZ)V

    return-void
.end method

.method public updateDogearVisibility(Lde/telekom/epub/business/beans/BeanDogear;ZZ)V
    .locals 0

    if-eqz p2, :cond_0

    .line 2241
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {p1, p3}, Lde/telekom/epub/ui/views/EpubView;->showDogear(Z)V

    goto :goto_0

    .line 2243
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {p1, p3}, Lde/telekom/epub/ui/views/EpubView;->hideDogear(Z)V

    :goto_0
    return-void
.end method
