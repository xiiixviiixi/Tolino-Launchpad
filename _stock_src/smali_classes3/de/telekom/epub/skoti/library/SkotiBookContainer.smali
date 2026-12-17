.class public Lde/telekom/epub/skoti/library/SkotiBookContainer;
.super Ljava/lang/Object;
.source "SkotiBookContainer.java"

# interfaces
.implements Lde/telekom/epub/ui/views/PagingView$PagingViewController;


# static fields
.field private static currentPage:I = 0x1


# instance fields
.field private activity:Landroid/app/Activity;

.field private final compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

.field private contentGridAdapter:Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;

.field protected contentList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation
.end field

.field private final noAuthorString:Ljava/lang/String;

.field private pagingView:Lde/telekom/epub/ui/views/PagingView;

.field private final showFinishedReadings:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Lde/telekom/epub/skoti/library/SkotiPresenter;Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;)V
    .locals 7

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 48
    iput-boolean v0, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->showFinishedReadings:Z

    .line 58
    iput-object p1, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->activity:Landroid/app/Activity;

    .line 59
    new-instance v0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;

    const/4 v3, 0x0

    move-object v1, v0

    move-object v2, p1

    move-object v4, p0

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;-><init>(Landroid/app/Activity;Ljava/util/List;Lde/telekom/epub/skoti/library/SkotiBookContainer;Lde/telekom/epub/skoti/library/SkotiPresenter;Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;)V

    iput-object v0, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->contentGridAdapter:Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;

    const p2, 0x7f0e00cd

    .line 60
    invoke-virtual {p1, p2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->noAuthorString:Ljava/lang/String;

    .line 61
    new-instance p1, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    return-void
.end method

.method static synthetic access$002(I)I
    .locals 0

    .line 39
    sput p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->currentPage:I

    return p0
.end method

.method private getLetterForDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/Character;
    .locals 1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 213
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthorString()Ljava/lang/String;

    move-result-object p1

    .line 214
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "#"

    .line 217
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 218
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    return-object p1
.end method

.method private initEmptyLibraryButton(Landroid/view/View;)V
    .locals 2

    const v0, 0x7f0803af

    .line 198
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/views/TelekomButton;

    .line 199
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->activity:Landroid/app/Activity;

    const v1, 0x7f0e00be

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 201
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isSkotiShopActive()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    .line 200
    :goto_0
    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setVisibility(I)V

    .line 202
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomButton;->setText(Ljava/lang/CharSequence;)V

    .line 203
    new-instance v0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiBookContainer$WStDEhBgwWsiymb4vKRKjsxWPAY;

    invoke-direct {v0, p0}, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiBookContainer$WStDEhBgwWsiymb4vKRKjsxWPAY;-><init>(Lde/telekom/epub/skoti/library/SkotiBookContainer;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initEmptyLibraryTextViews(Landroid/view/View;)V
    .locals 3

    const v0, 0x7f0803ae

    .line 189
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 190
    iget-object v1, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->activity:Landroid/app/Activity;

    const v2, 0x7f0e0138

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f080460

    .line 191
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    const v1, 0x7f0e0136

    .line 192
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(I)V

    const v0, 0x7f0803ac

    .line 193
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x8

    .line 194
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private updateContentList(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)V"
        }
    .end annotation

    .line 168
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->contentList:Ljava/util/List;

    if-nez v0, :cond_0

    .line 169
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->contentList:Ljava/util/List;

    :cond_0
    if-eqz p1, :cond_1

    .line 171
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 172
    iput-object p1, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->contentList:Ljava/util/List;

    .line 173
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->contentGridAdapter:Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;

    invoke-virtual {v0, p1}, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->updateContentList(Ljava/util/List;)V

    goto :goto_0

    .line 176
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/PagingView;->clearPaging()V

    .line 177
    iget-object p1, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {p0, p1}, Lde/telekom/epub/skoti/library/SkotiBookContainer;->initEmptyLibraryView(Lde/telekom/epub/ui/views/PagingView;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public clean()V
    .locals 2

    .line 149
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "Disposing skoti deliverables"

    .line 150
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 151
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V

    :cond_0
    return-void
.end method

.method public cleanUp()V
    .locals 1

    .line 109
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->contentGridAdapter:Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;

    invoke-virtual {v0}, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->cleanUp()V

    const/4 v0, 0x0

    .line 110
    iput-object v0, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->contentGridAdapter:Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;

    .line 111
    iput-object v0, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->activity:Landroid/app/Activity;

    return-void
.end method

.method public getGridAdapter()Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;
    .locals 1

    .line 115
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->contentGridAdapter:Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;

    return-object v0
.end method

.method public getPositionForLetter(Ljava/lang/Character;)I
    .locals 6

    .line 94
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->contentList:Ljava/util/List;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 97
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Character;->charValue()C

    move-result p1

    invoke-static {p1}, Ljava/lang/Character;->getNumericValue(C)I

    move-result p1

    .line 98
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->contentList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 99
    invoke-direct {p0, v1}, Lde/telekom/epub/skoti/library/SkotiBookContainer;->getLetterForDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/Character;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 100
    invoke-virtual {v2}, Ljava/lang/Character;->charValue()C

    move-result v3

    const/4 v4, 0x0

    const-string v5, "#"

    invoke-virtual {v5, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v3, v4, :cond_1

    .line 101
    invoke-virtual {v2}, Ljava/lang/Character;->charValue()C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->getNumericValue(C)I

    move-result v2

    if-gt p1, v2, :cond_1

    .line 102
    iget-object p1, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->contentList:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    return p1

    .line 105
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->contentList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    return p1

    :cond_3
    :goto_0
    const/4 p1, -0x1

    return p1
.end method

.method public getViewItemFirstText(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;
    .locals 4

    .line 119
    sget-object v0, Lde/telekom/epub/utils/OrderBy;->AUTHOR:Lde/telekom/epub/utils/OrderBy;

    if-eqz p1, :cond_4

    .line 122
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 123
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/application/SDCardHelper;->FILE_READER_CLIPPING:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 124
    sget-object p1, Lde/telekom/epub/application/SDCardHelper;->FILE_READER_CLIPPING:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 126
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 127
    sget-object v2, Lde/telekom/epub/business/types/PublishingType;->BOOK:Lde/telekom/epub/business/types/PublishingType;

    if-eq v1, v2, :cond_2

    sget-object v2, Lde/telekom/epub/business/types/PublishingType;->EDATA:Lde/telekom/epub/business/types/PublishingType;

    if-eq v1, v2, :cond_2

    sget-object v2, Lde/telekom/epub/business/types/PublishingType;->EXTRACT:Lde/telekom/epub/business/types/PublishingType;

    if-ne v1, v2, :cond_1

    goto :goto_0

    .line 134
    :cond_1
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublicationDate()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-eqz p1, :cond_4

    .line 136
    iget-object p1, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->activity:Landroid/app/Activity;

    const v2, 0x7f0e00ac

    invoke-virtual {p1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0, v1}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object p1

    .line 137
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 129
    :cond_2
    :goto_0
    invoke-virtual {v0}, Lde/telekom/epub/utils/OrderBy;->getId()I

    move-result v0

    sget-object v1, Lde/telekom/epub/utils/OrderBy;->AUTHOR:Lde/telekom/epub/utils/OrderBy;

    invoke-virtual {v1}, Lde/telekom/epub/utils/OrderBy;->getId()I

    move-result v1

    if-ne v0, v1, :cond_3

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthorString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_3
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthorStringWesternOrder()Ljava/lang/String;

    move-result-object p1

    .line 130
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 131
    iget-object p1, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->noAuthorString:Ljava/lang/String;

    goto :goto_2

    :cond_4
    const/4 p1, 0x0

    :cond_5
    :goto_2
    if-nez p1, :cond_6

    const-string p1, ""

    :cond_6
    return-object p1
.end method

.method protected initEmptyLibraryView(Lde/telekom/epub/ui/views/PagingView;)V
    .locals 3

    .line 182
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b00cb

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 183
    invoke-direct {p0, v0}, Lde/telekom/epub/skoti/library/SkotiBookContainer;->initEmptyLibraryTextViews(Landroid/view/View;)V

    .line 184
    invoke-direct {p0, v0}, Lde/telekom/epub/skoti/library/SkotiBookContainer;->initEmptyLibraryButton(Landroid/view/View;)V

    .line 185
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/PagingView;->setEmptyView(Landroid/widget/LinearLayout;)V

    return-void
.end method

.method public initPagingView(Landroid/widget/LinearLayout;)V
    .locals 4

    .line 65
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f090022

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    .line 66
    iget-object v1, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f090023

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    const v2, 0x7f0800e6

    .line 68
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/views/PagingView;

    iput-object p1, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    .line 69
    sget v2, Lde/telekom/epub/skoti/library/SkotiBookContainer;->currentPage:I

    invoke-virtual {p1, v2}, Lde/telekom/epub/ui/views/PagingView;->setCurrentPage(I)V

    .line 70
    invoke-virtual {p0}, Lde/telekom/epub/skoti/library/SkotiBookContainer;->updateThreadAction()V

    .line 72
    iget-object p1, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {p0}, Lde/telekom/epub/skoti/library/SkotiBookContainer;->getGridAdapter()Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v0, v1, v3}, Lde/telekom/epub/ui/views/PagingView;->setGridAdapter(Landroid/widget/ListAdapter;IIZ)V

    .line 77
    iget-object p1, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    new-instance v0, Lde/telekom/epub/skoti/library/SkotiBookContainer$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/skoti/library/SkotiBookContainer$1;-><init>(Lde/telekom/epub/skoti/library/SkotiBookContainer;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/PagingView;->setOnPagingChangedListener(Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;)V

    .line 88
    iget-object p1, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {p1, p0}, Lde/telekom/epub/ui/views/PagingView;->setPagingViewController(Lde/telekom/epub/ui/views/PagingView$PagingViewController;)V

    .line 89
    iget-object p1, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    const/4 v0, 0x2

    invoke-virtual {p1, v0, v3}, Lde/telekom/epub/ui/views/PagingView;->setViewMode(IZ)V

    return-void
.end method

.method public synthetic lambda$initEmptyLibraryButton$2$SkotiBookContainer(Landroid/view/View;)V
    .locals 0

    .line 204
    iget-object p1, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->activity:Landroid/app/Activity;

    invoke-static {p1}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->startSkotiWebShop(Landroid/content/Context;)V

    .line 205
    iget-object p1, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method public synthetic lambda$updateThreadAction$0$SkotiBookContainer()Lorg/reactivestreams/Publisher;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 156
    sget-object v0, Lde/telekom/epub/utils/OrderBy;->RECENT:Lde/telekom/epub/utils/OrderBy;

    const/4 v1, -0x1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lde/telekom/epub/business/DataFacade;->getSkotiDeliverables(Lde/telekom/epub/utils/OrderBy;IZ)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lio/reactivex/rxjava3/core/Flowable;->just(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Flowable;

    move-result-object v0

    return-object v0
.end method

.method public synthetic lambda$updateThreadAction$1$SkotiBookContainer(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 160
    invoke-direct {p0, p1}, Lde/telekom/epub/skoti/library/SkotiBookContainer;->updateContentList(Ljava/util/List;)V

    .line 161
    iget-object p1, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/PagingView;->showGotoPageButton()V

    return-void
.end method

.method protected trimGroupName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p1, :cond_0

    .line 222
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 223
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    const-string v0, "[A-Z\u00c4\u00d6\u00dc]"

    .line 224
    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u00c4"

    const-string v1, "A"

    .line 225
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "\u00d6"

    const-string v1, "O"

    .line 226
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "\u00dc"

    const-string v1, "U"

    .line 227
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const-string p1, "#"

    return-object p1
.end method

.method public updateThreadAction()V
    .locals 3

    .line 156
    new-instance v0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiBookContainer$GWoRs66lTg7a1VGzcCDABcyXp-g;

    invoke-direct {v0, p0}, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiBookContainer$GWoRs66lTg7a1VGzcCDABcyXp-g;-><init>(Lde/telekom/epub/skoti/library/SkotiBookContainer;)V

    invoke-static {v0}, Lio/reactivex/rxjava3/core/Flowable;->defer(Lio/reactivex/rxjava3/functions/Supplier;)Lio/reactivex/rxjava3/core/Flowable;

    move-result-object v0

    .line 157
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Flowable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Flowable;

    move-result-object v0

    .line 158
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Flowable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Flowable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiBookContainer$gJd2JSjN0bF3Py7oSxP8VIl4Uic;

    invoke-direct {v1, p0}, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiBookContainer$gJd2JSjN0bF3Py7oSxP8VIl4Uic;-><init>(Lde/telekom/epub/skoti/library/SkotiBookContainer;)V

    sget-object v2, Lde/telekom/epub/skoti/library/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;->INSTANCE:Lde/telekom/epub/skoti/library/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;

    .line 159
    invoke-virtual {v0, v1, v2}, Lio/reactivex/rxjava3/core/Flowable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    .line 164
    iget-object v1, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v1, v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method
