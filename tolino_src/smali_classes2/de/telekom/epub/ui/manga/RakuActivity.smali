.class public final Lde/telekom/epub/ui/manga/RakuActivity;
.super Landroid/app/Activity;
.source "RakuActivity.java"


# static fields
.field private static final PAGE_SIZE:I = 0x5

.field private static final REFRESH_EVERY_TURNS:I = 0x4

.field private static final SETUP_TEXT:Ljava/lang/String; = "Discover and online manga use the RakuYomi helper app. It runs the manga engine on this device.\n\nThe helper is not installed yet.\n\n- About 40 MB download, or use the copy in Download\n- Wi-Fi is needed to install and to load manga\n- Uses about 30 MB RAM while Discover is open"

.field private static final TAG:Ljava/lang/String; = "TOLINO_RAKU"


# instance fields
.field private batteryIcon:Landroid/widget/ImageView;

.field private bottomBar:Landroid/view/View;

.field private bridgeConnecting:Z

.field private bridgeReady:Z

.field private final coverRefresh:Ljava/lang/Runnable;

.field private destroyed:Z

.field private discoverButton:Landroid/view/View;

.field private final discoverRows:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final handler:Landroid/os/Handler;

.field private headingView:Landroid/widget/TextView;

.field private installing:Z

.field private final io:Ljava/util/concurrent/ExecutorService;

.field private final items:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private lastQuery:Ljava/lang/String;

.field private listView:Landroid/widget/LinearLayout;

.field private loadGen:I

.field private nextButton:Landroid/view/View;

.field private onlineListener:Lde/telekom/epub/ui/manga/MangaOnline$Listener;

.field private page:I

.field private pageLabel:Landroid/widget/TextView;

.field private pendingSuggest:Ljava/lang/Runnable;

.field private prevButton:Landroid/view/View;

.field private rootView:Landroid/view/View;

.field private savedBottomVis:I

.field private savedHeadingVis:I

.field private savedListVis:I

.field private savedStatusVis:I

.field private searchBar:Landroid/view/View;

.field private searchButton:Landroid/widget/TextView;

.field private searchInput:Landroid/widget/EditText;

.field private searchMode:Z

.field private setupBody:Landroid/widget/TextView;

.field private setupButton:Landroid/widget/TextView;

.field private setupPanel:Landroid/widget/LinearLayout;

.field private statusReceiver:Landroid/content/BroadcastReceiver;

.field private statusView:Landroid/widget/TextView;

.field private suggestionsGen:I

.field private suggestionsPanel:Landroid/widget/LinearLayout;

.field private suggestionsVisible:Z

.field private suppressWatcher:Z

.field private swipe:Lde/telekom/epub/ui/manga/MangaSwipe;

.field private turns:I

