.class public Lde/telekom/epub/ui/views/DictionaryPagingView;
.super Lde/telekom/epub/ui/views/SwipePagingLinearLayout;
.source "DictionaryPagingView.java"

# interfaces
.implements Lde/telekom/epub/ui/views/KeyboardView$PagingKeyboardEventListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/views/DictionaryPagingView$PagingViewController;,
        Lde/telekom/epub/ui/views/DictionaryPagingView$OnPagingViewInitialized;,
        Lde/telekom/epub/ui/views/DictionaryPagingView$OnPagingChangedListener;,
        Lde/telekom/epub/ui/views/DictionaryPagingView$LetterButtonClickListener;
    }
.end annotation


# instance fields
.field private beginAfterACutMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private completeView:Landroid/widget/RelativeLayout;

.field private currentPage:I

.field protected disableGoToButtonTime:J

.field private drawWhite:Z

.field private final elementsPerOnPage:I

.field private emtpyView:Landroid/widget/LinearLayout;

.field private endAtItemIndex:I

.field private gotoButtonTextFormat:Ljava/lang/String;

.field private gotoPageButton:Landroid/widget/TextView;

.field private heightPerItemPerPage:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private isInititialized:Z

.field private keyboardView:Lde/telekom/epub/ui/views/KeyboardView;

.field private letterBar:Landroid/widget/LinearLayout;

.field private listAdapter:Landroid/widget/BaseAdapter;

.field private nextPageButton:Landroid/view/View;

.field private numberOfHorizontalElements:I

.field private final numberOfPages:I

.field private final numberOfVerticalElements:I

.field private onPagingChangedListener:Lde/telekom/epub/ui/views/DictionaryPagingView$OnPagingChangedListener;

.field private onPagingViewInitializedListener:Lde/telekom/epub/ui/views/DictionaryPagingView$OnPagingViewInitialized;

.field private final pageBoarders:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private pagingViewController:Lde/telekom/epub/ui/views/DictionaryPagingView$PagingViewController;

.field private previousPageButton:Landroid/view/View;

.field private refreshCountList:I

.field private refreshThresholdList:I

.field private row:I

.field private startAtItemIndex:I

