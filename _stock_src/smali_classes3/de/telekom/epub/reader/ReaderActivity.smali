.class public Lde/telekom/epub/reader/ReaderActivity;
.super Landroid/app/Activity;
.source "ReaderActivity.java"

# interfaces
.implements Lde/telekom/epub/reader/IContentLayerHandler;
.implements Lde/telekom/epub/reader/IContentLayerHandler$RotatableView;


# instance fields
.field private content:Landroid/graphics/Bitmap;

.field private contentArea:Landroid/widget/FrameLayout;

.field private errorMessage:Ljava/lang/String;

.field private justCreated:Z

.field private menuView:Lde/telekom/epub/reader/menu/ReaderMenuView;

.field private onToggleTouchRequest:Landroid/content/BroadcastReceiver;

.field private presenter:Lde/telekom/epub/reader/ReaderPresenter;

.field private recommandationsLayout:Landroid/widget/LinearLayout;

.field private recosShown:Z

.field private resultCode:I

.field private touchEnabled:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 55
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x1

    .line 64
    iput-boolean v0, p0, Lde/telekom/epub/reader/ReaderActivity;->touchEnabled:Z

    const/4 v0, 0x0

    .line 65
    iput-boolean v0, p0, Lde/telekom/epub/reader/ReaderActivity;->recosShown:Z

    .line 66
    iput-boolean v0, p0, Lde/telekom/epub/reader/ReaderActivity;->justCreated:Z

    const/4 v0, -0x1

    .line 67
    iput v0, p0, Lde/telekom/epub/reader/ReaderActivity;->resultCode:I

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/reader/ReaderActivity;)Lde/telekom/epub/reader/menu/ReaderMenuView;
    .locals 0

    .line 55
    iget-object p0, p0, Lde/telekom/epub/reader/ReaderActivity;->menuView:Lde/telekom/epub/reader/menu/ReaderMenuView;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/reader/ReaderActivity;)Lde/telekom/epub/reader/ReaderPresenter;
    .locals 0

    .line 55
    iget-object p0, p0, Lde/telekom/epub/reader/ReaderActivity;->presenter:Lde/telekom/epub/reader/ReaderPresenter;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/reader/ReaderActivity;)Z
    .locals 0

    .line 55
    iget-boolean p0, p0, Lde/telekom/epub/reader/ReaderActivity;->touchEnabled:Z

    return p0
.end method

.method static synthetic access$202(Lde/telekom/epub/reader/ReaderActivity;Z)Z
    .locals 0

    .line 55
    iput-boolean p1, p0, Lde/telekom/epub/reader/ReaderActivity;->touchEnabled:Z

    return p1
.end method

.method static synthetic access$300(Lde/telekom/epub/reader/ReaderActivity;)Landroid/graphics/Bitmap;
    .locals 0

    .line 55
    iget-object p0, p0, Lde/telekom/epub/reader/ReaderActivity;->content:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/reader/ReaderActivity;)Landroid/widget/FrameLayout;
    .locals 0

    .line 55
    iget-object p0, p0, Lde/telekom/epub/reader/ReaderActivity;->contentArea:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$502(Lde/telekom/epub/reader/ReaderActivity;Z)Z
    .locals 0

    .line 55
    iput-boolean p1, p0, Lde/telekom/epub/reader/ReaderActivity;->recosShown:Z

    return p1
.end method

.method static synthetic access$600(Lde/telekom/epub/reader/ReaderActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 55
    iget-object p0, p0, Lde/telekom/epub/reader/ReaderActivity;->recommandationsLayout:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/reader/ReaderActivity;Landroid/widget/LinearLayout;Ljava/util/List;)V
    .locals 0

    .line 55
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/reader/ReaderActivity;->initRecommendations(Landroid/widget/LinearLayout;Ljava/util/List;)V

    return-void
.end method