.field private wifiIcon:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 45
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 56
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->handler:Landroid/os/Handler;

    .line 57
    new-instance v0, Lde/telekom/epub/ui/manga/RakuActivity$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/RakuActivity$1;-><init>(Lde/telekom/epub/ui/manga/RakuActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->coverRefresh:Ljava/lang/Runnable;

    .line 76
    const/4 v0, 0x0

    iput v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsGen:I

    .line 77
    const/4 v1, 0x0

    iput-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->pendingSuggest:Ljava/lang/Runnable;

    .line 78
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsVisible:Z

    .line 79
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->suppressWatcher:Z

    .line 80
    const/16 v1, 0x8

    iput v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->savedListVis:I

    .line 81
    iput v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->savedHeadingVis:I

    .line 82
    iput v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->savedStatusVis:I

    .line 83
    iput v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->savedBottomVis:I

    .line 84
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->discoverRows:Ljava/util/HashMap;

    .line 94
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->items:Ljava/util/ArrayList;

    .line 95
    const-string v1, ""

    iput-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->lastQuery:Ljava/lang/String;

    .line 96
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->searchMode:Z

    .line 97
    iput v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->page:I

    .line 99
    iput v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->turns:I

    .line 100
    iput v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->loadGen:I

    .line 101
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->destroyed:Z

    .line 102
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->bridgeReady:Z

    .line 103
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->bridgeConnecting:Z

    .line 104
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->installing:Z

    .line 105
    new-instance v0, Lde/telekom/epub/ui/manga/RakuActivity$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/RakuActivity$2;-><init>(Lde/telekom/epub/ui/manga/RakuActivity;)V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newCachedThreadPool(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->io:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/manga/RakuActivity;)Z
    .registers 1

    .line 45
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->destroyed:Z

    return p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/view/View;
    .registers 1

    .line 45
    iget-object p0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->rootView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/manga/RakuActivity;)I
    .registers 1

    .line 45
    iget p0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->loadGen:I

    return p0
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/manga/RakuActivity;)V
    .registers 1

    .line 45
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->hideSetup()V

    return-void
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/manga/RakuActivity;Ljava/lang/String;)V
    .registers 2

    .line 45
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->showStatus(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1302(Lde/telekom/epub/ui/manga/RakuActivity;Z)Z
    .registers 2

    .line 45
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->bridgeConnecting:Z

    return p1
.end method

.method static synthetic access$1402(Lde/telekom/epub/ui/manga/RakuActivity;Z)Z
    .registers 2

    .line 45
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->bridgeReady:Z

    return p1
.end method

.method static synthetic access$1500(Lde/telekom/epub/ui/manga/RakuActivity;)V
    .registers 1

    .line 45
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->loadCurrent()V

    return-void
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/widget/TextView;
    .registers 1

    .line 45
    iget-object p0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->setupBody:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1702(Lde/telekom/epub/ui/manga/RakuActivity;Z)Z
    .registers 2

    .line 45
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->installing:Z

    return p1
.end method

.method static synthetic access$1800(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/widget/TextView;
    .registers 1

    .line 45
    iget-object p0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->setupButton:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1900(Lde/telekom/epub/ui/manga/RakuActivity;)Ljava/lang/String;
    .registers 1

    .line 45
    iget-object p0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->lastQuery:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/manga/RakuActivity;I)V
    .registers 2

    .line 45
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->turn(I)V

    return-void
.end method

.method static synthetic access$2000(Lde/telekom/epub/ui/manga/RakuActivity;)Ljava/util/ArrayList;
    .registers 1

    .line 45
    iget-object p0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->items:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$2100(Lde/telekom/epub/ui/manga/RakuActivity;)V
    .registers 1

    .line 45
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->renderList()V

    return-void
.end method

.method static synthetic access$2200(Lde/telekom/epub/ui/manga/RakuActivity;Lorg/json/JSONObject;)V
    .registers 2

    .line 45
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->openDetail(Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$2300(Lde/telekom/epub/ui/manga/RakuActivity;)Ljava/util/HashMap;
    .registers 1

    .line 45
    iget-object p0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->discoverRows:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$2400(Lde/telekom/epub/ui/manga/RakuActivity;Landroid/view/View;Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 4

    .line 45
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/manga/RakuActivity;->bindDiscoverRow(Landroid/view/View;Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2500(Lde/telekom/epub/ui/manga/RakuActivity;)Ljava/lang/Runnable;
    .registers 1

    .line 45
    iget-object p0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->coverRefresh:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$2602(Lde/telekom/epub/ui/manga/RakuActivity;Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .registers 2

    .line 45
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->pendingSuggest:Ljava/lang/Runnable;

    return-object p1
.end method

.method static synthetic access$2700(Lde/telekom/epub/ui/manga/RakuActivity;)I
    .registers 1

    .line 45
    iget p0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsGen:I

    return p0
.end method

.method static synthetic access$2800(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/widget/EditText;
    .registers 1

    .line 45
    iget-object p0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->searchInput:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$2900(Lde/telekom/epub/ui/manga/RakuActivity;Ljava/util/ArrayList;)V
    .registers 2

    .line 45
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->showSuggestions(Ljava/util/ArrayList;)V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/manga/RakuActivity;)V
    .registers 1

    .line 45
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->doSearch()V

    return-void
.end method

.method static synthetic access$3000(Lde/telekom/epub/ui/manga/RakuActivity;Ljava/lang/String;)V
    .registers 2

    .line 45
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->pickSuggestion(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/manga/RakuActivity;)Z
    .registers 1

    .line 45
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->suppressWatcher:Z

    return p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/manga/RakuActivity;Ljava/lang/String;)V
    .registers 2

    .line 45
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->onSearchTextChanged(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/manga/RakuActivity;)V
    .registers 1

    .line 45
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->startInstallFlow()V

    return-void
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/manga/RakuActivity;Z)V
    .registers 2

    .line 45
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->applyOnlineState(Z)V

    return-void
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/manga/RakuActivity;)V
    .registers 1

    .line 45
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->updateStatusIcons()V

    return-void
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/os/Handler;
    .registers 1

    .line 45
    iget-object p0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method private applyLightButton()V
    .registers 7

    .line 335
    :try_start_0
    const-string v0, "de.telekom.epub.ui.activities.LightButton"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 336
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

    .line 339
    goto :goto_36

    .line 337
    :catchall_1d
    move-exception v0

    .line 338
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

    .line 340
    :goto_36
    return-void
.end method

.method private applyOnlineState(Z)V
    .registers 4

    .line 373
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->discoverButton:Landroid/view/View;

    if-eqz v0, :cond_17

    .line 374
    if-eqz p1, :cond_8

    const/4 v1, 0x0

    goto :goto_a

    :cond_8
    const/16 v1, 0x8

    :goto_a
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 375
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->discoverButton:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setClickable(Z)V

    .line 376
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->discoverButton:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    .line 378
    :cond_17
    if-nez p1, :cond_2d

    iget-boolean p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->destroyed:Z

    if-nez p1, :cond_2d

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_2d

    .line 379
    const-string p1, "TOLINO_RAKU"

    const-string v0, "Discover closed: Internet is unavailable"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->finish()V

    .line 382
    :cond_2d
    return-void
.end method

.method private bindDiscoverRow(Landroid/view/View;Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 14

    .line 766
    if-eqz p1, :cond_102

    if-nez p2, :cond_6

    goto/16 :goto_102

    .line 767
    :cond_6
    nop

    .line 768
    const-string v0, "manga_discover_row_title"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 767
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 769
    nop

    .line 770
    const-string v1, "manga_discover_row_meta"

    invoke-static {p0, v1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    .line 769
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 771
    nop

    .line 772
    const-string v2, "manga_discover_row_badge"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    .line 771
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 773
    nop

    .line 774
    const-string v3, "manga_discover_row_cover"

    invoke-static {p0, v3}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    .line 773
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    .line 775
    nop

    .line 776
    const-string v4, "manga_discover_row_placeholder"

    invoke-static {p0, v4}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    .line 775
    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 777
    const-string v4, "source"

    invoke-virtual {p2, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 778
    const-string v5, ""

    if-eqz v4, :cond_5e

    .line 779
    const-string v6, "id"

    invoke-static {v4, v6, v5}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "name"

    invoke-static {v4, v7, v6}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_5f

    :cond_5e
    move-object v4, v5

    .line 780
    :goto_5f
    invoke-static {p3}, Lde/telekom/epub/ui/manga/AniListDiscover;->getCached(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    .line 781
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 782
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_71

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 783
    :cond_71
    if-eqz v6, :cond_a4

    .line 784
    const-string v4, "averageScore"

    const/4 v8, -0x1

    invoke-virtual {v6, v4, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    .line 785
    const-string v9, "year"

    invoke-virtual {v6, v9, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    .line 786
    const-string v8, " \u00b7 "

    if-ltz v4, :cond_96

    .line 787
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    if-lez v9, :cond_8d

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 788
    :cond_8d
    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v9, "%"

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 790
    :cond_96
    if-lez v6, :cond_a4

    .line 791
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_a1

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 792
    :cond_a1
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 795
    :cond_a4
    if-eqz v0, :cond_a9

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 796
    :cond_a9
    if-eqz v1, :cond_b2

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 797
    :cond_b2
    const/4 v0, 0x0

    if-eqz v2, :cond_c4

    .line 798
    const-string v1, "in_library"

    invoke-virtual {p2, v1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_bf

    .line 799
    const/4 v1, 0x0

    goto :goto_c1

    :cond_bf
    const/16 v1, 0x8

    .line 798
    :goto_c1
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 801
    :cond_c4
    if-eqz v3, :cond_101

    .line 802
    invoke-static {p3}, Lde/telekom/epub/ui/manga/AniListStore;->normTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 803
    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 804
    const/4 v2, 0x0

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 805
    if-eqz p1, :cond_ef

    .line 806
    if-eqz p3, :cond_e7

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_e7

    .line 807
    const/4 v2, 0x1

    invoke-virtual {p3, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    goto :goto_e9

    :cond_e7
    const-string v2, "M"

    .line 808
    :goto_e9
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 809
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 811
    :cond_ef
    const-string v0, "manga_cover"

    invoke-static {p2, v0, v5}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 812
    nop

    .line 813
    nop

    .line 814
    new-instance v0, Lde/telekom/epub/ui/manga/RakuActivity$20;

    invoke-direct {v0, p0, v1, v3, p1}, Lde/telekom/epub/ui/manga/RakuActivity$20;-><init>(Lde/telekom/epub/ui/manga/RakuActivity;Ljava/lang/String;Landroid/widget/ImageView;Landroid/widget/TextView;)V

    const/16 p1, 0xf0

    invoke-static {p3, p2, p1, v0}, Lde/telekom/epub/ui/manga/AniListDiscover;->loadCoverAsync(Ljava/lang/String;Ljava/lang/String;ILde/telekom/epub/ui/manga/AniListDiscover$CoverCallback;)V

    .line 833
    :cond_101
    return-void

    .line 766
    :cond_102
    :goto_102
    return-void
.end method

.method private doSearch()V
    .registers 6

    .line 588
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->searchInput:Landroid/widget/EditText;

    if-nez v0, :cond_5

    return-void

    .line 589
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->pendingSuggest:Ljava/lang/Runnable;

    if-eqz v0, :cond_11

    .line 590
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->handler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 591
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->pendingSuggest:Ljava/lang/Runnable;

    .line 593
    :cond_11
    iget v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsGen:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsGen:I

    .line 594
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/manga/RakuActivity;->hideSuggestions(Z)V

    .line 595
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->searchInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 597
    const/4 v2, 0x0

    :try_start_29
    const-string v3, "input_method"

    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/manga/RakuActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/inputmethod/InputMethodManager;

    .line 598
    if-eqz v3, :cond_3c

    iget-object v4, p0, Lde/telekom/epub/ui/manga/RakuActivity;->searchInput:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_3c
    .catchall {:try_start_29 .. :try_end_3c} :catchall_3d

    .line 600
    :cond_3c
    goto :goto_3e

    .line 599
    :catchall_3d
    move-exception v3

    .line 601
    :goto_3e
    iput-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->lastQuery:Ljava/lang/String;

    .line 602
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_47

    goto :goto_48

    :cond_47
    const/4 v1, 0x0

    :goto_48
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->searchMode:Z

    .line 603
    iput v2, p0, Lde/telekom/epub/ui/manga/RakuActivity;->page:I

    .line 604
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 605
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->listView:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_58

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 606
    :cond_58
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->searchMode:Z

    if-eqz v0, :cond_62

    .line 607
    const-string v0, "Searching..."

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/RakuActivity;->showStatus(Ljava/lang/String;)V

    goto :goto_67

    .line 609
    :cond_62
    const-string v0, "Loading recommendations..."

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/RakuActivity;->showStatus(Ljava/lang/String;)V

    .line 611
    :goto_67
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->bridgeReady:Z

    if-eqz v0, :cond_6f

    .line 612
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->loadCurrent()V

    goto :goto_7c

    .line 613
    :cond_6f
    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuBridge;->isInstalled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_79

    .line 614
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->showSetup()V

    goto :goto_7c

    .line 616
    :cond_79
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->ensureBridge()V

    .line 618
    :goto_7c
    return-void
.end method

.method private ensureBridge()V
    .registers 4

    .line 434
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->destroyed:Z

    if-nez v0, :cond_3b

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_3b

    .line 435
    :cond_b
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaOnline;->isOnline(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_12

    return-void

    .line 436
    :cond_12
    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuBridge;->isInstalled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_21

    .line 437
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->bridgeReady:Z

    .line 438
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->bridgeConnecting:Z

    .line 439
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->showSetup()V

    .line 440
    return-void

    .line 442
    :cond_21
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->bridgeConnecting:Z

    if-eqz v0, :cond_26

    return-void

    .line 443
    :cond_26
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->bridgeConnecting:Z

    .line 444
    iget v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->loadGen:I

    add-int/2addr v1, v0

    iput v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->loadGen:I

    .line 445
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 446
    new-instance v2, Lde/telekom/epub/ui/manga/RakuActivity$15;

    invoke-direct {v2, p0, v0, v1}, Lde/telekom/epub/ui/manga/RakuActivity$15;-><init>(Lde/telekom/epub/ui/manga/RakuActivity;Landroid/content/Context;I)V

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/manga/RakuActivity;->runIo(Ljava/lang/Runnable;)V

    .line 505
    return-void

    .line 434
    :cond_3b
    :goto_3b
    return-void
.end method

.method private hideSetup()V
    .registers 3

    .line 524
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->setupPanel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_9

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 525
    :cond_9
    return-void
.end method

.method private hideSuggestions(Z)V
    .registers 5

    .line 945
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsPanel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_e

    .line 946
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 947
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 949
    :cond_e
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsVisible:Z

    if-nez v0, :cond_13

    return-void

    .line 950
    :cond_13
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsVisible:Z

    .line 951
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->listView:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_1f

    iget v2, p0, Lde/telekom/epub/ui/manga/RakuActivity;->savedListVis:I

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 952
    :cond_1f
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->headingView:Landroid/widget/TextView;

    if-eqz v1, :cond_28

    iget v2, p0, Lde/telekom/epub/ui/manga/RakuActivity;->savedHeadingVis:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 953
    :cond_28
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->statusView:Landroid/widget/TextView;

    if-eqz v1, :cond_31

    iget v2, p0, Lde/telekom/epub/ui/manga/RakuActivity;->savedStatusVis:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 954
    :cond_31
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->bottomBar:Landroid/view/View;

    if-eqz v1, :cond_3a

    iget v2, p0, Lde/telekom/epub/ui/manga/RakuActivity;->savedBottomVis:I

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 955
    :cond_3a
    if-eqz p1, :cond_43

    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->rootView:Landroid/view/View;

    if-eqz p1, :cond_43

    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 956
    :cond_43
    return-void
.end method

.method private loadCurrent()V
    .registers 5

    .line 621
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->bridgeReady:Z

    if-eqz v0, :cond_34

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->destroyed:Z

    if-eqz v0, :cond_9

    goto :goto_34

    .line 622
    :cond_9
    iget v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->loadGen:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->loadGen:I

    .line 623
    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuActivity;->lastQuery:Ljava/lang/String;

    .line 624
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_18

    goto :goto_19

    :cond_18
    const/4 v1, 0x0

    .line 625
    :goto_19
    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuActivity;->items:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2b

    .line 626
    if-eqz v1, :cond_26

    const-string v3, "Searching..."

    goto :goto_28

    :cond_26
    const-string v3, "Loading recommendations..."

    :goto_28
    invoke-direct {p0, v3}, Lde/telekom/epub/ui/manga/RakuActivity;->showStatus(Ljava/lang/String;)V

    .line 628
    :cond_2b
    new-instance v3, Lde/telekom/epub/ui/manga/RakuActivity$17;

    invoke-direct {v3, p0, v2, v0, v1}, Lde/telekom/epub/ui/manga/RakuActivity$17;-><init>(Lde/telekom/epub/ui/manga/RakuActivity;Ljava/lang/String;IZ)V

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/manga/RakuActivity;->runIo(Ljava/lang/Runnable;)V

    .line 674
    return-void

    .line 621
    :cond_34
    :goto_34
    return-void
.end method

.method private onSearchTextChanged(Ljava/lang/String;)V
    .registers 6

    .line 838
    if-nez p1, :cond_5

    const-string p1, ""

    goto :goto_9

    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 839
    :goto_9
    iget v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsGen:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsGen:I

    .line 840
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->pendingSuggest:Ljava/lang/Runnable;

    if-eqz v0, :cond_1b

    .line 841
    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuActivity;->handler:Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 842
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->pendingSuggest:Ljava/lang/Runnable;

    .line 844
    :cond_1b
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/manga/RakuActivity;->hideSuggestions(Z)V

    .line 845
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_26

    return-void

    .line 846
    :cond_26
    iget v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsGen:I

    .line 847
    new-instance v1, Lde/telekom/epub/ui/manga/RakuActivity$21;

    invoke-direct {v1, p0, v0, p1}, Lde/telekom/epub/ui/manga/RakuActivity$21;-><init>(Lde/telekom/epub/ui/manga/RakuActivity;ILjava/lang/String;)V

    iput-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->pendingSuggest:Ljava/lang/Runnable;

    .line 870
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->handler:Landroid/os/Handler;

    const-wide/16 v2, 0x258

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 871
    return-void
.end method

.method private openDetail(Lorg/json/JSONObject;)V
    .registers 11

    .line 974
    const-string v0, "in_library"

    const-string v1, "title"

    if-nez p1, :cond_7

    return-void

    .line 975
    :cond_7
    const-string v2, "source"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 976
    const-string v3, "id"

    const-string v4, "source_id"

    const-string v5, ""

    if-eqz v2, :cond_1a

    invoke-static {v2, v3, v5}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1e

    .line 977
    :cond_1a
    invoke-static {p1, v4, v5}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 978
    :goto_1e
    invoke-static {p1, v3, v5}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 979
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    const-string v7, "TOLINO_RAKU"

    if-eqz v6, :cond_7b

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_31

    goto :goto_7b

    .line 984
    :cond_31
    :try_start_31
    new-instance v6, Landroid/content/Intent;

    invoke-direct {v6}, Landroid/content/Intent;-><init>()V

    .line 985
    const-string v8, "de.telekom.epub.ui.manga.RakuDetailActivity"

    invoke-virtual {v6, p0, v8}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    .line 986
    invoke-virtual {v6, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 987
    const-string v2, "manga_id"

    invoke-virtual {v6, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 988
    const-string v2, "Manga"

    invoke-static {p1, v1, v2}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 989
    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v6, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 990
    const-string v0, "cover"

    const-string v1, "manga_cover"

    invoke-static {p1, v1, v5}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 991
    invoke-virtual {p0, v6}, Lde/telekom/epub/ui/manga/RakuActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_62
    .catchall {:try_start_31 .. :try_end_62} :catchall_63

    .line 994
    goto :goto_7a

    .line 992
    :catchall_63
    move-exception p1

    .line 993
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "detail launch failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v7, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 995
    :goto_7a
    return-void

    .line 980
    :cond_7b
    :goto_7b
    const-string p1, "manga without ids"

    invoke-static {v7, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 981
    return-void
.end method

.method private pageCount(I)I
    .registers 3

    .line 677
    add-int/lit8 p1, p1, 0x5

    const/4 v0, 0x1

    sub-int/2addr p1, v0

    div-int/lit8 p1, p1, 0x5

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method private pickSuggestion(Ljava/lang/String;)V
    .registers 5

    .line 959
    if-eqz p1, :cond_33

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->searchInput:Landroid/widget/EditText;

    if-nez v0, :cond_7

    goto :goto_33

    .line 960
    :cond_7
    iget v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsGen:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsGen:I

    .line 961
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->pendingSuggest:Ljava/lang/Runnable;

    if-eqz v0, :cond_19

    .line 962
    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuActivity;->handler:Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 963
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->pendingSuggest:Ljava/lang/Runnable;

    .line 965
    :cond_19
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->suppressWatcher:Z

    .line 966
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->searchInput:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 967
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->searchInput:Landroid/widget/EditText;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSelection(I)V

    .line 968
    const/4 p1, 0x0

    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->suppressWatcher:Z

    .line 969
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->hideSuggestions(Z)V

    .line 970
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->doSearch()V

    .line 971
    return-void

    .line 959
    :cond_33
    :goto_33
    return-void
.end method

.method private registerStatus()V
    .registers 4

    .line 343
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_5

    return-void

    .line 344
    :cond_5
    new-instance v0, Lde/telekom/epub/ui/manga/RakuActivity$14;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/RakuActivity$14;-><init>(Lde/telekom/epub/ui/manga/RakuActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 356
    :try_start_c
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 357
    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 358
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 359
    const-string v1, "android.net.wifi.RSSI_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 360
    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 361
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/manga/RakuActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_2a
    .catchall {:try_start_c .. :try_end_2a} :catchall_2b

    .line 364
    goto :goto_44

    .line 362
    :catchall_2b
    move-exception v0

    .line 363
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

    .line 365
    :goto_44
    return-void
.end method

.method private renderList()V
    .registers 12

    .line 692
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 693
    if-nez v0, :cond_15

    .line 694
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->searchMode:Z

    if-eqz v0, :cond_f

    const-string v0, "No results."

    goto :goto_11

    :cond_f
    const-string v0, "No recommendations found."

    :goto_11
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/RakuActivity;->showStatus(Ljava/lang/String;)V

    .line 695
    return-void

    .line 697
    :cond_15
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/RakuActivity;->pageCount(I)I

    move-result v1

    .line 698
    iget v2, p0, Lde/telekom/epub/ui/manga/RakuActivity;->page:I

    if-lt v2, v1, :cond_21

    add-int/lit8 v2, v1, -0x1

    iput v2, p0, Lde/telekom/epub/ui/manga/RakuActivity;->page:I

    .line 699
    :cond_21
    iget v2, p0, Lde/telekom/epub/ui/manga/RakuActivity;->page:I

    const/4 v3, 0x0

    if-gez v2, :cond_28

    iput v3, p0, Lde/telekom/epub/ui/manga/RakuActivity;->page:I

    .line 700
    :cond_28
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->hideSetup()V

    .line 701
    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuActivity;->headingView:Landroid/widget/TextView;

    if-eqz v2, :cond_40

    .line 702
    iget-boolean v4, p0, Lde/telekom/epub/ui/manga/RakuActivity;->searchMode:Z

    if-eqz v4, :cond_36

    const-string v4, "SEARCH RESULTS"

    goto :goto_38

    :cond_36
    const-string v4, "RECOMMENDED"

    :goto_38
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 703
    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuActivity;->headingView:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 705
    :cond_40
    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuActivity;->statusView:Landroid/widget/TextView;

    if-eqz v2, :cond_49

    const/16 v4, 0x8

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 706
    :cond_49
    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuActivity;->listView:Landroid/widget/LinearLayout;

    if-eqz v2, :cond_55

    .line 707
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 708
    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuActivity;->listView:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 710
    :cond_55
    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuActivity;->searchBar:Landroid/view/View;

    if-eqz v2, :cond_5c

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 711
    :cond_5c
    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuActivity;->bottomBar:Landroid/view/View;

    if-eqz v2, :cond_63

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 712
    :cond_63
    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuActivity;->pageLabel:Landroid/widget/TextView;

    const/4 v4, 0x1

    if-eqz v2, :cond_85

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget v6, p0, Lde/telekom/epub/ui/manga/RakuActivity;->page:I

    add-int/2addr v6, v4

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " of "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 713
    :cond_85
    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuActivity;->prevButton:Landroid/view/View;

    iget v5, p0, Lde/telekom/epub/ui/manga/RakuActivity;->page:I

    if-lez v5, :cond_8d

    const/4 v5, 0x1

    goto :goto_8e

    :cond_8d
    const/4 v5, 0x0

    :goto_8e
    invoke-static {v2, v5}, Lde/telekom/epub/ui/manga/MangaUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 714
    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuActivity;->nextButton:Landroid/view/View;

    iget v5, p0, Lde/telekom/epub/ui/manga/RakuActivity;->page:I

    sub-int/2addr v1, v4

    if-ge v5, v1, :cond_99

    goto :goto_9a

    :cond_99
    const/4 v4, 0x0

    :goto_9a
    invoke-static {v2, v4}, Lde/telekom/epub/ui/manga/MangaUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 716
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->discoverRows:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 717
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 718
    const-string v2, "manga_discover_row"

    const-string v4, "layout"

    invoke-static {p0, v2, v4}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 719
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    .line 720
    iget v5, p0, Lde/telekom/epub/ui/manga/RakuActivity;->page:I

    mul-int/lit8 v5, v5, 0x5

    .line 721
    add-int/lit8 v6, v5, 0x5

    invoke-static {v0, v6}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 722
    nop

    :goto_be
    if-ge v5, v0, :cond_109

    .line 723
    iget-object v6, p0, Lde/telekom/epub/ui/manga/RakuActivity;->items:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/json/JSONObject;

    .line 724
    if-eqz v2, :cond_109

    iget-object v7, p0, Lde/telekom/epub/ui/manga/RakuActivity;->listView:Landroid/widget/LinearLayout;

    if-nez v7, :cond_cf

    goto :goto_109

    .line 725
    :cond_cf
    invoke-virtual {v4, v2, v7, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v7

    .line 726
    const-string v8, "title"

    const-string v9, "Unknown title"

    invoke-static {v6, v8, v9}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 727
    invoke-static {v8}, Lde/telekom/epub/ui/manga/AniListStore;->normTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 728
    invoke-virtual {v7, v6}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 729
    invoke-direct {p0, v7, v6, v8}, Lde/telekom/epub/ui/manga/RakuActivity;->bindDiscoverRow(Landroid/view/View;Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 730
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_f0

    iget-object v10, p0, Lde/telekom/epub/ui/manga/RakuActivity;->discoverRows:Ljava/util/HashMap;

    invoke-virtual {v10, v9, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 731
    :cond_f0
    invoke-static {v8}, Lde/telekom/epub/ui/manga/AniListDiscover;->needsFetch(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_f9

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 732
    :cond_f9
    new-instance v8, Lde/telekom/epub/ui/manga/RakuActivity$18;

    invoke-direct {v8, p0, v6}, Lde/telekom/epub/ui/manga/RakuActivity$18;-><init>(Lde/telekom/epub/ui/manga/RakuActivity;Lorg/json/JSONObject;)V

    invoke-virtual {v7, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 738
    iget-object v6, p0, Lde/telekom/epub/ui/manga/RakuActivity;->listView:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 722
    add-int/lit8 v5, v5, 0x1

    goto :goto_be

    .line 740
    :cond_109
    :goto_109
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_119

    .line 741
    iget v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->loadGen:I

    .line 742
    new-instance v2, Lde/telekom/epub/ui/manga/RakuActivity$19;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/manga/RakuActivity$19;-><init>(Lde/telekom/epub/ui/manga/RakuActivity;I)V

    invoke-static {v1, v2}, Lde/telekom/epub/ui/manga/AniListDiscover;->enrichAsync(Ljava/util/List;Lde/telekom/epub/ui/manga/AniListDiscover$EnrichCallback;)V

    .line 763
    :cond_119
    return-void
.end method

.method private runIo(Ljava/lang/Runnable;)V
    .registers 4

    .line 116
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->io:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    .line 119
    goto :goto_1f

    .line 117
    :catchall_6
    move-exception p1

    .line 118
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

    .line 120
    :goto_1f
    return-void
.end method

.method private setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V
    .registers 4

    .line 427
    const-string v0, "drawable"

    invoke-static {p0, p2, v0}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 428
    if-eqz p2, :cond_b

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 429
    :cond_b
    return-void
.end method

.method private showSetup()V
    .registers 4

    .line 508
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->bridgeReady:Z

    .line 509
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/RakuActivity;->hideSuggestions(Z)V

    .line 510
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->searchBar:Landroid/view/View;

    const/16 v2, 0x8

    if-eqz v1, :cond_f

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 511
    :cond_f
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->headingView:Landroid/widget/TextView;

    if-eqz v1, :cond_16

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 512
    :cond_16
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->listView:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_1d

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 513
    :cond_1d
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->statusView:Landroid/widget/TextView;

    if-eqz v1, :cond_24

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 514
    :cond_24
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->bottomBar:Landroid/view/View;

    if-eqz v1, :cond_2b

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 515
    :cond_2b
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->setupPanel:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_32

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 516
    :cond_32
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->setupBody:Landroid/widget/TextView;

    if-eqz v0, :cond_3f

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->installing:Z

    if-nez v1, :cond_3f

    const-string v1, "Discover and online manga use the RakuYomi helper app. It runs the manga engine on this device.\n\nThe helper is not installed yet.\n\n- About 40 MB download, or use the copy in Download\n- Wi-Fi is needed to install and to load manga\n- Uses about 30 MB RAM while Discover is open"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 517
    :cond_3f
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->setupButton:Landroid/widget/TextView;

    if-eqz v0, :cond_52

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->installing:Z

    if-nez v1, :cond_52

    .line 518
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 519
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->setupButton:Landroid/widget/TextView;

    const-string v1, "INSTALL HELPER"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 521
    :cond_52
    return-void
.end method

.method private showStatus(Ljava/lang/String;)V
    .registers 5

    .line 528
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->hideSetup()V

    .line 529
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/RakuActivity;->hideSuggestions(Z)V

    .line 530
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->headingView:Landroid/widget/TextView;

    const/16 v2, 0x8

    if-eqz v1, :cond_10

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 531
    :cond_10
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->statusView:Landroid/widget/TextView;

    if-eqz v1, :cond_1c

    .line 532
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 533
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->statusView:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 535
    :cond_1c
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->listView:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_23

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 536
    :cond_23
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->bottomBar:Landroid/view/View;

    if-eqz p1, :cond_2a

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 537
    :cond_2a
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->searchBar:Landroid/view/View;

    if-eqz p1, :cond_31

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 538
    :cond_31
    return-void
.end method

.method private showSuggestions(Ljava/util/ArrayList;)V
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 874
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsPanel:Landroid/widget/LinearLayout;

    if-eqz v2, :cond_169

    if-eqz v1, :cond_169

    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_12

    goto/16 :goto_169

    .line 875
    :cond_12
    iget-boolean v2, v0, Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsVisible:Z

    if-nez v2, :cond_4d

    .line 876
    iget-object v2, v0, Lde/telekom/epub/ui/manga/RakuActivity;->listView:Landroid/widget/LinearLayout;

    if-nez v2, :cond_1d

    const/16 v2, 0x8

    goto :goto_21

    :cond_1d
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v2

    :goto_21
    iput v2, v0, Lde/telekom/epub/ui/manga/RakuActivity;->savedListVis:I

    .line 877
    iget-object v2, v0, Lde/telekom/epub/ui/manga/RakuActivity;->headingView:Landroid/widget/TextView;

    if-nez v2, :cond_2a

    const/16 v2, 0x8

    goto :goto_2e

    :cond_2a
    invoke-virtual {v2}, Landroid/widget/TextView;->getVisibility()I

    move-result v2

    :goto_2e
    iput v2, v0, Lde/telekom/epub/ui/manga/RakuActivity;->savedHeadingVis:I

    .line 878
    iget-object v2, v0, Lde/telekom/epub/ui/manga/RakuActivity;->statusView:Landroid/widget/TextView;

    if-nez v2, :cond_37

    const/16 v2, 0x8

    goto :goto_3b

    :cond_37
    invoke-virtual {v2}, Landroid/widget/TextView;->getVisibility()I

    move-result v2

    :goto_3b
    iput v2, v0, Lde/telekom/epub/ui/manga/RakuActivity;->savedStatusVis:I

    .line 879
    iget-object v2, v0, Lde/telekom/epub/ui/manga/RakuActivity;->bottomBar:Landroid/view/View;

    if-nez v2, :cond_44

    const/16 v2, 0x8

    goto :goto_48

    :cond_44
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    :goto_48
    iput v2, v0, Lde/telekom/epub/ui/manga/RakuActivity;->savedBottomVis:I

    .line 880
    const/4 v2, 0x1

    iput-boolean v2, v0, Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsVisible:Z

    .line 882
    :cond_4d
    iget-object v2, v0, Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 883
    const-string v2, "manga_suggestion_chip"

    const-string v4, "layout"

    invoke-static {v0, v2, v4}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 884
    if-nez v2, :cond_5d

    return-void

    .line 885
    :cond_5d
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/manga/RakuActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 886
    const/high16 v5, 0x42200000    # 40.0f

    invoke-static {v0, v5}, Lde/telekom/epub/ui/manga/MangaUi;->px(Landroid/content/Context;F)I

    move-result v5

    sub-int/2addr v4, v5

    const/16 v5, 0x78

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 887
    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {v0, v5}, Lde/telekom/epub/ui/manga/MangaUi;->px(Landroid/content/Context;F)I

    move-result v5

    .line 888
    invoke-static/range {p0 .. p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v6

    .line 889
    nop

    .line 890
    nop

    .line 891
    nop

    .line 892
    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v10, v7

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_87
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v13

    if-ge v9, v13, :cond_124

    .line 893
    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    .line 894
    if-eqz v13, :cond_11e

    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v14

    if-nez v14, :cond_a1

    goto/16 :goto_11e

    .line 895
    :cond_a1
    invoke-virtual {v6, v2, v7, v8}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v14

    .line 896
    instance-of v15, v14, Landroid/widget/TextView;

    if-nez v15, :cond_ab

    goto/16 :goto_11e

    .line 897
    :cond_ab
    move-object v15, v14

    check-cast v15, Landroid/widget/TextView;

    .line 898
    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v15, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 899
    const/high16 v7, -0x80000000

    invoke-static {v4, v7}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v7

    .line 900
    invoke-static {v8, v8}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 899
    invoke-virtual {v15, v7, v3}, Landroid/widget/TextView;->measure(II)V

    .line 901
    invoke-virtual {v15}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result v3

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 902
    if-gtz v3, :cond_cd

    move v3, v4

    .line 903
    :cond_cd
    const/4 v7, 0x5

    if-nez v10, :cond_e4

    .line 904
    if-lt v12, v7, :cond_d3

    goto :goto_124

    .line 905
    :cond_d3
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 906
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 907
    add-int/lit8 v12, v12, 0x1

    .line 908
    iget-object v7, v0, Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 909
    const/4 v11, 0x0

    goto :goto_fe

    .line 910
    :cond_e4
    add-int v16, v11, v5

    add-int v8, v16, v3

    if-le v8, v4, :cond_fe

    .line 911
    if-lt v12, v7, :cond_ed

    goto :goto_124

    .line 912
    :cond_ed
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 913
    const/4 v7, 0x0

    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 914
    add-int/lit8 v12, v12, 0x1

    .line 915
    iget-object v7, v0, Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 916
    const/4 v11, 0x0

    .line 918
    :cond_fe
    :goto_fe
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v7, v3, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 920
    if-lez v11, :cond_108

    iput v5, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 921
    :cond_108
    invoke-virtual {v10, v14, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 922
    if-lez v11, :cond_10f

    move v7, v5

    goto :goto_110

    :cond_10f
    const/4 v7, 0x0

    :goto_110
    add-int/2addr v7, v3

    add-int/2addr v11, v7

    .line 923
    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 924
    new-instance v7, Lde/telekom/epub/ui/manga/RakuActivity$22;

    invoke-direct {v7, v0, v3}, Lde/telekom/epub/ui/manga/RakuActivity$22;-><init>(Lde/telekom/epub/ui/manga/RakuActivity;Ljava/lang/String;)V

    invoke-virtual {v15, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 892
    :cond_11e
    :goto_11e
    add-int/lit8 v9, v9, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    goto/16 :goto_87

    .line 931
    :cond_124
    :goto_124
    iget-object v1, v0, Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-nez v1, :cond_130

    .line 932
    const/4 v1, 0x0

    iput-boolean v1, v0, Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsVisible:Z

    .line 933
    return-void

    .line 935
    :cond_130
    const/4 v1, 0x0

    iget-object v2, v0, Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 936
    iget-object v1, v0, Lde/telekom/epub/ui/manga/RakuActivity;->listView:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_140

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_142

    :cond_140
    const/16 v2, 0x8

    .line 937
    :goto_142
    iget-object v1, v0, Lde/telekom/epub/ui/manga/RakuActivity;->headingView:Landroid/widget/TextView;

    if-eqz v1, :cond_149

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 938
    :cond_149
    iget-object v1, v0, Lde/telekom/epub/ui/manga/RakuActivity;->statusView:Landroid/widget/TextView;

    if-eqz v1, :cond_150

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 939
    :cond_150
    iget-object v1, v0, Lde/telekom/epub/ui/manga/RakuActivity;->bottomBar:Landroid/view/View;

    if-eqz v1, :cond_157

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 940
    :cond_157
    iget-object v1, v0, Lde/telekom/epub/ui/manga/RakuActivity;->searchBar:Landroid/view/View;

    if-eqz v1, :cond_160

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_161

    :cond_160
    const/4 v2, 0x0

    .line 941
    :goto_161
    iget-object v1, v0, Lde/telekom/epub/ui/manga/RakuActivity;->rootView:Landroid/view/View;

    if-eqz v1, :cond_168

    invoke-static {v1, v2}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 942
    :cond_168
    return-void

    .line 874
    :cond_169
    :goto_169
    return-void
.end method

.method private startInstallFlow()V
    .registers 3

    .line 541
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->installing:Z

    if-eqz v0, :cond_5

    return-void

    .line 542
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->installing:Z

    .line 543
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->setupButton:Landroid/widget/TextView;

    if-eqz v0, :cond_17

    .line 544
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 545
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->setupButton:Landroid/widget/TextView;

    const-string v1, "PLEASE WAIT..."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 547
    :cond_17
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->setupBody:Landroid/widget/TextView;

    if-eqz v0, :cond_20

    const-string v1, "Preparing helper..."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 548
    :cond_20
    new-instance v0, Lde/telekom/epub/ui/manga/RakuActivity$16;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/RakuActivity$16;-><init>(Lde/telekom/epub/ui/manga/RakuActivity;)V

    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/RakuBridge;->prepareHelper(Landroid/app/Activity;Lde/telekom/epub/ui/manga/RakuBridge$Callback;)V

    .line 583
    return-void
.end method

.method private turn(I)V
    .registers 4

    .line 681
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 682
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/RakuActivity;->pageCount(I)I

    move-result v0

    .line 683
    iget v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->page:I

    add-int/2addr v1, p1

    .line 684
    if-ltz v1, :cond_34

    if-lt v1, v0, :cond_1b

    goto :goto_34

    .line 685
    :cond_1b
    iput v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->page:I

    .line 686
    iget p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->turns:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->turns:I

    .line 687
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->renderList()V

    .line 688
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->rootView:Landroid/view/View;

    iget v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->turns:I

    rem-int/lit8 v1, v1, 0x4

    if-nez v1, :cond_2f

    goto :goto_30

    :cond_2f
    const/4 v0, 0x0

    :goto_30
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 689
    return-void

    .line 684
    :cond_34
    :goto_34
    return-void
.end method

.method private updateBatteryIcon()V
    .registers 7

    .line 405
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->batteryIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 406
    :cond_5
    const-string v0, "head_battery_full"

    .line 408
    :try_start_7
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Lde/telekom/epub/ui/manga/RakuActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v1

    .line 409
    if-eqz v1, :cond_51

    .line 410
    const-string v2, "status"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 411
    const-string v4, "level"

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 412
    const-string v4, "scale"

    const/16 v5, 0x64

    invoke-virtual {v1, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 413
    if-gtz v1, :cond_2e

    const/16 v1, 0x64

    .line 414
    :cond_2e
    mul-int/lit8 v3, v3, 0x64

    div-int/2addr v3, v1

    .line 415
    const/4 v1, 0x2

    if-ne v2, v1, :cond_37

    const-string v0, "head_battery_charging"

    goto :goto_51

    .line 416
    :cond_37
    const/4 v1, 0x5

    if-gt v3, v1, :cond_3d

    const-string v0, "head_battery_empty"

    goto :goto_51

    .line 417
    :cond_3d
    const/16 v1, 0x14

    if-gt v3, v1, :cond_44

    const-string v0, "head_battery_low"

    goto :goto_51

    .line 418
    :cond_44
    const/16 v1, 0x32

    if-gt v3, v1, :cond_4b

    const-string v0, "head_battery_medium1"

    goto :goto_51

    .line 419
    :cond_4b
    const/16 v1, 0x5a

    if-gt v3, v1, :cond_51

    const-string v0, "head_battery_medium2"
    :try_end_51
    .catchall {:try_start_7 .. :try_end_51} :catchall_52

    .line 422
    :cond_51
    :goto_51
    goto :goto_53

    .line 421
    :catchall_52
    move-exception v1

    .line 423
    :goto_53
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->batteryIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/manga/RakuActivity;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 424
    return-void
.end method

.method private updateStatusIcons()V
    .registers 1

    .line 368
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->updateWifiIcon()V

    .line 369
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->updateBatteryIcon()V

    .line 370
    return-void
.end method

.method private updateWifiIcon()V
    .registers 5

    .line 385
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->wifiIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 386
    :cond_5
    const-string v0, "head_wifi_disconnected"

    .line 388
    :try_start_7
    const-string v1, "wifi"

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/manga/RakuActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    .line 389
    if-eqz v1, :cond_3f

    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v2

    if-eqz v2, :cond_3f

    .line 390
    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    .line 391
    if-eqz v1, :cond_3f

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_3f

    .line 392
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v1

    .line 393
    const/16 v2, -0x3c

    if-lt v1, v2, :cond_2f

    const-string v0, "head_wifi_full"

    goto :goto_3f

    .line 394
    :cond_2f
    const/16 v2, -0x46

    if-lt v1, v2, :cond_36

    const-string v0, "head_wifi_high"

    goto :goto_3f

    .line 395
    :cond_36
    const/16 v2, -0x50

    if-lt v1, v2, :cond_3d

    const-string v0, "head_wifi_low"

    goto :goto_3f

    .line 396
    :cond_3d
    const-string v0, "head_wifi_zero"
    :try_end_3f
    .catchall {:try_start_7 .. :try_end_3f} :catchall_40

    .line 400
    :cond_3f
    :goto_3f
    goto :goto_41

    .line 399
    :catchall_40
    move-exception v1

    .line 401
    :goto_41
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->wifiIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/manga/RakuActivity;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 402
    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 3

    .line 312
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->swipe:Lde/telekom/epub/ui/manga/MangaSwipe;

    if-eqz v0, :cond_c

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/manga/MangaSwipe;->handle(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 p1, 0x1

    return p1

    .line 313
    :cond_c
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 124
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 125
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_1a

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "close_discover"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1a

    .line 126
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->finish()V

    .line 127
    return-void

    .line 129
    :cond_1a
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/ui/manga/AniListStore;->init(Landroid/content/Context;)V

    .line 130
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaOnline;->isNetworkConnected(Landroid/content/Context;)Z

    move-result p1

    const-string v0, "TOLINO_RAKU"

    if-nez p1, :cond_32

    .line 131
    const-string p1, "Discover not opened: Internet is unavailable"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->finish()V

    .line 133
    return-void

    .line 135
    :cond_32
    const-string p1, "activity_manga_online"

    const-string v1, "layout"

    invoke-static {p0, p1, v1}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 136
    if-nez p1, :cond_45

    .line 137
    const-string p1, "activity_manga_online layout missing"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->finish()V

    .line 139
    return-void

    .line 141
    :cond_45
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->setContentView(I)V

    .line 142
    invoke-static {}, Lde/telekom/epub/ui/manga/MangaStore;->ensureRoot()Z

    .line 143
    new-instance p1, Lde/telekom/epub/ui/manga/MangaSwipe;

    new-instance v0, Lde/telekom/epub/ui/manga/RakuActivity$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/RakuActivity$3;-><init>(Lde/telekom/epub/ui/manga/RakuActivity;)V

    invoke-direct {p1, p0, v0}, Lde/telekom/epub/ui/manga/MangaSwipe;-><init>(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaSwipe$Listener;)V

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->swipe:Lde/telekom/epub/ui/manga/MangaSwipe;

    .line 149
    const-string p1, "raku_online_root"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->rootView:Landroid/view/View;

    .line 150
    const-string p1, "raku_online_bottom"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->bottomBar:Landroid/view/View;

    .line 151
    const-string p1, "raku_online_list"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->listView:Landroid/widget/LinearLayout;

    .line 152
    const-string p1, "raku_discover_heading"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->headingView:Landroid/widget/TextView;

    .line 153
    const-string p1, "raku_online_status"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->statusView:Landroid/widget/TextView;

    .line 154
    const-string p1, "raku_online_setup"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->setupPanel:Landroid/widget/LinearLayout;

    .line 155
    const-string p1, "raku_setup_body"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->setupBody:Landroid/widget/TextView;

    .line 156
    const-string p1, "raku_setup_install"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->setupButton:Landroid/widget/TextView;

    .line 157
    const-string p1, "raku_search_bar"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->searchBar:Landroid/view/View;

    .line 158
    const-string p1, "raku_search_input"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->searchInput:Landroid/widget/EditText;

    .line 159
    nop

    .line 160
    const-string p1, "raku_suggestions_panel"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    .line 159
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsPanel:Landroid/widget/LinearLayout;

    .line 161
    const-string p1, "raku_search_button"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->searchButton:Landroid/widget/TextView;

    .line 162
    const-string p1, "raku_online_prev"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->prevButton:Landroid/view/View;

    .line 163
    const-string p1, "raku_online_next"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->nextButton:Landroid/view/View;

    .line 164
    const-string p1, "raku_online_page"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->pageLabel:Landroid/widget/TextView;

    .line 165
    const-string p1, "raku_online_wifi"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->wifiIcon:Landroid/widget/ImageView;

    .line 166
    const-string p1, "raku_online_battery"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->batteryIcon:Landroid/widget/ImageView;

    .line 168
    const-string p1, "raku_online_back"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 169
    if-eqz p1, :cond_150

    .line 170
    new-instance v0, Lde/telekom/epub/ui/manga/RakuActivity$4;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/RakuActivity$4;-><init>(Lde/telekom/epub/ui/manga/RakuActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 177
    :cond_150
    const-string p1, "raku_online_discover"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->discoverButton:Landroid/view/View;

    .line 178
    if-eqz p1, :cond_166

    .line 179
    new-instance v0, Lde/telekom/epub/ui/manga/RakuActivity$5;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/RakuActivity$5;-><init>(Lde/telekom/epub/ui/manga/RakuActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 186
    :cond_166
    const-string p1, "raku_online_settings"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 187
    if-eqz p1, :cond_17a

    .line 188
    new-instance v0, Lde/telekom/epub/ui/manga/RakuActivity$6;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/RakuActivity$6;-><init>(Lde/telekom/epub/ui/manga/RakuActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 195
    :cond_17a
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->searchButton:Landroid/widget/TextView;

    if-eqz p1, :cond_186

    .line 196
    new-instance v0, Lde/telekom/epub/ui/manga/RakuActivity$7;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/RakuActivity$7;-><init>(Lde/telekom/epub/ui/manga/RakuActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 203
    :cond_186
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->searchInput:Landroid/widget/EditText;

    if-eqz p1, :cond_19c

    .line 204
    new-instance v0, Lde/telekom/epub/ui/manga/RakuActivity$8;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/RakuActivity$8;-><init>(Lde/telekom/epub/ui/manga/RakuActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 215
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->searchInput:Landroid/widget/EditText;

    new-instance v0, Lde/telekom/epub/ui/manga/RakuActivity$9;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/RakuActivity$9;-><init>(Lde/telekom/epub/ui/manga/RakuActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 231
    :cond_19c
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->setupButton:Landroid/widget/TextView;

    if-eqz p1, :cond_1a8

    .line 232
    new-instance v0, Lde/telekom/epub/ui/manga/RakuActivity$10;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/RakuActivity$10;-><init>(Lde/telekom/epub/ui/manga/RakuActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 239
    :cond_1a8
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->prevButton:Landroid/view/View;

    if-eqz p1, :cond_1b4

    .line 240
    new-instance v0, Lde/telekom/epub/ui/manga/RakuActivity$11;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/RakuActivity$11;-><init>(Lde/telekom/epub/ui/manga/RakuActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 247
    :cond_1b4
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->nextButton:Landroid/view/View;

    if-eqz p1, :cond_1c0

    .line 248
    new-instance v0, Lde/telekom/epub/ui/manga/RakuActivity$12;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/RakuActivity$12;-><init>(Lde/telekom/epub/ui/manga/RakuActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 255
    :cond_1c0
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->setupBody:Landroid/widget/TextView;

    if-eqz p1, :cond_1c9

    const-string v0, "Discover and online manga use the RakuYomi helper app. It runs the manga engine on this device.\n\nThe helper is not installed yet.\n\n- About 40 MB download, or use the copy in Download\n- Wi-Fi is needed to install and to load manga\n- Uses about 30 MB RAM while Discover is open"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 256
    :cond_1c9
    return-void
.end method

.method protected onDestroy()V
    .registers 3

    .line 318
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->destroyed:Z

    .line 319
    iget v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->loadGen:I

    add-int/2addr v1, v0

    iput v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->loadGen:I

    .line 320
    iget v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsGen:I

    add-int/2addr v1, v0

    iput v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsGen:I

    .line 321
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->pendingSuggest:Ljava/lang/Runnable;

    if-eqz v0, :cond_19

    .line 322
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->handler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 323
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->pendingSuggest:Ljava/lang/Runnable;

    .line 325
    :cond_19
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->coverRefresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 326
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->io:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 327
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_3c

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuBridge;->isInstalled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 328
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuBridge;->stop(Landroid/content/Context;)V

    .line 330
    :cond_3c
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 331
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .registers 4

    .line 260
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 261
    if-eqz p1, :cond_12

    const-string v0, "close_discover"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 262
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->finish()V

    .line 263
    return-void

    .line 265
    :cond_12
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->setIntent(Landroid/content/Intent;)V

    .line 266
    return-void
.end method

.method protected onPause()V
    .registers 4

    .line 290
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 291
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->onlineListener:Lde/telekom/epub/ui/manga/MangaOnline$Listener;

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    .line 292
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaOnline;->unregister(Lde/telekom/epub/ui/manga/MangaOnline$Listener;)V

    .line 293
    iput-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->onlineListener:Lde/telekom/epub/ui/manga/MangaOnline$Listener;

    .line 295
    :cond_d
    iget v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsGen:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsGen:I

    .line 296
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->pendingSuggest:Ljava/lang/Runnable;

    if-eqz v0, :cond_1e

    .line 297
    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuActivity;->handler:Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 298
    iput-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->pendingSuggest:Ljava/lang/Runnable;

    .line 300
    :cond_1e
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/RakuActivity;->hideSuggestions(Z)V

    .line 301
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_2d

    .line 303
    :try_start_26
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/manga/RakuActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_29
    .catchall {:try_start_26 .. :try_end_29} :catchall_2a

    .line 305
    goto :goto_2b

    .line 304
    :catchall_2a
    move-exception v0

    .line 306
    :goto_2b
    iput-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 308
    :cond_2d
    return-void
.end method

.method protected onResume()V
    .registers 3

    .line 270
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 271
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->onlineListener:Lde/telekom/epub/ui/manga/MangaOnline$Listener;

    if-nez v0, :cond_17

    .line 272
    new-instance v0, Lde/telekom/epub/ui/manga/RakuActivity$13;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/RakuActivity$13;-><init>(Lde/telekom/epub/ui/manga/RakuActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->onlineListener:Lde/telekom/epub/ui/manga/MangaOnline$Listener;

    .line 278
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity;->onlineListener:Lde/telekom/epub/ui/manga/MangaOnline$Listener;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaOnline;->register(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaOnline$Listener;)V

    .line 280
    :cond_17
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuActivity;->destroyed:Z

    if-nez v0, :cond_36

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_22

    goto :goto_36

    .line 281
    :cond_22
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->applyLightButton()V

    .line 282
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->registerStatus()V

    .line 283
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->updateStatusIcons()V

    .line 284
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListSync;->flushQueueAsync(Landroid/content/Context;)V

    .line 285
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuActivity;->ensureBridge()V

    .line 286
    return-void

    .line 280
    :cond_36
    :goto_36
    return-void
.end method
