.class public Lde/telekom/epub/ui/views/PagingView;
.super Lde/telekom/epub/ui/views/SwipePagingLinearLayout;
.source "PagingView.java"

# interfaces
.implements Lde/telekom/epub/ui/views/KeyboardView$PagingKeyboardEventListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/views/PagingView$PagingViewController;,
        Lde/telekom/epub/ui/views/PagingView$OnPagingViewInitialized;,
        Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;,
        Lde/telekom/epub/ui/views/PagingView$LetterButtonClickListener;,
        Lde/telekom/epub/ui/views/PagingView$SwipeGestureDetectionOuterLeftListener;
    }
.end annotation


# static fields
.field private static final GOTO_BUTTON_CLICK_THRESHOLD:I = 0x3e8

.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private completeView:Landroid/widget/RelativeLayout;

.field private final context:Landroid/content/Context;

.field private currentPage:I

.field private currentViewMode:I

.field protected disableGoToButtonTime:J

.field private elementsPerOnPage:I

.field private emtpyView:Landroid/widget/LinearLayout;

.field private gotoButtonTextFormat:Ljava/lang/String;

.field private gotoPageButton:Landroid/widget/TextView;

.field private gridAdapter:Landroid/widget/ListAdapter;

.field private isBottomPaddingEnabled:Z

.field private isInititialized:Z

.field private keyboardView:Lde/telekom/epub/ui/views/KeyboardView;

.field private letterBar:Landroid/widget/LinearLayout;

.field private listAdapter:Landroid/widget/ListAdapter;

.field private nextPageButton:Landroid/view/View;

.field private numberOfHorizontalElements:I

.field private numberOfHorizontalGridElements:I

.field private numberOfPages:I

.field private numberOfVerticalElements:I

.field private numberOfVerticalGridElements:I

.field private numberOfVerticalListElements:I

.field private onItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

.field private onItemLongClickListener:Landroid/widget/AdapterView$OnItemLongClickListener;

.field private onPagingChangedListener:Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;

.field private onPagingViewInitializedListener:Lde/telekom/epub/ui/views/PagingView$OnPagingViewInitialized;

.field private pagingViewController:Lde/telekom/epub/ui/views/PagingView$PagingViewController;

.field private previousPageButton:Landroid/view/View;

.field private recycleGridViews:[Landroid/view/View;

.field private recycleListViews:[Landroid/view/View;

.field private refreshCountGrid:I

.field private refreshCountList:I

.field private refreshThresholdGrid:I

.field private refreshThresholdList:I

.field private swipeGestureDetectionOuterLeftListener:Lde/telekom/epub/ui/views/PagingView$SwipeGestureDetectionOuterLeftListener;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 127
    const-class v0, Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/views/PagingView;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 135
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 37
    iput-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->swipeGestureDetectionOuterLeftListener:Lde/telekom/epub/ui/views/PagingView$SwipeGestureDetectionOuterLeftListener;

    const/4 v1, 0x5

    .line 95
    iput v1, p0, Lde/telekom/epub/ui/views/PagingView;->elementsPerOnPage:I

    const/4 v1, 0x1

    .line 96
    iput v1, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfVerticalElements:I

    .line 97
    iput v1, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfHorizontalElements:I

    .line 98
    iput v1, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfPages:I

    .line 99
    iput v1, p0, Lde/telekom/epub/ui/views/PagingView;->currentPage:I

    .line 104
    iput-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->onPagingViewInitializedListener:Lde/telekom/epub/ui/views/PagingView$OnPagingViewInitialized;

    .line 105
    iput-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->pagingViewController:Lde/telekom/epub/ui/views/PagingView$PagingViewController;

    .line 106
    iput-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->onPagingChangedListener:Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;

    const/4 v1, 0x0

    .line 118
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/PagingView;->isInititialized:Z

    .line 120
    iput-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->completeView:Landroid/widget/RelativeLayout;

    const/4 v0, 0x3

    .line 121
    iput v0, p0, Lde/telekom/epub/ui/views/PagingView;->refreshThresholdGrid:I

    const/4 v0, 0x4

    .line 122
    iput v0, p0, Lde/telekom/epub/ui/views/PagingView;->refreshThresholdList:I

    .line 123
    iput v1, p0, Lde/telekom/epub/ui/views/PagingView;->refreshCountGrid:I

    .line 124
    iput v1, p0, Lde/telekom/epub/ui/views/PagingView;->refreshCountList:I

    .line 131
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/PagingView;->isBottomPaddingEnabled:Z

    .line 137
    iput-object p1, p0, Lde/telekom/epub/ui/views/PagingView;->context:Landroid/content/Context;

    const v0, 0x7f0e00bb

    .line 138
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/PagingView;->gotoButtonTextFormat:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 144
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 37
    iput-object p2, p0, Lde/telekom/epub/ui/views/PagingView;->swipeGestureDetectionOuterLeftListener:Lde/telekom/epub/ui/views/PagingView$SwipeGestureDetectionOuterLeftListener;

    const/4 v0, 0x5

    .line 95
    iput v0, p0, Lde/telekom/epub/ui/views/PagingView;->elementsPerOnPage:I

    const/4 v0, 0x1

    .line 96
    iput v0, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfVerticalElements:I

    .line 97
    iput v0, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfHorizontalElements:I

    .line 98
    iput v0, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfPages:I

    .line 99
    iput v0, p0, Lde/telekom/epub/ui/views/PagingView;->currentPage:I

    .line 104
    iput-object p2, p0, Lde/telekom/epub/ui/views/PagingView;->onPagingViewInitializedListener:Lde/telekom/epub/ui/views/PagingView$OnPagingViewInitialized;

    .line 105
    iput-object p2, p0, Lde/telekom/epub/ui/views/PagingView;->pagingViewController:Lde/telekom/epub/ui/views/PagingView$PagingViewController;

    .line 106
    iput-object p2, p0, Lde/telekom/epub/ui/views/PagingView;->onPagingChangedListener:Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;

    const/4 v0, 0x0

    .line 118
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/PagingView;->isInititialized:Z

    .line 120
    iput-object p2, p0, Lde/telekom/epub/ui/views/PagingView;->completeView:Landroid/widget/RelativeLayout;

    const/4 p2, 0x3

    .line 121
    iput p2, p0, Lde/telekom/epub/ui/views/PagingView;->refreshThresholdGrid:I

    const/4 p2, 0x4

    .line 122
    iput p2, p0, Lde/telekom/epub/ui/views/PagingView;->refreshThresholdList:I

    .line 123
    iput v0, p0, Lde/telekom/epub/ui/views/PagingView;->refreshCountGrid:I

    .line 124
    iput v0, p0, Lde/telekom/epub/ui/views/PagingView;->refreshCountList:I

    .line 131
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/PagingView;->isBottomPaddingEnabled:Z

    .line 146
    iput-object p1, p0, Lde/telekom/epub/ui/views/PagingView;->context:Landroid/content/Context;

    const p2, 0x7f0e00bb

    .line 147
    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/PagingView;->gotoButtonTextFormat:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/views/PagingView;)Lde/telekom/epub/ui/views/PagingView$PagingViewController;
    .locals 0

    .line 30
    iget-object p0, p0, Lde/telekom/epub/ui/views/PagingView;->pagingViewController:Lde/telekom/epub/ui/views/PagingView$PagingViewController;

    return-object p0
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 30
    sget-object v0, Lde/telekom/epub/ui/views/PagingView;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/views/PagingView;)Ljava/lang/String;
    .locals 0

    .line 30
    iget-object p0, p0, Lde/telekom/epub/ui/views/PagingView;->gotoButtonTextFormat:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/views/PagingView;)I
    .locals 0

    .line 30
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PagingView;->getNumberOfPages()I

    move-result p0

    return p0
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/views/PagingView;)Landroid/widget/TextView;
    .locals 0

    .line 30
    iget-object p0, p0, Lde/telekom/epub/ui/views/PagingView;->gotoPageButton:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/views/PagingView;)Lde/telekom/epub/ui/views/PagingView$SwipeGestureDetectionOuterLeftListener;
    .locals 0

    .line 30
    iget-object p0, p0, Lde/telekom/epub/ui/views/PagingView;->swipeGestureDetectionOuterLeftListener:Lde/telekom/epub/ui/views/PagingView$SwipeGestureDetectionOuterLeftListener;

    return-object p0
