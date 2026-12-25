.class public final Lde/telekom/epub/ui/manga/MangaDetailActivity;
.super Landroid/app/Activity;
.source "MangaDetailActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;
    }
.end annotation


# static fields
.field private static final HEADER_MENU_POINTER_RIGHT_PX:I = 0x11

.field private static final HEADER_MENU_POINTER_WIDTH_PX:I = 0x1b

.field private static final HEADER_MENU_WIDTH_PX:I = 0x118

.field private static final PAGE_SIZE:I = 0x6

.field private static final REFRESH_EVERY_TURNS:I = 0x4

.field private static final TAG:Ljava/lang/String; = "TOLINO_MANGA"


# instance fields
.field private volatile activeJobId:Ljava/lang/String;

.field private final availableChapters:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;",
            ">;"
        }
    .end annotation
.end field

.field private batteryIcon:Landroid/widget/ImageView;

.field private bridgeStartedByUs:Z

.field private busyChapterId:Ljava/lang/String;

.field private cancelSelectButton:Landroid/widget/TextView;

.field private final chapterProgress:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private continueButton:Landroid/widget/TextView;

.field private countView:Landroid/widget/TextView;

.field private coverBusy:Z

.field private coverMenu:Landroid/widget/PopupWindow;

.field private coverView:Landroid/widget/ImageView;

.field private deleteSelectedButton:Landroid/widget/TextView;

.field private destroyed:Z

.field private final handler:Landroid/os/Handler;

.field private headerActions:Landroid/view/View;

.field private headerCoverBox:Landroid/view/View;

.field private headerInfo:Landroid/view/View;

.field private headerMenu:Landroid/widget/PopupWindow;

.field private headerView:Landroid/view/View;

.field private hideRead:Z

.field private final io:Ljava/util/concurrent/ExecutorService;

.field private lastProgressRefresh:J

.field private libInfo:Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

.field private list:Landroid/widget/LinearLayout;

.field private loadGen:I

.field private menuButton:Landroid/widget/ImageView;

.field private metadataBusy:Z

.field private nameView:Landroid/widget/TextView;

.field private nextButton:Landroid/view/View;

.field private final onlineChapters:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;",
            ">;"
        }
    .end annotation
.end field

.field private onlineError:Ljava/lang/String;

.field private onlineGen:I

.field private onlineLoaded:Z

.field private onlineLoading:Z

.field private final onlineRaw:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private final onlineRows:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final orderedVolumes:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/manga/MangaStore$Volume;",
            ">;"
        }
    .end annotation
.end field

.field private page:I

.field private pageLabel:Landroid/widget/TextView;

.field private placeholder:Landroid/widget/TextView;

.field private prevButton:Landroid/view/View;

.field private progressBar:Landroid/widget/ProgressBar;

.field private progressText:Landroid/widget/TextView;

.field private rootView:Landroid/view/View;

.field private selectActions:Landroid/view/View;

.field private selectMode:Z

.field private final selectedVolumes:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private series:Lde/telekom/epub/ui/manga/MangaStore$Series;

.field private seriesId:Ljava/lang/String;

.field private sortButton:Landroid/widget/ImageView;

.field private sortDescending:Z

.field private statusIcons:Landroid/view/View;

.field private statusReceiver:Landroid/content/BroadcastReceiver;

.field private statusText:Landroid/widget/TextView;

.field private swipe:Lde/telekom/epub/ui/manga/MangaSwipe;

.field private tab:I

.field private tabAvailable:Landroid/view/View;

.field private tabAvailableLabel:Landroid/widget/TextView;

.field private tabDownloaded:Landroid/view/View;

.field private tabDownloadedLabel:Landroid/widget/TextView;

.field private turns:I

.field private volumeMenu:Landroid/widget/PopupWindow;

.field private wifiIcon:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 47
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 55
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->handler:Landroid/os/Handler;

    .line 85
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->orderedVolumes:Ljava/util/ArrayList;

    .line 86
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->sortDescending:Z

    .line 87
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    .line 88
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->turns:I

    .line 89
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->loadGen:I

    .line 90
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->destroyed:Z

    .line 94
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->coverBusy:Z

    .line 95
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->metadataBusy:Z

    .line 96
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->selectMode:Z

    .line 97
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->hideRead:Z

    .line 98
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->selectedVolumes:Ljava/util/HashSet;

    .line 104
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->tab:I

    .line 106
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineRaw:Ljava/util/ArrayList;

    .line 107
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineChapters:Ljava/util/ArrayList;

    .line 108
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->availableChapters:Ljava/util/ArrayList;

    .line 109
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->chapterProgress:Ljava/util/HashMap;

    .line 110
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineRows:Ljava/util/HashMap;

    .line 111
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineLoading:Z

    .line 112
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineLoaded:Z

    .line 113
    const/4 v1, 0x0

    iput-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineError:Ljava/lang/String;

    .line 114
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineGen:I

    .line 115
    iput-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->busyChapterId:Ljava/lang/String;

    .line 116
    iput-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->activeJobId:Ljava/lang/String;

    .line 117
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->bridgeStartedByUs:Z

    .line 118
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->lastProgressRefresh:J

    .line 119
    new-instance v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$1;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newCachedThreadPool(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->io:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/manga/MangaDetailActivity;I)V
    .registers 2

    .line 47
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->turn(I)V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Z
    .registers 1

    .line 47
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->selectMode:Z

    return p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 1

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->orderVolumes()V

    return-void
.end method

.method static synthetic access$102(Lde/telekom/epub/ui/manga/MangaDetailActivity;Z)Z
    .registers 2

    .line 47
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->selectMode:Z

    return p1
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 1

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->sortOnlineChapters()V

    return-void
.end method

.method static synthetic access$1202(Lde/telekom/epub/ui/manga/MangaDetailActivity;I)I
    .registers 2

    .line 47
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    return p1
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/manga/MangaDetailActivity;)I
    .registers 1

    .line 47
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->turns:I

    return p0
.end method

.method static synthetic access$1308(Lde/telekom/epub/ui/manga/MangaDetailActivity;)I
    .registers 3

    .line 47
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->turns:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->turns:I

    return v0
.end method

