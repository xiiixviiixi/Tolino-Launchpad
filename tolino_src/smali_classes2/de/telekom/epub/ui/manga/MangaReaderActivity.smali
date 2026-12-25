.class public final Lde/telekom/epub/ui/manga/MangaReaderActivity;
.super Landroid/app/Activity;
.source "MangaReaderActivity.java"


# static fields
.field private static final KEY_CONTINUOUS:Ljava/lang/String; = "continuous"

.field private static final KEY_CONTRAST:Ljava/lang/String; = "contrast_index"

.field private static final KEY_DARK_MODE:Ljava/lang/String; = "dark_mode"

.field private static final KEY_SCROLL_PERCENT:Ljava/lang/String; = "scroll_percent"

.field private static final KEY_SWIPE:Ljava/lang/String; = "swipe_scroll"

.field private static final KEY_ZOOM:Ljava/lang/String; = "zoom_percent"

.field private static final PREFS:Ljava/lang/String; = "tolino_manga_reader"

.field private static final REFRESH_EVERY_TURNS:I = 0x4

.field private static final SCROLL_BAND:F = 0.1f

.field private static final TAG:Ljava/lang/String; = "TOLINO_MANGA"

.field private static final TURN_BAND:F = 0.1f


# instance fields
.field private volatile activeNextJobId:Ljava/lang/String;

.field private archive:Lde/telekom/epub/ui/manga/MangaPages$Archive;

.field private bar:Landroid/view/View;

.field private barVisible:Z

.field private batteryIcon:Landroid/widget/ImageView;

.field private volatile bridgeStartedByReader:Z

.field private brightnessBar:Landroid/widget/SeekBar;

.field private final cache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private chapterSwitching:Z

.field private continuous:Z

.field private continuousSwitch:Landroid/widget/CompoundButton;

.field private contrastBar:Landroid/widget/SeekBar;

.field private contrastIndex:I

.field private controlsButton:Landroid/view/View;

.field private controlsPanel:Landroid/view/View;

.field private controlsUpdating:Z

.field private controlsVisible:Z

.field private current:I

.field private darkMode:Z

.field private darkSwitch:Landroid/widget/CompoundButton;

.field private destroyed:Z

.field private divider:Landroid/view/View;

.field private dividerGap:Landroid/view/View;

.field private dividerLeft:Landroid/view/View;

.field private dividerRight:Landroid/view/View;

.field private downX:F

.field private downY:F

.field private downloadGen:I

.field private final downloadWorker:Ljava/util/concurrent/ExecutorService;

.field private downloadingNext:Z

.field private file:Ljava/io/File;

.field private gen:I

.field private headerBorder:I

.field private illuminationButton:Landroid/view/View;

.field private illuminationPanel:Landroid/view/View;

.field private illuminationSwitch:Landroid/widget/CompoundButton;

.field private illuminationUpdating:Z

.field private illuminationVisible:Z

.field private lastDesiredBottom:I

.field private lastDesiredTop:I

.field private final main:Landroid/os/Handler;

.field private nextDownloadButton:Landroid/widget/TextView;

.field private nextDownloadEnabled:Z

.field private nextDownloadError:Ljava/lang/String;

.field private nextDownloadLabel:Ljava/lang/String;

.field private nextDownloadPct:I

.field private nextDownloadVisible:Z

.field private nextLocalFile:Ljava/io/File;

.field private nextOnline:Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;

.field private onlineNextChecked:Z

.field private onlineNextFailed:Z

.field private onlineNextGen:I

.field private onlineNextLoading:Z

.field private openGen:I

.field private pagePill:Landroid/widget/TextView;

.field private pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

.field private pendingDownloadAfterResolve:Z

.field private prefetching:I

.field private pullFired:Z

.field private rootView:Landroid/view/View;

.field private scrollBar:Landroid/widget/SeekBar;

.field private scrollPercent:I

.field private scrollValue:Landroid/widget/TextView;

.field private statusReceiver:Landroid/content/BroadcastReceiver;

.field private statusView:Landroid/widget/TextView;

.field private stripEpoch:I

.field private final stripPages:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final stripPending:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private swipeScroll:Z

.field private swipeSwitch:Landroid/widget/CompoundButton;

.field private syncBusy:Z

.field private targetW:I

.field private total:I

.field private turns:I

.field private wifiIcon:Landroid/widget/ImageView;

.field private final worker:Ljava/util/concurrent/ExecutorService;

.field private zoomBar:Landroid/widget/SeekBar;

.field private zoomPercent:I

.field private zoomValue:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .registers 5

    .line 52
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 66
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->main:Landroid/os/Handler;

    .line 67
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->worker:Ljava/util/concurrent/ExecutorService;

    .line 68
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downloadWorker:Ljava/util/concurrent/ExecutorService;

    .line 69
    new-instance v0, Landroid/util/LruCache;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->cache:Landroid/util/LruCache;

    .line 71
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    .line 72
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPending:Ljava/util/HashSet;

    .line 73
    const/4 v0, 0x0

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripEpoch:I

    .line 74
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->syncBusy:Z

    .line 75
    const/4 v2, -0x1

    iput v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lastDesiredTop:I

    .line 76
    iput v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lastDesiredBottom:I

    .line 95
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationUpdating:Z

    .line 96
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationVisible:Z

    .line 97
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->darkMode:Z

    .line 98
    const/16 v3, 0xf

    iput v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->contrastIndex:I

    .line 103
    iput v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->headerBorder:I

    .line 110
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsUpdating:Z

    .line 114
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->total:I

    .line 115
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    .line 116
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->targetW:I

    .line 117
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->gen:I

    .line 118
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->turns:I

    .line 119
    iput v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->prefetching:I

    .line 120
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->barVisible:Z

    .line 121
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsVisible:Z

    .line 122
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z

    .line 123
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pullFired:Z

    .line 127
    const/4 v1, 0x1

    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->swipeScroll:Z

    .line 128
    const/16 v3, 0x50

    iput v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollPercent:I

    .line 129
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    .line 132
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextLoading:Z

    .line 133
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextChecked:Z

    .line 134
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextFailed:Z

    .line 135
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pendingDownloadAfterResolve:Z

    .line 136
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextGen:I

    .line 137
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->chapterSwitching:Z

    .line 138
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downloadingNext:Z

    .line 139
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downloadGen:I

    .line 140
    const/4 v3, 0x0

    iput-object v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->activeNextJobId:Ljava/lang/String;

    .line 141
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->bridgeStartedByReader:Z

    .line 142
    iput v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadPct:I

    .line 143
    iput-object v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadError:Ljava/lang/String;

    .line 144
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadVisible:Z

    .line 145
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadEnabled:Z

    .line 146
    const-string v1, ""

    iput-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadLabel:Ljava/lang/String;

    .line 147
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->openGen:I

    .line 148
    const/16 v0, 0x64

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V
    .registers 1

    .line 52
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onDownloadNextClick()V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/manga/MangaReaderActivity;II)V
    .registers 3

    .line 52
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onContinuousVisible(II)V

    return-void
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/widget/CompoundButton;
    .registers 1

    .line 52
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationSwitch:Landroid/widget/CompoundButton;

    return-object p0
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)I
    .registers 2

    .line 52
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->percentToBrightness(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)V
    .registers 2

    .line 52
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setLightBrightness(I)V

    return-void
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)V
    .registers 2

    .line 52
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setDarkMode(Z)V

    return-void
.end method

