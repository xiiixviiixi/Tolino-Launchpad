.class public Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;
.super Ljava/lang/Object;
.source "EpdViewPagerPageView.java"


# instance fields
.field private context:Landroid/content/Context;

.field private currentHeight:I

.field private dividerHeight:I

.field private mainLayout:Landroid/widget/LinearLayout;

.field private pageHeight:I

.field private useDivider:Z

.field private views:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/pageable/EpdViewPagerView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;IZ)V
    .locals 4

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 20
    iput-boolean v0, p0, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->useDivider:Z

    .line 21
    iput v0, p0, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->currentHeight:I

    .line 22
    iput v0, p0, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->dividerHeight:I

    .line 27
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->views:Ljava/util/List;

    .line 28
    iput p2, p0, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->pageHeight:I

    .line 29
    iput-object p1, p0, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->context:Landroid/content/Context;

    const-string v1, "layout_inflater"

    .line 31
    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/LayoutInflater;

    const v2, 0x7f0b00b8

    const/4 v3, 0x0

    .line 32
    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->mainLayout:Landroid/widget/LinearLayout;

    .line 33
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v2

    invoke-virtual {v1, v0, v0, v2, p2}, Landroid/widget/LinearLayout;->layout(IIII)V

    .line 35
    iput-boolean p3, p0, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->useDivider:Z

    if-eqz p3, :cond_0

    .line 37
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0601d4

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->dividerHeight:I

    :cond_0
    return-void
.end method

.method private checkForDivider()V
    .locals 2

    .line 53
    iget-boolean v0, p0, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->useDivider:Z

    if-eqz v0, :cond_0

    .line 54
    iget-object v0, p0, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->views:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 55
    iget-object v0, p0, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->mainLayout:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->getDivider()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private enoughSpaceOnPage(I)Z
    .locals 2

    .line 72
    iget v0, p0, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->currentHeight:I

    add-int/2addr v0, p1

    iget-object p1, p0, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->views:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 v1, 0x0

    if-lez p1, :cond_0

    iget p1, p0, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->dividerHeight:I

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    add-int/2addr v0, p1

    iget p1, p0, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->pageHeight:I

    if-gt v0, p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method private getDivider()Landroid/view/View;
    .locals 4

    .line 61
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 62
    iget-object v1, p0, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f05005f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 63
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    iget v2, p0, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->dividerHeight:I

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method


# virtual methods
.method public addView(Lde/telekom/epub/ui/pageable/EpdViewPagerView;)Z
    .locals 2

    .line 42
    invoke-interface {p1}, Lde/telekom/epub/ui/pageable/EpdViewPagerView;->getViewHeight()I

    move-result v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->enoughSpaceOnPage(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 43
    invoke-direct {p0}, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->checkForDivider()V

    .line 44
    iget-object v0, p0, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->mainLayout:Landroid/widget/LinearLayout;

    invoke-interface {p1}, Lde/telekom/epub/ui/pageable/EpdViewPagerView;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 45
    iget v0, p0, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->currentHeight:I

    invoke-interface {p1}, Lde/telekom/epub/ui/pageable/EpdViewPagerView;->getViewHeight()I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->currentHeight:I

    .line 46
    iget-object v0, p0, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->views:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getView()Landroid/view/View;
    .locals 1

    .line 68
    iget-object v0, p0, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->mainLayout:Landroid/widget/LinearLayout;

    return-object v0
.end method
