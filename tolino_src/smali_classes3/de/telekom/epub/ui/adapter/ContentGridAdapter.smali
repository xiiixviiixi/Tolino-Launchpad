.class public Lde/telekom/epub/ui/adapter/ContentGridAdapter;
.super Landroid/widget/BaseAdapter;
.source "ContentGridAdapter.java"

# interfaces
.implements Landroid/widget/ListAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;,
        Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private activity:Landroid/app/Activity;

.field private contentList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation
.end field

.field private controller:Lde/telekom/epub/ui/controller/ControllerContentView;

.field private final counterTouchExt:I

.field private coverPaddingBottom:I

.field private coverPaddingLeftRightInner:I

.field private coverPaddingLeftRightMiddleItem:I

.field private coverPaddingLeftRightOuter:I

.field private coverPaddingTop:I

.field private coverPaddingTopFirstLine:I

.field private imageProvider:Lde/telekom/epub/provider/CoverImageProvider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lde/telekom/epub/provider/CoverImageProvider<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private inflater:Landroid/view/LayoutInflater;

.field private numberOfSelectableItems:I

.field private progressBarMarginRightWithoutHook:I

.field private final selectedDeliverables:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation
.end field

.field private showFinishedReadings:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 134
    const-class v0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Ljava/util/List;Lde/telekom/epub/ui/controller/ControllerContentView;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;",
            "Lde/telekom/epub/ui/controller/ControllerContentView;",
            "Z)V"
        }
    .end annotation

    .line 167
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 133
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->selectedDeliverables:Ljava/util/List;

    const/4 v0, -0x1

    .line 148
    iput v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->numberOfSelectableItems:I

    if-nez p2, :cond_0

    .line 169
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 171
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->activity:Landroid/app/Activity;

    .line 172
    iput-object p2, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->contentList:Ljava/util/List;

    .line 173
    iput-object p3, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerContentView;

    const-string p2, "layout_inflater"

    .line 174
    invoke-virtual {p1, p2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 175
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f06006c

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->counterTouchExt:I

    .line 177
    new-instance p2, Lde/telekom/epub/provider/CoverImageProvider;

    invoke-direct {p2}, Lde/telekom/epub/provider/CoverImageProvider;-><init>()V

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    .line 178
    iput-boolean p4, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->showFinishedReadings:Z

    .line 179
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f060073

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->progressBarMarginRightWithoutHook:I

    .line 180
    invoke-direct {p0}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->initDynamicCoverPaddings()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/adapter/ContentGridAdapter;)Z
    .locals 0

    .line 45
    iget-boolean p0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->showFinishedReadings:Z

    return p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/adapter/ContentGridAdapter;)Ljava/util/List;
    .locals 0

    .line 45
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->selectedDeliverables:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/adapter/ContentGridAdapter;)Landroid/app/Activity;
    .locals 0

    .line 45
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/adapter/ContentGridAdapter;)I
    .locals 0

    .line 45
    iget p0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->numberOfSelectableItems:I

    return p0
.end method

.method static synthetic access$400()Ljava/lang/String;
    .locals 1

    .line 45
    sget-object v0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/adapter/ContentGridAdapter;)Lde/telekom/epub/ui/controller/ControllerContentView;
    .locals 0

    .line 45
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerContentView;

    return-object p0
.end method

