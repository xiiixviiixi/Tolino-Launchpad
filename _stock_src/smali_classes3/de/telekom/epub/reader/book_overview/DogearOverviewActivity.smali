.class public Lde/telekom/epub/reader/book_overview/DogearOverviewActivity;
.super Landroid/app/Activity;
.source "DogearOverviewActivity.java"


# static fields
.field public static final BOOK_ID_FOR_DOGEARS:Ljava/lang/String; = "BOOK_ID_FOR_DOGEARS"

.field public static final JUMP_TO:Ljava/lang/String; = "JUMP_TO"

.field public static final REQUEST_JUMP_TO_DOGEAR:I = 0x7


# instance fields
.field public bookPrimaryKey:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private getDogears()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/model/Dogear;",
            ">;"
        }
    .end annotation

    .line 42
    iget-wide v0, p0, Lde/telekom/epub/reader/book_overview/DogearOverviewActivity;->bookPrimaryKey:J

    invoke-static {p0, v0, v1}, Lde/telekom/epub/utils/DogearUtil;->getPublicationDogears(Landroid/content/Context;J)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private initHeader()V
    .locals 2

    const v0, 0x7f080293

    .line 80
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/book_overview/DogearOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/reader/book_overview/-$$Lambda$DogearOverviewActivity$rfmU26ZyFZ2_JH2gh0y4uV3w97w;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/book_overview/-$$Lambda$DogearOverviewActivity$rfmU26ZyFZ2_JH2gh0y4uV3w97w;-><init>(Lde/telekom/epub/reader/book_overview/DogearOverviewActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initList()V
    .locals 4

    const v0, 0x7f080131

    .line 51
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/book_overview/DogearOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    .line 52
    invoke-direct {p0}, Lde/telekom/epub/reader/book_overview/DogearOverviewActivity;->getDogears()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ge v1, v2, :cond_0

    const/16 v1, 0x8

    .line 53
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 54
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const v1, 0x7f0e0377

    .line 55
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    const/high16 v1, -0x1000000

    .line 56
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 57
    invoke-static {}, Lde/telekom/epub/reader/menu/FontSettings;->getCurrentDefaultSettings()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontSize()F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 58
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const v1, 0x7f080294

    .line 59
    invoke-virtual {p0, v1}, Lde/telekom/epub/reader/book_overview/DogearOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 61
    :cond_0
    new-instance v1, Lde/telekom/epub/reader/book_overview/DogearListAdapter;

    invoke-direct {p0}, Lde/telekom/epub/reader/book_overview/DogearOverviewActivity;->getDogears()Ljava/util/List;

    move-result-object v2

    new-instance v3, Lde/telekom/epub/reader/book_overview/DogearOverviewActivity$1;

    invoke-direct {v3, p0}, Lde/telekom/epub/reader/book_overview/DogearOverviewActivity$1;-><init>(Lde/telekom/epub/reader/book_overview/DogearOverviewActivity;)V

    invoke-direct {v1, p0, v2, v3}, Lde/telekom/epub/reader/book_overview/DogearListAdapter;-><init>(Landroid/content/Context;Ljava/util/List;Lde/telekom/epub/reader/book_overview/DogearListAdapter$IDogearClickHandler;)V

    .line 74
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 75
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {v1, p0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    :goto_0
    return-void
.end method

.method private initViews()V
    .locals 0

    .line 46
    invoke-direct {p0}, Lde/telekom/epub/reader/book_overview/DogearOverviewActivity;->initHeader()V

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/reader/book_overview/DogearOverviewActivity;->initList()V

    return-void
.end method


# virtual methods
.method public synthetic lambda$initHeader$0$DogearOverviewActivity(Landroid/view/View;)V
    .locals 0

    .line 81
    invoke-virtual {p0}, Lde/telekom/epub/reader/book_overview/DogearOverviewActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 30
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0090

    .line 31
    invoke-virtual {p0, p1}, Lde/telekom/epub/reader/book_overview/DogearOverviewActivity;->setContentView(I)V

    .line 32
    invoke-virtual {p0}, Lde/telekom/epub/reader/book_overview/DogearOverviewActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "BOOK_ID_FOR_DOGEARS"

    const-wide/16 v1, -0x1

    invoke-virtual {p1, v0, v1, v2}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/reader/book_overview/DogearOverviewActivity;->bookPrimaryKey:J

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 37
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/reader/book_overview/DogearOverviewActivity;->initViews()V

    return-void
.end method
