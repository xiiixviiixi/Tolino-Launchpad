.class public Lde/telekom/epub/ui/dialog/TelekomProgressDialog;
.super Landroid/app/AlertDialog;
.source "TelekomProgressDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/dialog/TelekomProgressDialog$TouchEventGrabber;,
        Lde/telekom/epub/ui/dialog/TelekomProgressDialog$BooleanHolder;
    }
.end annotation


# static fields
.field private static final MAX_STEP_NUNMBER:I = 0x64

.field private static final MIN_STEP_NUNMBER:I = 0x5

.field private static final MIN_STEP_SIZE:I = 0x64000


# instance fields
.field private final closeButtonDeterminate:Landroid/view/View;

.field private final closeButtonIndeterminate:Landroid/view/View;

.field private final context:Landroid/content/Context;

.field private creationActivityName:Ljava/lang/String;

.field private delay:I

.field private determinate:Z

.field private doNotShowAnymore:Lde/telekom/epub/ui/dialog/TelekomProgressDialog$BooleanHolder;

.field private isProgressFileSize:Z

.field private lockSystemEvents:Z

.field private perItemStepSize:Z

.field private progress:I

.field private progressBar:Landroid/widget/ProgressBar;

.field private progressTextArea:Landroid/widget/LinearLayout;

.field private progressTextProgress:Landroid/widget/TextView;

.field private progressTextTotalLength:Landroid/widget/TextView;

.field private progressTextTotalLengthFileFormat:Ljava/lang/String;

.field private showFileSize:Z

.field private showProgressText:Z

.field private showSecondaryProgress:Z

.field private final sizeArea:Landroid/widget/LinearLayout;

.field private final sizeText:Landroid/widget/TextView;

.field private stepSize:I

.field private totalLength:I

