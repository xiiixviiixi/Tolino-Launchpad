.class public Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "GuidedTourActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$NavigationButtonClickListener;,
        Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$DocumentsImportedListener;,
        Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$BackButtonClickListener;
    }
.end annotation


# instance fields
.field private automaticallyStartHome:Z

.field private buttonFinish:Landroid/widget/Button;

.field private buttonNext:Landroid/view/View;

.field private buttonPrev:Landroid/view/View;

.field private currentViewPage:I

.field private guidedTourPagesCount:I

.field private headerTitleTextView:Landroid/widget/TextView;

.field private importFinished:Z

.field private isStartedFromMenu:Z

.field private mContentArea:Landroid/widget/FrameLayout;

.field private mStartActivityAfterBackClicked:I

.field private navigationBarLabel:Landroid/widget/TextView;

.field private noHomeButtonDevice:Z

.field private pagingButtonDevice:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 42
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    const/4 v0, -0x1

    .line 50
    iput v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->mStartActivityAfterBackClicked:I

    const/4 v0, 0x0

    .line 56
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->automaticallyStartHome:Z

    .line 57
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->importFinished:Z

    .line 58
    iput v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->currentViewPage:I

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)I
    .locals 0

    .line 42
    iget p0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->mStartActivityAfterBackClicked:I

    return p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->contentImportFinished()V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)Landroid/view/View;
    .locals 0

    .line 42
    iget-object p0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->buttonNext:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->displayNext()V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)Landroid/view/View;
    .locals 0

    .line 42
    iget-object p0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->buttonPrev:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->displayPrevious()V

    return-void
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)Landroid/widget/Button;
    .locals 0

    .line 42
    iget-object p0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->buttonFinish:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)Z
    .locals 0

    .line 42
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->isStartedFromMenu:Z

    return p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->handleCloseFTU()V

    return-void
.end method

.method private contentImportFinished()V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "FTU: content import finished!"

    .line 137
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 138
    invoke-static {}, Lde/telekom/epub/application/receiver/SystemEventReceiver;->unlock()V

    const/4 v0, 0x1

    .line 139
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->importFinished:Z

    .line 140
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->hideProgressDialog()V

    .line 141
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->automaticallyStartHome:Z

    if-eqz v0, :cond_0

    .line 142
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->startHome()V

    :cond_0
    return-void
.end method

