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
.field private archive:Lde/telekom/epub/ui/manga/MangaPages$Archive;

.field private bar:Landroid/view/View;

.field private barVisible:Z

.field private batteryIcon:Landroid/widget/ImageView;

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

.field private pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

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

    .line 49
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 63
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->main:Landroid/os/Handler;

    .line 64
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->worker:Ljava/util/concurrent/ExecutorService;

    .line 65
    new-instance v0, Landroid/util/LruCache;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->cache:Landroid/util/LruCache;

    .line 67
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    .line 68
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPending:Ljava/util/HashSet;

    .line 69
    const/4 v0, 0x0

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripEpoch:I

    .line 70
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->syncBusy:Z

    .line 71
    const/4 v2, -0x1

    iput v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lastDesiredTop:I

    .line 72
    iput v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lastDesiredBottom:I

    .line 89
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationUpdating:Z

    .line 90
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationVisible:Z

    .line 91
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->darkMode:Z

    .line 92
    const/16 v3, 0xf

    iput v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->contrastIndex:I

    .line 97
    iput v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->headerBorder:I

    .line 104
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsUpdating:Z

    .line 108
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->total:I

    .line 109
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    .line 110
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->targetW:I

    .line 111
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->gen:I

    .line 112
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->turns:I

    .line 113
    iput v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->prefetching:I

    .line 114
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->barVisible:Z

    .line 115
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsVisible:Z

    .line 116
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z

    .line 117
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pullFired:Z

    .line 121
    const/4 v1, 0x1

    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->swipeScroll:Z

    .line 122
    const/16 v1, 0x50

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollPercent:I

    .line 123
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    .line 124
    const/16 v0, 0x64

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/manga/MangaReaderActivity;II)V
    .registers 3

    .line 49
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->onContinuousVisible(II)V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/manga/MangaReaderActivity;Landroid/view/MotionEvent;)Z
    .registers 2

    .line 49
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->handleTouch(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)I
    .registers 2

    .line 49
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->percentToBrightness(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)V
    .registers 2

    .line 49
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setLightBrightness(I)V

    return-void
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)V
    .registers 2

    .line 49
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setDarkMode(Z)V

    return-void
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I
    .registers 1

    .line 49
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->contrastIndex:I

    return p0
.end method

.method static synthetic access$1302(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)I
    .registers 2

    .line 49
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->contrastIndex:I

    return p1
.end method

.method static synthetic access$1400(III)I
    .registers 3

    .line 49
    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->clampInt(III)I

    move-result p0

    return p0
.end method