.method private initReco(Landroid/view/ViewGroup;Lde/telekom/epub/reader/model/Recommendation;)V
    .locals 3

    .line 377
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Recommendation;->getCoverAsBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    const v1, 0x7f08051c

    .line 379
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/GridCoverImageView;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/GridCoverImageView;->setCoverImage(Landroid/graphics/Bitmap;)V

    :cond_0
    const v0, 0x7f08051b

    .line 382
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Recommendation;->getAuthor()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f08051d

    .line 383
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Recommendation;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 384
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    sget-object v1, Lde/telekom/epub/ui/activities/HomeActivity;->bariolTypeFace:Landroid/graphics/Typeface;

    const/4 v2, 0x1

    .line 385
    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 387
    new-instance v0, Lde/telekom/epub/reader/ReaderActivity$9;

    invoke-direct {v0, p0, p2}, Lde/telekom/epub/reader/ReaderActivity$9;-><init>(Lde/telekom/epub/reader/ReaderActivity;Lde/telekom/epub/reader/model/Recommendation;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initRecommendations(Landroid/widget/LinearLayout;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/model/Recommendation;",
            ">;)V"
        }
    .end annotation

    .line 362
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const v1, 0x7f080517

    .line 364
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const v1, 0x7f080518

    .line 365
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const v1, 0x7f080519

    .line 366
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const v1, 0x7f08051a

    .line 367
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    .line 369
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_1

    .line 370
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_0

    .line 371
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/reader/model/Recommendation;

    invoke-direct {p0, v1, v2}, Lde/telekom/epub/reader/ReaderActivity;->initReco(Landroid/view/ViewGroup;Lde/telekom/epub/reader/model/Recommendation;)V

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public changeRotation(I)V
    .locals 0

    .line 294
    invoke-virtual {p0, p1}, Lde/telekom/epub/reader/ReaderActivity;->setRequestedOrientation(I)V

    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 183
    invoke-virtual {p1}, Landroid/view/KeyEvent;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "in dispatchKeyEvent with %s"

    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 184
    invoke-static {}, Lde/telekom/epub/application/Globals;->isConfigHasPagingHardwareButtons()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 185
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v1

    invoke-virtual {v1, p1, p0}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->onKeyEvent(Landroid/view/KeyEvent;Landroid/app/Activity;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    .line 189
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderActivity;->presenter:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-virtual {v1, p1}, Lde/telekom/epub/reader/ReaderPresenter;->handleKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    .line 192
    :cond_1
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public endActivity()V
    .locals 0

    .line 412
    invoke-virtual {p0}, Lde/telekom/epub/reader/ReaderActivity;->finish()V

    return-void
.end method

.method public finish()V
    .locals 3

    .line 330
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 331
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderActivity;->presenter:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-virtual {v1}, Lde/telekom/epub/reader/ReaderPresenter;->getDocumentInfo()Lde/telekom/epub/reader/model/DocumentInfo;

    move-result-object v1

    const-string v2, "documentInfo"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 332
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderActivity;->errorMessage:Ljava/lang/String;

    const-string v2, "CANCELED_ERROR_MESSAGE"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 333
    iget v1, p0, Lde/telekom/epub/reader/ReaderActivity;->resultCode:I

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/reader/ReaderActivity;->setResult(ILandroid/content/Intent;)V

    .line 334
    invoke-super {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method public finishWithError(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 338
    iput v0, p0, Lde/telekom/epub/reader/ReaderActivity;->resultCode:I

    .line 339
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderActivity;->errorMessage:Ljava/lang/String;

    .line 340
    invoke-virtual {p0}, Lde/telekom/epub/reader/ReaderActivity;->finish()V

    return-void
.end method

.method public getContentView()Landroid/view/View;
    .locals 1

    .line 147
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity;->contentArea:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method public getCurrentRotation()I
    .locals 1

    .line 289
    invoke-virtual {p0}, Lde/telekom/epub/reader/ReaderActivity;->getRequestedOrientation()I

    move-result v0

    return v0
.end method

.method public hideRecommendations()V
    .locals 1

    .line 397
    new-instance v0, Lde/telekom/epub/reader/ReaderActivity$10;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/ReaderActivity$10;-><init>(Lde/telekom/epub/reader/ReaderActivity;)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/ReaderActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public initAutomaticRotation()V
    .locals 4

    .line 236
    invoke-static {p0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/reader/ReaderActivity$7;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/ReaderActivity$7;-><init>(Lde/telekom/epub/reader/ReaderActivity;)V

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lde/telekom/epub/rotation/SensorOrientationManager;->startSensorManager(Lde/telekom/epub/rotation/SensorOrientationManager$SensorOrientationChanged;ZZ)V

    .line 274
    iget-boolean v0, p0, Lde/telekom/epub/reader/ReaderActivity;->justCreated:Z

    if-eqz v0, :cond_0

    .line 275
    iput-boolean v3, p0, Lde/telekom/epub/reader/ReaderActivity;->justCreated:Z

    .line 276
    invoke-static {p0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getLastUsedSystemScreenOrientation()I

    move-result v0

    .line 277
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/ReaderActivity;->setRequestedOrientation(I)V

    .line 278
    invoke-static {p0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object v1

    invoke-virtual {v1, p0, v0, v3}, Lde/telekom/epub/rotation/SensorOrientationManager;->acceptTurn(Landroid/content/Context;IZ)V

    :cond_0
    return-void
.end method

.method public initContentArea()V
    .locals 2

    const v0, 0x7f0801ac

    .line 112
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lde/telekom/epub/reader/ReaderActivity;->contentArea:Landroid/widget/FrameLayout;

    const/4 v1, 0x1

    .line 113
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setFocusableInTouchMode(Z)V

    const v0, 0x7f080290

    .line 114
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/reader/ReaderActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/ReaderActivity$2;-><init>(Lde/telekom/epub/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public initMenuView(Lde/telekom/epub/reader/model/DocumentInfo;Ljava/util/List;Lde/telekom/epub/reader/menu/IMenuPresenter;Z)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/reader/model/DocumentInfo;",
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/menu/ChapterItem;",
            ">;",
            "Lde/telekom/epub/reader/menu/IMenuPresenter;",
            "Z)V"
        }
    .end annotation

    .line 93
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity;->menuView:Lde/telekom/epub/reader/menu/ReaderMenuView;

    if-nez v0, :cond_0

    .line 94
    new-instance v0, Lde/telekom/epub/reader/menu/ReaderMenuView;

    const v1, 0x7f080513

    invoke-virtual {p0, v1}, Lde/telekom/epub/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Landroid/widget/RelativeLayout;

    move-object v1, v0

    move-object v2, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move v7, p4

    invoke-direct/range {v1 .. v7}, Lde/telekom/epub/reader/menu/ReaderMenuView;-><init>(Landroid/content/Context;Landroid/widget/RelativeLayout;Lde/telekom/epub/reader/model/DocumentInfo;Ljava/util/List;Lde/telekom/epub/reader/menu/IMenuPresenter;Z)V

    iput-object v0, p0, Lde/telekom/epub/reader/ReaderActivity;->menuView:Lde/telekom/epub/reader/menu/ReaderMenuView;

    :cond_0
    return-void
.end method

.method public initTouchArea()V
    .locals 2

    const v0, 0x7f0801ac

    .line 124
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/reader/ReaderActivity$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/ReaderActivity$3;-><init>(Lde/telekom/epub/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 87
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 88
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderActivity;->presenter:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-virtual {p1, p2, p3}, Lde/telekom/epub/reader/ReaderPresenter;->handleActivityResult(ILandroid/content/Intent;)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .line 81
    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 82
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderActivity;->presenter:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-virtual {p0}, Lde/telekom/epub/reader/ReaderActivity;->getRequestedOrientation()I

    move-result v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/ReaderPresenter;->informOrientationChange(I)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 72
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b00fd

    .line 73
    invoke-virtual {p0, p1}, Lde/telekom/epub/reader/ReaderActivity;->setContentView(I)V

    const/4 p1, 0x1

    .line 74
    iput-boolean p1, p0, Lde/telekom/epub/reader/ReaderActivity;->justCreated:Z

    .line 75
    new-instance p1, Lde/telekom/epub/reader/ReaderPresenter;

    invoke-virtual {p0}, Lde/telekom/epub/reader/ReaderActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-direct {p1, p0, p0, p0, v0}, Lde/telekom/epub/reader/ReaderPresenter;-><init>(Landroid/content/Context;Lde/telekom/epub/reader/IContentLayerHandler;Lde/telekom/epub/reader/IContentLayerHandler$RotatableView;Landroid/content/Intent;)V

    iput-object p1, p0, Lde/telekom/epub/reader/ReaderActivity;->presenter:Lde/telekom/epub/reader/ReaderPresenter;

    .line 76
    invoke-virtual {p1}, Lde/telekom/epub/reader/ReaderPresenter;->handleOnCreation()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 417
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity;->presenter:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-virtual {v0}, Lde/telekom/epub/reader/ReaderPresenter;->handleOnDestruction()V

    .line 418
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity;->content:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 419
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 422
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 322
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity;->presenter:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/ReaderPresenter;->handleOnKeyUp(I)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 325
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity;->presenter:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/ReaderPresenter;->handleOnKeyUp(I)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :cond_2
    :goto_0
    return v1
.end method

.method protected onPause()V
    .locals 2

    .line 309
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity;->presenter:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-virtual {v0}, Lde/telekom/epub/reader/ReaderPresenter;->handleOnPause()V

    .line 310
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 311
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity;->onToggleTouchRequest:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/ReaderActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x1

    .line 312
    iput-boolean v0, p0, Lde/telekom/epub/reader/ReaderActivity;->touchEnabled:Z

    .line 313
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 3

    .line 197
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity;->presenter:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-virtual {v0}, Lde/telekom/epub/reader/ReaderPresenter;->handleOnResume()V

    .line 198
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    const/4 v0, 0x0

    .line 199
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/ReaderActivity;->showStatusBar(Z)V

    .line 200
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/reader/ReaderActivity$5;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/ReaderActivity$5;-><init>(Lde/telekom/epub/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 221
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity;->onToggleTouchRequest:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_0

    .line 222
    new-instance v0, Lde/telekom/epub/reader/ReaderActivity$6;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/ReaderActivity$6;-><init>(Lde/telekom/epub/reader/ReaderActivity;)V

    iput-object v0, p0, Lde/telekom/epub/reader/ReaderActivity;->onToggleTouchRequest:Landroid/content/BroadcastReceiver;

    .line 232
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity;->onToggleTouchRequest:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "TOGGLE_TOUCH_REQUESTED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/reader/ReaderActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method public onToggleMenu(ILde/telekom/epub/reader/model/ViewingConfig;)V
    .locals 1

    .line 170
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity;->menuView:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/reader/menu/ReaderMenuView;->onToggleMenu(ILde/telekom/epub/reader/model/ViewingConfig;)V

    return-void
.end method

.method public onUpdateContentLayer(Landroid/graphics/Bitmap;Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 152
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lde/telekom/epub/reader/ReaderActivity;->content:Landroid/graphics/Bitmap;

    .line 154
    :cond_0
    new-instance p2, Lde/telekom/epub/reader/ReaderActivity$4;

    invoke-direct {p2, p0, p1}, Lde/telekom/epub/reader/ReaderActivity$4;-><init>(Lde/telekom/epub/reader/ReaderActivity;Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, p2}, Lde/telekom/epub/reader/ReaderActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public recosShown()Z
    .locals 1

    .line 407
    iget-boolean v0, p0, Lde/telekom/epub/reader/ReaderActivity;->recosShown:Z

    return v0
.end method

.method public showDialog(Landroid/app/Dialog;)V
    .locals 0

    .line 165
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public showLightSettings()V
    .locals 1

    .line 142
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity;->presenter:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-virtual {v0}, Lde/telekom/epub/reader/ReaderPresenter;->showInBookLightDialog()V

    return-void
.end method

.method public showRecommendations(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/model/Recommendation;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 345
    invoke-virtual {p0}, Lde/telekom/epub/reader/ReaderActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p4

    const v0, 0x7f0b010c

    const/4 v1, 0x0

    invoke-virtual {p4, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p4

    check-cast p4, Landroid/widget/LinearLayout;

    iput-object p4, p0, Lde/telekom/epub/reader/ReaderActivity;->recommandationsLayout:Landroid/widget/LinearLayout;

    if-eqz p2, :cond_0

    const v0, 0x7f08051e

    .line 347
    invoke-virtual {p4, v0}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p4

    check-cast p4, Landroid/widget/ImageView;

    invoke-static {p2}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    invoke-virtual {p4, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_0
    if-eqz p3, :cond_1

    .line 349
    iget-object p2, p0, Lde/telekom/epub/reader/ReaderActivity;->recommandationsLayout:Landroid/widget/LinearLayout;

    const p4, 0x7f080516

    invoke-virtual {p2, p4}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 351
    :cond_1
    new-instance p2, Lde/telekom/epub/reader/ReaderActivity$8;

    invoke-direct {p2, p0, p1}, Lde/telekom/epub/reader/ReaderActivity$8;-><init>(Lde/telekom/epub/reader/ReaderActivity;Ljava/util/List;)V

    invoke-virtual {p0, p2}, Lde/telekom/epub/reader/ReaderActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public showStatusBar(Z)V
    .locals 2

    const/16 v0, 0x800

    const/16 v1, 0x400

    if-eqz p1, :cond_0

    .line 299
    invoke-virtual {p0}, Lde/telekom/epub/reader/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 300
    invoke-virtual {p0}, Lde/telekom/epub/reader/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Window;->clearFlags(I)V

    goto :goto_0

    .line 302
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/reader/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Window;->addFlags(I)V

    .line 303
    invoke-virtual {p0}, Lde/telekom/epub/reader/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->clearFlags(I)V

    :goto_0
    return-void
.end method

.method public unInitAutomaticRotation()V
    .locals 1

    .line 284
    invoke-static {p0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->pauseSensorManager()V

    return-void
.end method

.method public updateMenuUI(Ljava/util/List;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/menu/ChapterItem;",
            ">;I)V"
        }
    .end annotation

    .line 100
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity;->menuView:Lde/telekom/epub/reader/menu/ReaderMenuView;

    if-eqz v0, :cond_0

    .line 101
    new-instance v0, Lde/telekom/epub/reader/ReaderActivity$1;

    invoke-direct {v0, p0, p1, p2}, Lde/telekom/epub/reader/ReaderActivity$1;-><init>(Lde/telekom/epub/reader/ReaderActivity;Ljava/util/List;I)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/ReaderActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public updateMenuViewingConfig(Lde/telekom/epub/reader/model/ViewingConfig;)V
    .locals 1

    .line 176
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity;->menuView:Lde/telekom/epub/reader/menu/ReaderMenuView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->isMenuShown()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 177
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity;->menuView:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->updateViewingConfig(Lde/telekom/epub/reader/model/ViewingConfig;)V

    :cond_0
    return-void
.end method