.method static synthetic access$1400(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 1

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->renderCurrent()V

    return-void
.end method

.method static synthetic access$1500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/view/View;
    .registers 1

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 1

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->updateStatusIcons()V

    return-void
.end method

.method static synthetic access$1700(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Ljava/lang/String;
    .registers 1

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->seriesId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Z
    .registers 1

    .line 47
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->destroyed:Z

    return p0
.end method

.method static synthetic access$1900(Lde/telekom/epub/ui/manga/MangaDetailActivity;)I
    .registers 1

    .line 47
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->loadGen:I

    return p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/manga/MangaDetailActivity;Landroid/view/View;)V
    .registers 2

    .line 47
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->showCoverMenu(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$2000(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Lde/telekom/epub/ui/manga/MangaStore$Series;
    .registers 1

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    return-object p0
.end method

.method static synthetic access$2002(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaStore$Series;)Lde/telekom/epub/ui/manga/MangaStore$Series;
    .registers 2

    .line 47
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    return-object p1
.end method

.method static synthetic access$2100(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 1

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->bindSeries()V

    return-void
.end method

.method static synthetic access$2200(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/os/Handler;
    .registers 1

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$2300(Lde/telekom/epub/ui/manga/MangaDetailActivity;ILjava/lang/String;)V
    .registers 3

    .line 47
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->postOnlineError(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$2400(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Z
    .registers 1

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->ensureBridgeAlive()Z

    move-result p0

    return p0
.end method

.method static synthetic access$2500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)I
    .registers 1

    .line 47
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineGen:I

    return p0
.end method

.method static synthetic access$2602(Lde/telekom/epub/ui/manga/MangaDetailActivity;Z)Z
    .registers 2

    .line 47
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineLoading:Z

    return p1
.end method

.method static synthetic access$2702(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 47
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineError:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2800(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lorg/json/JSONArray;)V
    .registers 2

    .line 47
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->buildOnlineChapters(Lorg/json/JSONArray;)V

    return-void
.end method

.method static synthetic access$2902(Lde/telekom/epub/ui/manga/MangaDetailActivity;Z)Z
    .registers 2

    .line 47
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineLoaded:Z

    return p1
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/manga/MangaDetailActivity;I)V
    .registers 2

    .line 47
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->setTab(I)V

    return-void
.end method

.method static synthetic access$3000(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;)V
    .registers 2

    .line 47
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->setStatusText(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3100(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 1

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->renderAvailable()V

    return-void
.end method

.method static synthetic access$3200(Lorg/json/JSONObject;)D
    .registers 3

    .line 47
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->chapterNumber(Lorg/json/JSONObject;)D

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$3300(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;)V
    .registers 2

    .line 47
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->downloadChapter(Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;)V

    return-void
.end method

.method static synthetic access$3402(Lde/telekom/epub/ui/manga/MangaDetailActivity;Z)Z
    .registers 2

    .line 47
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->bridgeStartedByUs:Z

    return p1
.end method

.method static synthetic access$3500(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 47
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->finishChapterDownload(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3600(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 47
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->parseJobId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3702(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 47
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->activeJobId:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$3800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Ljava/lang/String;
    .registers 1

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->busyChapterId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$3802(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 47
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->busyChapterId:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$3900(J)V
    .registers 2

    .line 47
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->sleepQuiet(J)V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 1

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->openContinue()V

    return-void
.end method

.method static synthetic access$4000(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;IZ)V
    .registers 4

    .line 47
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->postChapterProgress(Ljava/lang/String;IZ)V

    return-void
.end method

.method static synthetic access$4100(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Ljava/util/HashMap;
    .registers 1

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->chapterProgress:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$4200(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Ljava/util/HashMap;
    .registers 1

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineRows:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$4300(Lde/telekom/epub/ui/manga/MangaDetailActivity;)J
    .registers 3

    .line 47
    iget-wide v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->lastProgressRefresh:J

    return-wide v0
.end method

.method static synthetic access$4302(Lde/telekom/epub/ui/manga/MangaDetailActivity;J)J
    .registers 3

    .line 47
    iput-wide p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->lastProgressRefresh:J

    return-wide p1
.end method

.method static synthetic access$4400(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 1

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->loadSeries()V

    return-void
.end method

.method static synthetic access$4500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 1

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->bindCover()V

    return-void
.end method

.method static synthetic access$4600(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaStore$Volume;)V
    .registers 2

    .line 47
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->toggleSelected(Lde/telekom/epub/ui/manga/MangaStore$Volume;)V

    return-void
.end method

.method static synthetic access$4700(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaStore$Volume;Landroid/view/View;)V
    .registers 3

    .line 47
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->showVolumeMenu(Lde/telekom/epub/ui/manga/MangaStore$Volume;Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$4800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 1

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->enterSelectMode()V

    return-void
.end method

.method static synthetic access$4900(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 1

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->dismissHeaderMenu()V

    return-void
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/manga/MangaDetailActivity;Landroid/view/View;)V
    .registers 2

    .line 47
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->showHeaderMenu(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$5000(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 1

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->toggleHideRead()V

    return-void
.end method

.method static synthetic access$5100(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 1

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->refreshAniListMetadata()V

    return-void
.end method

.method static synthetic access$5200(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 1

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->confirmRemoveFromLibrary()V

    return-void
.end method

.method static synthetic access$5300(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 1

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->confirmDeleteSeries()V

    return-void
.end method

.method static synthetic access$5400(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/widget/PopupWindow;
    .registers 1

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->headerMenu:Landroid/widget/PopupWindow;

    return-object p0
.end method

.method static synthetic access$5402(Lde/telekom/epub/ui/manga/MangaDetailActivity;Landroid/widget/PopupWindow;)Landroid/widget/PopupWindow;
    .registers 2

    .line 47
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->headerMenu:Landroid/widget/PopupWindow;

    return-object p1
.end method

.method static synthetic access$5500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 1

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->dismissCoverMenu()V

    return-void
.end method

.method static synthetic access$5600(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 1

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->downloadAniListCover()V

    return-void
.end method

.method static synthetic access$5700(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 1

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->downloadSourceCover()V

    return-void
.end method

.method static synthetic access$5800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 1

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->removeCoverArt()V

    return-void
.end method

.method static synthetic access$5900(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/widget/PopupWindow;
    .registers 1

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->coverMenu:Landroid/widget/PopupWindow;

    return-object p0
.end method

.method static synthetic access$5902(Lde/telekom/epub/ui/manga/MangaDetailActivity;Landroid/widget/PopupWindow;)Landroid/widget/PopupWindow;
    .registers 2

    .line 47
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->coverMenu:Landroid/widget/PopupWindow;

    return-object p1
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 1

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->exitSelectMode()V

    return-void
.end method

.method static synthetic access$6002(Lde/telekom/epub/ui/manga/MangaDetailActivity;Z)Z
    .registers 2

    .line 47
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->coverBusy:Z

    return p1
.end method

.method static synthetic access$6100(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 47
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->showCoverMessage(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$6202(Lde/telekom/epub/ui/manga/MangaDetailActivity;Z)Z
    .registers 2

    .line 47
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->metadataBusy:Z

    return p1
.end method

.method static synthetic access$6300(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 1

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->removeFromLibrary()V

    return-void
.end method

.method static synthetic access$6400(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 1

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->deleteWholeSeries()V

    return-void
.end method

.method static synthetic access$6500(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/util/ArrayList;)V
    .registers 2

    .line 47
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->deleteSelectedVolumes(Ljava/util/ArrayList;)V

    return-void
.end method

.method static synthetic access$6600(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Ljava/util/HashSet;
    .registers 1

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->selectedVolumes:Ljava/util/HashSet;

    return-object p0
.end method

.method static synthetic access$6700(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 1

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->updateSelectionHeader()V

    return-void
.end method

.method static synthetic access$6800(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaStore$Volume;Z)V
    .registers 3

    .line 47
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->markVolume(Lde/telekom/epub/ui/manga/MangaStore$Volume;Z)V

    return-void
.end method

.method static synthetic access$6900(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaStore$Volume;)V
    .registers 2

    .line 47
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->confirmDeleteVolume(Lde/telekom/epub/ui/manga/MangaStore$Volume;)V

    return-void
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 1

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->confirmDeleteSelected()V

    return-void
.end method

.method static synthetic access$7000(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/widget/PopupWindow;
    .registers 1

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->volumeMenu:Landroid/widget/PopupWindow;

    return-object p0
.end method

.method static synthetic access$7002(Lde/telekom/epub/ui/manga/MangaDetailActivity;Landroid/widget/PopupWindow;)Landroid/widget/PopupWindow;
    .registers 2

    .line 47
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->volumeMenu:Landroid/widget/PopupWindow;

    return-object p1
.end method

.method static synthetic access$7100(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaStore$Volume;)V
    .registers 2

    .line 47
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->deleteVolume(Lde/telekom/epub/ui/manga/MangaStore$Volume;)V

    return-void
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Z
    .registers 1

    .line 47
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->sortDescending:Z

    return p0
.end method

.method static synthetic access$802(Lde/telekom/epub/ui/manga/MangaDetailActivity;Z)Z
    .registers 2

    .line 47
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->sortDescending:Z

    return p1
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 1

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->updateSortButton()V

    return-void
.end method

.method private applyHeaderMode()V
    .registers 11

    .line 494
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->headerView:Landroid/view/View;

    if-nez v0, :cond_5

    return-void

    .line 495
    :cond_5
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lez v1, :cond_d

    const/4 v1, 0x1

    goto :goto_e

    :cond_d
    const/4 v1, 0x0

    .line 496
    :goto_e
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const/16 v4, 0x8

    if-eqz v0, :cond_40

    .line 497
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->headerView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v1, :cond_21

    const/16 v5, 0x62

    goto :goto_23

    :cond_21
    const/16 v5, 0x100

    :goto_23
    iput v5, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 498
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->headerView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v5

    const/4 v6, 0x6

    if-eqz v1, :cond_30

    const/4 v7, 0x6

    goto :goto_32

    :cond_30
    const/16 v7, 0x8

    :goto_32
    iget-object v8, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->headerView:Landroid/view/View;

    .line 499
    invoke-virtual {v8}, Landroid/view/View;->getPaddingRight()I

    move-result v8

    if-eqz v1, :cond_3b

    goto :goto_3d

    :cond_3b
    const/16 v6, 0x8

    .line 498
    :goto_3d
    invoke-virtual {v0, v5, v7, v8, v6}, Landroid/view/View;->setPadding(IIII)V

    .line 501
    :cond_40
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->headerCoverBox:Landroid/view/View;

    const/4 v5, 0x5

    if-eqz v0, :cond_7c

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_7c

    .line 502
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->headerCoverBox:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v1, :cond_56

    const/16 v6, 0x3a

    goto :goto_58

    :cond_56
    const/16 v6, 0xa2

    :goto_58
    iput v6, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 503
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->headerCoverBox:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v1, :cond_65

    const/16 v6, 0x56

    goto :goto_67

    :cond_65
    const/16 v6, 0xec

    :goto_67
    iput v6, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 504
    if-eqz v1, :cond_72

    .line 505
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->headerCoverBox:Landroid/view/View;

    const/4 v6, 0x2

    invoke-virtual {v0, v6, v6, v6, v6}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_77

    .line 507
    :cond_72
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->headerCoverBox:Landroid/view/View;

    invoke-virtual {v0, v5, v5, v4, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 509
    :goto_77
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->headerCoverBox:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    .line 511
    :cond_7c
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->headerInfo:Landroid/view/View;

    if-eqz v0, :cond_a8

    .line 512
    instance-of v6, v0, Landroid/widget/LinearLayout;

    if-eqz v6, :cond_90

    .line 513
    check-cast v0, Landroid/widget/LinearLayout;

    if-eqz v1, :cond_8b

    .line 514
    const/16 v6, 0x10

    goto :goto_8d

    :cond_8b
    const/16 v6, 0x30

    .line 513
    :goto_8d
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 516
    :cond_90
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->headerInfo:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v6

    const/4 v7, 0x4

    if-eqz v1, :cond_9b

    const/4 v8, 0x0

    goto :goto_9c

    :cond_9b
    const/4 v8, 0x4

    :goto_9c
    iget-object v9, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->headerInfo:Landroid/view/View;

    .line 517
    invoke-virtual {v9}, Landroid/view/View;->getPaddingRight()I

    move-result v9

    if-eqz v1, :cond_a5

    const/4 v7, 0x0

    .line 516
    :cond_a5
    invoke-virtual {v0, v6, v8, v9, v7}, Landroid/view/View;->setPadding(IIII)V

    .line 519
    :cond_a8
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->nameView:Landroid/widget/TextView;

    if-eqz v0, :cond_d3

    .line 520
    if-eqz v1, :cond_b0

    const/4 v6, 0x1

    goto :goto_b1

    :cond_b0
    const/4 v6, 0x3

    :goto_b1
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 521
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->nameView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 522
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->nameView:Landroid/widget/TextView;

    if-eqz v1, :cond_c0

    const/high16 v6, 0x41a80000    # 21.0f

    goto :goto_c2

    :cond_c0
    const/high16 v6, 0x41c80000    # 25.0f

    :goto_c2
    invoke-virtual {v0, v3, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 523
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->nameView:Landroid/widget/TextView;

    if-eqz v1, :cond_cc

    const/high16 v6, 0x3f800000    # 1.0f

    goto :goto_cf

    :cond_cc
    const v6, 0x3f733333    # 0.95f

    :goto_cf
    const/4 v7, 0x0

    invoke-virtual {v0, v7, v6}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 525
    :cond_d3
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->countView:Landroid/widget/TextView;

    if-eqz v0, :cond_e0

    .line 526
    if-eqz v1, :cond_dc

    const/16 v6, 0x8

    goto :goto_dd

    :cond_dc
    const/4 v6, 0x0

    :goto_dd
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 528
    :cond_e0
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->progressText:Landroid/widget/TextView;

    if-eqz v0, :cond_ed

    .line 529
    if-eqz v1, :cond_e9

    const/16 v6, 0x8

    goto :goto_ea

    :cond_e9
    const/4 v6, 0x0

    :goto_ea
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 531
    :cond_ed
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->progressBar:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_124

    invoke-virtual {v0}, Landroid/widget/ProgressBar;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_124

    .line 532
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0}, Landroid/widget/ProgressBar;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v1, :cond_102

    const/16 v6, 0x8

    goto :goto_104

    :cond_102
    const/16 v6, 0xa

    :goto_104
    iput v6, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 533
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0}, Landroid/widget/ProgressBar;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v0, v0, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v0, :cond_11f

    .line 534
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0}, Landroid/widget/ProgressBar;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v1, :cond_11b

    goto :goto_11d

    :cond_11b
    const/16 v5, 0xe

    :goto_11d
    iput v5, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 536
    :cond_11f
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0}, Landroid/widget/ProgressBar;->requestLayout()V

    .line 538
    :cond_124
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->placeholder:Landroid/widget/TextView;

    if-eqz v0, :cond_132

    .line 539
    if-eqz v1, :cond_12d

    const/high16 v5, 0x41600000    # 14.0f

    goto :goto_12f

    :cond_12d
    const/high16 v5, 0x42000000    # 32.0f

    :goto_12f
    invoke-virtual {v0, v3, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 541
    :cond_132
    if-nez v1, :cond_13b

    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->continueVolume()Lde/telekom/epub/ui/manga/MangaStore$Volume;

    move-result-object v0

    if-eqz v0, :cond_13b

    goto :goto_13c

    :cond_13b
    const/4 v2, 0x0

    .line 542
    :goto_13c
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->continueButton:Landroid/widget/TextView;

    if-eqz v0, :cond_149

    .line 543
    if-eqz v2, :cond_144

    const/4 v1, 0x0

    goto :goto_146

    :cond_144
    const/16 v1, 0x8

    :goto_146
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 545
    :cond_149
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->headerActions:Landroid/view/View;

    if-eqz v0, :cond_155

    .line 546
    if-eqz v2, :cond_150

    goto :goto_152

    :cond_150
    const/16 v3, 0x8

    :goto_152
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 548
    :cond_155
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->headerView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    .line 549
    return-void
.end method

.method private applyLightButton()V
    .registers 7

    .line 333
    :try_start_0
    const-string v0, "de.telekom.epub.ui.activities.LightButton"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 334
    const-string v1, "apply"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/app/Activity;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p0, v1, v5

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1c
    .catchall {:try_start_0 .. :try_end_1c} :catchall_1d

    .line 337
    goto :goto_36

    .line 335
    :catchall_1d
    move-exception v0

    .line 336
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "light button unavailable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_MANGA"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 338
    :goto_36
    return-void
.end method

.method private bindCover()V
    .registers 8

    .line 1152
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->coverView:Landroid/widget/ImageView;

    if-eqz v0, :cond_28

    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    if-nez v4, :cond_9

    goto :goto_28

    .line 1153
    :cond_9
    nop

    .line 1154
    iget-object v1, v4, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 1155
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->coverView:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1156
    iget-object v5, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->coverView:Landroid/widget/ImageView;

    .line 1157
    iget-object v6, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->placeholder:Landroid/widget/TextView;

    .line 1158
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    .line 1159
    new-instance v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$26;

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/ui/manga/MangaDetailActivity$26;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;Landroid/widget/ImageView;Landroid/widget/TextView;)V

    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaStore;->runAsync(Ljava/lang/Runnable;)V

    .line 1177
    return-void

    .line 1152
    :cond_28
    :goto_28
    return-void
.end method

.method private bindSeries()V
    .registers 8

    .line 1081
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-nez v0, :cond_44

    .line 1082
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->orderedVolumes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1083
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->libInfo:Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

    .line 1084
    iput-boolean v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineLoading:Z

    .line 1085
    iput-boolean v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineLoaded:Z

    .line 1086
    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineError:Ljava/lang/String;

    .line 1087
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineRaw:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1088
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineChapters:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1089
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->availableChapters:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1090
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->nameView:Landroid/widget/TextView;

    if-eqz v0, :cond_2d

    const-string v2, "Series not found"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1091
    :cond_2d
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->continueButton:Landroid/widget/TextView;

    if-eqz v0, :cond_34

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1092
    :cond_34
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->list:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_3b

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1093
    :cond_3b
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->updateTabs()V

    .line 1094
    const-string v0, ""

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->setStatusText(Ljava/lang/String;)V

    .line 1095
    return-void

    .line 1097
    :cond_44
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->orderVolumes()V

    .line 1098
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaStore;->libraryInfoForSeries(Lde/telekom/epub/ui/manga/MangaStore$Series;)Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->libInfo:Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

    .line 1099
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->nameView:Landroid/widget/TextView;

    if-eqz v0, :cond_5a

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v3, v3, Lde/telekom/epub/ui/manga/MangaStore$Series;->title:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1100
    :cond_5a
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->countView:Landroid/widget/TextView;

    const/4 v3, 0x1

    if-eqz v0, :cond_b2

    .line 1101
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6c

    .line 1102
    const-string v0, "NO DOWNLOADED CHAPTERS"

    goto :goto_94

    .line 1103
    :cond_6c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v4, v4, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1104
    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v4, v4, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ne v4, v3, :cond_8a

    const-string v4, " VOLUME"

    goto :goto_8c

    :cond_8a
    const-string v4, " VOLUMES"

    :goto_8c
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1105
    :goto_94
    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-boolean v4, v4, Lde/telekom/epub/ui/manga/MangaStore$Series;->library:Z

    if-eqz v4, :cond_ad

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " \u00b7 IN LIBRARY"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1106
    :cond_ad
    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->countView:Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1108
    :cond_b2
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->progressBar:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_bf

    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    invoke-virtual {v4}, Lde/telekom/epub/ui/manga/MangaStore$Series;->percent()I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 1109
    :cond_bf
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->progressText:Landroid/widget/TextView;

    if-eqz v0, :cond_127

    .line 1110
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->status:I

    const/4 v4, 0x2

    if-ne v0, v4, :cond_cd

    const-string v0, "FINISHED"

    goto :goto_d8

    .line 1111
    :cond_cd
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->status:I

    if-ne v0, v3, :cond_d6

    const-string v0, "READING"

    goto :goto_d8

    :cond_d6
    const-string v0, "UNREAD"

    .line 1112
    :goto_d8
    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget v4, v4, Lde/telekom/epub/ui/manga/MangaStore$Series;->totalPages:I

    if-lez v4, :cond_104

    .line 1113
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget v4, v4, Lde/telekom/epub/ui/manga/MangaStore$Series;->readPages:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " / "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget v4, v4, Lde/telekom/epub/ui/manga/MangaStore$Series;->totalPages:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " pages"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_105

    .line 1114
    :cond_104
    nop

    .line 1115
    :goto_105
    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->progressText:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    invoke-virtual {v6}, Lde/telekom/epub/ui/manga/MangaStore$Series;->percent()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "% \u00b7 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1117
    :cond_127
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->continueButton:Landroid/widget/TextView;

    if-eqz v0, :cond_138

    .line 1118
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->continueVolume()Lde/telekom/epub/ui/manga/MangaStore$Volume;

    move-result-object v0

    .line 1119
    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->continueButton:Landroid/widget/TextView;

    if-nez v0, :cond_134

    goto :goto_135

    :cond_134
    const/4 v1, 0x0

    :goto_135
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1121
    :cond_138
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->placeholder:Landroid/widget/TextView;

    if-eqz v0, :cond_148

    .line 1122
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->format:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1123
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->placeholder:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1125
    :cond_148
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->bindCover()V

    .line 1126
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->updateTabs()V

    .line 1127
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->pageCount()I

    move-result v1

    if-lt v0, v1, :cond_15d

    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->pageCount()I

    move-result v0

    sub-int/2addr v0, v3

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    .line 1128
    :cond_15d
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    if-gez v0, :cond_163

    iput v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    .line 1129
    :cond_163
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->renderCurrent()V

    .line 1130
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-boolean v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->folder:Z

    if-eqz v0, :cond_187

    .line 1131
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    .line 1132
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v3, v3, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v3, v3, Lde/telekom/epub/ui/manga/MangaStore$Series;->title:Ljava/lang/String;

    new-instance v4, Lde/telekom/epub/ui/manga/MangaDetailActivity$25;

    invoke-direct {v4, p0, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$25;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaStore$Series;)V

    invoke-static {v1, v2, v3, v4}, Lde/telekom/epub/ui/manga/AniListSync;->fetchMetadataIfMissingAsync(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Lde/telekom/epub/ui/manga/AniListSync$Callback;)V

    .line 1149
    :cond_187
    return-void
.end method

.method private buildOnlineChapters(Lorg/json/JSONArray;)V
    .registers 5

    .line 629
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineRaw:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 630
    if-eqz p1, :cond_1c

    .line 631
    const/4 v0, 0x0

    :goto_8
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_1c

    .line 632
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 633
    if-eqz v1, :cond_19

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineRaw:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 631
    :cond_19
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 636
    :cond_1c
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->sortOnlineChapters()V

    .line 637
    return-void
.end method

.method private static chapterNumber(Lorg/json/JSONObject;)D
    .registers 5

    .line 681
    if-nez p0, :cond_5

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    return-wide v0

    .line 682
    :cond_5
    const-string v0, "chapter_num"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_11

    move-object v0, v2

    goto :goto_19

    :cond_11
    invoke-static {p0, v0, v2}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 683
    :goto_19
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->parseFirstNumber(Ljava/lang/String;)D

    move-result-wide v0

    .line 684
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v3

    if-nez v3, :cond_24

    return-wide v0

    .line 685
    :cond_24
    const-string v0, "title"

    invoke-static {p0, v0, v2}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->parseFirstNumber(Ljava/lang/String;)D

    move-result-wide v0

    return-wide v0
.end method

.method private static chapterTitle(Lorg/json/JSONObject;II)Ljava/lang/String;
    .registers 6

    .line 721
    const-string v0, "title"

    const-string v1, ""

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 722
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_1a

    const-string v2, "Unknown title"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_67

    .line 723
    :cond_1a
    const-string v0, "chapter_num"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_23

    goto :goto_2b

    :cond_23
    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 724
    :goto_2b
    const-string p0, ".0"

    invoke-virtual {v1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3e

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x2

    const/4 v0, 0x0

    invoke-virtual {v1, v0, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 725
    :cond_3e
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p0

    const-string v0, "Chapter "

    if-lez p0, :cond_54

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    goto :goto_62

    :cond_54
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sub-int/2addr p2, p1

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    :goto_62
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    move-object v0, p0

    .line 727
    :cond_67
    return-object v0
.end method

.method private confirmDeleteSelected()V
    .registers 6

    .line 1854
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->selectMode:Z

    if-eqz v0, :cond_b1

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->selectedVolumes:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b1

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    if-nez v0, :cond_12

    goto/16 :goto_b1

    .line 1855
    :cond_12
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1856
    const/4 v1, 0x0

    :goto_18
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_46

    .line 1857
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    .line 1858
    if-eqz v2, :cond_43

    iget-object v3, v2, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    if-eqz v3, :cond_43

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->selectedVolumes:Ljava/util/HashSet;

    iget-object v4, v2, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    .line 1859
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_43

    .line 1860
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1856
    :cond_43
    add-int/lit8 v1, v1, 0x1

    goto :goto_18

    .line 1863
    :cond_46
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4d

    return-void

    .line 1864
    :cond_4d
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_57

    const-string v1, "file"

    goto :goto_59

    :cond_57
    const-string v1, "files"

    .line 1865
    :goto_59
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1866
    const-string v3, "Delete selected"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Delete "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1867
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " selected "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "? This cannot be undone."

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/manga/MangaDetailActivity$54;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$54;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/util/ArrayList;)V

    .line 1869
    const-string v0, "DELETE"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1875
    const-string v1, "CANCEL"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1876
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 1877
    new-instance v1, Lde/telekom/epub/ui/manga/MangaDetailActivity$55;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$55;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 1883
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 1884
    return-void

    .line 1854
    :cond_b1
    :goto_b1
    return-void
.end method

.method private confirmDeleteSeries()V
    .registers 5

    .line 1798
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->dismissVolumeMenu()V

    .line 1799
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->dismissHeaderMenu()V

    .line 1800
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    if-nez v0, :cond_b

    return-void

    .line 1801
    :cond_b
    iget-boolean v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->library:Z

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 1802
    const-string v0, "Remove from library"

    goto :goto_21

    :cond_1c
    const-string v0, "Delete downloaded chapters"

    goto :goto_21

    :cond_1f
    const-string v0, "Delete manga"

    .line 1803
    :goto_21
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-boolean v1, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->library:Z

    if-eqz v1, :cond_6d

    .line 1804
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4f

    .line 1805
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Remove \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/MangaStore$Series;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\" from your library? This cannot be undone."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_8a

    .line 1807
    :cond_4f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Delete all downloaded chapters of \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/MangaStore$Series;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\"? The manga stays in your library. This cannot be undone."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_8a

    .line 1809
    :cond_6d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Delete \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/MangaStore$Series;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\"? All downloaded files and the cover image will be removed. This cannot be undone."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1811
    :goto_8a
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-boolean v2, v2, Lde/telekom/epub/ui/manga/MangaStore$Series;->library:Z

    if-eqz v2, :cond_9d

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_9d

    const-string v2, "REMOVE"

    goto :goto_9f

    :cond_9d
    const-string v2, "DELETE"

    .line 1812
    :goto_9f
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1813
    invoke-virtual {v3, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1814
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/manga/MangaDetailActivity$51;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$51;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    .line 1815
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1821
    const-string v1, "CANCEL"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1822
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 1823
    new-instance v1, Lde/telekom/epub/ui/manga/MangaDetailActivity$52;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$52;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 1829
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 1830
    return-void
.end method

.method private confirmDeleteVolume(Lde/telekom/epub/ui/manga/MangaStore$Volume;)V
    .registers 5

    .line 2011
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->dismissVolumeMenu()V

    .line 2012
    if-eqz p1, :cond_56

    iget-object v0, p1, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    if-nez v0, :cond_a

    goto :goto_56

    .line 2013
    :cond_a
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2014
    const-string v1, "Delete file"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Delete \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lde/telekom/epub/ui/manga/MangaStore$Volume;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\"? This cannot be undone."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2015
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/manga/MangaDetailActivity$62;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity$62;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaStore$Volume;)V

    .line 2016
    const-string p1, "DELETE"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 2022
    const-string v0, "CANCEL"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 2023
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 2024
    new-instance v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$63;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$63;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 2030
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    .line 2031
    return-void

    .line 2012
    :cond_56
    :goto_56
    return-void
.end method

.method private confirmRemoveFromLibrary()V
    .registers 5

    .line 1733
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->dismissHeaderMenu()V

    .line 1734
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    if-eqz v0, :cond_9c

    iget-boolean v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->library:Z

    if-nez v0, :cond_d

    goto/16 :goto_9c

    .line 1735
    :cond_d
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_75

    new-instance v0, Ljava/io/File;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaStore;->hasDownloadedChapters(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_28

    goto :goto_75

    .line 1751
    :cond_28
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1752
    const-string v2, "Remove from library"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Remove \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v3, v3, Lde/telekom/epub/ui/manga/MangaStore$Series;->title:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\" from your library? The library entry and cover will be removed."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1753
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lde/telekom/epub/ui/manga/MangaDetailActivity$48;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$48;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    .line 1755
    const-string v3, "REMOVE"

    invoke-virtual {v0, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1761
    const-string v2, "CANCEL"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1762
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 1763
    new-instance v1, Lde/telekom/epub/ui/manga/MangaDetailActivity$49;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$49;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 1769
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 1770
    return-void

    .line 1736
    :cond_75
    :goto_75
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1737
    const-string v2, "Cannot remove from library"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1738
    const-string v2, "This manga has downloaded chapters on this device.\n\nDelete all downloaded chapters first, then remove it from the library."

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1740
    const-string v2, "OK"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1741
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 1742
    new-instance v1, Lde/telekom/epub/ui/manga/MangaDetailActivity$47;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$47;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 1748
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 1749
    return-void

    .line 1734
    :cond_9c
    :goto_9c
    return-void
.end method

.method private continueVolume()Lde/telekom/epub/ui/manga/MangaStore$Volume;
    .registers 6

    .line 1180
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    if-eqz v0, :cond_62

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_62

    .line 1181
    :cond_d
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget v1, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->lastVolumeIndex:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1182
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    .line 1183
    iget v2, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    if-lez v2, :cond_33

    return-object v0

    .line 1184
    :cond_33
    const/4 v0, 0x0

    :goto_34
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_57

    .line 1185
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    .line 1186
    iget v3, v2, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    if-lez v3, :cond_56

    iget v3, v2, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    iget v4, v2, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    if-ge v3, v4, :cond_53

    goto :goto_56

    .line 1184
    :cond_53
    add-int/lit8 v0, v0, 0x1

    goto :goto_34

    .line 1186
    :cond_56
    :goto_56
    return-object v2

    .line 1188
    :cond_57
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    return-object v0

    .line 1180
    :cond_62
    :goto_62
    const/4 v0, 0x0

    return-object v0
.end method

.method private deleteSelectedVolumes(Ljava/util/ArrayList;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/manga/MangaStore$Volume;",
            ">;)V"
        }
    .end annotation

    .line 1887
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    .line 1888
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 1889
    new-instance v2, Lde/telekom/epub/ui/manga/MangaDetailActivity$56;

    invoke-direct {v2, p0, p1, v1, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$56;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/util/ArrayList;Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)V

    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaStore;->runAsync(Ljava/lang/Runnable;)V

    .line 1917
    return-void
.end method

.method private deleteVolume(Lde/telekom/epub/ui/manga/MangaStore$Volume;)V
    .registers 5

    .line 2034
    if-eqz p1, :cond_39

    iget-object v0, p1, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    if-nez v0, :cond_7

    goto :goto_39

    .line 2035
    :cond_7
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p1, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaStore;->deleteVolume(Landroid/content/Context;Ljava/io/File;)Z

    move-result v0

    .line 2036
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "delete volume "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p1, p1, Lde/telekom/epub/ui/manga/MangaStore$Volume;->name:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " ok="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TOLINO_MANGA"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2037
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->loadSeries()V

    .line 2038
    return-void

    .line 2034
    :cond_39
    :goto_39
    return-void
.end method

.method private deleteWholeSeries()V
    .registers 4

    .line 1833
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    .line 1834
    if-nez v0, :cond_5

    return-void

    .line 1835
    :cond_5
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 1836
    new-instance v2, Lde/telekom/epub/ui/manga/MangaDetailActivity$53;

    invoke-direct {v2, p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$53;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)V

    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaStore;->runAsync(Ljava/lang/Runnable;)V

    .line 1851
    return-void
.end method

.method private dismissCoverMenu()V
    .registers 2

    .line 1506
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->coverMenu:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_d

    .line 1508
    :try_start_4
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_8

    goto :goto_9

    .line 1509
    :catchall_8
    move-exception v0

    :goto_9
    nop

    .line 1510
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->coverMenu:Landroid/widget/PopupWindow;

    .line 1512
    :cond_d
    return-void
.end method

.method private dismissHeaderMenu()V
    .registers 2

    .line 1373
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->headerMenu:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_d

    .line 1375
    :try_start_4
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_8

    goto :goto_9

    .line 1376
    :catchall_8
    move-exception v0

    :goto_9
    nop

    .line 1377
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->headerMenu:Landroid/widget/PopupWindow;

    .line 1379
    :cond_d
    return-void
.end method

.method private dismissVolumeMenu()V
    .registers 2

    .line 1920
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->volumeMenu:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_d

    .line 1922
    :try_start_4
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_8

    goto :goto_9

    .line 1923
    :catchall_8
    move-exception v0

    :goto_9
    nop

    .line 1924
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->volumeMenu:Landroid/widget/PopupWindow;

    .line 1926
    :cond_d
    return-void
.end method

.method private downloadAniListCover()V
    .registers 4

    .line 1590
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    .line 1591
    if-eqz v0, :cond_19

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->coverBusy:Z

    if-eqz v1, :cond_9

    goto :goto_19

    .line 1592
    :cond_9
    const/4 v1, 0x1

    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->coverBusy:Z

    .line 1593
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 1594
    new-instance v2, Lde/telekom/epub/ui/manga/MangaDetailActivity$42;

    invoke-direct {v2, p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$42;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)V

    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaStore;->runAsync(Ljava/lang/Runnable;)V

    .line 1621
    return-void

    .line 1591
    :cond_19
    :goto_19
    return-void
.end method

.method private downloadChapter(Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;)V
    .registers 12

    .line 858
    if-eqz p1, :cond_95

    iget-object v0, p1, Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;->id:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_95

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->libInfo:Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

    if-eqz v0, :cond_95

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    if-nez v0, :cond_14

    goto/16 :goto_95

    .line 859
    :cond_14
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->busyChapterId:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_26

    .line 860
    const-string p1, "A chapter is downloading. Wait for it to finish."

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->setStatusText(Ljava/lang/String;)V

    .line 861
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;

    if-eqz p1, :cond_25

    invoke-static {p1, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 862
    :cond_25
    return-void

    .line 864
    :cond_26
    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuBridge;->isInstalled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_39

    .line 865
    const-string p1, "The online helper is not installed. Open Discover to install it."

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->setStatusText(Ljava/lang/String;)V

    .line 866
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;

    if-eqz p1, :cond_38

    invoke-static {p1, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 867
    :cond_38
    return-void

    .line 869
    :cond_39
    iget-object v0, p1, Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;->id:Ljava/lang/String;

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->busyChapterId:Ljava/lang/String;

    .line 870
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->chapterProgress:Ljava/util/HashMap;

    iget-object v2, p1, Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;->id:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 871
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Downloading "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p1, Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;->title:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "..."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->setStatusText(Ljava/lang/String;)V

    .line 872
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->renderAvailable()V

    .line 873
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;

    if-eqz v0, :cond_70

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 874
    :cond_70
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->libInfo:Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

    iget-object v4, v0, Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;->sourceId:Ljava/lang/String;

    .line 875
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->libInfo:Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

    iget-object v5, v0, Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;->mangaId:Ljava/lang/String;

    .line 876
    iget-object v3, p1, Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;->id:Ljava/lang/String;

    .line 877
    iget-object v8, p1, Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;->title:Ljava/lang/String;

    .line 878
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v7, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->title:Ljava/lang/String;

    .line 879
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->libInfo:Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

    iget-object v9, p1, Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;->coverUrl:Ljava/lang/String;

    .line 880
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    .line 881
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v9}, Lde/telekom/epub/ui/manga/MangaDetailActivity$22;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 982
    return-void

    .line 858
    :cond_95
    :goto_95
    return-void
.end method

.method private downloadSourceCover()V
    .registers 4

    .line 1654
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    .line 1655
    if-eqz v0, :cond_19

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->coverBusy:Z

    if-eqz v1, :cond_9

    goto :goto_19

    .line 1656
    :cond_9
    const/4 v1, 0x1

    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->coverBusy:Z

    .line 1657
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 1658
    new-instance v2, Lde/telekom/epub/ui/manga/MangaDetailActivity$44;

    invoke-direct {v2, p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$44;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)V

    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaStore;->runAsync(Ljava/lang/Runnable;)V

    .line 1687
    return-void

    .line 1655
    :cond_19
    :goto_19
    return-void
.end method

.method private ensureBridgeAlive()Z
    .registers 8

    .line 839
    invoke-static {}, Lde/telekom/epub/ui/manga/RakuClient;->ping()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    .line 840
    :cond_8
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuBridge;->isInstalled(Landroid/content/Context;)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_14

    return v2

    .line 841
    :cond_14
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->handler:Landroid/os/Handler;

    new-instance v3, Lde/telekom/epub/ui/manga/MangaDetailActivity$21;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$21;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 849
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-wide/16 v5, 0x7530

    add-long/2addr v3, v5

    .line 850
    :cond_25
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->destroyed:Z

    if-nez v0, :cond_3d

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    cmp-long v0, v5, v3

    if-gez v0, :cond_3d

    .line 851
    const-wide/16 v5, 0x1c2

    invoke-static {v5, v6}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->sleepQuiet(J)V

    .line 852
    invoke-static {}, Lde/telekom/epub/ui/manga/RakuClient;->ping()Z

    move-result v0

    if-eqz v0, :cond_25

    return v1

    .line 854
    :cond_3d
    return v2
.end method

.method private ensureOnlineChapters()V
    .registers 6

    .line 564
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineLoaded:Z

    if-nez v0, :cond_35

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineLoading:Z

    if-eqz v0, :cond_9

    goto :goto_35

    .line 565
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->libInfo:Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

    if-nez v0, :cond_e

    return-void

    .line 566
    :cond_e
    const/4 v1, 0x1

    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineLoading:Z

    .line 567
    const/4 v2, 0x0

    iput-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineError:Ljava/lang/String;

    .line 568
    iget v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineGen:I

    add-int/2addr v2, v1

    iput v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineGen:I

    .line 569
    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;->sourceId:Ljava/lang/String;

    .line 570
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->libInfo:Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;->mangaId:Ljava/lang/String;

    .line 571
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->renderAvailable()V

    .line 572
    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;

    if-eqz v3, :cond_2a

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 573
    :cond_2a
    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v4, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;

    invoke-direct {v4, p0, v2, v0, v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity$17;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;ILjava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 613
    return-void

    .line 564
    :cond_35
    :goto_35
    return-void
.end method

.method private enterSelectMode()V
    .registers 3

    .line 1334
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    if-nez v0, :cond_5

    return-void

    .line 1335
    :cond_5
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->dismissVolumeMenu()V

    .line 1336
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->dismissHeaderMenu()V

    .line 1337
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->selectMode:Z

    .line 1338
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->selectedVolumes:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    .line 1339
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->updateSelectionHeader()V

    .line 1340
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->renderList()V

    .line 1341
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;

    if-eqz v0, :cond_21

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 1342
    :cond_21
    return-void
.end method

.method private exitSelectMode()V
    .registers 3

    .line 1345
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->selectMode:Z

    if-nez v0, :cond_5

    return-void

    .line 1346
    :cond_5
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->selectMode:Z

    .line 1347
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->selectedVolumes:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->clear()V

    .line 1348
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->updateSelectionHeader()V

    .line 1349
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->renderList()V

    .line 1350
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;

    if-eqz v1, :cond_1a

    invoke-static {v1, v0}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 1351
    :cond_1a
    return-void
.end method

.method private filterAvailableChapters()V
    .registers 4

    .line 731
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->availableChapters:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 732
    const/4 v0, 0x0

    :goto_6
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineChapters:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_28

    .line 733
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineChapters:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;

    .line 734
    if-eqz v1, :cond_25

    iget-object v2, v1, Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;->title:Ljava/lang/String;

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->isChapterDownloaded(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_25

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->availableChapters:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 732
    :cond_25
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 736
    :cond_28
    return-void
.end method

.method private finishChapterDownload(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 1019
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->handler:Landroid/os/Handler;

    new-instance v1, Lde/telekom/epub/ui/manga/MangaDetailActivity$24;

    invoke-direct {v1, p0, p1, p2, p3}, Lde/telekom/epub/ui/manga/MangaDetailActivity$24;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1039
    return-void
.end method

.method private isChapterDownloaded(Ljava/lang/String;)Z
    .registers 7

    .line 739
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    const/4 v1, 0x0

    if-eqz v0, :cond_42

    if-eqz p1, :cond_42

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_e

    goto :goto_42

    .line 740
    :cond_e
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->title:Ljava/lang/String;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/manga/MangaStore;->findChapter(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const/4 v2, 0x1

    if-eqz v0, :cond_1a

    return v2

    .line 741
    :cond_1a
    const/4 v0, 0x0

    :goto_1b
    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v3, v3, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v0, v3, :cond_41

    .line 742
    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v3, v3, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    .line 743
    if-eqz v3, :cond_3e

    iget-object v4, v3, Lde/telekom/epub/ui/manga/MangaStore$Volume;->name:Ljava/lang/String;

    if-eqz v4, :cond_3e

    iget-object v3, v3, Lde/telekom/epub/ui/manga/MangaStore$Volume;->name:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3e

    return v2

    .line 741
    :cond_3e
    add-int/lit8 v0, v0, 0x1

    goto :goto_1b

    .line 745
    :cond_41
    return v1

    .line 739
    :cond_42
    :goto_42
    return v1
.end method

.method private static isVolumeDone(Lde/telekom/epub/ui/manga/MangaStore$Volume;)Z
    .registers 2

    .line 1313
    if-eqz p0, :cond_e

    iget v0, p0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    if-lez v0, :cond_e

    iget v0, p0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    iget p0, p0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    if-lt v0, p0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method

.method private loadSeries()V
    .registers 4

    .line 449
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->seriesId:Ljava/lang/String;

    if-nez v0, :cond_5

    return-void

    .line 450
    :cond_5
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->loadGen:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->loadGen:I

    .line 451
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 452
    new-instance v2, Lde/telekom/epub/ui/manga/MangaDetailActivity$16;

    invoke-direct {v2, p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$16;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Landroid/content/Context;I)V

    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaStore;->runAsync(Ljava/lang/Runnable;)V

    .line 467
    return-void
.end method

.method private markVolume(Lde/telekom/epub/ui/manga/MangaStore$Volume;Z)V
    .registers 6

    .line 2003
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->dismissVolumeMenu()V

    .line 2004
    if-eqz p1, :cond_3d

    iget-object v0, p1, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    if-nez v0, :cond_a

    goto :goto_3d

    .line 2005
    :cond_a
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p1, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    iget v2, p1, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    invoke-static {v0, v1, v2, p2}, Lde/telekom/epub/ui/manga/MangaStore;->setVolumeRead(Landroid/content/Context;Ljava/io/File;IZ)V

    .line 2006
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mark volume read="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p1, p1, Lde/telekom/epub/ui/manga/MangaStore$Volume;->name:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "TOLINO_MANGA"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2007
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->loadSeries()V

    .line 2008
    return-void

    .line 2004
    :cond_3d
    :goto_3d
    return-void
.end method

.method private openContinue()V
    .registers 4

    .line 1192
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->continueVolume()Lde/telekom/epub/ui/manga/MangaStore$Volume;

    move-result-object v0

    .line 1193
    if-nez v0, :cond_7

    return-void

    .line 1194
    :cond_7
    iget-object v1, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    iget v2, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    if-lez v2, :cond_10

    iget v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    goto :goto_11

    :cond_10
    const/4 v0, 0x1

    :goto_11
    invoke-static {p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaOpen;->openMangaVolume(Landroid/app/Activity;Ljava/io/File;I)V

    .line 1195
    return-void
.end method

.method private orderVolumes()V
    .registers 4

    .line 1198
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->orderedVolumes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1199
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    if-nez v0, :cond_a

    return-void

    .line 1200
    :cond_a
    const/4 v0, 0x0

    :goto_b
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_32

    .line 1201
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    .line 1202
    iget-boolean v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->hideRead:Z

    if-eqz v2, :cond_2a

    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->isVolumeDone(Lde/telekom/epub/ui/manga/MangaStore$Volume;)Z

    move-result v2

    if-eqz v2, :cond_2a

    goto :goto_2f

    .line 1203
    :cond_2a
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->orderedVolumes:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1200
    :goto_2f
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    .line 1205
    :cond_32
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->orderedVolumes:Ljava/util/ArrayList;

    new-instance v1, Lde/telekom/epub/ui/manga/MangaDetailActivity$27;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$27;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1215
    return-void
.end method

.method private pageCount()I
    .registers 3

    .line 1063
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->tab:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_15

    .line 1064
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->availableChapters:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x6

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x6

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0

    .line 1066
    :cond_15
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    if-nez v0, :cond_1a

    return v1

    .line 1067
    :cond_1a
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->orderedVolumes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x6

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x6

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private static parseFirstNumber(Ljava/lang/String;)D
    .registers 11

    .line 689
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    if-nez p0, :cond_5

    return-wide v0

    .line 690
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    .line 691
    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 692
    :goto_b
    if-ge v4, v2, :cond_51

    .line 693
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 694
    const/16 v6, 0x30

    if-lt v5, v6, :cond_4e

    const/16 v7, 0x39

    if-gt v5, v7, :cond_4e

    .line 695
    nop

    .line 696
    move v5, v4

    .line 697
    :goto_1b
    if-ge v5, v2, :cond_43

    .line 698
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v8

    .line 699
    if-lt v8, v6, :cond_28

    if-gt v8, v7, :cond_28

    .line 700
    add-int/lit8 v5, v5, 0x1

    goto :goto_42

    .line 701
    :cond_28
    const/16 v9, 0x2e

    if-ne v8, v9, :cond_43

    if-nez v3, :cond_43

    add-int/lit8 v3, v5, 0x1

    if-ge v3, v2, :cond_43

    .line 702
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-lt v8, v6, :cond_43

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-gt v8, v7, :cond_43

    .line 703
    nop

    .line 704
    const/4 v5, 0x1

    move v5, v3

    const/4 v3, 0x1

    .line 708
    :goto_42
    goto :goto_1b

    .line 710
    :cond_43
    :try_start_43
    invoke-virtual {p0, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0
    :try_end_4b
    .catchall {:try_start_43 .. :try_end_4b} :catchall_4c

    return-wide v0

    .line 711
    :catchall_4c
    move-exception p0

    .line 712
    return-wide v0

    .line 715
    :cond_4e
    add-int/lit8 v4, v4, 0x1

    .line 716
    goto :goto_b

    .line 717
    :cond_51
    return-wide v0
.end method

.method private parseJobId(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 1043
    const-string v0, "\""

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Lorg/json/JSONArray;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, "]"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 1044
    const-string p1, ""

    const/4 v3, 0x0

    invoke-virtual {v2, v3, p1}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1045
    if-nez p1, :cond_2b

    return-object v1

    .line 1046
    :cond_2b
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1047
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4c

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4c

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x2

    if-lt v0, v2, :cond_4c

    .line 1048
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1
    :try_end_4c
    .catchall {:try_start_3 .. :try_end_4c} :catchall_4d

    .line 1050
    :cond_4c
    return-object p1

    .line 1051
    :catchall_4d
    move-exception p1

    .line 1052
    return-object v1
.end method

.method private postChapterProgress(Ljava/lang/String;IZ)V
    .registers 6

    .line 985
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->handler:Landroid/os/Handler;

    new-instance v1, Lde/telekom/epub/ui/manga/MangaDetailActivity$23;

    invoke-direct {v1, p0, p1, p2, p3}, Lde/telekom/epub/ui/manga/MangaDetailActivity$23;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;IZ)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1016
    return-void
.end method

.method private postOnlineError(ILjava/lang/String;)V
    .registers 5

    .line 616
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->handler:Landroid/os/Handler;

    new-instance v1, Lde/telekom/epub/ui/manga/MangaDetailActivity$18;

    invoke-direct {v1, p0, p1, p2}, Lde/telekom/epub/ui/manga/MangaDetailActivity$18;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 626
    return-void
.end method

.method private refreshAniListMetadata()V
    .registers 5

    .line 1624
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    .line 1625
    if-eqz v0, :cond_26

    iget-boolean v1, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->folder:Z

    if-eqz v1, :cond_26

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->metadataBusy:Z

    if-eqz v1, :cond_d

    goto :goto_26

    .line 1626
    :cond_d
    const/4 v1, 0x1

    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->metadataBusy:Z

    .line 1627
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 1628
    new-instance v2, Ljava/io/File;

    iget-object v3, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->title:Ljava/lang/String;

    new-instance v3, Lde/telekom/epub/ui/manga/MangaDetailActivity$43;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$43;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-static {v1, v2, v0, v3}, Lde/telekom/epub/ui/manga/AniListSync;->refreshMetadataAsync(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Lde/telekom/epub/ui/manga/AniListSync$Callback;)V

    .line 1651
    return-void

    .line 1625
    :cond_26
    :goto_26
    return-void
.end method

.method private registerStatus()V
    .registers 4

    .line 341
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_5

    return-void

    .line 342
    :cond_5
    new-instance v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$14;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$14;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 354
    :try_start_c
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 355
    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 356
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 357
    const-string v1, "android.net.wifi.RSSI_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 358
    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 359
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_2a
    .catchall {:try_start_c .. :try_end_2a} :catchall_2b

    .line 362
    goto :goto_44

    .line 360
    :catchall_2b
    move-exception v0

    .line 361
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

    .line 363
    :goto_44
    return-void
.end method

.method private removeCoverArt()V
    .registers 4

    .line 1690
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    .line 1691
    if-eqz v0, :cond_19

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->coverBusy:Z

    if-eqz v1, :cond_9

    goto :goto_19

    .line 1692
    :cond_9
    const/4 v1, 0x1

    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->coverBusy:Z

    .line 1693
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 1694
    new-instance v2, Lde/telekom/epub/ui/manga/MangaDetailActivity$45;

    invoke-direct {v2, p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$45;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)V

    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaStore;->runAsync(Ljava/lang/Runnable;)V

    .line 1715
    return-void

    .line 1691
    :cond_19
    :goto_19
    return-void
.end method

.method private removeFromLibrary()V
    .registers 5

    .line 1773
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    .line 1774
    if-nez v0, :cond_5

    return-void

    .line 1775
    :cond_5
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 1776
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaStore;->libraryInfoForSeries(Lde/telekom/epub/ui/manga/MangaStore$Series;)Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

    move-result-object v2

    .line 1777
    new-instance v3, Lde/telekom/epub/ui/manga/MangaDetailActivity$50;

    invoke-direct {v3, p0, v1, v0, v2}, Lde/telekom/epub/ui/manga/MangaDetailActivity$50;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;)V

    invoke-static {v3}, Lde/telekom/epub/ui/manga/MangaStore;->runAsync(Ljava/lang/Runnable;)V

    .line 1795
    return-void
.end method

.method private renderAvailable()V
    .registers 16

    .line 749
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->list:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1e9

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->pageLabel:Landroid/widget/TextView;

    if-nez v0, :cond_a

    goto/16 :goto_1e9

    .line 750
    :cond_a
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->dismissVolumeMenu()V

    .line 751
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 752
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineRows:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 753
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    if-nez v0, :cond_1c

    return-void

    .line 754
    :cond_1c
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->libInfo:Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

    const-string v1, "1 of 1"

    const/4 v2, 0x0

    if-nez v0, :cond_3a

    .line 755
    iput v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    .line 756
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->pageLabel:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 757
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->prevButton:Landroid/view/View;

    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 758
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->nextButton:Landroid/view/View;

    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 759
    const-string v0, "This manga has no online link. Add it to the library from Discover to download more chapters."

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->setStatusText(Ljava/lang/String;)V

    .line 760
    return-void

    .line 762
    :cond_3a
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineLoading:Z

    if-eqz v0, :cond_55

    .line 763
    iput v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    .line 764
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->pageLabel:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 765
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->prevButton:Landroid/view/View;

    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 766
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->nextButton:Landroid/view/View;

    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 767
    const-string v0, "Loading chapters..."

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->setStatusText(Ljava/lang/String;)V

    .line 768
    return-void

    .line 770
    :cond_55
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineError:Ljava/lang/String;

    if-eqz v0, :cond_83

    .line 771
    iput v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    .line 772
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->pageLabel:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 773
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->prevButton:Landroid/view/View;

    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 774
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->nextButton:Landroid/view/View;

    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 775
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineError:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\nSwitch tabs and return to try again."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->setStatusText(Ljava/lang/String;)V

    .line 776
    return-void

    .line 778
    :cond_83
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineLoaded:Z

    if-nez v0, :cond_99

    .line 779
    iput v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    .line 780
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->pageLabel:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 781
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->prevButton:Landroid/view/View;

    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 782
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->nextButton:Landroid/view/View;

    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 783
    return-void

    .line 785
    :cond_99
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->filterAvailableChapters()V

    .line 786
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->availableChapters:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 787
    add-int/lit8 v1, v0, 0x6

    const/4 v3, 0x1

    sub-int/2addr v1, v3

    div-int/lit8 v1, v1, 0x6

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 788
    iget v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    if-lt v4, v1, :cond_b4

    add-int/lit8 v4, v1, -0x1

    iput v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    .line 789
    :cond_b4
    iget v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    if-gez v4, :cond_ba

    iput v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    .line 790
    :cond_ba
    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->pageLabel:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget v6, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    add-int/2addr v6, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " of "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 791
    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->prevButton:Landroid/view/View;

    iget v5, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    if-lez v5, :cond_e1

    const/4 v5, 0x1

    goto :goto_e2

    :cond_e1
    const/4 v5, 0x0

    :goto_e2
    invoke-static {v4, v5}, Lde/telekom/epub/ui/manga/MangaUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 792
    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->nextButton:Landroid/view/View;

    iget v5, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    sub-int/2addr v1, v3

    if-ge v5, v1, :cond_ee

    const/4 v1, 0x1

    goto :goto_ef

    :cond_ee
    const/4 v1, 0x0

    :goto_ef
    invoke-static {v4, v1}, Lde/telekom/epub/ui/manga/MangaUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 793
    if-nez v0, :cond_fa

    .line 794
    const-string v0, "All chapters are downloaded. Check the DOWNLOADED tab."

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->setStatusText(Ljava/lang/String;)V

    .line 795
    return-void

    .line 797
    :cond_fa
    const-string v1, "manga_volume_row"

    const-string v4, "layout"

    invoke-static {p0, v1, v4}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 798
    if-nez v1, :cond_105

    return-void

    .line 799
    :cond_105
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    .line 800
    iget v5, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    mul-int/lit8 v5, v5, 0x6

    .line 801
    add-int/lit8 v6, v5, 0x6

    invoke-static {v0, v6}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 802
    nop

    :goto_114
    if-ge v5, v0, :cond_1e8

    .line 803
    iget-object v6, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->availableChapters:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;

    .line 804
    iget-object v7, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v1, v7, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v7

    .line 805
    const-string v8, "manga_row_title"

    invoke-static {p0, v8}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    .line 806
    const-string v9, "manga_row_tag"

    invoke-static {p0, v9}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v7, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    .line 807
    const-string v10, "manga_row_progress"

    invoke-static {p0, v10}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v7, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/TextView;

    .line 808
    const-string v11, "manga_row_bar"

    invoke-static {p0, v11}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v7, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/ProgressBar;

    .line 809
    iget-object v12, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->chapterProgress:Ljava/util/HashMap;

    iget-object v13, v6, Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;->id:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    .line 810
    iget-object v13, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->busyChapterId:Ljava/lang/String;

    if-eqz v13, :cond_16c

    iget-object v14, v6, Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;->id:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_16c

    const/4 v13, 0x1

    goto :goto_16d

    :cond_16c
    const/4 v13, 0x0

    .line 811
    :goto_16d
    if-eqz v8, :cond_174

    iget-object v14, v6, Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;->title:Ljava/lang/String;

    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 812
    :cond_174
    if-eqz v9, :cond_186

    .line 813
    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 814
    if-nez v13, :cond_181

    if-eqz v12, :cond_17e

    goto :goto_181

    :cond_17e
    const-string v8, "ONLINE"

    goto :goto_183

    :cond_181
    :goto_181
    const-string v8, "DOWNLOADING"

    :goto_183
    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 816
    :cond_186
    if-eqz v10, :cond_1a3

    .line 817
    if-eqz v12, :cond_19e

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "%"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_1a0

    :cond_19e
    const-string v8, "DOWNLOAD"

    :goto_1a0
    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 819
    :cond_1a3
    if-eqz v11, :cond_1c8

    .line 820
    if-nez v12, :cond_1b0

    if-eqz v13, :cond_1aa

    goto :goto_1b0

    .line 824
    :cond_1aa
    const/16 v8, 0x8

    invoke-virtual {v11, v8}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_1c8

    .line 821
    :cond_1b0
    :goto_1b0
    invoke-virtual {v11, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 822
    if-nez v12, :cond_1b7

    const/4 v8, 0x0

    goto :goto_1bb

    :cond_1b7
    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v8

    :goto_1bb
    const/16 v9, 0x64

    invoke-static {v9, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    invoke-static {v2, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-virtual {v11, v8}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 827
    :cond_1c8
    :goto_1c8
    iget-object v8, v6, Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;->id:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_1d7

    iget-object v8, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineRows:Ljava/util/HashMap;

    iget-object v9, v6, Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;->id:Ljava/lang/String;

    invoke-virtual {v8, v9, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 828
    :cond_1d7
    new-instance v8, Lde/telekom/epub/ui/manga/MangaDetailActivity$20;

    invoke-direct {v8, p0, v6}, Lde/telekom/epub/ui/manga/MangaDetailActivity$20;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;)V

    invoke-virtual {v7, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 834
    iget-object v6, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 802
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_114

    .line 836
    :cond_1e8
    return-void

    .line 749
    :cond_1e9
    :goto_1e9
    return-void
.end method

.method private renderCurrent()V
    .registers 2

    .line 486
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->updateTabs()V

    .line 487
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->tab:I

    if-nez v0, :cond_b

    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->renderList()V

    goto :goto_e

    .line 488
    :cond_b
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->renderAvailable()V

    .line 489
    :goto_e
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->applyHeaderMode()V

    .line 490
    return-void
.end method

.method private renderList()V
    .registers 16

    .line 1227
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->list:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1a1

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->pageLabel:Landroid/widget/TextView;

    if-nez v0, :cond_a

    goto/16 :goto_1a1

    .line 1228
    :cond_a
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->pageCount()I

    move-result v0

    .line 1229
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    if-lt v1, v0, :cond_16

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    .line 1230
    :cond_16
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    const/4 v2, 0x0

    if-gez v1, :cond_1d

    iput v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    .line 1231
    :cond_1d
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->pageLabel:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    const/4 v5, 0x1

    add-int/2addr v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " of "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1232
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->prevButton:Landroid/view/View;

    iget v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    if-lez v3, :cond_45

    const/4 v3, 0x1

    goto :goto_46

    :cond_45
    const/4 v3, 0x0

    :goto_46
    invoke-static {v1, v3}, Lde/telekom/epub/ui/manga/MangaUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 1233
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->nextButton:Landroid/view/View;

    iget v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    sub-int/2addr v0, v5

    if-ge v3, v0, :cond_52

    const/4 v0, 0x1

    goto :goto_53

    :cond_52
    const/4 v0, 0x0

    :goto_53
    invoke-static {v1, v0}, Lde/telekom/epub/ui/manga/MangaUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 1235
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->dismissVolumeMenu()V

    .line 1236
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1237
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    if-nez v0, :cond_63

    return-void

    .line 1238
    :cond_63
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->orderedVolumes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7a

    .line 1239
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-boolean v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->library:Z

    if-eqz v0, :cond_74

    .line 1240
    const-string v0, "No chapters downloaded yet. Open the AVAILABLE tab to download chapters."

    goto :goto_76

    .line 1241
    :cond_74
    const-string v0, "No chapters downloaded yet."

    .line 1239
    :goto_76
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->setStatusText(Ljava/lang/String;)V

    .line 1242
    return-void

    .line 1244
    :cond_7a
    const-string v0, "manga_volume_row"

    const-string v1, "layout"

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1245
    if-nez v0, :cond_85

    return-void

    .line 1246
    :cond_85
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    .line 1247
    iget v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    mul-int/lit8 v3, v3, 0x6

    .line 1248
    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->orderedVolumes:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/lit8 v6, v3, 0x6

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 1249
    nop

    :goto_9a
    if-ge v3, v4, :cond_1a0

    .line 1250
    iget-object v6, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->orderedVolumes:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    .line 1251
    iget-object v7, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0, v7, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v7

    .line 1252
    const-string v8, "manga_row_title"

    invoke-static {p0, v8}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    .line 1253
    const-string v9, "manga_row_tag"

    invoke-static {p0, v9}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v7, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    .line 1254
    const-string v10, "manga_row_progress"

    invoke-static {p0, v10}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v7, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/TextView;

    .line 1255
    iget-object v11, v6, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    if-nez v11, :cond_d4

    const/4 v11, 0x0

    goto :goto_da

    :cond_d4
    iget-object v11, v6, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-virtual {v11}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v11

    .line 1256
    :goto_da
    iget-boolean v12, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->selectMode:Z

    if-eqz v12, :cond_ea

    if-eqz v11, :cond_ea

    iget-object v12, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->selectedVolumes:Ljava/util/HashSet;

    invoke-virtual {v12, v11}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_ea

    const/4 v11, 0x1

    goto :goto_eb

    :cond_ea
    const/4 v11, 0x0

    .line 1257
    :goto_eb
    invoke-static {v6}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->isVolumeDone(Lde/telekom/epub/ui/manga/MangaStore$Volume;)Z

    move-result v12

    .line 1258
    const/4 v13, -0x1

    if-eqz v8, :cond_fc

    .line 1259
    iget-object v14, v6, Lde/telekom/epub/ui/manga/MangaStore$Volume;->name:Ljava/lang/String;

    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1260
    if-eqz v11, :cond_fc

    invoke-virtual {v8, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1262
    :cond_fc
    const/high16 v8, -0x1000000

    if-eqz v9, :cond_112

    .line 1263
    if-eqz v11, :cond_105

    const-string v14, "SELECTED"

    goto :goto_107

    :cond_105
    iget-object v14, v6, Lde/telekom/epub/ui/manga/MangaStore$Volume;->format:Ljava/lang/String;

    :goto_107
    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1264
    if-eqz v11, :cond_112

    .line 1265
    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 1266
    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1269
    :cond_112
    if-eqz v10, :cond_178

    .line 1270
    if-eqz v12, :cond_11c

    .line 1271
    const-string v9, "DONE"

    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_165

    .line 1272
    :cond_11c
    iget v9, v6, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    if-lez v9, :cond_143

    .line 1273
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget v14, v6, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    invoke-static {v2, v14}, Ljava/lang/Math;->max(II)I

    move-result v14

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v14, " / "

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v14, v6, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_165

    .line 1274
    :cond_143
    iget v9, v6, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    if-lez v9, :cond_160

    .line 1275
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "P. "

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v14, v6, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_165

    .line 1277
    :cond_160
    const-string v9, "UNREAD"

    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1279
    :goto_165
    if-eqz v11, :cond_168

    goto :goto_175

    .line 1280
    :cond_168
    if-nez v12, :cond_173

    iget v9, v6, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    if-lez v9, :cond_16f

    goto :goto_173

    :cond_16f
    const v13, -0xbbbbbc

    goto :goto_175

    :cond_173
    :goto_173
    const/high16 v13, -0x1000000

    .line 1279
    :goto_175
    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1282
    :cond_178
    if-eqz v11, :cond_187

    .line 1283
    const-string v8, "manga_row_selected"

    const-string v9, "drawable"

    invoke-static {p0, v8, v9}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    .line 1284
    if-eqz v8, :cond_187

    invoke-virtual {v7, v8}, Landroid/view/View;->setBackgroundResource(I)V

    .line 1286
    :cond_187
    new-instance v8, Lde/telekom/epub/ui/manga/MangaDetailActivity$28;

    invoke-direct {v8, p0, v6}, Lde/telekom/epub/ui/manga/MangaDetailActivity$28;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaStore$Volume;)V

    invoke-virtual {v7, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1297
    new-instance v8, Lde/telekom/epub/ui/manga/MangaDetailActivity$29;

    invoke-direct {v8, p0, v6}, Lde/telekom/epub/ui/manga/MangaDetailActivity$29;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaStore$Volume;)V

    invoke-virtual {v7, v8}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 1308
    iget-object v6, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1249
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_9a

    .line 1310
    :cond_1a0
    return-void

    .line 1227
    :cond_1a1
    :goto_1a1
    return-void
.end method

.method private setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V
    .registers 4

    .line 411
    const-string v0, "drawable"

    invoke-static {p0, p2, v0}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 412
    if-eqz p2, :cond_b

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 413
    :cond_b
    return-void
.end method

.method private setStatusText(Ljava/lang/String;)V
    .registers 3

    .line 552
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->statusText:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 553
    :cond_5
    if-eqz p1, :cond_1a

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_e

    goto :goto_1a

    .line 556
    :cond_e
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 557
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->statusText:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_21

    .line 554
    :cond_1a
    :goto_1a
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->statusText:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 559
    :goto_21
    return-void
.end method

.method private setTab(I)V
    .registers 4

    .line 470
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->tab:I

    if-ne v0, p1, :cond_5

    return-void

    .line 471
    :cond_5
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->tab:I

    .line 472
    const/4 p1, 0x0

    iput p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    .line 473
    const-string v0, ""

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->setStatusText(Ljava/lang/String;)V

    .line 474
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->updateTabs()V

    .line 475
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->tab:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1a

    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->ensureOnlineChapters()V

    .line 476
    :cond_1a
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->renderCurrent()V

    .line 477
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;

    if-eqz v0, :cond_24

    invoke-static {v0, p1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 478
    :cond_24
    return-void
.end method

.method private showCoverMenu(Landroid/view/View;)V
    .registers 8

    .line 1515
    const-string v0, "TOLINO_MANGA"

    if-eqz p1, :cond_d9

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    if-nez v1, :cond_a

    goto/16 :goto_d9

    .line 1516
    :cond_a
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->dismissCoverMenu()V

    .line 1517
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->dismissHeaderMenu()V

    .line 1518
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->dismissVolumeMenu()V

    .line 1519
    const-string v1, "dialog_manga_cover_menu"

    const-string v2, "layout"

    invoke-static {p0, v1, v2}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 1520
    if-nez v1, :cond_1e

    return-void

    .line 1523
    :cond_1e
    :try_start_1e
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1
    :try_end_27
    .catchall {:try_start_1e .. :try_end_27} :catchall_c1

    .line 1527
    nop

    .line 1528
    nop

    .line 1529
    const-string v2, "manga_cover_menu_download_anilist"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    .line 1528
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 1530
    nop

    .line 1531
    const-string v3, "manga_cover_menu_download_source"

    invoke-static {p0, v3}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    .line 1530
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 1532
    nop

    .line 1533
    const-string v4, "manga_cover_menu_remove"

    invoke-static {p0, v4}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    .line 1532
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 1534
    if-eqz v2, :cond_59

    .line 1535
    new-instance v5, Lde/telekom/epub/ui/manga/MangaDetailActivity$37;

    invoke-direct {v5, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$37;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1543
    :cond_59
    if-eqz v3, :cond_63

    .line 1544
    new-instance v2, Lde/telekom/epub/ui/manga/MangaDetailActivity$38;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$38;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1552
    :cond_63
    if-eqz v4, :cond_6d

    .line 1553
    new-instance v2, Lde/telekom/epub/ui/manga/MangaDetailActivity$39;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$39;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1561
    :cond_6d
    new-instance v2, Landroid/widget/PopupWindow;

    const/16 v3, 0x190

    const/4 v4, -0x2

    invoke-direct {v2, v1, v3, v4}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;II)V

    .line 1563
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v3, 0x0

    invoke-direct {v1, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v2, v1}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1564
    const/4 v1, 0x1

    invoke-virtual {v2, v1}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 1565
    invoke-virtual {v2, v1}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    .line 1566
    invoke-virtual {v2, v1}, Landroid/widget/PopupWindow;->setTouchable(Z)V

    .line 1567
    new-instance v1, Lde/telekom/epub/ui/manga/MangaDetailActivity$40;

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/manga/MangaDetailActivity$40;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Landroid/widget/PopupWindow;)V

    invoke-virtual {v2, v1}, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    .line 1575
    const/high16 v1, 0x40000000    # 2.0f

    :try_start_92
    invoke-static {p0, v1}, Lde/telekom/epub/ui/manga/MangaUi;->px(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v2, p1, v3, v1}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;II)V
    :try_end_99
    .catchall {:try_start_92 .. :try_end_99} :catchall_a9

    .line 1579
    nop

    .line 1580
    iput-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->coverMenu:Landroid/widget/PopupWindow;

    .line 1581
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;

    if-eqz p1, :cond_a8

    new-instance v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$41;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$41;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 1587
    :cond_a8
    return-void

    .line 1576
    :catchall_a9
    move-exception p1

    .line 1577
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cover menu show failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1578
    return-void

    .line 1524
    :catchall_c1
    move-exception p1

    .line 1525
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cover menu inflate failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1526
    return-void

    .line 1515
    :cond_d9
    :goto_d9
    return-void
.end method

.method private showCoverMessage(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 1718
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1719
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1720
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1721
    const-string p2, "OK"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1722
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 1723
    new-instance p2, Lde/telekom/epub/ui/manga/MangaDetailActivity$46;

    invoke-direct {p2, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$46;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 1729
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    .line 1730
    return-void
.end method

.method private showHeaderMenu(Landroid/view/View;)V
    .registers 12

    .line 1382
    const-string v0, "TOLINO_MANGA"

    if-eqz p1, :cond_1a1

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    if-nez v1, :cond_a

    goto/16 :goto_1a1

    .line 1383
    :cond_a
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->dismissHeaderMenu()V

    .line 1384
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->dismissVolumeMenu()V

    .line 1385
    const-string v1, "dialog_manga_detail_menu"

    const-string v2, "layout"

    invoke-static {p0, v1, v2}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 1386
    if-nez v1, :cond_1b

    return-void

    .line 1389
    :cond_1b
    :try_start_1b
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1
    :try_end_24
    .catchall {:try_start_1b .. :try_end_24} :catchall_189

    .line 1393
    nop

    .line 1394
    nop

    .line 1395
    const-string v2, "manga_detail_menu_select"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    .line 1394
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 1396
    nop

    .line 1397
    const-string v3, "manga_detail_menu_hide_read"

    invoke-static {p0, v3}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    .line 1396
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 1398
    nop

    .line 1399
    const-string v4, "manga_detail_menu_delete"

    invoke-static {p0, v4}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    .line 1398
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 1400
    if-eqz v2, :cond_56

    .line 1401
    new-instance v5, Lde/telekom/epub/ui/manga/MangaDetailActivity$30;

    invoke-direct {v5, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$30;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1408
    :cond_56
    if-eqz v3, :cond_6c

    .line 1409
    iget-boolean v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->hideRead:Z

    if-eqz v2, :cond_5f

    const-string v2, "UNHIDE READ"

    goto :goto_61

    :cond_5f
    const-string v2, "HIDE READ"

    :goto_61
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1410
    new-instance v2, Lde/telekom/epub/ui/manga/MangaDetailActivity$31;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$31;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1418
    :cond_6c
    nop

    .line 1419
    const-string v2, "manga_detail_menu_refresh_meta"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    .line 1418
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 1420
    const/16 v3, 0x8

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v2, :cond_9d

    .line 1421
    iget-object v7, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    if-eqz v7, :cond_89

    iget-boolean v7, v7, Lde/telekom/epub/ui/manga/MangaStore$Series;->folder:Z

    if-eqz v7, :cond_89

    const/4 v7, 0x1

    goto :goto_8a

    :cond_89
    const/4 v7, 0x0

    .line 1422
    :goto_8a
    if-eqz v7, :cond_8e

    const/4 v8, 0x0

    goto :goto_90

    :cond_8e
    const/16 v8, 0x8

    :goto_90
    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1423
    if-eqz v7, :cond_9d

    .line 1424
    new-instance v7, Lde/telekom/epub/ui/manga/MangaDetailActivity$32;

    invoke-direct {v7, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$32;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1433
    :cond_9d
    nop

    .line 1434
    const-string v2, "manga_detail_menu_remove_library"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    .line 1433
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 1435
    nop

    .line 1436
    const-string v7, "manga_detail_menu_remove_divider"

    invoke-static {p0, v7}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v7

    .line 1435
    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    .line 1437
    iget-object v8, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    if-eqz v8, :cond_bf

    iget-boolean v8, v8, Lde/telekom/epub/ui/manga/MangaStore$Series;->library:Z

    if-eqz v8, :cond_bf

    const/4 v8, 0x1

    goto :goto_c0

    :cond_bf
    const/4 v8, 0x0

    .line 1438
    :goto_c0
    if-eqz v2, :cond_d5

    .line 1439
    if-eqz v8, :cond_c6

    const/4 v9, 0x0

    goto :goto_c8

    :cond_c6
    const/16 v9, 0x8

    :goto_c8
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1440
    if-eqz v8, :cond_d5

    .line 1441
    new-instance v9, Lde/telekom/epub/ui/manga/MangaDetailActivity$33;

    invoke-direct {v9, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$33;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1450
    :cond_d5
    if-eqz v7, :cond_e0

    .line 1451
    if-eqz v8, :cond_db

    const/4 v2, 0x0

    goto :goto_dd

    :cond_db
    const/16 v2, 0x8

    :goto_dd
    invoke-virtual {v7, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1453
    :cond_e0
    if-eqz v4, :cond_104

    .line 1454
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    if-eqz v2, :cond_f7

    iget-boolean v2, v2, Lde/telekom/epub/ui/manga/MangaStore$Series;->library:Z

    if-eqz v2, :cond_f7

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_f7

    .line 1455
    const-string v2, "DELETE DOWNLOADED"

    goto :goto_f9

    :cond_f7
    const-string v2, "DELETE MANGA"

    .line 1454
    :goto_f9
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1456
    new-instance v2, Lde/telekom/epub/ui/manga/MangaDetailActivity$34;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$34;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1464
    :cond_104
    new-instance v2, Landroid/widget/PopupWindow;

    const/4 v4, -0x2

    const/16 v7, 0x118

    invoke-direct {v2, v1, v7, v4, v5}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    .line 1466
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v6}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v2, v1}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1467
    invoke-virtual {v2, v5}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 1468
    invoke-virtual {v2, v5}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    .line 1469
    invoke-virtual {v2, v5}, Landroid/widget/PopupWindow;->setTouchable(Z)V

    .line 1470
    new-instance v1, Lde/telekom/epub/ui/manga/MangaDetailActivity$35;

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/manga/MangaDetailActivity$35;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Landroid/widget/PopupWindow;)V

    invoke-virtual {v2, v1}, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    .line 1477
    const/4 v1, 0x2

    new-array v4, v1, [I

    .line 1478
    invoke-virtual {p1, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 1479
    aget v6, v4, v6

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v8

    div-int/2addr v8, v1

    add-int/2addr v6, v8

    .line 1480
    nop

    .line 1482
    add-int/lit16 v6, v6, -0xfa

    .line 1483
    aget v1, v4, v5

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    add-int/2addr v1, p1

    add-int/lit8 v1, v1, -0xc

    .line 1484
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1485
    add-int/lit16 v4, v6, 0x118

    sub-int/2addr p1, v3

    if-le v4, p1, :cond_150

    .line 1486
    add-int/lit16 v6, p1, -0x118

    .line 1488
    :cond_150
    if-ge v6, v3, :cond_153

    goto :goto_154

    :cond_153
    move v3, v6

    .line 1490
    :goto_154
    :try_start_154
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    const/16 v4, 0x33

    invoke-virtual {v2, p1, v4, v3, v1}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V
    :try_end_161
    .catchall {:try_start_154 .. :try_end_161} :catchall_171

    .line 1495
    nop

    .line 1496
    iput-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->headerMenu:Landroid/widget/PopupWindow;

    .line 1497
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;

    if-eqz p1, :cond_170

    new-instance v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$36;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$36;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 1503
    :cond_170
    return-void

    .line 1492
    :catchall_171
    move-exception p1

    .line 1493
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "header menu show failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1494
    return-void

    .line 1390
    :catchall_189
    move-exception p1

    .line 1391
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "header menu inflate failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1392
    return-void

    .line 1382
    :cond_1a1
    :goto_1a1
    return-void
.end method

.method private showVolumeMenu(Lde/telekom/epub/ui/manga/MangaStore$Volume;Landroid/view/View;)V
    .registers 13

    .line 1929
    const-string v0, "TOLINO_MANGA"

    if-eqz p1, :cond_106

    if-eqz p2, :cond_106

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->series:Lde/telekom/epub/ui/manga/MangaStore$Series;

    if-nez v1, :cond_c

    goto/16 :goto_106

    .line 1930
    :cond_c
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->dismissVolumeMenu()V

    .line 1931
    const-string v1, "dialog_manga_volume_menu"

    const-string v2, "layout"

    invoke-static {p0, v1, v2}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 1932
    if-nez v1, :cond_1a

    return-void

    .line 1935
    :cond_1a
    :try_start_1a
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1
    :try_end_23
    .catchall {:try_start_1a .. :try_end_23} :catchall_ee

    .line 1939
    nop

    .line 1940
    nop

    .line 1941
    const-string v2, "manga_volume_menu_read"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    .line 1940
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 1942
    nop

    .line 1943
    const-string v3, "manga_volume_menu_unread"

    invoke-static {p0, v3}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    .line 1942
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 1944
    nop

    .line 1945
    const-string v4, "manga_volume_menu_delete"

    invoke-static {p0, v4}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    .line 1944
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 1946
    iget v5, p1, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-lez v5, :cond_59

    iget v5, p1, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    iget v8, p1, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    if-lt v5, v8, :cond_59

    const/4 v5, 0x1

    goto :goto_5a

    :cond_59
    const/4 v5, 0x0

    .line 1947
    :goto_5a
    const/16 v8, 0x8

    if-eqz v2, :cond_6f

    .line 1948
    if-eqz v5, :cond_63

    const/16 v9, 0x8

    goto :goto_64

    :cond_63
    const/4 v9, 0x0

    :goto_64
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1949
    new-instance v9, Lde/telekom/epub/ui/manga/MangaDetailActivity$57;

    invoke-direct {v9, p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity$57;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaStore$Volume;)V

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1956
    :cond_6f
    if-eqz v3, :cond_7f

    .line 1957
    if-eqz v5, :cond_74

    const/4 v8, 0x0

    :cond_74
    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1958
    new-instance v2, Lde/telekom/epub/ui/manga/MangaDetailActivity$58;

    invoke-direct {v2, p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity$58;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaStore$Volume;)V

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1965
    :cond_7f
    if-eqz v4, :cond_89

    .line 1966
    new-instance v2, Lde/telekom/epub/ui/manga/MangaDetailActivity$59;

    invoke-direct {v2, p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity$59;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaStore$Volume;)V

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1973
    :cond_89
    new-instance p1, Landroid/widget/PopupWindow;

    .line 1974
    const/high16 v2, 0x43820000    # 260.0f

    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->px(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, -0x2

    invoke-direct {p1, v1, v2, v3}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;II)V

    .line 1975
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v7}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v1}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1976
    invoke-virtual {p1, v6}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 1977
    invoke-virtual {p1, v6}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    .line 1978
    invoke-virtual {p1, v6}, Landroid/widget/PopupWindow;->setTouchable(Z)V

    .line 1979
    new-instance v1, Lde/telekom/epub/ui/manga/MangaDetailActivity$60;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity$60;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Landroid/widget/PopupWindow;)V

    invoke-virtual {p1, v1}, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    .line 1986
    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    add-int/lit8 v1, v1, -0xa

    invoke-static {v7, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 1988
    const/high16 v2, 0x40000000    # 2.0f

    :try_start_bf
    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->px(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p1, p2, v1, v2}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;II)V
    :try_end_c6
    .catchall {:try_start_bf .. :try_end_c6} :catchall_d6

    .line 1992
    nop

    .line 1993
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->volumeMenu:Landroid/widget/PopupWindow;

    .line 1994
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;

    if-eqz p1, :cond_d5

    new-instance p2, Lde/telekom/epub/ui/manga/MangaDetailActivity$61;

    invoke-direct {p2, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$61;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 2000
    :cond_d5
    return-void

    .line 1989
    :catchall_d6
    move-exception p1

    .line 1990
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "volume menu show failed: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1991
    return-void

    .line 1936
    :catchall_ee
    move-exception p1

    .line 1937
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "volume menu inflate failed: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1938
    return-void

    .line 1929
    :cond_106
    :goto_106
    return-void
.end method

.method private static sleepQuiet(J)V
    .registers 2

    .line 1058
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 1059
    :goto_3
    goto :goto_6

    :catchall_4
    move-exception p0

    goto :goto_3

    .line 1060
    :goto_6
    return-void
.end method

.method private sortOnlineChapters()V
    .registers 8

    .line 640
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineRaw:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_13

    .line 641
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineRaw:Ljava/util/ArrayList;

    new-instance v1, Lde/telekom/epub/ui/manga/MangaDetailActivity$19;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$19;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 670
    :cond_13
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineChapters:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 671
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineRaw:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 672
    const/4 v1, 0x0

    :goto_1f
    if-ge v1, v0, :cond_45

    .line 673
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineRaw:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    .line 674
    if-nez v2, :cond_2c

    goto :goto_42

    .line 675
    :cond_2c
    const-string v3, "id"

    const-string v4, ""

    invoke-static {v2, v3, v4}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 676
    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineChapters:Ljava/util/ArrayList;

    new-instance v5, Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;

    invoke-static {v2, v1, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->chapterTitle(Lorg/json/JSONObject;II)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v2, v3, v6}, Lde/telekom/epub/ui/manga/MangaDetailActivity$OnlineChapter;-><init>(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 672
    :goto_42
    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    .line 678
    :cond_45
    return-void
.end method

.method private toggleHideRead()V
    .registers 3

    .line 1363
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->hideRead:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->hideRead:Z

    .line 1364
    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/MangaSettings;->setHideRead(Landroid/content/Context;Z)V

    .line 1365
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->orderVolumes()V

    .line 1366
    const/4 v0, 0x0

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    .line 1367
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->turns:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->turns:I

    .line 1368
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->renderList()V

    .line 1369
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;

    if-eqz v1, :cond_1f

    invoke-static {v1, v0}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 1370
    :cond_1f
    return-void
.end method

.method private toggleSelected(Lde/telekom/epub/ui/manga/MangaStore$Volume;)V
    .registers 3

    .line 1354
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->selectMode:Z

    if-eqz v0, :cond_2d

    if-eqz p1, :cond_2d

    iget-object v0, p1, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    if-nez v0, :cond_b

    goto :goto_2d

    .line 1355
    :cond_b
    iget-object p1, p1, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    .line 1356
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->selectedVolumes:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1e

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->selectedVolumes:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 1357
    :cond_1e
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->updateSelectionHeader()V

    .line 1358
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->renderList()V

    .line 1359
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;

    if-eqz p1, :cond_2c

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 1360
    :cond_2c
    return-void

    .line 1354
    :cond_2d
    :goto_2d
    return-void
.end method

.method private turn(I)V
    .registers 4

    .line 1071
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->pageCount()I

    move-result v0

    .line 1072
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    add-int/2addr v1, p1

    .line 1073
    if-ltz v1, :cond_25

    if-lt v1, v0, :cond_c

    goto :goto_25

    .line 1074
    :cond_c
    iput v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->page:I

    .line 1075
    iget p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->turns:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->turns:I

    .line 1076
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->renderCurrent()V

    .line 1077
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->turns:I

    rem-int/lit8 v1, v1, 0x4

    if-nez v1, :cond_20

    goto :goto_21

    :cond_20
    const/4 v0, 0x0

    :goto_21
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 1078
    return-void

    .line 1073
    :cond_25
    :goto_25
    return-void
.end method

.method private updateBatteryIcon()V
    .registers 7

    .line 390
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->batteryIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 391
    :cond_5
    const-string v0, "head_battery_full"

    .line 393
    :try_start_7
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v1

    .line 394
    if-eqz v1, :cond_53

    .line 395
    const-string v2, "status"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 396
    const-string v4, "level"

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 397
    const-string v4, "scale"

    const/16 v5, 0x64

    invoke-virtual {v1, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 398
    if-gtz v1, :cond_2e

    const/16 v1, 0x64

    .line 399
    :cond_2e
    mul-int/lit8 v3, v3, 0x64

    div-int/2addr v3, v1

    .line 400
    const/4 v1, 0x2

    if-ne v2, v1, :cond_37

    const-string v0, "head_battery_charging"

    goto :goto_53

    .line 401
    :cond_37
    const/4 v1, 0x5

    if-gt v3, v1, :cond_3d

    const-string v0, "head_battery_empty"

    goto :goto_53

    .line 402
    :cond_3d
    const/16 v1, 0x14

    if-gt v3, v1, :cond_44

    const-string v0, "head_battery_low"

    goto :goto_53

    .line 403
    :cond_44
    const/16 v1, 0x32

    if-gt v3, v1, :cond_4b

    const-string v0, "head_battery_medium1"

    goto :goto_53

    .line 404
    :cond_4b
    const/16 v1, 0x5a

    if-gt v3, v1, :cond_53

    const-string v0, "head_battery_medium2"
    :try_end_51
    .catchall {:try_start_7 .. :try_end_51} :catchall_52

    goto :goto_53

    .line 406
    :catchall_52
    move-exception v1

    :cond_53
    :goto_53
    nop

    .line 407
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->batteryIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 408
    return-void
.end method

.method private updateSelectionHeader()V
    .registers 6

    .line 1317
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->statusIcons:Landroid/view/View;

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_12

    .line 1318
    iget-boolean v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->selectMode:Z

    if-eqz v3, :cond_e

    const/16 v3, 0x8

    goto :goto_f

    :cond_e
    const/4 v3, 0x0

    :goto_f
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1320
    :cond_12
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->selectActions:Landroid/view/View;

    if-eqz v0, :cond_1e

    .line 1321
    iget-boolean v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->selectMode:Z

    if-eqz v3, :cond_1b

    const/4 v1, 0x0

    :cond_1b
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1323
    :cond_1e
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->deleteSelectedButton:Landroid/widget/TextView;

    if-eqz v0, :cond_68

    .line 1324
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->selectedVolumes:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->size()I

    move-result v0

    .line 1325
    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->selectMode:Z

    if-eqz v1, :cond_2f

    if-lez v0, :cond_2f

    const/4 v2, 0x1

    .line 1326
    :cond_2f
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->deleteSelectedButton:Landroid/widget/TextView;

    if-lez v0, :cond_4d

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "DELETE ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ")"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_4f

    :cond_4d
    const-string v0, "DELETE"

    :goto_4f
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1327
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->deleteSelectedButton:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1328
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->deleteSelectedButton:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1329
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->deleteSelectedButton:Landroid/widget/TextView;

    if-eqz v2, :cond_62

    const/4 v1, -0x1

    goto :goto_65

    :cond_62
    const v1, -0x888889

    :goto_65
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1331
    :cond_68
    return-void
.end method

.method private updateSortButton()V
    .registers 3

    .line 1218
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->sortButton:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 1219
    :cond_5
    nop

    .line 1220
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->sortDescending:Z

    if-eqz v0, :cond_d

    const-string v0, "ic_manga_sort_desc"

    goto :goto_f

    :cond_d
    const-string v0, "ic_manga_sort_asc"

    .line 1219
    :goto_f
    const-string v1, "drawable"

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1221
    if-eqz v0, :cond_1c

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->sortButton:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1222
    :cond_1c
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->sortButton:Landroid/widget/ImageView;

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->sortDescending:Z

    if-eqz v1, :cond_25

    .line 1223
    const-string v1, "Sorted high to low"

    goto :goto_27

    :cond_25
    const-string v1, "Sorted low to high"

    .line 1222
    :goto_27
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1224
    return-void
.end method

.method private updateStatusIcons()V
    .registers 1

    .line 366
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->updateWifiIcon()V

    .line 367
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->updateBatteryIcon()V

    .line 368
    return-void
.end method

.method private updateTabs()V
    .registers 5

    .line 481
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->tabDownloadedLabel:Landroid/widget/TextView;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_10

    iget v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->tab:I

    if-nez v3, :cond_c

    const/4 v3, 0x1

    goto :goto_d

    :cond_c
    const/4 v3, 0x0

    :goto_d
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setSelected(Z)V

    .line 482
    :cond_10
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->tabAvailableLabel:Landroid/widget/TextView;

    if-eqz v0, :cond_1c

    iget v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->tab:I

    if-ne v3, v2, :cond_19

    const/4 v1, 0x1

    :cond_19
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 483
    :cond_1c
    return-void
.end method

.method private updateWifiIcon()V
    .registers 5

    .line 371
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->wifiIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 372
    :cond_5
    const-string v0, "head_wifi_disconnected"

    .line 374
    :try_start_7
    const-string v1, "wifi"

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    .line 375
    if-eqz v1, :cond_41

    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v2

    if-eqz v2, :cond_41

    .line 376
    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    .line 377
    if-eqz v1, :cond_41

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_41

    .line 378
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v1

    .line 379
    const/16 v2, -0x3c

    if-lt v1, v2, :cond_2f

    const-string v0, "head_wifi_full"

    goto :goto_41

    .line 380
    :cond_2f
    const/16 v2, -0x46

    if-lt v1, v2, :cond_36

    const-string v0, "head_wifi_high"

    goto :goto_41

    .line 381
    :cond_36
    const/16 v2, -0x50

    if-lt v1, v2, :cond_3d

    const-string v0, "head_wifi_low"

    goto :goto_41

    .line 382
    :cond_3d
    const-string v0, "head_wifi_zero"
    :try_end_3f
    .catchall {:try_start_7 .. :try_end_3f} :catchall_40

    goto :goto_41

    .line 385
    :catchall_40
    move-exception v1

    :cond_41
    :goto_41
    nop

    .line 386
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->wifiIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 387
    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 3

    .line 417
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->swipe:Lde/telekom/epub/ui/manga/MangaSwipe;

    if-eqz v0, :cond_c

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/manga/MangaSwipe;->handle(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 p1, 0x1

    return p1

    .line 418
    :cond_c
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 142
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 143
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/ui/manga/AniListStore;->init(Landroid/content/Context;)V

    .line 144
    const-string p1, "activity_manga_detail"

    const-string v0, "layout"

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 145
    if-nez p1, :cond_1f

    .line 146
    const-string p1, "TOLINO_MANGA"

    const-string v0, "activity_manga_detail layout missing"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->finish()V

    .line 148
    return-void

    .line 150
    :cond_1f
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->setContentView(I)V

    .line 151
    new-instance p1, Lde/telekom/epub/ui/manga/MangaSwipe;

    new-instance v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$2;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-direct {p1, p0, v0}, Lde/telekom/epub/ui/manga/MangaSwipe;-><init>(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaSwipe$Listener;)V

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->swipe:Lde/telekom/epub/ui/manga/MangaSwipe;

    .line 158
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-nez p1, :cond_36

    const/4 p1, 0x0

    goto :goto_40

    :cond_36
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "series_id"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_40
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->seriesId:Ljava/lang/String;

    .line 159
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaSettings;->hideRead(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->hideRead:Z

    .line 160
    const-string p1, "manga_detail_root"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;

    .line 161
    const-string p1, "manga_detail_wifi"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->wifiIcon:Landroid/widget/ImageView;

    .line 162
    const-string p1, "manga_detail_battery"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->batteryIcon:Landroid/widget/ImageView;

    .line 163
    const-string p1, "manga_detail_menu"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->menuButton:Landroid/widget/ImageView;

    .line 164
    const-string p1, "manga_detail_status_icons"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->statusIcons:Landroid/view/View;

    .line 165
    const-string p1, "manga_detail_select_actions"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->selectActions:Landroid/view/View;

    .line 166
    const-string p1, "manga_detail_cancel"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->cancelSelectButton:Landroid/widget/TextView;

    .line 167
    nop

    .line 168
    const-string p1, "manga_detail_delete_selected"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    .line 167
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->deleteSelectedButton:Landroid/widget/TextView;

    .line 169
    const-string p1, "manga_detail_cover"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->coverView:Landroid/widget/ImageView;

    .line 170
    const-string p1, "manga_detail_placeholder"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->placeholder:Landroid/widget/TextView;

    .line 171
    const-string p1, "manga_detail_cover_box"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 172
    const-string v0, "manga_detail_header"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->headerView:Landroid/view/View;

    .line 173
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->headerCoverBox:Landroid/view/View;

    .line 174
    const-string v0, "manga_detail_header_info"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->headerInfo:Landroid/view/View;

    .line 175
    const-string v0, "manga_detail_header_actions"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->headerActions:Landroid/view/View;

    .line 176
    new-instance v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$3;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity$3;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Landroid/view/View;)V

    .line 184
    const/4 v1, 0x1

    if-eqz p1, :cond_10d

    .line 185
    invoke-virtual {p1, v1}, Landroid/view/View;->setLongClickable(Z)V

    .line 186
    invoke-virtual {p1, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 188
    :cond_10d
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->coverView:Landroid/widget/ImageView;

    if-eqz p1, :cond_119

    .line 189
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setLongClickable(Z)V

    .line 190
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->coverView:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 192
    :cond_119
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->placeholder:Landroid/widget/TextView;

    if-eqz p1, :cond_125

    .line 193
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setLongClickable(Z)V

    .line 194
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->placeholder:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 196
    :cond_125
    const-string p1, "manga_detail_name"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->nameView:Landroid/widget/TextView;

    .line 197
    const-string p1, "manga_detail_count"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->countView:Landroid/widget/TextView;

    .line 198
    const-string p1, "manga_detail_progress"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ProgressBar;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->progressBar:Landroid/widget/ProgressBar;

    .line 199
    const-string p1, "manga_detail_progress_text"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->progressText:Landroid/widget/TextView;

    .line 200
    const-string p1, "manga_detail_continue"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->continueButton:Landroid/widget/TextView;

    .line 201
    const-string p1, "manga_detail_list"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->list:Landroid/widget/LinearLayout;

    .line 202
    const-string p1, "manga_detail_prev"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->prevButton:Landroid/view/View;

    .line 203
    const-string p1, "manga_detail_next"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->nextButton:Landroid/view/View;

    .line 204
    const-string p1, "manga_detail_page"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->pageLabel:Landroid/widget/TextView;

    .line 205
    const-string p1, "manga_detail_tab_downloaded"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->tabDownloaded:Landroid/view/View;

    .line 206
    const-string p1, "manga_detail_tab_available"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->tabAvailable:Landroid/view/View;

    .line 207
    nop

    .line 208
    const-string p1, "manga_detail_tab_downloaded_label"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    .line 207
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->tabDownloadedLabel:Landroid/widget/TextView;

    .line 209
    nop

    .line 210
    const-string p1, "manga_detail_tab_available_label"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    .line 209
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->tabAvailableLabel:Landroid/widget/TextView;

    .line 211
    const-string p1, "manga_detail_status"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->statusText:Landroid/widget/TextView;

    .line 212
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->tabDownloaded:Landroid/view/View;

    if-eqz p1, :cond_1ef

    .line 213
    new-instance v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$4;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$4;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 220
    :cond_1ef
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->tabAvailable:Landroid/view/View;

    if-eqz p1, :cond_1fb

    .line 221
    new-instance v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$5;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$5;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 229
    :cond_1fb
    const-string p1, "manga_detail_back"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 230
    if-eqz p1, :cond_20f

    .line 231
    new-instance v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$6;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$6;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 238
    :cond_20f
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->continueButton:Landroid/widget/TextView;

    if-eqz p1, :cond_21b

    .line 239
    new-instance v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$7;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$7;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 246
    :cond_21b
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->menuButton:Landroid/widget/ImageView;

    if-eqz p1, :cond_227

    .line 247
    new-instance v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$8;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$8;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 254
    :cond_227
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->cancelSelectButton:Landroid/widget/TextView;

    if-eqz p1, :cond_233

    .line 255
    new-instance v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$9;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$9;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 262
    :cond_233
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->deleteSelectedButton:Landroid/widget/TextView;

    if-eqz p1, :cond_23f

    .line 263
    new-instance v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$10;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$10;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 270
    :cond_23f
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->prevButton:Landroid/view/View;

    if-eqz p1, :cond_24b

    .line 271
    new-instance v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$11;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$11;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 278
    :cond_24b
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->nextButton:Landroid/view/View;

    if-eqz p1, :cond_257

    .line 279
    new-instance v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$12;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$12;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 286
    :cond_257
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaSettings;->defaultSortDescending(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->sortDescending:Z

    .line 287
    const-string p1, "manga_detail_sort"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->sortButton:Landroid/widget/ImageView;

    .line 288
    if-eqz p1, :cond_275

    .line 289
    new-instance v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$13;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$13;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 303
    :cond_275
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->updateSortButton()V

    .line 304
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->updateSelectionHeader()V

    .line 305
    return-void
.end method

.method protected onDestroy()V
    .registers 4

    .line 423
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->destroyed:Z

    .line 424
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineGen:I

    add-int/2addr v1, v0

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineGen:I

    .line 425
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->activeJobId:Ljava/lang/String;

    .line 426
    const/4 v1, 0x0

    iput-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->activeJobId:Ljava/lang/String;

    .line 427
    iput-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->busyChapterId:Ljava/lang/String;

    .line 428
    if-eqz v0, :cond_1e

    .line 430
    :try_start_11
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lde/telekom/epub/ui/manga/MangaDetailActivity$15;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity$15;-><init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_1b
    .catchall {:try_start_11 .. :try_end_1b} :catchall_1c

    goto :goto_1d

    .line 436
    :catchall_1c
    move-exception v0

    :goto_1d
    nop

    .line 438
    :cond_1e
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->io:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 439
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_34

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->bridgeStartedByUs:Z

    if-eqz v0, :cond_34

    .line 440
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuBridge;->stop(Landroid/content/Context;)V

    .line 442
    :cond_34
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->dismissVolumeMenu()V

    .line 443
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->dismissHeaderMenu()V

    .line 444
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->dismissCoverMenu()V

    .line 445
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 446
    return-void
.end method

.method protected onPause()V
    .registers 2

    .line 319
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 320
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->dismissVolumeMenu()V

    .line 321
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->dismissHeaderMenu()V

    .line 322
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->dismissCoverMenu()V

    .line 323
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_19

    .line 325
    :try_start_10
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_13
    .catchall {:try_start_10 .. :try_end_13} :catchall_14

    goto :goto_15

    .line 326
    :catchall_14
    move-exception v0

    :goto_15
    nop

    .line 327
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 329
    :cond_19
    return-void
.end method

.method protected onResume()V
    .registers 2

    .line 309
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 310
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->applyLightButton()V

    .line 311
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->registerStatus()V

    .line 312
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->updateStatusIcons()V

    .line 313
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListSync;->flushQueueAsync(Landroid/content/Context;)V

    .line 314
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->loadSeries()V

    .line 315
    return-void
.end method
