.class public final Lde/telekom/epub/ui/news/NewsFeedActivity;
.super Landroid/app/Activity;
.source "NewsFeedActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;
    }
.end annotation


# static fields
.field private static final FIRST_PAGE_SIZE:I = 0x3

.field private static final GRID_IMAGE_WIDTH:I = 0xf0

.field private static final GRID_PAGE_SIZE:I = 0x6

.field private static final HERO_IMAGE_WIDTH:I = 0x2bc

.field private static final REFRESH_EVERY_TURNS:I = 0x4

.field private static final TAG:Ljava/lang/String; = "TOLINO_NEWS"

.field private static final THUMB_IMAGE_WIDTH:I = 0xa0


# instance fields
.field private batteryIcon:Landroid/widget/ImageView;

.field private final categories:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private category:Ljava/lang/String;

.field private compact1Card:Landroid/view/View;

.field private compact1Headline:Landroid/widget/TextView;

.field private compact1Image:Landroid/widget/ImageView;

.field private compact1Meta:Landroid/widget/TextView;

.field private compact1Placeholder:Landroid/widget/TextView;

.field private compact1Summary:Landroid/widget/TextView;

.field private compact2Card:Landroid/view/View;

.field private compact2Headline:Landroid/widget/TextView;

.field private compact2Image:Landroid/widget/ImageView;

.field private compact2Meta:Landroid/widget/TextView;

.field private compact2Placeholder:Landroid/widget/TextView;

.field private compact2Summary:Landroid/widget/TextView;

.field private compact3Card:Landroid/view/View;

.field private compact3Headline:Landroid/widget/TextView;

.field private compact3Image:Landroid/widget/ImageView;

.field private compact3Meta:Landroid/widget/TextView;

.field private compact3Placeholder:Landroid/widget/TextView;

.field private compact3Summary:Landroid/widget/TextView;

.field private contentArea:Landroid/view/View;

.field private final gridCards:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;",
            ">;"
        }
    .end annotation
.end field

.field private gridPage:Landroid/widget/LinearLayout;

.field private heroCard:Landroid/view/View;

.field private heroHeadline:Landroid/widget/TextView;

.field private heroImage:Landroid/widget/ImageView;

.field private heroPill:Landroid/widget/TextView;

.field private heroPlaceholder:Landroid/widget/TextView;

.field private heroSource:Landroid/widget/TextView;

.field private heroTake1:Landroid/widget/TextView;

.field private heroTake2:Landroid/widget/TextView;

.field private heroTime:Landroid/widget/TextView;

.field private items:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/news/NewsItem;",
            ">;"
        }
    .end annotation
.end field

.field private loadGen:I

.field private loading:Z

.field private nextButton:Landroid/view/View;

.field private page:I

.field private pageLabel:Landroid/widget/TextView;

.field private pageView:Landroid/view/View;

.field private pillsBox:Landroid/widget/LinearLayout;

.field private pillsScroll:Landroid/widget/HorizontalScrollView;

.field private prevButton:Landroid/view/View;

.field private rootView:Landroid/view/View;

.field private statusReceiver:Landroid/content/BroadcastReceiver;

.field private statusView:Landroid/widget/TextView;

.field private swipeActive:Z

.field private swipeDownX:F

.field private swipeDownY:F

.field private swipeInContent:Z

.field private timelineCacheCount:I

.field private timelineCacheH:I

.field private timelineCacheW:I

.field private timelinePage:Landroid/view/View;

.field private timelinePendingLayout:Z

.field private timelineRows:Landroid/widget/LinearLayout;

