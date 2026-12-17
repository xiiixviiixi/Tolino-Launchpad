.class public Lde/telekom/epub/ui/activities/ProductDetailActivity;
.super Lde/telekom/epub/reader/ReaderOpeningActivity;
.source "ProductDetailActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;
    }
.end annotation


# static fields
.field private static final NUMBER_OF_LIST_ELEMENTS:I = 0x1

.field private static final REFRESH_LIST_THRESHOLD:I = 0x1


# instance fields
.field private aggregatedAuthors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private collectionPk:J

.field private controllerProductDetailView:Lde/telekom/epub/ui/controller/ControllerProductDetailView;

.field private isCalledFromSkoti:Z

.field private loadContentAsynchTask:Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;

.field private orderBy:Lde/telekom/epub/utils/OrderBy;

.field private pagingView:Lde/telekom/epub/ui/views/PagingView;

.field private pkAuthor:J

.field private pkOfStartDeliverable:J

.field private pkRelatedPublishing:J

.field private showFinishedReadings:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderOpeningActivity;-><init>()V

    const-wide/16 v0, -0x1

    .line 121
    iput-wide v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->collectionPk:J

    const/4 v0, 0x0

    .line 123
    iput-object v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->aggregatedAuthors:Ljava/util/List;

    const/4 v0, 0x0

    .line 125
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->isCalledFromSkoti:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/ProductDetailActivity;)Z
    .locals 0

    .line 38
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->isCalledFromSkoti:Z

    return p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/ProductDetailActivity;)Lde/telekom/epub/utils/OrderBy;
    .locals 0

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->orderBy:Lde/telekom/epub/utils/OrderBy;

    return-object p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/activities/ProductDetailActivity;)Lde/telekom/epub/ui/views/PagingView;
    .locals 0

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    return-object p0
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/activities/ProductDetailActivity;)Lde/telekom/epub/ui/controller/ControllerProductDetailView;
    .locals 0

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->controllerProductDetailView:Lde/telekom/epub/ui/controller/ControllerProductDetailView;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/ProductDetailActivity;)Z
    .locals 0

    .line 38
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->showFinishedReadings:Z

    return p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/ProductDetailActivity;)J
    .locals 2

    .line 38
    iget-wide v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->pkAuthor:J

    return-wide v0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/ProductDetailActivity;)Ljava/util/List;
    .locals 0

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->aggregatedAuthors:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/ProductDetailActivity;)J
    .locals 2

    .line 38
    iget-wide v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->pkRelatedPublishing:J

    return-wide v0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/ProductDetailActivity;)J
    .locals 2

    .line 38
    iget-wide v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->collectionPk:J

    return-wide v0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/ProductDetailActivity;)J
    .locals 2

    .line 38
    iget-wide v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->pkOfStartDeliverable:J

    return-wide v0
.end method

.method static synthetic access$702(Lde/telekom/epub/ui/activities/ProductDetailActivity;J)J
    .locals 0

    .line 38
    iput-wide p1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->pkOfStartDeliverable:J

    return-wide p1
.end method

.method static synthetic access$802(Lde/telekom/epub/ui/activities/ProductDetailActivity;Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;)Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;
    .locals 0

    .line 38
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->loadContentAsynchTask:Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;

    return-object p1
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/activities/ProductDetailActivity;Ljava/util/List;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->updateContentList(Ljava/util/List;)V

    return-void
.end method