.end method

.method static synthetic access$1400(Lde/telekom/epub/ui/views/PagingView;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PagingView;->refreshAndResetCounter()V

    return-void
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/views/PagingView;)Landroid/widget/AdapterView$OnItemClickListener;
    .locals 0

    .line 30
    iget-object p0, p0, Lde/telekom/epub/ui/views/PagingView;->onItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    return-object p0
.end method

.method static synthetic access$1700(Lde/telekom/epub/ui/views/PagingView;)Landroid/widget/AdapterView$OnItemLongClickListener;
    .locals 0

    .line 30
    iget-object p0, p0, Lde/telekom/epub/ui/views/PagingView;->onItemLongClickListener:Landroid/widget/AdapterView$OnItemLongClickListener;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/views/PagingView;)I
    .locals 0

    .line 30
    iget p0, p0, Lde/telekom/epub/ui/views/PagingView;->elementsPerOnPage:I

    return p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/views/PagingView;)I
    .locals 0

    .line 30
    iget p0, p0, Lde/telekom/epub/ui/views/PagingView;->currentPage:I

    return p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/views/PagingView;I)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/PagingView;->gotoPage(I)V

    return-void
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/views/PagingView;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PagingView;->gotoNextPage()V

    return-void
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/views/PagingView;)Landroid/view/View;
    .locals 0

    .line 30
    iget-object p0, p0, Lde/telekom/epub/ui/views/PagingView;->nextPageButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/views/PagingView;)Landroid/view/View;
    .locals 0

    .line 30
    iget-object p0, p0, Lde/telekom/epub/ui/views/PagingView;->previousPageButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/views/PagingView;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PagingView;->gotoPreviousPage()V

    return-void
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/views/PagingView;)Lde/telekom/epub/ui/views/KeyboardView;
    .locals 0

    .line 30
    iget-object p0, p0, Lde/telekom/epub/ui/views/PagingView;->keyboardView:Lde/telekom/epub/ui/views/KeyboardView;

    return-object p0
.end method

.method private changeViewVisibilty(II)V
    .locals 2

    const/4 v0, 0x0

    const/16 v1, 0x8

    if-lez p1, :cond_1

    .line 154
    iget-object p1, p0, Lde/telekom/epub/ui/views/PagingView;->emtpyView:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_0

    .line 155
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 157
    :cond_0
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/PagingView;->setVisibility(I)V

    goto :goto_0

    .line 159
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/views/PagingView;->emtpyView:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_2

    .line 160
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 162
    :cond_2
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/views/PagingView;->setVisibility(I)V

    :goto_0
    const/4 p1, 0x1

    if-le p2, p1, :cond_3

    .line 165
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PagingView;->showNavigationBar()V

    goto :goto_1

    .line 167
    :cond_3
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PagingView;->hideNavigationBar()V

    :goto_1
    return-void
.end method

.method private getCompleteView()Landroid/widget/RelativeLayout;
    .locals 1

    .line 192
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->completeView:Landroid/widget/RelativeLayout;

    if-nez v0, :cond_0

    .line 193
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PagingView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->completeView:Landroid/widget/RelativeLayout;

    .line 195
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->completeView:Landroid/widget/RelativeLayout;

    return-object v0
.end method

.method private getNumberOfPages()I
    .locals 1

    .line 210
    iget v0, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfPages:I

    return v0
.end method

.method private gotoNextPage()V
    .locals 2

    .line 240
    iget v0, p0, Lde/telekom/epub/ui/views/PagingView;->currentPage:I

    iget v1, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfPages:I

    if-ge v0, v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 241
    iput v0, p0, Lde/telekom/epub/ui/views/PagingView;->currentPage:I

    .line 242
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PagingView;->refreshIfNessaccary()V

    goto :goto_0

    .line 244
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PagingView;->refreshAndResetCounter()V

    .line 246
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->onPagingChangedListener:Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;

    if-eqz v0, :cond_1

    .line 247
    iget v1, p0, Lde/telekom/epub/ui/views/PagingView;->currentPage:I

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;->onNextPageRequested(I)V

    .line 249
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PagingView;->init()V

    return-void