.method private adjustCoverImagePadding(Landroid/view/View;III)V
    .locals 3

    mul-int p3, p3, p4

    .line 210
    rem-int/2addr p2, p3

    .line 211
    rem-int p3, p2, p4

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-ne p3, v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-nez p3, :cond_1

    const/4 p3, 0x1

    goto :goto_1

    :cond_1
    const/4 p3, 0x0

    :goto_1
    sub-int/2addr p2, p4

    if-gez p2, :cond_2

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    :goto_2
    if-eqz v0, :cond_3

    .line 219
    iget p2, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->coverPaddingTopFirstLine:I

    goto :goto_3

    .line 222
    :cond_3
    iget p2, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->coverPaddingTop:I

    .line 223
    iget v1, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->coverPaddingBottom:I

    :goto_3
    const-string p4, ","

    if-eqz v2, :cond_5

    .line 226
    sget-boolean p3, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p3, :cond_4

    sget-object p3, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "adjustCoverImagePadding isRightElement "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->coverPaddingLeftRightInner:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->coverPaddingLeftRightOuter:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p3, p4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    :cond_4
    iget p3, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->coverPaddingLeftRightInner:I

    iget p4, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->coverPaddingLeftRightOuter:I

    invoke-virtual {p1, p3, p2, p4, v1}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_4

    :cond_5
    if-eqz p3, :cond_7

    .line 229
    sget-boolean p3, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p3, :cond_6

    sget-object p3, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "adjustCoverImagePadding isLeftElement  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->coverPaddingLeftRightOuter:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->coverPaddingLeftRightInner:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p3, p4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    :cond_6
    iget p3, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->coverPaddingLeftRightOuter:I

    iget p4, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->coverPaddingLeftRightInner:I

    invoke-virtual {p1, p3, p2, p4, v1}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_4

    .line 232
    :cond_7
    sget-boolean p3, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p3, :cond_8

    sget-object p3, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "adjustCoverImagePadding else           "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->coverPaddingLeftRightMiddleItem:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->coverPaddingLeftRightMiddleItem:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p3, p4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    :cond_8
    iget p3, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->coverPaddingLeftRightMiddleItem:I

    invoke-virtual {p1, p3, p2, p3, v1}, Landroid/view/View;->setPadding(IIII)V

    :goto_4
    return-void
.end method

