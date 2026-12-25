.class public final Lde/telekom/epub/ui/manga/MangaSettingsActivity;
.super Landroid/app/Activity;
.source "MangaSettingsActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;
    }
.end annotation


# static fields
.field private static final ANILIST_TAG:Ljava/lang/String; = "TOLINO_ANILIST"

.field private static final REFRESH_EVERY_TURNS:I = 0x4

.field private static final SOURCES_PAGE_SIZE:I = 0x7

.field private static final TAB_SETTINGS:I = 0x0

.field private static final TAB_SOURCES:I = 0x1

.field private static final TAG:Ljava/lang/String; = "TOLINO_RAKU"


# instance fields
.field private accountCheckGen:I

.field private accountChecking:Z

.field private accountNotice:Ljava/lang/String;

.field private actionBusy:Z

.field private anilistCheckButton:Landroid/widget/TextView;

.field private anilistConnectButton:Landroid/widget/TextView;

.field private anilistDesc:Landroid/widget/TextView;

.field private anilistDisconnectButton:Landroid/widget/TextView;

.field private anilistStatus:Landroid/widget/TextView;

.field private autoDeleteButton:Landroid/widget/CompoundButton;

.field private autoDeleteDesc:Landroid/widget/TextView;

.field private batteryIcon:Landroid/widget/ImageView;

.field private bottomBar:Landroid/view/View;

.field private bridgeConnecting:Z

.field private bridgeGen:I

.field private bridgeReady:Z

.field private cacheCleared:Z

.field private cacheDesc:Landroid/widget/TextView;

.field private clearCacheButton:Landroid/widget/TextView;

.field private destroyed:Z

.field private discoverButton:Landroid/view/View;

.field private final handler:Landroid/os/Handler;

.field private helperActionButton:Landroid/widget/TextView;

.field private helperBusy:Z

.field private helperGen:I

.field private helperStatus:Landroid/widget/TextView;

.field private keepBridge:Z

.field private languages:Lorg/json/JSONArray;

.field private listView:Landroid/widget/LinearLayout;

.field private loadingSources:Z

.field private nextButton:Landroid/view/View;

.field private onlineListener:Lde/telekom/epub/ui/manga/MangaOnline$Listener;

.field private openingDiscover:Z

.field private page:I

.field private pageLabel:Landroid/widget/TextView;

.field private panelSettings:Landroid/view/View;

.field private panelSources:Landroid/view/View;

.field private prevButton:Landroid/view/View;

.field private rootView:Landroid/view/View;

.field private sleepCoverButton:Landroid/widget/CompoundButton;

.field private sleepCoverDesc:Landroid/widget/TextView;

.field private sourceGen:I

.field private final sourceItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;",
            ">;"
        }
    .end annotation
.end field

.field private statusReceiver:Landroid/content/BroadcastReceiver;

.field private statusView:Landroid/widget/TextView;

.field private swipe:Lde/telekom/epub/ui/manga/MangaSwipe;

.field private tabIndex:I

.field private tabSettingsLabel:Landroid/widget/TextView;

.field private tabSources:Landroid/view/View;

.field private tabSourcesLabel:Landroid/widget/TextView;

.field private turns:I

.field private updatingSettings:Z

.field private wifiIcon:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 38
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 58
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->handler:Landroid/os/Handler;

    .line 91
    const-string v0, ""

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountNotice:Ljava/lang/String;

    .line 92
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountChecking:Z

    .line 93
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountCheckGen:I

    .line 94
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->cacheCleared:Z

    .line 95
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->updatingSettings:Z

    .line 96
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->keepBridge:Z

    .line 97
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->openingDiscover:Z

    .line 98
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperBusy:Z

    .line 99
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperGen:I

    .line 101
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->sourceItems:Ljava/util/ArrayList;

    .line 103
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->tabIndex:I

    .line 104
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->page:I

    .line 105
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->turns:I

    .line 106
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->bridgeGen:I

    .line 107
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->sourceGen:I

    .line 108
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->destroyed:Z

    .line 109
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->bridgeReady:Z

    .line 110
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->bridgeConnecting:Z

    .line 111
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->loadingSources:Z

    .line 112
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->actionBusy:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)I
    .registers 1

    .line 38
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->tabIndex:I

    return p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/manga/MangaSettingsActivity;I)V
    .registers 2

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->turn(I)V

    return-void
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->renderAniListBanner()V

    return-void
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Z
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->alive()Z

    move-result p0

    return p0
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->refreshRoot()V

    return-void
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->verifyAniListAccount()V

    return-void
.end method