.end method

.method private gotoPage(I)V
    .locals 1

    if-gtz p1, :cond_0

    const/4 p1, 0x1

    .line 255
    iput p1, p0, Lde/telekom/epub/ui/views/PagingView;->currentPage:I

    goto :goto_0

    .line 256
    :cond_0
    iget v0, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfPages:I

    if-le p1, v0, :cond_1

    .line 257
    iput v0, p0, Lde/telekom/epub/ui/views/PagingView;->currentPage:I

    goto :goto_0

    .line 259
    :cond_1
    iput p1, p0, Lde/telekom/epub/ui/views/PagingView;->currentPage:I

    .line 261
    :goto_0
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PagingView;->refreshIfNessaccary()V

    .line 262
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PagingView;->init()V

    .line 263
    iget-object p1, p0, Lde/telekom/epub/ui/views/PagingView;->onPagingChangedListener:Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;

    if-eqz p1, :cond_2

    .line 264
    iget v0, p0, Lde/telekom/epub/ui/views/PagingView;->currentPage:I

    invoke-interface {p1, v0}, Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;->onGotoPageRequested(I)V

    :cond_2
    return-void
.end method

.method private gotoPreviousPage()V
    .locals 2

    .line 270
    iget v0, p0, Lde/telekom/epub/ui/views/PagingView;->currentPage:I

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    sub-int/2addr v0, v1

    .line 271
    iput v0, p0, Lde/telekom/epub/ui/views/PagingView;->currentPage:I

    .line 272
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PagingView;->refreshIfNessaccary()V

    .line 274
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->onPagingChangedListener:Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;

    if-eqz v0, :cond_1

    .line 275
    iget v1, p0, Lde/telekom/epub/ui/views/PagingView;->currentPage:I

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;->onPreviousPageRequested(I)V

    .line 277
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PagingView;->init()V

    return-void
.end method