.field touchEventGrabber:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 87
    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 53
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->lockSystemEvents:Z

    const/4 v1, 0x0

    .line 57
    iput-boolean v1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->showProgressText:Z

    .line 58
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->isProgressFileSize:Z

    .line 59
    iput-boolean v1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->showSecondaryProgress:Z

    .line 60
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->showFileSize:Z

    const v2, 0x19000

    .line 62
    iput v2, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->stepSize:I

    .line 68
    iput-boolean v1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->perItemStepSize:Z

    const/16 v1, 0x3e8

    .line 70
    iput v1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->delay:I

    const-string v1, ""

    .line 74
    iput-object v1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->creationActivityName:Ljava/lang/String;

    .line 83
    new-instance v1, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$BooleanHolder;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$BooleanHolder;-><init>(Lde/telekom/epub/ui/dialog/TelekomProgressDialog;)V

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->doNotShowAnymore:Lde/telekom/epub/ui/dialog/TelekomProgressDialog$BooleanHolder;

    .line 88
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->context:Landroid/content/Context;

    .line 89
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->storeCreationActivityName(Landroid/content/Context;)V

    .line 90
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->requestWindowFeature(I)Z

    .line 91
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 92
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x100

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    const v0, 0x7f0b00d8

    .line 94
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setContentView(I)V

    const v0, 0x7f080408

    .line 95
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->closeButtonDeterminate:Landroid/view/View;

    const v0, 0x7f0803f3

    .line 96
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->closeButtonIndeterminate:Landroid/view/View;

    const v0, 0x7f080402

    .line 97
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->sizeArea:Landroid/widget/LinearLayout;

    const v0, 0x7f080401

    .line 98
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->sizeText:Landroid/widget/TextView;

    .line 99
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->initProgressBar()V

    .line 100
    new-instance v0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$TouchEventGrabber;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$TouchEventGrabber;-><init>(Lde/telekom/epub/ui/dialog/TelekomProgressDialog;Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->touchEventGrabber:Landroid/view/View;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/dialog/TelekomProgressDialog;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog$BooleanHolder;
    .locals 0

    .line 42
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->doNotShowAnymore:Lde/telekom/epub/ui/dialog/TelekomProgressDialog$BooleanHolder;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/dialog/TelekomProgressDialog;)Ljava/lang/String;
    .locals 0

    .line 42
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->creationActivityName:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$201(Lde/telekom/epub/ui/dialog/TelekomProgressDialog;)V
    .locals 0

    .line 42
    invoke-super {p0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private calculateStepSize(I)I
    .locals 2

    .line 105
    div-int/lit8 v0, p1, 0x5

    .line 106
    div-int/lit8 p1, p1, 0x64

    const v1, 0x64000

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    if-ge v0, v1, :cond_0

    return v0

    :cond_0
    return p1
.end method

.method private initProgressBar()V
    .locals 2

    const v0, 0x7f0803f7

    .line 127
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->progressBar:Landroid/widget/ProgressBar;

    const/16 v1, 0x64

    .line 129
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 130
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->progressBar:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    const v0, 0x7f080403

    .line 132
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->progressTextArea:Landroid/widget/LinearLayout;

    const v0, 0x7f080404

    .line 133
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->progressTextProgress:Landroid/widget/TextView;

    const v0, 0x7f080405

    .line 134
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->progressTextTotalLength:Landroid/widget/TextView;

    return-void
.end method

.method private initProgressCover(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 7

    const v0, 0x7f0803f8

    .line 139
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lde/telekom/epub/ui/views/GridCoverImageView;

    .line 140
    new-instance v2, Lde/telekom/epub/provider/CoverImageProvider;

    invoke-direct {v2}, Lde/telekom/epub/provider/CoverImageProvider;-><init>()V

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v3, p1

    .line 141
    invoke-virtual/range {v1 .. v6}, Lde/telekom/epub/ui/views/GridCoverImageView;->initialize(Lde/telekom/epub/provider/CoverImageProvider;Lde/telekom/epub/business/beans/BeanDeliverable;ZZZ)V

    return-void
.end method

.method private setAuthor(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 2

    const v0, 0x7f0803f6

    .line 201
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 202
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthorString()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 203
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 206
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    .line 207
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    :cond_1
    :goto_0
    const/16 p1, 0x8

    .line 204
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_1
    return-void
.end method

.method private setFormat(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 2

    const v0, 0x7f0803f9

    .line 260
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 261
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object p1

    .line 262
    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    if-ne p1, v1, :cond_0

    .line 263
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->getContext()Landroid/content/Context;

    move-result-object p1

    const v1, 0x7f0e00af

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 264
    :cond_0
    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    if-ne p1, v1, :cond_1

    .line 265
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->getContext()Landroid/content/Context;

    move-result-object p1

    const v1, 0x7f0e00b1

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 266
    :cond_1
    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    if-ne p1, v1, :cond_2

    .line 267
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->getContext()Landroid/content/Context;

    move-result-object p1

    const v1, 0x7f0e00b2

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 268
    :cond_2
    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->acsm:Lde/telekom/epub/business/types/DocumentType;

    if-ne p1, v1, :cond_3

    .line 269
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->getContext()Landroid/content/Context;

    move-result-object p1

    const v1, 0x7f0e00ae

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_3
    const-string p1, ""

    .line 271
    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private setProgressText(II)V
    .locals 3

    .line 320
    iget-boolean v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->showFileSize:Z

    if-eqz v0, :cond_0

    if-lez p1, :cond_0

    .line 321
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->sizeText:Landroid/widget/TextView;

    int-to-long v1, p1

    invoke-static {v1, v2}, Lde/telekom/epub/utils/Utils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 322
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->sizeArea:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 324
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->sizeArea:Landroid/widget/LinearLayout;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 327
    :goto_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->showProgressText:Z

    if-eqz v0, :cond_1

    .line 328
    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->showSecondaryProgress(II)V

    goto :goto_1

    .line 329
    :cond_1
    iget-boolean p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->showSecondaryProgress:Z

    if-nez p1, :cond_2

    .line 330
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->progressTextArea:Landroid/widget/LinearLayout;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_2
    :goto_1
    return-void
.end method

.method private setPublisher(Lde/telekom/epub/business/beans/BeanPublishing;)V
    .locals 3

    const v0, 0x7f0803fd

    .line 336
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0803fe

    .line 337
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    const-string v2, ""

    if-eqz p1, :cond_0

    .line 341
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanPublishing;->getPublisher()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, v2

    :goto_0
    if-eqz p1, :cond_2

    .line 343
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    .line 346
    :cond_1
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    .line 347
    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_2

    :cond_2
    :goto_1
    const/16 p1, 0x8

    .line 344
    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_2
    return-void
.end method

.method private setPublishingDate(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/types/PublishingType;)V
    .locals 5

    const v0, 0x7f080400

    .line 353
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 354
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDate()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-eqz p1, :cond_3

    .line 355
    sget-object p1, Lde/telekom/epub/business/types/PublishingType;->EDATA:Lde/telekom/epub/business/types/PublishingType;

    if-ne p2, p1, :cond_0

    goto :goto_1

    .line 359
    :cond_0
    sget-object p1, Lde/telekom/epub/business/types/PublishingType;->NEWSPAPER:Lde/telekom/epub/business/types/PublishingType;

    if-ne p2, p1, :cond_1

    const-string p1, "EEE  dd.MM.yyyy"

    goto :goto_0

    .line 361
    :cond_1
    sget-object p1, Lde/telekom/epub/business/types/PublishingType;->MAGAZINE:Lde/telekom/epub/business/types/PublishingType;

    if-ne p2, p1, :cond_2

    const-string p1, "dd. MMM \'\'yy"

    goto :goto_0

    :cond_2
    const-string p1, "MMMM yyyy"

    .line 364
    :goto_0
    invoke-static {p1, v1, v2}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const p2, 0x7f0803ff

    .line 365
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 366
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    .line 367
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_2

    :cond_3
    :goto_1
    const/16 p1, 0x8

    .line 356
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_2
    return-void
.end method

.method private setTitle(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 2

    const v0, 0x7f080406

    .line 373
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 374
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    const-string v1, ""

    .line 376
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 379
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    .line 380
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    :cond_1
    :goto_0
    const/16 p1, 0x8

    .line 377
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_1
    return-void
.end method

.method private storeCreationActivityName(Landroid/content/Context;)V
    .locals 3

    const/4 v0, 0x0

    .line 666
    :try_start_0
    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->creationActivityName:Ljava/lang/String;

    const-string v1, "TelekomProgressDialog: created from %s"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v0

    .line 667
    invoke-static {v1, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "TelekomProgressDialog: could not extract activity name of creation!"

    .line 669
    invoke-static {v1, v0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 670
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private updateProgressDialog()V
    .locals 2

    .line 506
    iget v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->totalLength:I

    const v1, 0x7fffffff

    if-le v0, v1, :cond_0

    .line 507
    iget-boolean v1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->perItemStepSize:Z

    if-nez v1, :cond_0

    .line 509
    div-int/lit16 v0, v0, 0x400

    div-int/lit16 v0, v0, 0x400

    iput v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->totalLength:I

    .line 510
    iget v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->progress:I

    div-int/lit16 v0, v0, 0x400

    div-int/lit16 v0, v0, 0x400

    iput v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->progress:I

    .line 513
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->progressBar:Landroid/widget/ProgressBar;

    iget v1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->totalLength:I

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 514
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->progressBar:Landroid/widget/ProgressBar;

    iget v1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->progress:I

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 515
    iget v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->totalLength:I

    iget v1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->progress:I

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setProgressText(II)V

    return-void
.end method


# virtual methods
.method public dismiss()V
    .locals 4

    .line 636
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->doNotShowAnymore:Lde/telekom/epub/ui/dialog/TelekomProgressDialog$BooleanHolder;

    monitor-enter v0

    .line 637
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->doNotShowAnymore:Lde/telekom/epub/ui/dialog/TelekomProgressDialog$BooleanHolder;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$BooleanHolder;->value:Z

    .line 638
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 639
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->hideOverlay()V

    .line 640
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :try_start_1
    const-string v1, "TelekomProgressDialog: created from %s -> dismiss()"

    new-array v2, v2, [Ljava/lang/Object;

    .line 642
    iget-object v3, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->creationActivityName:Ljava/lang/String;

    aput-object v3, v2, v0

    invoke-static {v1, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 643
    invoke-super {p0}, Landroid/app/AlertDialog;->dismiss()V
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    const-string v2, "Can\'t dismiss dialog, nullpointerException occurred."

    new-array v0, v0, [Ljava/lang/Object;

    .line 649
    invoke-static {v1, v2, v0}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :catch_1
    move-exception v1

    const-string v2, "View not attached to window manager"

    new-array v0, v0, [Ljava/lang/Object;

    .line 647
    invoke-static {v1, v2, v0}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :catch_2
    move-exception v1

    const-string v2, "Can\'t dismiss dialog, is the activity attached to already destroyed?"

    new-array v0, v0, [Ljava/lang/Object;

    .line 645
    invoke-static {v1, v2, v0}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    :goto_0
    return-void

    :catchall_0
    move-exception v1

    .line 638
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public getMax()I
    .locals 1

    .line 117
    iget v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->totalLength:I

    return v0
.end method

.method public getProgress()I
    .locals 1

    .line 122
    iget v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->progress:I

    return v0
.end method

.method public hide()V
    .locals 4

    .line 656
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->doNotShowAnymore:Lde/telekom/epub/ui/dialog/TelekomProgressDialog$BooleanHolder;

    monitor-enter v0

    .line 657
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->doNotShowAnymore:Lde/telekom/epub/ui/dialog/TelekomProgressDialog$BooleanHolder;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$BooleanHolder;->value:Z

    .line 658
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v0, "TelekomProgressDialog: created from %s -> hide()"

    new-array v1, v2, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 659
    iget-object v3, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->creationActivityName:Ljava/lang/String;

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 660
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->hideOverlay()V

    .line 661
    invoke-super {p0}, Landroid/app/AlertDialog;->hide()V

    return-void

    :catchall_0
    move-exception v1

    .line 658
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method hideOverlay()V
    .locals 2

    .line 619
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->touchEventGrabber:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 620
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const-string/jumbo v1, "window"

    .line 621
    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    if-eqz v0, :cond_0

    .line 624
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->touchEventGrabber:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public isIndeterminate()Z
    .locals 1

    .line 146
    iget-boolean v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->determinate:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public isProgressFileSize()Z
    .locals 1

    .line 151
    iget-boolean v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->isProgressFileSize:Z

    return v0
.end method

.method public isShowProgressText()Z
    .locals 1

    .line 156
    iget-boolean v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->showProgressText:Z

    return v0
.end method

.method public onAttachedToWindow()V
    .locals 1

    .line 162
    iget-boolean v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->lockSystemEvents:Z

    if-eqz v0, :cond_0

    .line 163
    invoke-static {}, Lde/telekom/epub/application/receiver/SystemEventReceiver;->lock()V

    .line 165
    :cond_0
    invoke-super {p0}, Landroid/app/AlertDialog;->onAttachedToWindow()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onDetachedFromWindow()V
    .locals 3

    .line 177
    invoke-super {p0}, Landroid/app/AlertDialog;->onDetachedFromWindow()V

    .line 178
    invoke-static {}, Lde/telekom/epub/application/receiver/SystemEventReceiver;->unlock()V

    .line 180
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "enableSuspend"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1

    .line 189
    invoke-super {p0, p1}, Landroid/app/AlertDialog;->onWindowFocusChanged(Z)V

    .line 190
    iget-boolean v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->determinate:Z

    if-nez v0, :cond_0

    if-eqz p1, :cond_0

    const p1, 0x7f0803f4

    .line 191
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 192
    invoke-virtual {p1}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/AnimationDrawable;

    .line 193
    invoke-virtual {p1}, Landroid/graphics/drawable/AnimationDrawable;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    .line 194
    invoke-virtual {p1}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    :cond_0
    return-void
.end method

.method public setCornerCloseListener(Landroid/content/DialogInterface$OnClickListener;)V
    .locals 1

    .line 217
    new-instance v0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$1;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$1;-><init>(Lde/telekom/epub/ui/dialog/TelekomProgressDialog;Landroid/content/DialogInterface$OnClickListener;)V

    .line 227
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->closeButtonDeterminate:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 228
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->closeButtonIndeterminate:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setDelay(I)V
    .locals 0

    .line 77
    iput p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->delay:I

    return-void
.end method

.method public setDeterminate(Z)V
    .locals 4

    .line 233
    iput-boolean p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->determinate:Z

    const v0, 0x7f0803f1

    .line 234
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0803f2

    .line 235
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    const/16 v3, 0x8

    if-eqz p1, :cond_0

    .line 237
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 238
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 240
    :cond_0
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 241
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public setDeterminateMessage(Ljava/lang/String;)V
    .locals 2

    const v0, 0x7f0803fc

    .line 248
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz p1, :cond_0

    const-string v1, ""

    .line 249
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 250
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    .line 251
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 253
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public setIndeterminateMessage(Ljava/lang/String;)V
    .locals 1

    const v0, 0x7f0803f5

    .line 276
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-nez p1, :cond_0

    const-string p1, ""

    .line 280
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setLock(Z)V
    .locals 0

    .line 285
    iput-boolean p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->lockSystemEvents:Z

    return-void
.end method

.method public setMax(I)V
    .locals 1

    .line 290
    iget v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->totalLength:I

    if-ne p1, v0, :cond_0

    return-void

    .line 293
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->perItemStepSize:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    .line 294
    iput v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->stepSize:I

    goto :goto_0

    .line 296
    :cond_1
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->calculateStepSize(I)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->stepSize:I

    .line 298
    :goto_0
    iput p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->totalLength:I

    .line 299
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->updateProgressDialog()V

    return-void
.end method

.method public setMessageGravity(I)V
    .locals 2

    const v0, 0x7f0803f5

    .line 304
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0803fc

    .line 305
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 306
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 307
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setGravity(I)V

    return-void
.end method

.method public setProgress(I)V
    .locals 2

    .line 312
    iget v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->progress:I

    iget v1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->stepSize:I

    add-int/2addr v0, v1

    if-ge p1, v0, :cond_0

    iget v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->totalLength:I

    if-ne p1, v0, :cond_1

    .line 313
    :cond_0
    iput p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->progress:I

    .line 314
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->updateProgressDialog()V

    :cond_1
    return-void
.end method

.method public setProgressInformation(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 3

    const v0, 0x7f0803fb

    .line 439
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    const/16 p1, 0x8

    .line 444
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 446
    :cond_1
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFKeyPublishing()J

    move-result-wide v1

    invoke-static {v1, v2}, Lde/telekom/epub/business/DataFacade;->getPublishingById(J)Lde/telekom/epub/business/beans/BeanPublishing;

    move-result-object v1

    .line 447
    sget-object v2, Lde/telekom/epub/business/types/PublishingType;->BOOK:Lde/telekom/epub/business/types/PublishingType;

    if-eqz v1, :cond_2

    .line 449
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanPublishing;->getType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v2

    .line 451
    :cond_2
    invoke-virtual {p1, v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPublishingType(Lde/telekom/epub/business/types/PublishingType;)V

    .line 452
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setAuthor(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 453
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setTitle(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 454
    invoke-direct {p0, p1, v2}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setPublishingDate(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/types/PublishingType;)V

    .line 455
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setFormat(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 456
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setPublisher(Lde/telekom/epub/business/beans/BeanPublishing;)V

    .line 457
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->initProgressCover(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    const/4 p1, 0x0

    .line 458
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 459
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->sizeArea:Landroid/widget/LinearLayout;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
    .locals 3

    const v0, 0x7f0803fa

    .line 393
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f080407

    .line 394
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz p1, :cond_0

    const/4 v2, 0x0

    .line 396
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 397
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 398
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 400
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 401
    invoke-virtual {v1, p1}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public show()V
    .locals 10

    .line 553
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->context:Landroid/content/Context;

    instance-of v0, v0, Landroid/app/Activity;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->isIndeterminate()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 554
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->doNotShowAnymore:Lde/telekom/epub/ui/dialog/TelekomProgressDialog$BooleanHolder;

    monitor-enter v0

    .line 555
    :try_start_0
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->doNotShowAnymore:Lde/telekom/epub/ui/dialog/TelekomProgressDialog$BooleanHolder;

    iput-boolean v1, v2, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$BooleanHolder;->value:Z

    .line 556
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 558
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    .line 560
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->touchEventGrabber:Landroid/view/View;

    const v3, 0xffffff

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 563
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/16 v3, 0x400

    and-int/2addr v2, v3

    if-eqz v2, :cond_0

    const/16 v8, 0x400

    goto :goto_0

    :cond_0
    const/4 v8, 0x0

    .line 571
    :goto_0
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x1

    const/4 v7, 0x2

    const/4 v9, -0x3

    move-object v4, v1

    invoke-direct/range {v4 .. v9}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const-string/jumbo v2, "window"

    .line 577
    invoke-virtual {v0, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/WindowManager;

    .line 580
    :try_start_1
    iget-object v3, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->touchEventGrabber:Landroid/view/View;

    invoke-interface {v2, v3, v1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0

    .line 586
    :catch_0
    new-instance v1, Ljava/util/Timer;

    invoke-direct {v1}, Ljava/util/Timer;-><init>()V

    .line 587
    new-instance v2, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2;-><init>(Lde/telekom/epub/ui/dialog/TelekomProgressDialog;Landroid/app/Activity;)V

    .line 606
    iget v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->delay:I

    int-to-long v3, v0

    invoke-virtual {v1, v2, v3, v4}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    goto :goto_1

    :catchall_0
    move-exception v1

    .line 556
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1

    .line 609
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    const-string v0, "TelekomProgressDialog: created from %s -> show() was skipped because activity was already gone!"

    new-array v2, v2, [Ljava/lang/Object;

    .line 610
    iget-object v3, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->creationActivityName:Ljava/lang/String;

    aput-object v3, v2, v1

    invoke-static {v0, v2}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    const-string v0, "TelekomProgressDialog: created from %s -> show()"

    new-array v2, v2, [Ljava/lang/Object;

    .line 612
    iget-object v3, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->creationActivityName:Ljava/lang/String;

    aput-object v3, v2, v1

    invoke-static {v0, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 613
    invoke-super {p0}, Landroid/app/AlertDialog;->show()V

    :goto_1
    return-void
.end method

.method public showCornerCloseButton(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 414
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->closeButtonDeterminate:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 415
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->closeButtonIndeterminate:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 417
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->closeButtonDeterminate:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 418
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->closeButtonIndeterminate:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public showFileSize(Z)V
    .locals 0

    .line 429
    iput-boolean p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->showFileSize:Z

    return-void
.end method

.method public showProgressAsFileSize(Z)V
    .locals 0

    .line 434
    iput-boolean p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->isProgressFileSize:Z

    return-void
.end method

.method public showProgressText(Z)V
    .locals 1

    .line 465
    iput-boolean p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->showProgressText:Z

    .line 466
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->progressTextArea:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 468
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 470
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public showSecondaryProgress(II)V
    .locals 6

    const/4 v0, 0x1

    .line 477
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->showSecondaryProgress:Z

    .line 478
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->progressTextTotalLengthFileFormat:Ljava/lang/String;

    if-nez v1, :cond_0

    .line 479
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->context:Landroid/content/Context;

    const v2, 0x7f0e0372

    .line 480
    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->progressTextTotalLengthFileFormat:Ljava/lang/String;

    .line 482
    :cond_0
    iget-boolean v1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->isProgressFileSize:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 483
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->progressTextTotalLength:Landroid/widget/TextView;

    iget-object v3, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->progressTextTotalLengthFileFormat:Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    int-to-long v4, p1

    .line 484
    invoke-static {v4, v5}, Lde/telekom/epub/utils/Utils;->formatFileSize(J)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v2

    .line 483
    invoke-static {v3, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 485
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->progressTextProgress:Landroid/widget/TextView;

    int-to-long v0, p2

    invoke-static {v0, v1}, Lde/telekom/epub/utils/Utils;->formatFileSize(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 487
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->progressTextTotalLength:Landroid/widget/TextView;

    iget-object v3, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->progressTextTotalLengthFileFormat:Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    .line 488
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v2

    invoke-static {v3, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 489
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->progressTextProgress:Landroid/widget/TextView;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 491
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->progressTextArea:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method public underlineTitle(Z)V
    .locals 1

    const v0, 0x7f080407

    .line 496
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 498
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 500
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public useProgressOnEachItemStepSize()V
    .locals 1

    const/4 v0, 0x1

    .line 524
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->perItemStepSize:Z

    return-void
.end method