.field private timelineStartsCache:[I

.field private turns:I

.field private wifiIcon:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 38
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 63
    const-string v0, "ALL"

    iput-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->category:Ljava/lang/String;

    .line 64
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->categories:Ljava/util/ArrayList;

    .line 65
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;

    .line 66
    const/4 v0, 0x0

    iput v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->page:I

    .line 72
    iput v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->loadGen:I

    .line 73
    iput v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->turns:I

    .line 74
    iput-boolean v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->loading:Z

    .line 111
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->gridCards:Ljava/util/ArrayList;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/news/NewsFeedActivity;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelinePendingLayout:Z

    return p0
.end method

.method static synthetic access$002(Lde/telekom/epub/ui/news/NewsFeedActivity;Z)Z
    .registers 2

    .line 38
    iput-boolean p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelinePendingLayout:Z

    return p1
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/news/NewsFeedActivity;)Z
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->isTimeline()Z

    move-result p0

    return p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/news/NewsFeedActivity;Lde/telekom/epub/ui/news/NewsItem;)V
    .registers 2

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->openReader(Lde/telekom/epub/ui/news/NewsItem;)V

    return-void
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/news/NewsFeedActivity;I)V
    .registers 2

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->openCompact(I)V

    return-void
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/news/NewsFeedActivity;)Ljava/lang/String;
    .registers 1

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->category:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1202(Lde/telekom/epub/ui/news/NewsFeedActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 38
    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->category:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/news/NewsFeedActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->updatePillSelection()V

    return-void
.end method

.method static synthetic access$1400(Lde/telekom/epub/ui/news/NewsFeedActivity;Landroid/view/View;)V
    .registers 2

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->scrollPillIntoView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$1500(Lde/telekom/epub/ui/news/NewsFeedActivity;)Ljava/util/ArrayList;
    .registers 1

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->categories:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/news/NewsFeedActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->rebuildPills()V

    return-void
.end method

.method static synthetic access$1700(Lde/telekom/epub/ui/news/NewsFeedActivity;)I
    .registers 1

    .line 38
    iget p0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->loadGen:I

    return p0
.end method

.method static synthetic access$1802(Lde/telekom/epub/ui/news/NewsFeedActivity;Z)Z
    .registers 2

    .line 38
    iput-boolean p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->loading:Z

    return p1
.end method

.method static synthetic access$1902(Lde/telekom/epub/ui/news/NewsFeedActivity;[I)[I
    .registers 2

    .line 38
    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineStartsCache:[I

    return-object p1
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/news/NewsFeedActivity;)Ljava/util/ArrayList;
    .registers 1

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$2000(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/view/View;
    .registers 1

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->pageView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$202(Lde/telekom/epub/ui/news/NewsFeedActivity;Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .registers 2

    .line 38
    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;

    return-object p1
.end method

.method static synthetic access$2100(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/widget/LinearLayout;
    .registers 1

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->gridPage:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$2200(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/view/View;
    .registers 1

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelinePage:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$2300(Lde/telekom/epub/ui/news/NewsFeedActivity;Ljava/lang/String;)V
    .registers 2

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->showStatus(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2400(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/widget/TextView;
    .registers 1

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->statusView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$2500(Lde/telekom/epub/ui/news/NewsFeedActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->renderPage()V

    return-void
.end method

.method static synthetic access$2700(Lde/telekom/epub/ui/news/NewsFeedActivity;I)V
    .registers 2

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->openGrid(I)V

    return-void
.end method

.method static synthetic access$2800(Lde/telekom/epub/ui/news/NewsFeedActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->updateStatusIcons()V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/news/NewsFeedActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->renderTimeline()V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/news/NewsFeedActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->updatePager()V

    return-void
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/widget/LinearLayout;
    .registers 1

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineRows:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/news/NewsFeedActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->startLoad()V

    return-void
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/news/NewsFeedActivity;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->openSettings()V

    return-void
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/news/NewsFeedActivity;I)V
    .registers 2

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->turnPage(I)V

    return-void
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/news/NewsFeedActivity;)I
    .registers 1

    .line 38
    iget p0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->page:I

    return p0
.end method

.method static synthetic access$902(Lde/telekom/epub/ui/news/NewsFeedActivity;I)I
    .registers 2

    .line 38
    iput p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->page:I

    return p1
.end method

.method private applyLightButton()V
    .registers 7

    .line 979
    :try_start_0
    const-string v0, "de.telekom.epub.ui.activities.LightButton"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 980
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

    .line 983
    goto :goto_36

    .line 981
    :catchall_1d
    move-exception v0

    .line 982
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "light button unavailable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_NEWS"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 984
    :goto_36
    return-void
.end method

.method private bindCompact(Landroid/view/View;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lde/telekom/epub/ui/news/NewsItem;)V
    .registers 10

    .line 859
    if-nez p1, :cond_3

    return-void

    .line 860
    :cond_3
    const/16 v0, 0x8

    if-nez p7, :cond_b

    .line 861
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 862
    return-void

    .line 864
    :cond_b
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 865
    if-eqz p4, :cond_25

    .line 866
    invoke-static {p7}, Lde/telekom/epub/ui/news/NewsFeedActivity;->metaText(Lde/telekom/epub/ui/news/NewsItem;)Ljava/lang/String;

    move-result-object p1

    .line 867
    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 868
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_20

    const/4 p1, 0x0

    goto :goto_22

    :cond_20
    const/16 p1, 0x8

    :goto_22
    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 870
    :cond_25
    if-eqz p5, :cond_2c

    iget-object p1, p7, Lde/telekom/epub/ui/news/NewsItem;->title:Ljava/lang/String;

    invoke-virtual {p5, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 871
    :cond_2c
    if-eqz p6, :cond_42

    .line 872
    invoke-static {p7}, Lde/telekom/epub/ui/news/NewsFeedActivity;->summaryText(Lde/telekom/epub/ui/news/NewsItem;)Ljava/lang/String;

    move-result-object p1

    .line 873
    invoke-virtual {p6, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 874
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_3d

    const/4 p1, 0x0

    goto :goto_3f

    :cond_3d
    const/16 p1, 0x8

    :goto_3f
    invoke-virtual {p6, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 876
    :cond_42
    iget-object p1, p7, Lde/telekom/epub/ui/news/NewsItem;->imageUrl:Ljava/lang/String;

    if-eqz p1, :cond_50

    iget-object p1, p7, Lde/telekom/epub/ui/news/NewsItem;->imageUrl:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_50

    const/4 p1, 0x1

    goto :goto_51

    :cond_50
    const/4 p1, 0x0

    .line 877
    :goto_51
    if-eqz p2, :cond_63

    .line 878
    if-eqz p1, :cond_60

    .line 879
    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 880
    iget-object p4, p7, Lde/telekom/epub/ui/news/NewsItem;->imageUrl:Ljava/lang/String;

    const/16 p5, 0xa0

    invoke-static {p0, p4, p5, p2}, Lde/telekom/epub/ui/news/ImageLoader;->load(Landroid/content/Context;Ljava/lang/String;ILandroid/widget/ImageView;)V

    goto :goto_63

    .line 882
    :cond_60
    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 885
    :cond_63
    :goto_63
    if-eqz p3, :cond_75

    .line 886
    if-eqz p1, :cond_6b

    .line 887
    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_75

    .line 889
    :cond_6b
    invoke-static {p7}, Lde/telekom/epub/ui/news/NewsFeedActivity;->categoryLabel(Lde/telekom/epub/ui/news/NewsItem;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 890
    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 893
    :cond_75
    :goto_75
    return-void
.end method

.method private bindGrid(Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;Lde/telekom/epub/ui/news/NewsItem;)V
    .registers 9

    .line 546
    if-eqz p1, :cond_9f

    iget-object v0, p1, Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;->card:Landroid/view/View;

    if-nez v0, :cond_8

    goto/16 :goto_9f

    .line 547
    :cond_8
    const/16 v0, 0x8

    if-nez p2, :cond_12

    .line 548
    iget-object p1, p1, Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;->card:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 549
    return-void

    .line 551
    :cond_12
    iget-object v1, p1, Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;->card:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 552
    iget-object v1, p1, Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;->meta:Landroid/widget/TextView;

    if-eqz v1, :cond_34

    .line 553
    invoke-static {p2}, Lde/telekom/epub/ui/news/NewsFeedActivity;->metaText(Lde/telekom/epub/ui/news/NewsItem;)Ljava/lang/String;

    move-result-object v1

    .line 554
    iget-object v3, p1, Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;->meta:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 555
    iget-object v3, p1, Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;->meta:Landroid/widget/TextView;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2f

    const/4 v1, 0x0

    goto :goto_31

    :cond_2f
    const/16 v1, 0x8

    :goto_31
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 557
    :cond_34
    iget-object v1, p1, Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;->headline:Landroid/widget/TextView;

    if-eqz v1, :cond_3f

    iget-object v1, p1, Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;->headline:Landroid/widget/TextView;

    iget-object v3, p2, Lde/telekom/epub/ui/news/NewsItem;->title:Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 558
    :cond_3f
    iget-object v1, p1, Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;->summary:Landroid/widget/TextView;

    if-eqz v1, :cond_5b

    .line 559
    invoke-static {p2}, Lde/telekom/epub/ui/news/NewsFeedActivity;->summaryText(Lde/telekom/epub/ui/news/NewsItem;)Ljava/lang/String;

    move-result-object v1

    .line 560
    iget-object v3, p1, Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;->summary:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 561
    iget-object v3, p1, Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;->summary:Landroid/widget/TextView;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_56

    const/4 v1, 0x0

    goto :goto_58

    :cond_56
    const/16 v1, 0x8

    :goto_58
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 563
    :cond_5b
    iget-object v1, p2, Lde/telekom/epub/ui/news/NewsItem;->imageUrl:Ljava/lang/String;

    if-eqz v1, :cond_69

    iget-object v1, p2, Lde/telekom/epub/ui/news/NewsItem;->imageUrl:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_69

    const/4 v1, 0x1

    goto :goto_6a

    :cond_69
    const/4 v1, 0x0

    .line 564
    :goto_6a
    iget-object v3, p1, Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;->image:Landroid/widget/ImageView;

    if-eqz v3, :cond_84

    .line 565
    if-eqz v1, :cond_7f

    .line 566
    iget-object v3, p1, Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;->image:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 567
    iget-object v3, p2, Lde/telekom/epub/ui/news/NewsItem;->imageUrl:Ljava/lang/String;

    const/16 v4, 0xf0

    iget-object v5, p1, Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;->image:Landroid/widget/ImageView;

    invoke-static {p0, v3, v4, v5}, Lde/telekom/epub/ui/news/ImageLoader;->load(Landroid/content/Context;Ljava/lang/String;ILandroid/widget/ImageView;)V

    goto :goto_84

    .line 569
    :cond_7f
    iget-object v3, p1, Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;->image:Landroid/widget/ImageView;

    invoke-virtual {v3, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 572
    :cond_84
    :goto_84
    iget-object v3, p1, Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;->placeholder:Landroid/widget/TextView;

    if-eqz v3, :cond_9e

    .line 573
    if-eqz v1, :cond_90

    .line 574
    iget-object p1, p1, Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;->placeholder:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_9e

    .line 576
    :cond_90
    iget-object v0, p1, Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;->placeholder:Landroid/widget/TextView;

    invoke-static {p2}, Lde/telekom/epub/ui/news/NewsFeedActivity;->categoryLabel(Lde/telekom/epub/ui/news/NewsItem;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 577
    iget-object p1, p1, Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;->placeholder:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 580
    :cond_9e
    :goto_9e
    return-void

    .line 546
    :cond_9f
    :goto_9f
    return-void
.end method

.method private bindHero(Lde/telekom/epub/ui/news/NewsItem;)V
    .registers 11

    .line 773
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroCard:Landroid/view/View;

    if-eqz v0, :cond_14e

    if-nez p1, :cond_8

    goto/16 :goto_14e

    .line 774
    :cond_8
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroSource:Landroid/widget/TextView;

    const/16 v1, 0x8

    const-string v2, ""

    const/4 v3, 0x0

    if-eqz v0, :cond_3f

    .line 775
    iget-object v0, p1, Lde/telekom/epub/ui/news/NewsItem;->source:Ljava/lang/String;

    if-nez v0, :cond_17

    move-object v0, v2

    goto :goto_1d

    :cond_17
    iget-object v0, p1, Lde/telekom/epub/ui/news/NewsItem;->source:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 776
    :goto_1d
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-eqz v4, :cond_35

    invoke-static {v0}, Lde/telekom/epub/ui/news/NewsUi;->isKagiSource(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2a

    goto :goto_35

    .line 780
    :cond_2a
    iget-object v4, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroSource:Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 781
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroSource:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_3f

    .line 777
    :cond_35
    :goto_35
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroSource:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 778
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroSource:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 784
    :cond_3f
    :goto_3f
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroTime:Landroid/widget/TextView;

    if-eqz v0, :cond_5d

    .line 785
    iget-wide v4, p1, Lde/telekom/epub/ui/news/NewsItem;->pubDate:J

    invoke-static {v4, v5}, Lde/telekom/epub/ui/news/NewsUi;->relativeTime(J)Ljava/lang/String;

    move-result-object v0

    .line 786
    iget-object v4, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroTime:Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 787
    iget-object v4, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroTime:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_58

    const/4 v0, 0x0

    goto :goto_5a

    :cond_58
    const/16 v0, 0x8

    :goto_5a
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 789
    :cond_5d
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroPill:Landroid/widget/TextView;

    if-eqz v0, :cond_87

    .line 790
    iget-object v0, p1, Lde/telekom/epub/ui/news/NewsItem;->category:Ljava/lang/String;

    if-nez v0, :cond_67

    move-object v0, v2

    goto :goto_6d

    :cond_67
    iget-object v0, p1, Lde/telekom/epub/ui/news/NewsItem;->category:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 791
    :goto_6d
    iget-object v4, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroPill:Landroid/widget/TextView;

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 792
    iget-object v4, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroPill:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_82

    const/4 v0, 0x0

    goto :goto_84

    :cond_82
    const/16 v0, 0x8

    :goto_84
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 794
    :cond_87
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroHeadline:Landroid/widget/TextView;

    if-eqz v0, :cond_90

    iget-object v4, p1, Lde/telekom/epub/ui/news/NewsItem;->title:Ljava/lang/String;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 796
    :cond_90
    iget-object v0, p1, Lde/telekom/epub/ui/news/NewsItem;->takeaways:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_a1

    iget-object v0, p1, Lde/telekom/epub/ui/news/NewsItem;->takeaways:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_a2

    :cond_a1
    move-object v0, v2

    .line 797
    :goto_a2
    iget-object v4, p1, Lde/telekom/epub/ui/news/NewsItem;->takeaways:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x1

    if-le v4, v5, :cond_b4

    iget-object v4, p1, Lde/telekom/epub/ui/news/NewsItem;->takeaways:Ljava/util/ArrayList;

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    goto :goto_b5

    :cond_b4
    move-object v4, v2

    .line 798
    :goto_b5
    iget-object v6, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroTake1:Landroid/widget/TextView;

    const-string v7, "\u2022 "

    if-eqz v6, :cond_e6

    .line 799
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_d3

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_d4

    :cond_d3
    move-object v8, v2

    :goto_d4
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 800
    iget-object v6, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroTake1:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_e1

    const/4 v0, 0x0

    goto :goto_e3

    :cond_e1
    const/16 v0, 0x8

    :goto_e3
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 802
    :cond_e6
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroTake2:Landroid/widget/TextView;

    if-eqz v0, :cond_113

    .line 803
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_101

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_101
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 804
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroTake2:Landroid/widget/TextView;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_10e

    const/4 v2, 0x0

    goto :goto_110

    :cond_10e
    const/16 v2, 0x8

    :goto_110
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 807
    :cond_113
    iget-object v0, p1, Lde/telekom/epub/ui/news/NewsItem;->imageUrl:Ljava/lang/String;

    if-eqz v0, :cond_120

    iget-object v0, p1, Lde/telekom/epub/ui/news/NewsItem;->imageUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_120

    goto :goto_121

    :cond_120
    const/4 v5, 0x0

    .line 808
    :goto_121
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroImage:Landroid/widget/ImageView;

    if-eqz v0, :cond_137

    .line 809
    if-eqz v5, :cond_134

    .line 810
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 811
    iget-object v0, p1, Lde/telekom/epub/ui/news/NewsItem;->imageUrl:Ljava/lang/String;

    const/16 v2, 0x2bc

    iget-object v4, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroImage:Landroid/widget/ImageView;

    invoke-static {p0, v0, v2, v4}, Lde/telekom/epub/ui/news/ImageLoader;->load(Landroid/content/Context;Ljava/lang/String;ILandroid/widget/ImageView;)V

    goto :goto_137

    .line 813
    :cond_134
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 816
    :cond_137
    :goto_137
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroPlaceholder:Landroid/widget/TextView;

    if-eqz v0, :cond_14d

    .line 817
    if-eqz v5, :cond_141

    .line 818
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_14d

    .line 820
    :cond_141
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->categoryLabel(Lde/telekom/epub/ui/news/NewsItem;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 821
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroPlaceholder:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 824
    :cond_14d
    :goto_14d
    return-void

    .line 773
    :cond_14e
    :goto_14e
    return-void
.end method

.method private buildGrid()V
    .registers 14

    .line 499
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->gridPage:Landroid/widget/LinearLayout;

    if-nez v0, :cond_5

    return-void

    .line 500
    :cond_5
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 501
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->gridCards:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 502
    const-string v0, "news_grid_card"

    const-string v1, "layout"

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/news/NewsUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 503
    if-nez v0, :cond_1f

    .line 504
    const-string v0, "TOLINO_NEWS"

    const-string v1, "news_grid_card layout missing"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 505
    return-void

    .line 507
    :cond_1f
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    .line 508
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {p0, v2}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 509
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_2b
    const/4 v5, 0x2

    if-ge v4, v5, :cond_c8

    .line 510
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 511
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 512
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v7, v3, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 514
    if-lez v4, :cond_42

    iput v2, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 515
    :cond_42
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 516
    const/4 v6, 0x0

    :goto_46
    const/4 v9, 0x3

    if-ge v6, v9, :cond_bf

    .line 517
    invoke-virtual {v1, v0, v5, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v9

    .line 518
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v3, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 520
    if-lez v6, :cond_56

    iput v2, v10, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 521
    :cond_56
    invoke-virtual {v9, v10}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 522
    new-instance v10, Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;

    const/4 v11, 0x0

    invoke-direct {v10, v11}, Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;-><init>(Lde/telekom/epub/ui/news/NewsFeedActivity$1;)V

    .line 523
    iput-object v9, v10, Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;->card:Landroid/view/View;

    .line 524
    const-string v11, "news_grid_image"

    invoke-static {p0, v11}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v9, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/ImageView;

    iput-object v11, v10, Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;->image:Landroid/widget/ImageView;

    .line 525
    nop

    .line 526
    const-string v11, "news_grid_placeholder"

    invoke-static {p0, v11}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v11

    .line 525
    invoke-virtual {v9, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/TextView;

    iput-object v11, v10, Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;->placeholder:Landroid/widget/TextView;

    .line 527
    const-string v11, "news_grid_meta"

    invoke-static {p0, v11}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v9, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/TextView;

    iput-object v11, v10, Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;->meta:Landroid/widget/TextView;

    .line 528
    nop

    .line 529
    const-string v11, "news_grid_headline"

    invoke-static {p0, v11}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v11

    .line 528
    invoke-virtual {v9, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/TextView;

    iput-object v11, v10, Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;->headline:Landroid/widget/TextView;

    .line 530
    const-string v11, "news_grid_summary"

    invoke-static {p0, v11}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v9, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/TextView;

    iput-object v11, v10, Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;->summary:Landroid/widget/TextView;

    .line 531
    mul-int/lit8 v11, v4, 0x3

    add-int/2addr v11, v6

    .line 532
    new-instance v12, Lde/telekom/epub/ui/news/NewsFeedActivity$14;

    invoke-direct {v12, p0, v11}, Lde/telekom/epub/ui/news/NewsFeedActivity$14;-><init>(Lde/telekom/epub/ui/news/NewsFeedActivity;I)V

    invoke-virtual {v9, v12}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 538
    iget-object v11, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->gridCards:Ljava/util/ArrayList;

    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 539
    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 516
    add-int/lit8 v6, v6, 0x1

    goto :goto_46

    .line 541
    :cond_bf
    iget-object v6, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->gridPage:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 509
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_2b

    .line 543
    :cond_c8
    return-void
.end method

.method private static categoryLabel(Lde/telekom/epub/ui/news/NewsItem;)Ljava/lang/String;
    .registers 4

    .line 827
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsItem;->category:Ljava/lang/String;

    const-string v1, ""

    if-nez v0, :cond_8

    move-object v0, v1

    goto :goto_e

    :cond_8
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsItem;->category:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 828
    :goto_e
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_20

    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsItem;->source:Ljava/lang/String;

    if-nez v0, :cond_19

    goto :goto_1f

    :cond_19
    iget-object p0, p0, Lde/telekom/epub/ui/news/NewsItem;->source:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    :goto_1f
    move-object v0, v1

    .line 829
    :cond_20
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_28

    const-string v0, "NEWS"

    .line 830
    :cond_28
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, p0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private computeTimelinePageStarts(II)[I
    .registers 14

    .line 614
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 615
    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {p0, v1}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {p0, v2}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    add-int/2addr v1, v2

    .line 616
    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {p1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    .line 617
    const/4 v2, 0x0

    invoke-static {v2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 618
    new-array v4, v0, [I

    .line 619
    nop

    .line 620
    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 621
    :goto_23
    if-ge v5, v0, :cond_56

    .line 622
    add-int/lit8 v7, v6, 0x1

    aput v5, v4, v6

    .line 623
    nop

    .line 624
    const/4 v6, 0x0

    const/4 v8, 0x0

    .line 625
    :goto_2c
    if-ge v5, v0, :cond_54

    .line 626
    iget-object v9, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;

    invoke-virtual {v9, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lde/telekom/epub/ui/news/NewsItem;

    invoke-direct {p0, v9}, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineRow(Lde/telekom/epub/ui/news/NewsItem;)Landroid/view/View;

    move-result-object v9

    .line 627
    invoke-virtual {v9, p1, v3}, Landroid/view/View;->measure(II)V

    .line 628
    invoke-virtual {v9}, Landroid/view/View;->getMeasuredHeight()I

    move-result v9

    .line 629
    if-nez v6, :cond_45

    const/4 v10, 0x0

    goto :goto_46

    :cond_45
    move v10, v1

    :goto_46
    add-int/2addr v10, v9

    .line 630
    if-lez v6, :cond_4e

    add-int v9, v8, v10

    if-le v9, p2, :cond_4e

    goto :goto_54

    .line 631
    :cond_4e
    add-int/2addr v8, v10

    .line 632
    add-int/lit8 v6, v6, 0x1

    .line 633
    add-int/lit8 v5, v5, 0x1

    .line 634
    goto :goto_2c

    .line 635
    :cond_54
    :goto_54
    move v6, v7

    goto :goto_23

    .line 636
    :cond_56
    new-array p1, v6, [I

    .line 637
    invoke-static {v4, v2, p1, v2, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 638
    return-object p1
.end method

.method private isTimeline()Z
    .registers 3

    .line 423
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->category:Ljava/lang/String;

    .line 424
    invoke-static {v0}, Lde/telekom/epub/ui/news/FeedRepository;->normalizeCategory(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 423
    const-string v1, "Today in History"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private isTouchInContent(FF)Z
    .registers 7

    .line 951
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->contentArea:Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_3f

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_c

    goto :goto_3f

    .line 952
    :cond_c
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 953
    iget-object v2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->contentArea:Landroid/view/View;

    invoke-virtual {v2, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 954
    aget v2, v0, v1

    int-to-float v3, v2

    cmpl-float v3, p1, v3

    if-ltz v3, :cond_3d

    iget-object v3, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->contentArea:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    add-int/2addr v2, v3

    int-to-float v2, v2

    cmpg-float p1, p1, v2

    if-gtz p1, :cond_3d

    const/4 p1, 0x1

    aget v0, v0, p1

    int-to-float v2, v0

    cmpl-float v2, p2, v2

    if-ltz v2, :cond_3d

    iget-object v2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->contentArea:Landroid/view/View;

    .line 955
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    add-int/2addr v0, v2

    int-to-float v0, v0

    cmpg-float p2, p2, v0

    if-gtz p2, :cond_3d

    const/4 v1, 0x1

    goto :goto_3e

    :cond_3d
    nop

    .line 954
    :goto_3e
    return v1

    .line 951
    :cond_3f
    :goto_3f
    return v1
.end method

.method private makePill(Ljava/lang/String;)Landroid/widget/TextView;
    .registers 7

    .line 314
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 315
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 316
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 318
    const/4 v1, 0x2

    const/high16 v2, 0x41880000    # 17.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 319
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 320
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 321
    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {p0, v1}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {p0, v3}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 322
    invoke-static {p0, v1}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v3}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 321
    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 323
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 324
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 325
    const-string v1, "news_pill_bg"

    const-string v2, "drawable"

    invoke-static {p0, v1, v2}, Lde/telekom/epub/ui/news/NewsUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 326
    if-eqz v1, :cond_4c

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 327
    :cond_4c
    const-string v1, "news_pill_text"

    const-string v2, "color"

    invoke-static {p0, v1, v2}, Lde/telekom/epub/ui/news/NewsUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 328
    if-eqz v1, :cond_61

    invoke-virtual {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 329
    :cond_61
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 331
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {p0, v2}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 332
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 333
    new-instance v1, Lde/telekom/epub/ui/news/NewsFeedActivity$11;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity$11;-><init>(Lde/telekom/epub/ui/news/NewsFeedActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 345
    return-object v0
.end method

.method private static metaText(Lde/telekom/epub/ui/news/NewsItem;)Ljava/lang/String;
    .registers 4

    .line 834
    iget-wide v0, p0, Lde/telekom/epub/ui/news/NewsItem;->pubDate:J

    invoke-static {v0, v1}, Lde/telekom/epub/ui/news/NewsUi;->relativeTime(J)Ljava/lang/String;

    move-result-object v0

    .line 835
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsItem;->source:Ljava/lang/String;

    const-string v2, ""

    if-nez v1, :cond_e

    move-object p0, v2

    goto :goto_14

    :cond_e
    iget-object p0, p0, Lde/telekom/epub/ui/news/NewsItem;->source:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 836
    :goto_14
    invoke-static {p0}, Lde/telekom/epub/ui/news/NewsUi;->isKagiSource(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1b

    goto :goto_1c

    :cond_1b
    move-object v2, p0

    .line 837
    :goto_1c
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_40

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_40

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " \u00b7 "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 838
    :cond_40
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_47

    move-object v0, v2

    :cond_47
    return-object v0
.end method

.method private openCompact(I)V
    .registers 3

    .line 590
    iget v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->page:I

    if-nez v0, :cond_1d

    const/4 v0, 0x1

    if-le p1, v0, :cond_8

    goto :goto_1d

    .line 591
    :cond_8
    add-int/2addr p1, v0

    .line 592
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_1c

    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/news/NewsItem;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->openReader(Lde/telekom/epub/ui/news/NewsItem;)V

    .line 593
    :cond_1c
    return-void

    .line 590
    :cond_1d
    :goto_1d
    return-void
.end method

.method private openGrid(I)V
    .registers 3

    .line 583
    iget v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->page:I

    if-gtz v0, :cond_5

    return-void

    .line 584
    :cond_5
    add-int/lit8 v0, v0, -0x1

    mul-int/lit8 v0, v0, 0x6

    add-int/lit8 v0, v0, 0x3

    .line 585
    add-int/2addr v0, p1

    .line 586
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge v0, p1, :cond_1f

    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/news/NewsItem;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->openReader(Lde/telekom/epub/ui/news/NewsItem;)V

    .line 587
    :cond_1f
    return-void
.end method

.method private openReader(Lde/telekom/epub/ui/news/NewsItem;)V
    .registers 6

    .line 896
    if-nez p1, :cond_3

    return-void

    .line 897
    :cond_3
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/news/NewsReaderActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 898
    const-string v1, "title"

    iget-object v2, p1, Lde/telekom/epub/ui/news/NewsItem;->title:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 899
    const-string v1, "link"

    iget-object v2, p1, Lde/telekom/epub/ui/news/NewsItem;->link:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 900
    const-string v1, "source"

    iget-object v2, p1, Lde/telekom/epub/ui/news/NewsItem;->source:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 901
    const-string v1, "category"

    iget-object v2, p1, Lde/telekom/epub/ui/news/NewsItem;->category:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 902
    const-string v1, "feedTitle"

    iget-object v2, p1, Lde/telekom/epub/ui/news/NewsItem;->feedTitle:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 903
    const-string v1, "date"

    iget-wide v2, p1, Lde/telekom/epub/ui/news/NewsItem;->pubDate:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 904
    const-string v1, "image"

    iget-object v2, p1, Lde/telekom/epub/ui/news/NewsItem;->imageUrl:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 905
    const-string v1, "body"

    iget-object v2, p1, Lde/telekom/epub/ui/news/NewsItem;->body:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 906
    const-string v1, "takeaways"

    iget-object v2, p1, Lde/telekom/epub/ui/news/NewsItem;->takeaways:Ljava/util/ArrayList;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 907
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "open reader "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p1, p1, Lde/telekom/epub/ui/news/NewsItem;->link:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "TOLINO_NEWS"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 908
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->startActivity(Landroid/content/Intent;)V

    .line 909
    return-void
.end method

.method private openSettings()V
    .registers 3

    .line 365
    new-instance v0, Lde/telekom/epub/ui/news/FeedSettingsDialog;

    new-instance v1, Lde/telekom/epub/ui/news/NewsFeedActivity$12;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/news/NewsFeedActivity$12;-><init>(Lde/telekom/epub/ui/news/NewsFeedActivity;)V

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/news/FeedSettingsDialog;-><init>(Landroid/content/Context;Lde/telekom/epub/ui/news/FeedSettingsDialog$Listener;)V

    .line 374
    invoke-virtual {v0}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->show()V

    .line 375
    return-void
.end method

.method private pageCount()I
    .registers 4

    .line 428
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 429
    if-gtz v0, :cond_a

    const/4 v0, 0x0

    return v0

    .line 430
    :cond_a
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->isTimeline()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1a

    .line 431
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineStarts()[I

    move-result-object v0

    .line 432
    array-length v1, v0

    if-lez v1, :cond_19

    array-length v2, v0

    :cond_19
    return v2

    .line 434
    :cond_1a
    const/4 v1, 0x3

    if-gt v0, v1, :cond_1e

    return v2

    .line 435
    :cond_1e
    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x6

    sub-int/2addr v0, v2

    div-int/lit8 v0, v0, 0x6

    add-int/2addr v0, v2

    return v0
.end method

.method private rebuildPills()V
    .registers 8

    .line 287
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->pillsBox:Landroid/widget/LinearLayout;

    if-nez v0, :cond_5

    return-void

    .line 288
    :cond_5
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 289
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 290
    const-string v1, "ALL"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 291
    iget-object v2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->categories:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 292
    iget-object v2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->category:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 293
    iget-object v3, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->categories:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_23
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_3a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 294
    iget-object v6, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->category:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_39

    const/4 v2, 0x1

    .line 295
    :cond_39
    goto :goto_23

    .line 296
    :cond_3a
    if-nez v2, :cond_3e

    iput-object v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->category:Ljava/lang/String;

    .line 297
    :cond_3e
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_42
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_58

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 298
    iget-object v2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->pillsBox:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->makePill(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 299
    goto :goto_42

    .line 301
    :cond_58
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->pillsBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    .line 302
    if-lez v0, :cond_78

    .line 303
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->pillsBox:Landroid/widget/LinearLayout;

    sub-int/2addr v0, v5

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 304
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 305
    instance-of v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v2, :cond_78

    .line 306
    move-object v2, v1

    check-cast v2, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v3, 0x0

    iput v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 307
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 310
    :cond_78
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->updatePillSelection()V

    .line 311
    return-void
.end method

.method private registerStatus()V
    .registers 4

    .line 987
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_5

    return-void

    .line 988
    :cond_5
    new-instance v0, Lde/telekom/epub/ui/news/NewsFeedActivity$17;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/news/NewsFeedActivity$17;-><init>(Lde/telekom/epub/ui/news/NewsFeedActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 995
    :try_start_c
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 996
    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 997
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 998
    const-string v1, "android.net.wifi.RSSI_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 999
    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1000
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_2a
    .catchall {:try_start_c .. :try_end_2a} :catchall_2b

    .line 1003
    goto :goto_44

    .line 1001
    :catchall_2b
    move-exception v0

    .line 1002
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "status receiver failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_NEWS"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1004
    :goto_44
    return-void
.end method

.method private renderPage()V
    .registers 10

    .line 466
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 467
    :cond_9
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->isTimeline()Z

    move-result v0

    const/16 v1, 0x8

    if-eqz v0, :cond_23

    .line 468
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->pageView:Landroid/view/View;

    if-eqz v0, :cond_18

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 469
    :cond_18
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->gridPage:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1f

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 470
    :cond_1f
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->renderTimeline()V

    .line 471
    return-void

    .line 473
    :cond_23
    iget v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->page:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v0, :cond_9b

    .line 474
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->gridPage:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_31

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 475
    :cond_31
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->pageView:Landroid/view/View;

    if-eqz v0, :cond_38

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 476
    :cond_38
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/news/NewsItem;

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->bindHero(Lde/telekom/epub/ui/news/NewsItem;)V

    .line 477
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-le v0, v4, :cond_55

    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/news/NewsItem;

    move-object v7, v0

    goto :goto_56

    :cond_55
    move-object v7, v2

    .line 478
    :goto_56
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x2

    if-le v0, v1, :cond_69

    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/news/NewsItem;

    move-object v8, v0

    goto :goto_6a

    :cond_69
    move-object v8, v2

    .line 479
    :goto_6a
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact1Card:Landroid/view/View;

    iget-object v2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact1Image:Landroid/widget/ImageView;

    iget-object v3, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact1Placeholder:Landroid/widget/TextView;

    iget-object v4, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact1Meta:Landroid/widget/TextView;

    iget-object v5, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact1Headline:Landroid/widget/TextView;

    iget-object v6, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact1Summary:Landroid/widget/TextView;

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lde/telekom/epub/ui/news/NewsFeedActivity;->bindCompact(Landroid/view/View;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lde/telekom/epub/ui/news/NewsItem;)V

    .line 481
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact2Card:Landroid/view/View;

    iget-object v2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact2Image:Landroid/widget/ImageView;

    iget-object v3, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact2Placeholder:Landroid/widget/TextView;

    iget-object v4, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact2Meta:Landroid/widget/TextView;

    iget-object v5, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact2Headline:Landroid/widget/TextView;

    iget-object v6, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact2Summary:Landroid/widget/TextView;

    move-object v7, v8

    invoke-direct/range {v0 .. v7}, Lde/telekom/epub/ui/news/NewsFeedActivity;->bindCompact(Landroid/view/View;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lde/telekom/epub/ui/news/NewsItem;)V

    .line 483
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact3Card:Landroid/view/View;

    iget-object v2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact3Image:Landroid/widget/ImageView;

    iget-object v3, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact3Placeholder:Landroid/widget/TextView;

    iget-object v4, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact3Meta:Landroid/widget/TextView;

    iget-object v5, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact3Headline:Landroid/widget/TextView;

    iget-object v6, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact3Summary:Landroid/widget/TextView;

    const/4 v7, 0x0

    invoke-direct/range {v0 .. v7}, Lde/telekom/epub/ui/news/NewsFeedActivity;->bindCompact(Landroid/view/View;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lde/telekom/epub/ui/news/NewsItem;)V

    .line 485
    goto :goto_db

    .line 487
    :cond_9b
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->pageView:Landroid/view/View;

    if-eqz v0, :cond_a2

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 488
    :cond_a2
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->gridPage:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_a9

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 489
    :cond_a9
    iget v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->page:I

    sub-int/2addr v0, v4

    mul-int/lit8 v0, v0, 0x6

    add-int/lit8 v0, v0, 0x3

    .line 490
    nop

    :goto_b1
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->gridCards:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v3, v1, :cond_db

    .line 491
    add-int v1, v0, v3

    iget-object v4, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v1, v4, :cond_cc

    iget-object v4, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/news/NewsItem;

    goto :goto_cd

    :cond_cc
    move-object v1, v2

    .line 492
    :goto_cd
    iget-object v4, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->gridCards:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;

    invoke-direct {p0, v4, v1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->bindGrid(Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;Lde/telekom/epub/ui/news/NewsItem;)V

    .line 490
    add-int/lit8 v3, v3, 0x1

    goto :goto_b1

    .line 495
    :cond_db
    :goto_db
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->rootView:Landroid/view/View;

    if-eqz v0, :cond_e2

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 496
    :cond_e2
    return-void
.end method

.method private renderTimeline()V
    .registers 8

    .line 642
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineRows:Landroid/widget/LinearLayout;

    if-nez v0, :cond_5

    return-void

    .line 643
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 644
    if-nez v0, :cond_e

    return-void

    .line 645
    :cond_e
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineRows:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v1

    .line 646
    iget-object v2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineRows:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v2

    .line 647
    const/4 v3, 0x1

    if-lez v1, :cond_88

    if-gtz v2, :cond_20

    goto :goto_88

    .line 663
    :cond_20
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineStarts()[I

    move-result-object v1

    .line 664
    array-length v2, v1

    if-nez v2, :cond_28

    return-void

    .line 665
    :cond_28
    iget v2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->page:I

    array-length v4, v1

    if-lt v2, v4, :cond_31

    array-length v2, v1

    sub-int/2addr v2, v3

    iput v2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->page:I

    .line 666
    :cond_31
    iget v2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->page:I

    if-gez v2, :cond_38

    const/4 v2, 0x0

    iput v2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->page:I

    .line 667
    :cond_38
    iget-object v2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineRows:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 668
    iget v2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->page:I

    aget v4, v1, v2

    .line 669
    add-int/lit8 v5, v2, 0x1

    array-length v6, v1

    if-ge v5, v6, :cond_49

    add-int/2addr v2, v3

    aget v0, v1, v2

    .line 670
    :cond_49
    :goto_49
    if-ge v4, v0, :cond_82

    .line 671
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineRows:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/news/NewsItem;

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineRow(Lde/telekom/epub/ui/news/NewsItem;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 672
    add-int/lit8 v4, v4, 0x1

    if-ge v4, v0, :cond_49

    .line 673
    new-instance v1, Lde/telekom/epub/ui/news/TimelineDivider;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/news/TimelineDivider;-><init>(Landroid/content/Context;)V

    .line 674
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 675
    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {p0, v3}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    const/4 v5, -0x1

    invoke-direct {v2, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 676
    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p0, v3}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 677
    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 678
    iget-object v2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineRows:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_49

    .line 681
    :cond_82
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineRows:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->requestLayout()V

    .line 682
    return-void

    .line 648
    :cond_88
    :goto_88
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineRows:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 649
    iput-boolean v3, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelinePendingLayout:Z

    .line 650
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineRows:Landroid/widget/LinearLayout;

    new-instance v1, Lde/telekom/epub/ui/news/NewsFeedActivity$15;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/news/NewsFeedActivity$15;-><init>(Lde/telekom/epub/ui/news/NewsFeedActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    .line 661
    return-void
.end method

.method private scrollPillIntoView(Landroid/view/View;)V
    .registers 4

    .line 359
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->pillsScroll:Landroid/widget/HorizontalScrollView;

    if-eqz v0, :cond_1d

    if-nez p1, :cond_7

    goto :goto_1d

    .line 360
    :cond_7
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result p1

    const/high16 v0, 0x41a00000    # 20.0f

    invoke-static {p0, v0}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    sub-int/2addr p1, v0

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 361
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->pillsScroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v1, p1, v0}, Landroid/widget/HorizontalScrollView;->scrollTo(II)V

    .line 362
    return-void

    .line 359
    :cond_1d
    :goto_1d
    return-void
.end method

.method private setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V
    .registers 4

    .line 1052
    const-string v0, "drawable"

    invoke-static {p0, p2, v0}, Lde/telekom/epub/ui/news/NewsUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 1053
    if-eqz p2, :cond_b

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1054
    :cond_b
    return-void
.end method

.method private showStatus(Ljava/lang/String;)V
    .registers 3

    .line 417
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->statusView:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 418
    :cond_5
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 419
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->statusView:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 420
    return-void
.end method

.method private startLoad()V
    .registers 4

    .line 378
    iget v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->loadGen:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->loadGen:I

    .line 379
    iput-boolean v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->loading:Z

    .line 380
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;

    .line 381
    const/4 v1, 0x0

    iput-object v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineStartsCache:[I

    .line 382
    const/4 v1, 0x0

    iput-boolean v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelinePendingLayout:Z

    .line 383
    iput v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->page:I

    .line 384
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->pageView:Landroid/view/View;

    const/16 v2, 0x8

    if-eqz v1, :cond_20

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 385
    :cond_20
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->gridPage:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_27

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 386
    :cond_27
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelinePage:Landroid/view/View;

    if-eqz v1, :cond_2e

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 387
    :cond_2e
    const-string v1, "Loading news..."

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->showStatus(Ljava/lang/String;)V

    .line 388
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->updatePager()V

    .line 389
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "startLoad "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->category:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " gen="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TOLINO_NEWS"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 390
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->category:Ljava/lang/String;

    new-instance v2, Lde/telekom/epub/ui/news/NewsFeedActivity$13;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/news/NewsFeedActivity$13;-><init>(Lde/telekom/epub/ui/news/NewsFeedActivity;I)V

    invoke-static {p0, v1, v2}, Lde/telekom/epub/ui/news/FeedRepository;->load(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/ui/news/FeedRepository$LoadCallback;)V

    .line 414
    return-void
.end method

.method private static summaryText(Lde/telekom/epub/ui/news/NewsItem;)Ljava/lang/String;
    .registers 5

    .line 842
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 843
    :cond_5
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsItem;->takeaways:Ljava/util/ArrayList;

    const/4 v2, 0x0

    if-eqz v1, :cond_3e

    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsItem;->takeaways:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_3e

    .line 844
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsItem;->takeaways:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 845
    if-eqz v1, :cond_3e

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_3e

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u2022 "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 847
    :cond_3e
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsItem;->body:Ljava/lang/String;

    if-nez v1, :cond_44

    move-object p0, v0

    goto :goto_4a

    :cond_44
    iget-object p0, p0, Lde/telekom/epub/ui/news/NewsItem;->body:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 848
    :goto_4a
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_51

    return-object v0

    .line 849
    :cond_51
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x8c

    if-le v0, v1, :cond_80

    .line 850
    const/16 v0, 0x20

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v0

    .line 851
    const/16 v3, 0x50

    if-ge v0, v3, :cond_64

    goto :goto_65

    :cond_64
    move v1, v0

    .line 852
    :goto_65
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\u2026"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 854
    :cond_80
    return-object p0
.end method

.method private timelineRow(Lde/telekom/epub/ui/news/NewsItem;)Landroid/view/View;
    .registers 12

    .line 685
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 686
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 687
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    .line 688
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 691
    new-instance v2, Lde/telekom/epub/ui/news/TimelineRail;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/news/TimelineRail;-><init>(Landroid/content/Context;)V

    .line 692
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42180000    # 38.0f

    invoke-static {p0, v5}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v3, v5, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 694
    iget-object v3, p1, Lde/telekom/epub/ui/news/NewsItem;->title:Ljava/lang/String;

    invoke-static {v3}, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineYear(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 695
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 696
    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 697
    const/high16 v3, 0x41b80000    # 23.0f

    const/4 v6, 0x2

    invoke-virtual {v5, v6, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 698
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 699
    const/high16 v3, -0x1000000

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 700
    const/high16 v7, 0x40c00000    # 6.0f

    invoke-static {p0, v7}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v5, v1, v1, v1, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 701
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 702
    const/high16 v9, 0x428c0000    # 70.0f

    invoke-static {p0, v9}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-direct {v8, v9, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 701
    invoke-virtual {v0, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 704
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 705
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineText(Lde/telekom/epub/ui/news/NewsItem;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {v5, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 706
    const/high16 p1, 0x41880000    # 17.0f

    invoke-virtual {v5, v6, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 707
    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 708
    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setLinkTextColor(I)V

    .line 709
    const/4 p1, 0x0

    const/high16 v3, 0x3fa00000    # 1.25f

    invoke-virtual {v5, p1, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 710
    invoke-static {p0, v7}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {v5, v1, v1, v1, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 711
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p1, v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v5, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 714
    nop

    .line 715
    new-instance p1, Lde/telekom/epub/ui/news/NewsFeedActivity$16;

    invoke-direct {p1, p0, v0, v2}, Lde/telekom/epub/ui/news/NewsFeedActivity$16;-><init>(Lde/telekom/epub/ui/news/NewsFeedActivity;Landroid/view/View;Lde/telekom/epub/ui/news/TimelineRail;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    .line 726
    return-object v0
.end method

.method private timelineStarts()[I
    .registers 6

    .line 596
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 597
    const/4 v1, 0x0

    if-lez v0, :cond_3e

    iget-object v2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineRows:Landroid/widget/LinearLayout;

    if-nez v2, :cond_e

    goto :goto_3e

    .line 598
    :cond_e
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v2

    .line 599
    iget-object v3, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineRows:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v3

    .line 600
    if-lez v2, :cond_3b

    if-gtz v3, :cond_1d

    goto :goto_3b

    .line 601
    :cond_1d
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineStartsCache:[I

    if-eqz v1, :cond_2e

    iget v4, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineCacheW:I

    if-ne v4, v2, :cond_2e

    iget v4, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineCacheH:I

    if-ne v4, v3, :cond_2e

    iget v4, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineCacheCount:I

    if-ne v4, v0, :cond_2e

    .line 603
    return-object v1

    .line 605
    :cond_2e
    invoke-direct {p0, v2, v3}, Lde/telekom/epub/ui/news/NewsFeedActivity;->computeTimelinePageStarts(II)[I

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineStartsCache:[I

    .line 606
    iput v2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineCacheW:I

    .line 607
    iput v3, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineCacheH:I

    .line 608
    iput v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineCacheCount:I

    .line 609
    return-object v1

    .line 600
    :cond_3b
    :goto_3b
    new-array v0, v1, [I

    return-object v0

    .line 597
    :cond_3e
    :goto_3e
    new-array v0, v1, [I

    return-object v0
.end method

.method private timelineText(Lde/telekom/epub/ui/news/NewsItem;)Ljava/lang/CharSequence;
    .registers 12

    .line 737
    iget-object v0, p1, Lde/telekom/epub/ui/news/NewsItem;->html:Ljava/lang/String;

    const-string v1, ""

    if-nez v0, :cond_8

    move-object v0, v1

    goto :goto_a

    :cond_8
    iget-object v0, p1, Lde/telekom/epub/ui/news/NewsItem;->html:Ljava/lang/String;

    .line 739
    :goto_a
    :try_start_a
    const-string v2, "(?is)<img[^>]*>"

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_10
    .catchall {:try_start_a .. :try_end_10} :catchall_11

    goto :goto_12

    .line 740
    :catchall_11
    move-exception v2

    :goto_12
    nop

    .line 742
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    if-lez v2, :cond_27

    .line 744
    :try_start_1e
    invoke-static {v0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1
    :try_end_22
    .catchall {:try_start_1e .. :try_end_22} :catchall_23

    .line 747
    :goto_22
    goto :goto_51

    .line 745
    :catchall_23
    move-exception v0

    .line 746
    iget-object p1, p1, Lde/telekom/epub/ui/news/NewsItem;->body:Ljava/lang/String;

    goto :goto_22

    .line 748
    :cond_27
    iget-object v0, p1, Lde/telekom/epub/ui/news/NewsItem;->body:Ljava/lang/String;

    if-eqz v0, :cond_36

    iget-object v0, p1, Lde/telekom/epub/ui/news/NewsItem;->body:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_36

    .line 749
    iget-object p1, p1, Lde/telekom/epub/ui/news/NewsItem;->body:Ljava/lang/String;

    goto :goto_51

    .line 751
    :cond_36
    iget-object v0, p1, Lde/telekom/epub/ui/news/NewsItem;->title:Ljava/lang/String;

    if-nez v0, :cond_3c

    const/4 v0, -0x1

    goto :goto_44

    :cond_3c
    iget-object v0, p1, Lde/telekom/epub/ui/news/NewsItem;->title:Ljava/lang/String;

    const/16 v2, 0x3a

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 752
    :goto_44
    iget-object p1, p1, Lde/telekom/epub/ui/news/NewsItem;->title:Ljava/lang/String;

    if-lez v0, :cond_51

    add-int/2addr v0, v3

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 754
    :cond_51
    :goto_51
    instance-of v0, p1, Landroid/text/Spannable;

    if-eqz v0, :cond_88

    .line 755
    move-object v0, p1

    check-cast v0, Landroid/text/Spannable;

    .line 756
    invoke-interface {v0}, Landroid/text/Spannable;->length()I

    move-result v2

    const-class v4, Landroid/text/style/URLSpan;

    const/4 v5, 0x0

    invoke-interface {v0, v5, v2, v4}, Landroid/text/Spannable;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/text/style/URLSpan;

    .line 757
    if-eqz v2, :cond_88

    .line 758
    array-length v4, v2

    :goto_68
    if-ge v5, v4, :cond_88

    aget-object v6, v2, v5

    .line 759
    invoke-interface {v0, v6}, Landroid/text/Spannable;->getSpanStart(Ljava/lang/Object;)I

    move-result v7

    .line 760
    invoke-interface {v0, v6}, Landroid/text/Spannable;->getSpanEnd(Ljava/lang/Object;)I

    move-result v8

    .line 761
    invoke-interface {v0, v6}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    .line 762
    if-ltz v7, :cond_85

    if-le v8, v7, :cond_85

    .line 763
    new-instance v6, Landroid/text/style/StyleSpan;

    invoke-direct {v6, v3}, Landroid/text/style/StyleSpan;-><init>(I)V

    const/16 v9, 0x21

    invoke-interface {v0, v6, v7, v8, v9}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    .line 758
    :cond_85
    add-int/lit8 v5, v5, 0x1

    goto :goto_68

    .line 769
    :cond_88
    if-nez p1, :cond_8b

    goto :goto_8c

    :cond_8b
    move-object v1, p1

    :goto_8c
    return-object v1
.end method

.method private static timelineYear(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 730
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 731
    :cond_5
    const/16 v1, 0x3a

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 732
    if-lez v1, :cond_17

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 733
    :cond_17
    return-object v0
.end method

.method private turnPage(I)V
    .registers 5

    .line 449
    iget-boolean v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->loading:Z

    if-eqz v0, :cond_5

    return-void

    .line 450
    :cond_5
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->pageCount()I

    move-result v0

    .line 451
    const/4 v1, 0x1

    if-gt v0, v1, :cond_d

    return-void

    .line 452
    :cond_d
    iget v2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->page:I

    add-int/2addr v2, p1

    .line 453
    if-ltz v2, :cond_53

    if-lt v2, v0, :cond_15

    goto :goto_53

    .line 454
    :cond_15
    iput v2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->page:I

    .line 455
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->renderPage()V

    .line 456
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->updatePager()V

    .line 457
    iget p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->turns:I

    add-int/2addr p1, v1

    iput p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->turns:I

    .line 458
    const/4 v2, 0x4

    if-lt p1, v2, :cond_2d

    .line 459
    const/4 p1, 0x0

    iput p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->turns:I

    .line 460
    iget-object v2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->rootView:Landroid/view/View;

    invoke-static {v2, p1}, Lde/telekom/epub/ui/news/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 462
    :cond_2d
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "page "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->page:I

    add-int/2addr v2, v1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "/"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TOLINO_NEWS"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 463
    return-void

    .line 453
    :cond_53
    :goto_53
    return-void
.end method

.method private updateBatteryIcon()V
    .registers 7

    .line 1031
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->batteryIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 1032
    :cond_5
    const-string v0, "head_battery_full"

    .line 1034
    :try_start_7
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v1

    .line 1035
    if-eqz v1, :cond_53

    .line 1036
    const-string v2, "status"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 1037
    const-string v4, "level"

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 1038
    const-string v4, "scale"

    const/16 v5, 0x64

    invoke-virtual {v1, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 1039
    if-gtz v1, :cond_2e

    const/16 v1, 0x64

    .line 1040
    :cond_2e
    mul-int/lit8 v3, v3, 0x64

    div-int/2addr v3, v1

    .line 1041
    const/4 v1, 0x2

    if-ne v2, v1, :cond_37

    const-string v0, "head_battery_charging"

    goto :goto_53

    .line 1042
    :cond_37
    const/4 v1, 0x5

    if-gt v3, v1, :cond_3d

    const-string v0, "head_battery_empty"

    goto :goto_53

    .line 1043
    :cond_3d
    const/16 v1, 0x14

    if-gt v3, v1, :cond_44

    const-string v0, "head_battery_low"

    goto :goto_53

    .line 1044
    :cond_44
    const/16 v1, 0x32

    if-gt v3, v1, :cond_4b

    const-string v0, "head_battery_medium1"

    goto :goto_53

    .line 1045
    :cond_4b
    const/16 v1, 0x5a

    if-gt v3, v1, :cond_53

    const-string v0, "head_battery_medium2"
    :try_end_51
    .catchall {:try_start_7 .. :try_end_51} :catchall_52

    goto :goto_53

    .line 1047
    :catchall_52
    move-exception v1

    :cond_53
    :goto_53
    nop

    .line 1048
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->batteryIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 1049
    return-void
.end method

.method private updatePager()V
    .registers 6

    .line 439
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->pageCount()I

    move-result v0

    .line 440
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->pageLabel:Landroid/widget/TextView;

    const/4 v2, 0x1

    if-eqz v1, :cond_2e

    .line 441
    if-gtz v0, :cond_11

    const-string v3, "0 of 0"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2e

    .line 442
    :cond_11
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->page:I

    add-int/2addr v4, v2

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

    .line 444
    :cond_2e
    :goto_2e
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->prevButton:Landroid/view/View;

    const/4 v3, 0x0

    if-eqz v1, :cond_41

    iget-boolean v4, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->loading:Z

    if-nez v4, :cond_3d

    iget v4, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->page:I

    if-lez v4, :cond_3d

    const/4 v4, 0x1

    goto :goto_3e

    :cond_3d
    const/4 v4, 0x0

    :goto_3e
    invoke-virtual {v1, v4}, Landroid/view/View;->setEnabled(Z)V

    .line 445
    :cond_41
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->nextButton:Landroid/view/View;

    if-eqz v1, :cond_55

    iget-boolean v4, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->loading:Z

    if-nez v4, :cond_51

    if-lez v0, :cond_51

    iget v4, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->page:I

    sub-int/2addr v0, v2

    if-ge v4, v0, :cond_51

    goto :goto_52

    :cond_51
    const/4 v2, 0x0

    :goto_52
    invoke-virtual {v1, v2}, Landroid/view/View;->setEnabled(Z)V

    .line 446
    :cond_55
    return-void
.end method

.method private updatePillSelection()V
    .registers 6

    .line 349
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->pillsBox:Landroid/widget/LinearLayout;

    if-nez v0, :cond_5

    return-void

    .line 350
    :cond_5
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_7
    iget-object v2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->pillsBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_30

    .line 351
    iget-object v2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->pillsBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 352
    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    .line 353
    instance-of v4, v3, Ljava/lang/String;

    if-eqz v4, :cond_29

    check-cast v3, Ljava/lang/String;

    iget-object v4, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->category:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_29

    const/4 v3, 0x1

    goto :goto_2a

    :cond_29
    const/4 v3, 0x0

    .line 354
    :goto_2a
    invoke-virtual {v2, v3}, Landroid/view/View;->setSelected(Z)V

    .line 350
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 356
    :cond_30
    return-void
.end method

.method private updateStatusIcons()V
    .registers 1

    .line 1007
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->updateWifiIcon()V

    .line 1008
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->updateBatteryIcon()V

    .line 1009
    return-void
.end method

.method private updateWifiIcon()V
    .registers 5

    .line 1012
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->wifiIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 1013
    :cond_5
    const-string v0, "head_wifi_disconnected"

    .line 1015
    :try_start_7
    const-string v1, "wifi"

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    .line 1016
    if-eqz v1, :cond_41

    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v2

    if-eqz v2, :cond_41

    .line 1017
    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    .line 1018
    if-eqz v1, :cond_41

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_41

    .line 1019
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v1

    .line 1020
    const/16 v2, -0x3c

    if-lt v1, v2, :cond_2f

    const-string v0, "head_wifi_full"

    goto :goto_41

    .line 1021
    :cond_2f
    const/16 v2, -0x46

    if-lt v1, v2, :cond_36

    const-string v0, "head_wifi_high"

    goto :goto_41

    .line 1022
    :cond_36
    const/16 v2, -0x50

    if-lt v1, v2, :cond_3d

    const-string v0, "head_wifi_low"

    goto :goto_41

    .line 1023
    :cond_3d
    const-string v0, "head_wifi_zero"
    :try_end_3f
    .catchall {:try_start_7 .. :try_end_3f} :catchall_40

    goto :goto_41

    .line 1026
    :catchall_40
    move-exception v1

    :cond_41
    :goto_41
    nop

    .line 1027
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->wifiIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->setIcon(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 1028
    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 16

    .line 913
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 914
    const/4 v1, 0x0

    if-nez v0, :cond_25

    .line 915
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->swipeDownX:F

    .line 916
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->swipeDownY:F

    .line 917
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    invoke-direct {p0, v0, v2}, Lde/telekom/epub/ui/news/NewsFeedActivity;->isTouchInContent(FF)Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->swipeInContent:Z

    .line 918
    iput-boolean v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->swipeActive:Z

    goto/16 :goto_ad

    .line 919
    :cond_25
    iget-boolean v2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->swipeInContent:Z

    if-eqz v2, :cond_ad

    .line 920
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iget v3, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->swipeDownX:F

    sub-float/2addr v2, v3

    .line 921
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget v4, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->swipeDownY:F

    sub-float/2addr v3, v4

    .line 922
    iget-boolean v4, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->swipeActive:Z

    const/4 v5, 0x1

    if-nez v4, :cond_80

    const/4 v4, 0x2

    if-ne v0, v4, :cond_80

    .line 923
    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {p0, v4}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 924
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v6

    int-to-float v4, v4

    cmpl-float v4, v6, v4

    if-lez v4, :cond_80

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v6, 0x3fc00000    # 1.5f

    mul-float v3, v3, v6

    cmpl-float v3, v4, v3

    if-lez v3, :cond_80

    .line 925
    iput-boolean v5, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->swipeActive:Z

    .line 926
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v8

    const/4 v10, 0x3

    .line 927
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v11

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v12

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getMetaState()I

    move-result v13

    .line 926
    invoke-static/range {v6 .. v13}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object p1

    .line 928
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 929
    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    .line 930
    return v5

    .line 933
    :cond_80
    iget-boolean v3, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->swipeActive:Z

    if-eqz v3, :cond_ad

    .line 934
    if-ne v0, v5, :cond_a5

    .line 935
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 v0, 0x42700000    # 60.0f

    invoke-static {p0, v0}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_a0

    .line 936
    const/4 p1, 0x0

    cmpg-float p1, v2, p1

    if-gez p1, :cond_9c

    const/4 p1, 0x1

    goto :goto_9d

    :cond_9c
    const/4 p1, -0x1

    :goto_9d
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->turnPage(I)V

    .line 938
    :cond_a0
    iput-boolean v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->swipeActive:Z

    .line 939
    iput-boolean v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->swipeInContent:Z

    goto :goto_ac

    .line 940
    :cond_a5
    const/4 p1, 0x3

    if-ne v0, p1, :cond_ac

    .line 941
    iput-boolean v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->swipeActive:Z

    .line 942
    iput-boolean v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->swipeInContent:Z

    .line 944
    :cond_ac
    :goto_ac
    return v5

    .line 947
    :cond_ad
    :goto_ad
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 124
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 125
    const-string p1, "activity_news_feed"

    const-string v0, "layout"

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/news/NewsUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 126
    if-nez p1, :cond_18

    .line 127
    const-string p1, "TOLINO_NEWS"

    const-string v0, "activity_news_feed layout missing"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    invoke-virtual {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->finish()V

    .line 129
    return-void

    .line 131
    :cond_18
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->setContentView(I)V

    .line 133
    const-string p1, "news_feed_root"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->rootView:Landroid/view/View;

    .line 134
    const-string p1, "news_content"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->contentArea:Landroid/view/View;

    .line 135
    const-string p1, "news_page"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->pageView:Landroid/view/View;

    .line 136
    const-string p1, "news_grid_page"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->gridPage:Landroid/widget/LinearLayout;

    .line 137
    const-string p1, "news_timeline_page"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelinePage:Landroid/view/View;

    .line 138
    const-string p1, "news_timeline_rows"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineRows:Landroid/widget/LinearLayout;

    .line 139
    if-eqz p1, :cond_71

    .line 140
    new-instance v0, Lde/telekom/epub/ui/news/NewsFeedActivity$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/news/NewsFeedActivity$1;-><init>(Lde/telekom/epub/ui/news/NewsFeedActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 160
    :cond_71
    const-string p1, "news_status"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->statusView:Landroid/widget/TextView;

    .line 161
    const-string p1, "news_prev"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->prevButton:Landroid/view/View;

    .line 162
    const-string p1, "news_next"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->nextButton:Landroid/view/View;

    .line 163
    const-string p1, "news_page_label"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->pageLabel:Landroid/widget/TextView;

    .line 164
    const-string p1, "news_pills_scroll"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/HorizontalScrollView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->pillsScroll:Landroid/widget/HorizontalScrollView;

    .line 165
    const-string p1, "news_pills"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->pillsBox:Landroid/widget/LinearLayout;

    .line 167
    const-string p1, "news_hero_card"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroCard:Landroid/view/View;

    .line 168
    const-string p1, "news_hero_image"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroImage:Landroid/widget/ImageView;

    .line 169
    const-string p1, "news_hero_placeholder"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroPlaceholder:Landroid/widget/TextView;

    .line 170
    const-string p1, "news_hero_source"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroSource:Landroid/widget/TextView;

    .line 171
    const-string p1, "news_hero_time"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroTime:Landroid/widget/TextView;

    .line 172
    const-string p1, "news_hero_pill"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroPill:Landroid/widget/TextView;

    .line 173
    const-string p1, "news_hero_headline"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroHeadline:Landroid/widget/TextView;

    .line 174
    const-string p1, "news_hero_take1"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroTake1:Landroid/widget/TextView;

    .line 175
    const-string p1, "news_hero_take2"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroTake2:Landroid/widget/TextView;

    .line 177
    const-string p1, "news_compact1_card"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact1Card:Landroid/view/View;

    .line 178
    const-string p1, "news_compact1_image"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact1Image:Landroid/widget/ImageView;

    .line 179
    const-string p1, "news_compact1_placeholder"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact1Placeholder:Landroid/widget/TextView;

    .line 180
    const-string p1, "news_compact1_meta"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact1Meta:Landroid/widget/TextView;

    .line 181
    const-string p1, "news_compact1_headline"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact1Headline:Landroid/widget/TextView;

    .line 182
    const-string p1, "news_compact1_summary"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact1Summary:Landroid/widget/TextView;

    .line 184
    const-string p1, "news_compact2_card"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact2Card:Landroid/view/View;

    .line 185
    const-string p1, "news_compact2_image"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact2Image:Landroid/widget/ImageView;

    .line 186
    const-string p1, "news_compact2_placeholder"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact2Placeholder:Landroid/widget/TextView;

    .line 187
    const-string p1, "news_compact2_meta"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact2Meta:Landroid/widget/TextView;

    .line 188
    const-string p1, "news_compact2_headline"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact2Headline:Landroid/widget/TextView;

    .line 189
    const-string p1, "news_compact2_summary"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact2Summary:Landroid/widget/TextView;

    .line 191
    const-string p1, "news_compact3_card"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact3Card:Landroid/view/View;

    .line 192
    const-string p1, "news_compact3_image"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact3Image:Landroid/widget/ImageView;

    .line 193
    const-string p1, "news_compact3_placeholder"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact3Placeholder:Landroid/widget/TextView;

    .line 194
    const-string p1, "news_compact3_meta"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact3Meta:Landroid/widget/TextView;

    .line 195
    const-string p1, "news_compact3_headline"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact3Headline:Landroid/widget/TextView;

    .line 196
    const-string p1, "news_compact3_summary"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact3Summary:Landroid/widget/TextView;

    .line 198
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->buildGrid()V

    .line 200
    const-string p1, "news_wifi"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->wifiIcon:Landroid/widget/ImageView;

    .line 201
    const-string p1, "news_battery"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->batteryIcon:Landroid/widget/ImageView;

    .line 203
    const-string p1, "news_back"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 204
    if-eqz p1, :cond_266

    .line 205
    new-instance v0, Lde/telekom/epub/ui/news/NewsFeedActivity$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/news/NewsFeedActivity$2;-><init>(Lde/telekom/epub/ui/news/NewsFeedActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 212
    :cond_266
    const-string p1, "news_refresh"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 213
    if-eqz p1, :cond_27a

    .line 214
    new-instance v0, Lde/telekom/epub/ui/news/NewsFeedActivity$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/news/NewsFeedActivity$3;-><init>(Lde/telekom/epub/ui/news/NewsFeedActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 222
    :cond_27a
    const-string p1, "news_settings"

    invoke-static {p0, p1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 223
    if-eqz p1, :cond_28e

    .line 224
    new-instance v0, Lde/telekom/epub/ui/news/NewsFeedActivity$4;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/news/NewsFeedActivity$4;-><init>(Lde/telekom/epub/ui/news/NewsFeedActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 231
    :cond_28e
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->prevButton:Landroid/view/View;

    if-eqz p1, :cond_29a

    .line 232
    new-instance v0, Lde/telekom/epub/ui/news/NewsFeedActivity$5;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/news/NewsFeedActivity$5;-><init>(Lde/telekom/epub/ui/news/NewsFeedActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 239
    :cond_29a
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->nextButton:Landroid/view/View;

    if-eqz p1, :cond_2a6

    .line 240
    new-instance v0, Lde/telekom/epub/ui/news/NewsFeedActivity$6;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/news/NewsFeedActivity$6;-><init>(Lde/telekom/epub/ui/news/NewsFeedActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 247
    :cond_2a6
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->heroCard:Landroid/view/View;

    if-eqz p1, :cond_2b2

    .line 248
    new-instance v0, Lde/telekom/epub/ui/news/NewsFeedActivity$7;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/news/NewsFeedActivity$7;-><init>(Lde/telekom/epub/ui/news/NewsFeedActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 255
    :cond_2b2
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact1Card:Landroid/view/View;

    if-eqz p1, :cond_2be

    .line 256
    new-instance v0, Lde/telekom/epub/ui/news/NewsFeedActivity$8;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/news/NewsFeedActivity$8;-><init>(Lde/telekom/epub/ui/news/NewsFeedActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 263
    :cond_2be
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact2Card:Landroid/view/View;

    if-eqz p1, :cond_2ca

    .line 264
    new-instance v0, Lde/telekom/epub/ui/news/NewsFeedActivity$9;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/news/NewsFeedActivity$9;-><init>(Lde/telekom/epub/ui/news/NewsFeedActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 271
    :cond_2ca
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->compact3Card:Landroid/view/View;

    if-eqz p1, :cond_2d6

    .line 272
    new-instance v0, Lde/telekom/epub/ui/news/NewsFeedActivity$10;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/news/NewsFeedActivity$10;-><init>(Lde/telekom/epub/ui/news/NewsFeedActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 280
    :cond_2d6
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->categories:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 281
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->categories:Ljava/util/ArrayList;

    invoke-static {p0}, Lde/telekom/epub/ui/news/FeedRepository;->categories(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 282
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->rebuildPills()V

    .line 283
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->startLoad()V

    .line 284
    return-void
.end method

.method protected onDestroy()V
    .registers 1

    .line 1058
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 1059
    return-void
.end method

.method protected onPause()V
    .registers 2

    .line 968
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 969
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_10

    .line 971
    :try_start_7
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_b

    goto :goto_c

    .line 972
    :catchall_b
    move-exception v0

    :goto_c
    nop

    .line 973
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 975
    :cond_10
    return-void
.end method

.method protected onResume()V
    .registers 1

    .line 960
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 961
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->applyLightButton()V

    .line 962
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->registerStatus()V

    .line 963
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->updateStatusIcons()V

    .line 964
    return-void
.end method