.method private displayNext()V
    .locals 6

    .line 187
    iget v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->currentViewPage:I

    iget v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->guidedTourPagesCount:I

    if-ge v0, v1, :cond_0

    .line 188
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->mContentArea:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 189
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->mContentArea:Landroid/widget/FrameLayout;

    iget v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->currentViewPage:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->currentViewPage:I

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->getContentView(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 190
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->navigationBarLabel:Landroid/widget/TextView;

    const v1, 0x7f0e02b0

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    iget v5, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->currentViewPage:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    iget v4, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->guidedTourPagesCount:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v2

    invoke-virtual {p0, v1, v3}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 191
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->updateControls()V

    :cond_0
    return-void
.end method

.method private displayPrevious()V
    .locals 6

    .line 212
    iget v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->currentViewPage:I

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 213
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->mContentArea:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 214
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->mContentArea:Landroid/widget/FrameLayout;

    iget v2, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->currentViewPage:I

    sub-int/2addr v2, v1

    iput v2, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->currentViewPage:I

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->getContentView(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 215
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->navigationBarLabel:Landroid/widget/TextView;

    const v2, 0x7f0e02b0

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    iget v5, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->currentViewPage:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    iget v4, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->guidedTourPagesCount:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v1

    invoke-virtual {p0, v2, v3}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 216
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->updateControls()V

    :cond_0
    return-void
.end method

.method private generateContentView1()Landroid/view/View;
    .locals 3

    .line 221
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b00ba

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0e02b5

    .line 222
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->setHeaderDetails(I)V

    return-object v0
.end method

.method private generateContentView1NoHomeButton()Landroid/view/View;
    .locals 4

    .line 227
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b00bb

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0e02b5

    .line 228
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->setHeaderDetails(I)V

    .line 229
    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->pagingButtonDevice:Z

    if-eqz v1, :cond_2

    const v1, 0x7f080350

    .line 230
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    const v2, 0x7f0700c7

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 231
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v1

    const/16 v2, 0x12

    const/4 v3, 0x0

    if-ne v1, v2, :cond_0

    const v1, 0x7f0803a7

    .line 232
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x12c

    invoke-virtual {v1, v3, v2, v3, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 234
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v1

    const/16 v2, 0x13

    if-eq v1, v2, :cond_1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v1

    const/16 v2, 0x15

    if-ne v1, v2, :cond_2

    :cond_1
    const/16 v1, 0x64

    .line 235
    invoke-virtual {v0, v3, v1, v3, v3}, Landroid/view/View;->setPadding(IIII)V

    :cond_2
    return-object v0
.end method

.method private generateContentView2()Landroid/view/View;
    .locals 3

    .line 242
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b00bc

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0e02bc

    .line 243
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->setHeaderDetails(I)V

    return-object v0
.end method

.method private generateContentView2NoHomeButton()Landroid/view/View;
    .locals 4

    .line 248
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b00bd

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0e02bc

    .line 249
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->setHeaderDetails(I)V

    .line 250
    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->pagingButtonDevice:Z

    if-eqz v1, :cond_1

    const v1, 0x7f080351

    .line 251
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f0700ca

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundResource(I)V

    const/16 v1, 0x96

    const/4 v2, 0x5

    const/4 v3, 0x0

    .line 252
    invoke-virtual {v0, v3, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 253
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v1

    const/16 v2, 0x13

    if-eq v1, v2, :cond_0

    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v1

    const/16 v2, 0x15

    if-ne v1, v2, :cond_1

    :cond_0
    const/16 v1, 0x64

    const/16 v2, 0x14

    .line 254
    invoke-virtual {v0, v3, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    :cond_1
    return-object v0
.end method

.method private generateContentView3()Landroid/view/View;
    .locals 3

    .line 268
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b00be

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0e02c7

    .line 269
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->setHeaderDetails(I)V

    return-object v0
.end method

.method private generateContentView3NoHomeButton()Landroid/view/View;
    .locals 4

    .line 274
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b00bf

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0e02c0

    .line 275
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->setHeaderDetails(I)V

    .line 276
    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->pagingButtonDevice:Z

    if-eqz v1, :cond_2

    const v1, 0x7f080352

    .line 277
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f0700cf

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundResource(I)V

    .line 278
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v1

    const/16 v2, 0x12

    const/4 v3, 0x0

    if-ne v1, v2, :cond_0

    const v1, 0x7f0803a8

    .line 279
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x15e

    invoke-virtual {v1, v3, v2, v3, v3}, Landroid/view/View;->setPadding(IIII)V

    const/16 v1, 0x32

    .line 280
    invoke-virtual {v0, v3, v1, v3, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 282
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v1

    const/16 v2, 0x13

    if-eq v1, v2, :cond_1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v1

    const/16 v2, 0x15

    if-ne v1, v2, :cond_2

    :cond_1
    const v1, 0x7f0801e3

    .line 283
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    return-object v0
.end method

.method private generateContentView3PagingButton()Landroid/view/View;
    .locals 3

    .line 262
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b00c0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0e02bc

    .line 263
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->setHeaderDetails(I)V

    return-object v0
.end method

.method private generateContentView4NoHomeButton()Landroid/view/View;
    .locals 4

    .line 290
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b00c1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0e02c7

    .line 291
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->setHeaderDetails(I)V

    .line 292
    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->pagingButtonDevice:Z

    if-eqz v1, :cond_1

    const v1, 0x7f080353

    .line 293
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f0700d0

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundResource(I)V

    const/16 v1, 0x258

    const/4 v2, 0x0

    .line 294
    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/view/View;->setPadding(IIII)V

    const/16 v1, 0x13

    .line 295
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v3

    if-eq v1, v3, :cond_0

    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v1

    const/16 v3, 0x15

    if-ne v1, v3, :cond_1

    :cond_0
    const/16 v1, 0x15e

    .line 296
    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/view/View;->setPadding(IIII)V

    :cond_1
    return-object v0
.end method

.method private getContentView(I)Landroid/view/View;
    .locals 1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 318
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->generateContentView4NoHomeButton()Landroid/view/View;

    move-result-object p1

    goto :goto_0

    .line 315
    :cond_1
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->getPage4()Landroid/view/View;

    move-result-object p1

    goto :goto_0

    .line 312
    :cond_2
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->getPage3()Landroid/view/View;

    move-result-object p1

    goto :goto_0

    .line 309
    :cond_3
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->getPage2()Landroid/view/View;

    move-result-object p1

    goto :goto_0

    .line 306
    :cond_4
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->noHomeButtonDevice:Z

    if-eqz p1, :cond_5

    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->generateContentView1NoHomeButton()Landroid/view/View;

    move-result-object p1

    goto :goto_0

    :cond_5
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->generateContentView1()Landroid/view/View;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method private getPage2()Landroid/view/View;
    .locals 1

    .line 343
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->pagingButtonDevice:Z

    if-eqz v0, :cond_0

    .line 344
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->generateContentView2NoHomeButton()Landroid/view/View;

    move-result-object v0

    return-object v0

    .line 345
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->noHomeButtonDevice:Z

    if-eqz v0, :cond_1

    .line 346
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->generateContentView2NoHomeButton()Landroid/view/View;

    move-result-object v0

    return-object v0

    .line 348
    :cond_1
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->generateContentView2()Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method private getPage3()Landroid/view/View;
    .locals 1

    .line 334
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->pagingButtonDevice:Z

    if-eqz v0, :cond_0

    .line 335
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->generateContentView3PagingButton()Landroid/view/View;

    move-result-object v0

    return-object v0

    .line 336
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->noHomeButtonDevice:Z

    if-eqz v0, :cond_1

    .line 337
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->generateContentView3NoHomeButton()Landroid/view/View;

    move-result-object v0

    return-object v0

    .line 339
    :cond_1
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->generateContentView3()Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method private getPage4()Landroid/view/View;
    .locals 1

    .line 324
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->pagingButtonDevice:Z

    if-eqz v0, :cond_0

    .line 325
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->generateContentView3NoHomeButton()Landroid/view/View;

    move-result-object v0

    return-object v0

    .line 326
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->noHomeButtonDevice:Z

    if-eqz v0, :cond_1

    .line 327
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->generateContentView4NoHomeButton()Landroid/view/View;

    move-result-object v0

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private getViewCount()I
    .locals 1

    .line 126
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->pagingButtonDevice:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto :goto_0

    .line 128
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->noHomeButtonDevice:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x4

    goto :goto_0

    :cond_1
    const/4 v0, 0x3

    :goto_0
    return v0
.end method

.method private handleCloseFTU()V
    .locals 2

    .line 164
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->isStartedFromMenu:Z

    if-nez v0, :cond_2

    .line 166
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->automaticallyStartHome:Z

    if-eqz v0, :cond_0

    return-void

    .line 170
    :cond_0
    iget v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->currentViewPage:I

    iget v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->guidedTourPagesCount:I

    if-eq v0, v1, :cond_1

    return-void

    .line 174
    :cond_1
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->importFinished:Z

    if-nez v0, :cond_2

    const/4 v0, 0x1

    .line 175
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->automaticallyStartHome:Z

    const/4 v1, 0x0

    .line 176
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->showProgressDialog(ZZ)V

    return-void

    .line 180
    :cond_2
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->startHome()V

    return-void
.end method

.method private handleContentImport()V
    .locals 4

    .line 440
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->isStartedFromMenu:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 441
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->importFinished:Z

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "FTU: starting content import..."

    .line 443
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 444
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$DocumentsImportedListener;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$DocumentsImportedListener;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$1;)V

    invoke-static {v0, v1, v2}, Lde/telekom/epub/business/ContentFacade;->initLanguageContent(ZLjava/util/Locale;Lde/telekom/epub/business/listener/BusinessBaseListener;)Lde/telekom/epub/business/CommandCallBean;

    :goto_0
    return-void
.end method

.method private initHeaderViews()V
    .locals 6

    const v0, 0x7f0800b9

    .line 374
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->headerTitleTextView:Landroid/widget/TextView;

    const v0, 0x7f0800ba

    .line 375
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 376
    new-instance v1, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$BackButtonClickListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$BackButtonClickListener;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$1;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 377
    iget v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->mStartActivityAfterBackClicked:I

    const/4 v2, 0x0

    if-ltz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    const/16 v2, 0x8

    .line 378
    :goto_1
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    if-nez v1, :cond_2

    .line 380
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0601a8

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 381
    iget-object v2, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->headerTitleTextView:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getPaddingTop()I

    move-result v3

    iget-object v4, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->headerTitleTextView:Landroid/widget/TextView;

    invoke-virtual {v4}, Landroid/widget/TextView;->getPaddingRight()I

    move-result v4

    iget-object v5, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->headerTitleTextView:Landroid/widget/TextView;

    invoke-virtual {v5}, Landroid/widget/TextView;->getPaddingBottom()I

    move-result v5

    invoke-virtual {v2, v1, v3, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    :cond_2
    const v1, 0x7f060108

    .line 383
    invoke-static {p0, v0, v1}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    return-void
.end method

.method private initNavigationViews()V
    .locals 2

    const v0, 0x7f08034e

    .line 387
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->navigationBarLabel:Landroid/widget/TextView;

    const v0, 0x7f08034c

    .line 388
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->buttonNext:Landroid/view/View;

    const v0, 0x7f08034d

    .line 389
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->buttonPrev:Landroid/view/View;

    const v0, 0x7f08034b

    .line 390
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->buttonFinish:Landroid/widget/Button;

    .line 391
    new-instance v0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$NavigationButtonClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$NavigationButtonClickListener;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$1;)V

    .line 392
    iget-object v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->buttonNext:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 393
    iget-object v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->buttonPrev:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 394
    iget-object v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->buttonFinish:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 395
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->buttonPrev:Landroid/view/View;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 396
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->buttonNext:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f08034f

    .line 397
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    new-instance v1, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$1;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->setSwipeGestureDetectedListener(Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;)V

    return-void
.end method

.method private initViews()V
    .locals 1

    .line 365
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->initHeaderViews()V

    .line 366
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->initNavigationViews()V

    const v0, 0x7f08034a

    .line 367
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->mContentArea:Landroid/widget/FrameLayout;

    return-void
.end method

.method private setHeaderDetails(I)V
    .locals 2

    .line 495
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 497
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "${PRODUCT_NAME}"

    .line 496
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 498
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->headerTitleTextView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private startHome()V
    .locals 3

    .line 502
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->isStartedFromMenu:Z

    if-nez v0, :cond_0

    .line 503
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefFirstTimeUsage(Z)V

    .line 505
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v1, 0x10008000

    .line 508
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 510
    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->isStartedFromMenu:Z

    if-nez v1, :cond_1

    const/4 v1, 0x1

    const-string v2, "de.telekom.epub.ui.activities.HomeActivity.GUIDED_TOUR_WAS_RUN"

    .line 511
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 513
    :cond_1
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->startActivity(Landroid/content/Intent;)V

    .line 514
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->finish()V

    return-void
.end method

.method private updateControls()V
    .locals 5

    .line 196
    iget v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->currentViewPage:I

    iget v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->guidedTourPagesCount:I

    const/4 v2, 0x0

    const/4 v3, 0x4

    if-ne v0, v1, :cond_0

    .line 198
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->enableHomeButton()V

    .line 199
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->buttonFinish:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 200
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->buttonNext:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 202
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->buttonFinish:Landroid/widget/Button;

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setVisibility(I)V

    .line 203
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->buttonNext:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 205
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->buttonPrev:Landroid/view/View;

    iget v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->currentViewPage:I

    const/4 v4, 0x1

    if-le v1, v4, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x4

    :goto_1
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    .line 151
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    .line 159
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 154
    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 155
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->handleCloseFTU()V

    :cond_1
    return v0
.end method

.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f08034f

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 417
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    # The hint pages of the setup tour are not used: go straight to Home.
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->startHome()V

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->finish()V

    return-void

    .line 418
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->showStatusBarNonFullscreen()V

    const p1, 0x7f0b00b9

    .line 419
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->setContentView(I)V

    .line 420
    invoke-static {}, Lde/telekom/epub/application/Globals;->isConfigHasPagingHardwareButtons()Z

    move-result p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    :goto_0
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->pagingButtonDevice:Z

    .line 421
    invoke-static {}, Lde/telekom/epub/application/Globals;->noHomeButtonDevice()Z

    move-result p1

    if-nez p1, :cond_1

    const/4 v0, 0x0

    :cond_1
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->noHomeButtonDevice:Z

    .line 422
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->getViewCount()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->guidedTourPagesCount:I

    .line 423
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const/4 v0, -0x1

    const-string v2, "guided.tour.activity.intent.extra.user.clicked.back"

    invoke-virtual {p1, v2, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->mStartActivityAfterBackClicked:I

    .line 424
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "guided.tour.activity.started.guided.tour.from.menu"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->isStartedFromMenu:Z

    .line 425
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->initViews()V

    .line 426
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->displayNext()V

    .line 427
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->handleContentImport()V

    .line 429
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->isStartedFromMenu:Z

    if-eqz p1, :cond_2

    .line 430
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->enableHomeButton()V

    goto :goto_1

    .line 432
    :cond_2
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->disableHomeButton()V

    :goto_1
    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 450
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 451
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onPause()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 456
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    .line 457
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$2;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)V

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
