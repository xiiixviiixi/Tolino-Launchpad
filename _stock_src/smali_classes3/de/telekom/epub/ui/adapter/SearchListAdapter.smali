.class public Lde/telekom/epub/ui/adapter/SearchListAdapter;
.super Landroid/widget/BaseAdapter;
.source "SearchListAdapter.java"

# interfaces
.implements Landroid/widget/ListAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/adapter/SearchListAdapter$OnOpenReaderCallback;,
        Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;
    }
.end annotation


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final imageProvider:Lde/telekom/epub/provider/CoverImageProvider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lde/telekom/epub/provider/CoverImageProvider<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final inflater:Landroid/view/LayoutInflater;

.field private noAuthorString:Ljava/lang/String;

.field private openReaderCallback:Lde/telekom/epub/ui/adapter/SearchListAdapter$OnOpenReaderCallback;

.field private final searchResultList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanSearchResult;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/util/List;Lde/telekom/epub/ui/adapter/SearchListAdapter$OnOpenReaderCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanSearchResult;",
            ">;",
            "Lde/telekom/epub/ui/adapter/SearchListAdapter$OnOpenReaderCallback;",
            ")V"
        }
    .end annotation

    .line 47
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 v0, 0x0

    .line 43
    iput-object v0, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter;->noAuthorString:Ljava/lang/String;

    .line 48
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter;->activity:Landroid/app/Activity;

    .line 49
    iput-object p2, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter;->searchResultList:Ljava/util/List;

    .line 50
    invoke-virtual {p1}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p2

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 51
    new-instance p2, Lde/telekom/epub/provider/CoverImageProvider;

    invoke-direct {p2}, Lde/telekom/epub/provider/CoverImageProvider;-><init>()V

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    .line 52
    iput-object p3, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter;->openReaderCallback:Lde/telekom/epub/ui/adapter/SearchListAdapter$OnOpenReaderCallback;

    const p2, 0x7f0e00cd

    .line 53
    invoke-virtual {p1, p2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter;->noAuthorString:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/adapter/SearchListAdapter;Lde/telekom/epub/business/beans/BeanSearchResult;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/adapter/SearchListAdapter;->handleOpen(Lde/telekom/epub/business/beans/BeanSearchResult;)V

    return-void
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/adapter/SearchListAdapter;)Lde/telekom/epub/ui/adapter/SearchListAdapter$OnOpenReaderCallback;
    .locals 0

    .line 29
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter;->openReaderCallback:Lde/telekom/epub/ui/adapter/SearchListAdapter$OnOpenReaderCallback;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/adapter/SearchListAdapter;Lde/telekom/epub/business/beans/BeanSearchResult;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/adapter/SearchListAdapter;->openOldStyle(Lde/telekom/epub/business/beans/BeanSearchResult;)V

    return-void
.end method

.method private adjustListElement(ILandroid/view/View;Landroid/view/ViewGroup;)V
    .locals 3

    .line 58
    invoke-virtual {p2}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    .line 59
    invoke-virtual {p2}, Landroid/view/View;->getPaddingRight()I

    move-result v1

    .line 60
    check-cast p3, Lde/telekom/epub/ui/views/PagingView;

    .line 61
    invoke-virtual {p3}, Lde/telekom/epub/ui/views/PagingView;->getNumberOfVerticalElements()I

    move-result v2

    .line 62
    invoke-virtual {p3}, Lde/telekom/epub/ui/views/PagingView;->getNumberOfHorizontalElements()I

    move-result p3

    .line 60
    invoke-direct {p0, p1, v2, p3}, Lde/telekom/epub/ui/adapter/SearchListAdapter;->getBackgroundResource(III)I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 63
    invoke-virtual {p2}, Landroid/view/View;->getPaddingTop()I

    move-result p1

    invoke-virtual {p2}, Landroid/view/View;->getPaddingBottom()I

    move-result p3

    invoke-virtual {p2, v0, p1, v1, p3}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method

