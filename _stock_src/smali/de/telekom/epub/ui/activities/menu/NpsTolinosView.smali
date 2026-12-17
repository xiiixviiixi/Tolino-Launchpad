.class public final Lde/telekom/epub/ui/activities/menu/NpsTolinosView;
.super Lde/telekom/epub/ui/activities/menu/NpsBaseView;
.source "NpsTolinosView.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0010\u0008\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0005\u0018\u00002\u00020\u0001B\u0019\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0002\u0010\u0006J\u0008\u0010\u000f\u001a\u00020\u0010H\u0002J\u0008\u0010\u0011\u001a\u00020\u0010H\u0002J\u0018\u0010\u0012\u001a\u00020\u00102\u0006\u0010\u0013\u001a\u00020\u000c2\u0006\u0010\u0014\u001a\u00020\tH\u0002R\u0014\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0015"
    }
    d2 = {
        "Lde/telekom/epub/ui/activities/menu/NpsTolinosView;",
        "Lde/telekom/epub/ui/activities/menu/NpsBaseView;",
        "context",
        "Landroid/content/Context;",
        "attrs",
        "Landroid/util/AttributeSet;",
        "(Landroid/content/Context;Landroid/util/AttributeSet;)V",
        "imgEmptyFacesIDs",
        "",
        "",
        "imgFaces",
        "",
        "Landroid/widget/ImageView;",
        "imgFullFacesIDs",
        "imgViewIDs",
        "initViews",
        "",
        "resetFaces",
        "setImage",
        "imgView",
        "chosenVal",
        "ePub_V200_eInk_api19Release"
    }
    k = 0x1
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# instance fields
.field private final imgEmptyFacesIDs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final imgFaces:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/ImageView;",
            ">;"
        }
    .end annotation
.end field

.field private final imgFullFacesIDs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final imgViewIDs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 8

    .line 9
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/menu/NpsBaseView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x6

    new-array v0, p2, [Ljava/lang/Integer;

    const v1, 0x7f080390

    .line 12
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const v1, 0x7f080391

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const v1, 0x7f080392

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v4, 0x2

    aput-object v1, v0, v4

    const v1, 0x7f080393

    .line 13
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v5, 0x3

    aput-object v1, v0, v5

    const v1, 0x7f080394

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v6, 0x4

    aput-object v1, v0, v6

    const v1, 0x7f080395

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v7, 0x5

    aput-object v1, v0, v7

    .line 11
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->imgViewIDs:Ljava/util/List;

    new-array v0, p2, [Ljava/lang/Integer;

    const v1, 0x7f070130

    .line 16
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v2

    const v1, 0x7f070132

    .line 17
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v3

    const v1, 0x7f070134

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v4

    const v1, 0x7f070136

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v5

    const v1, 0x7f070138

    .line 18
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v6

    const v1, 0x7f07013a

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v7

    .line 15
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->imgFullFacesIDs:Ljava/util/List;

    new-array p2, p2, [Ljava/lang/Integer;

    const v0, 0x7f07012f

    .line 21
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p2, v2

    const v0, 0x7f070131

    .line 22
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p2, v3

    const v0, 0x7f070133

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p2, v4

    const v0, 0x7f070135

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p2, v5

    const v0, 0x7f070137

    .line 23
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p2, v6

    const v0, 0x7f070139

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p2, v7

    .line 20
    invoke-static {p2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->imgEmptyFacesIDs:Ljava/util/List;

    .line 25
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    check-cast p2, Ljava/util/List;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->imgFaces:Ljava/util/List;

    const-string p2, "6tolino"

    .line 28
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->setNpsType(Ljava/lang/String;)V

    .line 29
    move-object p2, p0

    check-cast p2, Landroid/view/ViewGroup;

    const v0, 0x7f0b00f3

    invoke-static {p1, v0, p2}, Landroid/widget/LinearLayout;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 30
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->initViews()V

    return-void
.end method

.method private final initViews()V
    .locals 6

    .line 34
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->imgViewIDs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    add-int/lit8 v2, v1, 0x1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    .line 35
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    .line 36
    iget-object v4, p0, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->imgFaces:Ljava/util/List;

    const-string v5, "imgFace"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 37
    invoke-direct {p0, v3, v1}, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->setImage(Landroid/widget/ImageView;I)V

    move v1, v2

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static synthetic lambda$JJ1HHtPifI2OKs5pGoPYDfSy5xM(Lde/telekom/epub/ui/activities/menu/NpsTolinosView;ILandroid/widget/ImageView;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->setImage$lambda-0(Lde/telekom/epub/ui/activities/menu/NpsTolinosView;ILandroid/widget/ImageView;Landroid/view/View;)V

    return-void
.end method

.method private final resetFaces()V
    .locals 5

    .line 59
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->getNO_CHOICE$ePub_V200_eInk_api19Release()I

    move-result v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->setNpsRatingVal$ePub_V200_eInk_api19Release(I)V

    .line 60
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->imgFaces:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    add-int/lit8 v2, v1, 0x1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    .line 61
    iget-object v4, p0, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->imgEmptyFacesIDs:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    move v1, v2

    goto :goto_0

    :cond_0
    return-void
.end method

.method private final setImage(Landroid/widget/ImageView;I)V
    .locals 1

    .line 42
    new-instance v0, Lde/telekom/epub/ui/activities/menu/-$$Lambda$NpsTolinosView$JJ1HHtPifI2OKs5pGoPYDfSy5xM;

    invoke-direct {v0, p0, p2, p1}, Lde/telekom/epub/ui/activities/menu/-$$Lambda$NpsTolinosView$JJ1HHtPifI2OKs5pGoPYDfSy5xM;-><init>(Lde/telekom/epub/ui/activities/menu/NpsTolinosView;ILandroid/widget/ImageView;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static final setImage$lambda-0(Lde/telekom/epub/ui/activities/menu/NpsTolinosView;ILandroid/widget/ImageView;Landroid/view/View;)V
    .locals 2

    const-string/jumbo p3, "this$0"

    invoke-static {p0, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "$imgView"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 43
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->getNpsRatingVal()I

    move-result p3

    add-int/lit8 v0, p1, 0x1

    const/4 v1, 0x0

    if-eq p3, v0, :cond_1

    .line 44
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->resetFaces()V

    .line 45
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->setNpsRatingVal$ePub_V200_eInk_api19Release(I)V

    .line 46
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->getPrevRatingVal()I

    move-result p3

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->getNO_CHOICE$ePub_V200_eInk_api19Release()I

    move-result v0

    if-ne p3, v0, :cond_0

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->isRatingValid()Z

    move-result p3

    if-eqz p3, :cond_0

    const/4 p3, 0x1

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    .line 47
    :goto_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->isRatingValid()Z

    move-result v0

    invoke-virtual {p0, p3, v0}, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->onChoiceMade(ZZ)V

    .line 48
    iget-object p3, p0, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->imgFullFacesIDs:Ljava/util/List;

    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 49
    sget-object p1, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->getNpsRatingVal()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string p3, "nps -> choosing rating: "

    invoke-static {p3, p2}, Lkotlin/jvm/internal/Intrinsics;->stringPlus(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    new-array p3, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p2, p3}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1

    .line 51
    :cond_1
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->resetFaces()V

    .line 52
    invoke-virtual {p0, v1, v1}, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->onChoiceMade(ZZ)V

    .line 54
    :goto_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->getNpsRatingVal()I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->setPrevRatingVal$ePub_V200_eInk_api19Release(I)V

    return-void
.end method


# virtual methods
.method public _$_clearFindViewByIdCache()V
    .locals 0

    return-void
.end method
