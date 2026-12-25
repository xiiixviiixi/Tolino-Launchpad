.class public final Lde/telekom/epub/ui/manga/MangaActivity;
.super Landroid/app/Activity;
.source "MangaActivity.java"


# static fields
.field private static final FIRST_PAGE_SIZE:I = 0x3

.field private static final NUM_COLUMNS:I = 0x3

.field private static final PAGE_SIZE:I = 0x6

.field private static final REFRESH_EVERY_TURNS:I = 0x4

.field private static final TAG:Ljava/lang/String; = "TOLINO_MANGA"


# instance fields
.field private all:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/manga/MangaStore$Series;",
            ">;"
        }
    .end annotation
.end field

.field private batteryIcon:Landroid/widget/ImageView;

.field private final coverRefresh:Ljava/lang/Runnable;

.field private destroyed:Z

.field private discoverButton:Landroid/view/View;

.field private emptyBody:Landroid/widget/TextView;

.field private emptyBox:Landroid/view/View;

.field private emptyTitle:Landroid/widget/TextView;

.field private filter:I

.field private final filterHits:[Landroid/view/View;

.field private final filterLabels:[Landroid/widget/TextView;

.field private grid:Landroid/widget/LinearLayout;

.field private final handler:Landroid/os/Handler;

.field private lastRenderSig:Ljava/lang/String;

.field private nextButton:Landroid/view/View;

.field private online:Z

.field private onlineListener:Lde/telekom/epub/ui/manga/MangaOnline$Listener;

.field private page:I

.field private pageLabel:Landroid/widget/TextView;

.field private prevButton:Landroid/view/View;

.field private resumeCard:Landroid/view/View;

.field private resumeCover:Landroid/widget/ImageView;

.field private resumeCoverBox:Landroid/view/View;

.field private resumeFooter:Landroid/widget/TextView;

.field private resumeFormat:Landroid/widget/TextView;

.field private resumeInfo:Landroid/widget/TextView;

.field private resumePlaceholder:Landroid/widget/TextView;

.field private resumeProgress:Landroid/widget/ProgressBar;

.field private resumeSeries:Lde/telekom/epub/ui/manga/MangaStore$Series;

.field private resumeState:Landroid/widget/TextView;

.field private resumeStorage:Landroid/widget/TextView;

.field private resumeSub:Landroid/widget/TextView;

.field private resumeTitle:Landroid/widget/TextView;

.field private resumeVolume:Lde/telekom/epub/ui/manga/MangaStore$Volume;

.field private resumeWrap:Landroid/view/View;

.field private rootView:Landroid/view/View;

.field private scanGen:I

.field private seriesMenu:Landroid/widget/PopupWindow;

.field private final shown:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/manga/MangaStore$Series;",
            ">;"
        }
    .end annotation
.end field

.field private statusReceiver:Landroid/content/BroadcastReceiver;

.field private swipe:Lde/telekom/epub/ui/manga/MangaSwipe;

.field private turns:I

.field private wifiIcon:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 36
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 43
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->handler:Landroid/os/Handler;

    .line 44
    new-instance v0, Lde/telekom/epub/ui/manga/MangaActivity$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaActivity$1;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->coverRefresh:Ljava/lang/Runnable;

    .line 56
    const/4 v0, 0x4

    new-array v1, v0, [Landroid/view/View;

    iput-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->filterHits:[Landroid/view/View;

    .line 57
    new-array v0, v0, [Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->filterLabels:[Landroid/widget/TextView;

    .line 66
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->online:Z

    .line 83
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->all:Ljava/util/ArrayList;

    .line 84
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->shown:Ljava/util/ArrayList;

    .line 85
    const/4 v0, 0x0

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->filter:I

    .line 86
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->page:I

    .line 87
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->turns:I

    .line 88
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->scanGen:I

    .line 89
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->destroyed:Z

    .line 90
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->lastRenderSig:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/manga/MangaActivity;)Z
    .registers 1

    .line 36
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->destroyed:Z

    return p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/view/View;
    .registers 1

    .line 36
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->rootView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/manga/MangaActivity;)V
    .registers 1

    .line 36
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->updateStatusIcons()V

    return-void
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/manga/MangaActivity;)I
    .registers 1

    .line 36
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->scanGen:I

    return p0
.end method

.method static synthetic access$1200(Ljava/util/ArrayList;)Ljava/lang/String;
    .registers 1

    .line 36
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->listSig(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/manga/MangaActivity;)Ljava/util/ArrayList;
    .registers 1

    .line 36
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->all:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$1302(Lde/telekom/epub/ui/manga/MangaActivity;Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .registers 2

    .line 36
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->all:Ljava/util/ArrayList;

    return-object p1
.end method

.method static synthetic access$1400(Lde/telekom/epub/ui/manga/MangaActivity;)V
    .registers 1

    .line 36
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->bindResume()V

    return-void
.end method

.method static synthetic access$1500(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/os/Handler;
    .registers 1

    .line 36
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/view/View;
    .registers 1

    .line 36
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeWrap:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1700(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/view/View;
    .registers 1

    .line 36
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeCard:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1800(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/widget/LinearLayout;
    .registers 1

    .line 36
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->grid:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$1900(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/view/View;
    .registers 1

    .line 36
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeCoverBox:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/manga/MangaActivity;I)V
    .registers 2

    .line 36
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->turn(I)V

    return-void
.end method

.method static synthetic access$2000(Lde/telekom/epub/ui/manga/MangaActivity;)V
    .registers 1

    .line 36
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->scheduleCoverRefresh()V

    return-void
.end method

.method static synthetic access$2100(Lde/telekom/epub/ui/manga/MangaActivity;Lde/telekom/epub/ui/manga/MangaStore$Series;Landroid/view/View;)V
    .registers 3

    .line 36
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/manga/MangaActivity;->showSeriesMenu(Lde/telekom/epub/ui/manga/MangaStore$Series;Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$2200(Lde/telekom/epub/ui/manga/MangaActivity;)V
    .registers 1

    .line 36
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->dismissSeriesMenu()V

    return-void
.end method

.method static synthetic access$2300(Lde/telekom/epub/ui/manga/MangaActivity;Lde/telekom/epub/ui/manga/MangaStore$Series;)V
    .registers 2

    .line 36
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->confirmRemoveFromLibrary(Lde/telekom/epub/ui/manga/MangaStore$Series;)V

    return-void
.end method

.method static synthetic access$2400(Lde/telekom/epub/ui/manga/MangaActivity;Lde/telekom/epub/ui/manga/MangaStore$Series;)V
    .registers 2

    .line 36
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->confirmDeleteSeries(Lde/telekom/epub/ui/manga/MangaStore$Series;)V

    return-void
.end method

.method static synthetic access$2500(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/widget/PopupWindow;
    .registers 1

    .line 36
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->seriesMenu:Landroid/widget/PopupWindow;

    return-object p0
.end method

.method static synthetic access$2502(Lde/telekom/epub/ui/manga/MangaActivity;Landroid/widget/PopupWindow;)Landroid/widget/PopupWindow;
    .registers 2

    .line 36
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->seriesMenu:Landroid/widget/PopupWindow;

    return-object p1
.end method

.method static synthetic access$2600(Lde/telekom/epub/ui/manga/MangaActivity;Lde/telekom/epub/ui/manga/MangaStore$Series;)V
    .registers 2

    .line 36
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->deleteSeries(Lde/telekom/epub/ui/manga/MangaStore$Series;)V

    return-void
.end method

.method static synthetic access$2700(Lde/telekom/epub/ui/manga/MangaActivity;Lde/telekom/epub/ui/manga/MangaStore$Series;)V
    .registers 2

    .line 36
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->removeFromLibrary(Lde/telekom/epub/ui/manga/MangaStore$Series;)V

    return-void
.end method

.method static synthetic access$2800(Lde/telekom/epub/ui/manga/MangaActivity;)V
    .registers 1

    .line 36
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->scan()V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/manga/MangaActivity;)V
    .registers 1

    .line 36
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->openResume()V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/manga/MangaActivity;)Z
    .registers 1

    .line 36
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->online:Z

    return p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/manga/MangaActivity;)I
    .registers 1

    .line 36
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->filter:I

    return p0
.end method

.method static synthetic access$502(Lde/telekom/epub/ui/manga/MangaActivity;I)I
    .registers 2

    .line 36
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->filter:I

    return p1
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/manga/MangaActivity;)I
    .registers 1

    .line 36
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->page:I

    return p0
.end method

.method static synthetic access$602(Lde/telekom/epub/ui/manga/MangaActivity;I)I
    .registers 2

    .line 36
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->page:I

    return p1
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/manga/MangaActivity;)I
    .registers 1

    .line 36
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->turns:I

    return p0
.end method

.method static synthetic access$708(Lde/telekom/epub/ui/manga/MangaActivity;)I
    .registers 3

    .line 36
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->turns:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->turns:I

    return v0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/manga/MangaActivity;)Z
    .registers 1

    .line 36
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->applyFilter()Z

    move-result p0

    return p0
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/manga/MangaActivity;Z)V
    .registers 2

    .line 36
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->applyOnlineState(Z)V

    return-void
.end method

.method private applyFilter()Z
    .registers 8

    .line 431
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->shown:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 432
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_7
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaActivity;->all:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_40

    .line 433
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaActivity;->all:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/manga/MangaStore$Series;

    .line 434
    iget v4, p0, Lde/telekom/epub/ui/manga/MangaActivity;->filter:I

    if-eqz v4, :cond_36

    if-ne v4, v3, :cond_22

    iget v4, v2, Lde/telekom/epub/ui/manga/MangaStore$Series;->status:I

    if-eq v4, v3, :cond_36

    :cond_22
    iget v4, p0, Lde/telekom/epub/ui/manga/MangaActivity;->filter:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_2b

    iget v4, v2, Lde/telekom/epub/ui/manga/MangaStore$Series;->status:I

    if-eqz v4, :cond_36

    :cond_2b
    iget v4, p0, Lde/telekom/epub/ui/manga/MangaActivity;->filter:I

    const/4 v6, 0x3

    if-ne v4, v6, :cond_35

    iget v4, v2, Lde/telekom/epub/ui/manga/MangaStore$Series;->status:I

    if-ne v4, v5, :cond_35

    goto :goto_36

    :cond_35
    const/4 v3, 0x0

    .line 438
    :cond_36
    :goto_36
    if-eqz v3, :cond_3d

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaActivity;->shown:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 432
    :cond_3d
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 440
    :cond_40
    const/4 v1, 0x0

    :goto_41
    const/4 v2, 0x4

    if-ge v1, v2, :cond_57

    .line 441
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaActivity;->filterLabels:[Landroid/widget/TextView;

    aget-object v2, v2, v1

    if-eqz v2, :cond_54

    iget v4, p0, Lde/telekom/epub/ui/manga/MangaActivity;->filter:I

    if-ne v1, v4, :cond_50

    const/4 v4, 0x1

    goto :goto_51

    :cond_50
    const/4 v4, 0x0

    :goto_51
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setSelected(Z)V

    .line 440
    :cond_54
    add-int/lit8 v1, v1, 0x1

    goto :goto_41

    .line 443
    :cond_57
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->renderPage()Z

    move-result v0

    return v0
.end method

.method private applyLightButton()V
    .registers 7

    .line 269
    :try_start_0
    const-string v0, "de.telekom.epub.ui.activities.LightButton"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 270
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

    .line 273
    goto :goto_36

    .line 271
    :catchall_1d
    move-exception v0

    .line 272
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

    .line 274
    :goto_36
    return-void
.end method

.method private applyOnlineState(Z)V
    .registers 5

    .line 307
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->destroyed:Z

    if-eqz v0, :cond_5

    return-void

    .line 308
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->discoverButton:Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_1d

    .line 309
    if-eqz p1, :cond_e

    const/4 v2, 0x0

    goto :goto_10

    :cond_e
    const/16 v2, 0x8

    :goto_10
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 310
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->discoverButton:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setClickable(Z)V

    .line 311
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->discoverButton:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    .line 313
    :cond_1d
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->online:Z

    if-ne v0, p1, :cond_22

    return-void

    .line 314
    :cond_22
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->online:Z

    .line 315
    const/4 p1, 0x0

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->lastRenderSig:Ljava/lang/String;

    .line 316
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->renderPage()Z

    move-result p1

    .line 317
    if-eqz p1, :cond_34

    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->rootView:Landroid/view/View;

    if-eqz p1, :cond_34

    invoke-static {p1, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 318
    :cond_34
    return-void
.end method

.method private bindCard(Landroid/view/View;Lde/telekom/epub/ui/manga/MangaStore$Series;)V
    .registers 12

    .line 687
    const-string v0, "manga_card_title"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 688
    const-string v1, "manga_card_badge"

    invoke-static {p0, v1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 689
    const-string v2, "manga_card_placeholder"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Landroid/widget/TextView;

    .line 690
    const-string v2, "manga_card_cover"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Landroid/widget/ImageView;

    .line 691
    const-string v2, "manga_card_progress"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ProgressBar;

    .line 692
    const-string v3, "manga_card_volumes"

    invoke-static {p0, v3}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 694
    if-eqz v0, :cond_51

    iget-object v4, p2, Lde/telekom/epub/ui/manga/MangaStore$Series;->title:Ljava/lang/String;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 695
    :cond_51
    if-eqz v1, :cond_58

    iget-object v0, p2, Lde/telekom/epub/ui/manga/MangaStore$Series;->format:Ljava/lang/String;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 696
    :cond_58
    if-eqz v8, :cond_5f

    iget-object v0, p2, Lde/telekom/epub/ui/manga/MangaStore$Series;->format:Ljava/lang/String;

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 697
    :cond_5f
    if-eqz v2, :cond_68

    invoke-virtual {p2}, Lde/telekom/epub/ui/manga/MangaStore$Series;->percent()I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 698
    :cond_68
    if-eqz v3, :cond_a2

    .line 699
    iget-object v0, p2, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_78

    .line 700
    const-string v0, "IN LIBRARY \u00b7 0 CHAPTERS"

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_a2

    .line 702
    :cond_78
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Vol. "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumeNumber()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " / "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p2, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 705
    :cond_a2
    :goto_a2
    new-instance v0, Lde/telekom/epub/ui/manga/MangaActivity$15;

    invoke-direct {v0, p0, p2}, Lde/telekom/epub/ui/manga/MangaActivity$15;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;Lde/telekom/epub/ui/manga/MangaStore$Series;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 719
    new-instance v0, Lde/telekom/epub/ui/manga/MangaActivity$16;

    invoke-direct {v0, p0, p2}, Lde/telekom/epub/ui/manga/MangaActivity$16;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;Lde/telekom/epub/ui/manga/MangaStore$Series;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 726
    if-eqz v7, :cond_d4

    .line 727
    iget-object p1, p2, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-virtual {v7, p1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 728
    const/4 p1, 0x0

    invoke-virtual {v7, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 729
    if-eqz v8, :cond_c3

    const/4 p1, 0x0

    invoke-virtual {v8, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 730
    :cond_c3
    nop

    .line 731
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    .line 732
    nop

    .line 733
    new-instance p1, Lde/telekom/epub/ui/manga/MangaActivity$17;

    move-object v3, p1

    move-object v4, p0

    move-object v6, p2

    invoke-direct/range {v3 .. v8}, Lde/telekom/epub/ui/manga/MangaActivity$17;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;Landroid/widget/ImageView;Landroid/widget/TextView;)V

    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaStore;->runAsync(Ljava/lang/Runnable;)V

    .line 752
    :cond_d4
    return-void
.end method

.method private bindResume()V
    .registers 11

    .line 580
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeWrap:Landroid/view/View;

    if-nez v0, :cond_5

    return-void

    .line 581
    :cond_5
    nop

    .line 582
    const/4 v0, 0x0

    const/4 v1, 0x0

    move-object v6, v1

    const/4 v2, 0x0

    :goto_a
    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaActivity;->all:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ge v2, v3, :cond_36

    .line 583
    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaActivity;->all:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/manga/MangaStore$Series;

    .line 584
    iget v5, v3, Lde/telekom/epub/ui/manga/MangaStore$Series;->status:I

    if-ne v5, v4, :cond_33

    iget-object v4, v3, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_28

    goto :goto_33

    .line 585
    :cond_28
    if-eqz v6, :cond_32

    iget-wide v4, v3, Lde/telekom/epub/ui/manga/MangaStore$Series;->lastOpened:J

    iget-wide v7, v6, Lde/telekom/epub/ui/manga/MangaStore$Series;->lastOpened:J

    cmp-long v9, v4, v7

    if-lez v9, :cond_33

    :cond_32
    move-object v6, v3

    .line 582
    :cond_33
    :goto_33
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 587
    :cond_36
    if-nez v6, :cond_3a

    move-object v2, v1

    goto :goto_3e

    :cond_3a
    invoke-direct {p0, v6}, Lde/telekom/epub/ui/manga/MangaActivity;->continueVolume(Lde/telekom/epub/ui/manga/MangaStore$Series;)Lde/telekom/epub/ui/manga/MangaStore$Volume;

    move-result-object v2

    .line 588
    :goto_3e
    if-eqz v6, :cond_18c

    if-eqz v2, :cond_18c

    iget-object v3, v2, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    if-nez v3, :cond_48

    goto/16 :goto_18c

    .line 594
    :cond_48
    iput-object v6, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeSeries:Lde/telekom/epub/ui/manga/MangaStore$Series;

    .line 595
    iput-object v2, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeVolume:Lde/telekom/epub/ui/manga/MangaStore$Volume;

    .line 596
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->updateResumeVisibility()V

    .line 597
    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeTitle:Landroid/widget/TextView;

    if-eqz v3, :cond_58

    iget-object v5, v6, Lde/telekom/epub/ui/manga/MangaStore$Series;->title:Ljava/lang/String;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 598
    :cond_58
    iget v3, v2, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 599
    iget-object v5, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeSub:Landroid/widget/TextView;

    if-eqz v5, :cond_98

    .line 600
    iget v5, v2, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    if-lez v5, :cond_91

    .line 601
    iget-object v5, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeSub:Landroid/widget/TextView;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v2, Lde/telekom/epub/ui/manga/MangaStore$Volume;->name:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " \u00b7 "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget v8, v2, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_98

    .line 603
    :cond_91
    iget-object v5, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeSub:Landroid/widget/TextView;

    iget-object v7, v2, Lde/telekom/epub/ui/manga/MangaStore$Volume;->name:Ljava/lang/String;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 606
    :cond_98
    :goto_98
    iget-object v5, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeInfo:Landroid/widget/TextView;

    if-eqz v5, :cond_cd

    .line 607
    iget-object v5, v6, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    .line 608
    iget-object v7, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeInfo:Landroid/widget/TextView;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    if-ne v5, v4, :cond_b2

    const-string v5, " volume \u00b7 "

    goto :goto_b4

    :cond_b2
    const-string v5, " volumes \u00b7 "

    :goto_b4
    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 609
    invoke-virtual {v6}, Lde/telekom/epub/ui/manga/MangaStore$Series;->percent()I

    move-result v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, "% complete"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 608
    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 611
    :cond_cd
    iget-object v5, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeState:Landroid/widget/TextView;

    if-eqz v5, :cond_dd

    .line 612
    iget v7, v6, Lde/telekom/epub/ui/manga/MangaStore$Series;->status:I

    if-ne v7, v4, :cond_d8

    const-string v7, "READING"

    goto :goto_da

    :cond_d8
    const-string v7, "IN PROGRESS"

    :goto_da
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 614
    :cond_dd
    iget-object v5, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeStorage:Landroid/widget/TextView;

    if-eqz v5, :cond_e6

    const-string v7, "ON DEVICE"

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 615
    :cond_e6
    iget-object v5, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeFormat:Landroid/widget/TextView;

    if-eqz v5, :cond_ef

    iget-object v7, v6, Lde/telekom/epub/ui/manga/MangaStore$Series;->format:Ljava/lang/String;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 616
    :cond_ef
    iget-object v5, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeFooter:Landroid/widget/TextView;

    if-eqz v5, :cond_129

    .line 617
    iget v5, v2, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    if-lez v5, :cond_122

    .line 618
    iget v5, v2, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    iget v7, v2, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    invoke-static {v0, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    sub-int/2addr v5, v7

    invoke-static {v0, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 619
    iget-object v7, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeFooter:Landroid/widget/TextView;

    if-ne v5, v4, :cond_10b

    const-string v4, "1 page left in this chapter"

    goto :goto_11e

    .line 620
    :cond_10b
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " pages left in this chapter"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 619
    :goto_11e
    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 621
    goto :goto_129

    .line 622
    :cond_122
    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeFooter:Landroid/widget/TextView;

    const-string v5, "Ready to continue"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 625
    :cond_129
    :goto_129
    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeProgress:Landroid/widget/ProgressBar;

    if-eqz v4, :cond_149

    .line 626
    iget v4, v2, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    const/16 v5, 0x64

    if-lez v4, :cond_139

    .line 627
    mul-int/lit8 v3, v3, 0x64

    iget v2, v2, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    div-int/2addr v3, v2

    goto :goto_13d

    .line 628
    :cond_139
    invoke-virtual {v6}, Lde/telekom/epub/ui/manga/MangaStore$Series;->percent()I

    move-result v3

    .line 629
    :goto_13d
    if-gez v3, :cond_140

    const/4 v3, 0x0

    .line 630
    :cond_140
    if-le v3, v5, :cond_143

    goto :goto_144

    :cond_143
    move v5, v3

    .line 631
    :goto_144
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeProgress:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v5}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 633
    :cond_149
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeCover:Landroid/widget/ImageView;

    if-eqz v2, :cond_18b

    .line 634
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v6, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ":resume"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 635
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeCover:Landroid/widget/ImageView;

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 636
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumePlaceholder:Landroid/widget/TextView;

    if-eqz v1, :cond_178

    .line 637
    iget-object v2, v6, Lde/telekom/epub/ui/manga/MangaStore$Series;->format:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 638
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumePlaceholder:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 640
    :cond_178
    iget-object v8, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumePlaceholder:Landroid/widget/TextView;

    .line 641
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    .line 642
    nop

    .line 643
    iget-object v7, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeCover:Landroid/widget/ImageView;

    .line 644
    new-instance v0, Lde/telekom/epub/ui/manga/MangaActivity$14;

    move-object v3, v0

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Lde/telekom/epub/ui/manga/MangaActivity$14;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;Landroid/widget/ImageView;Landroid/widget/TextView;)V

    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaStore;->runAsync(Ljava/lang/Runnable;)V

    .line 663
    :cond_18b
    return-void

    .line 589
    :cond_18c
    :goto_18c
    iput-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeSeries:Lde/telekom/epub/ui/manga/MangaStore$Series;

    .line 590
    iput-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeVolume:Lde/telekom/epub/ui/manga/MangaStore$Volume;

    .line 591
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->updateResumeVisibility()V

    .line 592
    return-void
.end method

.method private confirmDeleteSeries(Lde/telekom/epub/ui/manga/MangaStore$Series;)V
    .registers 6

    .line 833
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->dismissSeriesMenu()V

    .line 834
    if-nez p1, :cond_6

    return-void

    .line 835
    :cond_6
    iget-boolean v0, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->library:Z

    if-eqz v0, :cond_18

    iget-object v0, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 836
    const-string v0, "Remove from library"

    goto :goto_1a

    :cond_15
    const-string v0, "Delete downloaded chapters"

    goto :goto_1a

    :cond_18
    const-string v0, "Delete manga"

    .line 837
    :goto_1a
    iget-boolean v1, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->library:Z

    if-eqz v1, :cond_5e

    .line 838
    iget-object v1, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_42

    .line 839
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Remove \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\" from your library? This cannot be undone."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_79

    .line 841
    :cond_42
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Delete all downloaded chapters of \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\"? The manga stays in your library. This cannot be undone."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_79

    .line 843
    :cond_5e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Delete \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\"? All downloaded files and the cover image will be removed. This cannot be undone."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 845
    :goto_79
    iget-boolean v2, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->library:Z

    if-eqz v2, :cond_88

    iget-object v2, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_88

    const-string v2, "REMOVE"

    goto :goto_8a

    :cond_88
    const-string v2, "DELETE"

    .line 846
    :goto_8a
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 847
    invoke-virtual {v3, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 848
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/manga/MangaActivity$22;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity$22;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;Lde/telekom/epub/ui/manga/MangaStore$Series;)V

    .line 849
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 855
    const-string v0, "CANCEL"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 856
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 857
    new-instance v0, Lde/telekom/epub/ui/manga/MangaActivity$23;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaActivity$23;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 863
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    .line 864
    return-void
.end method

.method private confirmRemoveFromLibrary(Lde/telekom/epub/ui/manga/MangaStore$Series;)V
    .registers 6

    .line 867
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->dismissSeriesMenu()V

    .line 868
    if-eqz p1, :cond_94

    iget-boolean v0, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->library:Z

    if-nez v0, :cond_b

    goto/16 :goto_94

    .line 869
    :cond_b
    iget-object v0, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_6d

    new-instance v0, Ljava/io/File;

    iget-object v2, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaStore;->hasDownloadedChapters(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_22

    goto :goto_6d

    .line 885
    :cond_22
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 886
    const-string v2, "Remove from library"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Remove \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->title:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\" from your library? The library entry and cover will be removed."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 887
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lde/telekom/epub/ui/manga/MangaActivity$25;

    invoke-direct {v2, p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity$25;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;Lde/telekom/epub/ui/manga/MangaStore$Series;)V

    .line 889
    const-string p1, "REMOVE"

    invoke-virtual {v0, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 895
    const-string v0, "CANCEL"

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 896
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 897
    new-instance v0, Lde/telekom/epub/ui/manga/MangaActivity$26;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaActivity$26;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 903
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    .line 904
    return-void

    .line 870
    :cond_6d
    :goto_6d
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 871
    const-string v0, "Cannot remove from library"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 872
    const-string v0, "This manga has downloaded chapters on this device.\n\nDelete all downloaded chapters first, then remove it from the library."

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 874
    const-string v0, "OK"

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 875
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 876
    new-instance v0, Lde/telekom/epub/ui/manga/MangaActivity$24;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaActivity$24;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 882
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    .line 883
    return-void

    .line 868
    :cond_94
    :goto_94
    return-void
.end method

.method private continueVolume(Lde/telekom/epub/ui/manga/MangaStore$Series;)Lde/telekom/epub/ui/manga/MangaStore$Volume;
    .registers 7

    .line 666
    if-eqz p1, :cond_54

    iget-object v0, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_54

    .line 667
    :cond_b
    iget-object v0, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    iget v1, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->lastVolumeIndex:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 668
    iget-object v2, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    .line 669
    iget v2, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    if-lez v2, :cond_2b

    return-object v0

    .line 670
    :cond_2b
    const/4 v0, 0x0

    :goto_2c
    iget-object v2, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_4b

    .line 671
    iget-object v2, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    .line 672
    iget v3, v2, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    if-lez v3, :cond_4a

    iget v3, v2, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    iget v4, v2, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    if-ge v3, v4, :cond_47

    goto :goto_4a

    .line 670
    :cond_47
    add-int/lit8 v0, v0, 0x1

    goto :goto_2c

    .line 672
    :cond_4a
    :goto_4a
    return-object v2

    .line 674
    :cond_4b
    iget-object p1, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    return-object p1

    .line 666
    :cond_54
    :goto_54
    const/4 p1, 0x0

    return-object p1
.end method

.method private deleteSeries(Lde/telekom/epub/ui/manga/MangaStore$Series;)V
    .registers 4

    .line 930
    if-nez p1, :cond_3

    return-void

    .line 931
    :cond_3
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 932
    new-instance v1, Lde/telekom/epub/ui/manga/MangaActivity$28;

    invoke-direct {v1, p0, v0, p1}, Lde/telekom/epub/ui/manga/MangaActivity$28;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)V

    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaStore;->runAsync(Ljava/lang/Runnable;)V

    .line 946
    return-void
.end method

.method private dismissSeriesMenu()V
    .registers 2

    .line 755
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->seriesMenu:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_d

    .line 757
    :try_start_4
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_8

    goto :goto_9

    .line 758
    :catchall_8
    move-exception v0

    :goto_9
    nop

    .line 759
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->seriesMenu:Landroid/widget/PopupWindow;

    .line 761
    :cond_d
    return-void
.end method

.method private emptyShelfBody()Ljava/lang/String;
    .registers 4

    .line 321
    nop

    .line 323
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->online:Z

    const-string v1, "Or copy .cbz, .cbr, .zip, .epub or .pdf files to /storage/sdcard1/manga.\nFolders become series. Loose files become single volumes."

    if-eqz v0, :cond_1b

    .line 324
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Tap the Discover icon at the top to download manga.\n\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 326
    :cond_1b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Connect to Wi-Fi to discover and download manga.\n\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private fitResumeHeight()V
    .registers 3

    .line 542
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->grid:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_24

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeWrap:Landroid/view/View;

    if-eqz v0, :cond_24

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeCard:Landroid/view/View;

    if-nez v1, :cond_d

    goto :goto_24

    .line 543
    :cond_d
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->page:I

    if-nez v1, :cond_23

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_18

    goto :goto_23

    .line 544
    :cond_18
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->grid:Landroid/widget/LinearLayout;

    new-instance v1, Lde/telekom/epub/ui/manga/MangaActivity$13;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaActivity$13;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    .line 577
    return-void

    .line 543
    :cond_23
    :goto_23
    return-void

    .line 542
    :cond_24
    :goto_24
    return-void
.end method

.method private static listSig(Ljava/util/ArrayList;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/manga/MangaStore$Series;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 420
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 421
    const/4 v1, 0x0

    :goto_6
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_52

    .line 422
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/manga/MangaStore$Series;

    .line 423
    iget-object v3, v2, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x3a

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v5, v2, Lde/telekom/epub/ui/manga/MangaStore$Series;->status:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 424
    invoke-virtual {v2}, Lde/telekom/epub/ui/manga/MangaStore$Series;->percent()I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, v2, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 425
    invoke-virtual {v2}, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumeNumber()I

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x3b

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 421
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 427
    :cond_52
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private openResume()V
    .registers 4

    .line 678
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeVolume:Lde/telekom/epub/ui/manga/MangaStore$Volume;

    .line 679
    if-eqz v0, :cond_8

    iget-object v1, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    if-nez v1, :cond_e

    .line 680
    :cond_8
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeSeries:Lde/telekom/epub/ui/manga/MangaStore$Series;

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/MangaActivity;->continueVolume(Lde/telekom/epub/ui/manga/MangaStore$Series;)Lde/telekom/epub/ui/manga/MangaStore$Volume;

    move-result-object v0

    .line 682
    :cond_e
    if-eqz v0, :cond_23

    iget-object v1, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    if-nez v1, :cond_15

    goto :goto_23

    .line 683
    :cond_15
    iget-object v1, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    iget v2, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    if-lez v2, :cond_1e

    iget v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    goto :goto_1f

    :cond_1e
    const/4 v0, 0x1

    :goto_1f
    invoke-static {p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaOpen;->openMangaVolume(Landroid/app/Activity;Ljava/io/File;I)V

    .line 684
    return-void

    .line 682
    :cond_23
    :goto_23
    return-void
.end method

.method private pageCount()I
    .registers 4

    .line 447
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->shown:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x3

    if-gt v0, v2, :cond_b

    return v1

    .line 448
    :cond_b
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->shown:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v2

    add-int/lit8 v0, v0, 0x6

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x6

    add-int/2addr v0, v1

    return v0
.end method

.method private registerStatus()V
    .registers 4

    .line 277
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_5

    return-void

    .line 278
    :cond_5
    new-instance v0, Lde/telekom/epub/ui/manga/MangaActivity$11;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaActivity$11;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 290
    :try_start_c
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 291
    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 292
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 293
    const-string v1, "android.net.wifi.RSSI_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 294
    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 295
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_2a
    .catchall {:try_start_c .. :try_end_2a} :catchall_2b

    .line 298
    goto :goto_44

    .line 296
    :catchall_2b
    move-exception v0

    .line 297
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

    .line 299
    :goto_44
    return-void
.end method

.method private removeFromLibrary(Lde/telekom/epub/ui/manga/MangaStore$Series;)V
    .registers 5

    .line 907
    if-nez p1, :cond_3

    return-void

    .line 908
    :cond_3
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 909
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaStore;->libraryInfoForSeries(Lde/telekom/epub/ui/manga/MangaStore$Series;)Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

    move-result-object v1

    .line 910
    new-instance v2, Lde/telekom/epub/ui/manga/MangaActivity$27;

    invoke-direct {v2, p0, v0, p1, v1}, Lde/telekom/epub/ui/manga/MangaActivity$27;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;)V

    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaStore;->runAsync(Ljava/lang/Runnable;)V

    .line 927
    return-void
.end method

.method private renderPage()Z
    .registers 17

    .line 475
    move-object/from16 v0, p0

    iget-object v1, v0, Lde/telekom/epub/ui/manga/MangaActivity;->grid:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    if-eqz v1, :cond_15e

    iget-object v1, v0, Lde/telekom/epub/ui/manga/MangaActivity;->pageLabel:Landroid/widget/TextView;

    if-nez v1, :cond_d

    goto/16 :goto_15e

    .line 476
    :cond_d
    invoke-direct/range {p0 .. p0}, Lde/telekom/epub/ui/manga/MangaActivity;->pageCount()I

    move-result v1

    .line 477
    iget v3, v0, Lde/telekom/epub/ui/manga/MangaActivity;->page:I

    if-lt v3, v1, :cond_19

    add-int/lit8 v3, v1, -0x1

    iput v3, v0, Lde/telekom/epub/ui/manga/MangaActivity;->page:I

    .line 478
    :cond_19
    iget v3, v0, Lde/telekom/epub/ui/manga/MangaActivity;->page:I

    if-gez v3, :cond_1f

    iput v2, v0, Lde/telekom/epub/ui/manga/MangaActivity;->page:I

    .line 479
    :cond_1f
    iget-object v3, v0, Lde/telekom/epub/ui/manga/MangaActivity;->pageLabel:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget v5, v0, Lde/telekom/epub/ui/manga/MangaActivity;->page:I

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

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 480
    iget-object v3, v0, Lde/telekom/epub/ui/manga/MangaActivity;->prevButton:Landroid/view/View;

    iget v4, v0, Lde/telekom/epub/ui/manga/MangaActivity;->page:I

    if-lez v4, :cond_47

    const/4 v4, 0x1

    goto :goto_48

    :cond_47
    const/4 v4, 0x0

    :goto_48
    invoke-static {v3, v4}, Lde/telekom/epub/ui/manga/MangaUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 481
    iget-object v3, v0, Lde/telekom/epub/ui/manga/MangaActivity;->nextButton:Landroid/view/View;

    iget v4, v0, Lde/telekom/epub/ui/manga/MangaActivity;->page:I

    sub-int/2addr v1, v6

    if-ge v4, v1, :cond_54

    const/4 v1, 0x1

    goto :goto_55

    :cond_54
    const/4 v1, 0x0

    :goto_55
    invoke-static {v3, v1}, Lde/telekom/epub/ui/manga/MangaUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 482
    invoke-direct/range {p0 .. p0}, Lde/telekom/epub/ui/manga/MangaActivity;->updateResumeVisibility()V

    .line 484
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, v0, Lde/telekom/epub/ui/manga/MangaActivity;->page:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "|"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, v0, Lde/telekom/epub/ui/manga/MangaActivity;->shown:Ljava/util/ArrayList;

    invoke-static {v3}, Lde/telekom/epub/ui/manga/MangaActivity;->listSig(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 485
    iget-object v3, v0, Lde/telekom/epub/ui/manga/MangaActivity;->lastRenderSig:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_83

    return v2

    .line 486
    :cond_83
    iput-object v1, v0, Lde/telekom/epub/ui/manga/MangaActivity;->lastRenderSig:Ljava/lang/String;

    .line 487
    invoke-direct/range {p0 .. p0}, Lde/telekom/epub/ui/manga/MangaActivity;->dismissSeriesMenu()V

    .line 488
    iget-object v1, v0, Lde/telekom/epub/ui/manga/MangaActivity;->grid:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 489
    iget-object v1, v0, Lde/telekom/epub/ui/manga/MangaActivity;->all:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_9f

    .line 490
    const-string v1, "NO MANGA YET"

    invoke-direct/range {p0 .. p0}, Lde/telekom/epub/ui/manga/MangaActivity;->emptyShelfBody()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/ui/manga/MangaActivity;->showEmpty(Ljava/lang/String;Ljava/lang/String;)V

    .line 491
    return v6

    .line 493
    :cond_9f
    iget-object v1, v0, Lde/telekom/epub/ui/manga/MangaActivity;->shown:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_af

    .line 494
    const-string v1, "NO SERIES HERE"

    const-string v2, "No manga in this filter."

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/ui/manga/MangaActivity;->showEmpty(Ljava/lang/String;Ljava/lang/String;)V

    .line 495
    return v6

    .line 497
    :cond_af
    iget-object v1, v0, Lde/telekom/epub/ui/manga/MangaActivity;->emptyBox:Landroid/view/View;

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 498
    iget-object v1, v0, Lde/telekom/epub/ui/manga/MangaActivity;->grid:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 500
    const-string v1, "manga_card_item"

    const-string v3, "layout"

    invoke-static {v0, v1, v3}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 501
    if-nez v1, :cond_c6

    return v6

    .line 502
    :cond_c6
    invoke-static/range {p0 .. p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    .line 503
    iget v4, v0, Lde/telekom/epub/ui/manga/MangaActivity;->page:I

    const/4 v5, 0x3

    if-nez v4, :cond_d1

    const/4 v7, 0x0

    goto :goto_d6

    :cond_d1
    add-int/lit8 v7, v4, -0x1

    mul-int/lit8 v7, v7, 0x6

    add-int/2addr v7, v5

    .line 504
    :goto_d6
    const/4 v8, 0x2

    if-nez v4, :cond_db

    const/4 v4, 0x1

    goto :goto_dc

    :cond_db
    const/4 v4, 0x2

    .line 505
    :goto_dc
    const/high16 v9, 0x40c00000    # 6.0f

    invoke-static {v0, v9}, Lde/telekom/epub/ui/manga/MangaUi;->px(Landroid/content/Context;F)I

    move-result v10

    .line 506
    div-int/2addr v10, v8

    .line 507
    const/4 v11, 0x0

    :goto_e4
    if-ge v11, v4, :cond_15a

    .line 508
    if-lez v11, :cond_f4

    mul-int/lit8 v12, v11, 0x3

    add-int/2addr v12, v7

    iget-object v13, v0, Lde/telekom/epub/ui/manga/MangaActivity;->shown:Ljava/util/ArrayList;

    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v13

    if-lt v12, v13, :cond_f4

    goto :goto_15a

    .line 509
    :cond_f4
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 510
    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 511
    const/high16 v13, 0x40400000    # 3.0f

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setWeightSum(F)V

    .line 512
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x1

    const/4 v15, -0x2

    invoke-direct {v13, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 514
    if-lez v11, :cond_110

    invoke-static {v0, v9}, Lde/telekom/epub/ui/manga/MangaUi;->px(Landroid/content/Context;F)I

    move-result v14

    iput v14, v13, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 515
    :cond_110
    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 516
    const/4 v13, 0x0

    :goto_114
    if-ge v13, v5, :cond_14f

    .line 517
    mul-int/lit8 v14, v11, 0x3

    add-int/2addr v14, v7

    add-int/2addr v14, v13

    .line 519
    iget-object v5, v0, Lde/telekom/epub/ui/manga/MangaActivity;->shown:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v14, v5, :cond_132

    .line 520
    invoke-virtual {v3, v1, v12, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v5

    .line 521
    iget-object v9, v0, Lde/telekom/epub/ui/manga/MangaActivity;->shown:Ljava/util/ArrayList;

    invoke-virtual {v9, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lde/telekom/epub/ui/manga/MangaStore$Series;

    invoke-direct {v0, v5, v9}, Lde/telekom/epub/ui/manga/MangaActivity;->bindCard(Landroid/view/View;Lde/telekom/epub/ui/manga/MangaStore$Series;)V

    goto :goto_137

    .line 523
    :cond_132
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 525
    :goto_137
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v9, v2, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 527
    if-lez v13, :cond_142

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 528
    :cond_142
    if-ge v13, v8, :cond_146

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 529
    :cond_146
    invoke-virtual {v12, v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 516
    add-int/lit8 v13, v13, 0x1

    const/4 v5, 0x3

    const/high16 v9, 0x40c00000    # 6.0f

    goto :goto_114

    .line 531
    :cond_14f
    iget-object v5, v0, Lde/telekom/epub/ui/manga/MangaActivity;->grid:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 507
    add-int/lit8 v11, v11, 0x1

    const/4 v5, 0x3

    const/high16 v9, 0x40c00000    # 6.0f

    goto :goto_e4

    .line 533
    :cond_15a
    :goto_15a
    invoke-direct/range {p0 .. p0}, Lde/telekom/epub/ui/manga/MangaActivity;->fitResumeHeight()V

    .line 534
    return v6

    .line 475
    :cond_15e
    :goto_15e
    return v2
.end method

.method private scan()V
    .registers 4

    .line 395
    invoke-static {}, Lde/telekom/epub/ui/manga/MangaStore;->ensureRoot()Z

    .line 396
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->scanGen:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->scanGen:I

    .line 397
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 398
    new-instance v2, Lde/telekom/epub/ui/manga/MangaActivity$12;

    invoke-direct {v2, p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaActivity$12;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;Landroid/content/Context;I)V

    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaStore;->runAsync(Ljava/lang/Runnable;)V

    .line 417
    return-void
.end method

.method private scheduleCoverRefresh()V
    .registers 5

    .line 390
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->coverRefresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 391
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->coverRefresh:Ljava/lang/Runnable;

    const-wide/16 v2, 0x96

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 392
    return-void
.end method

.method private setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V
    .registers 4

    .line 370
    const-string v0, "drawable"

    invoke-static {p0, p2, v0}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 371
    if-eqz p2, :cond_b

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 372
    :cond_b
    return-void
.end method

.method private showEmpty(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 468
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->grid:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 469
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->emptyBox:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 470
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->emptyTitle:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 471
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->emptyBody:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 472
    return-void
.end method

.method private showSeriesMenu(Lde/telekom/epub/ui/manga/MangaStore$Series;Landroid/view/View;)V
    .registers 9

    .line 764
    const-string v0, "TOLINO_MANGA"

    if-eqz p1, :cond_ee

    if-nez p2, :cond_8

    goto/16 :goto_ee

    .line 765
    :cond_8
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->dismissSeriesMenu()V

    .line 766
    const-string v1, "dialog_manga_series_menu"

    const-string v2, "layout"

    invoke-static {p0, v1, v2}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 767
    if-nez v1, :cond_16

    return-void

    .line 770
    :cond_16
    :try_start_16
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1
    :try_end_1f
    .catchall {:try_start_16 .. :try_end_1f} :catchall_d6

    .line 774
    nop

    .line 775
    nop

    .line 776
    const-string v2, "manga_series_menu_delete"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    .line 775
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 777
    nop

    .line 778
    const-string v3, "manga_series_menu_remove_library"

    invoke-static {p0, v3}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    .line 777
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 779
    const/4 v4, 0x0

    if-eqz v3, :cond_52

    .line 780
    iget-boolean v5, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->library:Z

    if-eqz v5, :cond_4d

    .line 781
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 782
    new-instance v5, Lde/telekom/epub/ui/manga/MangaActivity$18;

    invoke-direct {v5, p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity$18;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;Lde/telekom/epub/ui/manga/MangaStore$Series;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_52

    .line 790
    :cond_4d
    const/16 v5, 0x8

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 793
    :cond_52
    :goto_52
    if-eqz v2, :cond_70

    .line 794
    iget-boolean v3, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->library:Z

    if-eqz v3, :cond_63

    iget-object v3, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_63

    .line 795
    const-string v3, "DELETE DOWNLOADED"

    goto :goto_65

    :cond_63
    const-string v3, "DELETE MANGA"

    .line 794
    :goto_65
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 796
    new-instance v3, Lde/telekom/epub/ui/manga/MangaActivity$19;

    invoke-direct {v3, p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity$19;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;Lde/telekom/epub/ui/manga/MangaStore$Series;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 803
    :cond_70
    new-instance p1, Landroid/widget/PopupWindow;

    .line 804
    const/high16 v2, 0x43820000    # 260.0f

    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->px(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, -0x2

    invoke-direct {p1, v1, v2, v3}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;II)V

    .line 805
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v4}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v1}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 806
    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 807
    invoke-virtual {p1, v1}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    .line 808
    invoke-virtual {p1, v1}, Landroid/widget/PopupWindow;->setTouchable(Z)V

    .line 809
    new-instance v1, Lde/telekom/epub/ui/manga/MangaActivity$20;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity$20;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;Landroid/widget/PopupWindow;)V

    invoke-virtual {p1, v1}, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    .line 816
    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    add-int/lit8 v1, v1, -0xa

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 818
    const/high16 v2, 0x40000000    # 2.0f

    :try_start_a7
    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->px(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p1, p2, v1, v2}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;II)V
    :try_end_ae
    .catchall {:try_start_a7 .. :try_end_ae} :catchall_be

    .line 822
    nop

    .line 823
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->seriesMenu:Landroid/widget/PopupWindow;

    .line 824
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->rootView:Landroid/view/View;

    if-eqz p1, :cond_bd

    new-instance p2, Lde/telekom/epub/ui/manga/MangaActivity$21;

    invoke-direct {p2, p0}, Lde/telekom/epub/ui/manga/MangaActivity$21;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 830
    :cond_bd
    return-void

    .line 819
    :catchall_be
    move-exception p1

    .line 820
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "series menu show failed: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 821
    return-void

    .line 771
    :catchall_d6
    move-exception p1

    .line 772
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "series menu inflate failed: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 773
    return-void

    .line 764
    :cond_ee
    :goto_ee
    return-void
.end method

.method private turn(I)V
    .registers 4

    .line 458
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->pageCount()I

    move-result v0

    .line 459
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->page:I

    add-int/2addr v1, p1

    .line 460
    if-ltz v1, :cond_25

    if-lt v1, v0, :cond_c

    goto :goto_25

    .line 461
    :cond_c
    iput v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->page:I

    .line 462
    iget p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->turns:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->turns:I

    .line 463
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->renderPage()Z

    .line 464
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->rootView:Landroid/view/View;

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->turns:I

    rem-int/lit8 v1, v1, 0x4

    if-nez v1, :cond_20

    goto :goto_21

    :cond_20
    const/4 v0, 0x0

    :goto_21
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 465
    return-void

    .line 460
    :cond_25
    :goto_25
    return-void
.end method

.method private updateBatteryIcon()V
    .registers 7

    .line 349
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->batteryIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 350
    :cond_5
    const-string v0, "head_battery_full"

    .line 352
    :try_start_7
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Lde/telekom/epub/ui/manga/MangaActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v1

    .line 353
    if-eqz v1, :cond_53

    .line 354
    const-string v2, "status"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 355
    const-string v4, "level"

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 356
    const-string v4, "scale"

    const/16 v5, 0x64

    invoke-virtual {v1, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 357
    if-gtz v1, :cond_2e

    const/16 v1, 0x64

    .line 358
    :cond_2e
    mul-int/lit8 v3, v3, 0x64

    div-int/2addr v3, v1

    .line 359
    const/4 v1, 0x2

    if-ne v2, v1, :cond_37

    const-string v0, "head_battery_charging"

    goto :goto_53

    .line 360
    :cond_37
    const/4 v1, 0x5

    if-gt v3, v1, :cond_3d

    const-string v0, "head_battery_empty"

    goto :goto_53

    .line 361
    :cond_3d
    const/16 v1, 0x14

    if-gt v3, v1, :cond_44

    const-string v0, "head_battery_low"

    goto :goto_53

    .line 362
    :cond_44
    const/16 v1, 0x32

    if-gt v3, v1, :cond_4b

    const-string v0, "head_battery_medium1"

    goto :goto_53

    .line 363
    :cond_4b
    const/16 v1, 0x5a

    if-gt v3, v1, :cond_53

    const-string v0, "head_battery_medium2"
    :try_end_51
    .catchall {:try_start_7 .. :try_end_51} :catchall_52

    goto :goto_53

    .line 365
    :catchall_52
    move-exception v1

    :cond_53
    :goto_53
    nop

    .line 366
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->batteryIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaActivity;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 367
    return-void
.end method

.method private updateResumeVisibility()V
    .registers 4

    .line 452
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeWrap:Landroid/view/View;

    if-nez v0, :cond_5

    return-void

    .line 453
    :cond_5
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->page:I

    const/4 v2, 0x0

    if-nez v1, :cond_14

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeSeries:Lde/telekom/epub/ui/manga/MangaStore$Series;

    if-eqz v1, :cond_14

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeVolume:Lde/telekom/epub/ui/manga/MangaStore$Volume;

    if-eqz v1, :cond_14

    const/4 v1, 0x1

    goto :goto_15

    :cond_14
    const/4 v1, 0x0

    .line 454
    :goto_15
    if-eqz v1, :cond_18

    goto :goto_1a

    :cond_18
    const/16 v2, 0x8

    :goto_1a
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 455
    return-void
.end method

.method private updateStatusIcons()V
    .registers 1

    .line 302
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->updateWifiIcon()V

    .line 303
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->updateBatteryIcon()V

    .line 304
    return-void
.end method

.method private updateWifiIcon()V
    .registers 5

    .line 330
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->wifiIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 331
    :cond_5
    const-string v0, "head_wifi_disconnected"

    .line 333
    :try_start_7
    const-string v1, "wifi"

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/manga/MangaActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    .line 334
    if-eqz v1, :cond_41

    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v2

    if-eqz v2, :cond_41

    .line 335
    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    .line 336
    if-eqz v1, :cond_41

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_41

    .line 337
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v1

    .line 338
    const/16 v2, -0x3c

    if-lt v1, v2, :cond_2f

    const-string v0, "head_wifi_full"

    goto :goto_41

    .line 339
    :cond_2f
    const/16 v2, -0x46

    if-lt v1, v2, :cond_36

    const-string v0, "head_wifi_high"

    goto :goto_41

    .line 340
    :cond_36
    const/16 v2, -0x50

    if-lt v1, v2, :cond_3d

    const-string v0, "head_wifi_low"

    goto :goto_41

    .line 341
    :cond_3d
    const-string v0, "head_wifi_zero"
    :try_end_3f
    .catchall {:try_start_7 .. :try_end_3f} :catchall_40

    goto :goto_41

    .line 344
    :catchall_40
    move-exception v1

    :cond_41
    :goto_41
    nop

    .line 345
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->wifiIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaActivity;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 346
    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 3

    .line 376
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->swipe:Lde/telekom/epub/ui/manga/MangaSwipe;

    if-eqz v0, :cond_c

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/manga/MangaSwipe;->handle(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 p1, 0x1

    return p1

    .line 377
    :cond_c
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 6

    .line 96
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 97
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/ui/manga/AniListStore;->init(Landroid/content/Context;)V

    .line 98
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->readToken()Ljava/lang/String;

    .line 99
    const-string p1, "activity_manga_shelf"

    const-string v0, "layout"

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 100
    if-nez p1, :cond_22

    .line 101
    const-string p1, "TOLINO_MANGA"

    const-string v0, "activity_manga_shelf layout missing"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->finish()V

    .line 103
    return-void

    .line 105
    :cond_22
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->setContentView(I)V

    .line 106
    new-instance p1, Lde/telekom/epub/ui/manga/MangaSwipe;

    new-instance v0, Lde/telekom/epub/ui/manga/MangaActivity$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaActivity$2;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;)V

    invoke-direct {p1, p0, v0}, Lde/telekom/epub/ui/manga/MangaSwipe;-><init>(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaSwipe$Listener;)V

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->swipe:Lde/telekom/epub/ui/manga/MangaSwipe;

    .line 113
    const-string p1, "manga_shelf_root"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->rootView:Landroid/view/View;

    .line 114
    const-string p1, "manga_shelf_grid"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->grid:Landroid/widget/LinearLayout;

    .line 115
    const-string p1, "manga_shelf_empty"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->emptyBox:Landroid/view/View;

    .line 116
    const-string p1, "manga_shelf_empty_title"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->emptyTitle:Landroid/widget/TextView;

    .line 117
    const-string p1, "manga_shelf_empty_body"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->emptyBody:Landroid/widget/TextView;

    .line 118
    const-string p1, "manga_shelf_prev"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->prevButton:Landroid/view/View;

    .line 119
    const-string p1, "manga_shelf_next"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->nextButton:Landroid/view/View;

    .line 120
    const-string p1, "manga_shelf_page"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->pageLabel:Landroid/widget/TextView;

    .line 121
    const-string p1, "manga_shelf_wifi"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->wifiIcon:Landroid/widget/ImageView;

    .line 122
    const-string p1, "manga_shelf_battery"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->batteryIcon:Landroid/widget/ImageView;

    .line 123
    const-string p1, "manga_resume_wrap"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeWrap:Landroid/view/View;

    .line 124
    const-string p1, "manga_resume_title"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeTitle:Landroid/widget/TextView;

    .line 125
    const-string p1, "manga_resume_sub"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeSub:Landroid/widget/TextView;

    .line 126
    const-string p1, "manga_resume_info"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeInfo:Landroid/widget/TextView;

    .line 127
    const-string p1, "manga_resume_state"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeState:Landroid/widget/TextView;

    .line 128
    const-string p1, "manga_resume_storage"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeStorage:Landroid/widget/TextView;

    .line 129
    const-string p1, "manga_resume_format"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeFormat:Landroid/widget/TextView;

    .line 130
    const-string p1, "manga_resume_footer"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeFooter:Landroid/widget/TextView;

    .line 131
    const-string p1, "manga_resume_placeholder"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumePlaceholder:Landroid/widget/TextView;

    .line 132
    const-string p1, "manga_resume_cover"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeCover:Landroid/widget/ImageView;

    .line 133
    const-string p1, "manga_resume_progress"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ProgressBar;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeProgress:Landroid/widget/ProgressBar;

    .line 134
    const-string p1, "manga_resume_card"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeCard:Landroid/view/View;

    .line 135
    const-string p1, "manga_resume_cover_box"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeCoverBox:Landroid/view/View;

    .line 136
    const-string p1, "manga_resume_button"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 137
    new-instance v0, Lde/telekom/epub/ui/manga/MangaActivity$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaActivity$3;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;)V

    .line 143
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->resumeCard:Landroid/view/View;

    if-eqz v1, :cond_17b

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 144
    :cond_17b
    if-eqz p1, :cond_180

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 146
    :cond_180
    const-string p1, "manga_shelf_back"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 147
    if-eqz p1, :cond_194

    .line 148
    new-instance v0, Lde/telekom/epub/ui/manga/MangaActivity$4;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaActivity$4;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 155
    :cond_194
    const-string p1, "manga_shelf_discover"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->discoverButton:Landroid/view/View;

    .line 156
    if-eqz p1, :cond_1aa

    .line 157
    new-instance v0, Lde/telekom/epub/ui/manga/MangaActivity$5;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaActivity$5;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 172
    :cond_1aa
    const-string p1, "manga_shelf_settings"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 173
    if-eqz p1, :cond_1be

    .line 174
    new-instance v0, Lde/telekom/epub/ui/manga/MangaActivity$6;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaActivity$6;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 182
    :cond_1be
    nop

    .line 183
    const-string p1, "manga_filter_all"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    .line 184
    const-string v0, "manga_filter_reading"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 185
    const-string v1, "manga_filter_unread"

    invoke-static {p0, v1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    .line 186
    const-string v2, "manga_filter_finished"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    filled-new-array {p1, v0, v1, v2}, [I

    move-result-object p1

    .line 188
    nop

    .line 189
    const-string v0, "manga_filter_all_label"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 190
    const-string v1, "manga_filter_reading_label"

    invoke-static {p0, v1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    .line 191
    const-string v2, "manga_filter_unread_label"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    .line 192
    const-string v3, "manga_filter_finished_label"

    invoke-static {p0, v3}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    filled-new-array {v0, v1, v2, v3}, [I

    move-result-object v0

    .line 194
    const/4 v1, 0x0

    :goto_1f9
    const/4 v2, 0x4

    if-ge v1, v2, :cond_224

    .line 195
    nop

    .line 196
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaActivity;->filterHits:[Landroid/view/View;

    aget v3, p1, v1

    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    aput-object v3, v2, v1

    .line 197
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaActivity;->filterLabels:[Landroid/widget/TextView;

    aget v3, v0, v1

    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/manga/MangaActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    aput-object v3, v2, v1

    .line 198
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaActivity;->filterHits:[Landroid/view/View;

    aget-object v2, v2, v1

    if-eqz v2, :cond_221

    .line 199
    new-instance v3, Lde/telekom/epub/ui/manga/MangaActivity$7;

    invoke-direct {v3, p0, v1}, Lde/telekom/epub/ui/manga/MangaActivity$7;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;I)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 194
    :cond_221
    add-int/lit8 v1, v1, 0x1

    goto :goto_1f9

    .line 213
    :cond_224
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->prevButton:Landroid/view/View;

    if-eqz p1, :cond_230

    .line 214
    new-instance v0, Lde/telekom/epub/ui/manga/MangaActivity$8;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaActivity$8;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 221
    :cond_230
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->nextButton:Landroid/view/View;

    if-eqz p1, :cond_23c

    .line 222
    new-instance v0, Lde/telekom/epub/ui/manga/MangaActivity$9;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaActivity$9;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 229
    :cond_23c
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->applyFilter()Z

    .line 230
    return-void
.end method

.method protected onDestroy()V
    .registers 3

    .line 382
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->destroyed:Z

    .line 383
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->coverRefresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 384
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->dismissSeriesMenu()V

    .line 385
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 386
    return-void
.end method

.method protected onPause()V
    .registers 3

    .line 253
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 254
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->dismissSeriesMenu()V

    .line 255
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->onlineListener:Lde/telekom/epub/ui/manga/MangaOnline$Listener;

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    .line 256
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaOnline;->unregister(Lde/telekom/epub/ui/manga/MangaOnline$Listener;)V

    .line 257
    iput-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->onlineListener:Lde/telekom/epub/ui/manga/MangaOnline$Listener;

    .line 259
    :cond_10
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_1c

    .line 261
    :try_start_14
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/manga/MangaActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_17
    .catchall {:try_start_14 .. :try_end_17} :catchall_18

    goto :goto_19

    .line 262
    :catchall_18
    move-exception v0

    :goto_19
    nop

    .line 263
    iput-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 265
    :cond_1c
    return-void
.end method

.method protected onResume()V
    .registers 3

    .line 234
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 235
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->applyLightButton()V

    .line 236
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->registerStatus()V

    .line 237
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->onlineListener:Lde/telekom/epub/ui/manga/MangaOnline$Listener;

    if-nez v0, :cond_1d

    .line 238
    new-instance v0, Lde/telekom/epub/ui/manga/MangaActivity$10;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaActivity$10;-><init>(Lde/telekom/epub/ui/manga/MangaActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity;->onlineListener:Lde/telekom/epub/ui/manga/MangaOnline$Listener;

    .line 244
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity;->onlineListener:Lde/telekom/epub/ui/manga/MangaOnline$Listener;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaOnline;->register(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaOnline$Listener;)V

    .line 246
    :cond_1d
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->updateStatusIcons()V

    .line 247
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListSync;->flushQueueAsync(Landroid/content/Context;)V

    .line 248
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaActivity;->scan()V

    .line 249
    return-void
.end method
