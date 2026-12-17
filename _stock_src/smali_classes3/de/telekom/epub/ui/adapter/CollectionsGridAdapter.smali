.class public Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;
.super Landroid/widget/BaseAdapter;
.source "CollectionsGridAdapter.java"

# interfaces
.implements Landroid/widget/ListAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;,
        Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$CheckedChangeListener;
    }
.end annotation


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final collectionFinishedNameLocalized:Ljava/lang/String;

.field private collectionSelectionListener:Lde/telekom/epub/ui/controller/ControllerContentViewCollections$CollectionSelectionListener;

.field private collectionsList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCollections;",
            ">;"
        }
    .end annotation
.end field

.field private collectionsOrder:Lde/telekom/epub/utils/OrderBy;

.field private controller:Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

.field private coverPaddingBottom:I

.field private coverPaddingLeftRightInner:I

.field private coverPaddingLeftRightOuter:I

.field private coverPaddingTop:I

.field private coverPaddingTopFirstLine:I

.field private emptyCoverOutlineColor:I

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

.field private numberOfSelectableItems:I

.field private onCheckboxesChangeListener:Lde/telekom/epub/ui/adapter/CollectionsListAdapter$OnCheckboxesChangeListener;

.field private ordinaryCoverOutlineColor:I

.field private pkDeliverable:J

.field private selectedCollections:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCollections;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/util/List;Lde/telekom/epub/ui/controller/ControllerContentViewCollections;Lde/telekom/epub/ui/controller/ControllerContentViewCollections$CollectionSelectionListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCollections;",
            ">;",
            "Lde/telekom/epub/ui/controller/ControllerContentViewCollections;",
            "Lde/telekom/epub/ui/controller/ControllerContentViewCollections$CollectionSelectionListener;",
            ")V"
        }
    .end annotation

    .line 129
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const-wide/16 v0, -0x1

    .line 119
    iput-wide v0, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->pkDeliverable:J

    const/4 v0, -0x1

    .line 123
    iput v0, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->numberOfSelectableItems:I

    .line 125
    iput v0, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->emptyCoverOutlineColor:I

    .line 126
    iput v0, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->ordinaryCoverOutlineColor:I

    .line 501
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->selectedCollections:Ljava/util/List;

    if-nez p2, :cond_0

    .line 131
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 133
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->activity:Landroid/app/Activity;

    .line 134
    iput-object p2, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->collectionsList:Ljava/util/List;

    .line 135
    iput-object p3, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    const-string p2, "layout_inflater"

    .line 136
    invoke-virtual {p1, p2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 137
    new-instance p2, Lde/telekom/epub/provider/CoverImageProvider;

    invoke-direct {p2}, Lde/telekom/epub/provider/CoverImageProvider;-><init>()V

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    .line 138
    invoke-static {p1}, Lde/telekom/epub/business/beans/BeanCollections;->getCollectionNameOfFinishedReadings(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->collectionFinishedNameLocalized:Ljava/lang/String;

    .line 139
    invoke-direct {p0}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->initDynamicCoverPaddings()V

    .line 140
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefSortingOptionCollectionContent()Lde/telekom/epub/utils/OrderBy;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->collectionsOrder:Lde/telekom/epub/utils/OrderBy;

    .line 141
    iput-object p4, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->collectionSelectionListener:Lde/telekom/epub/ui/controller/ControllerContentViewCollections$CollectionSelectionListener;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;)Ljava/util/List;
    .locals 0

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->selectedCollections:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;)Lde/telekom/epub/ui/adapter/CollectionsListAdapter$OnCheckboxesChangeListener;
    .locals 0

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->onCheckboxesChangeListener:Lde/telekom/epub/ui/adapter/CollectionsListAdapter$OnCheckboxesChangeListener;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;)Lde/telekom/epub/ui/controller/ControllerContentViewCollections;
    .locals 0

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;)Lde/telekom/epub/ui/controller/ControllerContentViewCollections$CollectionSelectionListener;
    .locals 0

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->collectionSelectionListener:Lde/telekom/epub/ui/controller/ControllerContentViewCollections$CollectionSelectionListener;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;Lde/telekom/epub/business/beans/BeanCollections;)Z
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->isSelected(Lde/telekom/epub/business/beans/BeanCollections;)Z

    move-result p0

    return p0