.method private handleIntent(Landroid/content/Intent;)V
    .locals 5

    if-eqz p1, :cond_1

    .line 147
    sget-object v0, Lde/telekom/epub/utils/OrderBy;->RECENT:Lde/telekom/epub/utils/OrderBy;

    .line 148
    invoke-virtual {v0}, Lde/telekom/epub/utils/OrderBy;->getId()I

    move-result v0

    const-string v1, "de.telekom.epub.intent.EXTRA_PRODUCT_DETAIL_ORDER_BY"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Lde/telekom/epub/utils/OrderBy;->getById(I)Lde/telekom/epub/utils/OrderBy;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->orderBy:Lde/telekom/epub/utils/OrderBy;

    const-string v0, "de.telekom.epub.intent.EXTRA_PRODUCT_DETAIL_START_DELIVERABLE_ID"

    const-wide/16 v1, -0x1

    .line 149
    invoke-virtual {p1, v0, v1, v2}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v3

    iput-wide v3, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->pkOfStartDeliverable:J

    const-string v0, "de.telekom.epub.intent.EXTRA_PRODUCT_DETAIL_COLLECTION_ID"

    .line 150
    invoke-virtual {p1, v0, v1, v2}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v3

    iput-wide v3, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->collectionPk:J

    const-string v0, "de.telekom.epub.intent.EXTRA_PRODUCT_DETAIL_RELATED_PUBLISHING"

    .line 151
    invoke-virtual {p1, v0, v1, v2}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v3

    iput-wide v3, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->pkRelatedPublishing:J

    const/4 v0, 0x1

    const-string v3, "de.telekom.epub.intent.EXTRA_PRODUCT_DETAIL_SHOW_FINISHED_READINGS"

    .line 152
    invoke-virtual {p1, v3, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->showFinishedReadings:Z

    const-string v0, "com.telekom.epub.application.EXTRA_PK_AUTHOR"

    .line 154
    invoke-virtual {p1, v0, v1, v2}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->pkAuthor:J

    const-wide/16 v2, -0x2

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 156
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "com.telekom.epub.application.EXTRA_PK_AUTHORS_AGGREGATED"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 157
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->aggregatedAuthors:Ljava/util/List;

    .line 159
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const/4 v0, 0x0

    const-string v1, "EXTRA_SKOTI_BOOK_INFO"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->isCalledFromSkoti:Z

    :cond_1
    return-void
.end method

.method private initCommonViews()V
    .locals 4

    .line 173
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->initHeaderViews()V

    .line 174
    new-instance v0, Lde/telekom/epub/ui/controller/ControllerProductDetailView;

    invoke-direct {v0, p0, p0}, Lde/telekom/epub/ui/controller/ControllerProductDetailView;-><init>(Lde/telekom/epub/reader/ReaderOpeningActivity;Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->controllerProductDetailView:Lde/telekom/epub/ui/controller/ControllerProductDetailView;

    const v0, 0x7f0800c2

    .line 177
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    .line 178
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/4 v2, 0x3

    const v3, 0x7f0800b8

    .line 180
    invoke-virtual {v1, v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 181
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const v0, 0x7f0800e6

    .line 183
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/PagingView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    .line 184
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->controllerProductDetailView:Lde/telekom/epub/ui/controller/ControllerProductDetailView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/controller/ControllerProductDetailView;->getProductDetailViewAdapter()Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/views/PagingView;->setListAdapter(Landroid/widget/ListAdapter;I)V

    .line 186
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    const v1, 0x7f0e03e3

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setGotoButtonTextFormat(Ljava/lang/String;)V

    .line 188
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 189
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/PagingView;->setRefreshThresholdList(I)V

    .line 191
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    new-instance v1, Lde/telekom/epub/ui/activities/ProductDetailActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ProductDetailActivity$1;-><init>(Lde/telekom/epub/ui/activities/ProductDetailActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setOnPagingChangedListener(Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;)V

    .line 235
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    const/4 v1, 0x0

    invoke-virtual {v0, v2, v1}, Lde/telekom/epub/ui/views/PagingView;->setViewMode(IZ)V

    return-void
.end method

.method private initHeaderViews()V
    .locals 2

    const v0, 0x7f0800b9

    .line 164
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0e03e2

    .line 165
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0800ba

    .line 166
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 167
    new-instance v1, Lde/telekom/epub/ui/activities/-$$Lambda$ProductDetailActivity$-q74lhdmiSPB3TPmZs32NPMYx_I;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$ProductDetailActivity$-q74lhdmiSPB3TPmZs32NPMYx_I;-><init>(Lde/telekom/epub/ui/activities/ProductDetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f060108

    .line 168
    invoke-static {p0, v0, v1}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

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

    if-nez p1, :cond_0

    .line 347
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 349
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->controllerProductDetailView:Lde/telekom/epub/ui/controller/ControllerProductDetailView;

    if-eqz v0, :cond_1

    .line 350
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerProductDetailView;->updateContentList(Ljava/util/List;)V

    :cond_1
    return-void
.end method


# virtual methods
.method public getCurrentOrderBy()Lde/telekom/epub/utils/OrderBy;
    .locals 1

    .line 132
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->orderBy:Lde/telekom/epub/utils/OrderBy;

    return-object v0
.end method

.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f080486

    return v0
.end method

.method public synthetic lambda$initHeaderViews$0$ProductDetailActivity(Landroid/view/View;)V
    .locals 0

    .line 167
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 244
    invoke-super {p0, p1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b00fa

    .line 245
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->setContentView(I)V

    .line 246
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->handleIntent(Landroid/content/Intent;)V

    .line 247
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->initCommonViews()V

    return-void
.end method

.method protected onDataChanged()V
    .locals 0

    .line 256
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->updateContentList()V

    .line 257
    invoke-super {p0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onDataChanged()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 266
    invoke-super {p0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onDestroy()V

    .line 267
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->controllerProductDetailView:Lde/telekom/epub/ui/controller/ControllerProductDetailView;

    if-eqz v0, :cond_0

    .line 268
    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerProductDetailView;->cleanUp()V

    const/4 v0, 0x0

    .line 269
    iput-object v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->controllerProductDetailView:Lde/telekom/epub/ui/controller/ControllerProductDetailView;

    :cond_0
    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 296
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 297
    invoke-super {p0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onPause()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 288
    invoke-super {p0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onResume()V

    .line 289
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ProductDetailActivity;->updateContentList()V

    .line 290
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/PagingView;->getPageButtonViewListener()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 0

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 0

    return-void
.end method

.method public setActiveCallBean(Lde/telekom/epub/business/BusinessCall;)V
    .locals 0

    return-void
.end method

.method public updateContentList()V
    .locals 3

    .line 332
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->loadContentAsynchTask:Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 333
    new-instance v0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;-><init>(Lde/telekom/epub/ui/activities/ProductDetailActivity;Lde/telekom/epub/ui/activities/ProductDetailActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->loadContentAsynchTask:Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;

    goto :goto_0

    .line 335
    :cond_0
    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->cancel(Z)Z

    .line 336
    new-instance v0, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;-><init>(Lde/telekom/epub/ui/activities/ProductDetailActivity;Lde/telekom/epub/ui/activities/ProductDetailActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->loadContentAsynchTask:Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;

    .line 338
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ProductDetailActivity;->loadContentAsynchTask:Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;

    new-array v1, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ProductDetailActivity$LoadContentAsynchTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method