.method private getAuthorName(Lde/telekom/epub/business/beans/BeanSearchResult;)Ljava/lang/String;
    .locals 3

    .line 199
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanSearchResult;->getAuthorName()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    if-eqz v0, :cond_0

    .line 200
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 201
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanSearchResult;->getAuthorFirstName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 202
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 203
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, v1

    .line 207
    :goto_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanSearchResult;->getAuthorLastName()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 208
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 209
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 211
    :cond_2
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 213
    :cond_3
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 214
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter;->noAuthorString:Ljava/lang/String;

    :cond_4
    return-object v0
.end method

.method private getBackgroundResource(III)I
    .locals 1

    mul-int v0, p2, p3

    .line 70
    rem-int/2addr p1, v0

    const/4 v0, 0x1

    sub-int/2addr p2, v0

    mul-int p2, p2, p3

    if-lt p1, p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    const p1, 0x7f070077

    goto :goto_1

    :cond_1
    const p1, 0x7f070076

    :goto_1
    return p1
.end method

.method private handleOpen(Lde/telekom/epub/business/beans/BeanSearchResult;)V
    .locals 3

    .line 154
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefRenderingEngineSelection()I

    move-result v0

    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_TENG:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v1, v1, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    if-eq v0, v1, :cond_1

    .line 155
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefRenderingEngineSelection()I

    move-result v0

    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_READIUM:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v1, v1, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 158
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanSearchResult;->getDeliverablePrimaryKey()J

    move-result-wide v1

    invoke-static {v1, v2}, Lde/telekom/epub/business/DataFacade;->getDeliverable(J)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/adapter/SearchListAdapter$2;

    invoke-direct {v2, p0, p1}, Lde/telekom/epub/ui/adapter/SearchListAdapter$2;-><init>(Lde/telekom/epub/ui/adapter/SearchListAdapter;Lde/telekom/epub/business/beans/BeanSearchResult;)V

    invoke-static {v0, v1, v2}, Lde/telekom/epub/reader/ReaderOpeningActivity;->shouldOpenWithLites(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;)V

    goto :goto_1

    .line 156
    :cond_1
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter;->openReaderCallback:Lde/telekom/epub/ui/adapter/SearchListAdapter$OnOpenReaderCallback;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanSearchResult;->getDeliverablePrimaryKey()J

    move-result-wide v1

    invoke-static {v1, v2}, Lde/telekom/epub/business/DataFacade;->getDeliverable(J)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p1

    invoke-interface {v0, p1}, Lde/telekom/epub/ui/adapter/SearchListAdapter$OnOpenReaderCallback;->onOpenReader(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    :goto_1
    return-void
.end method

.method private openOldStyle(Lde/telekom/epub/business/beans/BeanSearchResult;)V
    .locals 3

    .line 184
    new-instance v0, Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;-><init>()V

    .line 185
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanSearchResult;->getDeliverablePrimaryKey()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPrimaryKey(J)V

    .line 186
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanSearchResult;->getDeliverableId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setDeliverableId(Ljava/lang/String;)V

    .line 187
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter;->activity:Landroid/app/Activity;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {p1, v0, v1, v2}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startOpenReaderActivity(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;ZZ)V

    .line 188
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 83
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter;->searchResultList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 89
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter;->searchResultList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 7

    if-nez p2, :cond_0

    .line 103
    iget-object p2, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter;->inflater:Landroid/view/LayoutInflater;

    const v0, 0x7f0b002b

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 104
    new-instance v0, Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;

    invoke-direct {v0, v1}, Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;-><init>(Lde/telekom/epub/ui/adapter/SearchListAdapter$1;)V

    const v1, 0x7f080091

    .line 106
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 105
    invoke-static {v0, v1}, Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;->access$102(Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;Landroid/widget/TextView;)Landroid/widget/TextView;

    const v1, 0x7f080099

    .line 107
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;->access$202(Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;Landroid/widget/TextView;)Landroid/widget/TextView;

    const v1, 0x7f080092

    .line 109
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/ListCoverImageView;

    .line 108
    invoke-static {v0, v1}, Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;->access$302(Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;Lde/telekom/epub/ui/views/ListCoverImageView;)Lde/telekom/epub/ui/views/ListCoverImageView;

    const v1, 0x7f080090

    .line 110
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;->access$402(Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;Landroid/view/View;)Landroid/view/View;

    .line 111
    invoke-virtual {p2, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 113
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;

    .line 116
    :goto_0
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/adapter/SearchListAdapter;->adjustListElement(ILandroid/view/View;Landroid/view/ViewGroup;)V

    .line 118
    iget-object p3, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter;->searchResultList:Ljava/util/List;

    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanSearchResult;

    .line 119
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanSearchResult;->getTitle()Ljava/lang/String;

    move-result-object p3

    .line 120
    invoke-static {v0}, Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;->access$200(Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 121
    invoke-static {v0}, Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;->access$300(Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;)Lde/telekom/epub/ui/views/ListCoverImageView;

    move-result-object p3

    const/4 v1, 0x0

    invoke-virtual {p3, v1}, Lde/telekom/epub/ui/views/ListCoverImageView;->setVisibility(I)V

    .line 122
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanSearchResult;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object p3

    .line 123
    sget-object v2, Lde/telekom/epub/business/types/PublishingType;->BOOK:Lde/telekom/epub/business/types/PublishingType;

    const/16 v3, 0x8

    if-eq p3, v2, :cond_2

    sget-object v2, Lde/telekom/epub/business/types/PublishingType;->EDATA:Lde/telekom/epub/business/types/PublishingType;

    if-eq p3, v2, :cond_2

    sget-object v2, Lde/telekom/epub/business/types/PublishingType;->EXTRACT:Lde/telekom/epub/business/types/PublishingType;

    if-ne p3, v2, :cond_1

    goto :goto_1

    .line 128
    :cond_1
    invoke-static {v0}, Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;->access$100(Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_2

    .line 125
    :cond_2
    :goto_1
    invoke-static {v0}, Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;->access$100(Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;)Landroid/widget/TextView;

    move-result-object v2

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/adapter/SearchListAdapter;->getAuthorName(Lde/telekom/epub/business/beans/BeanSearchResult;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 126
    invoke-static {v0}, Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;->access$100(Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 131
    :goto_2
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanSearchResult;->getScaledCoverImageUrl()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_3

    .line 133
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanSearchResult;->getFrontCoverImageUrl()Ljava/lang/String;

    move-result-object v2

    :cond_3
    const/4 v4, 0x1

    .line 137
    sget-object v5, Lde/telekom/epub/business/types/PublishingType;->EXTRACT:Lde/telekom/epub/business/types/PublishingType;

    if-ne p3, v5, :cond_4

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanSearchResult;->isOfflineEdata()Z

    move-result v5

    if-eqz v5, :cond_4

    const/4 v4, 0x0

    .line 140
    :cond_4
    invoke-static {v0}, Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;->access$400(Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanSearchResult;->isFinishedReading()Z

    move-result v6

    if-eqz v6, :cond_5

    goto :goto_3

    :cond_5
    const/16 v1, 0x8

    :goto_3
    invoke-virtual {v5, v1}, Landroid/view/View;->setVisibility(I)V

    .line 142
    invoke-static {v0}, Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;->access$300(Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;)Lde/telekom/epub/ui/views/ListCoverImageView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    invoke-virtual {v0, v1, v2, p3, v4}, Lde/telekom/epub/ui/views/ListCoverImageView;->initialize(Lde/telekom/epub/provider/CoverImageProvider;Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;Z)V

    .line 143
    new-instance p3, Lde/telekom/epub/ui/adapter/SearchListAdapter$1;

    invoke-direct {p3, p0, p1}, Lde/telekom/epub/ui/adapter/SearchListAdapter$1;-><init>(Lde/telekom/epub/ui/adapter/SearchListAdapter;Lde/telekom/epub/business/beans/BeanSearchResult;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p2
.end method