.method static synthetic access$1400(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I
    .registers 1

    .line 52
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->contrastIndex:I

    return p0
.end method

.method static synthetic access$1402(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)I
    .registers 2

    .line 52
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->contrastIndex:I

    return p1
.end method

.method static synthetic access$1500(III)I
    .registers 3

    .line 52
    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->clampInt(III)I

    move-result p0

    return p0
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V
    .registers 1

    .line 52
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->applyLook()V

    return-void
.end method

.method static synthetic access$1700(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V
    .registers 1

    .line 52
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->savePrefs()V

    return-void
.end method

.method static synthetic access$1800(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/view/View;
    .registers 1

    .line 52
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->rootView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1900(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z
    .registers 1

    .line 52
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsUpdating:Z

    return p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/manga/MangaReaderActivity;Landroid/view/MotionEvent;)Z
    .registers 2

    .line 52
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->handleTouch(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$2000(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z
    .registers 1

    .line 52
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->swipeScroll:Z

    return p0
.end method

.method static synthetic access$2002(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)Z
    .registers 2

    .line 52
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->swipeScroll:Z

    return p1
.end method

.method static synthetic access$2100(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z
    .registers 1

    .line 52
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    return p0
.end method

.method static synthetic access$2200(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)V
    .registers 2

    .line 52
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setContinuousEnabled(Z)V

    return-void
.end method

.method static synthetic access$2300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/widget/TextView;
    .registers 1

    .line 52
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollValue:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$2400(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I
    .registers 1

    .line 52
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollPercent:I

    return p0
.end method

.method static synthetic access$2402(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)I
    .registers 2

    .line 52
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollPercent:I

    return p1
.end method

.method static synthetic access$2500(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/widget/TextView;
    .registers 1

    .line 52
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomValue:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$2600(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I
    .registers 1

    .line 52
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I

    return p0
.end method

.method static synthetic access$2700(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)V
    .registers 2

    .line 52
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->adjustZoom(I)V

    return-void
.end method

.method static synthetic access$2800(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V
    .registers 1

    .line 52
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateHeaderDivider()V

    return-void
.end method

.method static synthetic access$2900(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Lde/telekom/epub/ui/manga/MangaPages$Archive;
    .registers 1

    .line 52
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->archive:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    return-object p0
.end method

.method static synthetic access$2902(Lde/telekom/epub/ui/manga/MangaReaderActivity;Lde/telekom/epub/ui/manga/MangaPages$Archive;)Lde/telekom/epub/ui/manga/MangaPages$Archive;
    .registers 2

    .line 52
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->archive:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    return-object p1
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V
    .registers 1

    .line 52
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateStatusIcons()V

    return-void
.end method

.method static synthetic access$3000(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I
    .registers 1

    .line 52
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->targetW:I

    return p0
.end method

.method static synthetic access$3100(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I
    .registers 1

    .line 52
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripEpoch:I

    return p0
.end method

.method static synthetic access$3200(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Ljava/util/HashSet;
    .registers 1

    .line 52
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPending:Ljava/util/HashSet;

    return-object p0
.end method

.method static synthetic access$3300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z
    .registers 1

    .line 52
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z

    return p0
.end method

.method static synthetic access$3400(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I
    .registers 1

    .line 52
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lastDesiredTop:I

    return p0
.end method

.method static synthetic access$3500(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I
    .registers 1

    .line 52
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lastDesiredBottom:I

    return p0
.end method

.method static synthetic access$3600(Lde/telekom/epub/ui/manga/MangaReaderActivity;III)Z
    .registers 4

    .line 52
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->inDesired(III)Z

    move-result p0

    return p0
.end method

.method static synthetic access$3700(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Ljava/util/HashMap;
    .registers 1

    .line 52
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$3800(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Lde/telekom/epub/ui/manga/MangaReaderView;
    .registers 1

    .line 52
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    return-object p0
.end method

.method static synthetic access$3900(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/os/Handler;
    .registers 1

    .line 52
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z
    .registers 1

    .line 52
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsVisible:Z

    return p0
.end method

.method static synthetic access$4000(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Ljava/io/File;
    .registers 1

    .line 52
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->file:Ljava/io/File;

    return-object p0
.end method

.method static synthetic access$4002(Lde/telekom/epub/ui/manga/MangaReaderActivity;Ljava/io/File;)Ljava/io/File;
    .registers 2

    .line 52
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->file:Ljava/io/File;

    return-object p1
.end method

.method static synthetic access$4100(Lde/telekom/epub/ui/manga/MangaReaderActivity;Ljava/lang/String;)V
    .registers 2

    .line 52
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->showStatus(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4202(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)I
    .registers 2

    .line 52
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->total:I

    return p1
.end method

.method static synthetic access$4300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/util/LruCache;
    .registers 1

    .line 52
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->cache:Landroid/util/LruCache;

    return-object p0
.end method

.method static synthetic access$4400(Lde/telekom/epub/ui/manga/MangaReaderActivity;ILandroid/graphics/Bitmap;Z)V
    .registers 4

    .line 52
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->display(ILandroid/graphics/Bitmap;Z)V

    return-void
.end method

.method static synthetic access$4500(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V
    .registers 1

    .line 52
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->resetNextChapterState()V

    return-void
.end method

.method static synthetic access$4600(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)V
    .registers 2

    .line 52
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->prefetch(I)V

    return-void
.end method

.method static synthetic access$4700(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I
    .registers 1

    .line 52
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->gen:I

    return p0
.end method

.method static synthetic access$4800(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I
    .registers 1

    .line 52
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->prefetching:I

    return p0
.end method

.method static synthetic access$4802(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)I
    .registers 2

    .line 52
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->prefetching:I

    return p1
.end method

.method static synthetic access$4900(Lde/telekom/epub/ui/manga/MangaReaderActivity;J)Z
    .registers 3

    .line 52
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->ensureRakuBridge(J)Z

    move-result p0

    return p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)V
    .registers 2

    .line 52
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setControlsVisible(Z)V

    return-void
.end method

.method static synthetic access$5000(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I
    .registers 1

    .line 52
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextGen:I

    return p0
.end method

.method static synthetic access$5102(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)Z
    .registers 2

    .line 52
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextLoading:Z

    return p1
.end method

.method static synthetic access$5202(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)Z
    .registers 2

    .line 52
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextChecked:Z

    return p1
.end method

.method static synthetic access$5300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Ljava/io/File;
    .registers 1

    .line 52
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextLocalFile:Ljava/io/File;

    return-object p0
.end method

.method static synthetic access$5302(Lde/telekom/epub/ui/manga/MangaReaderActivity;Ljava/io/File;)Ljava/io/File;
    .registers 2

    .line 52
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextLocalFile:Ljava/io/File;

    return-object p1
.end method

.method static synthetic access$5400(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;
    .registers 1

    .line 52
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextOnline:Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;

    return-object p0
.end method

.method static synthetic access$5402(Lde/telekom/epub/ui/manga/MangaReaderActivity;Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;)Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;
    .registers 2

    .line 52
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextOnline:Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;

    return-object p1
.end method

.method static synthetic access$5502(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)Z
    .registers 2

    .line 52
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextFailed:Z

    return p1
.end method

.method static synthetic access$5600(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V
    .registers 1

    .line 52
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateNextDownloadButton()V

    return-void
.end method

.method static synthetic access$5700(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z
    .registers 1

    .line 52
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pendingDownloadAfterResolve:Z

    return p0
.end method

.method static synthetic access$5702(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)Z
    .registers 2

    .line 52
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pendingDownloadAfterResolve:Z

    return p1
.end method

.method static synthetic access$5800(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V
    .registers 1

    .line 52
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->startNextDownload()V

    return-void
.end method

.method static synthetic access$5902(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)Z
    .registers 2

    .line 52
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->bridgeStartedByReader:Z

    return p1
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z
    .registers 1

    .line 52
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationVisible:Z

    return p0
.end method

.method static synthetic access$6000(Lde/telekom/epub/ui/manga/MangaReaderActivity;Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;I)V
    .registers 4

    .line 52
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->runNextDownload(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;I)V

    return-void
.end method

.method static synthetic access$6100(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I
    .registers 1

    .line 52
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downloadGen:I

    return p0
.end method

.method static synthetic access$6200(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z
    .registers 1

    .line 52
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downloadingNext:Z

    return p0
.end method

.method static synthetic access$6202(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)Z
    .registers 2

    .line 52
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downloadingNext:Z

    return p1
.end method

.method static synthetic access$6300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I
    .registers 1

    .line 52
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadPct:I

    return p0
.end method

.method static synthetic access$6302(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)I
    .registers 2

    .line 52
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadPct:I

    return p1
.end method

.method static synthetic access$6402(Lde/telekom/epub/ui/manga/MangaReaderActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 52
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadError:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$6500(Lde/telekom/epub/ui/manga/MangaReaderActivity;Ljava/io/File;Z)V
    .registers 3

    .line 52
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->switchToChapter(Ljava/io/File;Z)V

    return-void
.end method

.method static synthetic access$6600(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I
    .registers 1

    .line 52
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->openGen:I

    return p0
.end method

.method static synthetic access$6702(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)Z
    .registers 2

    .line 52
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->chapterSwitching:Z

    return p1
.end method

.method static synthetic access$6802(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)I
    .registers 2

    .line 52
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    return p1
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)V
    .registers 2

    .line 52
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setIlluminationVisible(Z)V

    return-void
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z
    .registers 1

    .line 52
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationUpdating:Z

    return p0
.end method

.method static synthetic access$802(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)Z
    .registers 2

    .line 52
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationUpdating:Z

    return p1
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)V
    .registers 2

    .line 52
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setLightEnabled(Z)V

    return-void
.end method

.method private activeButton()Landroid/view/View;
    .registers 2

    .line 672
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsVisible:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsButton:Landroid/view/View;

    return-object v0

    .line 673
    :cond_7
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationVisible:Z

    if-eqz v0, :cond_e

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationButton:Landroid/view/View;

    return-object v0

    .line 674
    :cond_e
    const/4 v0, 0x0

    return-object v0
.end method

.method private adjustZoom(I)V
    .registers 7

    .line 745
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I

    add-int/2addr v0, p1

    const/16 p1, 0x32

    const/16 v1, 0x64

    invoke-static {v0, p1, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->clampInt(III)I

    move-result p1

    .line 746
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I

    if-ne p1, v0, :cond_10

    return-void

    .line 747
    :cond_10
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I

    .line 748
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->savePrefs()V

    .line 749
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateControlsUi()V

    .line 750
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "controls zoom="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TOLINO_MANGA"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 751
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    if-nez p1, :cond_37

    return-void

    .line 752
    :cond_37
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    .line 753
    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    const/4 v2, 0x0

    if-nez v1, :cond_4b

    .line 754
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/manga/MangaReaderView;->setZoom(F)V

    .line 755
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->rootView:Landroid/view/View;

    invoke-static {p1, v2}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 756
    return-void

    .line 758
    :cond_4b
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    .line 759
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripEpoch:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripEpoch:I

    .line 760
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPending:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->clear()V

    .line 761
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/manga/MangaReaderView;->clearStrip()V

    .line 762
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_73
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Bitmap;

    .line 763
    if-eqz v3, :cond_8a

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4

    if-nez v4, :cond_8a

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 764
    :cond_8a
    goto :goto_73

    .line 765
    :cond_8b
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 766
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/manga/MangaReaderView;->setZoom(F)V

    .line 767
    if-eqz p1, :cond_af

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_af

    .line 768
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 769
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/ui/manga/MangaReaderView;->addStripPage(ILandroid/graphics/Bitmap;)V

    .line 771
    :cond_af
    iget p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    invoke-direct {p0, p1, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->syncContinuous(II)V

    .line 772
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->rootView:Landroid/view/View;

    invoke-static {p1, v2}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 773
    return-void
.end method

.method private applyLook()V
    .registers 4

    .line 585
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    if-eqz v0, :cond_d

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->darkMode:Z

    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->contrastFactor()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/manga/MangaReaderView;->setLook(ZF)V

    .line 586
    :cond_d
    return-void
.end method

.method private applyNextDownloadState(ZLjava/lang/String;Z)V
    .registers 6

    .line 1426
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadButton:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 1427
    :cond_5
    if-nez p2, :cond_9

    const-string p2, ""

    .line 1428
    :cond_9
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadVisible:Z

    const/4 v1, 0x0

    if-ne p1, v0, :cond_1f

    if-eqz p1, :cond_1d

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadEnabled:Z

    if-ne p3, v0, :cond_1f

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadLabel:Ljava/lang/String;

    .line 1429
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d

    goto :goto_1f

    :cond_1d
    const/4 v0, 0x0

    goto :goto_20

    :cond_1f
    :goto_1f
    const/4 v0, 0x1

    .line 1430
    :goto_20
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadVisible:Z

    .line 1431
    iput-boolean p3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadEnabled:Z

    .line 1432
    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadLabel:Ljava/lang/String;

    .line 1433
    if-nez v0, :cond_29

    return-void

    .line 1434
    :cond_29
    if-eqz p1, :cond_4c

    .line 1435
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadButton:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1436
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadButton:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1437
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadButton:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1438
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadButton:Landroid/widget/TextView;

    if-eqz p3, :cond_40

    const/4 p2, -0x1

    goto :goto_43

    :cond_40
    const p2, -0x444445

    :goto_43
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1439
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadButton:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_53

    .line 1441
    :cond_4c
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadButton:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1443
    :goto_53
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->rootView:Landroid/view/View;

    if-eqz p1, :cond_5a

    invoke-static {p1, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 1444
    :cond_5a
    return-void
.end method

.method private bindClick(ILjava/lang/Runnable;)V
    .registers 4

    .line 363
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 364
    if-nez p1, :cond_7

    return-void

    .line 365
    :cond_7
    new-instance v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$6;

    invoke-direct {v0, p0, p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity$6;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;Ljava/lang/Runnable;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 371
    return-void
.end method

.method private bindControls()V
    .registers 3

    .line 374
    const-string v0, "manga_reader_controls"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$7;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$7;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->bindClick(ILjava/lang/Runnable;)V

    .line 380
    const-string v0, "manga_reader_illumination"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$8;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$8;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->bindClick(ILjava/lang/Runnable;)V

    .line 386
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationSwitch:Landroid/widget/CompoundButton;

    if-eqz v0, :cond_28

    .line 387
    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$9;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$9;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 396
    :cond_28
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->brightnessBar:Landroid/widget/SeekBar;

    if-eqz v0, :cond_34

    .line 397
    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$10;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$10;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 416
    :cond_34
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->darkSwitch:Landroid/widget/CompoundButton;

    if-eqz v0, :cond_40

    .line 417
    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$11;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$11;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 425
    :cond_40
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->contrastBar:Landroid/widget/SeekBar;

    if-eqz v0, :cond_4c

    .line 426
    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$12;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$12;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 443
    :cond_4c
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->swipeSwitch:Landroid/widget/CompoundButton;

    if-eqz v0, :cond_58

    .line 444
    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$13;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$13;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 455
    :cond_58
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuousSwitch:Landroid/widget/CompoundButton;

    if-eqz v0, :cond_64

    .line 456
    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$14;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$14;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 465
    :cond_64
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollBar:Landroid/widget/SeekBar;

    if-eqz v0, :cond_70

    .line 466
    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$15;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$15;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 483
    :cond_70
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomBar:Landroid/widget/SeekBar;

    if-eqz v0, :cond_7c

    .line 484
    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$16;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$16;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 499
    :cond_7c
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateControlsUi()V

    .line 500
    return-void
.end method

.method private borderThickness()I
    .registers 3

    .line 641
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 642
    const/high16 v1, 0x3fc00000    # 1.5f

    mul-float v0, v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private brightnessToPercent(I)I
    .registers 5

    .line 633
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lightBrightnessMin()I

    move-result v0

    .line 634
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lightBrightnessMax()I

    move-result v1

    .line 635
    sub-int/2addr v1, v0

    .line 636
    const/4 v2, 0x0

    if-gtz v1, :cond_d

    return v2

    .line 637
    :cond_d
    sub-int/2addr p1, v0

    int-to-float p1, p1

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float p1, p1, v0

    int-to-float v0, v1

    div-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/16 v0, 0x64

    invoke-static {p1, v2, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->clampInt(III)I

    move-result p1

    return p1
.end method

.method private static clampInt(III)I
    .registers 3

    .line 336
    if-ge p0, p1, :cond_3

    return p1

    .line 337
    :cond_3
    if-le p0, p2, :cond_6

    return p2

    .line 338
    :cond_6
    return p0
.end method

.method private clearNextChapterState()V
    .registers 3

    .line 1227
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextGen:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextGen:I

    .line 1228
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextLocalFile:Ljava/io/File;

    .line 1229
    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextOnline:Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;

    .line 1230
    const/4 v1, 0x0

    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextLoading:Z

    .line 1231
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextChecked:Z

    .line 1232
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextFailed:Z

    .line 1233
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pendingDownloadAfterResolve:Z

    .line 1234
    const/4 v1, -0x1

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadPct:I

    .line 1235
    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadError:Ljava/lang/String;

    .line 1236
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateNextDownloadButton()V

    .line 1237
    return-void
.end method

.method private contrastFactor()F
    .registers 3

    .line 581
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->contrastIndex:I

    add-int/lit8 v0, v0, -0xf

    int-to-float v0, v0

    const v1, 0x3ca3d70a    # 0.02f

    mul-float v0, v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    add-float/2addr v0, v1

    return v0
.end method

.method private display(ILandroid/graphics/Bitmap;Z)V
    .registers 6

    .line 1176
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->statusView:Landroid/widget/TextView;

    if-eqz v0, :cond_9

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1177
    :cond_9
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    if-eqz v0, :cond_11

    .line 1178
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->startContinuous(ILandroid/graphics/Bitmap;Z)V

    .line 1179
    return-void

    .line 1181
    :cond_11
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    .line 1182
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    if-eqz v0, :cond_1a

    invoke-virtual {v0, p2}, Lde/telekom/epub/ui/manga/MangaReaderView;->setPage(Landroid/graphics/Bitmap;)V

    .line 1183
    :cond_1a
    invoke-direct {p0, p1, p3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setCurrentPage(IZ)V

    .line 1184
    return-void
.end method

.method private ensureRakuBridge(J)Z
    .registers 10

    .line 1333
    invoke-static {}, Lde/telekom/epub/ui/manga/RakuClient;->ping()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    .line 1334
    :cond_8
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_e

    return v2

    .line 1335
    :cond_e
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 1336
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuBridge;->isInstalled(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_19

    return v2

    .line 1337
    :cond_19
    iget-boolean v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->bridgeStartedByReader:Z

    if-nez v3, :cond_27

    .line 1338
    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->main:Landroid/os/Handler;

    new-instance v4, Lde/telekom/epub/ui/manga/MangaReaderActivity$25;

    invoke-direct {v4, p0, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$25;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;Landroid/content/Context;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1348
    :cond_27
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    add-long/2addr v3, p1

    .line 1349
    const/4 p1, 0x0

    .line 1350
    :goto_2d
    iget-boolean p2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z

    if-nez p2, :cond_4c

    if-nez p1, :cond_4c

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    cmp-long p2, v5, v3

    if-gez p2, :cond_4c

    .line 1352
    const-wide/16 p1, 0x1c2

    :try_start_3d
    invoke-static {p1, p2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_40
    .catchall {:try_start_3d .. :try_end_40} :catchall_41

    .line 1354
    goto :goto_42

    .line 1353
    :catchall_41
    move-exception p1

    .line 1355
    :goto_42
    iget-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z

    if-eqz p1, :cond_47

    return v2

    .line 1356
    :cond_47
    invoke-static {}, Lde/telekom/epub/ui/manga/RakuClient;->ping()Z

    move-result p1

    goto :goto_2d

    .line 1358
    :cond_4c
    if-nez p1, :cond_5a

    iget-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z

    if-nez p1, :cond_59

    invoke-static {}, Lde/telekom/epub/ui/manga/RakuClient;->ping()Z

    move-result p1

    if-eqz p1, :cond_59

    goto :goto_5a

    :cond_59
    const/4 v1, 0x0

    :cond_5a
    :goto_5a
    return v1
.end method

.method private getLightBrightness()I
    .registers 5

    .line 618
    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Class;

    const-class v2, Landroid/content/Context;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p0, v0, v3

    const-string v2, "getCurrentBrightness"

    invoke-direct {p0, v2, v1, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lightCall(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 619
    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_1d

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_21

    :cond_1d
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lightBrightnessMin()I

    move-result v0

    :goto_21
    return v0
.end method

.method private handleChapterEnd()V
    .registers 3

    .line 1362
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z

    if-nez v0, :cond_3b

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->chapterSwitching:Z

    if-nez v0, :cond_3b

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downloadingNext:Z

    if-eqz v0, :cond_d

    goto :goto_3b

    .line 1363
    :cond_d
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextLocalFile:Ljava/io/File;

    if-eqz v0, :cond_1e

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 1364
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextLocalFile:Ljava/io/File;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->switchToChapter(Ljava/io/File;Z)V

    .line 1365
    return-void

    .line 1367
    :cond_1e
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextLocalFile:Ljava/io/File;

    if-eqz v0, :cond_2c

    .line 1368
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextLocalFile:Ljava/io/File;

    .line 1369
    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextOnline:Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;

    .line 1370
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextChecked:Z

    .line 1371
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextFailed:Z

    .line 1373
    :cond_2c
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextChecked:Z

    if-nez v0, :cond_37

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextLoading:Z

    if-nez v0, :cond_37

    .line 1374
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->resolveOnlineNextIfPossible()Z

    .line 1376
    :cond_37
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateNextDownloadButton()V

    .line 1377
    return-void

    .line 1362
    :cond_3b
    :goto_3b
    return-void
.end method

.method private handleTouch(Landroid/view/MotionEvent;)Z
    .registers 2

    .line 1057
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->handleTouchInternal(Landroid/view/MotionEvent;)V

    .line 1058
    const/4 p1, 0x1

    return p1
.end method

.method private handleTouchInternal(Landroid/view/MotionEvent;)V
    .registers 13

    .line 974
    if-nez p1, :cond_3

    return-void

    .line 975
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 976
    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsVisible:Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_18b

    iget-boolean v4, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationVisible:Z

    if-eqz v4, :cond_13

    goto/16 :goto_18b

    .line 983
    :cond_13
    const/high16 v1, 0x42800000    # 64.0f

    invoke-static {p0, v1}, Lde/telekom/epub/ui/manga/MangaUi;->px(Landroid/content/Context;F)I

    move-result v1

    .line 984
    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    const v5, 0x3dcccccd    # 0.1f

    if-eqz v4, :cond_34

    invoke-virtual {v4}, Lde/telekom/epub/ui/manga/MangaReaderView;->getHeight()I

    move-result v4

    if-lez v4, :cond_34

    .line 985
    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    invoke-virtual {v4}, Lde/telekom/epub/ui/manga/MangaReaderView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float v4, v4, v5

    float-to-int v4, v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 987
    :cond_34
    const/high16 v4, 0x42400000    # 48.0f

    invoke-static {p0, v4}, Lde/telekom/epub/ui/manga/MangaUi;->px(Landroid/content/Context;F)I

    move-result v4

    const/16 v6, 0x3c

    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 988
    if-nez v0, :cond_51

    .line 989
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downX:F

    .line 990
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downY:F

    .line 991
    iput-boolean v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pullFired:Z

    .line 992
    return-void

    .line 994
    :cond_51
    const/4 v6, 0x2

    const/high16 v7, 0x3fc00000    # 1.5f

    if-ne v0, v6, :cond_86

    .line 995
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downX:F

    sub-float/2addr v0, v2

    .line 996
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downY:F

    sub-float/2addr p1, v2

    .line 997
    iget-boolean v5, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pullFired:Z

    if-nez v5, :cond_85

    int-to-float v1, v1

    cmpg-float v1, v2, v1

    if-gtz v1, :cond_85

    int-to-float v1, v4

    cmpl-float v1, p1, v1

    if-lez v1, :cond_85

    .line 998
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    mul-float v0, v0, v7

    cmpl-float p1, p1, v0

    if-lez p1, :cond_85

    .line 999
    iput-boolean v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pullFired:Z

    .line 1000
    invoke-direct {p0, v3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setBarVisible(Z)V

    .line 1002
    :cond_85
    return-void

    .line 1004
    :cond_86
    const/4 v6, 0x3

    if-ne v0, v6, :cond_8c

    .line 1005
    iput-boolean v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pullFired:Z

    .line 1006
    return-void

    .line 1008
    :cond_8c
    if-eq v0, v3, :cond_8f

    return-void

    .line 1009
    :cond_8f
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pullFired:Z

    if-eqz v0, :cond_96

    .line 1010
    iput-boolean v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pullFired:Z

    .line 1011
    return-void

    .line 1013
    :cond_96
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v6, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downX:F

    sub-float/2addr v0, v6

    .line 1014
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    iget v8, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downY:F

    sub-float/2addr v6, v8

    .line 1017
    int-to-float v1, v1

    cmpg-float v1, v8, v1

    if-gtz v1, :cond_c0

    int-to-float v1, v4

    cmpl-float v1, v6, v1

    if-lez v1, :cond_c0

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v4

    mul-float v4, v4, v7

    cmpl-float v1, v1, v4

    if-lez v1, :cond_c0

    .line 1018
    invoke-direct {p0, v3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setBarVisible(Z)V

    .line 1019
    return-void

    .line 1021
    :cond_c0
    const/high16 v1, 0x42600000    # 56.0f

    invoke-static {p0, v1}, Lde/telekom/epub/ui/manga/MangaUi;->px(Landroid/content/Context;F)I

    move-result v1

    const/16 v4, 0x46

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 1022
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v4

    int-to-float v1, v1

    const/4 v8, 0x0

    const/4 v9, -0x1

    cmpl-float v4, v4, v1

    if-lez v4, :cond_fb

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v4

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v10

    mul-float v10, v10, v7

    cmpl-float v4, v4, v10

    if-lez v4, :cond_fb

    .line 1023
    iget-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    if-eqz p1, :cond_ea

    return-void

    .line 1024
    :cond_ea
    iget-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->barVisible:Z

    if-eqz p1, :cond_f1

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setBarVisible(Z)V

    .line 1025
    :cond_f1
    cmpg-float p1, v0, v8

    if-gez p1, :cond_f6

    goto :goto_f7

    :cond_f6
    const/4 v3, -0x1

    :goto_f7
    invoke-direct {p0, v3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->turn(I)V

    .line 1026
    return-void

    .line 1028
    :cond_fb
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpl-float v4, v4, v1

    if-lez v4, :cond_126

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v4

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v10

    mul-float v10, v10, v7

    cmpl-float v4, v4, v10

    if-lez v4, :cond_126

    .line 1029
    iget-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->barVisible:Z

    if-eqz p1, :cond_118

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setBarVisible(Z)V

    .line 1030
    :cond_118
    iget-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->swipeScroll:Z

    if-eqz p1, :cond_125

    cmpg-float p1, v6, v8

    if-gez p1, :cond_121

    goto :goto_122

    :cond_121
    const/4 v3, -0x1

    :goto_122
    invoke-direct {p0, v3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollStep(I)V

    .line 1031
    :cond_125
    return-void

    .line 1033
    :cond_126
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_18a

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_18a

    .line 1034
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->barVisible:Z

    if-eqz v0, :cond_13e

    .line 1035
    invoke-direct {p0, v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setBarVisible(Z)V

    .line 1036
    return-void

    .line 1038
    :cond_13e
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    if-nez v0, :cond_143

    return-void

    .line 1039
    :cond_143
    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaReaderView;->getWidth()I

    move-result v0

    .line 1040
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/manga/MangaReaderView;->getHeight()I

    move-result v1

    .line 1041
    if-lez v0, :cond_189

    if-gtz v1, :cond_152

    goto :goto_189

    .line 1042
    :cond_152
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    int-to-float v0, v0

    div-float/2addr v2, v0

    .line 1043
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    int-to-float v0, v1

    div-float/2addr p1, v0

    .line 1044
    cmpg-float v0, p1, v5

    if-gez v0, :cond_166

    .line 1045
    invoke-direct {p0, v9}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollStep(I)V

    goto :goto_18a

    .line 1046
    :cond_166
    const v0, 0x3f666666    # 0.9f

    cmpl-float p1, p1, v0

    if-lez p1, :cond_171

    .line 1047
    invoke-direct {p0, v3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollStep(I)V

    goto :goto_18a

    .line 1048
    :cond_171
    cmpg-float p1, v2, v5

    if-gez p1, :cond_17d

    .line 1049
    iget-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    if-nez p1, :cond_18a

    invoke-direct {p0, v9}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->turn(I)V

    goto :goto_18a

    .line 1050
    :cond_17d
    cmpl-float p1, v2, v0

    if-lez p1, :cond_18a

    .line 1051
    iget-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    if-nez p1, :cond_18a

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->turn(I)V

    goto :goto_18a

    .line 1041
    :cond_189
    :goto_189
    return-void

    .line 1054
    :cond_18a
    :goto_18a
    return-void

    .line 977
    :cond_18b
    :goto_18b
    if-ne v0, v3, :cond_199

    .line 978
    if-eqz v1, :cond_192

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setControlsVisible(Z)V

    .line 979
    :cond_192
    iget-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationVisible:Z

    if-eqz p1, :cond_199

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setIlluminationVisible(Z)V

    .line 981
    :cond_199
    return-void
.end method

.method private inDesired(III)Z
    .registers 7

    .line 825
    const/4 v0, 0x0

    if-gez p2, :cond_4

    return v0

    .line 826
    :cond_4
    const/4 v1, 0x1

    if-ne p1, p2, :cond_8

    return v1

    .line 827
    :cond_8
    if-le p3, p2, :cond_d

    if-ne p1, p3, :cond_d

    return v1

    .line 828
    :cond_d
    add-int/lit8 v2, p3, 0x1

    if-ne p1, v2, :cond_12

    return v1

    .line 829
    :cond_12
    if-lez p2, :cond_1a

    if-gt p3, p2, :cond_1a

    sub-int/2addr p2, v1

    if-ne p1, p2, :cond_1a

    return v1

    .line 830
    :cond_1a
    return v0
.end method

.method private isAtChapterEnd()Z
    .registers 5

    .line 1380
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->total:I

    const/4 v1, 0x0

    if-lez v0, :cond_2a

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->archive:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    if-nez v2, :cond_a

    goto :goto_2a

    .line 1381
    :cond_a
    iget-boolean v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_23

    .line 1382
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    if-nez v0, :cond_14

    return v1

    .line 1383
    :cond_14
    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaReaderView;->isAtBottom()Z

    move-result v0

    if-eqz v0, :cond_22

    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lastDesiredBottom:I

    iget v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->total:I

    sub-int/2addr v2, v3

    if-lt v0, v2, :cond_22

    const/4 v1, 0x1

    :cond_22
    return v1

    .line 1385
    :cond_23
    iget v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    sub-int/2addr v0, v3

    if-lt v2, v0, :cond_29

    const/4 v1, 0x1

    :cond_29
    return v1

    .line 1380
    :cond_2a
    :goto_2a
    return v1
.end method

.method private isLightEnabled()Z
    .registers 5

    .line 599
    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Class;

    const-class v2, Landroid/content/Context;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p0, v0, v3

    const-string v2, "isFrontLightEnabled"

    invoke-direct {p0, v2, v1, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lightCall(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 600
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private lightBrightnessMax()I
    .registers 4

    .line 613
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    new-array v0, v0, [Ljava/lang/Object;

    const-string v2, "getBrightnessMaxValue"

    invoke-direct {p0, v2, v1, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lightCall(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 614
    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_16

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_18

    :cond_16
    const/16 v0, 0x64

    :goto_18
    return v0
.end method

.method private lightBrightnessMin()I
    .registers 5

    .line 608
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    new-array v2, v0, [Ljava/lang/Object;

    const-string v3, "getBrightnessMinValue"

    invoke-direct {p0, v3, v1, v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lightCall(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 609
    instance-of v2, v1, Ljava/lang/Integer;

    if-eqz v2, :cond_15

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :cond_15
    return v0
.end method

.method private varargs lightCall(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 590
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "de.telekom.epub.ui.lightSettings.LightSettingsController"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 591
    invoke-virtual {v1, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    invoke-virtual {p2, v0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_10

    return-object p1

    .line 592
    :catchall_10
    move-exception p2

    .line 593
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "light call failed: "

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "TOLINO_MANGA"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 594
    return-object v0
.end method

.method private loadPage(I)V
    .registers 6

    .line 1106
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->archive:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    .line 1107
    if-nez v0, :cond_5

    return-void

    .line 1108
    :cond_5
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->gen:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->gen:I

    .line 1109
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lde/telekom/epub/ui/manga/MangaReaderActivity$22;

    invoke-direct {v3, p0, v1, v0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity$22;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;ILde/telekom/epub/ui/manga/MangaPages$Archive;I)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1132
    return-void
.end method

.method private loadPrefs()V
    .registers 7

    .line 342
    const-string v0, "tolino_manga_reader"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 343
    const-string v2, "swipe_scroll"

    const/4 v3, 0x1

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->swipeScroll:Z

    .line 344
    const-string v2, "scroll_percent"

    const/16 v4, 0x50

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    const/16 v4, 0xa

    const/16 v5, 0x64

    invoke-static {v2, v4, v5}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->clampInt(III)I

    move-result v2

    iput v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollPercent:I

    .line 345
    const-string v2, "continuous"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    .line 346
    const-string v2, "zoom_percent"

    invoke-interface {v0, v2, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    const/16 v3, 0x32

    invoke-static {v2, v3, v5}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->clampInt(III)I

    move-result v2

    iput v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I

    .line 347
    const-string v2, "dark_mode"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->darkMode:Z

    .line 348
    const-string v2, "contrast_index"

    const/16 v3, 0xf

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/16 v2, 0x38

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->clampInt(III)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->contrastIndex:I

    .line 349
    return-void
.end method

.method private onContinuousVisible(II)V
    .registers 4

    .line 834
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    if-eqz v0, :cond_1c

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z

    if-nez v0, :cond_1c

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->syncBusy:Z

    if-eqz v0, :cond_d

    goto :goto_1c

    .line 835
    :cond_d
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    if-eq p1, v0, :cond_15

    .line 836
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setCurrentPage(IZ)V

    .line 838
    :cond_15
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->syncContinuous(II)V

    .line 839
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateNextDownloadButton()V

    .line 840
    return-void

    .line 834
    :cond_1c
    :goto_1c
    return-void
.end method

.method private onDownloadNextClick()V
    .registers 3

    .line 1447
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z

    if-nez v0, :cond_42

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->chapterSwitching:Z

    if-nez v0, :cond_42

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downloadingNext:Z

    if-eqz v0, :cond_d

    goto :goto_42

    .line 1448
    :cond_d
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextLocalFile:Ljava/io/File;

    const/4 v1, 0x1

    if-eqz v0, :cond_1e

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 1449
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextLocalFile:Ljava/io/File;

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->switchToChapter(Ljava/io/File;Z)V

    .line 1450
    return-void

    .line 1452
    :cond_1e
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextOnline:Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;

    if-nez v0, :cond_3e

    .line 1453
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pendingDownloadAfterResolve:Z

    .line 1454
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadError:Ljava/lang/String;

    .line 1455
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->resolveOnlineNextIfPossible()Z

    move-result v0

    if-nez v0, :cond_3d

    .line 1456
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextLoading:Z

    if-nez v0, :cond_3d

    .line 1457
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pendingDownloadAfterResolve:Z

    .line 1458
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextFailed:Z

    .line 1459
    const-string v0, "Next episode unavailable"

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadError:Ljava/lang/String;

    .line 1460
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateNextDownloadButton()V

    .line 1463
    :cond_3d
    return-void

    .line 1465
    :cond_3e
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->startNextDownload()V

    .line 1466
    return-void

    .line 1447
    :cond_42
    :goto_42
    return-void
.end method

.method private openVolume(I)V
    .registers 4

    .line 919
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 920
    const-string v1, ".cbr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 921
    const-string p1, "CBR (RAR) archives are not supported by the manga reader yet."

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->showStatus(Ljava/lang/String;)V

    .line 922
    return-void

    .line 924
    :cond_1a
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$21;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity$21;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 971
    return-void
.end method

.method private static parseJobId(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 1660
    const-string v0, "\""

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Lorg/json/JSONArray;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, "]"

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 1661
    const-string p0, ""

    const/4 v3, 0x0

    invoke-virtual {v2, v3, p0}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1662
    if-nez p0, :cond_2b

    return-object v1

    .line 1663
    :cond_2b
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 1664
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4c

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4c

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x2

    if-lt v0, v2, :cond_4c

    .line 1665
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0
    :try_end_4c
    .catchall {:try_start_3 .. :try_end_4c} :catchall_4d

    .line 1667
    :cond_4c
    return-object p0

    .line 1668
    :catchall_4d
    move-exception p0

    .line 1669
    return-object v1
.end method

.method private percentToBrightness(I)I
    .registers 4

    .line 627
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lightBrightnessMin()I

    move-result v0

    .line 628
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lightBrightnessMax()I

    move-result v1

    .line 629
    sub-int/2addr v1, v0

    mul-int v1, v1, p1

    int-to-float p1, v1

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    add-int/2addr v0, p1

    return v0
.end method

.method private postNextDownloadPct(II)V
    .registers 5

    .line 1486
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->main:Landroid/os/Handler;

    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$27;

    invoke-direct {v1, p0, p1, p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity$27;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;II)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1495
    return-void
.end method

.method private prefetch(I)V
    .registers 6

    .line 1135
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    if-eqz v0, :cond_5

    return-void

    .line 1136
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->archive:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    .line 1137
    if-eqz v0, :cond_31

    if-ltz p1, :cond_31

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->total:I

    if-lt p1, v1, :cond_10

    goto :goto_31

    .line 1138
    :cond_10
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->cache:Landroid/util/LruCache;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1d

    return-void

    .line 1139
    :cond_1d
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->prefetching:I

    if-ltz v1, :cond_22

    return-void

    .line 1140
    :cond_22
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->prefetching:I

    .line 1141
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->gen:I

    .line 1142
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;

    invoke-direct {v3, p0, v1, p1, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;IILde/telekom/epub/ui/manga/MangaPages$Archive;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1173
    return-void

    .line 1137
    :cond_31
    :goto_31
    return-void
.end method

.method private recycleCacheRemaining()V
    .registers 4

    .line 777
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->cache:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->snapshot()Ljava/util/Map;

    move-result-object v0

    .line 778
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    .line 779
    if-eqz v1, :cond_25

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_25

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_25
    .catchall {:try_start_0 .. :try_end_25} :catchall_26

    .line 780
    :cond_25
    goto :goto_e

    .line 781
    :catchall_26
    move-exception v0

    :cond_27
    nop

    .line 782
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->cache:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    .line 783
    return-void
.end method

.method private registerStatus()V
    .registers 4

    .line 266
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_5

    return-void

    .line 267
    :cond_5
    new-instance v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$5;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$5;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 274
    :try_start_c
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 275
    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 276
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 277
    const-string v1, "android.net.wifi.RSSI_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 278
    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 279
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_2a
    .catchall {:try_start_c .. :try_end_2a} :catchall_2b

    .line 282
    goto :goto_44

    .line 280
    :catchall_2b
    move-exception v0

    .line 281
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "status receiver failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_MANGA"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 283
    :goto_44
    return-void
.end method

.method private requestIfMissing(I)V
    .registers 4

    .line 869
    if-ltz p1, :cond_21

    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->total:I

    if-lt p1, v0, :cond_7

    goto :goto_21

    .line 870
    :cond_7
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 871
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    return-void

    .line 872
    :cond_14
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPending:Ljava/util/HashSet;

    invoke-virtual {v1, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    return-void

    .line 873
    :cond_1d
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->requestStripPage(I)V

    .line 874
    return-void

    .line 869
    :cond_21
    :goto_21
    return-void
.end method

.method private requestStripPage(I)V
    .registers 5

    .line 877
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->archive:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    if-nez v0, :cond_5

    return-void

    .line 878
    :cond_5
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 879
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPending:Ljava/util/HashSet;

    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 880
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripEpoch:I

    .line 881
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lde/telekom/epub/ui/manga/MangaReaderActivity$20;

    invoke-direct {v2, p0, p1, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$20;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;II)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 916
    return-void
.end method

.method private resetNextChapterState()V
    .registers 3

    .line 1240
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextGen:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextGen:I

    .line 1241
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->file:Ljava/io/File;

    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaStore;->nextChapterFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextLocalFile:Ljava/io/File;

    .line 1242
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextOnline:Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;

    .line 1243
    const/4 v1, 0x0

    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextLoading:Z

    .line 1244
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextChecked:Z

    .line 1245
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextFailed:Z

    .line 1246
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pendingDownloadAfterResolve:Z

    .line 1247
    const/4 v1, -0x1

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadPct:I

    .line 1248
    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadError:Ljava/lang/String;

    .line 1249
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateNextDownloadButton()V

    .line 1250
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->resolveOnlineNextIfPossible()Z

    .line 1251
    return-void
.end method

.method private resolveOnlineNextIfPossible()Z
    .registers 6

    .line 1254
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z

    const/4 v1, 0x0

    if-nez v0, :cond_4d

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->chapterSwitching:Z

    if-nez v0, :cond_4d

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->file:Ljava/io/File;

    if-eqz v0, :cond_4d

    iget-boolean v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextLoading:Z

    if-eqz v2, :cond_12

    goto :goto_4d

    .line 1255
    :cond_12
    nop

    .line 1256
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaStore;->readLibraryInfo(Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

    move-result-object v2

    const/4 v3, 0x1

    if-nez v2, :cond_26

    .line 1257
    iput-boolean v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextChecked:Z

    .line 1258
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextFailed:Z

    .line 1259
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateNextDownloadButton()V

    .line 1260
    return v1

    .line 1262
    :cond_26
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaOnline;->isNetworkConnected(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_34

    .line 1263
    iput-boolean v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextChecked:Z

    .line 1264
    iput-boolean v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextFailed:Z

    .line 1265
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateNextDownloadButton()V

    .line 1266
    return v1

    .line 1268
    :cond_34
    iget v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextGen:I

    add-int/2addr v2, v3

    iput v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextGen:I

    .line 1269
    iput-boolean v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextLoading:Z

    .line 1270
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextChecked:Z

    .line 1271
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextFailed:Z

    .line 1272
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateNextDownloadButton()V

    .line 1273
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downloadWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v4, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;

    invoke-direct {v4, p0, v2, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;ILjava/io/File;)V

    invoke-interface {v1, v4}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1329
    return v3

    .line 1254
    :cond_4d
    :goto_4d
    return v1
.end method

.method private runNextDownload(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;I)V
    .registers 26

    .line 1498
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    const-string v5, "type"

    const-string v6, "Download failed"

    const-string v7, ""

    .line 1499
    nop

    .line 1500
    nop

    .line 1502
    const-wide/16 v8, 0x7530

    :try_start_12
    invoke-direct {v1, v8, v9}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->ensureRakuBridge(J)Z

    move-result v0

    if-nez v0, :cond_20

    .line 1503
    const-string v0, "Online engine unavailable"

    move-object/from16 v19, v6

    const/4 v9, 0x0

    const/4 v12, 0x0

    goto/16 :goto_1d5

    .line 1505
    :cond_20
    invoke-static {}, Lde/telekom/epub/ui/manga/RakuClient;->downloadDir()Ljava/lang/String;

    move-result-object v8

    .line 1506
    iget-object v0, v3, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->sourceId:Ljava/lang/String;

    iget-object v9, v3, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->mangaId:Ljava/lang/String;

    iget-object v12, v3, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->chapterId:Ljava/lang/String;

    invoke-static {v8, v0, v9, v12}, Lde/telekom/epub/ui/manga/RakuClient;->chapterPath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9
    :try_end_2e
    .catchall {:try_start_12 .. :try_end_2e} :catchall_1e9

    .line 1507
    if-eqz v9, :cond_42

    :try_start_30
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_3c

    goto :goto_42

    :cond_3c
    move-object/from16 v19, v6

    const/4 v0, 0x0

    const/4 v12, 0x0

    goto/16 :goto_1d5

    .line 1508
    :cond_42
    :goto_42
    iget-object v0, v3, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->sourceId:Ljava/lang/String;

    iget-object v12, v3, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->mangaId:Ljava/lang/String;

    iget-object v13, v3, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->chapterId:Ljava/lang/String;

    invoke-static {v0, v12, v13}, Lde/telekom/epub/ui/manga/RakuClient;->createDownloadJob(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object v0

    .line 1510
    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->ok()Z

    move-result v12

    if-nez v12, :cond_6e

    .line 1511
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Could not start download: "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->message()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v19, v6

    const/4 v12, 0x0

    goto/16 :goto_1d5

    .line 1513
    :cond_6e
    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuClient$Resp;->body:Ljava/lang/String;

    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->parseJobId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12
    :try_end_74
    .catchall {:try_start_30 .. :try_end_74} :catchall_1e5

    .line 1514
    if-eqz v12, :cond_1d1

    :try_start_76
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_80

    move-object/from16 v19, v6

    goto/16 :goto_1d3

    .line 1517
    :cond_80
    iput-object v12, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity;->activeNextJobId:Ljava/lang/String;

    .line 1518
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    const-wide/32 v15, 0x3a980

    add-long/2addr v13, v15

    .line 1519
    const/4 v0, 0x0

    .line 1520
    :goto_8b
    iget-boolean v11, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z

    if-nez v11, :cond_195

    iget v11, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downloadGen:I

    if-ne v4, v11, :cond_195

    .line 1521
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v17

    cmp-long v11, v17, v13

    if-gez v11, :cond_192

    .line 1522
    invoke-static {v12}, Lde/telekom/epub/ui/manga/RakuClient;->job(Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object v11

    .line 1523
    invoke-virtual {v11}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->ok()Z

    move-result v17

    if-nez v17, :cond_d1

    .line 1524
    iget-object v15, v3, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->sourceId:Ljava/lang/String;

    iget-object v10, v3, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->mangaId:Ljava/lang/String;
    :try_end_a9
    .catchall {:try_start_76 .. :try_end_a9} :catchall_1cd

    move-object/from16 v19, v6

    :try_start_ab
    iget-object v6, v3, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->chapterId:Ljava/lang/String;

    invoke-static {v8, v15, v10, v6}, Lde/telekom/epub/ui/manga/RakuClient;->chapterPath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1526
    if-eqz v6, :cond_b9

    .line 1527
    nop

    .line 1528
    nop

    .line 1529
    move-object v9, v6

    const/4 v0, 0x0

    goto/16 :goto_198

    .line 1531
    :cond_b9
    const/4 v6, 0x1

    add-int/lit8 v10, v0, 0x1

    .line 1532
    const/4 v0, 0x3

    if-lt v10, v0, :cond_c5

    .line 1533
    invoke-virtual {v11}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->message()Ljava/lang/String;

    move-result-object v0
    :try_end_c3
    .catchall {:try_start_ab .. :try_end_c3} :catchall_1e3

    .line 1534
    goto/16 :goto_198

    .line 1537
    :cond_c5
    const-wide/16 v20, 0x190

    :try_start_c7
    invoke-static/range {v20 .. v21}, Ljava/lang/Thread;->sleep(J)V
    :try_end_ca
    .catchall {:try_start_c7 .. :try_end_ca} :catchall_cb

    .line 1539
    goto :goto_cd

    .line 1538
    :catchall_cb
    move-exception v0

    .line 1540
    nop

    .line 1520
    :goto_cd
    move v0, v10

    move-object/from16 v6, v19

    goto :goto_8b

    .line 1542
    :cond_d1
    move-object/from16 v19, v6

    .line 1543
    :try_start_d3
    invoke-virtual {v11}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->obj()Lorg/json/JSONObject;

    move-result-object v0

    .line 1544
    if-nez v0, :cond_dd

    .line 1545
    const-string v0, "Invalid download reply"

    .line 1546
    goto/16 :goto_198

    .line 1548
    :cond_dd
    invoke-virtual {v0, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1549
    const-string v10, "COMPLETED"

    invoke-virtual {v10, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_e7
    .catchall {:try_start_d3 .. :try_end_e7} :catchall_1e3

    const-string v11, "data"

    if-eqz v10, :cond_126

    .line 1550
    :try_start_eb
    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 1551
    if-eqz v0, :cond_103

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-lez v5, :cond_103

    const/4 v5, 0x0

    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->isNull(I)Z

    move-result v6

    if-nez v6, :cond_103

    .line 1552
    invoke-virtual {v0, v5, v7}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v9, v0

    .line 1554
    :cond_103
    if-eqz v9, :cond_10b

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_116

    .line 1555
    :cond_10b
    iget-object v0, v3, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->sourceId:Ljava/lang/String;

    iget-object v5, v3, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->mangaId:Ljava/lang/String;

    iget-object v6, v3, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->chapterId:Ljava/lang/String;

    invoke-static {v8, v0, v5, v6}, Lde/telekom/epub/ui/manga/RakuClient;->chapterPath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v9, v0

    .line 1558
    :cond_116
    if-eqz v9, :cond_122

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_11f

    goto :goto_122

    :cond_11f
    const/4 v0, 0x0

    goto/16 :goto_198

    .line 1559
    :cond_122
    :goto_122
    const-string v0, "No file path returned"

    goto/16 :goto_198

    .line 1563
    :cond_126
    const-string v10, "ERROR"

    invoke-virtual {v10, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_145

    .line 1564
    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 1565
    if-eqz v0, :cond_13a

    const-string v5, "message"

    invoke-static {v0, v5, v7}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1566
    :cond_13a
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_141

    goto :goto_143

    :cond_141
    move-object/from16 v7, v19

    .line 1567
    :goto_143
    move-object v0, v7

    goto :goto_198

    .line 1569
    :cond_145
    const-string v10, "PENDING"

    invoke-virtual {v10, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_185

    .line 1570
    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 1571
    if-eqz v0, :cond_183

    const-string v6, "DOWNLOADING"

    invoke-virtual {v0, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_183

    .line 1572
    const-string v6, "processed"

    const/4 v10, 0x0

    invoke-virtual {v0, v6, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    .line 1573
    const-string v11, "total"

    invoke-virtual {v0, v11, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 1574
    if-lez v0, :cond_17d

    .line 1575
    const/16 v10, 0x64

    mul-int/lit8 v6, v6, 0x64

    div-int/2addr v6, v0

    invoke-static {v10, v6}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v6, 0x0

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_17f

    .line 1576
    :cond_17d
    const/4 v6, 0x0

    const/4 v0, -0x1

    .line 1577
    :goto_17f
    invoke-direct {v1, v4, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->postNextDownloadPct(II)V
    :try_end_182
    .catchall {:try_start_eb .. :try_end_182} :catchall_1e3

    goto :goto_186

    .line 1571
    :cond_183
    const/4 v6, 0x0

    goto :goto_186

    .line 1569
    :cond_185
    const/4 v6, 0x0

    .line 1581
    :goto_186
    const-wide/16 v10, 0x258

    :try_start_188
    invoke-static {v10, v11}, Ljava/lang/Thread;->sleep(J)V
    :try_end_18b
    .catchall {:try_start_188 .. :try_end_18b} :catchall_18c

    .line 1583
    goto :goto_18d

    .line 1582
    :catchall_18c
    move-exception v0

    .line 1584
    :goto_18d
    move-object/from16 v6, v19

    const/4 v0, 0x0

    goto/16 :goto_8b

    .line 1521
    :cond_192
    move-object/from16 v19, v6

    goto :goto_197

    .line 1520
    :cond_195
    move-object/from16 v19, v6

    .line 1585
    :goto_197
    const/4 v0, 0x0

    :goto_198
    const/4 v5, 0x0

    :try_start_199
    iput-object v5, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity;->activeNextJobId:Ljava/lang/String;

    .line 1586
    iget-boolean v5, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z

    if-nez v5, :cond_1bc

    iget v5, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downloadGen:I

    if-eq v4, v5, :cond_1a4

    goto :goto_1bc

    .line 1590
    :cond_1a4
    if-nez v0, :cond_1d5

    if-eqz v9, :cond_1b9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :cond_1b9

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1591
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v5

    if-nez v5, :cond_1d5

    .line 1592
    :cond_1b9
    move-object/from16 v0, v19

    goto :goto_1d5

    .line 1587
    :cond_1bc
    :goto_1bc
    invoke-static {v12}, Lde/telekom/epub/ui/manga/RakuClient;->cancelJob(Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;
    :try_end_1bf
    .catchall {:try_start_199 .. :try_end_1bf} :catchall_1e3

    .line 1601
    if-eqz v12, :cond_1cc

    iget-object v0, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity;->activeNextJobId:Ljava/lang/String;

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1cc

    const/4 v2, 0x0

    iput-object v2, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity;->activeNextJobId:Ljava/lang/String;

    .line 1588
    :cond_1cc
    return-void

    .line 1598
    :catchall_1cd
    move-exception v0

    move-object/from16 v19, v6

    goto :goto_1ee

    .line 1514
    :cond_1d1
    move-object/from16 v19, v6

    .line 1515
    :goto_1d3
    :try_start_1d3
    const-string v0, "Could not start download"
    :try_end_1d5
    .catchall {:try_start_1d3 .. :try_end_1d5} :catchall_1e3

    .line 1601
    :cond_1d5
    :goto_1d5
    if-eqz v12, :cond_208

    iget-object v5, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity;->activeNextJobId:Ljava/lang/String;

    invoke-virtual {v12, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_208

    :goto_1df
    const/4 v5, 0x0

    iput-object v5, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity;->activeNextJobId:Ljava/lang/String;

    goto :goto_208

    .line 1598
    :catchall_1e3
    move-exception v0

    goto :goto_1ee

    :catchall_1e5
    move-exception v0

    move-object/from16 v19, v6

    goto :goto_1ed

    :catchall_1e9
    move-exception v0

    move-object/from16 v19, v6

    const/4 v9, 0x0

    :goto_1ed
    const/4 v12, 0x0

    .line 1599
    :goto_1ee
    :try_start_1ee
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_1f9

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1fd

    :cond_1f9
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0
    :try_end_1fd
    .catchall {:try_start_1ee .. :try_end_1fd} :catchall_2be

    .line 1601
    :goto_1fd
    if-eqz v12, :cond_208

    iget-object v5, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity;->activeNextJobId:Ljava/lang/String;

    invoke-virtual {v12, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_208

    goto :goto_1df

    .line 1603
    :cond_208
    :goto_208
    iget-boolean v5, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z

    if-nez v5, :cond_2bd

    iget v5, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downloadGen:I

    if-eq v4, v5, :cond_212

    goto/16 :goto_2bd

    .line 1604
    :cond_212
    const-string v5, "TOLINO_MANGA"

    if-eqz v9, :cond_296

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v6

    if-eqz v6, :cond_296

    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v6

    if-nez v6, :cond_228

    goto :goto_296

    .line 1619
    :cond_228
    nop

    .line 1621
    :try_start_229
    iget-object v0, v3, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->mangaTitle:Ljava/lang/String;

    iget-object v6, v3, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->chapterTitle:Ljava/lang/String;

    .line 1622
    invoke-static {v0, v6, v9}, Lde/telekom/epub/ui/manga/MangaStore;->chapterTarget(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1621
    invoke-static {v2, v0, v6}, Lde/telekom/epub/ui/manga/MangaStore;->linkOnlineChapter(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)V

    .line 1624
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v6, v3, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->mangaTitle:Ljava/lang/String;

    iget-object v7, v3, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->chapterTitle:Ljava/lang/String;

    invoke-static {v0, v6, v7}, Lde/telekom/epub/ui/manga/MangaStore;->importChapter(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v6
    :try_end_246
    .catchall {:try_start_229 .. :try_end_246} :catchall_25c

    .line 1625
    if-eqz v6, :cond_25b

    .line 1626
    :try_start_248
    iget-wide v7, v3, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->chapterNumber:D

    invoke-static {v6, v7, v8}, Lde/telekom/epub/ui/manga/AniListSync;->rememberChapterNumber(Ljava/io/File;D)V

    .line 1627
    iget-object v0, v3, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->mangaTitle:Ljava/lang/String;

    iget-object v7, v3, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->sourceId:Ljava/lang/String;

    iget-object v8, v3, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->mangaId:Ljava/lang/String;

    const/4 v9, 0x0

    invoke-static {v2, v0, v7, v8, v9}, Lde/telekom/epub/ui/manga/MangaStore;->saveLibraryEntry(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_257
    .catchall {:try_start_248 .. :try_end_257} :catchall_258

    goto :goto_25b

    .line 1630
    :catchall_258
    move-exception v0

    move-object v11, v6

    goto :goto_25e

    .line 1632
    :cond_25b
    :goto_25b
    goto :goto_275

    .line 1630
    :catchall_25c
    move-exception v0

    const/4 v11, 0x0

    .line 1631
    :goto_25e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "next episode import failed: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object v6, v11

    .line 1633
    :goto_275
    nop

    .line 1634
    iget-object v0, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity;->main:Landroid/os/Handler;

    new-instance v2, Lde/telekom/epub/ui/manga/MangaReaderActivity$29;

    invoke-direct {v2, v1, v4, v6}, Lde/telekom/epub/ui/manga/MangaReaderActivity$29;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;ILjava/io/File;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1652
    :try_start_280
    iget-object v0, v3, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->sourceId:Ljava/lang/String;

    iget-object v2, v3, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->mangaId:Ljava/lang/String;

    iget-object v4, v3, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->chapterId:Ljava/lang/String;

    invoke-static {v0, v2, v4}, Lde/telekom/epub/ui/manga/RakuClient;->updateLastRead(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    .line 1653
    iget-object v0, v3, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->sourceId:Ljava/lang/String;

    iget-object v2, v3, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->mangaId:Ljava/lang/String;

    iget-object v3, v3, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->chapterId:Ljava/lang/String;

    const/4 v4, 0x1

    invoke-static {v0, v2, v3, v4}, Lde/telekom/epub/ui/manga/RakuClient;->markChapterRead(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lde/telekom/epub/ui/manga/RakuClient$Resp;
    :try_end_293
    .catchall {:try_start_280 .. :try_end_293} :catchall_294

    .line 1655
    goto :goto_295

    .line 1654
    :catchall_294
    move-exception v0

    .line 1656
    :goto_295
    return-void

    .line 1605
    :cond_296
    :goto_296
    if-nez v0, :cond_29b

    move-object/from16 v6, v19

    goto :goto_29c

    :cond_29b
    move-object v6, v0

    .line 1606
    :goto_29c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "next episode download failed: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1607
    iget-object v0, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity;->main:Landroid/os/Handler;

    new-instance v2, Lde/telekom/epub/ui/manga/MangaReaderActivity$28;

    invoke-direct {v2, v1, v4, v6}, Lde/telekom/epub/ui/manga/MangaReaderActivity$28;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;ILjava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1617
    return-void

    .line 1603
    :cond_2bd
    :goto_2bd
    return-void

    .line 1601
    :catchall_2be
    move-exception v0

    if-eqz v12, :cond_2cc

    iget-object v2, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity;->activeNextJobId:Ljava/lang/String;

    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2cc

    const/4 v2, 0x0

    iput-object v2, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity;->activeNextJobId:Ljava/lang/String;

    .line 1602
    :cond_2cc
    goto :goto_2ce

    :goto_2cd
    throw v0

    :goto_2ce
    goto :goto_2cd
.end method

.method private savePrefs()V
    .registers 4

    .line 352
    const-string v0, "tolino_manga_reader"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->swipeScroll:Z

    .line 353
    const-string v2, "swipe_scroll"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollPercent:I

    .line 354
    const-string v2, "scroll_percent"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    .line 355
    const-string v2, "continuous"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I

    .line 356
    const-string v2, "zoom_percent"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->darkMode:Z

    .line 357
    const-string v2, "dark_mode"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->contrastIndex:I

    .line 358
    const-string v2, "contrast_index"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 359
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 360
    return-void
.end method

.method private scrollPage(I)V
    .registers 5

    .line 1070
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    if-nez v0, :cond_5

    return-void

    .line 1071
    :cond_5
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/manga/MangaReaderView;->scrollBy(I)Z

    move-result v0

    .line 1072
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reader scroll "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-gez p1, :cond_19

    const-string v2, "up"

    goto :goto_1b

    :cond_19
    const-string v2, "down"

    :goto_1b
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " moved="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_MANGA"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1073
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    if-eqz v0, :cond_42

    if-lez p1, :cond_42

    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->isAtChapterEnd()Z

    move-result p1

    if-eqz p1, :cond_42

    .line 1074
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->handleChapterEnd()V

    .line 1075
    return-void

    .line 1077
    :cond_42
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateNextDownloadButton()V

    .line 1078
    return-void
.end method

.method private scrollStep(I)V
    .registers 4

    .line 1062
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    if-nez v0, :cond_5

    return-void

    .line 1063
    :cond_5
    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaReaderView;->getHeight()I

    move-result v0

    .line 1064
    if-gtz v0, :cond_c

    return-void

    .line 1065
    :cond_c
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollPercent:I

    mul-int v0, v0, v1

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1066
    mul-int p1, p1, v0

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollPage(I)V

    .line 1067
    return-void
.end method

.method private setBarVisible(Z)V
    .registers 5

    .line 1081
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->bar:Landroid/view/View;

    if-eqz v0, :cond_20

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->barVisible:Z

    if-ne v1, p1, :cond_9

    goto :goto_20

    .line 1082
    :cond_9
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->barVisible:Z

    .line 1083
    const/4 v1, 0x0

    if-eqz p1, :cond_10

    const/4 v2, 0x0

    goto :goto_12

    :cond_10
    const/16 v2, 0x8

    :goto_12
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1084
    if-eqz p1, :cond_1a

    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateStatusIcons()V

    .line 1085
    :cond_1a
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->rootView:Landroid/view/View;

    invoke-static {p1, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 1086
    return-void

    .line 1081
    :cond_20
    :goto_20
    return-void
.end method

.method private setContinuousEnabled(Z)V
    .registers 7

    .line 786
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 787
    :cond_5
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    .line 788
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->savePrefs()V

    .line 789
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateControlsUi()V

    .line 790
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "controls continuous="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_MANGA"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 791
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    if-nez v0, :cond_2c

    return-void

    .line 792
    :cond_2c
    const/high16 v0, 0x42c80000    # 100.0f

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_6a

    .line 793
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->cache:Landroid/util/LruCache;

    iget v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    .line 794
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->recycleCacheRemaining()V

    .line 795
    if-eqz p1, :cond_51

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v3

    if-nez v3, :cond_51

    .line 796
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    invoke-direct {p0, v0, p1, v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->startContinuous(ILandroid/graphics/Bitmap;Z)V

    goto :goto_69

    .line 798
    :cond_51
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    iget v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I

    int-to-float v3, v3

    div-float/2addr v3, v0

    invoke-virtual {p1, v3}, Lde/telekom/epub/ui/manga/MangaReaderView;->setZoom(F)V

    .line 799
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/manga/MangaReaderView;->setContinuous(Z)V

    .line 800
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/manga/MangaReaderView;->clearStrip()V

    .line 801
    iget p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->loadPage(I)V

    .line 803
    :goto_69
    goto :goto_da

    .line 804
    :cond_6a
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    iget v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    .line 805
    iget v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripEpoch:I

    add-int/2addr v3, v1

    iput v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripEpoch:I

    .line 806
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPending:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->clear()V

    .line 807
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/manga/MangaReaderView;->clearStrip()V

    .line 808
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_91
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Bitmap;

    .line 809
    if-eqz v3, :cond_a8

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4

    if-nez v4, :cond_a8

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 810
    :cond_a8
    goto :goto_91

    .line 811
    :cond_a9
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 812
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/manga/MangaReaderView;->setContinuous(Z)V

    .line 813
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    iget v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I

    int-to-float v3, v3

    div-float/2addr v3, v0

    invoke-virtual {v1, v3}, Lde/telekom/epub/ui/manga/MangaReaderView;->setZoom(F)V

    .line 814
    if-eqz p1, :cond_d5

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_d5

    .line 815
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->cache:Landroid/util/LruCache;

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 816
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    invoke-direct {p0, v0, p1, v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->display(ILandroid/graphics/Bitmap;Z)V

    goto :goto_da

    .line 818
    :cond_d5
    iget p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->loadPage(I)V

    .line 821
    :goto_da
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->rootView:Landroid/view/View;

    invoke-static {p1, v2}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 822
    return-void
.end method

.method private setControlsVisible(Z)V
    .registers 5

    .line 523
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsPanel:Landroid/view/View;

    if-eqz v0, :cond_4c

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsVisible:Z

    if-ne v0, p1, :cond_9

    goto :goto_4c

    .line 524
    :cond_9
    const/4 v0, 0x0

    if-eqz p1, :cond_13

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationVisible:Z

    if-eqz v1, :cond_13

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setIlluminationVisible(Z)V

    .line 525
    :cond_13
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsVisible:Z

    .line 526
    const-string v1, "TOLINO_MANGA"

    if-eqz p1, :cond_2b

    .line 527
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setBarVisible(Z)V

    .line 528
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateControlsUi()V

    .line 529
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsPanel:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 530
    const-string p1, "controls open"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_37

    .line 532
    :cond_2b
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsPanel:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 533
    const-string p1, "controls close"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 535
    :goto_37
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateActiveHeader()V

    .line 536
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsButton:Landroid/view/View;

    if-eqz p1, :cond_46

    .line 537
    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$17;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$17;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 544
    :cond_46
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->rootView:Landroid/view/View;

    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 545
    return-void

    .line 523
    :cond_4c
    :goto_4c
    return-void
.end method

.method private setCurrentPage(IZ)V
    .registers 5

    .line 1215
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    .line 1216
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updatePagePill()V

    .line 1217
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->file:Ljava/io/File;

    const/4 v1, 0x1

    add-int/2addr p1, v1

    invoke-static {p0, v0, p1}, Lde/telekom/epub/ui/manga/MangaStore;->savePage(Landroid/content/Context;Ljava/io/File;I)V

    .line 1218
    if-eqz p2, :cond_15

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSleepCover;->onMangaRead(Landroid/content/Context;)V

    .line 1219
    :cond_15
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->turns:I

    add-int/2addr v0, v1

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->turns:I

    .line 1220
    if-nez p2, :cond_23

    rem-int/lit8 v0, v0, 0x4

    if-nez v0, :cond_21

    goto :goto_23

    :cond_21
    const/4 p2, 0x0

    goto :goto_24

    :cond_23
    :goto_23
    const/4 p2, 0x1

    .line 1221
    :goto_24
    if-eqz p2, :cond_2b

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->rootView:Landroid/view/View;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 1222
    :cond_2b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "reader page="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->total:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " refresh="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "TOLINO_MANGA"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1223
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateNextDownloadButton()V

    .line 1224
    return-void
.end method

.method private setDarkMode(Z)V
    .registers 4

    .line 573
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->darkMode:Z

    .line 574
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->savePrefs()V

    .line 575
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->applyLook()V

    .line 576
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dark mode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TOLINO_MANGA"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 577
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->rootView:Landroid/view/View;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 578
    return-void
.end method

.method private setDividerWidths(III)V
    .registers 5

    .line 716
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->dividerLeft:Landroid/view/View;

    invoke-direct {p0, v0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setViewWidth(Landroid/view/View;I)V

    .line 717
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->dividerGap:Landroid/view/View;

    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setViewWidth(Landroid/view/View;I)V

    .line 718
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->dividerRight:Landroid/view/View;

    invoke-direct {p0, p1, p3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setViewWidth(Landroid/view/View;I)V

    .line 719
    return-void
.end method

.method private setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V
    .registers 4

    .line 331
    const-string v0, "drawable"

    invoke-static {p0, p2, v0}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 332
    if-eqz p2, :cond_b

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 333
    :cond_b
    return-void
.end method

.method private setIlluminationVisible(Z)V
    .registers 5

    .line 548
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationPanel:Landroid/view/View;

    if-eqz v0, :cond_4c

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationVisible:Z

    if-ne v0, p1, :cond_9

    goto :goto_4c

    .line 549
    :cond_9
    const/4 v0, 0x0

    if-eqz p1, :cond_13

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsVisible:Z

    if-eqz v1, :cond_13

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setControlsVisible(Z)V

    .line 550
    :cond_13
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationVisible:Z

    .line 551
    const-string v1, "TOLINO_MANGA"

    if-eqz p1, :cond_2b

    .line 552
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setBarVisible(Z)V

    .line 553
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateIlluminationUi()V

    .line 554
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationPanel:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 555
    const-string p1, "illumination open"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_37

    .line 557
    :cond_2b
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationPanel:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 558
    const-string p1, "illumination close"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 560
    :goto_37
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateActiveHeader()V

    .line 561
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationButton:Landroid/view/View;

    if-eqz p1, :cond_46

    .line 562
    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$18;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$18;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 569
    :cond_46
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->rootView:Landroid/view/View;

    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 570
    return-void

    .line 548
    :cond_4c
    :goto_4c
    return-void
.end method

.method private setLightBrightness(I)V
    .registers 7

    .line 623
    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Class;

    const-class v2, Landroid/content/Context;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p0, v0, v3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v4

    const-string p1, "setFrontLightBrightness"

    invoke-direct {p0, p1, v1, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lightCall(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 624
    return-void
.end method

.method private setLightEnabled(Z)V
    .registers 7

    .line 604
    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Class;

    const-class v2, Landroid/content/Context;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p0, v0, v3

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    aput-object p1, v0, v4

    const-string p1, "setFrontLightEnabled"

    invoke-direct {p0, p1, v1, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lightCall(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 605
    return-void
.end method

.method private setViewWidth(Landroid/view/View;I)V
    .registers 5

    .line 722
    if-nez p1, :cond_3

    return-void

    .line 723
    :cond_3
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 724
    if-nez v0, :cond_a

    return-void

    .line 725
    :cond_a
    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-eq v1, p2, :cond_13

    .line 726
    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 727
    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 729
    :cond_13
    return-void
.end method

.method private setupHeaderDivider()V
    .registers 4

    .line 646
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->borderThickness()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->headerBorder:I

    .line 647
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->divider:Landroid/view/View;

    if-eqz v0, :cond_19

    .line 648
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 649
    if-eqz v0, :cond_19

    .line 650
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->headerBorder:I

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 651
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->divider:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 654
    :cond_19
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->dividerLeft:Landroid/view/View;

    const/high16 v1, -0x1a000000

    if-eqz v0, :cond_22

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 655
    :cond_22
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->dividerRight:Landroid/view/View;

    if-eqz v0, :cond_29

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 656
    :cond_29
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->dividerGap:Landroid/view/View;

    if-eqz v0, :cond_37

    .line 657
    new-instance v1, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$DividerGapDrawable;

    iget v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->headerBorder:I

    invoke-direct {v1, v2}, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$DividerGapDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 659
    :cond_37
    new-instance v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$19;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$19;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    .line 666
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsButton:Landroid/view/View;

    if-eqz v1, :cond_43

    invoke-virtual {v1, v0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 667
    :cond_43
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationButton:Landroid/view/View;

    if-eqz v1, :cond_4a

    invoke-virtual {v1, v0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 668
    :cond_4a
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateHeaderDivider()V

    .line 669
    return-void
.end method

.method private showStatus(Ljava/lang/String;)V
    .registers 4

    .line 1776
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->statusView:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 1777
    :cond_5
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1778
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->statusView:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1779
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->bar:Landroid/view/View;

    if-eqz p1, :cond_17

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1780
    :cond_17
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->barVisible:Z

    .line 1781
    return-void
.end method

.method private startContinuous(ILandroid/graphics/Bitmap;Z)V
    .registers 7

    .line 1187
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    if-nez v0, :cond_10

    .line 1188
    if-eqz p2, :cond_f

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_f

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    .line 1189
    :cond_f
    return-void

    .line 1191
    :cond_10
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->cache:Landroid/util/LruCache;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1192
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripEpoch:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripEpoch:I

    .line 1193
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPending:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    .line 1194
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 1195
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaReaderView;->clearStrip()V

    .line 1196
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderView;->setContinuous(Z)V

    .line 1197
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderView;->setZoom(F)V

    .line 1198
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->recycleCacheRemaining()V

    .line 1199
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1200
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/ui/manga/MangaReaderView;->addStripPage(ILandroid/graphics/Bitmap;)V

    .line 1201
    invoke-direct {p0, p1, p3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setCurrentPage(IZ)V

    .line 1202
    invoke-direct {p0, p1, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->syncContinuous(II)V

    .line 1203
    return-void
.end method

.method private startNextDownload()V
    .registers 6

    .line 1469
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z

    if-nez v0, :cond_32

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->chapterSwitching:Z

    if-nez v0, :cond_32

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downloadingNext:Z

    if-nez v0, :cond_32

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextOnline:Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;

    if-nez v0, :cond_11

    goto :goto_32

    .line 1470
    :cond_11
    nop

    .line 1471
    const/4 v1, 0x1

    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downloadingNext:Z

    .line 1472
    const/4 v2, -0x1

    iput v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadPct:I

    .line 1473
    const/4 v2, 0x0

    iput-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadError:Ljava/lang/String;

    .line 1474
    iget v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downloadGen:I

    add-int/2addr v2, v1

    iput v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downloadGen:I

    .line 1475
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateNextDownloadButton()V

    .line 1476
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 1477
    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downloadWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v4, Lde/telekom/epub/ui/manga/MangaReaderActivity$26;

    invoke-direct {v4, p0, v1, v0, v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity$26;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;I)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1483
    return-void

    .line 1469
    :cond_32
    :goto_32
    return-void
.end method

.method private switchToChapter(Ljava/io/File;Z)V
    .registers 13

    .line 1674
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z

    if-nez v0, :cond_a6

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->chapterSwitching:Z

    if-nez v0, :cond_a6

    if-eqz p1, :cond_a6

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_12

    goto/16 :goto_a6

    .line 1675
    :cond_12
    iget-object v6, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->file:Ljava/io/File;

    .line 1676
    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->archive:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    .line 1677
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->total:I

    .line 1678
    const/4 v1, 0x1

    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->chapterSwitching:Z

    .line 1679
    iget v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->gen:I

    add-int/2addr v2, v1

    iput v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->gen:I

    .line 1680
    iget v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripEpoch:I

    add-int/2addr v2, v1

    iput v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripEpoch:I

    .line 1681
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPending:Ljava/util/HashSet;

    invoke-virtual {v2}, Ljava/util/HashSet;->clear()V

    .line 1682
    const/4 v2, -0x1

    iput v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->prefetching:I

    .line 1683
    if-eqz p2, :cond_36

    if-eqz v6, :cond_36

    if-lez v0, :cond_36

    .line 1684
    invoke-static {p0, v6, v0}, Lde/telekom/epub/ui/manga/MangaStore;->savePage(Landroid/content/Context;Ljava/io/File;I)V

    .line 1686
    :cond_36
    iget v4, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->openGen:I

    add-int/lit8 v7, v4, 0x1

    iput v7, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->openGen:I

    .line 1687
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->clearNextChapterState()V

    .line 1688
    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    const/4 v5, 0x0

    if-eqz v4, :cond_4f

    .line 1689
    iget-boolean v8, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    if-eqz v8, :cond_4c

    .line 1690
    invoke-virtual {v4}, Lde/telekom/epub/ui/manga/MangaReaderView;->clearStrip()V

    goto :goto_4f

    .line 1692
    :cond_4c
    invoke-virtual {v4, v5}, Lde/telekom/epub/ui/manga/MangaReaderView;->setPage(Landroid/graphics/Bitmap;)V

    .line 1695
    :cond_4f
    :goto_4f
    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    invoke-virtual {v4}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_59
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_71

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/graphics/Bitmap;

    .line 1696
    if-eqz v8, :cond_70

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v9

    if-nez v9, :cond_70

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->recycle()V

    .line 1697
    :cond_70
    goto :goto_59

    .line 1698
    :cond_71
    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    invoke-virtual {v4}, Ljava/util/HashMap;->clear()V

    .line 1699
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->recycleCacheRemaining()V

    .line 1700
    iput-object v5, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->archive:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    .line 1701
    const/4 v4, 0x0

    iput v4, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->total:I

    .line 1702
    iput v4, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    .line 1703
    iput v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lastDesiredTop:I

    .line 1704
    iput v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lastDesiredBottom:I

    .line 1705
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->statusView:Landroid/widget/TextView;

    if-eqz v2, :cond_8d

    const/16 v5, 0x8

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1706
    :cond_8d
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    .line 1707
    if-eqz p2, :cond_98

    if-eqz v6, :cond_98

    if-lez v0, :cond_98

    const/4 v4, 0x1

    .line 1708
    :cond_98
    iget-object p2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;

    move-object v1, v0

    move-object v2, p0

    move-object v8, p1

    invoke-direct/range {v1 .. v8}, Lde/telekom/epub/ui/manga/MangaReaderActivity$30;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;Lde/telekom/epub/ui/manga/MangaPages$Archive;ZLandroid/content/Context;Ljava/io/File;ILjava/io/File;)V

    invoke-interface {p2, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1773
    return-void

    .line 1674
    :cond_a6
    :goto_a6
    return-void
.end method

.method private syncContinuous(II)V
    .registers 10

    .line 843
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->archive:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    if-eqz v0, :cond_97

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z

    if-eqz v0, :cond_a

    goto/16 :goto_97

    .line 844
    :cond_a
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->syncBusy:Z

    .line 845
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lastDesiredTop:I

    .line 846
    iput p2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lastDesiredBottom:I

    .line 847
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 848
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_1e
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_55

    .line 849
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 850
    invoke-direct {p0, v4, p1, p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->inDesired(III)Z

    move-result v5

    if-nez v5, :cond_52

    .line 851
    iget-object v5, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Bitmap;

    .line 852
    iget-object v6, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    if-eqz v6, :cond_47

    invoke-virtual {v6, v4}, Lde/telekom/epub/ui/manga/MangaReaderView;->removeStripPage(I)V

    .line 853
    :cond_47
    if-eqz v5, :cond_52

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4

    if-nez v4, :cond_52

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    .line 848
    :cond_52
    add-int/lit8 v3, v3, 0x1

    goto :goto_1e

    .line 856
    :cond_55
    new-instance v1, Ljava/util/ArrayList;

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPending:Ljava/util/HashSet;

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 857
    const/4 v3, 0x0

    :goto_5d
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_7f

    .line 858
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 859
    invoke-direct {p0, v4, p1, p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->inDesired(III)Z

    move-result v5

    if-nez v5, :cond_7c

    iget-object v5, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPending:Ljava/util/HashSet;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 857
    :cond_7c
    add-int/lit8 v3, v3, 0x1

    goto :goto_5d

    .line 861
    :cond_7f
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->requestIfMissing(I)V

    .line 862
    if-le p2, p1, :cond_87

    invoke-direct {p0, p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->requestIfMissing(I)V

    .line 863
    :cond_87
    add-int/lit8 v1, p2, 0x1

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->requestIfMissing(I)V

    .line 864
    if-lez p1, :cond_94

    if-gt p2, p1, :cond_94

    sub-int/2addr p1, v0

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->requestIfMissing(I)V

    .line 865
    :cond_94
    iput-boolean v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->syncBusy:Z

    .line 866
    return-void

    .line 843
    :cond_97
    :goto_97
    return-void
.end method

.method private turn(I)V
    .registers 4

    .line 1089
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->total:I

    if-lez v0, :cond_3d

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    if-nez v1, :cond_3d

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->chapterSwitching:Z

    if-eqz v1, :cond_d

    goto :goto_3d

    .line 1090
    :cond_d
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    add-int/2addr v1, p1

    .line 1091
    if-lt v1, v0, :cond_18

    .line 1092
    if-lez p1, :cond_17

    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->handleChapterEnd()V

    .line 1093
    :cond_17
    return-void

    .line 1095
    :cond_18
    if-gez v1, :cond_1b

    return-void

    .line 1096
    :cond_1b
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->cache:Landroid/util/LruCache;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    .line 1097
    if-eqz p1, :cond_39

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_39

    .line 1098
    const/4 v0, 0x0

    invoke-direct {p0, v1, p1, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->display(ILandroid/graphics/Bitmap;Z)V

    .line 1099
    add-int/lit8 v1, v1, 0x1

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->prefetch(I)V

    .line 1100
    return-void

    .line 1102
    :cond_39
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->loadPage(I)V

    .line 1103
    return-void

    .line 1089
    :cond_3d
    :goto_3d
    return-void
.end method

.method private updateActiveHeader()V
    .registers 6

    .line 678
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsButton:Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 679
    :cond_8
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationButton:Landroid/view/View;

    if-eqz v0, :cond_f

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 680
    :cond_f
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->activeButton()Landroid/view/View;

    move-result-object v0

    .line 681
    if-eqz v0, :cond_42

    .line 682
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 683
    const/high16 v2, 0x40400000    # 3.0f

    mul-float v2, v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 684
    const/high16 v4, 0x40c00000    # 6.0f

    mul-float v1, v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 685
    new-instance v3, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$ActiveBorderDrawable;

    iget v4, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->headerBorder:I

    invoke-direct {v3, v4, v2, v1}, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$ActiveBorderDrawable;-><init>(III)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 688
    :cond_42
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateHeaderDivider()V

    .line 689
    return-void
.end method

.method private updateBatteryIcon()V
    .registers 7

    .line 310
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->batteryIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 311
    :cond_5
    const-string v0, "head_battery_full"

    .line 313
    :try_start_7
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v1

    .line 314
    if-eqz v1, :cond_53

    .line 315
    const-string v2, "status"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 316
    const-string v4, "level"

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 317
    const-string v4, "scale"

    const/16 v5, 0x64

    invoke-virtual {v1, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 318
    if-gtz v1, :cond_2e

    const/16 v1, 0x64

    .line 319
    :cond_2e
    mul-int/lit8 v3, v3, 0x64

    div-int/2addr v3, v1

    .line 320
    const/4 v1, 0x2

    if-ne v2, v1, :cond_37

    const-string v0, "head_battery_charging"

    goto :goto_53

    .line 321
    :cond_37
    const/4 v1, 0x5

    if-gt v3, v1, :cond_3d

    const-string v0, "head_battery_empty"

    goto :goto_53

    .line 322
    :cond_3d
    const/16 v1, 0x14

    if-gt v3, v1, :cond_44

    const-string v0, "head_battery_low"

    goto :goto_53

    .line 323
    :cond_44
    const/16 v1, 0x32

    if-gt v3, v1, :cond_4b

    const-string v0, "head_battery_medium1"

    goto :goto_53

    .line 324
    :cond_4b
    const/16 v1, 0x5a

    if-gt v3, v1, :cond_53

    const-string v0, "head_battery_medium2"
    :try_end_51
    .catchall {:try_start_7 .. :try_end_51} :catchall_52

    goto :goto_53

    .line 326
    :catchall_52
    move-exception v1

    :cond_53
    :goto_53
    nop

    .line 327
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->batteryIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 328
    return-void
.end method

.method private updateControlsUi()V
    .registers 6

    .line 503
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsUpdating:Z

    .line 504
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->swipeSwitch:Landroid/widget/CompoundButton;

    if-eqz v1, :cond_c

    iget-boolean v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->swipeScroll:Z

    invoke-virtual {v1, v2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 505
    :cond_c
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuousSwitch:Landroid/widget/CompoundButton;

    if-eqz v1, :cond_15

    iget-boolean v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    invoke-virtual {v1, v2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 506
    :cond_15
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollValue:Landroid/widget/TextView;

    const-string v2, "%"

    if-eqz v1, :cond_31

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollPercent:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 507
    :cond_31
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollBar:Landroid/widget/SeekBar;

    if-eqz v1, :cond_3d

    iget v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollPercent:I

    div-int/lit8 v3, v3, 0xa

    sub-int/2addr v3, v0

    invoke-virtual {v1, v3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 508
    :cond_3d
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomValue:Landroid/widget/TextView;

    if-eqz v0, :cond_57

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 509
    :cond_57
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomBar:Landroid/widget/SeekBar;

    if-eqz v0, :cond_64

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I

    div-int/lit8 v1, v1, 0xa

    add-int/lit8 v1, v1, -0x5

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 510
    :cond_64
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsUpdating:Z

    .line 511
    return-void
.end method

.method private updateHeaderDivider()V
    .registers 7

    .line 692
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->dividerLeft:Landroid/view/View;

    if-nez v0, :cond_5

    return-void

    .line 693
    :cond_5
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->activeButton()Landroid/view/View;

    move-result-object v0

    .line 694
    const/4 v1, 0x0

    if-nez v0, :cond_11

    .line 695
    const/4 v0, -0x1

    invoke-direct {p0, v0, v1, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setDividerWidths(III)V

    .line 696
    return-void

    .line 698
    :cond_11
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->bar:Landroid/view/View;

    if-eqz v2, :cond_22

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    if-lez v2, :cond_22

    .line 699
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->bar:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    goto :goto_2c

    :cond_22
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 700
    :goto_2c
    const/4 v3, 0x2

    new-array v4, v3, [I

    .line 701
    new-array v3, v3, [I

    .line 702
    invoke-virtual {v0, v4}, Landroid/view/View;->getLocationInWindow([I)V

    .line 703
    iget-object v5, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->bar:Landroid/view/View;

    if-eqz v5, :cond_3b

    invoke-virtual {v5, v3}, Landroid/view/View;->getLocationInWindow([I)V

    .line 704
    :cond_3b
    aget v4, v4, v1

    aget v3, v3, v1

    sub-int/2addr v4, v3

    .line 705
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 706
    if-gtz v0, :cond_4c

    const/high16 v0, 0x42380000    # 46.0f

    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/MangaUi;->px(Landroid/content/Context;F)I

    move-result v0

    .line 707
    :cond_4c
    if-gez v4, :cond_4f

    const/4 v4, 0x0

    .line 708
    :cond_4f
    if-le v4, v2, :cond_52

    move v4, v2

    .line 709
    :cond_52
    add-int v3, v4, v0

    if-le v3, v2, :cond_58

    sub-int v0, v2, v4

    .line 710
    :cond_58
    sub-int/2addr v2, v4

    sub-int/2addr v2, v0

    .line 711
    if-gez v2, :cond_5d

    goto :goto_5e

    :cond_5d
    move v1, v2

    .line 712
    :goto_5e
    invoke-direct {p0, v4, v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setDividerWidths(III)V

    .line 713
    return-void
.end method

.method private updateIlluminationUi()V
    .registers 3

    .line 514
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationUpdating:Z

    .line 515
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationSwitch:Landroid/widget/CompoundButton;

    if-eqz v0, :cond_e

    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->isLightEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 516
    :cond_e
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->brightnessBar:Landroid/widget/SeekBar;

    if-eqz v0, :cond_1d

    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getLightBrightness()I

    move-result v1

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->brightnessToPercent(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 517
    :cond_1d
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->darkSwitch:Landroid/widget/CompoundButton;

    if-eqz v0, :cond_26

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->darkMode:Z

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 518
    :cond_26
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->contrastBar:Landroid/widget/SeekBar;

    if-eqz v0, :cond_2f

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->contrastIndex:I

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 519
    :cond_2f
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationUpdating:Z

    .line 520
    return-void
.end method

.method private updateNextDownloadButton()V
    .registers 7

    .line 1389
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadButton:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 1390
    :cond_5
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->chapterSwitching:Z

    const-string v1, "DOWNLOAD NEXT EPISODE"

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_11

    .line 1391
    invoke-direct {p0, v2, v1, v3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->applyNextDownloadState(ZLjava/lang/String;Z)V

    .line 1392
    return-void

    .line 1394
    :cond_11
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextLocalFile:Ljava/io/File;

    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_1d

    const/4 v0, 0x1

    goto :goto_1e

    :cond_1d
    const/4 v0, 0x0

    .line 1395
    :goto_1e
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->isAtChapterEnd()Z

    move-result v4

    .line 1396
    nop

    .line 1397
    nop

    .line 1398
    nop

    .line 1399
    iget-boolean v5, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downloadingNext:Z

    if-eqz v5, :cond_52

    .line 1400
    nop

    .line 1401
    nop

    .line 1402
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadPct:I

    if-ltz v0, :cond_4c

    .line 1403
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DOWNLOADING "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadPct:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    goto :goto_4f

    .line 1404
    :cond_4c
    const-string v0, "DOWNLOADING NEXT EPISODE..."

    move-object v1, v0

    :goto_4f
    const/4 v2, 0x1

    const/4 v3, 0x0

    goto :goto_80

    .line 1405
    :cond_52
    if-nez v0, :cond_80

    if-eqz v4, :cond_80

    .line 1406
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextOnline:Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;

    const-string v4, "RETRY DOWNLOAD NEXT EPISODE"

    if-eqz v0, :cond_67

    .line 1407
    nop

    .line 1408
    nop

    .line 1409
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadError:Ljava/lang/String;

    if-eqz v0, :cond_64

    .line 1410
    move-object v1, v4

    goto :goto_65

    :cond_64
    nop

    :goto_65
    const/4 v2, 0x1

    goto :goto_80

    .line 1411
    :cond_67
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextLoading:Z

    if-eqz v0, :cond_72

    .line 1412
    nop

    .line 1413
    nop

    .line 1414
    const-string v1, "CHECKING NEXT EPISODE..."

    const/4 v2, 0x1

    const/4 v3, 0x0

    goto :goto_80

    .line 1415
    :cond_72
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextFailed:Z

    if-eqz v0, :cond_80

    .line 1416
    nop

    .line 1417
    nop

    .line 1418
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadError:Ljava/lang/String;

    if-eqz v0, :cond_7e

    .line 1419
    move-object v1, v4

    goto :goto_7f

    :cond_7e
    nop

    :goto_7f
    const/4 v2, 0x1

    .line 1422
    :cond_80
    :goto_80
    invoke-direct {p0, v2, v1, v3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->applyNextDownloadState(ZLjava/lang/String;Z)V

    .line 1423
    return-void
.end method

.method private updatePagePill()V
    .registers 4

    .line 1206
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pagePill:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 1207
    :cond_5
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->total:I

    if-lez v1, :cond_2a

    .line 1208
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->total:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2f

    .line 1210
    :cond_2a
    const-string v1, "1/1"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1212
    :goto_2f
    return-void
.end method

.method private updateStatusIcons()V
    .registers 1

    .line 286
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateWifiIcon()V

    .line 287
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateBatteryIcon()V

    .line 288
    return-void
.end method

.method private updateWifiIcon()V
    .registers 5

    .line 291
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->wifiIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 292
    :cond_5
    const-string v0, "head_wifi_disconnected"

    .line 294
    :try_start_7
    const-string v1, "wifi"

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    .line 295
    if-eqz v1, :cond_41

    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v2

    if-eqz v2, :cond_41

    .line 296
    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    .line 297
    if-eqz v1, :cond_41

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_41

    .line 298
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v1

    .line 299
    const/16 v2, -0x3c

    if-lt v1, v2, :cond_2f

    const-string v0, "head_wifi_full"

    goto :goto_41

    .line 300
    :cond_2f
    const/16 v2, -0x46

    if-lt v1, v2, :cond_36

    const-string v0, "head_wifi_high"

    goto :goto_41

    .line 301
    :cond_36
    const/16 v2, -0x50

    if-lt v1, v2, :cond_3d

    const-string v0, "head_wifi_low"

    goto :goto_41

    .line 302
    :cond_3d
    const-string v0, "head_wifi_zero"
    :try_end_3f
    .catchall {:try_start_7 .. :try_end_3f} :catchall_40

    goto :goto_41

    .line 305
    :catchall_40
    move-exception v1

    :cond_41
    :goto_41
    nop

    .line 306
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->wifiIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 307
    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .registers 3

    .line 733
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsVisible:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    .line 734
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setControlsVisible(Z)V

    .line 735
    return-void

    .line 737
    :cond_9
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationVisible:Z

    if-eqz v0, :cond_11

    .line 738
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setIlluminationVisible(Z)V

    .line 739
    return-void

    .line 741
    :cond_11
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    .line 742
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 5

    .line 152
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 153
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/ui/manga/AniListStore;->init(Landroid/content/Context;)V

    .line 154
    const-string p1, "activity_manga_reader"

    const-string v0, "layout"

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 155
    if-nez p1, :cond_1f

    .line 156
    const-string p1, "TOLINO_MANGA"

    const-string v0, "activity_manga_reader layout missing"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->finish()V

    .line 158
    return-void

    .line 160
    :cond_1f
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setContentView(I)V

    .line 161
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 163
    const-string p1, "manga_reader_root"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->rootView:Landroid/view/View;

    .line 164
    const-string p1, "manga_reader_page_view"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/manga/MangaReaderView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    .line 165
    const-string p1, "manga_reader_bar"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->bar:Landroid/view/View;

    .line 166
    const-string p1, "manga_reader_wifi"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->wifiIcon:Landroid/widget/ImageView;

    .line 167
    const-string p1, "manga_reader_battery"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->batteryIcon:Landroid/widget/ImageView;

    .line 168
    const-string p1, "manga_reader_status"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->statusView:Landroid/widget/TextView;

    .line 169
    const-string p1, "manga_reader_page_pill"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pagePill:Landroid/widget/TextView;

    .line 170
    const-string p1, "manga_reader_controls_panel"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsPanel:Landroid/view/View;

    .line 171
    const-string p1, "manga_reader_controls"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsButton:Landroid/view/View;

    .line 172
    const-string p1, "manga_reader_illumination_panel"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationPanel:Landroid/view/View;

    .line 173
    const-string p1, "manga_reader_illumination"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationButton:Landroid/view/View;

    .line 174
    const-string p1, "manga_reader_illumination_switch"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CompoundButton;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationSwitch:Landroid/widget/CompoundButton;

    .line 175
    const-string p1, "manga_reader_brightness_seekbar"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/SeekBar;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->brightnessBar:Landroid/widget/SeekBar;

    .line 176
    const-string p1, "manga_reader_dark_switch"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CompoundButton;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->darkSwitch:Landroid/widget/CompoundButton;

    .line 177
    const-string p1, "manga_reader_contrast_seekbar"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/SeekBar;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->contrastBar:Landroid/widget/SeekBar;

    .line 178
    const-string p1, "manga_reader_divider"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->divider:Landroid/view/View;

    .line 179
    const-string p1, "manga_reader_divider_left"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->dividerLeft:Landroid/view/View;

    .line 180
    const-string p1, "manga_reader_divider_gap"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->dividerGap:Landroid/view/View;

    .line 181
    const-string p1, "manga_reader_divider_right"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->dividerRight:Landroid/view/View;

    .line 182
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setupHeaderDivider()V

    .line 183
    const-string p1, "manga_reader_swipe_switch"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CompoundButton;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->swipeSwitch:Landroid/widget/CompoundButton;

    .line 184
    const-string p1, "manga_reader_continuous_switch"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CompoundButton;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuousSwitch:Landroid/widget/CompoundButton;

    .line 185
    const-string p1, "manga_reader_scroll_seekbar"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/SeekBar;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollBar:Landroid/widget/SeekBar;

    .line 186
    const-string p1, "manga_reader_zoom_seekbar"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/SeekBar;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomBar:Landroid/widget/SeekBar;

    .line 187
    const-string p1, "manga_reader_scroll_value"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollValue:Landroid/widget/TextView;

    .line 188
    const-string p1, "manga_reader_zoom_value"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomValue:Landroid/widget/TextView;

    .line 189
    const-string p1, "manga_reader_next_download"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadButton:Landroid/widget/TextView;

    .line 190
    if-eqz p1, :cond_190

    .line 191
    new-instance v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$1;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 199
    :cond_190
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->loadPrefs()V

    .line 200
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->bindControls()V

    .line 202
    const-string p1, "manga_reader_back"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 203
    if-eqz p1, :cond_1aa

    .line 204
    new-instance v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$2;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 211
    :cond_1aa
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    if-eqz p1, :cond_1ce

    .line 212
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/manga/MangaReaderView;->setZoom(F)V

    .line 213
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->applyLook()V

    .line 214
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    new-instance v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$3;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/manga/MangaReaderView;->setListener(Lde/telekom/epub/ui/manga/MangaReaderView$Listener;)V

    .line 220
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    new-instance v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$4;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$4;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/manga/MangaReaderView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 228
    :cond_1ce
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    .line 229
    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->targetW:I

    .line 231
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-nez p1, :cond_1e2

    const/4 p1, 0x0

    goto :goto_1ec

    :cond_1e2
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "path"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 232
    :goto_1ec
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_1f4

    goto :goto_1fe

    :cond_1f4
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "page"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 233
    :goto_1fe
    if-eqz p1, :cond_22f

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_207

    goto :goto_22f

    .line 237
    :cond_207
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->file:Ljava/io/File;

    .line 238
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_22b

    .line 239
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cannot read the manga file:\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->showStatus(Ljava/lang/String;)V

    .line 240
    return-void

    .line 242
    :cond_22b
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->openVolume(I)V

    .line 243
    return-void

    .line 234
    :cond_22f
    :goto_22f
    const-string p1, "No manga file."

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->showStatus(Ljava/lang/String;)V

    .line 235
    return-void
.end method

.method protected onDestroy()V
    .registers 9

    .line 1785
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z

    .line 1786
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downloadGen:I

    add-int/2addr v1, v0

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downloadGen:I

    .line 1787
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextGen:I

    add-int/2addr v1, v0

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextGen:I

    .line 1788
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->gen:I

    add-int/2addr v1, v0

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->gen:I

    .line 1789
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripEpoch:I

    add-int/2addr v1, v0

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripEpoch:I

    .line 1790
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPending:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->clear()V

    .line 1791
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_26
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    .line 1792
    if-eqz v2, :cond_3d

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v3

    if-nez v3, :cond_3d

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 1793
    :cond_3d
    goto :goto_26

    .line 1794
    :cond_3e
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 1795
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->cache:Landroid/util/LruCache;

    invoke-virtual {v1}, Landroid/util/LruCache;->evictAll()V

    .line 1796
    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->archive:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    .line 1797
    const/4 v1, 0x0

    iput-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->archive:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    .line 1798
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->isFinishing()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_63

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->file:Ljava/io/File;

    if-eqz v2, :cond_63

    iget v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->total:I

    if-lez v2, :cond_63

    iget v5, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    sub-int/2addr v2, v0

    if-lt v5, v2, :cond_63

    const/4 v5, 0x1

    goto :goto_64

    :cond_63
    const/4 v5, 0x0

    .line 1799
    :goto_64
    iget-object v7, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->file:Ljava/io/File;

    .line 1800
    iput-boolean v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pendingDownloadAfterResolve:Z

    .line 1801
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->activeNextJobId:Ljava/lang/String;

    .line 1802
    iput-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->activeNextJobId:Ljava/lang/String;

    .line 1803
    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->bridgeStartedByReader:Z

    .line 1804
    if-eqz v2, :cond_83

    .line 1805
    new-instance v3, Ljava/lang/Thread;

    new-instance v6, Lde/telekom/epub/ui/manga/MangaReaderActivity$31;

    invoke-direct {v6, p0, v2, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity$31;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;Ljava/lang/String;Z)V

    const-string v1, "MangaNextCancel"

    invoke-direct {v3, v6, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1820
    invoke-virtual {v3, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1821
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    goto :goto_8f

    .line 1822
    :cond_83
    if-eqz v1, :cond_8f

    .line 1824
    :try_start_85
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuBridge;->stop(Landroid/content/Context;)V
    :try_end_8c
    .catchall {:try_start_85 .. :try_end_8c} :catchall_8d

    .line 1826
    goto :goto_90

    .line 1825
    :catchall_8d
    move-exception v0

    goto :goto_90

    .line 1822
    :cond_8f
    :goto_8f
    nop

    .line 1828
    :goto_90
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downloadWorker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 1829
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    .line 1830
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$32;

    move-object v2, v1

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lde/telekom/epub/ui/manga/MangaReaderActivity$32;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;Lde/telekom/epub/ui/manga/MangaPages$Archive;ZLandroid/content/Context;Ljava/io/File;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1842
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->worker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 1843
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 1844
    return-void
.end method

.method protected onPause()V
    .registers 3

    .line 254
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 255
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_10

    .line 257
    :try_start_7
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_b

    goto :goto_c

    .line 258
    :catchall_b
    move-exception v0

    :goto_c
    nop

    .line 259
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 261
    :cond_10
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->file:Ljava/io/File;

    if-eqz v0, :cond_1f

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->total:I

    if-lez v1, :cond_1f

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    add-int/lit8 v1, v1, 0x1

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/manga/MangaStore;->savePage(Landroid/content/Context;Ljava/io/File;I)V

    .line 262
    :cond_1f
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSleepCover;->onMangaRead(Landroid/content/Context;)V

    .line 263
    return-void
.end method

.method protected onResume()V
    .registers 1

    .line 247
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 248
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->registerStatus()V

    .line 249
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateStatusIcons()V

    .line 250
    return-void
.end method