.field private startOnPage:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 111
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;-><init>(Landroid/content/Context;)V

    .line 75
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->pageBoarders:Ljava/util/List;

    const/4 v0, 0x5

    .line 76
    iput v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->elementsPerOnPage:I

    const/4 v0, 0x1

    .line 77
    iput v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->numberOfVerticalElements:I

    .line 78
    iput v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->numberOfHorizontalElements:I

    const/16 v1, 0xa

    .line 79
    iput v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->numberOfPages:I

    .line 80
    iput v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->currentPage:I

    const/4 v0, 0x0

    .line 84
    iput-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->onPagingViewInitializedListener:Lde/telekom/epub/ui/views/DictionaryPagingView$OnPagingViewInitialized;

    .line 85
    iput-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->pagingViewController:Lde/telekom/epub/ui/views/DictionaryPagingView$PagingViewController;

    .line 86
    iput-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->onPagingChangedListener:Lde/telekom/epub/ui/views/DictionaryPagingView$OnPagingChangedListener;

    const/4 v1, 0x0

    .line 93
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->isInititialized:Z

    .line 95
    iput-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->completeView:Landroid/widget/RelativeLayout;

    .line 96
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->drawWhite:Z

    const/4 v0, 0x6

    .line 97
    iput v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->refreshThresholdList:I

    .line 98
    iput v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->refreshCountList:I

    .line 102
    iput v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->row:I

    .line 105
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->startOnPage:Ljava/util/HashMap;

    .line 106
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->beginAfterACutMap:Ljava/util/HashMap;

    .line 107
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->heightPerItemPerPage:Ljava/util/HashMap;

    const v0, 0x7f0e00bb

    .line 112
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->gotoButtonTextFormat:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 117
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 75
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->pageBoarders:Ljava/util/List;

    const/4 p2, 0x5

    .line 76
    iput p2, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->elementsPerOnPage:I

    const/4 p2, 0x1

    .line 77
    iput p2, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->numberOfVerticalElements:I

    .line 78
    iput p2, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->numberOfHorizontalElements:I

    const/16 v0, 0xa

    .line 79
    iput v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->numberOfPages:I

    .line 80
    iput p2, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->currentPage:I

    const/4 p2, 0x0

    .line 84
    iput-object p2, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->onPagingViewInitializedListener:Lde/telekom/epub/ui/views/DictionaryPagingView$OnPagingViewInitialized;

    .line 85
    iput-object p2, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->pagingViewController:Lde/telekom/epub/ui/views/DictionaryPagingView$PagingViewController;

    .line 86
    iput-object p2, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->onPagingChangedListener:Lde/telekom/epub/ui/views/DictionaryPagingView$OnPagingChangedListener;

    const/4 v0, 0x0

    .line 93
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->isInititialized:Z

    .line 95
    iput-object p2, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->completeView:Landroid/widget/RelativeLayout;

    .line 96
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->drawWhite:Z

    const/4 p2, 0x6

    .line 97
    iput p2, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->refreshThresholdList:I

    .line 98
    iput v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->refreshCountList:I

    .line 102
    iput v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->row:I

    .line 105
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->startOnPage:Ljava/util/HashMap;

    .line 106
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->beginAfterACutMap:Ljava/util/HashMap;

    .line 107
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->heightPerItemPerPage:Ljava/util/HashMap;

    const p2, 0x7f0e00bb

    .line 118
    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->gotoButtonTextFormat:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/views/DictionaryPagingView;)Lde/telekom/epub/ui/views/DictionaryPagingView$PagingViewController;
    .locals 0

    .line 25
    iget-object p0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->pagingViewController:Lde/telekom/epub/ui/views/DictionaryPagingView$PagingViewController;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/views/DictionaryPagingView;)I
    .locals 0

    .line 25
    iget p0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->currentPage:I

    return p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/views/DictionaryPagingView;I)V
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/DictionaryPagingView;->gotoPage(I)V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/views/DictionaryPagingView;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->gotoNextPage()V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/views/DictionaryPagingView;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->gotoPreviousPage()V

    return-void
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/views/DictionaryPagingView;)Landroid/widget/TextView;
    .locals 0

    .line 25
    iget-object p0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->gotoPageButton:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/views/DictionaryPagingView;)Landroid/view/View;
    .locals 0

    .line 25
    iget-object p0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->previousPageButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/views/DictionaryPagingView;)Landroid/view/View;
    .locals 0

    .line 25
    iget-object p0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->nextPageButton:Landroid/view/View;

    return-object p0
.end method

.method private changeViewVisibilty(II)V
    .locals 2

    const/4 v0, 0x0

    const/16 v1, 0x8

    if-lez p1, :cond_1

    .line 124
    iget-object p1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->emtpyView:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_0

    .line 125
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 127
    :cond_0
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->setVisibility(I)V

    goto :goto_0

    .line 129
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->emtpyView:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_2

    .line 130
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 132
    :cond_2
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/views/DictionaryPagingView;->setVisibility(I)V

    :goto_0
    const/4 p1, 0x1

    if-le p2, p1, :cond_3

    .line 135
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->showNavigationBar()V

    goto :goto_1

    .line 137
    :cond_3
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->hideNavigationBar()V

    :goto_1
    return-void
.end method

.method private getCompleteView()Landroid/widget/RelativeLayout;
    .locals 1

    .line 169
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->completeView:Landroid/widget/RelativeLayout;

    if-nez v0, :cond_0

    .line 170
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->completeView:Landroid/widget/RelativeLayout;

    .line 172
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->completeView:Landroid/widget/RelativeLayout;

    return-object v0
.end method

.method private getNumberOfPages()I
    .locals 1

    const/16 v0, 0xa

    return v0
.end method