.method private initArchiveFunction(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;Z)V
    .locals 3

    .line 384
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getNumberOfPublishingElements()I

    move-result v0

    .line 385
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getNumberOfPublishingElements()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_0

    .line 386
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 387
    iget-object v1, p2, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->itemCounter:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 388
    iget-object v1, p2, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->itemCounter:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 389
    iget-object p2, p2, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->itemCounter:Landroid/widget/TextView;

    new-instance v0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$2;

    invoke-direct {v0, p0, p3, p1}, Lde/telekom/epub/ui/adapter/ContentGridAdapter$2;-><init>(Lde/telekom/epub/ui/adapter/ContentGridAdapter;ZLde/telekom/epub/business/beans/BeanDeliverable;)V

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 413
    :cond_0
    iget-object p1, p2, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->itemCounter:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private initCoverImage(ILandroid/view/View;Landroid/view/ViewGroup;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;Z)V
    .locals 6

    .line 307
    iget-object v0, p5, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    iget-object v1, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x1

    move-object v2, p4

    invoke-virtual/range {v0 .. v5}, Lde/telekom/epub/ui/views/GridCoverImageView;->initialize(Lde/telekom/epub/provider/CoverImageProvider;Lde/telekom/epub/business/beans/BeanDeliverable;ZZZ)V

    if-nez p6, :cond_0

    .line 309
    iget-object p6, p5, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    new-instance v0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;

    invoke-direct {v0, p0, p4, p3}, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ImageCoverOnClickListener;-><init>(Lde/telekom/epub/ui/adapter/ContentGridAdapter;Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/view/ViewGroup;)V

    invoke-virtual {p6, v0}, Lde/telekom/epub/ui/views/GridCoverImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 311
    :cond_0
    iget-object p6, p5, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    const/4 v0, 0x0

    invoke-virtual {p6, v0}, Lde/telekom/epub/ui/views/GridCoverImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 313
    :goto_0
    iget-object p6, p5, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    new-instance v0, Lde/telekom/epub/ui/adapter/ContentGridAdapter$1;

    invoke-direct {v0, p0, p3, p2, p1}, Lde/telekom/epub/ui/adapter/ContentGridAdapter$1;-><init>(Lde/telekom/epub/ui/adapter/ContentGridAdapter;Landroid/view/ViewGroup;Landroid/view/View;I)V

    invoke-virtual {p6, v0}, Lde/telekom/epub/ui/views/GridCoverImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 330
    invoke-direct {p0, p5, p4}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->initDeleteModeCheckbox(Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method private initDeleteModeCheckbox(Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 8

    .line 339
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentView;->isSelectionMode()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    .line 340
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getNumberOfPublishingElements()I

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-le v0, v3, :cond_4

    .line 342
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFKeyPublishing()J

    move-result-wide v4

    iget-boolean v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->showFinishedReadings:Z

    .line 341
    invoke-static {v4, v5, v0}, Lde/telekom/epub/business/DataFacade;->getDeliverablesForPublishing(JZ)Ljava/util/List;

    move-result-object v0

    .line 345
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v4, 0x0

    const/4 v5, 0x1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 346
    iget-object v7, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->selectedDeliverables:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    goto :goto_0

    :cond_1
    if-nez v4, :cond_2

    .line 353
    iget-object v0, p1, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/GridCoverImageView;->setChecked(I)V

    goto :goto_1

    :cond_2
    if-eqz v5, :cond_3

    .line 355
    iget-object v0, p1, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/views/GridCoverImageView;->setChecked(I)V

    goto :goto_1

    .line 357
    :cond_3
    iget-object v0, p1, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/GridCoverImageView;->setChecked(I)V

    goto :goto_1

    .line 360
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->selectedDeliverables:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 361
    iget-object v0, p1, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/views/GridCoverImageView;->setChecked(I)V

    goto :goto_1

    .line 363
    :cond_5
    iget-object v0, p1, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/GridCoverImageView;->setChecked(I)V

    .line 366
    :goto_1
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentView;->isActionTypeDeletion()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 367
    iget-object p1, p1, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    invoke-static {p2}, Lde/telekom/epub/application/SDCardHelper;->getFileLocationIndicator(Lde/telekom/epub/business/beans/BeanDeliverable;)Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    move-result-object p2

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/views/GridCoverImageView;->setFileLocationIndicator(Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;)V

    goto :goto_2

    .line 369
    :cond_6
    iget-object p1, p1, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/views/GridCoverImageView;->setFileLocationIndicator(Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;)V

    goto :goto_2

    .line 372
    :cond_7
    iget-object p1, p1, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/views/GridCoverImageView;->setFileLocationIndicator(Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;)V

    :goto_2
    return-void
.end method

.method private initDynamicCoverPaddings()V
    .locals 2

    .line 193
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f06006d

    .line 194
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->coverPaddingBottom:I

    const v1, 0x7f060072

    .line 195
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->coverPaddingTop:I

    const v1, 0x7f060071

    .line 196
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->coverPaddingTopFirstLine:I

    const v1, 0x7f06006e

    .line 199
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->coverPaddingLeftRightInner:I

    const v1, 0x7f060070

    .line 201
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->coverPaddingLeftRightOuter:I

    const v1, 0x7f06006f

    .line 203
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->coverPaddingLeftRightMiddleItem:I

    return-void
.end method

.method private initReadingProgressBar(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;)V
    .locals 6

    .line 497
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getProgress()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-nez v1, :cond_2

    .line 499
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getCurrentDisplayedPageNumber()I

    move-result v0

    .line 500
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPageCount()I

    move-result v1

    if-eqz v0, :cond_1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    int-to-double v4, v1

    int-to-double v0, v0

    .line 504
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v4, v0

    div-double/2addr v2, v4

    goto :goto_1

    :cond_1
    :goto_0
    const-wide/16 v2, 0x0

    goto :goto_1

    :cond_2
    const/high16 v1, 0x42c80000    # 100.0f

    mul-float v0, v0, v1

    float-to-double v2, v0

    .line 509
    :goto_1
    iget-object v0, p2, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v2, v1

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 510
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isFinishedReading()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    const/4 p1, 0x0

    goto :goto_2

    :cond_3
    iget p1, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->progressBarMarginRightWithoutHook:I

    .line 511
    :goto_2
    iget-object v1, p2, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v1}, Landroid/widget/ProgressBar;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 512
    iget v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget v3, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-virtual {v1, v2, v3, p1, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 513
    iget-object p1, p2, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 514
    iget-object p1, p2, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void
.end method

.method private initTextViews(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;)V
    .locals 2

    .line 519
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerContentView;

    const-string v1, ""

    if-eqz v0, :cond_0

    .line 520
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerContentView;->getViewItemFirstText(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 524
    :goto_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    move-object v1, p1

    .line 528
    :goto_1
    iget-object p1, p2, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->firstText:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 529
    iget-object p1, p2, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->secondText:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public cleanUp()V
    .locals 1

    const/4 v0, 0x0

    .line 243
    iput-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->activity:Landroid/app/Activity;

    .line 244
    iput-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->contentList:Ljava/util/List;

    .line 245
    iput-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 246
    iput-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    .line 247
    iput-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerContentView;

    return-void
.end method

.method public deselectAllItems()V
    .locals 1

    .line 252
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->selectedDeliverables:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 261
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->contentList:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 262
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 283
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->contentList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 284
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->contentList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getSelectedDeliverables()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 269
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->selectedDeliverables:Ljava/util/List;

    return-object v0
.end method

.method public getSelectedItemCount()I
    .locals 1

    .line 301
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->selectedDeliverables:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 21

    move-object/from16 v7, p0

    move/from16 v1, p1

    move-object/from16 v0, p2

    move-object/from16 v3, p3

    .line 423
    sget-boolean v2, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v2, :cond_0

    sget-object v2, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getView("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 426
    iget-object v0, v7, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->inflater:Landroid/view/LayoutInflater;

    const v4, 0x7f0b002a

    invoke-virtual {v0, v4, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 427
    new-instance v4, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;

    invoke-direct {v4, v2}, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;-><init>(Lde/telekom/epub/ui/adapter/ContentGridAdapter$1;)V

    const v5, 0x7f080088

    .line 428
    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    iput-object v5, v4, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->firstText:Landroid/widget/TextView;

    const v5, 0x7f08008c

    .line 429
    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    iput-object v5, v4, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->secondText:Landroid/widget/TextView;

    const v5, 0x7f080089

    .line 431
    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lde/telekom/epub/ui/views/GridCoverImageView;

    iput-object v5, v4, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    const v5, 0x7f080086

    .line 432
    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    iput-object v5, v4, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->itemCounter:Landroid/widget/TextView;

    const v5, 0x7f080087

    .line 433
    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    iput-object v5, v4, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    const v5, 0x7f08008a

    .line 434
    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/ProgressBar;

    iput-object v5, v4, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    .line 435
    iget-object v5, v4, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->itemCounter:Landroid/widget/TextView;

    iget v6, v7, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->counterTouchExt:I

    invoke-static {v5, v6, v6, v6, v6}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/view/View;IIII)V

    .line 437
    invoke-virtual {v0, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 439
    :cond_1
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;

    :goto_0
    move-object v8, v0

    move-object v9, v4

    .line 442
    move-object v0, v3

    check-cast v0, Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->getNumberOfVerticalElements()I

    move-result v4

    .line 443
    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->getNumberOfHorizontalElements()I

    move-result v0

    .line 442
    invoke-direct {v7, v8, v1, v4, v0}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->adjustCoverImagePadding(Landroid/view/View;III)V

    .line 445
    invoke-virtual/range {p0 .. p1}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lde/telekom/epub/business/beans/BeanDeliverable;

    const/16 v0, 0x8

    if-eqz v10, :cond_8

    .line 447
    invoke-direct {v7, v10, v9}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->initTextViews(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;)V

    .line 448
    iget-object v2, v9, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    const/4 v4, 0x0

    if-eqz v2, :cond_3

    .line 449
    invoke-virtual {v10}, Lde/telekom/epub/business/beans/BeanDeliverable;->isFinishedReading()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 450
    iget-object v0, v9, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 452
    :cond_2
    iget-object v2, v9, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 455
    :cond_3
    :goto_1
    invoke-direct {v7, v10, v9}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->initReadingProgressBar(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;)V

    .line 456
    iget-object v0, v7, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerContentView;

    const/4 v2, 0x1

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentView;->isSelectionMode()Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v11, 0x1

    goto :goto_2

    :cond_4
    const/4 v11, 0x0

    :goto_2
    if-eqz v11, :cond_5

    .line 460
    iget-object v0, v7, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {v0, v8, v10}, Lde/telekom/epub/ui/controller/ControllerContentView;->disableViewForSelection(Landroid/view/View;Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result v0

    move v6, v0

    const/4 v0, 0x0

    goto :goto_3

    .line 462
    :cond_5
    invoke-virtual {v10}, Lde/telekom/epub/business/beans/BeanDeliverable;->isLoanExpired()Z

    move-result v0

    const/4 v6, 0x0

    :goto_3
    if-nez v6, :cond_7

    if-eqz v0, :cond_6

    goto :goto_4

    :cond_6
    const/high16 v0, 0x3f800000    # 1.0f

    .line 469
    invoke-static {v8, v0}, Lde/telekom/epub/utils/Utils;->setAlpha(Landroid/view/View;F)V

    .line 470
    iget-object v0, v9, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    invoke-virtual {v0, v4}, Lde/telekom/epub/ui/views/GridCoverImageView;->setDisabled(Z)V

    goto :goto_5

    .line 466
    :cond_7
    :goto_4
    invoke-static {v8}, Lde/telekom/epub/utils/Utils;->setAlphaForDisabledItems(Landroid/view/View;)V

    .line 467
    iget-object v0, v9, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/GridCoverImageView;->setDisabled(Z)V

    :goto_5
    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object v2, v8

    move-object/from16 v3, p3

    move-object v4, v10

    move-object v5, v9

    .line 473
    invoke-direct/range {v0 .. v6}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->initCoverImage(ILandroid/view/View;Landroid/view/ViewGroup;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;Z)V

    .line 474
    invoke-direct {v7, v10, v9, v11}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->initArchiveFunction(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;Z)V

    goto :goto_6

    .line 476
    :cond_8
    iget-object v12, v9, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-virtual/range {v12 .. v20}, Lde/telekom/epub/ui/views/GridCoverImageView;->initialize(Lde/telekom/epub/provider/CoverImageProvider;Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 477
    iget-object v1, v9, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/GridCoverImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 478
    iget-object v1, v9, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/GridCoverImageView;->setFileLocationIndicator(Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;)V

    .line 479
    iget-object v1, v9, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->itemCounter:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 480
    iget-object v1, v9, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->firstText:Landroid/widget/TextView;

    const-string v2, ""

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 481
    iget-object v1, v9, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->secondText:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 482
    iget-object v1, v9, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 483
    iget-object v1, v9, Lde/telekom/epub/ui/adapter/ContentGridAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_6
    return-object v8
.end method

.method public selectAllItems(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)V"
        }
    .end annotation

    .line 534
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->selectedDeliverables:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 535
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->selectedDeliverables:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public setNumberOfSelectableItems(I)V
    .locals 0

    .line 554
    iput p1, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->numberOfSelectableItems:I

    return-void
.end method

.method public setSelectedDeliverables(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)V"
        }
    .end annotation

    .line 273
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->selectedDeliverables:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 274
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->selectedDeliverables:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public updateContentList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 547
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 549
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->contentList:Ljava/util/List;

    .line 550
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->notifyDataSetChanged()V

    return-void
.end method