.method private initControlls()V
    .locals 2

    .line 347
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PagingView;->isInititialized:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 350
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/PagingView;->isInititialized:Z

    .line 353
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PagingView;->getCompleteView()Landroid/widget/RelativeLayout;

    move-result-object v0

    const v1, 0x7f0800c4

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->emtpyView:Landroid/widget/LinearLayout;

    .line 354
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PagingView;->getCompleteView()Landroid/widget/RelativeLayout;

    move-result-object v0

    const v1, 0x7f0800e2

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->nextPageButton:Landroid/view/View;

    .line 356
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PagingView;->getCompleteView()Landroid/widget/RelativeLayout;

    move-result-object v0

    const v1, 0x7f0800e3

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->previousPageButton:Landroid/view/View;

    .line 358
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PagingView;->getCompleteView()Landroid/widget/RelativeLayout;

    move-result-object v0

    const v1, 0x7f0800e1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->gotoPageButton:Landroid/widget/TextView;

    .line 360
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->nextPageButton:Landroid/view/View;

    new-instance v1, Lde/telekom/epub/ui/views/PagingView$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/views/PagingView$1;-><init>(Lde/telekom/epub/ui/views/PagingView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 372
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->previousPageButton:Landroid/view/View;

    new-instance v1, Lde/telekom/epub/ui/views/PagingView$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/views/PagingView$2;-><init>(Lde/telekom/epub/ui/views/PagingView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 384
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PagingView;->getCompleteView()Landroid/widget/RelativeLayout;

    move-result-object v0

    const v1, 0x7f0800e5

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/KeyboardView;

    iput-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->keyboardView:Lde/telekom/epub/ui/views/KeyboardView;

    .line 385
    invoke-virtual {v0, p0}, Lde/telekom/epub/ui/views/KeyboardView;->setKeyBoardEventListener(Lde/telekom/epub/ui/views/KeyboardView$PagingKeyboardEventListener;)V

    .line 386
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->gotoPageButton:Landroid/widget/TextView;

    new-instance v1, Lde/telekom/epub/ui/views/PagingView$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/views/PagingView$3;-><init>(Lde/telekom/epub/ui/views/PagingView;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 400
    new-instance v0, Lde/telekom/epub/ui/views/PagingView$4;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/views/PagingView$4;-><init>(Lde/telekom/epub/ui/views/PagingView;)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/PagingView;->setOnInitializationFinishedListener(Lde/telekom/epub/ui/views/PagingView$OnPagingViewInitialized;)V

    .line 418
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PagingView;->initLetterBar()V

    .line 420
    new-instance v0, Lde/telekom/epub/ui/views/PagingView$5;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/views/PagingView$5;-><init>(Lde/telekom/epub/ui/views/PagingView;)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/PagingView;->setSwipeGestureDetectedListener(Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;)V

    return-void
.end method

.method private initLetterBar()V
    .locals 3

    .line 445
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PagingView;->getCompleteView()Landroid/widget/RelativeLayout;

    move-result-object v0

    const v1, 0x7f0800c1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->letterBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 447
    new-instance v0, Lde/telekom/epub/ui/views/PagingView$LetterButtonClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/views/PagingView$LetterButtonClickListener;-><init>(Lde/telekom/epub/ui/views/PagingView;Lde/telekom/epub/ui/views/PagingView$1;)V

    .line 448
    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800c6

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 450
    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800c7

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 452
    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800c8

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 454
    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800c9

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 456
    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800ca

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 458
    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800cb

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 460
    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800cc

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 462
    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800cd

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 464
    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800ce

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 466
    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800cf

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 468
    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800d0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 470
    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800d1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 472
    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800d2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 474
    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800d3

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 476
    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800d4

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 478
    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800d5

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 480
    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800d6

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 482
    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800d7

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 484
    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800d8

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 486
    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800d9

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 488
    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800da

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 490
    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800db

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 492
    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800dc

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 494
    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800dd

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 496
    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800de

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 498
    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800df

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method private initPagingGridView()V
    .locals 9

    .line 505
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    sget-object v0, Lde/telekom/epub/ui/views/PagingView;->LOG_TAG:Ljava/lang/String;

    const-string v1, "initPagingGridView()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 506
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->gridAdapter:Landroid/widget/ListAdapter;

    invoke-interface {v0}, Landroid/widget/ListAdapter;->getCount()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_a

    .line 508
    iget v2, p0, Lde/telekom/epub/ui/views/PagingView;->elementsPerOnPage:I

    div-int v3, v0, v2

    iput v3, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfPages:I

    .line 509
    rem-int v2, v0, v2

    if-eqz v2, :cond_1

    add-int/2addr v3, v1

    .line 510
    iput v3, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfPages:I

    .line 513
    :cond_1
    iget v2, p0, Lde/telekom/epub/ui/views/PagingView;->currentPage:I

    iget v3, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfPages:I

    if-le v2, v3, :cond_2

    .line 514
    iput v3, p0, Lde/telekom/epub/ui/views/PagingView;->currentPage:I

    .line 517
    :cond_2
    iget v2, p0, Lde/telekom/epub/ui/views/PagingView;->currentPage:I

    add-int/lit8 v3, v2, -0x1

    iget v4, p0, Lde/telekom/epub/ui/views/PagingView;->elementsPerOnPage:I

    mul-int v3, v3, v4

    .line 519
    iget v5, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfPages:I

    if-ne v2, v5, :cond_3

    add-int/lit8 v1, v0, -0x1

    goto :goto_0

    :cond_3
    add-int/2addr v4, v3

    add-int/lit8 v1, v4, -0x1

    :goto_0
    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_1
    if-gt v3, v1, :cond_b

    .line 527
    sget-boolean v6, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v6, :cond_4

    sget-object v6, Lde/telekom/epub/ui/views/PagingView;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "initPagingGridView()  i="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 528
    :cond_4
    iget v6, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfHorizontalElements:I

    rem-int v6, v5, v6

    if-nez v6, :cond_5

    .line 529
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v6, p0, Lde/telekom/epub/ui/views/PagingView;->context:Landroid/content/Context;

    invoke-direct {v2, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 530
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 531
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/views/PagingView;->addView(Landroid/view/View;)V

    :cond_5
    add-int/lit8 v5, v5, 0x1

    .line 534
    iget-object v6, p0, Lde/telekom/epub/ui/views/PagingView;->gridAdapter:Landroid/widget/ListAdapter;

    iget-object v7, p0, Lde/telekom/epub/ui/views/PagingView;->recycleGridViews:[Landroid/view/View;

    iget v8, p0, Lde/telekom/epub/ui/views/PagingView;->elementsPerOnPage:I

    rem-int v8, v3, v8

    aget-object v7, v7, v8

    invoke-interface {v6, v3, v7, p0}, Landroid/widget/ListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v6

    .line 535
    iget-object v7, p0, Lde/telekom/epub/ui/views/PagingView;->recycleGridViews:[Landroid/view/View;

    iget v8, p0, Lde/telekom/epub/ui/views/PagingView;->elementsPerOnPage:I

    rem-int v8, v3, v8

    aput-object v6, v7, v8

    if-eqz v6, :cond_9

    if-eqz v2, :cond_9

    .line 538
    sget-boolean v7, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v7, :cond_6

    sget-object v7, Lde/telekom/epub/ui/views/PagingView;->LOG_TAG:Ljava/lang/String;

    const-string v8, "initPagingGridView()  (view != null) && (horizontalLinearLayout != null)"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 541
    :cond_6
    invoke-virtual {v6}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    if-eqz v7, :cond_7

    .line 543
    instance-of v8, v7, Landroid/widget/LinearLayout;

    if-eqz v8, :cond_7

    .line 544
    check-cast v7, Landroid/widget/LinearLayout;

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 547
    :cond_7
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 549
    iget-object v7, p0, Lde/telekom/epub/ui/views/PagingView;->onItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    if-eqz v7, :cond_8

    .line 550
    new-instance v7, Lde/telekom/epub/ui/views/PagingView$6;

    invoke-direct {v7, p0, v6, v3}, Lde/telekom/epub/ui/views/PagingView$6;-><init>(Lde/telekom/epub/ui/views/PagingView;Landroid/view/View;I)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 563
    :cond_8
    new-instance v7, Lde/telekom/epub/ui/views/PagingView$7;

    invoke-direct {v7, p0, v6, v3}, Lde/telekom/epub/ui/views/PagingView$7;-><init>(Lde/telekom/epub/ui/views/PagingView;Landroid/view/View;I)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    :cond_9
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 579
    :cond_a
    iput v1, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfPages:I

    .line 581
    :cond_b
    iget v1, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfPages:I

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/views/PagingView;->changeViewVisibilty(II)V

    .line 583
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PagingView;->isBottomPaddingEnabled:Z

    if-eqz v0, :cond_c

    .line 585
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PagingView;->getRootView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0800e4

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 586
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 587
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PagingView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f060249

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 588
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_c
    return-void
.end method

.method private initPagingListView()V
    .locals 6

    .line 594
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->listAdapter:Landroid/widget/ListAdapter;

    invoke-interface {v0}, Landroid/widget/ListAdapter;->getCount()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    .line 596
    iget v2, p0, Lde/telekom/epub/ui/views/PagingView;->elementsPerOnPage:I

    div-int v3, v0, v2

    iput v3, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfPages:I

    .line 597
    rem-int v2, v0, v2

    if-eqz v2, :cond_0

    add-int/2addr v3, v1

    .line 598
    iput v3, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfPages:I

    .line 601
    :cond_0
    iget v1, p0, Lde/telekom/epub/ui/views/PagingView;->currentPage:I

    iget v2, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfPages:I

    if-le v1, v2, :cond_1

    .line 602
    iput v2, p0, Lde/telekom/epub/ui/views/PagingView;->currentPage:I

    .line 605
    :cond_1
    iget v1, p0, Lde/telekom/epub/ui/views/PagingView;->currentPage:I

    add-int/lit8 v2, v1, -0x1

    iget v3, p0, Lde/telekom/epub/ui/views/PagingView;->elementsPerOnPage:I

    mul-int v2, v2, v3

    .line 607
    iget v4, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfPages:I

    if-ne v1, v4, :cond_2

    move v3, v0

    goto :goto_0

    :cond_2
    add-int/2addr v3, v2

    :goto_0
    if-ge v2, v3, :cond_9

    .line 616
    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView;->listAdapter:Landroid/widget/ListAdapter;

    iget-object v4, p0, Lde/telekom/epub/ui/views/PagingView;->recycleListViews:[Landroid/view/View;

    if-nez v4, :cond_3

    const/4 v4, 0x0

    goto :goto_1

    :cond_3
    iget v5, p0, Lde/telekom/epub/ui/views/PagingView;->elementsPerOnPage:I

    rem-int v5, v2, v5

    aget-object v4, v4, v5

    :goto_1
    invoke-interface {v1, v2, v4, p0}, Landroid/widget/ListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 617
    iget-object v4, p0, Lde/telekom/epub/ui/views/PagingView;->recycleListViews:[Landroid/view/View;

    if-eqz v4, :cond_4

    .line 618
    iget v5, p0, Lde/telekom/epub/ui/views/PagingView;->elementsPerOnPage:I

    rem-int v5, v2, v5

    aput-object v1, v4, v5

    :cond_4
    if-eqz v1, :cond_7

    .line 623
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    if-eqz v4, :cond_5

    .line 624
    instance-of v5, v4, Landroid/widget/LinearLayout;

    if-eqz v5, :cond_5

    .line 625
    check-cast v4, Landroid/widget/LinearLayout;

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 628
    :cond_5
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/views/PagingView;->addView(Landroid/view/View;)V

    .line 629
    iget-object v4, p0, Lde/telekom/epub/ui/views/PagingView;->onItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    if-eqz v4, :cond_6

    .line 630
    new-instance v4, Lde/telekom/epub/ui/views/PagingView$8;

    invoke-direct {v4, p0, v1, v2}, Lde/telekom/epub/ui/views/PagingView$8;-><init>(Lde/telekom/epub/ui/views/PagingView;Landroid/view/View;I)V

    invoke-virtual {v1, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 644
    :cond_6
    new-instance v4, Lde/telekom/epub/ui/views/PagingView$9;

    invoke-direct {v4, p0, v1, v2}, Lde/telekom/epub/ui/views/PagingView$9;-><init>(Lde/telekom/epub/ui/views/PagingView;Landroid/view/View;I)V

    invoke-virtual {v1, v4}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    :cond_7
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 661
    :cond_8
    iput v1, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfPages:I

    .line 663
    :cond_9
    iget v1, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfPages:I

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/views/PagingView;->changeViewVisibilty(II)V

    .line 666
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PagingView;->getRootView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0800e4

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 667
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    const/4 v2, 0x0

    .line 668
    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 669
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private refreshAndResetCounter()V
    .locals 3

    const/4 v0, 0x0

    .line 285
    iput v0, p0, Lde/telekom/epub/ui/views/PagingView;->refreshCountList:I

    .line 286
    iput v0, p0, Lde/telekom/epub/ui/views/PagingView;->refreshCountGrid:I

    .line 287
    invoke-static {p0, v0}, Lde/telekom/epub/utils/ScreenHelper;->fullRefreshPartial(Landroid/view/View;Z)V

    .line 288
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PagingView;->getRootView()Landroid/view/View;

    move-result-object v0

    const-wide/16 v1, 0x12c

    invoke-virtual {v0, v1, v2}, Landroid/view/View;->postInvalidateDelayed(J)V

    return-void
.end method

.method private refreshIfNessaccary()V
    .locals 6

    .line 807
    iget v0, p0, Lde/telekom/epub/ui/views/PagingView;->currentViewMode:I

    const-wide/16 v1, 0x12c

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v0, v3, :cond_0

    .line 808
    iget v0, p0, Lde/telekom/epub/ui/views/PagingView;->refreshCountList:I

    add-int/2addr v0, v3

    iput v0, p0, Lde/telekom/epub/ui/views/PagingView;->refreshCountList:I

    iget v3, p0, Lde/telekom/epub/ui/views/PagingView;->refreshThresholdList:I

    if-lt v0, v3, :cond_1

    .line 809
    iput v4, p0, Lde/telekom/epub/ui/views/PagingView;->refreshCountList:I

    .line 810
    invoke-static {p0, v4}, Lde/telekom/epub/utils/ScreenHelper;->fullRefreshPartial(Landroid/view/View;Z)V

    .line 811
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PagingView;->getRootView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Landroid/view/View;->postInvalidateDelayed(J)V

    goto :goto_0

    :cond_0
    const/4 v5, 0x2

    if-ne v0, v5, :cond_1

    .line 815
    iget v0, p0, Lde/telekom/epub/ui/views/PagingView;->refreshCountGrid:I

    add-int/2addr v0, v3

    iput v0, p0, Lde/telekom/epub/ui/views/PagingView;->refreshCountGrid:I

    iget v3, p0, Lde/telekom/epub/ui/views/PagingView;->refreshThresholdGrid:I

    if-lt v0, v3, :cond_1

    .line 816
    iput v4, p0, Lde/telekom/epub/ui/views/PagingView;->refreshCountGrid:I

    .line 817
    invoke-static {p0, v4}, Lde/telekom/epub/utils/ScreenHelper;->fullRefreshPartial(Landroid/view/View;Z)V

    .line 818
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PagingView;->getRootView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Landroid/view/View;->postInvalidateDelayed(J)V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public clearPaging()V
    .locals 2

    .line 173
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PagingView;->initControlls()V

    const/16 v0, 0x8

    .line 174
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/PagingView;->setVisibility(I)V

    .line 175
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PagingView;->hideNavigationBar()V

    .line 176
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->emtpyView:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 177
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 187
    invoke-super {p0, p1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public getGotoButtonTextFormat()Ljava/lang/String;
    .locals 1

    .line 200
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->gotoButtonTextFormat:Ljava/lang/String;

    return-object v0
.end method

.method public getNumberOfHorizontalElements()I
    .locals 1

    .line 205
    iget v0, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfHorizontalElements:I

    return v0
.end method

.method public getNumberOfVerticalElements()I
    .locals 1

    .line 215
    iget v0, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfVerticalElements:I

    return v0
.end method

.method public getOnItemLongClickListener()Landroid/widget/AdapterView$OnItemLongClickListener;
    .locals 1

    .line 948
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->onItemLongClickListener:Landroid/widget/AdapterView$OnItemLongClickListener;

    return-object v0
.end method

.method public getRefreshThresholdGrid()I
    .locals 1

    .line 220
    iget v0, p0, Lde/telekom/epub/ui/views/PagingView;->refreshThresholdGrid:I

    return v0
.end method

.method public getRefreshThresholdList()I
    .locals 1

    .line 225
    iget v0, p0, Lde/telekom/epub/ui/views/PagingView;->refreshThresholdList:I

    return v0
.end method

.method public gotoElement(I)V
    .locals 1

    if-lez p1, :cond_0

    .line 232
    iget v0, p0, Lde/telekom/epub/ui/views/PagingView;->elementsPerOnPage:I

    div-int/2addr p1, v0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    add-int/lit8 p1, p1, 0x1

    .line 235
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/PagingView;->gotoPage(I)V

    return-void
.end method

.method public hideKeyboard()Z
    .locals 2

    .line 297
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->keyboardView:Lde/telekom/epub/ui/views/KeyboardView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/KeyboardView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 298
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->keyboardView:Lde/telekom/epub/ui/views/KeyboardView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/KeyboardView;->setVisibility(I)V

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public hideNavigationBar()V
    .locals 2

    .line 306
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PagingView;->initControlls()V

    .line 307
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->nextPageButton:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 308
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->previousPageButton:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 309
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->gotoPageButton:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    return-void
.end method

.method public init()V
    .locals 2

    .line 320
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PagingView;->initControlls()V

    .line 321
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PagingView;->removeAllViews()V

    const/4 v0, 0x1

    .line 322
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/PagingView;->setOrientation(I)V

    .line 323
    iget v1, p0, Lde/telekom/epub/ui/views/PagingView;->currentViewMode:I

    if-ne v1, v0, :cond_1

    .line 324
    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView;->listAdapter:Landroid/widget/ListAdapter;

    if-nez v1, :cond_0

    return-void

    .line 327
    :cond_0
    iput v0, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfHorizontalElements:I

    .line 328
    iget v0, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfVerticalListElements:I

    iput v0, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfVerticalElements:I

    .line 329
    iput v0, p0, Lde/telekom/epub/ui/views/PagingView;->elementsPerOnPage:I

    .line 330
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PagingView;->initPagingListView()V

    goto :goto_0

    .line 332
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->gridAdapter:Landroid/widget/ListAdapter;

    if-nez v0, :cond_2

    return-void

    .line 335
    :cond_2
    iget v0, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfHorizontalGridElements:I

    iput v0, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfHorizontalElements:I

    .line 336
    iget v1, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfVerticalGridElements:I

    iput v1, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfVerticalElements:I

    mul-int v1, v1, v0

    .line 337
    iput v1, p0, Lde/telekom/epub/ui/views/PagingView;->elementsPerOnPage:I

    .line 338
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PagingView;->initPagingGridView()V

    .line 340
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->onPagingViewInitializedListener:Lde/telekom/epub/ui/views/PagingView$OnPagingViewInitialized;

    if-eqz v0, :cond_3

    .line 341
    invoke-interface {v0}, Lde/telekom/epub/ui/views/PagingView$OnPagingViewInitialized;->onPagingViewInitialized()V

    :cond_3
    return-void
.end method

.method public isFirstPage()Z
    .locals 2

    .line 674
    iget v0, p0, Lde/telekom/epub/ui/views/PagingView;->currentPage:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public isLastPage()Z
    .locals 2

    .line 679
    iget v0, p0, Lde/telekom/epub/ui/views/PagingView;->currentPage:I

    iget v1, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfPages:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isShownEmptyView()Z
    .locals 1

    .line 684
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->emtpyView:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected onLayout(ZIIII)V
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p4

    .line 693
    invoke-super/range {p0 .. p5}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->onLayout(ZIIII)V

    .line 694
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/views/PagingView;->getChildCount()I

    move-result v3

    if-lez v3, :cond_3

    sub-int v4, p3, p5

    .line 696
    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v5

    iget v6, v0, Lde/telekom/epub/ui/views/PagingView;->numberOfVerticalElements:I

    div-int/2addr v5, v6

    .line 698
    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    iget v6, v0, Lde/telekom/epub/ui/views/PagingView;->numberOfVerticalElements:I

    mul-int v6, v6, v5

    sub-int/2addr v4, v6

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_0
    if-ge v7, v3, :cond_3

    if-nez v7, :cond_0

    add-int v9, v8, v5

    add-int/2addr v9, v4

    goto :goto_1

    :cond_0
    add-int v9, v8, v5

    .line 708
    :goto_1
    invoke-virtual {v0, v7}, Lde/telekom/epub/ui/views/PagingView;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/view/ViewGroup;

    .line 709
    invoke-virtual {v10, v1, v8, v2, v9}, Landroid/view/ViewGroup;->layout(IIII)V

    .line 710
    iget v8, v0, Lde/telekom/epub/ui/views/PagingView;->numberOfHorizontalElements:I

    const/4 v11, 0x1

    if-le v8, v11, :cond_2

    .line 711
    invoke-virtual {v10}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v8

    sub-int v11, v1, v2

    .line 712
    invoke-static {v11}, Ljava/lang/Math;->abs(I)I

    move-result v12

    iget v13, v0, Lde/telekom/epub/ui/views/PagingView;->numberOfHorizontalElements:I

    div-int/2addr v12, v13

    .line 714
    invoke-static {v11}, Ljava/lang/Math;->abs(I)I

    move-result v11

    iget v13, v0, Lde/telekom/epub/ui/views/PagingView;->numberOfHorizontalElements:I

    mul-int v13, v13, v12

    sub-int/2addr v11, v13

    if-lez v8, :cond_2

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_2
    if-ge v13, v8, :cond_2

    if-nez v7, :cond_1

    add-int v15, v14, v12

    add-int/2addr v15, v11

    goto :goto_3

    :cond_1
    add-int v15, v14, v12

    .line 725
    :goto_3
    invoke-virtual {v10, v13}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 726
    invoke-virtual {v0, v14, v6, v15, v5}, Landroid/view/View;->layout(IIII)V

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, p0

    move v14, v15

    goto :goto_2

    :cond_2
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, p0

    move v8, v9

    goto :goto_0

    :cond_3
    return-void
.end method

.method protected onMeasure(II)V
    .locals 16

    move-object/from16 v0, p0

    .line 742
    invoke-super/range {p0 .. p2}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->onMeasure(II)V

    .line 743
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/views/PagingView;->getChildCount()I

    move-result v1

    if-lez v1, :cond_3

    .line 745
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/views/PagingView;->getMeasuredHeight()I

    move-result v2

    iget v3, v0, Lde/telekom/epub/ui/views/PagingView;->numberOfVerticalElements:I

    div-int/2addr v2, v3

    .line 747
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/views/PagingView;->getMeasuredHeight()I

    move-result v3

    iget v4, v0, Lde/telekom/epub/ui/views/PagingView;->numberOfVerticalElements:I

    mul-int v4, v4, v2

    sub-int/2addr v3, v4

    .line 749
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/views/PagingView;->getMeasuredWidth()I

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    .line 750
    invoke-static {v4, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    .line 751
    invoke-static {v2, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v7

    add-int/2addr v3, v2

    .line 754
    invoke-static {v3, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_0
    if-ge v9, v1, :cond_3

    .line 758
    invoke-virtual {v0, v9}, Lde/telekom/epub/ui/views/PagingView;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/view/ViewGroup;

    if-nez v9, :cond_0

    .line 760
    invoke-virtual {v10, v6, v3}, Landroid/view/ViewGroup;->measure(II)V

    goto :goto_1

    .line 762
    :cond_0
    invoke-virtual {v10, v6, v7}, Landroid/view/ViewGroup;->measure(II)V

    .line 764
    :goto_1
    iget v11, v0, Lde/telekom/epub/ui/views/PagingView;->numberOfHorizontalElements:I

    const/4 v12, 0x1

    if-le v11, v12, :cond_2

    .line 765
    invoke-virtual {v10}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v11

    .line 766
    iget v12, v0, Lde/telekom/epub/ui/views/PagingView;->numberOfHorizontalElements:I

    div-int v13, v4, v12

    mul-int v12, v12, v13

    sub-int v12, v4, v12

    .line 770
    invoke-static {v13, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v14

    .line 771
    invoke-static {v2, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v15

    add-int/2addr v13, v12

    .line 774
    invoke-static {v13, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v12

    if-lez v11, :cond_2

    const/4 v13, 0x0

    :goto_2
    if-ge v13, v11, :cond_2

    .line 779
    invoke-virtual {v10, v13}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    if-nez v9, :cond_1

    .line 781
    invoke-virtual {v5, v12, v15}, Landroid/view/View;->measure(II)V

    goto :goto_3

    .line 783
    :cond_1
    invoke-virtual {v5, v14, v15}, Landroid/view/View;->measure(II)V

    :goto_3
    add-int/lit8 v13, v13, 0x1

    const/high16 v5, 0x40000000    # 2.0f

    goto :goto_2

    :cond_2
    add-int/lit8 v9, v9, 0x1

    const/high16 v5, 0x40000000    # 2.0f

    goto :goto_0

    :cond_3
    return-void
.end method

.method public onPagingKeyboardCanceled()V
    .locals 2

    .line 795
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->keyboardView:Lde/telekom/epub/ui/views/KeyboardView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/KeyboardView;->setVisibility(I)V

    return-void
.end method

.method public onPagingKeyboardInputEntered(I)V
    .locals 2

    .line 801
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->keyboardView:Lde/telekom/epub/ui/views/KeyboardView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/KeyboardView;->setVisibility(I)V

    .line 802
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/PagingView;->gotoPage(I)V

    return-void
.end method

.method public reallyHideNavigationBar()V
    .locals 2

    .line 314
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->completeView:Landroid/widget/RelativeLayout;

    const v1, 0x7f0800e0

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public resetPaging()V
    .locals 1

    const/4 v0, 0x1

    .line 825
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/views/PagingView;->gotoPage(I)V

    return-void
.end method

.method public setCurrentPage(I)V
    .locals 0

    .line 830
    iput p1, p0, Lde/telekom/epub/ui/views/PagingView;->currentPage:I

    return-void
.end method

.method public setEmptyView(Landroid/widget/LinearLayout;)V
    .locals 3

    .line 835
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->emtpyView:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 836
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 837
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->emtpyView:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 838
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->emtpyView:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v1, -0x1
    invoke-direct {v2, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {p1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 840
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/ui/views/PagingView;->emtpyView:Landroid/widget/LinearLayout;

    :goto_0
    return-void
.end method

.method public setEmptyViewButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 2

    .line 846
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PagingView;->getCompleteView()Landroid/widget/RelativeLayout;

    move-result-object v0

    const v1, 0x7f0800c3

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 848
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 849
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p1, 0x0

    .line 850
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setVisibility(I)V

    return-void
.end method

.method public setEmptyViewText(Landroid/text/Spannable;)V
    .locals 2

    .line 874
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PagingView;->getCompleteView()Landroid/widget/RelativeLayout;

    move-result-object v0

    const v1, 0x7f0800c5

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 876
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setEmptyViewText(Landroid/text/Spanned;Z)V
    .locals 2

    .line 881
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PagingView;->getCompleteView()Landroid/widget/RelativeLayout;

    move-result-object v0

    const v1, 0x7f0800c5

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz p2, :cond_0

    const/4 p2, 0x3

    .line 884
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 886
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setEmptyViewText(Ljava/lang/String;)V
    .locals 2

    .line 861
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PagingView;->getCompleteView()Landroid/widget/RelativeLayout;

    move-result-object v0

    const v1, 0x7f0800c5

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 863
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setGotoButtonTextFormat(Ljava/lang/String;)V
    .locals 0

    .line 891
    iput-object p1, p0, Lde/telekom/epub/ui/views/PagingView;->gotoButtonTextFormat:Ljava/lang/String;

    return-void
.end method

.method public setGridAdapter(Landroid/widget/ListAdapter;IIZ)V
    .locals 1

    const/4 v0, 0x2

    .line 897
    iput v0, p0, Lde/telekom/epub/ui/views/PagingView;->currentViewMode:I

    .line 898
    iput-object p1, p0, Lde/telekom/epub/ui/views/PagingView;->gridAdapter:Landroid/widget/ListAdapter;

    .line 899
    iput p2, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfHorizontalGridElements:I

    .line 900
    iput p3, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfVerticalGridElements:I

    mul-int p2, p2, p3

    .line 901
    new-array p2, p2, [Landroid/view/View;

    iput-object p2, p0, Lde/telekom/epub/ui/views/PagingView;->recycleGridViews:[Landroid/view/View;

    .line 902
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PagingView;->init()V

    .line 903
    new-instance p2, Lde/telekom/epub/ui/views/PagingView$10;

    invoke-direct {p2, p0}, Lde/telekom/epub/ui/views/PagingView$10;-><init>(Lde/telekom/epub/ui/views/PagingView;)V

    invoke-interface {p1, p2}, Landroid/widget/ListAdapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    xor-int/lit8 p1, p4, 0x1

    .line 911
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/PagingView;->isBottomPaddingEnabled:Z

    return-void
.end method

.method public setListAdapter(Landroid/widget/ListAdapter;I)V
    .locals 1

    const/4 v0, 0x1

    .line 916
    iput v0, p0, Lde/telekom/epub/ui/views/PagingView;->currentViewMode:I

    .line 917
    iput-object p1, p0, Lde/telekom/epub/ui/views/PagingView;->listAdapter:Landroid/widget/ListAdapter;

    .line 918
    iput p2, p0, Lde/telekom/epub/ui/views/PagingView;->numberOfVerticalListElements:I

    .line 919
    new-array p2, p2, [Landroid/view/View;

    iput-object p2, p0, Lde/telekom/epub/ui/views/PagingView;->recycleListViews:[Landroid/view/View;

    .line 920
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PagingView;->init()V

    .line 921
    new-instance p2, Lde/telekom/epub/ui/views/PagingView$11;

    invoke-direct {p2, p0}, Lde/telekom/epub/ui/views/PagingView$11;-><init>(Lde/telekom/epub/ui/views/PagingView;)V

    invoke-interface {p1, p2}, Landroid/widget/ListAdapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    return-void
.end method

.method public setOnInitializationFinishedListener(Lde/telekom/epub/ui/views/PagingView$OnPagingViewInitialized;)V
    .locals 0

    .line 933
    iput-object p1, p0, Lde/telekom/epub/ui/views/PagingView;->onPagingViewInitializedListener:Lde/telekom/epub/ui/views/PagingView$OnPagingViewInitialized;

    return-void
.end method

.method public setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V
    .locals 0

    .line 938
    iput-object p1, p0, Lde/telekom/epub/ui/views/PagingView;->onItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    return-void
.end method

.method public setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V
    .locals 0

    .line 943
    iput-object p1, p0, Lde/telekom/epub/ui/views/PagingView;->onItemLongClickListener:Landroid/widget/AdapterView$OnItemLongClickListener;

    return-void
.end method

.method public setOnPagingChangedListener(Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;)V
    .locals 0

    .line 953
    iput-object p1, p0, Lde/telekom/epub/ui/views/PagingView;->onPagingChangedListener:Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;

    return-void
.end method

.method public setPagingViewController(Lde/telekom/epub/ui/views/PagingView$PagingViewController;)V
    .locals 0

    .line 958
    iput-object p1, p0, Lde/telekom/epub/ui/views/PagingView;->pagingViewController:Lde/telekom/epub/ui/views/PagingView$PagingViewController;

    return-void
.end method

.method public setRefreshThresholdGrid(I)V
    .locals 0

    .line 963
    iput p1, p0, Lde/telekom/epub/ui/views/PagingView;->refreshThresholdGrid:I

    return-void
.end method

.method public setRefreshThresholdList(I)V
    .locals 0

    .line 968
    iput p1, p0, Lde/telekom/epub/ui/views/PagingView;->refreshThresholdList:I

    return-void
.end method

.method public setSwipeGestureDetectionOuterLeftListener(Lde/telekom/epub/ui/views/PagingView$SwipeGestureDetectionOuterLeftListener;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lde/telekom/epub/ui/views/PagingView;->swipeGestureDetectionOuterLeftListener:Lde/telekom/epub/ui/views/PagingView$SwipeGestureDetectionOuterLeftListener;

    return-void
.end method

.method public setViewMode(IZ)V
    .locals 0

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    .line 974
    iput p2, p0, Lde/telekom/epub/ui/views/PagingView;->refreshCountGrid:I

    .line 975
    iput p2, p0, Lde/telekom/epub/ui/views/PagingView;->refreshCountList:I

    .line 977
    :cond_0
    iput p1, p0, Lde/telekom/epub/ui/views/PagingView;->currentViewMode:I

    .line 978
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PagingView;->init()V

    return-void
.end method

.method public showGotoPageButton()V
    .locals 2

    .line 983
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->letterBar:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 984
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->gotoPageButton:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public showKeyboard()V
    .locals 2

    .line 989
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->keyboardView:Lde/telekom/epub/ui/views/KeyboardView;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 990
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/KeyboardView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public showLetterBar()V
    .locals 2

    .line 996
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->letterBar:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 997
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->gotoPageButton:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public showNavigationBar()V
    .locals 2

    .line 1002
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->nextPageButton:Landroid/view/View;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 1003
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->previousPageButton:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 1004
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView;->gotoPageButton:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    return-void
.end method