.end method

.method private adjustCoverImagePadding(ILandroid/view/View;II)V
    .locals 3

    mul-int p3, p3, p4

    .line 169
    rem-int/2addr p1, p3

    .line 170
    rem-int p3, p1, p4

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p3, v1, :cond_0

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
    sub-int/2addr p1, p4

    if-gez p1, :cond_2

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    .line 177
    :goto_2
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_IS_LARGE_SCREEN()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 179
    iget p1, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->coverPaddingBottom:I

    goto :goto_3

    :cond_3
    if-eqz v1, :cond_4

    .line 182
    iget v0, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->coverPaddingTopFirstLine:I

    .line 183
    iget p1, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->coverPaddingBottom:I

    div-int/lit8 p1, p1, 0x2

    goto :goto_3

    .line 185
    :cond_4
    iget p1, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->coverPaddingTop:I

    div-int/lit8 v0, p1, 0x2

    .line 186
    iget p1, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->coverPaddingBottom:I

    :goto_3
    const-string p4, ","

    if-eqz v2, :cond_6

    .line 190
    sget-boolean p3, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p3, :cond_5

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "adjustCoverImagePadding isRightElement "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->coverPaddingLeftRightInner:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->coverPaddingLeftRightOuter:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p3, p4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    :cond_5
    iget p3, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->coverPaddingLeftRightInner:I

    iget p4, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->coverPaddingLeftRightOuter:I

    invoke-virtual {p2, p3, v0, p4, p1}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_4

    :cond_6
    if-eqz p3, :cond_8

    .line 193
    sget-boolean p3, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p3, :cond_7

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "adjustCoverImagePadding isLeftElement  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->coverPaddingLeftRightOuter:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->coverPaddingLeftRightInner:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p3, p4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    :cond_7
    iget p3, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->coverPaddingLeftRightOuter:I

    iget p4, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->coverPaddingLeftRightInner:I

    invoke-virtual {p2, p3, v0, p4, p1}, Landroid/view/View;->setPadding(IIII)V

    :cond_8
    :goto_4
    return-void
.end method

