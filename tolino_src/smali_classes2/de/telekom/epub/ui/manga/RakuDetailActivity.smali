.class public final Lde/telekom/epub/ui/manga/RakuDetailActivity;
.super Landroid/app/Activity;
.source "RakuDetailActivity.java"


# static fields
.field private static final PAGE_SIZE:I = 0x7

.field private static final REFRESH_EVERY_TURNS:I = 0x4

.field private static final TAG:Ljava/lang/String; = "TOLINO_RAKU"


# instance fields
.field private actionBusy:Z

.field private volatile activeJobId:Ljava/lang/String;

.field private aniMeta:Lorg/json/JSONObject;

.field private aniTitle:Ljava/lang/String;

.field private batteryIcon:Landroid/widget/ImageView;

.field private busyChapterId:Ljava/lang/String;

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

.field private chapters:Lorg/json/JSONArray;

.field private coverGen:I

.field private volatile coverUrl:Ljava/lang/String;

.field private descView:Landroid/widget/TextView;

.field private destroyed:Z

.field private detailCover:Landroid/widget/ImageView;

.field private detailCoverPlaceholder:Landroid/widget/TextView;

.field private details:Lorg/json/JSONObject;

.field private discoverButton:Landroid/view/View;

.field private downloadAllBusy:Z

.field private downloadAllButton:Landroid/widget/TextView;

.field private downloadAllGen:I

.field private downloadDir:Ljava/lang/String;

.field private final handler:Landroid/os/Handler;

.field private inLibrary:Z

.field private final io:Ljava/util/concurrent/ExecutorService;

.field private lastProgressRefresh:J

.field private libraryButton:Landroid/widget/TextView;

.field private listView:Landroid/widget/LinearLayout;

.field private loadGen:I

.field private loading:Z

.field private mangaId:Ljava/lang/String;

.field private metaView:Landroid/widget/TextView;

.field private nameView:Landroid/widget/TextView;

.field private nextButton:Landroid/view/View;

.field private onlineListener:Lde/telekom/epub/ui/manga/MangaOnline$Listener;

.field private page:I

.field private pageLabel:Landroid/widget/TextView;

.field private prevButton:Landroid/view/View;

.field private rootView:Landroid/view/View;

.field private final rowViews:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private sortButton:Landroid/widget/ImageView;

.field private sortDescending:Z

.field private sourceId:Ljava/lang/String;

.field private statusReceiver:Landroid/content/BroadcastReceiver;

.field private statusView:Landroid/widget/TextView;

.field private swipe:Lde/telekom/epub/ui/manga/MangaSwipe;

.field private syncPending:Z

.field private syncRunning:Z

.field private titleExtra:Ljava/lang/String;

.field private turns:I

.field private wifiIcon:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>()V
    .registers 5

    .line 38
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 43
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->handler:Landroid/os/Handler;

    .line 64
    const-string v0, ""

    iput-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->aniTitle:Ljava/lang/String;

    .line 65
    const/4 v1, 0x0

    iput v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->coverGen:I

    .line 70
    iput-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->coverUrl:Ljava/lang/String;

    .line 71
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->inLibrary:Z

    .line 72
    const-string v0, "/storage/sdcard1/koreader/rakuyomi/downloads"

    iput-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadDir:Ljava/lang/String;

    .line 74
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapters:Lorg/json/JSONArray;

    .line 75
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->sortDescending:Z

    .line 76
    iput v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->page:I

    .line 78
    iput v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->turns:I

    .line 79
    iput v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->loadGen:I

    .line 80
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->destroyed:Z

    .line 81
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->loading:Z

    .line 82
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->actionBusy:Z

    .line 83
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->busyChapterId:Ljava/lang/String;

    .line 84
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllBusy:Z

    .line 85
    iput v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllGen:I

    .line 86
    iput-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->activeJobId:Ljava/lang/String;

    .line 87
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapterProgress:Ljava/util/HashMap;

    .line 88
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->rowViews:Ljava/util/HashMap;

    .line 89
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->lastProgressRefresh:J

    .line 90
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->syncRunning:Z

    .line 91
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->syncPending:Z

    .line 92
    new-instance v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity$1;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newCachedThreadPool(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->io:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/manga/RakuDetailActivity;I)V
    .registers 2

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->turn(I)V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->closeDiscover()V

    return-void
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/view/View;
    .registers 1

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->rootView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;
    .registers 1

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;
    .registers 1

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->destroyed:Z

    return p0
.end method