.method static synthetic access$1400(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->onHelperAction()V

    return-void
.end method

.method static synthetic access$1500(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->updateStatusIcons()V

    return-void
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->destroyed:Z

    return p0
.end method

.method static synthetic access$1700(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Landroid/os/Handler;
    .registers 1

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1800(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)I
    .registers 1

    .line 38
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperGen:I

    return p0
.end method

.method static synthetic access$1900(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Ljava/lang/String;)V
    .registers 2

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->startHelperDownload(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->openDiscover()V

    return-void
.end method

.method static synthetic access$2002(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Z)Z
    .registers 2

    .line 38
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperBusy:Z

    return p1
.end method

.method static synthetic access$2100(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->updateHelperStatus()V

    return-void
.end method

.method static synthetic access$2200(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Landroid/widget/TextView;
    .registers 1

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperStatus:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$2300(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Landroid/widget/TextView;
    .registers 1

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperActionButton:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$2400(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Z)V
    .registers 2

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->applyOnlineState(Z)V

    return-void
.end method

.method static synthetic access$2500(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)I
    .registers 1

    .line 38
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->bridgeGen:I

    return p0
.end method

.method static synthetic access$2600(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Ljava/util/ArrayList;
    .registers 1

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->sourceItems:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$2700(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Ljava/lang/String;)V
    .registers 2

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->showStatus(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2802(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Z)Z
    .registers 2

    .line 38
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->bridgeConnecting:Z

    return p1
.end method

.method static synthetic access$2902(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Z)Z
    .registers 2

    .line 38
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->bridgeReady:Z

    return p1
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/manga/MangaSettingsActivity;I)V
    .registers 2

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->selectTab(I)V

    return-void
.end method

.method static synthetic access$3000(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->actionBusy:Z

    return p0
.end method

.method static synthetic access$3002(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Z)Z
    .registers 2

    .line 38
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->actionBusy:Z

    return p1
.end method

.method static synthetic access$3100(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->loadSources()V

    return-void
.end method

.method static synthetic access$3202(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Z)Z
    .registers 2

    .line 38
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->loadingSources:Z

    return p1
.end method

.method static synthetic access$3300(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)I
    .registers 1

    .line 38
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->sourceGen:I

    return p0
.end method

.method static synthetic access$3402(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Lorg/json/JSONArray;)Lorg/json/JSONArray;
    .registers 2

    .line 38
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->languages:Lorg/json/JSONArray;

    return-object p1
.end method

.method static synthetic access$3500(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Lorg/json/JSONObject;Lorg/json/JSONArray;)Z
    .registers 3

    .line 38
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->sourceMatches(Lorg/json/JSONObject;Lorg/json/JSONArray;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$3600(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->renderSources()V

    return-void
.end method

.method static synthetic access$3700(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;)V
    .registers 2

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->onSourceClick(Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;)V

    return-void
.end method

.method static synthetic access$3800(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 38
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->doUninstall(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3900(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Lorg/json/JSONArray;Lorg/json/JSONArray;)Lorg/json/JSONArray;
    .registers 3

    .line 38
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->pickLanguages(Lorg/json/JSONArray;Lorg/json/JSONArray;)Lorg/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->updatingSettings:Z

    return p0
.end method

.method static synthetic access$4000(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 38
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->showErrorDialog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->updateSettingsUi()V

    return-void
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->clearCoverCache()V

    return-void
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)I
    .registers 1

    .line 38
    iget p0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountCheckGen:I

    return p0
.end method

.method static synthetic access$708(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)I
    .registers 3

    .line 38
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountCheckGen:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountCheckGen:I

    return v0
.end method

.method static synthetic access$802(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Z)Z
    .registers 2

    .line 38
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountChecking:Z

    return p1
.end method

.method static synthetic access$902(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 38
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountNotice:Ljava/lang/String;

    return-object p1
.end method

.method private addRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .registers 10

    .line 1074
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->listView:Landroid/widget/LinearLayout;

    if-nez v0, :cond_5

    return-void

    .line 1075
    :cond_5
    const-string v0, "manga_volume_row"

    const-string v1, "layout"

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1076
    if-nez v0, :cond_10

    return-void

    .line 1077
    :cond_10
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->listView:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 1078
    const-string v1, "manga_row_title"

    invoke-static {p0, v1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 1079
    const-string v2, "manga_row_tag"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 1080
    const-string v4, "manga_row_progress"

    invoke-static {p0, v4}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 1081
    if-eqz v1, :cond_44

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1082
    :cond_44
    if-eqz v2, :cond_5b

    .line 1083
    if-eqz p2, :cond_56

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_4f

    goto :goto_56

    .line 1086
    :cond_4f
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1087
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_5b

    .line 1084
    :cond_56
    :goto_56
    const/16 p1, 0x8

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1090
    :cond_5b
    :goto_5b
    if-eqz v4, :cond_64

    if-nez p3, :cond_61

    const-string p3, ""

    :cond_61
    invoke-virtual {v4, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1091
    :cond_64
    invoke-virtual {v0, p4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1092
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->listView:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1093
    return-void
.end method

.method private alive()Z
    .registers 2

    .line 409
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->destroyed:Z

    if-nez v0, :cond_c

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method private applyLightButton()V
    .registers 7

    .line 434
    :try_start_0
    const-string v0, "de.telekom.epub.ui.activities.LightButton"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 435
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

    .line 438
    goto :goto_36

    .line 436
    :catchall_1d
    move-exception v0

    .line 437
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

    .line 439
    :goto_36
    return-void
.end method

.method private applyOnlineState(Z)V
    .registers 6

    .line 784
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->destroyed:Z

    if-eqz v0, :cond_5

    return-void

    .line 785
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->discoverButton:Landroid/view/View;

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_1f

    .line 786
    if-eqz p1, :cond_10

    const/4 v3, 0x0

    goto :goto_12

    :cond_10
    const/16 v3, 0x8

    :goto_12
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 787
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->discoverButton:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setClickable(Z)V

    .line 788
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->discoverButton:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    .line 790
    :cond_1f
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->tabSources:Landroid/view/View;

    if-eqz v0, :cond_33

    .line 791
    if-eqz p1, :cond_26

    const/4 v1, 0x0

    :cond_26
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 792
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->tabSources:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setClickable(Z)V

    .line 793
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->tabSources:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    .line 795
    :cond_33
    if-nez p1, :cond_3e

    iget p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->tabIndex:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_3e

    .line 796
    invoke-direct {p0, v2}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->selectTab(I)V

    .line 797
    return-void

    .line 799
    :cond_3e
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->refreshRoot()V

    .line 800
    return-void
.end method

.method private clearCoverCache()V
    .registers 6

    .line 621
    nop

    .line 623
    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->getCacheDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "manga_covers"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 624
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 625
    const/4 v2, 0x1

    if-eqz v1, :cond_30

    .line 626
    const/4 v3, 0x0

    :goto_15
    array-length v4, v1

    if-ge v3, v4, :cond_2e

    .line 627
    aget-object v4, v1, v3

    if-eqz v4, :cond_2b

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_2b

    aget-object v4, v1, v3

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    move-result v4
    :try_end_28
    .catchall {:try_start_2 .. :try_end_28} :catchall_32

    if-nez v4, :cond_2b

    const/4 v2, 0x0

    .line 626
    :cond_2b
    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    :cond_2e
    move v0, v2

    goto :goto_31

    .line 625
    :cond_30
    const/4 v0, 0x1

    .line 633
    :goto_31
    goto :goto_4c

    .line 630
    :catchall_32
    move-exception v1

    .line 631
    nop

    .line 632
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "clear cover cache failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TOLINO_RAKU"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 634
    :goto_4c
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->cacheCleared:Z

    .line 635
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->updateSettingsUi()V

    .line 636
    return-void
.end method

.method private doInstall(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .registers 7

    .line 1129
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->actionBusy:Z

    if-eqz v0, :cond_5

    return-void

    .line 1130
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->actionBusy:Z

    .line 1131
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Installing "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "..."

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->showStatus(Ljava/lang/String;)V

    .line 1132
    const-string p2, "source_of_source"

    invoke-virtual {p3, p2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_2f

    goto :goto_33

    .line 1133
    :cond_2f
    invoke-static {p3, p2, v2}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1134
    :goto_33
    iget-object p2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->languages:Lorg/json/JSONArray;

    .line 1135
    new-instance p3, Ljava/lang/Thread;

    new-instance v1, Lde/telekom/epub/ui/manga/MangaSettingsActivity$26;

    invoke-direct {v1, p0, p2, p1, v2}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$26;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "RakuSettingsInstall"

    invoke-direct {p3, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1168
    invoke-virtual {p3, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1169
    invoke-virtual {p3}, Ljava/lang/Thread;->start()V

    .line 1170
    return-void
.end method

.method private doUninstall(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 1192
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->actionBusy:Z

    if-eqz v0, :cond_5

    return-void

    .line 1193
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->actionBusy:Z

    .line 1194
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Removing "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "..."

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->showStatus(Ljava/lang/String;)V

    .line 1195
    new-instance p2, Ljava/lang/Thread;

    new-instance v1, Lde/telekom/epub/ui/manga/MangaSettingsActivity$27;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$27;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Ljava/lang/String;)V

    const-string p1, "RakuSettingsUninstall"

    invoke-direct {p2, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1214
    invoke-virtual {p2, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1215
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 1216
    return-void
.end method

.method private ensureBridge()V
    .registers 6

    .line 844
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->alive()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 845
    :cond_7
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaOnline;->isOnline(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_13

    .line 846
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->bridgeReady:Z

    .line 847
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->bridgeConnecting:Z

    .line 848
    return-void

    .line 850
    :cond_13
    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuBridge;->isInstalled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_23

    .line 851
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->bridgeReady:Z

    .line 852
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->bridgeConnecting:Z

    .line 853
    const-string v0, "Online helper is not installed.\n\nOpen Discover to install the helper."

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->showStatus(Ljava/lang/String;)V

    .line 854
    return-void

    .line 856
    :cond_23
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->bridgeConnecting:Z

    if-eqz v0, :cond_28

    return-void

    .line 857
    :cond_28
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->bridgeConnecting:Z

    .line 858
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->bridgeGen:I

    add-int/2addr v1, v0

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->bridgeGen:I

    .line 859
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 860
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;

    invoke-direct {v4, p0, v2, v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$21;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Landroid/content/Context;I)V

    const-string v1, "RakuSettingsConnect"

    invoke-direct {v3, v4, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 922
    invoke-virtual {v3, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 923
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 924
    return-void
.end method

.method private loadSources()V
    .registers 5

    .line 942
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->bridgeReady:Z

    if-eqz v0, :cond_2d

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->destroyed:Z

    if-nez v0, :cond_2d

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->loadingSources:Z

    if-eqz v0, :cond_d

    goto :goto_2d

    .line 943
    :cond_d
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->loadingSources:Z

    .line 944
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->sourceGen:I

    add-int/2addr v1, v0

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->sourceGen:I

    .line 945
    const-string v2, "Loading sources..."

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->showStatus(Ljava/lang/String;)V

    .line 946
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;

    invoke-direct {v3, p0, v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$22;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;I)V

    const-string v1, "RakuSettingsSources"

    invoke-direct {v2, v3, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1000
    invoke-virtual {v2, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1001
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 1002
    return-void

    .line 942
    :cond_2d
    :goto_2d
    return-void
.end method

.method private onHelperAction()V
    .registers 4

    .line 682
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperBusy:Z

    if-nez v0, :cond_40

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->destroyed:Z

    if-eqz v0, :cond_9

    goto :goto_40

    .line 683
    :cond_9
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaOnline;->isOnline(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1a

    .line 684
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperStatus:Landroid/widget/TextView;

    const-string v1, "No connection.\nConnect to Wi-Fi to use GitHub."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 685
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->refreshRoot()V

    .line 686
    return-void

    .line 688
    :cond_1a
    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuBridge;->isInstalled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_26

    .line 689
    const-string v0, "Preparing helper..."

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->startHelperDownload(Ljava/lang/String;)V

    .line 690
    return-void

    .line 692
    :cond_26
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperBusy:Z

    .line 693
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperGen:I

    add-int/2addr v1, v0

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperGen:I

    .line 694
    const-string v0, "Checking GitHub for updates..."

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->setHelperStatus(Ljava/lang/String;)V

    .line 695
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v2, Lde/telekom/epub/ui/manga/MangaSettingsActivity$18;

    invoke-direct {v2, p0, v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$18;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;I)V

    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/RakuBridge;->checkForUpdate(Landroid/content/Context;Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;)V

    .line 724
    return-void

    .line 682
    :cond_40
    :goto_40
    return-void
.end method

.method private onSourceClick(Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;)V
    .registers 6

    .line 1098
    if-nez p1, :cond_3

    return-void

    .line 1099
    :cond_3
    iget-object v0, p1, Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;->note:Ljava/lang/String;

    if-eqz v0, :cond_b

    .line 1100
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->loadSources()V

    .line 1101
    return-void

    .line 1103
    :cond_b
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->actionBusy:Z

    if-nez v0, :cond_88

    iget-object v0, p1, Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;->src:Lorg/json/JSONObject;

    if-nez v0, :cond_14

    goto :goto_88

    .line 1104
    :cond_14
    iget-object v0, p1, Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;->src:Lorg/json/JSONObject;

    const-string v1, "id"

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1105
    iget-object v1, p1, Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;->src:Lorg/json/JSONObject;

    const-string v2, "name"

    invoke-static {v1, v2, v0}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1106
    iget-boolean v2, p1, Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;->installed:Z

    if-eqz v2, :cond_82

    .line 1108
    :try_start_2a
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Remove source?"

    .line 1109
    invoke-virtual {p1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Remove \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\" from online manga?"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1110
    invoke-virtual {p1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v2, "Remove"

    new-instance v3, Lde/telekom/epub/ui/manga/MangaSettingsActivity$25;

    invoke-direct {v3, p0, v0, v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$25;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1111
    invoke-virtual {p1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "Cancel"

    .line 1118
    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1119
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_67
    .catchall {:try_start_2a .. :try_end_67} :catchall_68

    goto :goto_81

    .line 1120
    :catchall_68
    move-exception p1

    .line 1121
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "uninstall dialog failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TOLINO_RAKU"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1122
    :goto_81
    goto :goto_87

    .line 1124
    :cond_82
    iget-object p1, p1, Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;->src:Lorg/json/JSONObject;

    invoke-direct {p0, v0, v1, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->doInstall(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 1126
    :goto_87
    return-void

    .line 1103
    :cond_88
    :goto_88
    return-void
.end method

.method private openDiscover()V
    .registers 4

    .line 417
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->openingDiscover:Z

    if-nez v0, :cond_46

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->destroyed:Z

    if-eqz v0, :cond_9

    goto :goto_46

    .line 418
    :cond_9
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaOnline;->isOnline(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_10

    return-void

    .line 419
    :cond_10
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->openingDiscover:Z

    .line 421
    :try_start_13
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 422
    const-string v1, "de.telekom.epub.ui.manga.RakuActivity"

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    .line 423
    const/high16 v1, 0x24000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 424
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->startActivity(Landroid/content/Intent;)V

    .line 425
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->finish()V
    :try_end_28
    .catchall {:try_start_13 .. :try_end_28} :catchall_29

    .line 429
    goto :goto_45

    .line 426
    :catchall_29
    move-exception v0

    .line 427
    const/4 v1, 0x0

    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->openingDiscover:Z

    .line 428
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "discover launch failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_RAKU"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 430
    :goto_45
    return-void

    .line 417
    :cond_46
    :goto_46
    return-void
.end method

.method private pageCount(I)I
    .registers 3

    .line 1005
    add-int/lit8 p1, p1, 0x7

    const/4 v0, 0x1

    sub-int/2addr p1, v0

    div-int/lit8 p1, p1, 0x7

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method private pickLanguages(Lorg/json/JSONArray;Lorg/json/JSONArray;)Lorg/json/JSONArray;
    .registers 10

    .line 1173
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 1174
    if-eqz p1, :cond_47

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_e

    goto :goto_47

    .line 1175
    :cond_e
    const-string v1, ""

    const/4 v2, 0x0

    if-eqz p2, :cond_39

    .line 1176
    const/4 v3, 0x0

    :goto_14
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_39

    .line 1177
    invoke-virtual {p1, v3, v1}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1178
    const/4 v5, 0x0

    :goto_1f
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_36

    .line 1179
    invoke-virtual {p2, v5, v1}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_33

    .line 1180
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1181
    return-object v0

    .line 1178
    :cond_33
    add-int/lit8 v5, v5, 0x1

    goto :goto_1f

    .line 1176
    :cond_36
    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    .line 1186
    :cond_39
    invoke-virtual {p1, v2, v1}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1187
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_46

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1188
    :cond_46
    return-object v0

    .line 1174
    :cond_47
    :goto_47
    return-object v0
.end method

.method private refreshRoot()V
    .registers 3

    .line 413
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->rootView:Landroid/view/View;

    if-eqz v0, :cond_c

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->destroyed:Z

    if-nez v1, :cond_c

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 414
    :cond_c
    return-void
.end method

.method private registerStatus()V
    .registers 4

    .line 442
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_5

    return-void

    .line 443
    :cond_5
    new-instance v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$16;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$16;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 455
    :try_start_c
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 456
    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 457
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 458
    const-string v1, "android.net.wifi.RSSI_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 459
    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 460
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_2a
    .catchall {:try_start_c .. :try_end_2a} :catchall_2b

    .line 463
    goto :goto_44

    .line 461
    :catchall_2b
    move-exception v0

    .line 462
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

    .line 464
    :goto_44
    return-void
.end method

.method private renderAniListBanner()V
    .registers 7

    .line 543
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->anilistStatus:Landroid/widget/TextView;

    if-nez v0, :cond_9

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->anilistDesc:Landroid/widget/TextView;

    if-nez v0, :cond_9

    return-void

    .line 544
    :cond_9
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->readToken()Ljava/lang/String;

    move-result-object v0

    .line 545
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-nez v0, :cond_50

    .line 546
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->anilistStatus:Landroid/widget/TextView;

    if-eqz v0, :cond_1f

    const-string v3, "Not connected"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 547
    :cond_1f
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->anilistDesc:Landroid/widget/TextView;

    if-eqz v0, :cond_33

    .line 548
    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountNotice:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_2e

    .line 549
    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountNotice:Ljava/lang/String;

    goto :goto_30

    .line 550
    :cond_2e
    const-string v3, "Sync reading progress with AniList."

    .line 548
    :goto_30
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 552
    :cond_33
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->anilistConnectButton:Landroid/widget/TextView;

    if-eqz v0, :cond_41

    .line 553
    const-string v3, "CONNECT"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 554
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->anilistConnectButton:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 556
    :cond_41
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->anilistCheckButton:Landroid/widget/TextView;

    if-eqz v0, :cond_48

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 557
    :cond_48
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->anilistDisconnectButton:Landroid/widget/TextView;

    if-eqz v0, :cond_4f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 558
    :cond_4f
    return-void

    .line 560
    :cond_50
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->readViewerName()Ljava/lang/String;

    move-result-object v0

    .line 561
    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->anilistStatus:Landroid/widget/TextView;

    if-eqz v3, :cond_7e

    .line 562
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_72

    .line 563
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Connected as "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_7b

    .line 564
    :cond_72
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountChecking:Z

    if-eqz v0, :cond_79

    const-string v0, "Checking account..."

    goto :goto_7b

    :cond_79
    const-string v0, "AniList account saved"

    .line 562
    :goto_7b
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 566
    :cond_7e
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->anilistDesc:Landroid/widget/TextView;

    if-eqz v0, :cond_92

    .line 567
    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountNotice:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_8d

    .line 568
    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountNotice:Ljava/lang/String;

    goto :goto_8f

    .line 569
    :cond_8d
    const-string v3, "Reading progress syncs when Wi-Fi is available."

    .line 567
    :goto_8f
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 571
    :cond_92
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->anilistConnectButton:Landroid/widget/TextView;

    if-eqz v0, :cond_a0

    .line 572
    const-string v3, "SWITCH ACCOUNT"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 573
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->anilistConnectButton:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 575
    :cond_a0
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->anilistCheckButton:Landroid/widget/TextView;

    if-eqz v0, :cond_b5

    .line 576
    nop

    .line 577
    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountNotice:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_b2

    iget-boolean v3, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountChecking:Z

    if-nez v3, :cond_b2

    const/4 v1, 0x0

    .line 576
    :cond_b2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 579
    :cond_b5
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->anilistDisconnectButton:Landroid/widget/TextView;

    if-eqz v0, :cond_bc

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 580
    :cond_bc
    return-void
.end method

.method private renderSources()V
    .registers 8

    .line 1030
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->sourceItems:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 1031
    if-nez v0, :cond_e

    .line 1032
    const-string v0, "No sources found."

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->showStatus(Ljava/lang/String;)V

    .line 1033
    return-void

    .line 1035
    :cond_e
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->pageCount(I)I

    move-result v1

    .line 1036
    iget v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->page:I

    if-lt v2, v1, :cond_1a

    add-int/lit8 v2, v1, -0x1

    iput v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->page:I

    .line 1037
    :cond_1a
    iget v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->page:I

    const/4 v3, 0x0

    if-gez v2, :cond_21

    iput v3, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->page:I

    .line 1038
    :cond_21
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->statusView:Landroid/widget/TextView;

    if-eqz v2, :cond_2a

    const/16 v4, 0x8

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1039
    :cond_2a
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->listView:Landroid/widget/LinearLayout;

    if-eqz v2, :cond_36

    .line 1040
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1041
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->listView:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1043
    :cond_36
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->bottomBar:Landroid/view/View;

    if-eqz v2, :cond_3d

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1044
    :cond_3d
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->pageLabel:Landroid/widget/TextView;

    const/4 v4, 0x1

    if-eqz v2, :cond_5f

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget v6, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->page:I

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

    .line 1045
    :cond_5f
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->prevButton:Landroid/view/View;

    iget v5, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->page:I

    if-lez v5, :cond_67

    const/4 v5, 0x1

    goto :goto_68

    :cond_67
    const/4 v5, 0x0

    :goto_68
    invoke-static {v2, v5}, Lde/telekom/epub/ui/manga/MangaUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 1046
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->nextButton:Landroid/view/View;

    iget v5, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->page:I

    sub-int/2addr v1, v4

    if-ge v5, v1, :cond_73

    const/4 v3, 0x1

    :cond_73
    invoke-static {v2, v3}, Lde/telekom/epub/ui/manga/MangaUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 1048
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->page:I

    mul-int/lit8 v1, v1, 0x7

    .line 1049
    add-int/lit8 v2, v1, 0x7

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 1050
    nop

    :goto_81
    if-ge v1, v0, :cond_cb

    .line 1051
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->sourceItems:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;

    .line 1052
    iget-object v3, v2, Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;->note:Ljava/lang/String;

    const-string v4, ""

    if-eqz v3, :cond_9e

    .line 1053
    iget-object v2, v2, Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;->note:Ljava/lang/String;

    new-instance v3, Lde/telekom/epub/ui/manga/MangaSettingsActivity$23;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$23;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    const-string v5, "INFO"

    invoke-direct {p0, v2, v5, v4, v3}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->addRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 1059
    goto :goto_c8

    .line 1061
    :cond_9e
    iget-object v3, v2, Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;->src:Lorg/json/JSONObject;

    iget-object v5, v2, Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;->src:Lorg/json/JSONObject;

    const-string v6, "id"

    invoke-static {v5, v6, v4}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "name"

    invoke-static {v3, v5, v4}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1062
    iget-boolean v4, v2, Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;->installed:Z

    if-eqz v4, :cond_b5

    const-string v4, "INSTALLED"

    goto :goto_b7

    :cond_b5
    const-string v4, "AVAILABLE"

    .line 1063
    :goto_b7
    iget-boolean v5, v2, Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;->installed:Z

    if-eqz v5, :cond_be

    const-string v5, "REMOVE"

    goto :goto_c0

    :cond_be
    const-string v5, "INSTALL"

    :goto_c0
    new-instance v6, Lde/telekom/epub/ui/manga/MangaSettingsActivity$24;

    invoke-direct {v6, p0, v2}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$24;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;)V

    .line 1062
    invoke-direct {p0, v3, v4, v5, v6}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->addRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 1050
    :goto_c8
    add-int/lit8 v1, v1, 0x1

    goto :goto_81

    .line 1071
    :cond_cb
    return-void
.end method

.method private selectTab(I)V
    .registers 6

    .line 805
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->destroyed:Z

    if-eqz v0, :cond_5

    return-void

    .line 806
    :cond_5
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ne p1, v0, :cond_10

    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaOnline;->isOnline(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_10

    const/4 p1, 0x0

    .line 807
    :cond_10
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->tabIndex:I

    .line 808
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->tabSettingsLabel:Landroid/widget/TextView;

    if-eqz v2, :cond_1e

    if-nez p1, :cond_1a

    const/4 v3, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v3, 0x0

    :goto_1b
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setSelected(Z)V

    .line 809
    :cond_1e
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->tabSourcesLabel:Landroid/widget/TextView;

    if-eqz v2, :cond_29

    if-ne p1, v0, :cond_25

    goto :goto_26

    :cond_25
    const/4 v0, 0x0

    :goto_26
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setSelected(Z)V

    .line 810
    :cond_29
    const/16 v0, 0x8

    if-nez p1, :cond_49

    .line 811
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->panelSettings:Landroid/view/View;

    if-eqz p1, :cond_34

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 812
    :cond_34
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->panelSources:Landroid/view/View;

    if-eqz p1, :cond_3b

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 813
    :cond_3b
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->bottomBar:Landroid/view/View;

    if-eqz p1, :cond_42

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 814
    :cond_42
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->updateHelperStatus()V

    .line 815
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->refreshRoot()V

    .line 816
    return-void

    .line 818
    :cond_49
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->panelSettings:Landroid/view/View;

    if-eqz p1, :cond_50

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 819
    :cond_50
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->panelSources:Landroid/view/View;

    if-eqz p1, :cond_57

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 820
    :cond_57
    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuBridge;->isInstalled(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_65

    .line 821
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->bridgeReady:Z

    .line 822
    const-string p1, "Online helper is not installed.\n\nOpen Discover to install the helper."

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->showStatus(Ljava/lang/String;)V

    .line 823
    return-void

    .line 825
    :cond_65
    iget-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->bridgeReady:Z

    if-eqz p1, :cond_86

    .line 826
    iget-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->actionBusy:Z

    if-eqz p1, :cond_73

    .line 827
    const-string p1, "Please wait..."

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->showStatus(Ljava/lang/String;)V

    goto :goto_99

    .line 828
    :cond_73
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->sourceItems:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_7f

    .line 829
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->loadSources()V

    goto :goto_99

    .line 831
    :cond_7f
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->renderSources()V

    .line 832
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->refreshRoot()V

    goto :goto_99

    .line 835
    :cond_86
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->sourceItems:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_93

    const-string p1, "Starting online engine..."

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->showStatus(Ljava/lang/String;)V

    .line 836
    :cond_93
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->ensureBridge()V

    .line 837
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->refreshRoot()V

    .line 839
    :goto_99
    return-void
.end method

.method private setHelperStatus(Ljava/lang/String;)V
    .registers 4

    .line 672
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperActionButton:Landroid/widget/TextView;

    if-eqz v0, :cond_14

    .line 673
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 674
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperActionButton:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 675
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperActionButton:Landroid/widget/TextView;

    const-string v1, "PLEASE WAIT..."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 677
    :cond_14
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperStatus:Landroid/widget/TextView;

    if-eqz v0, :cond_1b

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 678
    :cond_1b
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->refreshRoot()V

    .line 679
    return-void
.end method

.method private setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V
    .registers 4

    .line 514
    const-string v0, "drawable"

    invoke-static {p0, p2, v0}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 515
    if-eqz p2, :cond_b

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 516
    :cond_b
    return-void
.end method

.method private setupOnlineListener()V
    .registers 3

    .line 773
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->onlineListener:Lde/telekom/epub/ui/manga/MangaOnline$Listener;

    if-eqz v0, :cond_5

    return-void

    .line 774
    :cond_5
    new-instance v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$20;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$20;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->onlineListener:Lde/telekom/epub/ui/manga/MangaOnline$Listener;

    .line 780
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->onlineListener:Lde/telekom/epub/ui/manga/MangaOnline$Listener;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaOnline;->register(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaOnline$Listener;)V

    .line 781
    return-void
.end method

.method static show(Landroid/app/Activity;Z)V
    .registers 4

    .line 115
    if-eqz p0, :cond_36

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_36

    .line 117
    :cond_9
    :try_start_9
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 118
    const-string v1, "de.telekom.epub.ui.manga.MangaSettingsActivity"

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    .line 119
    const-string v1, "keep_bridge"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 120
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_1b
    .catchall {:try_start_9 .. :try_end_1b} :catchall_1c

    .line 123
    goto :goto_35

    .line 121
    :catchall_1c
    move-exception p0

    .line 122
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "settings launch failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_RAKU"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    :goto_35
    return-void

    .line 115
    :cond_36
    :goto_36
    return-void
.end method

.method private showErrorDialog(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 1220
    :try_start_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1221
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1222
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "OK"

    .line 1223
    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1224
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_17
    .catchall {:try_start_0 .. :try_end_17} :catchall_18

    .line 1227
    goto :goto_31

    .line 1225
    :catchall_18
    move-exception p1

    .line 1226
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "dialog failed: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "TOLINO_RAKU"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1228
    :goto_31
    return-void
.end method

.method private showStatus(Ljava/lang/String;)V
    .registers 3

    .line 1020
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->statusView:Landroid/widget/TextView;

    if-eqz v0, :cond_d

    .line 1021
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1022
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->statusView:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1024
    :cond_d
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->listView:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    if-eqz p1, :cond_16

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1025
    :cond_16
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->bottomBar:Landroid/view/View;

    if-eqz p1, :cond_1d

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1026
    :cond_1d
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->refreshRoot()V

    .line 1027
    return-void
.end method

.method private sourceMatches(Lorg/json/JSONObject;Lorg/json/JSONArray;)Z
    .registers 10

    .line 929
    const-string v0, "languages"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 930
    const/4 v0, 0x1

    if-eqz p1, :cond_41

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_10

    goto :goto_41

    .line 931
    :cond_10
    if-eqz p2, :cond_40

    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_19

    goto :goto_40

    .line 932
    :cond_19
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_1b
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_3f

    .line 933
    const-string v3, ""

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 934
    const/4 v5, 0x0

    :goto_28
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_3c

    .line 935
    invoke-virtual {p2, v5, v3}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_39

    return v0

    .line 934
    :cond_39
    add-int/lit8 v5, v5, 0x1

    goto :goto_28

    .line 932
    :cond_3c
    add-int/lit8 v2, v2, 0x1

    goto :goto_1b

    .line 938
    :cond_3f
    return v1

    .line 931
    :cond_40
    :goto_40
    return v0

    .line 930
    :cond_41
    :goto_41
    return v0
.end method

.method private startHelperDownload(Ljava/lang/String;)V
    .registers 4

    .line 727
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperBusy:Z

    .line 728
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperGen:I

    add-int/2addr v1, v0

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperGen:I

    .line 729
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->setHelperStatus(Ljava/lang/String;)V

    .line 730
    new-instance p1, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;

    invoke-direct {p1, p0, v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$19;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;I)V

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/RakuBridge;->prepareRemoteHelper(Landroid/app/Activity;Lde/telekom/epub/ui/manga/RakuBridge$Callback;)V

    .line 770
    return-void
.end method

.method private turn(I)V
    .registers 4

    .line 1009
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->actionBusy:Z

    if-nez v0, :cond_3d

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->loadingSources:Z

    if-nez v0, :cond_3d

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->sourceItems:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_3d

    .line 1010
    :cond_11
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->sourceItems:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->pageCount(I)I

    move-result v0

    .line 1011
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->page:I

    add-int/2addr v1, p1

    .line 1012
    if-ltz v1, :cond_3c

    if-lt v1, v0, :cond_23

    goto :goto_3c

    .line 1013
    :cond_23
    iput v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->page:I

    .line 1014
    iget p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->turns:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->turns:I

    .line 1015
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->renderSources()V

    .line 1016
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->rootView:Landroid/view/View;

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->turns:I

    rem-int/lit8 v1, v1, 0x4

    if-nez v1, :cond_37

    goto :goto_38

    :cond_37
    const/4 v0, 0x0

    :goto_38
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 1017
    return-void

    .line 1012
    :cond_3c
    :goto_3c
    return-void

    .line 1009
    :cond_3d
    :goto_3d
    return-void
.end method

.method private updateBatteryIcon()V
    .registers 7

    .line 492
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->batteryIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 493
    :cond_5
    const-string v0, "head_battery_full"

    .line 495
    :try_start_7
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v1

    .line 496
    if-eqz v1, :cond_51

    .line 497
    const-string v2, "status"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 498
    const-string v4, "level"

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 499
    const-string v4, "scale"

    const/16 v5, 0x64

    invoke-virtual {v1, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 500
    if-gtz v1, :cond_2e

    const/16 v1, 0x64

    .line 501
    :cond_2e
    mul-int/lit8 v3, v3, 0x64

    div-int/2addr v3, v1

    .line 502
    const/4 v1, 0x2

    if-ne v2, v1, :cond_37

    const-string v0, "head_battery_charging"

    goto :goto_51

    .line 503
    :cond_37
    const/4 v1, 0x5

    if-gt v3, v1, :cond_3d

    const-string v0, "head_battery_empty"

    goto :goto_51

    .line 504
    :cond_3d
    const/16 v1, 0x14

    if-gt v3, v1, :cond_44

    const-string v0, "head_battery_low"

    goto :goto_51

    .line 505
    :cond_44
    const/16 v1, 0x32

    if-gt v3, v1, :cond_4b

    const-string v0, "head_battery_medium1"

    goto :goto_51

    .line 506
    :cond_4b
    const/16 v1, 0x5a

    if-gt v3, v1, :cond_51

    const-string v0, "head_battery_medium2"
    :try_end_51
    .catchall {:try_start_7 .. :try_end_51} :catchall_52

    .line 509
    :cond_51
    :goto_51
    goto :goto_53

    .line 508
    :catchall_52
    move-exception v1

    .line 510
    :goto_53
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->batteryIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 511
    return-void
.end method

.method private updateHelperStatus()V
    .registers 5

    .line 639
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperStatus:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 640
    :cond_5
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperBusy:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_17

    .line 641
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperActionButton:Landroid/widget/TextView;

    if-eqz v0, :cond_16

    .line 642
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 643
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperActionButton:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 645
    :cond_16
    return-void

    .line 647
    :cond_17
    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuBridge;->isInstalled(Landroid/content/Context;)Z

    move-result v0

    .line 648
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperActionButton:Landroid/widget/TextView;

    if-eqz v2, :cond_34

    .line 649
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 650
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperActionButton:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 651
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperActionButton:Landroid/widget/TextView;

    if-eqz v0, :cond_2f

    const-string v3, "CHECK FOR UPDATE"

    goto :goto_31

    :cond_2f
    const-string v3, "DOWNLOAD & INSTALL"

    :goto_31
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 654
    :cond_34
    if-nez v0, :cond_39

    .line 655
    const-string v0, "Not installed.\nTap DOWNLOAD & INSTALL to get it from GitHub."

    goto :goto_6a

    .line 657
    :cond_39
    const-string v0, ""

    .line 659
    :try_start_3b
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const-string v3, "git.shin.rakuyomi_bridge.headless"

    .line 660
    invoke-virtual {v2, v3, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 661
    iget-object v2, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-eqz v2, :cond_4b

    iget-object v0, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_4b
    .catchall {:try_start_3b .. :try_end_4b} :catchall_4c

    .line 663
    :cond_4b
    goto :goto_4d

    .line 662
    :catchall_4c
    move-exception v1

    .line 664
    :goto_4d
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_67

    .line 665
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Installed\nVersion "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_69

    .line 666
    :cond_67
    const-string v0, "Installed"

    :goto_69
    nop

    .line 668
    :goto_6a
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperStatus:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 669
    return-void
.end method

.method private updateSettingsUi()V
    .registers 5

    .line 519
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaSettings;->autoDelete(Landroid/content/Context;)I

    move-result v0

    .line 520
    const/4 v1, 0x1

    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->updatingSettings:Z

    .line 521
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->autoDeleteButton:Landroid/widget/CompoundButton;

    const/4 v3, 0x0

    if-eqz v2, :cond_13

    .line 522
    if-eqz v0, :cond_f

    goto :goto_10

    :cond_f
    const/4 v1, 0x0

    :goto_10
    invoke-virtual {v2, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 524
    :cond_13
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->autoDeleteDesc:Landroid/widget/TextView;

    if-eqz v1, :cond_1e

    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettings;->autoDeleteDescription(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 525
    :cond_1e
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->cacheDesc:Landroid/widget/TextView;

    if-eqz v0, :cond_2e

    .line 526
    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->cacheCleared:Z

    if-eqz v1, :cond_29

    .line 527
    const-string v1, "Cover cache cleared."

    goto :goto_2b

    .line 528
    :cond_29
    const-string v1, "Remove saved manga cover images."

    .line 526
    :goto_2b
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 530
    :cond_2e
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaSettings;->sleepCover(Landroid/content/Context;)Z

    move-result v0

    .line 531
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->sleepCoverButton:Landroid/widget/CompoundButton;

    if-eqz v1, :cond_39

    invoke-virtual {v1, v0}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 532
    :cond_39
    iput-boolean v3, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->updatingSettings:Z

    .line 533
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->sleepCoverDesc:Landroid/widget/TextView;

    if-eqz v1, :cond_49

    .line 534
    if-eqz v0, :cond_44

    .line 535
    const-string v0, "Show the last read manga cover on the Last read book sleep screen."

    goto :goto_46

    .line 536
    :cond_44
    const-string v0, "Off. Only e-books appear on the Last read book sleep screen."

    .line 534
    :goto_46
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 538
    :cond_49
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->renderAniListBanner()V

    .line 539
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->refreshRoot()V

    .line 540
    return-void
.end method

.method private updateStatusIcons()V
    .registers 1

    .line 467
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->updateWifiIcon()V

    .line 468
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->updateBatteryIcon()V

    .line 469
    return-void
.end method

.method private updateWifiIcon()V
    .registers 5

    .line 472
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->wifiIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 473
    :cond_5
    const-string v0, "head_wifi_disconnected"

    .line 475
    :try_start_7
    const-string v1, "wifi"

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    .line 476
    if-eqz v1, :cond_3f

    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v2

    if-eqz v2, :cond_3f

    .line 477
    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    .line 478
    if-eqz v1, :cond_3f

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_3f

    .line 479
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v1

    .line 480
    const/16 v2, -0x3c

    if-lt v1, v2, :cond_2f

    const-string v0, "head_wifi_full"

    goto :goto_3f

    .line 481
    :cond_2f
    const/16 v2, -0x46

    if-lt v1, v2, :cond_36

    const-string v0, "head_wifi_high"

    goto :goto_3f

    .line 482
    :cond_36
    const/16 v2, -0x50

    if-lt v1, v2, :cond_3d

    const-string v0, "head_wifi_low"

    goto :goto_3f

    .line 483
    :cond_3d
    const-string v0, "head_wifi_zero"
    :try_end_3f
    .catchall {:try_start_7 .. :try_end_3f} :catchall_40

    .line 487
    :cond_3f
    :goto_3f
    goto :goto_41

    .line 486
    :catchall_40
    move-exception v1

    .line 488
    :goto_41
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->wifiIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 489
    return-void
.end method

.method private verifyAniListAccount()V
    .registers 4

    .line 583
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountChecking:Z

    if-nez v0, :cond_2b

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->destroyed:Z

    if-eqz v0, :cond_9

    goto :goto_2b

    .line 584
    :cond_9
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->readToken()Ljava/lang/String;

    move-result-object v0

    .line 585
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_17

    .line 586
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->renderAniListBanner()V

    .line 587
    return-void

    .line 589
    :cond_17
    const/4 v1, 0x1

    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountChecking:Z

    .line 590
    iget v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountCheckGen:I

    add-int/2addr v2, v1

    iput v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountCheckGen:I

    .line 591
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->renderAniListBanner()V

    .line 592
    new-instance v1, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;

    invoke-direct {v1, p0, v2, v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;ILjava/lang/String;)V

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/AniListAuth;->checkViewerAsync(Ljava/lang/String;Lde/telekom/epub/ui/manga/AniListAuth$ViewerCallback;)V

    .line 618
    return-void

    .line 583
    :cond_2b
    :goto_2b
    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 5

    .line 361
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->swipe:Lde/telekom/epub/ui/manga/MangaSwipe;

    if-eqz v0, :cond_10

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->tabIndex:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_10

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/manga/MangaSwipe;->handle(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_10

    return v2

    .line 362
    :cond_10
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 128
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 129
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 130
    const/4 v0, 0x0

    if-eqz p1, :cond_14

    const-string v1, "keep_bridge"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_14

    const/4 p1, 0x1

    goto :goto_15

    :cond_14
    const/4 p1, 0x0

    :goto_15
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->keepBridge:Z

    .line 131
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/ui/manga/AniListStore;->init(Landroid/content/Context;)V

    .line 132
    const-string p1, "activity_manga_settings"

    const-string v1, "layout"

    invoke-static {p0, p1, v1}, Lde/telekom/epub/ui/manga/MangaUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 133
    if-nez p1, :cond_33

    .line 134
    const-string p1, "TOLINO_RAKU"

    const-string v0, "activity_manga_settings layout missing"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->finish()V

    .line 136
    return-void

    .line 138
    :cond_33
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->setContentView(I)V

    .line 139
    const-string p1, "manga_settings_root"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->rootView:Landroid/view/View;

    .line 140
    const-string p1, "manga_settings_panel_settings"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->panelSettings:Landroid/view/View;

    .line 141
    const-string p1, "manga_settings_panel_sources"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->panelSources:Landroid/view/View;

    .line 142
    const-string p1, "manga_settings_list"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->listView:Landroid/widget/LinearLayout;

    .line 143
    const-string p1, "manga_settings_status"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->statusView:Landroid/widget/TextView;

    .line 144
    const-string p1, "manga_settings_bottom"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->bottomBar:Landroid/view/View;

    .line 145
    const-string p1, "manga_settings_prev"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->prevButton:Landroid/view/View;

    .line 146
    const-string p1, "manga_settings_next"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->nextButton:Landroid/view/View;

    .line 147
    const-string p1, "manga_settings_page"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->pageLabel:Landroid/widget/TextView;

    .line 148
    nop

    .line 149
    const-string p1, "manga_settings_tab_settings_label"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    .line 148
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->tabSettingsLabel:Landroid/widget/TextView;

    .line 150
    nop

    .line 151
    const-string p1, "manga_settings_tab_sources_label"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    .line 150
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->tabSourcesLabel:Landroid/widget/TextView;

    .line 152
    nop

    .line 153
    const-string p1, "manga_settings_helper_status"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    .line 152
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperStatus:Landroid/widget/TextView;

    .line 154
    nop

    .line 155
    const-string p1, "manga_settings_helper_action"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    .line 154
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperActionButton:Landroid/widget/TextView;

    .line 156
    nop

    .line 157
    const-string p1, "manga_settings_auto_delete"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    .line 156
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CompoundButton;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->autoDeleteButton:Landroid/widget/CompoundButton;

    .line 158
    nop

    .line 159
    const-string p1, "manga_settings_auto_delete_desc"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    .line 158
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->autoDeleteDesc:Landroid/widget/TextView;

    .line 160
    nop

    .line 161
    const-string p1, "manga_settings_sleep_cover"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    .line 160
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CompoundButton;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->sleepCoverButton:Landroid/widget/CompoundButton;

    .line 162
    nop

    .line 163
    const-string p1, "manga_settings_sleep_cover_desc"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    .line 162
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->sleepCoverDesc:Landroid/widget/TextView;

    .line 164
    nop

    .line 165
    const-string p1, "manga_settings_clear_cache"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    .line 164
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->clearCacheButton:Landroid/widget/TextView;

    .line 166
    nop

    .line 167
    const-string p1, "manga_settings_cache_desc"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    .line 166
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->cacheDesc:Landroid/widget/TextView;

    .line 168
    nop

    .line 169
    const-string p1, "manga_settings_anilist_status"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    .line 168
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->anilistStatus:Landroid/widget/TextView;

    .line 170
    nop

    .line 171
    const-string p1, "manga_settings_anilist_desc"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    .line 170
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->anilistDesc:Landroid/widget/TextView;

    .line 172
    nop

    .line 173
    const-string p1, "manga_settings_anilist_connect"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    .line 172
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->anilistConnectButton:Landroid/widget/TextView;

    .line 174
    nop

    .line 175
    const-string p1, "manga_settings_anilist_check"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    .line 174
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->anilistCheckButton:Landroid/widget/TextView;

    .line 176
    nop

    .line 177
    const-string p1, "manga_settings_anilist_disconnect"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    .line 176
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->anilistDisconnectButton:Landroid/widget/TextView;

    .line 178
    const-string p1, "manga_settings_discover"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->discoverButton:Landroid/view/View;

    .line 179
    const-string p1, "manga_settings_wifi"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->wifiIcon:Landroid/widget/ImageView;

    .line 180
    const-string p1, "manga_settings_battery"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->batteryIcon:Landroid/widget/ImageView;

    .line 181
    new-instance p1, Lde/telekom/epub/ui/manga/MangaSwipe;

    new-instance v1, Lde/telekom/epub/ui/manga/MangaSettingsActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$1;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    invoke-direct {p1, p0, v1}, Lde/telekom/epub/ui/manga/MangaSwipe;-><init>(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaSwipe$Listener;)V

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->swipe:Lde/telekom/epub/ui/manga/MangaSwipe;

    .line 189
    const-string p1, "manga_settings_back"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 190
    if-eqz p1, :cond_1d1

    .line 191
    new-instance v1, Lde/telekom/epub/ui/manga/MangaSettingsActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$2;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 198
    :cond_1d1
    const-string p1, "manga_settings_settings"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 199
    if-eqz p1, :cond_1e5

    .line 200
    new-instance v1, Lde/telekom/epub/ui/manga/MangaSettingsActivity$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$3;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 207
    :cond_1e5
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->discoverButton:Landroid/view/View;

    if-eqz p1, :cond_1f1

    .line 208
    new-instance v1, Lde/telekom/epub/ui/manga/MangaSettingsActivity$4;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$4;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 215
    :cond_1f1
    const-string p1, "manga_settings_tab_settings"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 216
    if-eqz p1, :cond_205

    .line 217
    new-instance v1, Lde/telekom/epub/ui/manga/MangaSettingsActivity$5;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$5;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 224
    :cond_205
    const-string p1, "manga_settings_tab_sources"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->tabSources:Landroid/view/View;

    .line 225
    if-eqz p1, :cond_21b

    .line 226
    new-instance v1, Lde/telekom/epub/ui/manga/MangaSettingsActivity$6;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$6;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 233
    :cond_21b
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->autoDeleteButton:Landroid/widget/CompoundButton;

    if-eqz p1, :cond_227

    .line 234
    new-instance v1, Lde/telekom/epub/ui/manga/MangaSettingsActivity$7;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$7;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    invoke-virtual {p1, v1}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 244
    :cond_227
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->sleepCoverButton:Landroid/widget/CompoundButton;

    if-eqz p1, :cond_233

    .line 245
    new-instance v1, Lde/telekom/epub/ui/manga/MangaSettingsActivity$8;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$8;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    invoke-virtual {p1, v1}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 255
    :cond_233
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->clearCacheButton:Landroid/widget/TextView;

    if-eqz p1, :cond_23f

    .line 256
    new-instance v1, Lde/telekom/epub/ui/manga/MangaSettingsActivity$9;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$9;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 263
    :cond_23f
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->anilistConnectButton:Landroid/widget/TextView;

    if-eqz p1, :cond_24b

    .line 264
    new-instance v1, Lde/telekom/epub/ui/manga/MangaSettingsActivity$10;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$10;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 285
    :cond_24b
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->anilistCheckButton:Landroid/widget/TextView;

    if-eqz p1, :cond_257

    .line 286
    new-instance v1, Lde/telekom/epub/ui/manga/MangaSettingsActivity$11;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$11;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 294
    :cond_257
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->anilistDisconnectButton:Landroid/widget/TextView;

    if-eqz p1, :cond_263

    .line 295
    new-instance v1, Lde/telekom/epub/ui/manga/MangaSettingsActivity$12;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$12;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 308
    :cond_263
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperActionButton:Landroid/widget/TextView;

    if-eqz p1, :cond_26f

    .line 309
    new-instance v1, Lde/telekom/epub/ui/manga/MangaSettingsActivity$13;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$13;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 316
    :cond_26f
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->prevButton:Landroid/view/View;

    if-eqz p1, :cond_27b

    .line 317
    new-instance v1, Lde/telekom/epub/ui/manga/MangaSettingsActivity$14;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$14;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 324
    :cond_27b
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->nextButton:Landroid/view/View;

    if-eqz p1, :cond_287

    .line 325
    new-instance v1, Lde/telekom/epub/ui/manga/MangaSettingsActivity$15;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$15;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 333
    :cond_287
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->updateHelperStatus()V

    .line 334
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->updateSettingsUi()V

    .line 335
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->setupOnlineListener()V

    .line 336
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaOnline;->isOnline(Landroid/content/Context;)Z

    move-result p1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->applyOnlineState(Z)V

    .line 337
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->selectTab(I)V

    .line 338
    return-void
.end method

.method protected onDestroy()V
    .registers 3

    .line 385
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->destroyed:Z

    .line 386
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountCheckGen:I

    add-int/2addr v1, v0

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountCheckGen:I

    .line 387
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->bridgeGen:I

    add-int/2addr v1, v0

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->bridgeGen:I

    .line 388
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->sourceGen:I

    add-int/2addr v1, v0

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->sourceGen:I

    .line 389
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperGen:I

    add-int/2addr v1, v0

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->helperGen:I

    .line 390
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->onlineListener:Lde/telekom/epub/ui/manga/MangaOnline$Listener;

    const/4 v1, 0x0

    if-eqz v0, :cond_21

    .line 391
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaOnline;->unregister(Lde/telekom/epub/ui/manga/MangaOnline$Listener;)V

    .line 392
    iput-object v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->onlineListener:Lde/telekom/epub/ui/manga/MangaOnline$Listener;

    .line 394
    :cond_21
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_2c

    .line 396
    :try_start_25
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_29

    .line 398
    goto :goto_2a

    .line 397
    :catchall_29
    move-exception v0

    .line 399
    :goto_2a
    iput-object v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 401
    :cond_2c
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->keepBridge:Z

    if-nez v0, :cond_45

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->openingDiscover:Z

    if-nez v0, :cond_45

    .line 402
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuBridge;->isInstalled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_45

    .line 403
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuBridge;->stop(Landroid/content/Context;)V

    .line 405
    :cond_45
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 406
    return-void
.end method

.method protected onPause()V
    .registers 3

    .line 367
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 368
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountCheckGen:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountCheckGen:I

    .line 369
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountChecking:Z

    .line 370
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->onlineListener:Lde/telekom/epub/ui/manga/MangaOnline$Listener;

    const/4 v1, 0x0

    if-eqz v0, :cond_16

    .line 371
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaOnline;->unregister(Lde/telekom/epub/ui/manga/MangaOnline$Listener;)V

    .line 372
    iput-object v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->onlineListener:Lde/telekom/epub/ui/manga/MangaOnline$Listener;

    .line 374
    :cond_16
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_21

    .line 376
    :try_start_1a
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_1d
    .catchall {:try_start_1a .. :try_end_1d} :catchall_1e

    .line 378
    goto :goto_1f

    .line 377
    :catchall_1e
    move-exception v0

    .line 379
    :goto_1f
    iput-object v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 381
    :cond_21
    return-void
.end method

.method protected onResume()V
    .registers 2

    .line 342
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 343
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->destroyed:Z

    if-eqz v0, :cond_8

    return-void

    .line 344
    :cond_8
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->applyLightButton()V

    .line 345
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->registerStatus()V

    .line 346
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->updateStatusIcons()V

    .line 347
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListSync;->flushQueueAsync(Landroid/content/Context;)V

    .line 348
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->onlineListener:Lde/telekom/epub/ui/manga/MangaOnline$Listener;

    if-nez v0, :cond_1f

    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->setupOnlineListener()V

    .line 349
    :cond_1f
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaOnline;->isOnline(Landroid/content/Context;)Z

    move-result v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->applyOnlineState(Z)V

    .line 350
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->updateHelperStatus()V

    .line 351
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->readToken()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_3d

    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaOnline;->isOnline(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 352
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->verifyAniListAccount()V

    goto :goto_40

    .line 354
    :cond_3d
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->renderAniListBanner()V

    .line 356
    :goto_40
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->refreshRoot()V

    .line 357
    return-void
.end method