.method static synthetic access$1500(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V
    .registers 1

    .line 49
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->applyLook()V

    return-void
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V
    .registers 1

    .line 49
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->savePrefs()V

    return-void
.end method

.method static synthetic access$1700(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/view/View;
    .registers 1

    .line 49
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->rootView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1800(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsUpdating:Z

    return p0
.end method

.method static synthetic access$1900(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->swipeScroll:Z

    return p0
.end method

.method static synthetic access$1902(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)Z
    .registers 2

    .line 49
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->swipeScroll:Z

    return p1
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V
    .registers 1

    .line 49
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateStatusIcons()V

    return-void
.end method

.method static synthetic access$2000(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    return p0
.end method

.method static synthetic access$2100(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)V
    .registers 2

    .line 49
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setContinuousEnabled(Z)V

    return-void
.end method

.method static synthetic access$2200(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/widget/TextView;
    .registers 1

    .line 49
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollValue:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$2300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I
    .registers 1

    .line 49
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollPercent:I

    return p0
.end method

.method static synthetic access$2302(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)I
    .registers 2

    .line 49
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollPercent:I

    return p1
.end method

.method static synthetic access$2400(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/widget/TextView;
    .registers 1

    .line 49
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomValue:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$2500(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I
    .registers 1

    .line 49
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I

    return p0
.end method

.method static synthetic access$2600(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)V
    .registers 2

    .line 49
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->adjustZoom(I)V

    return-void
.end method

.method static synthetic access$2700(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V
    .registers 1

    .line 49
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateHeaderDivider()V

    return-void
.end method

.method static synthetic access$2800(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Lde/telekom/epub/ui/manga/MangaPages$Archive;
    .registers 1

    .line 49
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->archive:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    return-object p0
.end method

.method static synthetic access$2802(Lde/telekom/epub/ui/manga/MangaReaderActivity;Lde/telekom/epub/ui/manga/MangaPages$Archive;)Lde/telekom/epub/ui/manga/MangaPages$Archive;
    .registers 2

    .line 49
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->archive:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    return-object p1
.end method

.method static synthetic access$2900(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I
    .registers 1

    .line 49
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->targetW:I

    return p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsVisible:Z

    return p0
.end method

.method static synthetic access$3000(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I
    .registers 1

    .line 49
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripEpoch:I

    return p0
.end method

.method static synthetic access$3100(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Ljava/util/HashSet;
    .registers 1

    .line 49
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPending:Ljava/util/HashSet;

    return-object p0
.end method

.method static synthetic access$3200(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z

    return p0
.end method

.method static synthetic access$3300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I
    .registers 1

    .line 49
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lastDesiredTop:I

    return p0
.end method

.method static synthetic access$3400(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I
    .registers 1

    .line 49
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lastDesiredBottom:I

    return p0
.end method

.method static synthetic access$3500(Lde/telekom/epub/ui/manga/MangaReaderActivity;III)Z
    .registers 4

    .line 49
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->inDesired(III)Z

    move-result p0

    return p0
.end method

.method static synthetic access$3600(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Ljava/util/HashMap;
    .registers 1

    .line 49
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$3700(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Lde/telekom/epub/ui/manga/MangaReaderView;
    .registers 1

    .line 49
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    return-object p0
.end method

.method static synthetic access$3800(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/os/Handler;
    .registers 1

    .line 49
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$3900(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Ljava/io/File;
    .registers 1

    .line 49
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->file:Ljava/io/File;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)V
    .registers 2

    .line 49
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setControlsVisible(Z)V

    return-void
.end method

.method static synthetic access$4000(Lde/telekom/epub/ui/manga/MangaReaderActivity;Ljava/lang/String;)V
    .registers 2

    .line 49
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->showStatus(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4102(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)I
    .registers 2

    .line 49
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->total:I

    return p1
.end method

.method static synthetic access$4200(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/util/LruCache;
    .registers 1

    .line 49
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->cache:Landroid/util/LruCache;

    return-object p0
.end method

.method static synthetic access$4300(Lde/telekom/epub/ui/manga/MangaReaderActivity;ILandroid/graphics/Bitmap;Z)V
    .registers 4

    .line 49
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->display(ILandroid/graphics/Bitmap;Z)V

    return-void
.end method

.method static synthetic access$4400(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)V
    .registers 2

    .line 49
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->prefetch(I)V

    return-void
.end method

.method static synthetic access$4500(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I
    .registers 1

    .line 49
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->gen:I

    return p0
.end method

.method static synthetic access$4600(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I
    .registers 1

    .line 49
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->prefetching:I

    return p0
.end method

.method static synthetic access$4602(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)I
    .registers 2

    .line 49
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->prefetching:I

    return p1
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationVisible:Z

    return p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)V
    .registers 2

    .line 49
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setIlluminationVisible(Z)V

    return-void
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationUpdating:Z

    return p0
.end method

.method static synthetic access$702(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)Z
    .registers 2

    .line 49
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationUpdating:Z

    return p1
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)V
    .registers 2

    .line 49
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setLightEnabled(Z)V

    return-void
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/widget/CompoundButton;
    .registers 1

    .line 49
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationSwitch:Landroid/widget/CompoundButton;

    return-object p0
.end method

.method private activeButton()Landroid/view/View;
    .registers 2

    .line 636
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsVisible:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsButton:Landroid/view/View;

    return-object v0

    .line 637
    :cond_7
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationVisible:Z

    if-eqz v0, :cond_e

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationButton:Landroid/view/View;

    return-object v0

    .line 638
    :cond_e
    const/4 v0, 0x0

    return-object v0
.end method

.method private adjustZoom(I)V
    .registers 7

    .line 709
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I

    add-int/2addr v0, p1

    const/16 p1, 0x32

    const/16 v1, 0x64

    invoke-static {v0, p1, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->clampInt(III)I

    move-result p1

    .line 710
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I

    if-ne p1, v0, :cond_10

    return-void

    .line 711
    :cond_10
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I

    .line 712
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->savePrefs()V

    .line 713
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateControlsUi()V

    .line 714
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

    .line 715
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    if-nez p1, :cond_37

    return-void

    .line 716
    :cond_37
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    .line 717
    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    const/4 v2, 0x0

    if-nez v1, :cond_4b

    .line 718
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/manga/MangaReaderView;->setZoom(F)V

    .line 719
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->rootView:Landroid/view/View;

    invoke-static {p1, v2}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 720
    return-void

    .line 722
    :cond_4b
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    .line 723
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripEpoch:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripEpoch:I

    .line 724
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPending:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->clear()V

    .line 725
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/manga/MangaReaderView;->clearStrip()V

    .line 726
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

    .line 727
    if-eqz v3, :cond_8a

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4

    if-nez v4, :cond_8a

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 728
    :cond_8a
    goto :goto_73

    .line 729
    :cond_8b
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 730
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/manga/MangaReaderView;->setZoom(F)V

    .line 731
    if-eqz p1, :cond_af

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_af

    .line 732
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 733
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/ui/manga/MangaReaderView;->addStripPage(ILandroid/graphics/Bitmap;)V

    .line 735
    :cond_af
    iget p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    invoke-direct {p0, p1, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->syncContinuous(II)V

    .line 736
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->rootView:Landroid/view/View;

    invoke-static {p1, v2}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 737
    return-void
.end method

.method private applyLook()V
    .registers 4

    .line 549
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    if-eqz v0, :cond_d

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->darkMode:Z

    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->contrastFactor()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/manga/MangaReaderView;->setLook(ZF)V

    .line 550
    :cond_d
    return-void
.end method

.method private bindClick(ILjava/lang/Runnable;)V
    .registers 4

    .line 327
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 328
    if-nez p1, :cond_7

    return-void

    .line 329
    :cond_7
    new-instance v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$5;

    invoke-direct {v0, p0, p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity$5;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;Ljava/lang/Runnable;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 335
    return-void
.end method

.method private bindControls()V
    .registers 3

    .line 338
    const-string v0, "manga_reader_controls"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$6;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$6;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->bindClick(ILjava/lang/Runnable;)V

    .line 344
    const-string v0, "manga_reader_illumination"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$7;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$7;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->bindClick(ILjava/lang/Runnable;)V

    .line 350
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationSwitch:Landroid/widget/CompoundButton;

    if-eqz v0, :cond_28

    .line 351
    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$8;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$8;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 360
    :cond_28
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->brightnessBar:Landroid/widget/SeekBar;

    if-eqz v0, :cond_34

    .line 361
    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$9;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$9;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 380
    :cond_34
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->darkSwitch:Landroid/widget/CompoundButton;

    if-eqz v0, :cond_40

    .line 381
    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$10;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$10;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 389
    :cond_40
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->contrastBar:Landroid/widget/SeekBar;

    if-eqz v0, :cond_4c

    .line 390
    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$11;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$11;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 407
    :cond_4c
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->swipeSwitch:Landroid/widget/CompoundButton;

    if-eqz v0, :cond_58

    .line 408
    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$12;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$12;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 419
    :cond_58
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuousSwitch:Landroid/widget/CompoundButton;

    if-eqz v0, :cond_64

    .line 420
    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$13;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$13;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 429
    :cond_64
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollBar:Landroid/widget/SeekBar;

    if-eqz v0, :cond_70

    .line 430
    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$14;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$14;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 447
    :cond_70
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomBar:Landroid/widget/SeekBar;

    if-eqz v0, :cond_7c

    .line 448
    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$15;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$15;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 463
    :cond_7c
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateControlsUi()V

    .line 464
    return-void
.end method

.method private borderThickness()I
    .registers 3

    .line 605
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 606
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

    .line 597
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lightBrightnessMin()I

    move-result v0

    .line 598
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lightBrightnessMax()I

    move-result v1

    .line 599
    sub-int/2addr v1, v0

    .line 600
    const/4 v2, 0x0

    if-gtz v1, :cond_d

    return v2

    .line 601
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

    .line 300
    if-ge p0, p1, :cond_3

    return p1

    .line 301
    :cond_3
    if-le p0, p2, :cond_6

    return p2

    .line 302
    :cond_6
    return p0
.end method

.method private contrastFactor()F
    .registers 3

    .line 545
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

    .line 1118
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->statusView:Landroid/widget/TextView;

    if-eqz v0, :cond_9

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1119
    :cond_9
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    if-eqz v0, :cond_11

    .line 1120
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->startContinuous(ILandroid/graphics/Bitmap;Z)V

    .line 1121
    return-void

    .line 1123
    :cond_11
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    .line 1124
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    if-eqz v0, :cond_1a

    invoke-virtual {v0, p2}, Lde/telekom/epub/ui/manga/MangaReaderView;->setPage(Landroid/graphics/Bitmap;)V

    .line 1125
    :cond_1a
    invoke-direct {p0, p1, p3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setCurrentPage(IZ)V

    .line 1126
    return-void
.end method

.method private getLightBrightness()I
    .registers 5

    .line 582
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

    .line 583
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

.method private handleTouch(Landroid/view/MotionEvent;)Z
    .registers 2

    .line 1021
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->handleTouchInternal(Landroid/view/MotionEvent;)V

    .line 1022
    const/4 p1, 0x1

    return p1
.end method

.method private handleTouchInternal(Landroid/view/MotionEvent;)V
    .registers 13

    .line 936
    if-nez p1, :cond_3

    return-void

    .line 937
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 938
    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsVisible:Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_18f

    iget-boolean v4, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationVisible:Z

    if-eqz v4, :cond_13

    goto/16 :goto_18f

    .line 945
    :cond_13
    const/high16 v1, 0x42800000    # 64.0f

    invoke-static {p0, v1}, Lde/telekom/epub/ui/manga/MangaUi;->px(Landroid/content/Context;F)I

    move-result v1

    .line 946
    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    const v5, 0x3dcccccd    # 0.1f

    if-eqz v4, :cond_34

    invoke-virtual {v4}, Lde/telekom/epub/ui/manga/MangaReaderView;->getHeight()I

    move-result v4

    if-lez v4, :cond_34

    .line 947
    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    invoke-virtual {v4}, Lde/telekom/epub/ui/manga/MangaReaderView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float v4, v4, v5

    float-to-int v4, v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 949
    :cond_34
    const/high16 v4, 0x42400000    # 48.0f

    invoke-static {p0, v4}, Lde/telekom/epub/ui/manga/MangaUi;->px(Landroid/content/Context;F)I

    move-result v4

    const/16 v6, 0x3c

    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 950
    if-nez v0, :cond_51

    .line 951
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downX:F

    .line 952
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downY:F

    .line 953
    iput-boolean v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pullFired:Z

    .line 954
    return-void

    .line 956
    :cond_51
    const/4 v6, 0x2

    const/high16 v7, 0x3fc00000    # 1.5f

    if-ne v0, v6, :cond_86

    .line 957
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downX:F

    sub-float/2addr v0, v2

    .line 958
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downY:F

    sub-float/2addr p1, v2

    .line 959
    iget-boolean v5, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pullFired:Z

    if-nez v5, :cond_85

    int-to-float v1, v1

    cmpg-float v1, v2, v1

    if-gtz v1, :cond_85

    int-to-float v1, v4

    cmpl-float v1, p1, v1

    if-lez v1, :cond_85

    .line 960
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    mul-float v0, v0, v7

    cmpl-float p1, p1, v0

    if-lez p1, :cond_85

    .line 961
    iput-boolean v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pullFired:Z

    .line 962
    invoke-direct {p0, v3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setBarVisible(Z)V

    .line 964
    :cond_85
    return-void

    .line 966
    :cond_86
    const/4 v6, 0x3

    if-ne v0, v6, :cond_8c

    .line 967
    iput-boolean v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pullFired:Z

    .line 968
    return-void

    .line 970
    :cond_8c
    if-eq v0, v3, :cond_8f

    return-void

    .line 971
    :cond_8f
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pullFired:Z

    if-eqz v0, :cond_96

    .line 972
    iput-boolean v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pullFired:Z

    .line 973
    return-void

    .line 975
    :cond_96
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v6, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downX:F

    sub-float/2addr v0, v6

    .line 976
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    iget v8, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->downY:F

    sub-float/2addr v6, v8

    .line 979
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

    .line 980
    invoke-direct {p0, v3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setBarVisible(Z)V

    .line 981
    return-void

    .line 983
    :cond_c0
    const/high16 v1, 0x42600000    # 56.0f

    invoke-static {p0, v1}, Lde/telekom/epub/ui/manga/MangaUi;->px(Landroid/content/Context;F)I

    move-result v1

    const/16 v4, 0x46

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 984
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

    .line 985
    iget-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    if-eqz p1, :cond_ea

    return-void

    .line 986
    :cond_ea
    iget-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->barVisible:Z

    if-eqz p1, :cond_f1

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setBarVisible(Z)V

    .line 987
    :cond_f1
    cmpg-float p1, v0, v8

    if-gez p1, :cond_f6

    goto :goto_f7

    :cond_f6
    const/4 v3, -0x1

    :goto_f7
    invoke-direct {p0, v3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->turn(I)V

    .line 988
    return-void

    .line 990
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

    .line 991
    iget-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->barVisible:Z

    if-eqz p1, :cond_118

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setBarVisible(Z)V

    .line 992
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

    .line 993
    :cond_125
    return-void

    .line 995
    :cond_126
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_18e

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_18e

    .line 996
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->barVisible:Z

    if-eqz v0, :cond_13e

    .line 997
    invoke-direct {p0, v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setBarVisible(Z)V

    .line 998
    return-void

    .line 1000
    :cond_13e
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    if-nez v0, :cond_143

    return-void

    .line 1001
    :cond_143
    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaReaderView;->getWidth()I

    move-result v0

    .line 1002
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/manga/MangaReaderView;->getHeight()I

    move-result v1

    .line 1003
    if-lez v0, :cond_18d

    if-gtz v1, :cond_152

    goto :goto_18d

    .line 1004
    :cond_152
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    int-to-float v0, v0

    div-float/2addr v2, v0

    .line 1005
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    int-to-float v0, v1

    div-float/2addr p1, v0

    .line 1006
    cmpg-float v0, p1, v5

    if-gez v0, :cond_166

    .line 1007
    invoke-direct {p0, v9}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollStep(I)V

    goto :goto_18e

    .line 1008
    :cond_166
    const v0, 0x3f666666    # 0.9f

    cmpl-float p1, p1, v0

    if-lez p1, :cond_171

    .line 1009
    invoke-direct {p0, v3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollStep(I)V

    goto :goto_18e

    .line 1010
    :cond_171
    cmpg-float p1, v2, v5

    if-gez p1, :cond_17d

    .line 1011
    iget-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    if-nez p1, :cond_18e

    invoke-direct {p0, v9}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->turn(I)V

    goto :goto_18e

    .line 1012
    :cond_17d
    cmpl-float p1, v2, v0

    if-lez p1, :cond_189

    .line 1013
    iget-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    if-nez p1, :cond_18e

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->turn(I)V

    goto :goto_18e

    .line 1015
    :cond_189
    invoke-direct {p0, v3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setBarVisible(Z)V

    goto :goto_18e

    .line 1003
    :cond_18d
    :goto_18d
    return-void

    .line 1018
    :cond_18e
    :goto_18e
    return-void

    .line 939
    :cond_18f
    :goto_18f
    if-ne v0, v3, :cond_19d

    .line 940
    if-eqz v1, :cond_196

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setControlsVisible(Z)V

    .line 941
    :cond_196
    iget-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationVisible:Z

    if-eqz p1, :cond_19d

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setIlluminationVisible(Z)V

    .line 943
    :cond_19d
    return-void
.end method

.method private inDesired(III)Z
    .registers 7

    .line 789
    const/4 v0, 0x0

    if-gez p2, :cond_4

    return v0

    .line 790
    :cond_4
    const/4 v1, 0x1

    if-ne p1, p2, :cond_8

    return v1

    .line 791
    :cond_8
    if-le p3, p2, :cond_d

    if-ne p1, p3, :cond_d

    return v1

    .line 792
    :cond_d
    add-int/lit8 v2, p3, 0x1

    if-ne p1, v2, :cond_12

    return v1

    .line 793
    :cond_12
    if-lez p2, :cond_1a

    if-gt p3, p2, :cond_1a

    sub-int/2addr p2, v1

    if-ne p1, p2, :cond_1a

    return v1

    .line 794
    :cond_1a
    return v0
.end method

.method private isLightEnabled()Z
    .registers 5

    .line 563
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

    .line 564
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private lightBrightnessMax()I
    .registers 4

    .line 577
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    new-array v0, v0, [Ljava/lang/Object;

    const-string v2, "getBrightnessMaxValue"

    invoke-direct {p0, v2, v1, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lightCall(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 578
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

    .line 572
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    new-array v2, v0, [Ljava/lang/Object;

    const-string v3, "getBrightnessMinValue"

    invoke-direct {p0, v3, v1, v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lightCall(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 573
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

    .line 554
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "de.telekom.epub.ui.lightSettings.LightSettingsController"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 555
    invoke-virtual {v1, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    invoke-virtual {p2, v0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_10

    return-object p1

    .line 556
    :catchall_10
    move-exception p2

    .line 557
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

    .line 558
    return-object v0
.end method

.method private loadPage(I)V
    .registers 5

    .line 1061
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->archive:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    if-nez v0, :cond_5

    return-void

    .line 1062
    :cond_5
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->gen:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->gen:I

    .line 1063
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lde/telekom/epub/ui/manga/MangaReaderActivity$21;

    invoke-direct {v2, p0, p1, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$21;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;II)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1085
    return-void
.end method

.method private loadPrefs()V
    .registers 6

    .line 306
    const-string v0, "tolino_manga_reader"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 307
    const-string v2, "swipe_scroll"

    const/4 v3, 0x1

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->swipeScroll:Z

    .line 308
    const-string v2, "scroll_percent"

    const/16 v3, 0x50

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    const/16 v3, 0xa

    const/16 v4, 0x64

    invoke-static {v2, v3, v4}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->clampInt(III)I

    move-result v2

    iput v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollPercent:I

    .line 309
    const-string v2, "continuous"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    .line 310
    const-string v2, "zoom_percent"

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    const/16 v3, 0x32

    invoke-static {v2, v3, v4}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->clampInt(III)I

    move-result v2

    iput v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I

    .line 311
    const-string v2, "dark_mode"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->darkMode:Z

    .line 312
    const-string v2, "contrast_index"

    const/16 v3, 0xf

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/16 v2, 0x38

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->clampInt(III)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->contrastIndex:I

    .line 313
    return-void
.end method

.method private onContinuousVisible(II)V
    .registers 4

    .line 798
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    if-eqz v0, :cond_19

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z

    if-nez v0, :cond_19

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->syncBusy:Z

    if-eqz v0, :cond_d

    goto :goto_19

    .line 799
    :cond_d
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    if-eq p1, v0, :cond_15

    .line 800
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setCurrentPage(IZ)V

    .line 802
    :cond_15
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->syncContinuous(II)V

    .line 803
    return-void

    .line 798
    :cond_19
    :goto_19
    return-void
.end method

.method private openVolume(I)V
    .registers 4

    .line 882
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 883
    const-string v1, ".cbr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 884
    const-string p1, "CBR (RAR) archives are not supported by the manga reader yet."

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->showStatus(Ljava/lang/String;)V

    .line 885
    return-void

    .line 887
    :cond_1a
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$20;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity$20;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 933
    return-void
.end method

.method private percentToBrightness(I)I
    .registers 4

    .line 591
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lightBrightnessMin()I

    move-result v0

    .line 592
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lightBrightnessMax()I

    move-result v1

    .line 593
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

.method private prefetch(I)V
    .registers 4

    .line 1088
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    if-eqz v0, :cond_5

    return-void

    .line 1089
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->archive:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    if-eqz v0, :cond_2f

    if-ltz p1, :cond_2f

    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->total:I

    if-lt p1, v0, :cond_10

    goto :goto_2f

    .line 1090
    :cond_10
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->cache:Landroid/util/LruCache;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1d

    return-void

    .line 1091
    :cond_1d
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->prefetching:I

    if-ne v0, p1, :cond_22

    return-void

    .line 1092
    :cond_22
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->prefetching:I

    .line 1093
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$22;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity$22;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1115
    return-void

    .line 1089
    :cond_2f
    :goto_2f
    return-void
.end method

.method private recycleCacheRemaining()V
    .registers 4

    .line 741
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->cache:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->snapshot()Ljava/util/Map;

    move-result-object v0

    .line 742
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

    .line 743
    if-eqz v1, :cond_25

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_25

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_25
    .catchall {:try_start_0 .. :try_end_25} :catchall_26

    .line 744
    :cond_25
    goto :goto_e

    .line 745
    :catchall_26
    move-exception v0

    :cond_27
    nop

    .line 746
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->cache:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    .line 747
    return-void
.end method

.method private registerStatus()V
    .registers 4

    .line 230
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_5

    return-void

    .line 231
    :cond_5
    new-instance v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$4;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$4;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 238
    :try_start_c
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 239
    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 240
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 241
    const-string v1, "android.net.wifi.RSSI_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 242
    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 243
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_2a
    .catchall {:try_start_c .. :try_end_2a} :catchall_2b

    .line 246
    goto :goto_44

    .line 244
    :catchall_2b
    move-exception v0

    .line 245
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

    .line 247
    :goto_44
    return-void
.end method

.method private requestIfMissing(I)V
    .registers 4

    .line 832
    if-ltz p1, :cond_21

    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->total:I

    if-lt p1, v0, :cond_7

    goto :goto_21

    .line 833
    :cond_7
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 834
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    return-void

    .line 835
    :cond_14
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPending:Ljava/util/HashSet;

    invoke-virtual {v1, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    return-void

    .line 836
    :cond_1d
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->requestStripPage(I)V

    .line 837
    return-void

    .line 832
    :cond_21
    :goto_21
    return-void
.end method

.method private requestStripPage(I)V
    .registers 5

    .line 840
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->archive:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    if-nez v0, :cond_5

    return-void

    .line 841
    :cond_5
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 842
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPending:Ljava/util/HashSet;

    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 843
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripEpoch:I

    .line 844
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lde/telekom/epub/ui/manga/MangaReaderActivity$19;

    invoke-direct {v2, p0, p1, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$19;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;II)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 879
    return-void
.end method

.method private savePrefs()V
    .registers 4

    .line 316
    const-string v0, "tolino_manga_reader"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->swipeScroll:Z

    .line 317
    const-string v2, "swipe_scroll"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollPercent:I

    .line 318
    const-string v2, "scroll_percent"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    .line 319
    const-string v2, "continuous"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I

    .line 320
    const-string v2, "zoom_percent"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->darkMode:Z

    .line 321
    const-string v2, "dark_mode"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->contrastIndex:I

    .line 322
    const-string v2, "contrast_index"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 323
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 324
    return-void
.end method

.method private scrollPage(I)V
    .registers 5

    .line 1034
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    if-nez v0, :cond_5

    return-void

    .line 1035
    :cond_5
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/manga/MangaReaderView;->scrollBy(I)Z

    move-result v0

    .line 1036
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reader scroll "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-gez p1, :cond_19

    const-string p1, "up"

    goto :goto_1b

    :cond_19
    const-string p1, "down"

    :goto_1b
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " moved="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TOLINO_MANGA"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1037
    return-void
.end method

.method private scrollStep(I)V
    .registers 4

    .line 1026
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    if-nez v0, :cond_5

    return-void

    .line 1027
    :cond_5
    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaReaderView;->getHeight()I

    move-result v0

    .line 1028
    if-gtz v0, :cond_c

    return-void

    .line 1029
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

    .line 1030
    mul-int p1, p1, v0

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollPage(I)V

    .line 1031
    return-void
.end method

.method private setBarVisible(Z)V
    .registers 5

    .line 1040
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->bar:Landroid/view/View;

    if-eqz v0, :cond_20

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->barVisible:Z

    if-ne v1, p1, :cond_9

    goto :goto_20

    .line 1041
    :cond_9
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->barVisible:Z

    .line 1042
    const/4 v1, 0x0

    if-eqz p1, :cond_10

    const/4 v2, 0x0

    goto :goto_12

    :cond_10
    const/16 v2, 0x8

    :goto_12
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1043
    if-eqz p1, :cond_1a

    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateStatusIcons()V

    .line 1044
    :cond_1a
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->rootView:Landroid/view/View;

    invoke-static {p1, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 1045
    return-void

    .line 1040
    :cond_20
    :goto_20
    return-void
.end method

.method private setContinuousEnabled(Z)V
    .registers 7

    .line 750
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 751
    :cond_5
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    .line 752
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->savePrefs()V

    .line 753
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateControlsUi()V

    .line 754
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

    .line 755
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    if-nez v0, :cond_2c

    return-void

    .line 756
    :cond_2c
    const/high16 v0, 0x42c80000    # 100.0f

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_6a

    .line 757
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->cache:Landroid/util/LruCache;

    iget v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    .line 758
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->recycleCacheRemaining()V

    .line 759
    if-eqz p1, :cond_51

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v3

    if-nez v3, :cond_51

    .line 760
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    invoke-direct {p0, v0, p1, v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->startContinuous(ILandroid/graphics/Bitmap;Z)V

    goto :goto_69

    .line 762
    :cond_51
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    iget v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I

    int-to-float v3, v3

    div-float/2addr v3, v0

    invoke-virtual {p1, v3}, Lde/telekom/epub/ui/manga/MangaReaderView;->setZoom(F)V

    .line 763
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/manga/MangaReaderView;->setContinuous(Z)V

    .line 764
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/manga/MangaReaderView;->clearStrip()V

    .line 765
    iget p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->loadPage(I)V

    .line 767
    :goto_69
    goto :goto_da

    .line 768
    :cond_6a
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    iget v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    .line 769
    iget v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripEpoch:I

    add-int/2addr v3, v1

    iput v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripEpoch:I

    .line 770
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPending:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->clear()V

    .line 771
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/manga/MangaReaderView;->clearStrip()V

    .line 772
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

    .line 773
    if-eqz v3, :cond_a8

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4

    if-nez v4, :cond_a8

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 774
    :cond_a8
    goto :goto_91

    .line 775
    :cond_a9
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 776
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/manga/MangaReaderView;->setContinuous(Z)V

    .line 777
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    iget v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I

    int-to-float v3, v3

    div-float/2addr v3, v0

    invoke-virtual {v1, v3}, Lde/telekom/epub/ui/manga/MangaReaderView;->setZoom(F)V

    .line 778
    if-eqz p1, :cond_d5

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_d5

    .line 779
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->cache:Landroid/util/LruCache;

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 780
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    invoke-direct {p0, v0, p1, v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->display(ILandroid/graphics/Bitmap;Z)V

    goto :goto_da

    .line 782
    :cond_d5
    iget p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->loadPage(I)V

    .line 785
    :goto_da
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->rootView:Landroid/view/View;

    invoke-static {p1, v2}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 786
    return-void
.end method

.method private setControlsVisible(Z)V
    .registers 5

    .line 487
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsPanel:Landroid/view/View;

    if-eqz v0, :cond_4c

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsVisible:Z

    if-ne v0, p1, :cond_9

    goto :goto_4c

    .line 488
    :cond_9
    const/4 v0, 0x0

    if-eqz p1, :cond_13

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationVisible:Z

    if-eqz v1, :cond_13

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setIlluminationVisible(Z)V

    .line 489
    :cond_13
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsVisible:Z

    .line 490
    const-string v1, "TOLINO_MANGA"

    if-eqz p1, :cond_2b

    .line 491
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setBarVisible(Z)V

    .line 492
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateControlsUi()V

    .line 493
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsPanel:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 494
    const-string p1, "controls open"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_37

    .line 496
    :cond_2b
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsPanel:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 497
    const-string p1, "controls close"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 499
    :goto_37
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateActiveHeader()V

    .line 500
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsButton:Landroid/view/View;

    if-eqz p1, :cond_46

    .line 501
    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$16;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$16;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 508
    :cond_46
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->rootView:Landroid/view/View;

    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 509
    return-void

    .line 487
    :cond_4c
    :goto_4c
    return-void
.end method

.method private setCurrentPage(IZ)V
    .registers 5

    .line 1148
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    .line 1149
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->file:Ljava/io/File;

    const/4 v1, 0x1

    add-int/2addr p1, v1

    invoke-static {p0, v0, p1}, Lde/telekom/epub/ui/manga/MangaStore;->savePage(Landroid/content/Context;Ljava/io/File;I)V

    .line 1150
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->turns:I

    add-int/2addr v0, v1

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->turns:I

    .line 1151
    if-nez p2, :cond_17

    rem-int/lit8 v0, v0, 0x4

    if-nez v0, :cond_15

    goto :goto_17

    :cond_15
    const/4 p2, 0x0

    goto :goto_18

    :cond_17
    :goto_17
    const/4 p2, 0x1

    .line 1152
    :goto_18
    if-eqz p2, :cond_1f

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->rootView:Landroid/view/View;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 1153
    :cond_1f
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

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1154
    return-void
.end method

.method private setDarkMode(Z)V
    .registers 4

    .line 537
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->darkMode:Z

    .line 538
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->savePrefs()V

    .line 539
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->applyLook()V

    .line 540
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

    .line 541
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->rootView:Landroid/view/View;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 542
    return-void
.end method

.method private setDividerWidths(III)V
    .registers 5

    .line 680
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->dividerLeft:Landroid/view/View;

    invoke-direct {p0, v0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setViewWidth(Landroid/view/View;I)V

    .line 681
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->dividerGap:Landroid/view/View;

    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setViewWidth(Landroid/view/View;I)V

    .line 682
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->dividerRight:Landroid/view/View;

    invoke-direct {p0, p1, p3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setViewWidth(Landroid/view/View;I)V

    .line 683
    return-void
.end method

.method private setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V
    .registers 4

    .line 295
    const-string v0, "drawable"

    invoke-static {p0, p2, v0}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 296
    if-eqz p2, :cond_b

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 297
    :cond_b
    return-void
.end method

.method private setIlluminationVisible(Z)V
    .registers 5

    .line 512
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationPanel:Landroid/view/View;

    if-eqz v0, :cond_4c

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationVisible:Z

    if-ne v0, p1, :cond_9

    goto :goto_4c

    .line 513
    :cond_9
    const/4 v0, 0x0

    if-eqz p1, :cond_13

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsVisible:Z

    if-eqz v1, :cond_13

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setControlsVisible(Z)V

    .line 514
    :cond_13
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationVisible:Z

    .line 515
    const-string v1, "TOLINO_MANGA"

    if-eqz p1, :cond_2b

    .line 516
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setBarVisible(Z)V

    .line 517
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateIlluminationUi()V

    .line 518
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationPanel:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 519
    const-string p1, "illumination open"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_37

    .line 521
    :cond_2b
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationPanel:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 522
    const-string p1, "illumination close"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 524
    :goto_37
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateActiveHeader()V

    .line 525
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationButton:Landroid/view/View;

    if-eqz p1, :cond_46

    .line 526
    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$17;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$17;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 533
    :cond_46
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->rootView:Landroid/view/View;

    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 534
    return-void

    .line 512
    :cond_4c
    :goto_4c
    return-void
.end method

.method private setLightBrightness(I)V
    .registers 7

    .line 587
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

    .line 588
    return-void
.end method

.method private setLightEnabled(Z)V
    .registers 7

    .line 568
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

    .line 569
    return-void
.end method

.method private setViewWidth(Landroid/view/View;I)V
    .registers 5

    .line 686
    if-nez p1, :cond_3

    return-void

    .line 687
    :cond_3
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 688
    if-nez v0, :cond_a

    return-void

    .line 689
    :cond_a
    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-eq v1, p2, :cond_13

    .line 690
    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 691
    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 693
    :cond_13
    return-void
.end method

.method private setupHeaderDivider()V
    .registers 4

    .line 610
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->borderThickness()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->headerBorder:I

    .line 611
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->divider:Landroid/view/View;

    if-eqz v0, :cond_19

    .line 612
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 613
    if-eqz v0, :cond_19

    .line 614
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->headerBorder:I

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 615
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->divider:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 618
    :cond_19
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->dividerLeft:Landroid/view/View;

    const/high16 v1, -0x1a000000

    if-eqz v0, :cond_22

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 619
    :cond_22
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->dividerRight:Landroid/view/View;

    if-eqz v0, :cond_29

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 620
    :cond_29
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->dividerGap:Landroid/view/View;

    if-eqz v0, :cond_37

    .line 621
    new-instance v1, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$DividerGapDrawable;

    iget v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->headerBorder:I

    invoke-direct {v1, v2}, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$DividerGapDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 623
    :cond_37
    new-instance v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$18;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$18;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    .line 630
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsButton:Landroid/view/View;

    if-eqz v1, :cond_43

    invoke-virtual {v1, v0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 631
    :cond_43
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationButton:Landroid/view/View;

    if-eqz v1, :cond_4a

    invoke-virtual {v1, v0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 632
    :cond_4a
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateHeaderDivider()V

    .line 633
    return-void
.end method

.method private showStatus(Ljava/lang/String;)V
    .registers 4

    .line 1157
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->statusView:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 1158
    :cond_5
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1159
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->statusView:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1160
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->bar:Landroid/view/View;

    if-eqz p1, :cond_17

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1161
    :cond_17
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->barVisible:Z

    .line 1162
    return-void
.end method

.method private startContinuous(ILandroid/graphics/Bitmap;Z)V
    .registers 7

    .line 1129
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    if-nez v0, :cond_10

    .line 1130
    if-eqz p2, :cond_f

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_f

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    .line 1131
    :cond_f
    return-void

    .line 1133
    :cond_10
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->cache:Landroid/util/LruCache;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1134
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripEpoch:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripEpoch:I

    .line 1135
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPending:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    .line 1136
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 1137
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaReaderView;->clearStrip()V

    .line 1138
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderView;->setContinuous(Z)V

    .line 1139
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderView;->setZoom(F)V

    .line 1140
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->recycleCacheRemaining()V

    .line 1141
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1142
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/ui/manga/MangaReaderView;->addStripPage(ILandroid/graphics/Bitmap;)V

    .line 1143
    invoke-direct {p0, p1, p3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setCurrentPage(IZ)V

    .line 1144
    invoke-direct {p0, p1, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->syncContinuous(II)V

    .line 1145
    return-void
.end method

.method private syncContinuous(II)V
    .registers 10

    .line 806
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->archive:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    if-eqz v0, :cond_97

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z

    if-eqz v0, :cond_a

    goto/16 :goto_97

    .line 807
    :cond_a
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->syncBusy:Z

    .line 808
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lastDesiredTop:I

    .line 809
    iput p2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->lastDesiredBottom:I

    .line 810
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 811
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_1e
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_55

    .line 812
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 813
    invoke-direct {p0, v4, p1, p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->inDesired(III)Z

    move-result v5

    if-nez v5, :cond_52

    .line 814
    iget-object v5, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Bitmap;

    .line 815
    iget-object v6, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    if-eqz v6, :cond_47

    invoke-virtual {v6, v4}, Lde/telekom/epub/ui/manga/MangaReaderView;->removeStripPage(I)V

    .line 816
    :cond_47
    if-eqz v5, :cond_52

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4

    if-nez v4, :cond_52

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    .line 811
    :cond_52
    add-int/lit8 v3, v3, 0x1

    goto :goto_1e

    .line 819
    :cond_55
    new-instance v1, Ljava/util/ArrayList;

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPending:Ljava/util/HashSet;

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 820
    const/4 v3, 0x0

    :goto_5d
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_7f

    .line 821
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 822
    invoke-direct {p0, v4, p1, p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->inDesired(III)Z

    move-result v5

    if-nez v5, :cond_7c

    iget-object v5, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPending:Ljava/util/HashSet;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 820
    :cond_7c
    add-int/lit8 v3, v3, 0x1

    goto :goto_5d

    .line 824
    :cond_7f
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->requestIfMissing(I)V

    .line 825
    if-le p2, p1, :cond_87

    invoke-direct {p0, p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->requestIfMissing(I)V

    .line 826
    :cond_87
    add-int/lit8 v1, p2, 0x1

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->requestIfMissing(I)V

    .line 827
    if-lez p1, :cond_94

    if-gt p2, p1, :cond_94

    sub-int/2addr p1, v0

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->requestIfMissing(I)V

    .line 828
    :cond_94
    iput-boolean v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->syncBusy:Z

    .line 829
    return-void

    .line 806
    :cond_97
    :goto_97
    return-void
.end method

.method private turn(I)V
    .registers 4

    .line 1048
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->total:I

    if-lez v0, :cond_34

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    if-eqz v1, :cond_9

    goto :goto_34

    .line 1049
    :cond_9
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    add-int/2addr v1, p1

    .line 1050
    if-ltz v1, :cond_33

    if-lt v1, v0, :cond_11

    goto :goto_33

    .line 1051
    :cond_11
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->cache:Landroid/util/LruCache;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    .line 1052
    if-eqz p1, :cond_2f

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_2f

    .line 1053
    const/4 v0, 0x0

    invoke-direct {p0, v1, p1, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->display(ILandroid/graphics/Bitmap;Z)V

    .line 1054
    add-int/lit8 v1, v1, 0x1

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->prefetch(I)V

    .line 1055
    return-void

    .line 1057
    :cond_2f
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->loadPage(I)V

    .line 1058
    return-void

    .line 1050
    :cond_33
    :goto_33
    return-void

    .line 1048
    :cond_34
    :goto_34
    return-void
.end method

.method private updateActiveHeader()V
    .registers 6

    .line 642
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsButton:Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 643
    :cond_8
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationButton:Landroid/view/View;

    if-eqz v0, :cond_f

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 644
    :cond_f
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->activeButton()Landroid/view/View;

    move-result-object v0

    .line 645
    if-eqz v0, :cond_42

    .line 646
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 647
    const/high16 v2, 0x40400000    # 3.0f

    mul-float v2, v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 648
    const/high16 v4, 0x40c00000    # 6.0f

    mul-float v1, v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 649
    new-instance v3, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$ActiveBorderDrawable;

    iget v4, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->headerBorder:I

    invoke-direct {v3, v4, v2, v1}, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$ActiveBorderDrawable;-><init>(III)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 652
    :cond_42
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateHeaderDivider()V

    .line 653
    return-void
.end method

.method private updateBatteryIcon()V
    .registers 7

    .line 274
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->batteryIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 275
    :cond_5
    const-string v0, "head_battery_full"

    .line 277
    :try_start_7
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v1

    .line 278
    if-eqz v1, :cond_53

    .line 279
    const-string v2, "status"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 280
    const-string v4, "level"

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 281
    const-string v4, "scale"

    const/16 v5, 0x64

    invoke-virtual {v1, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 282
    if-gtz v1, :cond_2e

    const/16 v1, 0x64

    .line 283
    :cond_2e
    mul-int/lit8 v3, v3, 0x64

    div-int/2addr v3, v1

    .line 284
    const/4 v1, 0x2

    if-ne v2, v1, :cond_37

    const-string v0, "head_battery_charging"

    goto :goto_53

    .line 285
    :cond_37
    const/4 v1, 0x5

    if-gt v3, v1, :cond_3d

    const-string v0, "head_battery_empty"

    goto :goto_53

    .line 286
    :cond_3d
    const/16 v1, 0x14

    if-gt v3, v1, :cond_44

    const-string v0, "head_battery_low"

    goto :goto_53

    .line 287
    :cond_44
    const/16 v1, 0x32

    if-gt v3, v1, :cond_4b

    const-string v0, "head_battery_medium1"

    goto :goto_53

    .line 288
    :cond_4b
    const/16 v1, 0x5a

    if-gt v3, v1, :cond_53

    const-string v0, "head_battery_medium2"
    :try_end_51
    .catchall {:try_start_7 .. :try_end_51} :catchall_52

    goto :goto_53

    .line 290
    :catchall_52
    move-exception v1

    :cond_53
    :goto_53
    nop

    .line 291
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->batteryIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 292
    return-void
.end method

.method private updateControlsUi()V
    .registers 6

    .line 467
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsUpdating:Z

    .line 468
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->swipeSwitch:Landroid/widget/CompoundButton;

    if-eqz v1, :cond_c

    iget-boolean v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->swipeScroll:Z

    invoke-virtual {v1, v2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 469
    :cond_c
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuousSwitch:Landroid/widget/CompoundButton;

    if-eqz v1, :cond_15

    iget-boolean v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z

    invoke-virtual {v1, v2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 470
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

    .line 471
    :cond_31
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollBar:Landroid/widget/SeekBar;

    if-eqz v1, :cond_3d

    iget v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollPercent:I

    div-int/lit8 v3, v3, 0xa

    sub-int/2addr v3, v0

    invoke-virtual {v1, v3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 472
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

    .line 473
    :cond_57
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomBar:Landroid/widget/SeekBar;

    if-eqz v0, :cond_64

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I

    div-int/lit8 v1, v1, 0xa

    add-int/lit8 v1, v1, -0x5

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 474
    :cond_64
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsUpdating:Z

    .line 475
    return-void
.end method

.method private updateHeaderDivider()V
    .registers 7

    .line 656
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->dividerLeft:Landroid/view/View;

    if-nez v0, :cond_5

    return-void

    .line 657
    :cond_5
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->activeButton()Landroid/view/View;

    move-result-object v0

    .line 658
    const/4 v1, 0x0

    if-nez v0, :cond_11

    .line 659
    const/4 v0, -0x1

    invoke-direct {p0, v0, v1, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setDividerWidths(III)V

    .line 660
    return-void

    .line 662
    :cond_11
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->bar:Landroid/view/View;

    if-eqz v2, :cond_22

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    if-lez v2, :cond_22

    .line 663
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

    .line 664
    :goto_2c
    const/4 v3, 0x2

    new-array v4, v3, [I

    .line 665
    new-array v3, v3, [I

    .line 666
    invoke-virtual {v0, v4}, Landroid/view/View;->getLocationInWindow([I)V

    .line 667
    iget-object v5, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->bar:Landroid/view/View;

    if-eqz v5, :cond_3b

    invoke-virtual {v5, v3}, Landroid/view/View;->getLocationInWindow([I)V

    .line 668
    :cond_3b
    aget v4, v4, v1

    aget v3, v3, v1

    sub-int/2addr v4, v3

    .line 669
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 670
    if-gtz v0, :cond_4c

    const/high16 v0, 0x42380000    # 46.0f

    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/MangaUi;->px(Landroid/content/Context;F)I

    move-result v0

    .line 671
    :cond_4c
    if-gez v4, :cond_4f

    const/4 v4, 0x0

    .line 672
    :cond_4f
    if-le v4, v2, :cond_52

    move v4, v2

    .line 673
    :cond_52
    add-int v3, v4, v0

    if-le v3, v2, :cond_58

    sub-int v0, v2, v4

    .line 674
    :cond_58
    sub-int/2addr v2, v4

    sub-int/2addr v2, v0

    .line 675
    if-gez v2, :cond_5d

    goto :goto_5e

    :cond_5d
    move v1, v2

    .line 676
    :goto_5e
    invoke-direct {p0, v4, v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setDividerWidths(III)V

    .line 677
    return-void
.end method

.method private updateIlluminationUi()V
    .registers 3

    .line 478
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationUpdating:Z

    .line 479
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationSwitch:Landroid/widget/CompoundButton;

    if-eqz v0, :cond_e

    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->isLightEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 480
    :cond_e
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->brightnessBar:Landroid/widget/SeekBar;

    if-eqz v0, :cond_1d

    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getLightBrightness()I

    move-result v1

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->brightnessToPercent(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 481
    :cond_1d
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->darkSwitch:Landroid/widget/CompoundButton;

    if-eqz v0, :cond_26

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->darkMode:Z

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 482
    :cond_26
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->contrastBar:Landroid/widget/SeekBar;

    if-eqz v0, :cond_2f

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->contrastIndex:I

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 483
    :cond_2f
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationUpdating:Z

    .line 484
    return-void
.end method

.method private updateStatusIcons()V
    .registers 1

    .line 250
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateWifiIcon()V

    .line 251
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateBatteryIcon()V

    .line 252
    return-void
.end method

.method private updateWifiIcon()V
    .registers 5

    .line 255
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->wifiIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 256
    :cond_5
    const-string v0, "head_wifi_disconnected"

    .line 258
    :try_start_7
    const-string v1, "wifi"

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    .line 259
    if-eqz v1, :cond_41

    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v2

    if-eqz v2, :cond_41

    .line 260
    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    .line 261
    if-eqz v1, :cond_41

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_41

    .line 262
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v1

    .line 263
    const/16 v2, -0x3c

    if-lt v1, v2, :cond_2f

    const-string v0, "head_wifi_full"

    goto :goto_41

    .line 264
    :cond_2f
    const/16 v2, -0x46

    if-lt v1, v2, :cond_36

    const-string v0, "head_wifi_high"

    goto :goto_41

    .line 265
    :cond_36
    const/16 v2, -0x50

    if-lt v1, v2, :cond_3d

    const-string v0, "head_wifi_low"

    goto :goto_41

    .line 266
    :cond_3d
    const-string v0, "head_wifi_zero"
    :try_end_3f
    .catchall {:try_start_7 .. :try_end_3f} :catchall_40

    goto :goto_41

    .line 269
    :catchall_40
    move-exception v1

    :cond_41
    :goto_41
    nop

    .line 270
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->wifiIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 271
    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .registers 3

    .line 697
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsVisible:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    .line 698
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setControlsVisible(Z)V

    .line 699
    return-void

    .line 701
    :cond_9
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationVisible:Z

    if-eqz v0, :cond_11

    .line 702
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setIlluminationVisible(Z)V

    .line 703
    return-void

    .line 705
    :cond_11
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    .line 706
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 5

    .line 128
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 129
    const-string p1, "activity_manga_reader"

    const-string v0, "layout"

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 130
    if-nez p1, :cond_18

    .line 131
    const-string p1, "TOLINO_MANGA"

    const-string v0, "activity_manga_reader layout missing"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->finish()V

    .line 133
    return-void

    .line 135
    :cond_18
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setContentView(I)V

    .line 136
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 138
    const-string p1, "manga_reader_root"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->rootView:Landroid/view/View;

    .line 139
    const-string p1, "manga_reader_page_view"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/manga/MangaReaderView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    .line 140
    const-string p1, "manga_reader_bar"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->bar:Landroid/view/View;

    .line 141
    const-string p1, "manga_reader_wifi"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->wifiIcon:Landroid/widget/ImageView;

    .line 142
    const-string p1, "manga_reader_battery"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->batteryIcon:Landroid/widget/ImageView;

    .line 143
    const-string p1, "manga_reader_status"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->statusView:Landroid/widget/TextView;

    .line 144
    const-string p1, "manga_reader_controls_panel"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsPanel:Landroid/view/View;

    .line 145
    const-string p1, "manga_reader_controls"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsButton:Landroid/view/View;

    .line 146
    const-string p1, "manga_reader_illumination_panel"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationPanel:Landroid/view/View;

    .line 147
    const-string p1, "manga_reader_illumination"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationButton:Landroid/view/View;

    .line 148
    const-string p1, "manga_reader_illumination_switch"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CompoundButton;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationSwitch:Landroid/widget/CompoundButton;

    .line 149
    const-string p1, "manga_reader_brightness_seekbar"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/SeekBar;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->brightnessBar:Landroid/widget/SeekBar;

    .line 150
    const-string p1, "manga_reader_dark_switch"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CompoundButton;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->darkSwitch:Landroid/widget/CompoundButton;

    .line 151
    const-string p1, "manga_reader_contrast_seekbar"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/SeekBar;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->contrastBar:Landroid/widget/SeekBar;

    .line 152
    const-string p1, "manga_reader_divider"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->divider:Landroid/view/View;

    .line 153
    const-string p1, "manga_reader_divider_left"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->dividerLeft:Landroid/view/View;

    .line 154
    const-string p1, "manga_reader_divider_gap"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->dividerGap:Landroid/view/View;

    .line 155
    const-string p1, "manga_reader_divider_right"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->dividerRight:Landroid/view/View;

    .line 156
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->setupHeaderDivider()V

    .line 157
    const-string p1, "manga_reader_swipe_switch"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CompoundButton;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->swipeSwitch:Landroid/widget/CompoundButton;

    .line 158
    const-string p1, "manga_reader_continuous_switch"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CompoundButton;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuousSwitch:Landroid/widget/CompoundButton;

    .line 159
    const-string p1, "manga_reader_scroll_seekbar"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/SeekBar;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollBar:Landroid/widget/SeekBar;

    .line 160
    const-string p1, "manga_reader_zoom_seekbar"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/SeekBar;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomBar:Landroid/widget/SeekBar;

    .line 161
    const-string p1, "manga_reader_scroll_value"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollValue:Landroid/widget/TextView;

    .line 162
    const-string p1, "manga_reader_zoom_value"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomValue:Landroid/widget/TextView;

    .line 164
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->loadPrefs()V

    .line 165
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->bindControls()V

    .line 167
    const-string p1, "manga_reader_back"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 168
    if-eqz p1, :cond_17d

    .line 169
    new-instance v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$1;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 176
    :cond_17d
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    if-eqz p1, :cond_1a1

    .line 177
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/manga/MangaReaderView;->setZoom(F)V

    .line 178
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->applyLook()V

    .line 179
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    new-instance v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$2;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/manga/MangaReaderView;->setListener(Lde/telekom/epub/ui/manga/MangaReaderView$Listener;)V

    .line 185
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->pageView:Lde/telekom/epub/ui/manga/MangaReaderView;

    new-instance v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$3;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/manga/MangaReaderView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 193
    :cond_1a1
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    .line 194
    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->targetW:I

    .line 196
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-nez p1, :cond_1b5

    const/4 p1, 0x0

    goto :goto_1bf

    :cond_1b5
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "path"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 197
    :goto_1bf
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_1c7

    goto :goto_1d1

    :cond_1c7
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "page"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 198
    :goto_1d1
    if-eqz p1, :cond_202

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1da

    goto :goto_202

    .line 202
    :cond_1da
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->file:Ljava/io/File;

    .line 203
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_1fe

    .line 204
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

    .line 205
    return-void

    .line 207
    :cond_1fe
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->openVolume(I)V

    .line 208
    return-void

    .line 199
    :cond_202
    :goto_202
    const-string p1, "No manga file."

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->showStatus(Ljava/lang/String;)V

    .line 200
    return-void
.end method

.method protected onDestroy()V
    .registers 4

    .line 1166
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z

    .line 1167
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->gen:I

    add-int/2addr v1, v0

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->gen:I

    .line 1168
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripEpoch:I

    add-int/2addr v1, v0

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripEpoch:I

    .line 1169
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPending:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    .line 1170
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_34

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    .line 1171
    if-eqz v1, :cond_33

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_33

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 1172
    :cond_33
    goto :goto_1c

    .line 1173
    :cond_34
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->stripPages:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 1174
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->cache:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    .line 1175
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->archive:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    .line 1176
    const/4 v1, 0x0

    iput-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->archive:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    .line 1177
    if-eqz v0, :cond_4f

    .line 1178
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;Lde/telekom/epub/ui/manga/MangaPages$Archive;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1185
    :cond_4f
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->worker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 1186
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 1187
    return-void
.end method

.method protected onPause()V
    .registers 3

    .line 219
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 220
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_10

    .line 222
    :try_start_7
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_b

    goto :goto_c

    .line 223
    :catchall_b
    move-exception v0

    :goto_c
    nop

    .line 224
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 226
    :cond_10
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->file:Ljava/io/File;

    if-eqz v0, :cond_1f

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->total:I

    if-lez v1, :cond_1f

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity;->current:I

    add-int/lit8 v1, v1, 0x1

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/manga/MangaStore;->savePage(Landroid/content/Context;Ljava/io/File;I)V

    .line 227
    :cond_1f
    return-void
.end method

.method protected onResume()V
    .registers 1

    .line 212
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 213
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->registerStatus()V

    .line 214
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateStatusIcons()V

    .line 215
    return-void
.end method