.method private initCoverImage(ILandroid/view/View;Lde/telekom/epub/business/beans/BeanCollections;Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;Z)V
    .locals 3

    .line 375
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->collectionsOrder:Lde/telekom/epub/utils/OrderBy;

    invoke-virtual {p3, p1}, Lde/telekom/epub/business/beans/BeanCollections;->getDeliverablesStacked(Lde/telekom/epub/utils/OrderBy;)Ljava/util/List;

    move-result-object p1

    .line 376
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    .line 377
    sget-boolean p3, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p3, :cond_0

    const-class p3, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;

    invoke-virtual {p3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p3

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "itemsCount="

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-static {p3, p5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 p3, 0x0

    const/4 p5, 0x0

    if-lez p2, :cond_1

    .line 380
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanDeliverable;

    goto :goto_0

    :cond_1
    move-object v0, p5

    .line 382
    :goto_0
    iget-object v1, p4, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->coverStackFirst:Lde/telekom/epub/ui/views/GridCoverImageView;

    const/4 v2, 0x1

    invoke-direct {p0, v2, v0, v1}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->initStackedCoverElement(ZLde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/views/GridCoverImageView;)V

    if-le p2, v2, :cond_2

    .line 403
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanDeliverable;

    goto :goto_1

    :cond_2
    move-object v0, p5

    .line 405
    :goto_1
    iget-object v1, p4, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->coverStackSecond:Lde/telekom/epub/ui/views/GridCoverImageView;

    invoke-direct {p0, p3, v0, v1}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->initStackedCoverElement(ZLde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/views/GridCoverImageView;)V

    const/4 v0, 0x2

    if-le p2, v0, :cond_3

    .line 409
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanDeliverable;

    goto :goto_2

    :cond_3
    move-object v0, p5

    .line 411
    :goto_2
    iget-object v1, p4, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->coverStackThird:Lde/telekom/epub/ui/views/GridCoverImageView;

    invoke-direct {p0, p3, v0, v1}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->initStackedCoverElement(ZLde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/views/GridCoverImageView;)V

    const/4 v0, 0x3

    if-le p2, v0, :cond_4

    .line 415
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object p5, p1

    check-cast p5, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 417
    :cond_4
    iget-object p1, p4, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->coverStackFourth:Lde/telekom/epub/ui/views/GridCoverImageView;

    invoke-direct {p0, p3, p5, p1}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->initStackedCoverElement(ZLde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/views/GridCoverImageView;)V

    return-void
.end method

.method private initDynamicCoverPaddings()V
    .locals 2

    .line 150
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060058

    .line 151
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->coverPaddingBottom:I

    const v1, 0x7f06005a

    .line 152
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->coverPaddingTop:I

    const v1, 0x7f060059

    .line 153
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->coverPaddingTopFirstLine:I

    const v1, 0x7f06006e

    .line 154
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->coverPaddingLeftRightInner:I

    const v1, 0x7f060070

    .line 155
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->coverPaddingLeftRightOuter:I

    return-void
.end method

.method private initStackedCoverElement(ZLde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/views/GridCoverImageView;)V
    .locals 12

    .line 431
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    const-class v0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "initStackedCoverElement("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p2, :cond_4

    .line 436
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    .line 437
    sget-object v5, Lde/telekom/epub/business/types/PublishingType;->EXTRACT:Lde/telekom/epub/business/types/PublishingType;

    if-ne v3, v5, :cond_1

    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isOfflineEdata()Z

    move-result v5

    if-eqz v5, :cond_1

    const/4 v5, 0x0

    goto :goto_0

    :cond_1
    const/4 v5, 0x1

    .line 440
    :goto_0
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isDefaultCover()Z

    move-result v6

    if-nez v6, :cond_2

    .line 441
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getScaledcoverUrl()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2

    .line 443
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFrontcoverUrl()Ljava/lang/String;

    move-result-object v1

    .line 446
    :cond_2
    iget v6, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->ordinaryCoverOutlineColor:I

    if-ne v6, v0, :cond_3

    .line 447
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v6, 0x7f05006a

    invoke-virtual {v0, v6}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->ordinaryCoverOutlineColor:I

    .line 449
    :cond_3
    iget v0, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->ordinaryCoverOutlineColor:I

    invoke-virtual {p3, v0}, Lde/telekom/epub/ui/views/GridCoverImageView;->setOutlineColor(I)V

    .line 450
    invoke-virtual {p3, v4}, Lde/telekom/epub/ui/views/GridCoverImageView;->setEmptyCollectionItem(Z)V

    move-object v6, v3

    move v11, v5

    move-object v5, v1

    goto :goto_1

    .line 452
    :cond_4
    invoke-virtual {p3, v2}, Lde/telekom/epub/ui/views/GridCoverImageView;->setEmptyCollectionItem(Z)V

    .line 453
    iget v3, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->emptyCoverOutlineColor:I

    if-ne v3, v0, :cond_5

    .line 454
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f05005f

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->emptyCoverOutlineColor:I

    .line 456
    :cond_5
    iget v0, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->emptyCoverOutlineColor:I

    invoke-virtual {p3, v0}, Lde/telekom/epub/ui/views/GridCoverImageView;->setOutlineColor(I)V

    move-object v5, v1

    move-object v6, v5

    const/4 v11, 0x1

    :goto_1
    const/4 v7, 0x1

    const-string v0, ""

    if-eqz p1, :cond_6

    if-eqz p2, :cond_6

    .line 463
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object p1

    .line 464
    invoke-static {p2, v6}, Lde/telekom/epub/drawing/DrawingUtils;->getDefaultFirstLineText(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/types/PublishingType;)Ljava/lang/String;

    move-result-object v0

    .line 465
    invoke-static {p2, v6}, Lde/telekom/epub/drawing/DrawingUtils;->getDefaultSecondLineText(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/types/PublishingType;)Ljava/lang/String;

    move-result-object p2

    move-object v8, p1

    move-object v10, p2

    move-object v9, v0

    goto :goto_2

    :cond_6
    move-object v8, v0

    move-object v9, v8

    move-object v10, v9

    .line 474
    :goto_2
    invoke-virtual {p3, v2}, Lde/telekom/epub/ui/views/GridCoverImageView;->setIgnoreSelectMode(Z)V

    .line 475
    iget-object v4, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    move-object v3, p3

    invoke-virtual/range {v3 .. v11}, Lde/telekom/epub/ui/views/GridCoverImageView;->initialize(Lde/telekom/epub/provider/CoverImageProvider;Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method private isSelected(Lde/telekom/epub/business/beans/BeanCollections;)Z
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 364
    :goto_0
    iget-object v2, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->selectedCollections:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 365
    iget-object v2, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->selectedCollections:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanCollections;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanCollections;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCollections;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return v0
.end method


# virtual methods
.method public areAllItemsSelected()Z
    .locals 2

    .line 543
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->selectedCollections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->numberOfSelectableItems:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public deselectAllItems()V
    .locals 1

    .line 518
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->selectedCollections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 204
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->collectionsList:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 205
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    if-ltz p1, :cond_0

    .line 216
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->collectionsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 217
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->collectionsList:Ljava/util/List;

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

.method public getSelectedCollections()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCollections;",
            ">;"
        }
    .end annotation

    .line 534
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->selectedCollections:Ljava/util/List;

    return-object v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 16

    move-object/from16 v6, p0

    move/from16 v1, p1

    move-object/from16 v0, p2

    move-object/from16 v7, p3

    .line 238
    sget-boolean v2, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v2, :cond_0

    const-class v2, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getView("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 239
    :cond_0
    invoke-virtual/range {p0 .. p1}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Lde/telekom/epub/business/beans/BeanCollections;

    const/4 v9, 0x0

    if-nez v0, :cond_1

    .line 242
    iget-object v0, v6, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->inflater:Landroid/view/LayoutInflater;

    const v2, 0x7f0b004a

    invoke-virtual {v0, v2, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 243
    new-instance v2, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;

    invoke-direct {v2, v9}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;-><init>(Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$1;)V

    const v3, 0x7f0801a0

    .line 245
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, v2, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    const v3, 0x7f0801a3

    .line 247
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v3, v2, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->titleTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    const v3, 0x7f0801a1

    .line 249
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v3, v2, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->numberOfDocumentsTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    const v3, 0x7f08019c

    .line 251
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/GridCoverImageView;

    iput-object v3, v2, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->coverStackFirst:Lde/telekom/epub/ui/views/GridCoverImageView;

    const v3, 0x7f08019e

    .line 253
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/GridCoverImageView;

    iput-object v3, v2, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->coverStackSecond:Lde/telekom/epub/ui/views/GridCoverImageView;

    const v3, 0x7f08019f

    .line 255
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/GridCoverImageView;

    iput-object v3, v2, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->coverStackThird:Lde/telekom/epub/ui/views/GridCoverImageView;

    const v3, 0x7f08019d

    .line 257
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/GridCoverImageView;

    iput-object v3, v2, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->coverStackFourth:Lde/telekom/epub/ui/views/GridCoverImageView;

    const v3, 0x7f08019b

    .line 259
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/TelekomCheckBox;

    iput-object v3, v2, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->selectionCheckBox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    .line 260
    iget-object v3, v6, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->activity:Landroid/app/Activity;

    const v4, 0x7f0e02fb

    invoke-virtual {v3}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v10, 0x7f090002

    invoke-virtual {v5, v10}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v5

    invoke-static {v3, v4, v5}, Lde/telekom/epub/ui/utils/IconFontUtils;->createFontIconDrawable(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    const/4 v4, -0x1

    .line 261
    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v3, v4, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 262
    iget-object v4, v2, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->selectionCheckBox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    invoke-virtual {v4, v3}, Lde/telekom/epub/ui/views/TelekomCheckBox;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 263
    invoke-virtual {v0, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 265
    :cond_1
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;

    :goto_0
    move-object v10, v0

    move-object v11, v2

    .line 268
    move-object v0, v7

    check-cast v0, Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->getNumberOfVerticalElements()I

    move-result v2

    .line 269
    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->getNumberOfHorizontalElements()I

    move-result v0

    .line 268
    invoke-direct {v6, v1, v10, v2, v0}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->adjustCoverImagePadding(ILandroid/view/View;II)V

    const-string v0, ""

    if-eqz v8, :cond_9

    .line 275
    iget-wide v2, v6, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->pkDeliverable:J

    const-wide/16 v4, -0x1

    cmp-long v0, v2, v4

    if-eqz v0, :cond_3

    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v2

    iget-wide v4, v6, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->pkDeliverable:J

    invoke-virtual {v0, v2, v3, v4, v5}, Lde/telekom/epub/persistence/db/DbHelper;->isDeliverableAlreadyInCollection(JJ)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanCollections;->isCollectionAsterix()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 276
    :cond_2
    iget-object v0, v11, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->titleTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    const v2, -0x777778

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextColor(I)V

    .line 280
    :cond_3
    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanCollections;->isCollectionOfFinishedReadings()Z

    move-result v0

    const/16 v12, 0x8

    const/4 v13, 0x0

    if-eqz v0, :cond_4

    .line 281
    iget-object v0, v6, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->collectionFinishedNameLocalized:Ljava/lang/String;

    .line 282
    iget-object v2, v11, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    const v3, 0x7f070124

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundResource(I)V

    .line 283
    iget-object v2, v11, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    invoke-virtual {v2, v13}, Landroid/view/View;->setVisibility(I)V

    :goto_1
    move-object v14, v0

    goto :goto_2

    .line 284
    :cond_4
    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanCollections;->isFamilyCollection()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 285
    iget-object v0, v6, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lde/telekom/epub/business/beans/BeanCollections;->getCollectionNameOfFamily(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 286
    iget-object v2, v11, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    const v3, 0x7f0700e0

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundResource(I)V

    .line 287
    iget-object v2, v11, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    invoke-virtual {v2, v13}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 289
    :cond_5
    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanCollections;->getName()Ljava/lang/String;

    move-result-object v0

    .line 290
    iget-object v2, v11, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    invoke-virtual {v2, v12}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 292
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanCollections;->getItemCount()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object v2, v10

    move-object v3, v8

    move-object v4, v11

    .line 293
    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->initCoverImage(ILandroid/view/View;Lde/telekom/epub/business/beans/BeanCollections;Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;Z)V

    .line 294
    iget-object v0, v6, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->isSelectionMode()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 295
    iget-object v0, v11, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->selectionCheckBox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    invoke-virtual {v0, v9}, Lde/telekom/epub/ui/views/TelekomCheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 296
    invoke-direct {v6, v8}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->isSelected(Lde/telekom/epub/business/beans/BeanCollections;)Z

    move-result v0

    .line 297
    iget-object v1, v11, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->selectionCheckBox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/TelekomCheckBox;->setChecked(Z)V

    .line 298
    iget-object v0, v11, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->selectionCheckBox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    invoke-virtual {v0, v8}, Lde/telekom/epub/ui/views/TelekomCheckBox;->setTag(Ljava/lang/Object;)V

    .line 299
    iget-object v0, v6, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    invoke-virtual {v0, v10, v8}, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->disableViewForSelection(Landroid/view/View;Lde/telekom/epub/business/beans/BeanCollections;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 301
    iget-object v0, v11, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->selectionCheckBox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    invoke-virtual {v0, v13}, Lde/telekom/epub/ui/views/TelekomCheckBox;->setEnabled(Z)V

    .line 302
    iget-object v0, v11, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->selectionCheckBox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomCheckBox;->setVisibility(I)V

    goto :goto_3

    .line 304
    :cond_6
    iget-object v0, v11, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->selectionCheckBox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomCheckBox;->setEnabled(Z)V

    .line 305
    iget-object v0, v11, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->selectionCheckBox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    invoke-virtual {v0, v13}, Lde/telekom/epub/ui/views/TelekomCheckBox;->setVisibility(I)V

    .line 306
    iget-object v0, v11, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->selectionCheckBox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    new-instance v1, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$CheckedChangeListener;

    invoke-direct {v1, v6, v7}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$CheckedChangeListener;-><init>(Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;Landroid/view/ViewGroup;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomCheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    goto :goto_3

    :cond_7
    const/high16 v0, 0x3f800000    # 1.0f

    .line 309
    invoke-static {v10, v0}, Lde/telekom/epub/utils/Utils;->setAlpha(Landroid/view/View;F)V

    .line 310
    iget-object v0, v11, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->selectionCheckBox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    invoke-virtual {v0, v12}, Lde/telekom/epub/ui/views/TelekomCheckBox;->setVisibility(I)V

    .line 313
    :goto_3
    iget-object v0, v6, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->isPickMode()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanCollections;->isFamilyCollection()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 314
    invoke-static {v10}, Lde/telekom/epub/utils/Utils;->setAlphaForDisabledItems(Landroid/view/View;)V

    .line 317
    :cond_8
    new-instance v0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$1;

    invoke-direct {v0, v6, v7, v8, v11}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$1;-><init>(Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;Landroid/view/ViewGroup;Lde/telekom/epub/business/beans/BeanCollections;Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;)V

    invoke-virtual {v10, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object v0, v14

    goto :goto_4

    :cond_9
    move-object v15, v0

    .line 344
    :goto_4
    iget-object v1, v11, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->titleTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 345
    iget-object v0, v11, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;->numberOfDocumentsTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, v15}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    return-object v10
.end method

.method public selectAllItems(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCollections;",
            ">;)V"
        }
    .end annotation

    .line 510
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->selectedCollections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 511
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->selectedCollections:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public setNumberOfSelectableItems(I)V
    .locals 0

    .line 547
    iput p1, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->numberOfSelectableItems:I

    return-void
.end method

.method public setOnCheckboxesChangeListener(Lde/telekom/epub/ui/adapter/CollectionsListAdapter$OnCheckboxesChangeListener;)V
    .locals 0

    .line 527
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->onCheckboxesChangeListener:Lde/telekom/epub/ui/adapter/CollectionsListAdapter$OnCheckboxesChangeListener;

    return-void
.end method

.method public setPkDeliverable(J)V
    .locals 0

    .line 498
    iput-wide p1, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->pkDeliverable:J

    return-void
.end method

.method public updateContentList(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCollections;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 488
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 491
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefSortingOptionCollectionContent()Lde/telekom/epub/utils/OrderBy;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->collectionsOrder:Lde/telekom/epub/utils/OrderBy;

    .line 492
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->collectionsList:Ljava/util/List;

    .line 493
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;->notifyDataSetChanged()V

    return-void
.end method