.method private gotoNextPage()V
    .locals 3

    .line 212
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->isLastPage()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 213
    iget v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->currentPage:I

    add-int/2addr v0, v1

    iput v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->currentPage:I

    .line 214
    iget v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->endAtItemIndex:I

    add-int/2addr v0, v1

    iput v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->startAtItemIndex:I

    .line 215
    invoke-direct {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->refreshIfNessaccary()V

    goto :goto_0

    .line 217
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->refreshAndResetCounter()V

    .line 219
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->onPagingChangedListener:Lde/telekom/epub/ui/views/DictionaryPagingView$OnPagingChangedListener;

    if-eqz v0, :cond_1

    .line 220
    iget v2, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->currentPage:I

    invoke-interface {v0, v2}, Lde/telekom/epub/ui/views/DictionaryPagingView$OnPagingChangedListener;->onNextPageRequested(I)V

    .line 222
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->init()V

    .line 224
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->isLastPage()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 225
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->nextPageButton:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setEnabled(Z)V

    .line 227
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->previousPageButton:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 228
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->disableGoToButtonTime:J

    return-void
.end method

.method private gotoPage(I)V
    .locals 1

    const/4 v0, 0x1

    if-gt p1, v0, :cond_0

    .line 234
    iput v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->currentPage:I

    goto :goto_0

    .line 235
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->pageBoarders:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-le p1, v0, :cond_1

    .line 236
    iget-object p1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->pageBoarders:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->currentPage:I

    goto :goto_0

    .line 238
    :cond_1
    iput p1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->currentPage:I

    .line 240
    :goto_0
    invoke-direct {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->refreshIfNessaccary()V

    .line 241
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->init()V

    .line 242
    iget-object p1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->onPagingChangedListener:Lde/telekom/epub/ui/views/DictionaryPagingView$OnPagingChangedListener;

    if-eqz p1, :cond_2

    .line 243
    iget v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->currentPage:I

    invoke-interface {p1, v0}, Lde/telekom/epub/ui/views/DictionaryPagingView$OnPagingChangedListener;->onGotoPageRequested(I)V

    :cond_2
    return-void
.end method

.method private gotoPreviousPage()V
    .locals 3

    .line 249
    iget v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->currentPage:I

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    sub-int/2addr v0, v1

    .line 250
    iput v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->currentPage:I

    .line 251
    iget v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->startAtItemIndex:I

    sub-int/2addr v0, v1

    iput v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->endAtItemIndex:I

    .line 252
    invoke-direct {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->refreshIfNessaccary()V

    goto :goto_0

    .line 254
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->refreshAndResetCounter()V

    .line 256
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->onPagingChangedListener:Lde/telekom/epub/ui/views/DictionaryPagingView$OnPagingChangedListener;

    if-eqz v0, :cond_1

    .line 257
    iget v2, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->currentPage:I

    invoke-interface {v0, v2}, Lde/telekom/epub/ui/views/DictionaryPagingView$OnPagingChangedListener;->onPreviousPageRequested(I)V

    .line 259
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->init()V

    .line 261
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->isFirstPage()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 262
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->previousPageButton:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setEnabled(Z)V

    .line 264
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->nextPageButton:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 265
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->disableGoToButtonTime:J

    return-void
.end method

.method private initControlls()V
    .locals 2

    .line 318
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->isInititialized:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 321
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->isInititialized:Z

    .line 322
    invoke-direct {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->getCompleteView()Landroid/widget/RelativeLayout;

    move-result-object v0

    const v1, 0x7f0800c4

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->emtpyView:Landroid/widget/LinearLayout;

    .line 323
    invoke-direct {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->getCompleteView()Landroid/widget/RelativeLayout;

    move-result-object v0

    const v1, 0x7f080288

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->nextPageButton:Landroid/view/View;

    .line 325
    invoke-direct {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->getCompleteView()Landroid/widget/RelativeLayout;

    move-result-object v0

    const v1, 0x7f080289

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->previousPageButton:Landroid/view/View;

    .line 327
    invoke-direct {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->getCompleteView()Landroid/widget/RelativeLayout;

    move-result-object v0

    const v1, 0x7f080287

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->gotoPageButton:Landroid/widget/TextView;

    .line 329
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->nextPageButton:Landroid/view/View;

    new-instance v1, Lde/telekom/epub/ui/views/DictionaryPagingView$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/views/DictionaryPagingView$1;-><init>(Lde/telekom/epub/ui/views/DictionaryPagingView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 336
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->previousPageButton:Landroid/view/View;

    new-instance v1, Lde/telekom/epub/ui/views/DictionaryPagingView$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/views/DictionaryPagingView$2;-><init>(Lde/telekom/epub/ui/views/DictionaryPagingView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 343
    invoke-direct {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->getCompleteView()Landroid/widget/RelativeLayout;

    move-result-object v0

    const v1, 0x7f0800e5

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/KeyboardView;

    iput-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->keyboardView:Lde/telekom/epub/ui/views/KeyboardView;

    .line 344
    invoke-virtual {v0, p0}, Lde/telekom/epub/ui/views/KeyboardView;->setKeyBoardEventListener(Lde/telekom/epub/ui/views/KeyboardView$PagingKeyboardEventListener;)V

    .line 360
    new-instance v0, Lde/telekom/epub/ui/views/DictionaryPagingView$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/views/DictionaryPagingView$3;-><init>(Lde/telekom/epub/ui/views/DictionaryPagingView;)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->setOnInitializationFinishedListener(Lde/telekom/epub/ui/views/DictionaryPagingView$OnPagingViewInitialized;)V

    .line 380
    new-instance v0, Lde/telekom/epub/ui/views/DictionaryPagingView$4;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/views/DictionaryPagingView$4;-><init>(Lde/telekom/epub/ui/views/DictionaryPagingView;)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->setSwipeGestureDetectedListener(Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;)V

    return-void
.end method

.method private initLetterBar()V
    .locals 3

    .line 397
    invoke-direct {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->getCompleteView()Landroid/widget/RelativeLayout;

    move-result-object v0

    const v1, 0x7f0800c1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->letterBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 399
    new-instance v0, Lde/telekom/epub/ui/views/DictionaryPagingView$LetterButtonClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/views/DictionaryPagingView$LetterButtonClickListener;-><init>(Lde/telekom/epub/ui/views/DictionaryPagingView;Lde/telekom/epub/ui/views/DictionaryPagingView$1;)V

    .line 400
    iget-object v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800c6

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 402
    iget-object v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800c7

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 404
    iget-object v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800c8

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 406
    iget-object v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800c9

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 408
    iget-object v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800ca

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 410
    iget-object v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800cb

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 412
    iget-object v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800cc

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 414
    iget-object v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800cd

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 416
    iget-object v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800ce

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 418
    iget-object v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800cf

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 420
    iget-object v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800d0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 422
    iget-object v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800d1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 424
    iget-object v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800d2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 426
    iget-object v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800d3

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 428
    iget-object v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800d4

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 430
    iget-object v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800d5

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 432
    iget-object v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800d6

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 434
    iget-object v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800d7

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 436
    iget-object v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800d8

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 438
    iget-object v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800d9

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 440
    iget-object v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800da

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 442
    iget-object v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800db

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 444
    iget-object v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800dc

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 446
    iget-object v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800dd

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 448
    iget-object v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800de

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 450
    iget-object v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->letterBar:Landroid/widget/LinearLayout;

    const v2, 0x7f0800df

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method private initPagingListView()V
    .locals 16

    move-object/from16 v0, p0

    .line 457
    iget v1, v0, Lde/telekom/epub/ui/views/DictionaryPagingView;->currentPage:I

    const/4 v2, 0x1

    .line 520
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    if-ne v1, v2, :cond_0

    .line 458
    iget-object v4, v0, Lde/telekom/epub/ui/views/DictionaryPagingView;->startOnPage:Ljava/util/HashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v5, v0, Lde/telekom/epub/ui/views/DictionaryPagingView;->row:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v1, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 460
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->getHeight()I

    move-result v1

    .line 463
    iget-object v4, v0, Lde/telekom/epub/ui/views/DictionaryPagingView;->listAdapter:Landroid/widget/BaseAdapter;

    invoke-virtual {v4}, Landroid/widget/BaseAdapter;->getCount()I

    move-result v4

    .line 466
    iget-object v5, v0, Lde/telekom/epub/ui/views/DictionaryPagingView;->startOnPage:Ljava/util/HashMap;

    iget v6, v0, Lde/telekom/epub/ui/views/DictionaryPagingView;->currentPage:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 467
    iget-object v5, v0, Lde/telekom/epub/ui/views/DictionaryPagingView;->startOnPage:Ljava/util/HashMap;

    iget v6, v0, Lde/telekom/epub/ui/views/DictionaryPagingView;->currentPage:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_0

    :cond_1
    const/4 v5, 0x1

    :goto_0
    const/16 v6, 0x32

    .line 474
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->getMeasuredWidth()I

    move-result v7

    const/high16 v8, 0x40000000    # 2.0f

    .line 475
    invoke-static {v7, v8}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v7

    const/4 v8, 0x0

    .line 476
    invoke-static {v8, v8}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x1

    const/4 v13, 0x1

    :goto_1
    if-gt v10, v1, :cond_b

    if-ge v5, v4, :cond_b

    if-ge v11, v6, :cond_b

    if-eqz v12, :cond_b

    .line 482
    iget-object v14, v0, Lde/telekom/epub/ui/views/DictionaryPagingView;->listAdapter:Landroid/widget/BaseAdapter;

    const/4 v15, 0x0

    invoke-virtual {v14, v5, v15, v0}, Landroid/widget/BaseAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v14

    if-nez v14, :cond_2

    goto/16 :goto_8

    .line 486
    :cond_2
    invoke-virtual {v14, v7, v9}, Landroid/view/View;->measure(II)V

    .line 487
    invoke-virtual {v14}, Landroid/view/View;->getMeasuredHeight()I

    move-result v15

    sub-int v6, v1, v10

    add-int/2addr v10, v15

    .line 491
    iget v8, v0, Lde/telekom/epub/ui/views/DictionaryPagingView;->currentPage:I

    invoke-direct {v0, v8, v5, v15}, Lde/telekom/epub/ui/views/DictionaryPagingView;->putHeightPerItemPerPage(III)V

    .line 496
    iget-object v8, v0, Lde/telekom/epub/ui/views/DictionaryPagingView;->beginAfterACutMap:Ljava/util/HashMap;

    iget v2, v0, Lde/telekom/epub/ui/views/DictionaryPagingView;->currentPage:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v8, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    if-eqz v13, :cond_3

    .line 497
    iget-object v2, v0, Lde/telekom/epub/ui/views/DictionaryPagingView;->beginAfterACutMap:Ljava/util/HashMap;

    iget v8, v0, Lde/telekom/epub/ui/views/DictionaryPagingView;->currentPage:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    goto :goto_2

    :cond_3
    const/4 v2, 0x0

    :goto_2
    if-gt v15, v6, :cond_5

    if-eqz v2, :cond_4

    if-eqz v13, :cond_4

    goto :goto_3

    :cond_4
    add-int/lit8 v5, v5, 0x1

    const/4 v8, 0x1

    goto :goto_6

    :cond_5
    :goto_3
    sub-int/2addr v10, v15

    .line 503
    iget-object v8, v0, Lde/telekom/epub/ui/views/DictionaryPagingView;->listAdapter:Landroid/widget/BaseAdapter;

    check-cast v8, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;

    iget v13, v0, Lde/telekom/epub/ui/views/DictionaryPagingView;->currentPage:I

    invoke-virtual {v8, v13, v5, v6, v0}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->getCuttedView(IIILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v14

    if-nez v14, :cond_6

    goto :goto_8

    .line 507
    :cond_6
    invoke-virtual {v14, v7, v9}, Landroid/view/View;->measure(II)V

    .line 508
    invoke-virtual {v14}, Landroid/view/View;->getMeasuredHeight()I

    move-result v6

    add-int/2addr v10, v6

    .line 509
    iget v6, v0, Lde/telekom/epub/ui/views/DictionaryPagingView;->currentPage:I

    invoke-virtual {v14}, Landroid/view/View;->getMeasuredHeight()I

    move-result v8

    invoke-direct {v0, v6, v5, v8}, Lde/telekom/epub/ui/views/DictionaryPagingView;->putHeightPerItemPerPage(III)V

    if-eqz v2, :cond_8

    .line 511
    iget v2, v0, Lde/telekom/epub/ui/views/DictionaryPagingView;->currentPage:I

    invoke-direct {v0, v2, v5, v15}, Lde/telekom/epub/ui/views/DictionaryPagingView;->mustFurhterOnNextPage(III)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 512
    iget-object v2, v0, Lde/telekom/epub/ui/views/DictionaryPagingView;->beginAfterACutMap:Ljava/util/HashMap;

    iget v6, v0, Lde/telekom/epub/ui/views/DictionaryPagingView;->currentPage:I

    const/4 v8, 0x1

    add-int/2addr v6, v8

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v2, v6, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    :cond_7
    add-int/lit8 v5, v5, 0x1

    const/4 v8, 0x1

    :goto_4
    const/4 v13, 0x0

    goto :goto_6

    .line 520
    :cond_8
    iget-object v2, v0, Lde/telekom/epub/ui/views/DictionaryPagingView;->beginAfterACutMap:Ljava/util/HashMap;

    iget v6, v0, Lde/telekom/epub/ui/views/DictionaryPagingView;->currentPage:I

    const/4 v8, 0x1

    add-int/2addr v6, v8

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v2, v6, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_5
    xor-int/lit8 v12, v12, 0x1

    const/4 v8, 0x0

    goto :goto_4

    :goto_6
    if-gt v10, v1, :cond_9

    .line 528
    invoke-virtual {v0, v14}, Lde/telekom/epub/ui/views/DictionaryPagingView;->addView(Landroid/view/View;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_7

    :cond_9
    if-eqz v8, :cond_a

    add-int/lit8 v5, v5, -0x1

    .line 535
    :cond_a
    :goto_7
    iget-object v2, v0, Lde/telekom/epub/ui/views/DictionaryPagingView;->startOnPage:Ljava/util/HashMap;

    iget v6, v0, Lde/telekom/epub/ui/views/DictionaryPagingView;->currentPage:I

    const/4 v8, 0x1

    add-int/2addr v6, v8

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v2, v6, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x1

    const/16 v6, 0x32

    const/4 v8, 0x0

    goto/16 :goto_1

    :cond_b
    :goto_8
    const/16 v1, 0xa

    .line 540
    invoke-direct {v0, v1, v1}, Lde/telekom/epub/ui/views/DictionaryPagingView;->changeViewVisibilty(II)V

    return-void
.end method

.method private mustFurhterOnNextPage(III)Z
    .locals 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    :goto_0
    if-eqz v2, :cond_1

    .line 559
    iget-object v4, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->heightPerItemPerPage:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 560
    iget-object v4, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->heightPerItemPerPage:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/HashMap;

    .line 561
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 562
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    add-int/2addr v3, v4

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    goto :goto_0

    :cond_1
    if-ge v3, p3, :cond_2

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method private putHeightPerItemPerPage(III)V
    .locals 3

    .line 589
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 590
    iget-object v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->heightPerItemPerPage:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 591
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->heightPerItemPerPage:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    .line 593
    :cond_0
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {v0, p2, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 594
    iget-object p2, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->heightPerItemPerPage:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private refreshAndResetCounter()V
    .locals 3

    const/4 v0, 0x0

    .line 273
    iput v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->refreshCountList:I

    .line 274
    invoke-static {p0, v0}, Lde/telekom/epub/utils/ScreenHelper;->fullRefreshPartial(Landroid/view/View;Z)V

    .line 275
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->getRootView()Landroid/view/View;

    move-result-object v0

    const-wide/16 v1, 0x12c

    invoke-virtual {v0, v1, v2}, Landroid/view/View;->postInvalidateDelayed(J)V

    return-void
.end method

.method private refreshIfNessaccary()V
    .locals 3

    .line 599
    iget v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->refreshCountList:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->refreshCountList:I

    iget v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->refreshThresholdList:I

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    .line 600
    iput v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->refreshCountList:I

    .line 601
    invoke-static {p0, v0}, Lde/telekom/epub/utils/ScreenHelper;->fullRefreshPartial(Landroid/view/View;Z)V

    .line 602
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->getRootView()Landroid/view/View;

    move-result-object v0

    const-wide/16 v1, 0x12c

    invoke-virtual {v0, v1, v2}, Landroid/view/View;->postInvalidateDelayed(J)V

    :cond_0
    return-void
.end method


# virtual methods
.method public clearPaging()V
    .locals 2

    .line 143
    invoke-direct {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->initControlls()V

    const/16 v0, 0x8

    .line 144
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->setVisibility(I)V

    .line 145
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->hideNavigationBar()V

    .line 146
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->emtpyView:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 147
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 157
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->drawWhite:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 158
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->drawWhite:Z

    .line 160
    invoke-super {p0, p1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->draw(Landroid/graphics/Canvas;)V

    .line 161
    invoke-static {p0}, Lde/telekom/epub/utils/ScreenHelper;->regionalRefresh(Landroid/view/View;)Z

    goto :goto_0

    .line 163
    :cond_0
    invoke-super {p0, p1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->draw(Landroid/graphics/Canvas;)V

    :goto_0
    return-void
.end method

.method public getGotoButtonTextFormat()Ljava/lang/String;
    .locals 1

    .line 177
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->gotoButtonTextFormat:Ljava/lang/String;

    return-object v0
.end method

.method public getNumberOfHorizontalElements()I
    .locals 1

    .line 182
    iget v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->numberOfHorizontalElements:I

    return v0
.end method

.method public getNumberOfVerticalElements()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public getRefreshThresholdList()I
    .locals 1

    .line 197
    iget v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->refreshThresholdList:I

    return v0
.end method

.method public gotoElement(I)V
    .locals 0

    if-lez p1, :cond_0

    .line 204
    div-int/lit8 p1, p1, 0x5

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    add-int/lit8 p1, p1, 0x1

    .line 207
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/DictionaryPagingView;->gotoPage(I)V

    return-void
.end method

.method public hideKeyboard()Z
    .locals 2

    .line 284
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->keyboardView:Lde/telekom/epub/ui/views/KeyboardView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/KeyboardView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 285
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->keyboardView:Lde/telekom/epub/ui/views/KeyboardView;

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

    .line 293
    invoke-direct {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->initControlls()V

    .line 294
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->nextPageButton:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 295
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->previousPageButton:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 296
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->gotoPageButton:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    return-void
.end method

.method public init()V
    .locals 2

    .line 301
    invoke-direct {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->initControlls()V

    .line 302
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->removeAllViews()V

    const/4 v0, 0x1

    .line 303
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->setOrientation(I)V

    .line 304
    iget-object v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->listAdapter:Landroid/widget/BaseAdapter;

    if-nez v1, :cond_0

    return-void

    .line 307
    :cond_0
    iput v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->numberOfHorizontalElements:I

    .line 310
    invoke-direct {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->initPagingListView()V

    .line 311
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->onPagingViewInitializedListener:Lde/telekom/epub/ui/views/DictionaryPagingView$OnPagingViewInitialized;

    if-eqz v0, :cond_1

    .line 312
    invoke-interface {v0}, Lde/telekom/epub/ui/views/DictionaryPagingView$OnPagingViewInitialized;->onPagingViewInitialized()V

    :cond_1
    return-void
.end method

.method public isFirstPage()Z
    .locals 2

    .line 545
    iget v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->currentPage:I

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

    .line 550
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->startOnPage:Ljava/util/HashMap;

    iget v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->currentPage:I

    add-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public onPagingKeyboardCanceled()V
    .locals 2

    .line 577
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->keyboardView:Lde/telekom/epub/ui/views/KeyboardView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/KeyboardView;->setVisibility(I)V

    return-void
.end method

.method public onPagingKeyboardInputEntered(I)V
    .locals 2

    .line 583
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->keyboardView:Lde/telekom/epub/ui/views/KeyboardView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/KeyboardView;->setVisibility(I)V

    .line 584
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/DictionaryPagingView;->gotoPage(I)V

    return-void
.end method

.method public resetPaging()V
    .locals 1

    .line 610
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->removeAllViews()V

    .line 611
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->pageBoarders:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x1

    .line 612
    iput v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->currentPage:I

    .line 613
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->invalidate()V

    return-void
.end method

.method public setCurrentPage(I)V
    .locals 0

    .line 618
    iput p1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->currentPage:I

    return-void
.end method

.method public setEmptyViewButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 2

    .line 623
    invoke-direct {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->getCompleteView()Landroid/widget/RelativeLayout;

    move-result-object v0

    const v1, 0x7f0800c3

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 625
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 626
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p1, 0x0

    .line 627
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setVisibility(I)V

    return-void
.end method

.method public setEmptyViewText(Ljava/lang/String;)V
    .locals 2

    .line 640
    invoke-direct {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->getCompleteView()Landroid/widget/RelativeLayout;

    move-result-object v0

    const v1, 0x7f0800c5

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 642
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setGotoButtonTextFormat(Ljava/lang/String;)V
    .locals 0

    .line 647
    iput-object p1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->gotoButtonTextFormat:Ljava/lang/String;

    return-void
.end method

.method public setListAdapter(Landroid/widget/BaseAdapter;)V
    .locals 1

    .line 652
    iput-object p1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->listAdapter:Landroid/widget/BaseAdapter;

    .line 655
    new-instance v0, Lde/telekom/epub/ui/views/DictionaryPagingView$5;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/views/DictionaryPagingView$5;-><init>(Lde/telekom/epub/ui/views/DictionaryPagingView;)V

    invoke-virtual {p1, v0}, Landroid/widget/BaseAdapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    return-void
.end method

.method public setOnInitializationFinishedListener(Lde/telekom/epub/ui/views/DictionaryPagingView$OnPagingViewInitialized;)V
    .locals 0

    .line 667
    iput-object p1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->onPagingViewInitializedListener:Lde/telekom/epub/ui/views/DictionaryPagingView$OnPagingViewInitialized;

    return-void
.end method

.method public setOnPagingChangedListener(Lde/telekom/epub/ui/views/DictionaryPagingView$OnPagingChangedListener;)V
    .locals 0

    .line 681
    iput-object p1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->onPagingChangedListener:Lde/telekom/epub/ui/views/DictionaryPagingView$OnPagingChangedListener;

    return-void
.end method

.method public setPagingViewController(Lde/telekom/epub/ui/views/DictionaryPagingView$PagingViewController;)V
    .locals 0

    .line 686
    iput-object p1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->pagingViewController:Lde/telekom/epub/ui/views/DictionaryPagingView$PagingViewController;

    return-void
.end method

.method public setRefreshThresholdList(I)V
    .locals 0

    .line 691
    iput p1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->refreshThresholdList:I

    return-void
.end method

.method public setRow(I)V
    .locals 1

    .line 705
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->startOnPage:Ljava/util/HashMap;

    .line 706
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->heightPerItemPerPage:Ljava/util/HashMap;

    .line 707
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->beginAfterACutMap:Ljava/util/HashMap;

    .line 709
    iput p1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->row:I

    .line 710
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->init()V

    return-void
.end method

.method public showGotoPageButton()V
    .locals 2

    .line 715
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->letterBar:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 716
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->gotoPageButton:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public showKeyboard()V
    .locals 2

    .line 721
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->keyboardView:Lde/telekom/epub/ui/views/KeyboardView;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 722
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/KeyboardView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public showLetterBar()V
    .locals 2

    .line 728
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->letterBar:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 729
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->gotoPageButton:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public showNavigationBar()V
    .locals 2

    .line 734
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->nextPageButton:Landroid/view/View;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 735
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->previousPageButton:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 736
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView;->gotoPageButton:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    return-void
.end method