.method static synthetic access$1400(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->inLibrary:Z

    return p0
.end method

.method static synthetic access$1402(Lde/telekom/epub/ui/manga/RakuDetailActivity;Z)Z
    .registers 2

    .line 38
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->inLibrary:Z

    return p1
.end method

.method static synthetic access$1500(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/widget/TextView;
    .registers 1

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->libraryButton:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/os/Handler;
    .registers 1

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1700(Lde/telekom/epub/ui/manga/RakuDetailActivity;Z)V
    .registers 2

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->applyOnlineState(Z)V

    return-void
.end method

.method static synthetic access$1800(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->updateStatusIcons()V

    return-void
.end method

.method static synthetic access$1900(Lde/telekom/epub/ui/manga/RakuDetailActivity;)I
    .registers 1

    .line 38
    iget p0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->loadGen:I

    return p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->toggleLibrary()V

    return-void
.end method

.method static synthetic access$2002(Lde/telekom/epub/ui/manga/RakuDetailActivity;Z)Z
    .registers 2

    .line 38
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->loading:Z

    return p1
.end method

.method static synthetic access$2100(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)V
    .registers 2

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->setStatus(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2202(Lde/telekom/epub/ui/manga/RakuDetailActivity;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 2

    .line 38
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->details:Lorg/json/JSONObject;

    return-object p1
.end method

.method static synthetic access$2300(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;
    .registers 1

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadDir:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2302(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 38
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadDir:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2400(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;
    .registers 1

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->coverUrl:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2402(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 38
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->coverUrl:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2500(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->ensureAniListMeta()V

    return-void
.end method

.method static synthetic access$2600(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->bindDetailCover()V

    return-void
.end method

.method static synthetic access$2700(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->bindInfo()V

    return-void
.end method

.method static synthetic access$2800(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Lorg/json/JSONArray;
    .registers 1

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapters:Lorg/json/JSONArray;

    return-object p0
.end method

.method static synthetic access$2802(Lde/telekom/epub/ui/manga/RakuDetailActivity;Lorg/json/JSONArray;)Lorg/json/JSONArray;
    .registers 2

    .line 38
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapters:Lorg/json/JSONArray;

    return-object p1
.end method

.method static synthetic access$2900(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/widget/TextView;
    .registers 1

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->statusView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->onDownloadAllClick()V

    return-void
.end method

.method static synthetic access$3000(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->isDownloadStatus()Z

    move-result p0

    return p0
.end method

.method static synthetic access$3100(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->syncDownloadedToManga()V

    return-void
.end method

.method static synthetic access$3200(Lorg/json/JSONObject;)D
    .registers 3

    .line 38
    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapterNumber(Lorg/json/JSONObject;)D

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$3300(Lorg/json/JSONObject;II)Ljava/lang/String;
    .registers 3

    .line 38
    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapterTitle(Lorg/json/JSONObject;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3400(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)V
    .registers 2

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->saveLibraryAndCover(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3502(Lde/telekom/epub/ui/manga/RakuDetailActivity;Z)Z
    .registers 2

    .line 38
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->syncRunning:Z

    return p1
.end method

.method static synthetic access$3600(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->syncPending:Z

    return p0
.end method

.method static synthetic access$3602(Lde/telekom/epub/ui/manga/RakuDetailActivity;Z)Z
    .registers 2

    .line 38
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->syncPending:Z

    return p1
.end method

.method static synthetic access$3700(Lde/telekom/epub/ui/manga/RakuDetailActivity;Lorg/json/JSONObject;)V
    .registers 2

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->openChapter(Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$3800(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/util/HashMap;
    .registers 1

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapterProgress:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$3900(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;I)V
    .registers 3

    .line 38
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->applyRowProgress(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->sortDescending:Z

    return p0
.end method

.method static synthetic access$4000(Lde/telekom/epub/ui/manga/RakuDetailActivity;)J
    .registers 3

    .line 38
    iget-wide v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->lastProgressRefresh:J

    return-wide v0
.end method

.method static synthetic access$4002(Lde/telekom/epub/ui/manga/RakuDetailActivity;J)J
    .registers 3

    .line 38
    iput-wide p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->lastProgressRefresh:J

    return-wide p1
.end method

.method static synthetic access$402(Lde/telekom/epub/ui/manga/RakuDetailActivity;Z)Z
    .registers 2

    .line 38
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->sortDescending:Z

    return p1
.end method

.method static synthetic access$4100(Lde/telekom/epub/ui/manga/RakuDetailActivity;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 38
    invoke-direct {p0, p1, p2, p3, p4}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->finishChapterDownload(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4200(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->parseJobId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$4302(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 38
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->activeJobId:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$4400(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;
    .registers 1

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->busyChapterId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$4402(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 38
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->busyChapterId:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$4500(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;IZ)V
    .registers 4

    .line 38
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->postProgress(Ljava/lang/String;IZ)V

    return-void
.end method

.method static synthetic access$4600(Lde/telekom/epub/ui/manga/RakuDetailActivity;Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 3

    .line 38
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->markOpened(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4700(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)V
    .registers 2

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->openLocal(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4800(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;
    .registers 1

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->aniTitle:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$4902(Lde/telekom/epub/ui/manga/RakuDetailActivity;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 2

    .line 38
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->aniMeta:Lorg/json/JSONObject;

    return-object p1
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->updateSortButton()V

    return-void
.end method

.method static synthetic access$5000(Lde/telekom/epub/ui/manga/RakuDetailActivity;)I
    .registers 1

    .line 38
    iget p0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->coverGen:I

    return p0
.end method

.method static synthetic access$5100(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)V
    .registers 2

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->saveCoverForDownload(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$5202(Lde/telekom/epub/ui/manga/RakuDetailActivity;Z)Z
    .registers 2

    .line 38
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->actionBusy:Z

    return p1
.end method

.method static synthetic access$5300(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllBusy:Z

    return p0
.end method

.method static synthetic access$5302(Lde/telekom/epub/ui/manga/RakuDetailActivity;Z)Z
    .registers 2

    .line 38
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllBusy:Z

    return p1
.end method

.method static synthetic access$5400(Lde/telekom/epub/ui/manga/RakuDetailActivity;)I
    .registers 1

    .line 38
    iget p0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllGen:I

    return p0
.end method

.method static synthetic access$5500(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)V
    .registers 2

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->clearChapterProgress(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$5600(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/widget/TextView;
    .registers 1

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllButton:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$5700(Lde/telekom/epub/ui/manga/RakuDetailActivity;Z)V
    .registers 2

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->loadAll(Z)V

    return-void
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->sortChapters()V

    return-void
.end method

.method static synthetic access$702(Lde/telekom/epub/ui/manga/RakuDetailActivity;I)I
    .registers 2

    .line 38
    iput p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->page:I

    return p1
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/manga/RakuDetailActivity;)I
    .registers 1

    .line 38
    iget p0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->turns:I

    return p0
.end method

.method static synthetic access$808(Lde/telekom/epub/ui/manga/RakuDetailActivity;)I
    .registers 3

    .line 38
    iget v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->turns:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->turns:I

    return v0
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->renderChapters()V

    return-void
.end method

.method private applyLightButton()V
    .registers 7

    .line 334
    :try_start_0
    const-string v0, "de.telekom.epub.ui.activities.LightButton"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 335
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

    .line 338
    goto :goto_36

    .line 336
    :catchall_1d
    move-exception v0

    .line 337
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "light button unavailable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_RAKU"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 339
    :goto_36
    return-void
.end method

.method private applyOnlineState(Z)V
    .registers 4

    .line 372
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->discoverButton:Landroid/view/View;

    if-eqz v0, :cond_17

    .line 373
    if-eqz p1, :cond_8

    const/4 v1, 0x0

    goto :goto_a

    :cond_8
    const/16 v1, 0x8

    :goto_a
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 374
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->discoverButton:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setClickable(Z)V

    .line 375
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->discoverButton:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    .line 377
    :cond_17
    if-nez p1, :cond_2d

    iget-boolean p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->destroyed:Z

    if-nez p1, :cond_2d

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_2d

    .line 378
    const-string p1, "TOLINO_RAKU"

    const-string v0, "Discover detail closed: Internet is unavailable"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 379
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->finish()V

    .line 381
    :cond_2d
    return-void
.end method

.method private applyRowProgress(Ljava/lang/String;I)V
    .registers 7

    .line 853
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->rowViews:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    .line 854
    if-nez p1, :cond_b

    return-void

    .line 855
    :cond_b
    const-string v0, "manga_row_tag"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 856
    const-string v1, "manga_row_progress"

    invoke-static {p0, v1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 857
    const-string v2, "manga_row_bar"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ProgressBar;

    .line 858
    const/4 v2, 0x0

    if-eqz v0, :cond_3a

    .line 859
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 860
    const-string v3, "DOWNLOADING"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 862
    :cond_3a
    if-eqz v1, :cond_52

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "%"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 863
    :cond_52
    if-eqz p1, :cond_64

    .line 864
    invoke-virtual {p1, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 865
    const/16 v0, 0x64

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {v2, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 867
    :cond_64
    return-void
.end method

.method private bindDetailCover()V
    .registers 7

    .line 1171
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->detailCover:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 1172
    :cond_5
    iget v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->coverGen:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->coverGen:I

    .line 1173
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaTitle()Ljava/lang/String;

    move-result-object v1

    .line 1174
    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->detailCover:Landroid/widget/ImageView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 1175
    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->detailCover:Landroid/widget/ImageView;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1176
    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->detailCoverPlaceholder:Landroid/widget/TextView;

    if-eqz v2, :cond_40

    .line 1177
    const-string v3, "COVER"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1178
    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->detailCoverPlaceholder:Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1180
    :cond_40
    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->detailCover:Landroid/widget/ImageView;

    .line 1181
    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->detailCoverPlaceholder:Landroid/widget/TextView;

    .line 1182
    iget-object v4, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->coverUrl:Ljava/lang/String;

    new-instance v5, Lde/telekom/epub/ui/manga/RakuDetailActivity$24;

    invoke-direct {v5, p0, v0, v2, v3}, Lde/telekom/epub/ui/manga/RakuDetailActivity$24;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;ILandroid/widget/ImageView;Landroid/widget/TextView;)V

    const/16 v0, 0x168

    invoke-static {v1, v4, v0, v5}, Lde/telekom/epub/ui/manga/AniListDiscover;->loadCoverAsync(Ljava/lang/String;Ljava/lang/String;ILde/telekom/epub/ui/manga/AniListDiscover$CoverCallback;)V

    .line 1198
    return-void
.end method

.method private bindInfo()V
    .registers 8

    .line 441
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->titleExtra:Ljava/lang/String;

    const-string v1, ""

    if-nez v0, :cond_7

    move-object v0, v1

    .line 442
    :cond_7
    nop

    .line 443
    nop

    .line 444
    nop

    .line 445
    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->details:Lorg/json/JSONObject;

    if-eqz v2, :cond_30

    .line 446
    const-string v3, "title"

    invoke-static {v2, v3, v0}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 447
    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->details:Lorg/json/JSONObject;

    const-string v3, "author"

    invoke-static {v2, v3, v1}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 448
    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->details:Lorg/json/JSONObject;

    const-string v4, "status"

    invoke-static {v3, v4, v1}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 449
    iget-object v4, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->details:Lorg/json/JSONObject;

    const-string v5, "description"

    invoke-static {v4, v5, v1}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v6, v2

    move-object v2, v1

    move-object v1, v6

    goto :goto_32

    .line 445
    :cond_30
    move-object v2, v1

    move-object v3, v2

    .line 451
    :goto_32
    iget-object v4, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->nameView:Landroid/widget/TextView;

    if-eqz v4, :cond_41

    .line 452
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_3e

    const-string v0, "Manga"

    :cond_3e
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 454
    :cond_41
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 455
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_4f

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 456
    :cond_4f
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v1

    const-string v4, " | "

    if-lez v1, :cond_63

    .line 457
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_60

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 458
    :cond_60
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 460
    :cond_63
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->aniMeta:Lorg/json/JSONObject;

    if-eqz v1, :cond_98

    .line 461
    const-string v3, "averageScore"

    const/4 v5, -0x1

    invoke-virtual {v1, v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    .line 462
    if-ltz v1, :cond_82

    .line 463
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_79

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 464
    :cond_79
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "%"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 466
    :cond_82
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->aniMeta:Lorg/json/JSONObject;

    const-string v3, "year"

    invoke-virtual {v1, v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    .line 467
    if-lez v1, :cond_98

    .line 468
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_95

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 469
    :cond_95
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 472
    :cond_98
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;

    if-eqz v1, :cond_b6

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_b6

    .line 473
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_ab

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 474
    :cond_ab
    const-string v1, "Source: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 476
    :cond_b6
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->metaView:Landroid/widget/TextView;

    if-eqz v1, :cond_c1

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 477
    :cond_c1
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->descView:Landroid/widget/TextView;

    if-eqz v0, :cond_de

    .line 478
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_d7

    .line 479
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->descView:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 480
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->descView:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_de

    .line 482
    :cond_d7
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->descView:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 485
    :cond_de
    :goto_de
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->libraryButton:Landroid/widget/TextView;

    if-eqz v0, :cond_ee

    .line 486
    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->inLibrary:Z

    if-eqz v1, :cond_e9

    const-string v1, "REMOVE FROM LIBRARY"

    goto :goto_eb

    :cond_e9
    const-string v1, "ADD TO LIBRARY"

    :goto_eb
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 488
    :cond_ee
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllButton:Landroid/widget/TextView;

    if-eqz v0, :cond_fe

    .line 489
    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllBusy:Z

    if-eqz v1, :cond_f9

    const-string v1, "CANCEL DOWNLOAD"

    goto :goto_fb

    :cond_f9
    const-string v1, "DOWNLOAD ALL"

    :goto_fb
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 491
    :cond_fe
    return-void
.end method

.method private static chapterNumber(Lorg/json/JSONObject;)D
    .registers 5

    .line 669
    if-nez p0, :cond_5

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    return-wide v0

    .line 670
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

    .line 671
    :goto_19
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->parseFirstNumber(Ljava/lang/String;)D

    move-result-wide v0

    .line 672
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v3

    if-nez v3, :cond_24

    return-wide v0

    .line 673
    :cond_24
    const-string v0, "title"

    invoke-static {p0, v0, v2}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->parseFirstNumber(Ljava/lang/String;)D

    move-result-wide v0

    .line 674
    return-wide v0
.end method

.method private static chapterTitle(Lorg/json/JSONObject;II)Ljava/lang/String;
    .registers 6

    .line 710
    const-string v0, "title"

    const-string v1, ""

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 711
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_1a

    const-string v2, "Unknown title"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_67

    .line 712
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

    .line 713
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

    .line 714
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

    .line 716
    :cond_67
    return-object v0
.end method

.method private chapterTitleFor(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 10

    .line 720
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapters:Lorg/json/JSONArray;

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    .line 721
    nop

    .line 722
    const-string v1, "id"

    const-string v2, ""

    invoke-static {p1, v1, v2}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 723
    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_11
    if-ge v5, v0, :cond_33

    .line 724
    iget-object v6, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapters:Lorg/json/JSONArray;

    invoke-virtual {v6, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 725
    if-eq v6, p1, :cond_31

    if-eqz v6, :cond_2e

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_2e

    .line 726
    invoke-static {v6, v1, v2}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2e

    goto :goto_31

    .line 723
    :cond_2e
    add-int/lit8 v5, v5, 0x1

    goto :goto_11

    .line 727
    :cond_31
    :goto_31
    nop

    .line 728
    move v4, v5

    .line 731
    :cond_33
    invoke-static {p1, v4, v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapterTitle(Lorg/json/JSONObject;II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private clearChapterProgress(Ljava/lang/String;)V
    .registers 3

    .line 886
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapterProgress:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 887
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->listView:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_14

    .line 888
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->renderChapters()V

    .line 889
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->rootView:Landroid/view/View;

    if-eqz p1, :cond_14

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 891
    :cond_14
    return-void
.end method

.method private closeDiscover()V
    .registers 4

    .line 319
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 321
    :cond_7
    :try_start_7
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 322
    const-string v1, "de.telekom.epub.ui.manga.RakuActivity"

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    .line 323
    const/high16 v1, 0x24000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 324
    const-string v1, "close_discover"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 325
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1f
    .catchall {:try_start_7 .. :try_end_1f} :catchall_20

    .line 328
    goto :goto_39

    .line 326
    :catchall_20
    move-exception v0

    .line 327
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "discover close failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_RAKU"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 329
    :goto_39
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->finish()V

    .line 330
    return-void
.end method

.method private copyAndOpen(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 14

    .line 1035
    iput-object p2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->busyChapterId:Ljava/lang/String;

    .line 1036
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapterProgress:Ljava/util/HashMap;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, p2, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1037
    invoke-direct {p0, p2, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->applyRowProgress(Ljava/lang/String;I)V

    .line 1038
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->rootView:Landroid/view/View;

    if-eqz v0, :cond_16

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 1039
    :cond_16
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaTitle()Ljava/lang/String;

    move-result-object v4

    .line 1040
    nop

    .line 1041
    new-instance v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;

    move-object v2, v0

    move-object v3, p0

    move-object v5, p4

    move-object v6, p3

    move-object v7, p1

    move-object v8, p2

    invoke-direct/range {v2 .. v8}, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->runIo(Ljava/lang/Runnable;)V

    .line 1070
    return-void
.end method

.method private ensureAniListMeta()V
    .registers 3

    .line 1142
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaTitle()Ljava/lang/String;

    move-result-object v0

    .line 1143
    if-eqz v0, :cond_35

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_35

    const-string v1, "Manga"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    goto :goto_35

    .line 1147
    :cond_15
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->aniTitle:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    return-void

    .line 1148
    :cond_1e
    iput-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->aniTitle:Ljava/lang/String;

    .line 1149
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListDiscover;->getCached(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->aniMeta:Lorg/json/JSONObject;

    .line 1150
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->bindInfo()V

    .line 1151
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->bindDetailCover()V

    .line 1152
    new-instance v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$23;

    invoke-direct {v1, p0, v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity$23;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/AniListDiscover;->fetchOneAsync(Ljava/lang/String;Lde/telekom/epub/ui/manga/AniListDiscover$OneCallback;)V

    .line 1168
    return-void

    .line 1144
    :cond_35
    :goto_35
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->bindDetailCover()V

    .line 1145
    return-void
.end method

.method private finishChapterDownload(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 13

    .line 1074
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->handler:Landroid/os/Handler;

    new-instance v7, Lde/telekom/epub/ui/manga/RakuDetailActivity$21;

    move-object v1, v7

    move-object v2, p0

    move-object v3, p2

    move-object v4, p3

    move-object v5, p1

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/ui/manga/RakuDetailActivity$21;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1098
    return-void
.end method

.method private isDownloadStatus()Z
    .registers 2

    .line 594
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->busyChapterId:Ljava/lang/String;

    if-nez v0, :cond_b

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllBusy:Z

    if-eqz v0, :cond_9

    goto :goto_b

    .line 595
    :cond_9
    const/4 v0, 0x0

    return v0

    .line 594
    :cond_b
    :goto_b
    const/4 v0, 0x1

    return v0
.end method

.method private loadAll(Z)V
    .registers 5

    .line 494
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->destroyed:Z

    if-nez v0, :cond_3e

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_3e

    .line 495
    :cond_b
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaOnline;->isOnline(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_12

    return-void

    .line 496
    :cond_12
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->loading:Z

    if-eqz v0, :cond_17

    return-void

    .line 497
    :cond_17
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->loading:Z

    .line 498
    iget v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->loadGen:I

    add-int/2addr v1, v0

    iput v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->loadGen:I

    .line 499
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 500
    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapters:Lorg/json/JSONArray;

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-nez v2, :cond_35

    if-eqz p1, :cond_30

    const-string v2, "Refreshing..."

    goto :goto_32

    :cond_30
    const-string v2, "Loading chapters..."

    :goto_32
    invoke-direct {p0, v2}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->setStatus(Ljava/lang/String;)V

    .line 501
    :cond_35
    new-instance v2, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;

    invoke-direct {v2, p0, v0, v1, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity$14;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;Landroid/content/Context;IZ)V

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->runIo(Ljava/lang/Runnable;)V

    .line 591
    return-void

    .line 494
    :cond_3e
    :goto_3e
    return-void
.end method

.method private mangaTitle()Ljava/lang/String;
    .registers 4

    .line 613
    nop

    .line 614
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->details:Lorg/json/JSONObject;

    const-string v1, ""

    if-eqz v0, :cond_11

    const-string v2, "title"

    invoke-static {v0, v2, v1}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 615
    :cond_11
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1f

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->titleExtra:Ljava/lang/String;

    if-eqz v0, :cond_1f

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 616
    :cond_1f
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_26

    goto :goto_28

    :cond_26
    const-string v1, "Manga"

    :goto_28
    return-object v1
.end method

.method private markOpened(Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 5

    .line 1117
    :try_start_0
    const-string v0, "read"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    .line 1119
    goto :goto_8

    .line 1118
    :catchall_7
    move-exception p1

    .line 1120
    :goto_8
    new-instance p1, Lde/telekom/epub/ui/manga/RakuDetailActivity$22;

    invoke-direct {p1, p0, p2}, Lde/telekom/epub/ui/manga/RakuDetailActivity$22;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->runIo(Ljava/lang/Runnable;)V

    .line 1127
    return-void
.end method

.method private onDownloadAllClick()V
    .registers 10

    .line 1294
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllBusy:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_35

    .line 1295
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllBusy:Z

    .line 1296
    iget v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllGen:I

    add-int/2addr v2, v1

    iput v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllGen:I

    .line 1297
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllButton:Landroid/widget/TextView;

    if-eqz v1, :cond_16

    const-string v2, "DOWNLOAD ALL"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1298
    :cond_16
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->activeJobId:Ljava/lang/String;

    .line 1299
    const/4 v2, 0x0

    iput-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->activeJobId:Ljava/lang/String;

    .line 1300
    if-eqz v1, :cond_25

    .line 1301
    new-instance v2, Lde/telekom/epub/ui/manga/RakuDetailActivity$27;

    invoke-direct {v2, p0, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity$27;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)V

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->runIo(Ljava/lang/Runnable;)V

    .line 1308
    :cond_25
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapterProgress:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 1309
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->renderChapters()V

    .line 1310
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->rootView:Landroid/view/View;

    if-eqz v1, :cond_34

    invoke-static {v1, v0}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 1311
    :cond_34
    return-void

    .line 1313
    :cond_35
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->busyChapterId:Ljava/lang/String;

    if-eqz v0, :cond_3f

    .line 1314
    const-string v0, "Wait for the chapter download to finish."

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->setStatus(Ljava/lang/String;)V

    .line 1315
    return-void

    .line 1317
    :cond_3f
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllBusy:Z

    .line 1318
    iget v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllGen:I

    add-int/lit8 v5, v0, 0x1

    iput v5, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllGen:I

    .line 1319
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllButton:Landroid/widget/TextView;

    if-eqz v0, :cond_50

    const-string v1, "CANCEL DOWNLOAD"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1320
    :cond_50
    const-string v0, ""

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->setStatus(Ljava/lang/String;)V

    .line 1321
    iget-object v6, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapters:Lorg/json/JSONArray;

    .line 1322
    iget-object v7, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadDir:Ljava/lang/String;

    .line 1323
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaTitle()Ljava/lang/String;

    move-result-object v8

    .line 1324
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v4

    .line 1325
    new-instance v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v8}, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;IILorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->runIo(Ljava/lang/Runnable;)V

    .line 1475
    return-void
.end method

.method private openChapter(Lorg/json/JSONObject;)V
    .registers 11

    .line 896
    if-eqz p1, :cond_a0

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->busyChapterId:Ljava/lang/String;

    if-nez v0, :cond_a0

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllBusy:Z

    if-eqz v0, :cond_c

    goto/16 :goto_a0

    .line 901
    :cond_c
    const-string v0, "id"

    const-string v1, ""

    invoke-static {p1, v0, v1}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 902
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1b

    return-void

    .line 903
    :cond_1b
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapterTitleFor(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v7

    .line 904
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadDir:Ljava/lang/String;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaId:Ljava/lang/String;

    invoke-static {v0, v1, v2, v4}, Lde/telekom/epub/ui/manga/RakuClient;->chapterPath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 905
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaTitle()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v7}, Lde/telekom/epub/ui/manga/MangaStore;->findChapter(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 906
    if-eqz v1, :cond_5f

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_5f

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v5, 0x0

    cmp-long v8, v2, v5

    if-lez v8, :cond_5f

    .line 907
    if-eqz v0, :cond_4d

    .line 908
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v1, v2}, Lde/telekom/epub/ui/manga/MangaStore;->linkOnlineChapter(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)V

    .line 910
    :cond_4d
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaTitle()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->saveCoverForDownload(Ljava/lang/String;)V

    .line 911
    invoke-direct {p0, p1, v4}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->markOpened(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 912
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->openLocal(Ljava/lang/String;)V

    .line 913
    return-void

    .line 915
    :cond_5f
    if-eqz v0, :cond_76

    .line 916
    nop

    .line 917
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaTitle()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v7, v0}, Lde/telekom/epub/ui/manga/MangaStore;->chapterTarget(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 916
    invoke-static {p0, v1, v2}, Lde/telekom/epub/ui/manga/MangaStore;->linkOnlineChapter(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)V

    .line 919
    invoke-direct {p0, p1, v4, v0, v7}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->copyAndOpen(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 920
    return-void

    .line 922
    :cond_76
    iput-object v4, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->busyChapterId:Ljava/lang/String;

    .line 923
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapterProgress:Ljava/util/HashMap;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v4, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 924
    invoke-direct {p0, v4, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->applyRowProgress(Ljava/lang/String;I)V

    .line 925
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->rootView:Landroid/view/View;

    if-eqz v0, :cond_8c

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 926
    :cond_8c
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->getApplicationContext()Landroid/content/Context;

    .line 927
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaTitle()Ljava/lang/String;

    move-result-object v6

    .line 928
    nop

    .line 929
    new-instance v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;

    move-object v2, v0

    move-object v3, p0

    move-object v5, p1

    invoke-direct/range {v2 .. v7}, Lde/telekom/epub/ui/manga/RakuDetailActivity$19;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->runIo(Ljava/lang/Runnable;)V

    .line 1031
    return-void

    .line 897
    :cond_a0
    :goto_a0
    iget-boolean p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllBusy:Z

    if-eqz p1, :cond_aa

    const-string p1, "Downloading all chapters. Cancel first to open a chapter."

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->setStatus(Ljava/lang/String;)V

    goto :goto_b3

    .line 898
    :cond_aa
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->busyChapterId:Ljava/lang/String;

    if-eqz p1, :cond_b3

    const-string p1, "A chapter is downloading. Please wait..."

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->setStatus(Ljava/lang/String;)V

    .line 899
    :cond_b3
    :goto_b3
    return-void
.end method

.method private openLocal(Ljava/lang/String;)V
    .registers 3

    .line 1206
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1207
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p1

    if-nez p1, :cond_11

    .line 1208
    const-string p1, "Chapter file not found."

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->setStatus(Ljava/lang/String;)V

    .line 1209
    return-void

    .line 1211
    :cond_11
    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/MangaStore;->savedPage(Landroid/content/Context;Ljava/io/File;)I

    move-result p1

    .line 1212
    if-lez p1, :cond_18

    goto :goto_19

    :cond_18
    const/4 p1, 0x1

    :goto_19
    invoke-static {p0, v0, p1}, Lde/telekom/epub/ui/manga/MangaOpen;->openMangaVolume(Landroid/app/Activity;Ljava/io/File;I)V

    .line 1213
    return-void
.end method

.method private pageCount()I
    .registers 3

    .line 599
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapters:Lorg/json/JSONArray;

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    add-int/lit8 v0, v0, 0x7

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x7

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private static parseFirstNumber(Ljava/lang/String;)D
    .registers 11

    .line 678
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    if-nez p0, :cond_5

    return-wide v0

    .line 679
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    .line 680
    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 681
    :goto_b
    if-ge v4, v2, :cond_51

    .line 682
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 683
    const/16 v6, 0x30

    if-lt v5, v6, :cond_4e

    const/16 v7, 0x39

    if-gt v5, v7, :cond_4e

    .line 684
    nop

    .line 685
    move v5, v4

    .line 686
    :goto_1b
    if-ge v5, v2, :cond_43

    .line 687
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v8

    .line 688
    if-lt v8, v6, :cond_28

    if-gt v8, v7, :cond_28

    .line 689
    add-int/lit8 v5, v5, 0x1

    goto :goto_42

    .line 690
    :cond_28
    const/16 v9, 0x2e

    if-ne v8, v9, :cond_43

    if-nez v3, :cond_43

    add-int/lit8 v3, v5, 0x1

    if-ge v3, v2, :cond_43

    .line 691
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-lt v8, v6, :cond_43

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-gt v8, v7, :cond_43

    .line 692
    nop

    .line 693
    const/4 v5, 0x1

    move v5, v3

    const/4 v3, 0x1

    .line 697
    :goto_42
    goto :goto_1b

    .line 699
    :cond_43
    :try_start_43
    invoke-virtual {p0, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0
    :try_end_4b
    .catchall {:try_start_43 .. :try_end_4b} :catchall_4c

    return-wide v0

    .line 700
    :catchall_4c
    move-exception p0

    .line 701
    return-wide v0

    .line 704
    :cond_4e
    add-int/lit8 v4, v4, 0x1

    .line 705
    goto :goto_b

    .line 706
    :cond_51
    return-wide v0
.end method

.method private parseJobId(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 1102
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

    .line 1103
    const-string p1, ""

    const/4 v3, 0x0

    invoke-virtual {v2, v3, p1}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1104
    if-nez p1, :cond_2b

    return-object v1

    .line 1105
    :cond_2b
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1106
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

    .line 1107
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1
    :try_end_4c
    .catchall {:try_start_3 .. :try_end_4c} :catchall_4d

    .line 1109
    :cond_4c
    return-object p1

    .line 1110
    :catchall_4d
    move-exception p1

    .line 1111
    return-object v1
.end method

.method private postProgress(Ljava/lang/String;IZ)V
    .registers 6

    .line 870
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->handler:Landroid/os/Handler;

    new-instance v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$18;

    invoke-direct {v1, p0, p1, p2, p3}, Lde/telekom/epub/ui/manga/RakuDetailActivity$18;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;IZ)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 883
    return-void
.end method

.method private refreshLocalLibraryFlag()V
    .registers 2

    .line 244
    new-instance v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$11;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity$11;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->runIo(Ljava/lang/Runnable;)V

    .line 264
    return-void
.end method

.method private registerStatus()V
    .registers 4

    .line 342
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_5

    return-void

    .line 343
    :cond_5
    new-instance v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$13;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity$13;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 355
    :try_start_c
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 356
    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 357
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 358
    const-string v1, "android.net.wifi.RSSI_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 359
    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 360
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_2a
    .catchall {:try_start_c .. :try_end_2a} :catchall_2b

    .line 363
    goto :goto_44

    .line 361
    :catchall_2b
    move-exception v0

    .line 362
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "status receiver failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_RAKU"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 364
    :goto_44
    return-void
.end method

.method private renderChapters()V
    .registers 21

    .line 788
    move-object/from16 v0, p0

    iget-object v1, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->listView:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_1a4

    iget-object v1, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->pageLabel:Landroid/widget/TextView;

    if-nez v1, :cond_c

    goto/16 :goto_1a4

    .line 789
    :cond_c
    invoke-direct/range {p0 .. p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->pageCount()I

    move-result v1

    .line 790
    iget v2, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->page:I

    if-lt v2, v1, :cond_18

    add-int/lit8 v2, v1, -0x1

    iput v2, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->page:I

    .line 791
    :cond_18
    iget v2, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->page:I

    const/4 v3, 0x0

    if-gez v2, :cond_1f

    iput v3, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->page:I

    .line 792
    :cond_1f
    iget-object v2, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->pageLabel:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget v5, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->page:I

    const/4 v6, 0x1

    add-int/2addr v5, v6

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " of "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 793
    iget-object v2, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->prevButton:Landroid/view/View;

    iget v4, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->page:I

    if-lez v4, :cond_47

    const/4 v4, 0x1

    goto :goto_48

    :cond_47
    const/4 v4, 0x0

    :goto_48
    invoke-static {v2, v4}, Lde/telekom/epub/ui/manga/MangaUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 794
    iget-object v2, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->nextButton:Landroid/view/View;

    iget v4, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->page:I

    sub-int/2addr v1, v6

    if-ge v4, v1, :cond_54

    const/4 v1, 0x1

    goto :goto_55

    :cond_54
    const/4 v1, 0x0

    :goto_55
    invoke-static {v2, v1}, Lde/telekom/epub/ui/manga/MangaUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 795
    iget-object v1, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->rowViews:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 796
    iget-object v1, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->listView:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 797
    iget-object v1, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapters:Lorg/json/JSONArray;

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    .line 798
    if-nez v1, :cond_76

    .line 799
    invoke-direct/range {p0 .. p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->isDownloadStatus()Z

    move-result v1

    if-nez v1, :cond_75

    const-string v1, "No chapters found."

    invoke-direct {v0, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->setStatus(Ljava/lang/String;)V

    .line 800
    :cond_75
    return-void

    .line 802
    :cond_76
    const-string v2, "manga_volume_row"

    const-string v4, "layout"

    invoke-static {v0, v2, v4}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 803
    if-nez v2, :cond_81

    return-void

    .line 804
    :cond_81
    invoke-static/range {p0 .. p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    .line 805
    iget v5, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->page:I

    mul-int/lit8 v5, v5, 0x7

    .line 806
    add-int/lit8 v7, v5, 0x7

    invoke-static {v1, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 807
    nop

    :goto_90
    if-ge v5, v7, :cond_1a3

    .line 808
    iget-object v8, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapters:Lorg/json/JSONArray;

    invoke-virtual {v8, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 809
    if-nez v8, :cond_a3

    move/from16 v16, v1

    move/from16 v17, v2

    move-object/from16 v19, v4

    const/4 v1, 0x0

    goto/16 :goto_197

    .line 810
    :cond_a3
    iget-object v9, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->listView:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2, v9, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v9

    .line 811
    const-string v10, "manga_row_title"

    invoke-static {v0, v10}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/TextView;

    .line 812
    const-string v11, "manga_row_tag"

    invoke-static {v0, v11}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v9, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/TextView;

    .line 813
    const-string v12, "manga_row_progress"

    invoke-static {v0, v12}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v12

    invoke-virtual {v9, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/TextView;

    .line 814
    const-string v13, "manga_row_bar"

    invoke-static {v0, v13}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v13

    invoke-virtual {v9, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/ProgressBar;

    .line 815
    const-string v14, "id"

    const-string v15, ""

    invoke-static {v8, v14, v15}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 816
    invoke-static {v8, v5, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapterTitle(Lorg/json/JSONObject;II)Ljava/lang/String;

    move-result-object v6

    .line 817
    iget-object v3, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadDir:Ljava/lang/String;

    move/from16 v16, v1

    iget-object v1, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;

    move/from16 v17, v2

    iget-object v2, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaId:Ljava/lang/String;

    invoke-static {v3, v1, v2, v14}, Lde/telekom/epub/ui/manga/RakuClient;->chapterPath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 818
    invoke-direct/range {p0 .. p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaTitle()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v6}, Lde/telekom/epub/ui/manga/MangaStore;->findChapter(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 819
    if-nez v1, :cond_102

    if-eqz v2, :cond_100

    goto :goto_102

    :cond_100
    const/4 v1, 0x0

    goto :goto_103

    :cond_102
    :goto_102
    const/4 v1, 0x1

    .line 820
    :goto_103
    const-string v2, "read"

    const/4 v3, 0x0

    invoke-virtual {v8, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 821
    iget-object v3, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapterProgress:Ljava/util/HashMap;

    invoke-virtual {v3, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 822
    if-eqz v3, :cond_117

    const/16 v18, 0x1

    goto :goto_119

    :cond_117
    const/16 v18, 0x0

    .line 823
    :goto_119
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v19

    if-lez v19, :cond_127

    move-object/from16 v19, v4

    iget-object v4, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->rowViews:Ljava/util/HashMap;

    invoke-virtual {v4, v14, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_129

    :cond_127
    move-object/from16 v19, v4

    .line 824
    :goto_129
    if-eqz v10, :cond_12e

    invoke-virtual {v10, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 825
    :cond_12e
    if-eqz v11, :cond_146

    .line 826
    const/4 v4, 0x0

    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 827
    if-eqz v18, :cond_13c

    const-string v1, "DOWNLOADING"

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_146

    .line 828
    :cond_13c
    if-eqz v1, :cond_141

    const-string v1, "DOWNLOADED"

    goto :goto_143

    :cond_141
    const-string v1, "ONLINE"

    :goto_143
    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 830
    :cond_146
    :goto_146
    if-eqz v12, :cond_168

    .line 831
    if-eqz v18, :cond_161

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v12, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_168

    .line 832
    :cond_161
    if-eqz v2, :cond_165

    const-string v15, "READ"

    :cond_165
    invoke-virtual {v12, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 834
    :cond_168
    :goto_168
    if-eqz v13, :cond_189

    .line 835
    if-eqz v18, :cond_182

    .line 836
    const/4 v1, 0x0

    invoke-virtual {v13, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 837
    const/16 v2, 0x64

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {v13, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    goto :goto_18a

    .line 839
    :cond_182
    const/4 v1, 0x0

    const/16 v2, 0x8

    invoke-virtual {v13, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_18a

    .line 834
    :cond_189
    const/4 v1, 0x0

    .line 842
    :goto_18a
    new-instance v2, Lde/telekom/epub/ui/manga/RakuDetailActivity$17;

    invoke-direct {v2, v0, v8}, Lde/telekom/epub/ui/manga/RakuDetailActivity$17;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;Lorg/json/JSONObject;)V

    invoke-virtual {v9, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 848
    iget-object v2, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->listView:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 807
    :goto_197
    add-int/lit8 v5, v5, 0x1

    move/from16 v1, v16

    move/from16 v2, v17

    move-object/from16 v4, v19

    const/4 v3, 0x0

    const/4 v6, 0x1

    goto/16 :goto_90

    .line 850
    :cond_1a3
    return-void

    .line 788
    :cond_1a4
    :goto_1a4
    return-void
.end method

.method private runIo(Ljava/lang/Runnable;)V
    .registers 4

    .line 103
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->io:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    .line 106
    goto :goto_1f

    .line 104
    :catchall_6
    move-exception p1

    .line 105
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "async failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TOLINO_RAKU"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    :goto_1f
    return-void
.end method

.method private saveCoverForDownload(Ljava/lang/String;)V
    .registers 4

    .line 1130
    if-eqz p1, :cond_38

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_d

    goto :goto_38

    .line 1131
    :cond_d
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1132
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->coverUrl:Ljava/lang/String;

    if-eqz v0, :cond_26

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->coverUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_26

    .line 1133
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->coverUrl:Ljava/lang/String;

    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/MangaStore;->rememberCoverUrl(Ljava/lang/String;Ljava/lang/String;)V

    .line 1135
    :cond_26
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaStore;->seriesDirForTitle(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 1136
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_37

    .line 1137
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0, p1}, Lde/telekom/epub/ui/manga/AniListSync;->fetchMetadataIfMissingAsync(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V

    .line 1139
    :cond_37
    return-void

    .line 1130
    :cond_38
    :goto_38
    return-void
.end method

.method private saveLibraryAndCover(Ljava/lang/String;)V
    .registers 6

    .line 1201
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaId:Ljava/lang/String;

    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->coverUrl:Ljava/lang/String;

    invoke-static {v0, p1, v1, v2, v3}, Lde/telekom/epub/ui/manga/MangaStore;->saveLibraryEntry(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    .line 1202
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->saveCoverForDownload(Ljava/lang/String;)V

    .line 1203
    return-void
.end method

.method private setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V
    .registers 4

    .line 426
    const-string v0, "drawable"

    invoke-static {p0, p2, v0}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 427
    if-eqz p2, :cond_b

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 428
    :cond_b
    return-void
.end method

.method private setStatus(Ljava/lang/String;)V
    .registers 3

    .line 431
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->statusView:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 432
    :cond_5
    if-eqz p1, :cond_1a

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_e

    goto :goto_1a

    .line 435
    :cond_e
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->statusView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 436
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->statusView:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_21

    .line 433
    :cond_1a
    :goto_1a
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->statusView:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 438
    :goto_21
    return-void
.end method

.method private showNotice(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 1279
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1280
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1281
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1282
    const-string p2, "OK"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1283
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 1284
    new-instance p2, Lde/telekom/epub/ui/manga/RakuDetailActivity$26;

    invoke-direct {p2, p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity$26;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 1290
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    .line 1291
    return-void
.end method

.method private sortChapters()V
    .registers 5

    .line 629
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapters:Lorg/json/JSONArray;

    if-eqz v0, :cond_4a

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_c

    goto :goto_4a

    .line 630
    :cond_c
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 631
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_13
    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapters:Lorg/json/JSONArray;

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_29

    .line 632
    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapters:Lorg/json/JSONArray;

    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 633
    if-eqz v3, :cond_26

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 631
    :cond_26
    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    .line 635
    :cond_29
    new-instance v2, Lde/telekom/epub/ui/manga/RakuDetailActivity$15;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity$15;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    invoke-static {v0, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 663
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 664
    nop

    :goto_37
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_47

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v1, v1, 0x1

    goto :goto_37

    .line 665
    :cond_47
    iput-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapters:Lorg/json/JSONArray;

    .line 666
    return-void

    .line 629
    :cond_4a
    :goto_4a
    return-void
.end method

.method private syncDownloadedToManga()V
    .registers 11

    .line 735
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->destroyed:Z

    if-eqz v0, :cond_5

    return-void

    .line 736
    :cond_5
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->syncRunning:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_d

    .line 737
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->syncPending:Z

    .line 738
    return-void

    .line 740
    :cond_d
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->syncRunning:Z

    .line 741
    iget-object v6, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadDir:Ljava/lang/String;

    .line 742
    iget-object v7, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;

    .line 743
    iget-object v8, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaId:Ljava/lang/String;

    .line 744
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaTitle()Ljava/lang/String;

    move-result-object v9

    .line 745
    iget-object v5, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapters:Lorg/json/JSONArray;

    .line 746
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v4

    .line 747
    new-instance v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$16;

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v9}, Lde/telekom/epub/ui/manga/RakuDetailActivity$16;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;ILorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->runIo(Ljava/lang/Runnable;)V

    .line 785
    return-void
.end method

.method private toggleLibrary()V
    .registers 5

    .line 1218
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->actionBusy:Z

    if-eqz v0, :cond_5

    return-void

    .line 1219
    :cond_5
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaTitle()Ljava/lang/String;

    move-result-object v0

    .line 1220
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 1221
    iget-boolean v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->inLibrary:Z

    if-eqz v2, :cond_2d

    .line 1222
    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;

    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaId:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lde/telekom/epub/ui/manga/MangaStore;->findLibraryDir(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 1223
    if-nez v2, :cond_1f

    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaStore;->seriesDirForTitle(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 1224
    :cond_1f
    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaStore;->hasDownloadedChapters(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_2d

    .line 1225
    const-string v0, "Cannot remove from library"

    const-string v1, "This manga has downloaded chapters on this device.\n\nDelete all downloaded chapters first, then remove it from the library."

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->showNotice(Ljava/lang/String;Ljava/lang/String;)V

    .line 1228
    return-void

    .line 1231
    :cond_2d
    const/4 v2, 0x1

    iput-boolean v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->actionBusy:Z

    .line 1232
    iget-boolean v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->inLibrary:Z

    .line 1233
    xor-int/2addr v2, v3

    if-eqz v2, :cond_38

    const-string v3, "Adding to library..."

    goto :goto_3a

    :cond_38
    const-string v3, "Removing from library..."

    :goto_3a
    invoke-direct {p0, v3}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->setStatus(Ljava/lang/String;)V

    .line 1234
    new-instance v3, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;

    invoke-direct {v3, p0, v2, v1, v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;ZLandroid/content/Context;Ljava/lang/String;)V

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->runIo(Ljava/lang/Runnable;)V

    .line 1276
    return-void
.end method

.method private turn(I)V
    .registers 4

    .line 603
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->pageCount()I

    move-result v0

    .line 604
    iget v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->page:I

    add-int/2addr v1, p1

    .line 605
    if-ltz v1, :cond_25

    if-lt v1, v0, :cond_c

    goto :goto_25

    .line 606
    :cond_c
    iput v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->page:I

    .line 607
    iget p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->turns:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->turns:I

    .line 608
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->renderChapters()V

    .line 609
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->rootView:Landroid/view/View;

    iget v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->turns:I

    rem-int/lit8 v1, v1, 0x4

    if-nez v1, :cond_20

    goto :goto_21

    :cond_20
    const/4 v0, 0x0

    :goto_21
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 610
    return-void

    .line 605
    :cond_25
    :goto_25
    return-void
.end method

.method private updateBatteryIcon()V
    .registers 7

    .line 404
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->batteryIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 405
    :cond_5
    const-string v0, "head_battery_full"

    .line 407
    :try_start_7
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v1

    .line 408
    if-eqz v1, :cond_51

    .line 409
    const-string v2, "status"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 410
    const-string v4, "level"

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 411
    const-string v4, "scale"

    const/16 v5, 0x64

    invoke-virtual {v1, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 412
    if-gtz v1, :cond_2e

    const/16 v1, 0x64

    .line 413
    :cond_2e
    mul-int/lit8 v3, v3, 0x64

    div-int/2addr v3, v1

    .line 414
    const/4 v1, 0x2

    if-ne v2, v1, :cond_37

    const-string v0, "head_battery_charging"

    goto :goto_51

    .line 415
    :cond_37
    const/4 v1, 0x5

    if-gt v3, v1, :cond_3d

    const-string v0, "head_battery_empty"

    goto :goto_51

    .line 416
    :cond_3d
    const/16 v1, 0x14

    if-gt v3, v1, :cond_44

    const-string v0, "head_battery_low"

    goto :goto_51

    .line 417
    :cond_44
    const/16 v1, 0x32

    if-gt v3, v1, :cond_4b

    const-string v0, "head_battery_medium1"

    goto :goto_51

    .line 418
    :cond_4b
    const/16 v1, 0x5a

    if-gt v3, v1, :cond_51

    const-string v0, "head_battery_medium2"
    :try_end_51
    .catchall {:try_start_7 .. :try_end_51} :catchall_52

    .line 421
    :cond_51
    :goto_51
    goto :goto_53

    .line 420
    :catchall_52
    move-exception v1

    .line 422
    :goto_53
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->batteryIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 423
    return-void
.end method

.method private updateSortButton()V
    .registers 3

    .line 620
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->sortButton:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 621
    :cond_5
    nop

    .line 622
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->sortDescending:Z

    if-eqz v0, :cond_d

    const-string v0, "ic_manga_sort_desc"

    goto :goto_f

    :cond_d
    const-string v0, "ic_manga_sort_asc"

    .line 621
    :goto_f
    const-string v1, "drawable"

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 623
    if-eqz v0, :cond_1c

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->sortButton:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 624
    :cond_1c
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->sortButton:Landroid/widget/ImageView;

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->sortDescending:Z

    if-eqz v1, :cond_25

    .line 625
    const-string v1, "Sorted high to low"

    goto :goto_27

    :cond_25
    const-string v1, "Sorted low to high"

    .line 624
    :goto_27
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 626
    return-void
.end method

.method private updateStatusIcons()V
    .registers 1

    .line 367
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->updateWifiIcon()V

    .line 368
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->updateBatteryIcon()V

    .line 369
    return-void
.end method

.method private updateWifiIcon()V
    .registers 5

    .line 384
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->wifiIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 385
    :cond_5
    const-string v0, "head_wifi_disconnected"

    .line 387
    :try_start_7
    const-string v1, "wifi"

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    .line 388
    if-eqz v1, :cond_3f

    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v2

    if-eqz v2, :cond_3f

    .line 389
    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    .line 390
    if-eqz v1, :cond_3f

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_3f

    .line 391
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v1

    .line 392
    const/16 v2, -0x3c

    if-lt v1, v2, :cond_2f

    const-string v0, "head_wifi_full"

    goto :goto_3f

    .line 393
    :cond_2f
    const/16 v2, -0x46

    if-lt v1, v2, :cond_36

    const-string v0, "head_wifi_high"

    goto :goto_3f

    .line 394
    :cond_36
    const/16 v2, -0x50

    if-lt v1, v2, :cond_3d

    const-string v0, "head_wifi_low"

    goto :goto_3f

    .line 395
    :cond_3d
    const-string v0, "head_wifi_zero"
    :try_end_3f
    .catchall {:try_start_7 .. :try_end_3f} :catchall_40

    .line 399
    :cond_3f
    :goto_3f
    goto :goto_41

    .line 398
    :catchall_40
    move-exception v1

    .line 400
    :goto_41
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->wifiIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 401
    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 3

    .line 304
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->swipe:Lde/telekom/epub/ui/manga/MangaSwipe;

    if-eqz v0, :cond_c

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/manga/MangaSwipe;->handle(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 p1, 0x1

    return p1

    .line 305
    :cond_c
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 5

    .line 111
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 112
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/ui/manga/AniListStore;->init(Landroid/content/Context;)V

    .line 113
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaOnline;->isNetworkConnected(Landroid/content/Context;)Z

    move-result p1

    const-string v0, "TOLINO_RAKU"

    if-nez p1, :cond_1b

    .line 114
    const-string p1, "Discover detail not opened: Internet is unavailable"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->finish()V

    .line 116
    return-void

    .line 118
    :cond_1b
    const-string p1, "activity_manga_online_detail"

    const-string v1, "layout"

    invoke-static {p0, p1, v1}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 119
    if-nez p1, :cond_2e

    .line 120
    const-string p1, "activity_manga_online_detail layout missing"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->finish()V

    .line 122
    return-void

    .line 124
    :cond_2e
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->setContentView(I)V

    .line 125
    new-instance p1, Lde/telekom/epub/ui/manga/MangaSwipe;

    new-instance v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity$2;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    invoke-direct {p1, p0, v0}, Lde/telekom/epub/ui/manga/MangaSwipe;-><init>(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaSwipe$Listener;)V

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->swipe:Lde/telekom/epub/ui/manga/MangaSwipe;

    .line 132
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 133
    const/4 v0, 0x0

    if-nez p1, :cond_46

    move-object v1, v0

    goto :goto_4c

    :cond_46
    const-string v1, "source_id"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_4c
    iput-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;

    .line 134
    if-nez p1, :cond_52

    move-object v1, v0

    goto :goto_58

    :cond_52
    const-string v1, "manga_id"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_58
    iput-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaId:Ljava/lang/String;

    .line 135
    const-string v1, ""

    if-nez p1, :cond_60

    move-object v2, v1

    goto :goto_66

    :cond_60
    const-string v2, "title"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_66
    iput-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->titleExtra:Ljava/lang/String;

    .line 136
    if-nez p1, :cond_6b

    goto :goto_71

    :cond_6b
    const-string v0, "cover"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 137
    :goto_71
    if-nez v0, :cond_74

    goto :goto_75

    :cond_74
    move-object v1, v0

    :goto_75
    iput-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->coverUrl:Ljava/lang/String;

    .line 138
    const/4 v0, 0x0

    if-eqz p1, :cond_83

    const-string v1, "in_library"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_83

    const/4 v0, 0x1

    :cond_83
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->inLibrary:Z

    .line 139
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->sourceId:Ljava/lang/String;

    if-eqz p1, :cond_200

    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->mangaId:Ljava/lang/String;

    if-nez p1, :cond_8f

    goto/16 :goto_200

    .line 144
    :cond_8f
    const-string p1, "raku_detail_root"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->rootView:Landroid/view/View;

    .line 145
    const-string p1, "raku_detail_name"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->nameView:Landroid/widget/TextView;

    .line 146
    const-string p1, "raku_detail_meta"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->metaView:Landroid/widget/TextView;

    .line 147
    const-string p1, "raku_detail_desc"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->descView:Landroid/widget/TextView;

    .line 148
    const-string p1, "raku_detail_library"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->libraryButton:Landroid/widget/TextView;

    .line 149
    const-string p1, "raku_detail_download_all"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllButton:Landroid/widget/TextView;

    .line 150
    const-string p1, "raku_detail_status"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->statusView:Landroid/widget/TextView;

    .line 151
    const-string p1, "raku_detail_list"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->listView:Landroid/widget/LinearLayout;

    .line 152
    const-string p1, "raku_detail_prev"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->prevButton:Landroid/view/View;

    .line 153
    const-string p1, "raku_detail_next"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->nextButton:Landroid/view/View;

    .line 154
    const-string p1, "raku_detail_page"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->pageLabel:Landroid/widget/TextView;

    .line 155
    const-string p1, "raku_detail_wifi"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->wifiIcon:Landroid/widget/ImageView;

    .line 156
    const-string p1, "raku_detail_battery"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->batteryIcon:Landroid/widget/ImageView;

    .line 157
    const-string p1, "raku_detail_cover"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->detailCover:Landroid/widget/ImageView;

    .line 158
    nop

    .line 159
    const-string p1, "raku_detail_cover_placeholder"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    .line 158
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->detailCoverPlaceholder:Landroid/widget/TextView;

    .line 161
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->nameView:Landroid/widget/TextView;

    if-eqz p1, :cond_167

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->titleExtra:Ljava/lang/String;

    if-eqz v0, :cond_167

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 162
    :cond_167
    const-string p1, "raku_detail_back"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 163
    if-eqz p1, :cond_17b

    .line 164
    new-instance v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity$3;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 171
    :cond_17b
    const-string p1, "raku_detail_discover"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->discoverButton:Landroid/view/View;

    .line 172
    if-eqz p1, :cond_191

    .line 173
    new-instance v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$4;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity$4;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 180
    :cond_191
    const-string p1, "raku_detail_settings"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 181
    if-eqz p1, :cond_1a5

    .line 182
    new-instance v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$5;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity$5;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 189
    :cond_1a5
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->libraryButton:Landroid/widget/TextView;

    if-eqz p1, :cond_1b1

    .line 190
    new-instance v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$6;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity$6;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 197
    :cond_1b1
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllButton:Landroid/widget/TextView;

    if-eqz p1, :cond_1bd

    .line 198
    new-instance v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$7;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity$7;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 205
    :cond_1bd
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->prevButton:Landroid/view/View;

    if-eqz p1, :cond_1c9

    .line 206
    new-instance v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$8;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity$8;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 213
    :cond_1c9
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->nextButton:Landroid/view/View;

    if-eqz p1, :cond_1d5

    .line 214
    new-instance v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$9;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity$9;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 221
    :cond_1d5
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaSettings;->defaultSortDescending(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->sortDescending:Z

    .line 222
    const-string p1, "raku_detail_sort"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->sortButton:Landroid/widget/ImageView;

    .line 223
    if-eqz p1, :cond_1f3

    .line 224
    new-instance v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$10;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity$10;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 237
    :cond_1f3
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->updateSortButton()V

    .line 238
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->bindInfo()V

    .line 239
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->ensureAniListMeta()V

    .line 240
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->refreshLocalLibraryFlag()V

    .line 241
    return-void

    .line 140
    :cond_200
    :goto_200
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->finish()V

    .line 141
    return-void
.end method

.method protected onDestroy()V
    .registers 3

    .line 310
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->destroyed:Z

    .line 311
    iget v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->loadGen:I

    add-int/2addr v1, v0

    iput v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->loadGen:I

    .line 312
    const/4 v1, 0x0

    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllBusy:Z

    .line 313
    iget v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllGen:I

    add-int/2addr v1, v0

    iput v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllGen:I

    .line 314
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->io:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 315
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 316
    return-void
.end method

.method protected onPause()V
    .registers 3

    .line 288
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 289
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->onlineListener:Lde/telekom/epub/ui/manga/MangaOnline$Listener;

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    .line 290
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaOnline;->unregister(Lde/telekom/epub/ui/manga/MangaOnline$Listener;)V

    .line 291
    iput-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->onlineListener:Lde/telekom/epub/ui/manga/MangaOnline$Listener;

    .line 293
    :cond_d
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_18

    .line 295
    :try_start_11
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_14
    .catchall {:try_start_11 .. :try_end_14} :catchall_15

    .line 297
    goto :goto_16

    .line 296
    :catchall_15
    move-exception v0

    .line 298
    :goto_16
    iput-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 300
    :cond_18
    return-void
.end method

.method protected onResume()V
    .registers 3

    .line 268
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 269
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->onlineListener:Lde/telekom/epub/ui/manga/MangaOnline$Listener;

    if-nez v0, :cond_17

    .line 270
    new-instance v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$12;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity$12;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->onlineListener:Lde/telekom/epub/ui/manga/MangaOnline$Listener;

    .line 276
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->onlineListener:Lde/telekom/epub/ui/manga/MangaOnline$Listener;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaOnline;->register(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaOnline$Listener;)V

    .line 278
    :cond_17
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity;->destroyed:Z

    if-nez v0, :cond_37

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_22

    goto :goto_37

    .line 279
    :cond_22
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->applyLightButton()V

    .line 280
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->registerStatus()V

    .line 281
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->updateStatusIcons()V

    .line 282
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListSync;->flushQueueAsync(Landroid/content/Context;)V

    .line 283
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->loadAll(Z)V

    .line 284
    return-void

    .line 278
    :cond_37
    :goto_37
    return-void
.end method
