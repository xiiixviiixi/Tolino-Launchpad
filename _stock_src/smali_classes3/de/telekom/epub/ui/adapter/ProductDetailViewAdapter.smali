.class public Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;
.super Landroid/widget/BaseAdapter;
.source "ProductDetailViewAdapter.java"

# interfaces
.implements Landroid/widget/ListAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;,
        Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$StartReaderButtonClickListener;,
        Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$BuyButtonClickListener;
    }
.end annotation


# instance fields
.field private activity:Landroid/app/Activity;

.field private compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

.field private contentList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation
.end field

.field private controller:Lde/telekom/epub/ui/controller/ControllerProductDetailView;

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

.field private isSkoti:Z

.field private skotiPresenter:Lde/telekom/epub/skoti/library/SkotiPresenter;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/util/List;Lde/telekom/epub/ui/controller/ControllerProductDetailView;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;",
            "Lde/telekom/epub/ui/controller/ControllerProductDetailView;",
            ")V"
        }
    .end annotation

    .line 136
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 v0, 0x0

    .line 131
    iput-boolean v0, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->isSkoti:Z

    if-nez p2, :cond_0

    .line 138
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 140
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->activity:Landroid/app/Activity;

    .line 141
    iput-object p2, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->contentList:Ljava/util/List;

    .line 142
    iput-object p3, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerProductDetailView;

    const-string p2, "layout_inflater"

    .line 143
    invoke-virtual {p1, p2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    iput-object p1, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 144
    new-instance p1, Lde/telekom/epub/provider/CoverImageProvider;

    invoke-direct {p1}, Lde/telekom/epub/provider/CoverImageProvider;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;)Lde/telekom/epub/ui/controller/ControllerProductDetailView;
    .locals 0

    .line 46
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerProductDetailView;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;)Z
    .locals 0

    .line 46
    iget-boolean p0, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->isSkoti:Z

    return p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;)Lde/telekom/epub/skoti/library/SkotiPresenter;
    .locals 0

    .line 46
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->skotiPresenter:Lde/telekom/epub/skoti/library/SkotiPresenter;

    return-object p0
.end method

.method static synthetic access$202(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;Lde/telekom/epub/skoti/library/SkotiPresenter;)Lde/telekom/epub/skoti/library/SkotiPresenter;
    .locals 0

    .line 46
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->skotiPresenter:Lde/telekom/epub/skoti/library/SkotiPresenter;

    return-object p1
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;)Landroid/app/Activity;
    .locals 0

    .line 46
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method private addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 614
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 615
    :cond_0
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 617
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0, p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method

.method private handlePreviewDownload(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;)V
    .locals 1

    .line 388
    iget-object p2, p2, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->savePreviewButton:Landroid/widget/Button;

    .line 389
    invoke-direct {p0, p2, p1}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->refreshSampleButtonVisibility(Landroid/widget/Button;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 390
    new-instance v0, Lde/telekom/epub/ui/adapter/-$$Lambda$ProductDetailViewAdapter$illPMpJO5JalWArj7KjvPpslk9k;

    invoke-direct {v0, p0, p1, p2}, Lde/telekom/epub/ui/adapter/-$$Lambda$ProductDetailViewAdapter$illPMpJO5JalWArj7KjvPpslk9k;-><init>(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/widget/Button;)V

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initButtons(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;Lde/telekom/epub/business/beans/BeanDeliverable;ZLde/telekom/epub/business/types/PublishingType;Z)V
    .locals 4

    const/16 v0, 0x8

    if-eqz p2, :cond_6

    if-eqz p5, :cond_0

    goto/16 :goto_3

    .line 535
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result p5

    if-eqz p5, :cond_1

    if-eqz p3, :cond_1

    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContent()Z

    move-result p5

    if-nez p5, :cond_2

    .line 536
    :cond_1
    iget-object p5, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->resetReadingPosButton:Landroid/widget/Button;

    invoke-virtual {p5, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 539
    :cond_2
    sget-object p5, Lde/telekom/epub/business/types/PublishingType;->EXTRACT:Lde/telekom/epub/business/types/PublishingType;

    const v1, 0x7f0e03e7

    const v2, 0x7f0e03e9

    const/4 v3, 0x0

    if-ne p4, p5, :cond_4

    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isOfflineEdata()Z

    move-result p4

    if-eqz p4, :cond_4

    .line 540
    iget-object p4, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->firstChoiceButton:Landroid/widget/Button;

    iget-object p5, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->activity:Landroid/app/Activity;

    const v0, 0x7f0e00bd

    invoke-virtual {p5, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 541
    iget-object p4, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->firstChoiceButton:Landroid/widget/Button;

    new-instance p5, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$BuyButtonClickListener;

    invoke-direct {p5, p0, p2}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$BuyButtonClickListener;-><init>(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    invoke-virtual {p4, p5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-eqz p3, :cond_3

    .line 543
    iget-object p3, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->normalButton:Landroid/widget/Button;

    iget-object p4, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->activity:Landroid/app/Activity;

    .line 544
    invoke-virtual {p4, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p4

    .line 543
    invoke-virtual {p3, p4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 546
    :cond_3
    iget-object p3, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->normalButton:Landroid/widget/Button;

    iget-object p4, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {p4, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 548
    :goto_0
    iget-object p3, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->normalButton:Landroid/widget/Button;

    new-instance p4, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$StartReaderButtonClickListener;

    invoke-direct {p4, p0, p2}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$StartReaderButtonClickListener;-><init>(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    invoke-virtual {p3, p4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 550
    iget-object p2, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->firstChoiceButton:Landroid/widget/Button;

    invoke-virtual {p2, v3}, Landroid/widget/Button;->setVisibility(I)V

    .line 551
    iget-object p2, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->normalButton:Landroid/widget/Button;

    invoke-virtual {p2, v3}, Landroid/widget/Button;->setVisibility(I)V

    .line 552
    iget-object p1, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->buttonGap:Landroid/view/View;

    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2

    :cond_4
    if-eqz p3, :cond_5

    .line 555
    iget-object p3, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->firstChoiceButton:Landroid/widget/Button;

    iget-object p4, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->activity:Landroid/app/Activity;

    .line 556
    invoke-virtual {p4, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p4

    .line 555
    invoke-virtual {p3, p4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 558
    :cond_5
    iget-object p3, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->firstChoiceButton:Landroid/widget/Button;

    iget-object p4, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->activity:Landroid/app/Activity;

    .line 559
    invoke-virtual {p4, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p4

    .line 558
    invoke-virtual {p3, p4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 561
    :goto_1
    iget-object p3, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->firstChoiceButton:Landroid/widget/Button;

    new-instance p4, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$StartReaderButtonClickListener;

    invoke-direct {p4, p0, p2}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$StartReaderButtonClickListener;-><init>(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    invoke-virtual {p3, p4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 563
    iget-object p2, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->firstChoiceButton:Landroid/widget/Button;

    invoke-virtual {p2, v3}, Landroid/widget/Button;->setVisibility(I)V

    .line 564
    iget-object p2, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->normalButton:Landroid/widget/Button;

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 565
    iget-object p1, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->buttonGap:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_2
    return-void

    .line 529
    :cond_6
    :goto_3
    iget-object p2, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->firstChoiceButton:Landroid/widget/Button;

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 530
    iget-object p2, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->normalButton:Landroid/widget/Button;

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 531
    iget-object p2, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->buttonGap:Landroid/view/View;

    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 532
    iget-object p1, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->resetReadingPosButton:Landroid/widget/Button;

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    return-void
.end method

.method private initLoanViews(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;J)Z
    .locals 8

    const/4 v0, 0x1

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    cmp-long v4, p2, v1

    if-lez v4, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    const/16 v5, 0x8

    if-eqz v4, :cond_4

    .line 481
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long v6, p2, v6

    cmp-long v4, v6, v1

    if-gtz v4, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 487
    iget-object v2, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->activity:Landroid/app/Activity;

    const v4, 0x7f0e03ef

    invoke-virtual {v2, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    .line 489
    :cond_2
    iget-object v1, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->activity:Landroid/app/Activity;

    const v2, 0x7f0e03ee

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 490
    iget-object v1, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->activity:Landroid/app/Activity;

    invoke-static {v1, p2, p3, v3}, Lde/telekom/epub/utils/Utils;->getRemainingLoanTimeString(Landroid/content/Context;JZ)Ljava/lang/String;

    move-result-object v1

    .line 492
    :goto_2
    iget-object v4, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->loanExpirationDateKey:Landroid/widget/TextView;

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 494
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->activity:Landroid/app/Activity;

    const v6, 0x7f0e03ed

    invoke-virtual {v4, v6}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p2, p3}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object v4

    .line 495
    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ",\n"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->activity:Landroid/app/Activity;

    const v6, 0x7f0e009c

    invoke-virtual {v4, v6}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p2, p3}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 496
    iget-object p3, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->loanExpirationDateValue:Landroid/widget/TextView;

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 497
    iget-object p2, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->loanExpirationDateKey:Landroid/widget/TextView;

    invoke-virtual {p2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 498
    iget-object p2, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->loanExpirationDateValue:Landroid/widget/TextView;

    invoke-virtual {p2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    if-eqz v1, :cond_3

    .line 501
    iget-object p2, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->loanExpiresInValue:Landroid/widget/TextView;

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 502
    iget-object p2, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->loanExpiresInKey:Landroid/widget/TextView;

    invoke-virtual {p2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 503
    iget-object p1, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->loanExpiresInValue:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_3

    .line 505
    :cond_3
    iget-object p2, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->loanExpiresInKey:Landroid/widget/TextView;

    invoke-virtual {p2, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 506
    iget-object p1, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->loanExpiresInValue:Landroid/widget/TextView;

    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_3
    move v3, v0

    goto :goto_4

    .line 509
    :cond_4
    iget-object p2, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->loanExpiresInKey:Landroid/widget/TextView;

    invoke-virtual {p2, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 510
    iget-object p2, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->loanExpiresInValue:Landroid/widget/TextView;

    invoke-virtual {p2, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 511
    iget-object p2, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->loanExpirationDateKey:Landroid/widget/TextView;

    invoke-virtual {p2, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 512
    iget-object p1, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->loanExpirationDateValue:Landroid/widget/TextView;

    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_4
    return v3
.end method

.method private initReadingProgressArea(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;Lde/telekom/epub/business/beans/BeanDeliverable;)Z
    .locals 7

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_2

    .line 572
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLastReadDate()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-eqz v6, :cond_2

    .line 574
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPageCount()I

    move-result v2

    .line 575
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getCurrentDisplayedPageNumber()I

    move-result v3

    if-lez v2, :cond_0

    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    if-eqz v4, :cond_1

    .line 578
    iget-object p2, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p2, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 579
    iget-object p2, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p2, v2}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 580
    iget-object p2, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p2, v3}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 581
    iget-object p2, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->readingProgressText:Landroid/widget/TextView;

    iget-object v4, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->activity:Landroid/app/Activity;

    const v5, 0x7f0e03f3

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    .line 582
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v6, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v6, v0

    .line 581
    invoke-virtual {v4, v5, v6}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 585
    :cond_1
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getProgress()F

    move-result p2

    const/high16 v2, 0x447a0000    # 1000.0f

    mul-float p2, p2, v2

    float-to-double v2, p2

    .line 587
    iget-object p2, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p2, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 588
    iget-object p2, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    const/16 v4, 0x3e8

    invoke-virtual {p2, v4}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 589
    iget-object p2, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int v3, v2

    invoke-virtual {p2, v3}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 590
    iget-object p2, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->readingProgressText:Landroid/widget/TextView;

    const/4 v2, 0x4

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 592
    :goto_1
    iget-object p1, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->readingProgressContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_2

    .line 595
    :cond_2
    iget-object p1, p1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->readingProgressContainer:Landroid/widget/LinearLayout;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v0, 0x0

    :goto_2
    return v0
.end method

.method static synthetic lambda$null$1(Landroid/widget/Button;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/16 v0, 0x8

    .line 393
    invoke-virtual {p0, v0}, Landroid/widget/Button;->setVisibility(I)V

    return-void
.end method

.method private refreshSampleButtonVisibility(Landroid/widget/Button;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    .line 399
    invoke-static {p2}, Lde/telekom/epub/ui/activities/BaseActivity;->isSampleUploadable(Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    const/16 p2, 0x8

    :goto_0
    invoke-virtual {p1, p2}, Landroid/widget/Button;->setVisibility(I)V

    return-void
.end method

.method private setSharingView(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;)V
    .locals 6

    .line 418
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isFlaggedFamilyShareable()Z

    move-result v0

    const/16 v1, 0x8

    if-nez v0, :cond_0

    .line 419
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentSourceTypes()Ljava/util/List;

    move-result-object v0

    sget-object v2, Lde/telekom/epub/business/types/ContentSourceType;->FAMILY_SHARED:Lde/telekom/epub/business/types/ContentSourceType;

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 420
    iget-object p1, p2, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->sharingLayout:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    goto/16 :goto_3

    .line 422
    :cond_0
    iget-object v0, p2, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->sharingLayout:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 425
    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharing;->isShareable(Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 426
    iget-object v0, p2, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->sharingButton:Landroid/widget/Button;

    new-instance v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$2;

    invoke-direct {v3, p0, p1}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$2;-><init>(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 432
    iget-object v0, p2, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->sharingButton:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_0

    .line 434
    :cond_1
    iget-object v0, p2, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->sharingButton:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 437
    :goto_0
    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharing;->isUnShareable(Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 440
    iget-object v3, p2, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->unSharingButton:Landroid/widget/Button;

    new-instance v4, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$3;

    invoke-direct {v4, p0, p1}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$3;-><init>(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 446
    iget-object v3, p2, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->unSharingButton:Landroid/widget/Button;

    invoke-virtual {v3, v2}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_1

    .line 448
    :cond_2
    iget-object v3, p2, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->unSharingButton:Landroid/widget/Button;

    invoke-virtual {v3, v1}, Landroid/widget/Button;->setVisibility(I)V

    :goto_1
    const/4 v3, 0x1

    if-eqz v0, :cond_5

    .line 452
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFamilyShareRelation()Ljava/util/List;

    move-result-object p1

    .line 453
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 454
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/business/models/familysharing/MemberData;

    .line 455
    iget-object v5, v4, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 456
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    sub-int/2addr v5, v3

    invoke-interface {p1, v4}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v4

    if-eq v5, v4, :cond_3

    const-string v4, "\n"

    .line 457
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 460
    :cond_4
    iget-object p1, p2, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->sharing:Landroid/widget/TextView;

    iget-object v1, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->activity:Landroid/app/Activity;

    const v3, 0x7f0e03fb

    invoke-virtual {v1, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 461
    iget-object p1, p2, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->sharingWithTextView:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 462
    iget-object p1, p2, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->sharingWithTextLayout:Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_3

    .line 464
    :cond_5
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentSourceTypes()Ljava/util/List;

    move-result-object v0

    sget-object v4, Lde/telekom/epub/business/types/ContentSourceType;->FAMILY_SHARED:Lde/telekom/epub/business/types/ContentSourceType;

    invoke-interface {v0, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 465
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFamilyShareRelation()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 466
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ne v0, v3, :cond_7

    .line 467
    iget-object v0, p2, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->sharing:Landroid/widget/TextView;

    iget-object v1, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->activity:Landroid/app/Activity;

    const v3, 0x7f0e03f5

    invoke-virtual {v1, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 468
    iget-object v0, p2, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->sharingWithTextView:Landroid/widget/TextView;

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/models/familysharing/MemberData;

    iget-object p1, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 469
    iget-object p1, p2, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->sharingWithTextLayout:Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_3

    .line 472
    :cond_6
    iget-object p1, p2, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->sharingWithTextLayout:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_7
    :goto_3
    return-void
.end method

.method private setabstractView(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;)V
    .locals 2

    .line 403
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAbstract()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAbstract()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 404
    iget-object v0, p2, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->abstractText:Landroid/widget/TextView;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAbstract()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/utils/Utils;->renderHtmlText(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 405
    iget-object v0, p2, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->abstractLayout:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 406
    iget-object p2, p2, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->abstractLayout:Landroid/view/View;

    new-instance v0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$1;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$1;-><init>(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 413
    :cond_0
    iget-object p1, p2, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->abstractLayout:Landroid/view/View;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method


# virtual methods
.method public cleanUp()V
    .locals 3

    .line 152
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->skotiPresenter:Lde/telekom/epub/skoti/library/SkotiPresenter;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v2, "skoti -> Dispose of skotiPresenter"

    .line 153
    invoke-static {v2, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 154
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->skotiPresenter:Lde/telekom/epub/skoti/library/SkotiPresenter;

    invoke-virtual {v0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->disposeAll()V

    .line 155
    iput-object v1, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->skotiPresenter:Lde/telekom/epub/skoti/library/SkotiPresenter;

    .line 157
    :cond_0
    iput-object v1, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->contentList:Ljava/util/List;

    .line 158
    iput-object v1, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 159
    iput-object v1, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    .line 160
    iput-object v1, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerProductDetailView;

    .line 161
    iput-object v1, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->activity:Landroid/app/Activity;

    .line 162
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->disposeAll()V

    return-void
.end method

.method public disposeAll()V
    .locals 1

    .line 621
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 622
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V

    :cond_0
    return-void
.end method

.method public getCount()I
    .locals 1

    .line 172
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->contentList:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 173
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 184
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->getCount()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 185
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->contentList:Ljava/util/List;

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

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 26

    move-object/from16 v6, p0

    .line 206
    invoke-virtual/range {p0 .. p1}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lde/telekom/epub/business/beans/BeanDeliverable;

    const/4 v0, 0x0

    if-nez p2, :cond_0

    .line 209
    iget-object v1, v6, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->inflater:Landroid/view/LayoutInflater;

    const v3, 0x7f0b00fb

    invoke-virtual {v1, v3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 210
    new-instance v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;

    invoke-direct {v3, v0}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;-><init>(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$1;)V

    const v4, 0x7f080498

    .line 211
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/ui/views/GridCoverImageView;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    const v4, 0x7f080496

    .line 212
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->authorText:Landroid/widget/TextView;

    const v4, 0x7f0804b0

    .line 213
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->titleText:Landroid/widget/TextView;

    const v4, 0x7f080490

    .line 214
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->sharing:Landroid/widget/TextView;

    const v4, 0x7f080488

    .line 215
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->abstractView:Landroid/widget/TextView;

    const v4, 0x7f08048c

    .line 216
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->details:Landroid/widget/TextView;

    const v4, 0x7f080492

    .line 217
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->sharingWithTextLayout:Landroid/view/View;

    const v4, 0x7f08048f

    .line 218
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->sharingLayout:Landroid/view/View;

    const v4, 0x7f080491

    .line 219
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->sharingWithTextView:Landroid/widget/TextView;

    const v4, 0x7f080487

    .line 220
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->abstractLayout:Landroid/view/View;

    const v4, 0x7f08048a

    .line 221
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->abstractText:Landroid/widget/TextView;

    const v4, 0x7f08049d

    .line 222
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->formatText:Landroid/widget/TextView;

    const v4, 0x7f0804ab

    .line 223
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TableRow;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->sizeArea:Landroid/widget/TableRow;

    const v4, 0x7f0804ad

    .line 224
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->sizeText:Landroid/widget/TextView;

    const v4, 0x7f0804a3

    .line 225
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->readDateTextKey:Landroid/widget/TextView;

    const v4, 0x7f0804a4

    .line 227
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->readDateTextValue:Landroid/widget/TextView;

    const v4, 0x7f0804af

    .line 228
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->sourcesTextValue:Landroid/widget/TextView;

    const v4, 0x7f0804a2

    .line 229
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->normalButton:Landroid/widget/Button;

    const v4, 0x7f08049b

    .line 231
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->firstChoiceButton:Landroid/widget/Button;

    const v4, 0x7f0804a8

    .line 232
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->resetReadingPosButton:Landroid/widget/Button;

    const v4, 0x7f08048e

    .line 233
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->sharingButton:Landroid/widget/Button;

    const v4, 0x7f08048d

    .line 234
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->savePreviewButton:Landroid/widget/Button;

    const v4, 0x7f080493

    .line 235
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->unSharingButton:Landroid/widget/Button;

    const v4, 0x7f080497

    .line 236
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->buttonGap:Landroid/view/View;

    const v4, 0x7f0804a5

    .line 238
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ProgressBar;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    const v4, 0x7f0804a6

    .line 240
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->readingProgressContainer:Landroid/widget/LinearLayout;

    const v4, 0x7f0804a7

    .line 242
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->readingProgressText:Landroid/widget/TextView;

    const v4, 0x7f0804a9

    .line 244
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->saveLocationTextKey:Landroid/widget/TextView;

    const v4, 0x7f0804aa

    .line 246
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->saveLocationTextValue:Landroid/widget/TextView;

    const v4, 0x7f08049e

    .line 248
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->loanExpirationDateKey:Landroid/widget/TextView;

    const v4, 0x7f08049f

    .line 250
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->loanExpirationDateValue:Landroid/widget/TextView;

    const v4, 0x7f0804a0

    .line 253
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->loanExpiresInKey:Landroid/widget/TextView;

    const v4, 0x7f0804a1

    .line 255
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->loanExpiresInValue:Landroid/widget/TextView;

    const v4, 0x7f080494

    .line 256
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->asterixNameKey:Landroid/widget/TextView;

    const v4, 0x7f080495

    .line 257
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->asterixNameValue:Landroid/widget/TextView;

    const v4, 0x7f080499

    .line 258
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->encryptionInfoKey:Landroid/widget/TextView;

    const v4, 0x7f08049a

    .line 259
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v3, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->encryptionInfoValue:Landroid/widget/TextView;

    .line 260
    invoke-virtual {v1, v3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    move-object v13, v1

    move-object v1, v3

    goto :goto_0

    .line 262
    :cond_0
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;

    move-object/from16 v13, p2

    :goto_0
    const-wide/16 v3, -0x1

    const-string v5, ""

    if-eqz v2, :cond_3

    .line 279
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v3

    .line 280
    iget-object v4, v6, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerProductDetailView;

    invoke-virtual {v4, v2, v3}, Lde/telekom/epub/ui/controller/ControllerProductDetailView;->getAuthorText(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/types/PublishingType;)Ljava/lang/String;

    move-result-object v5

    .line 281
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v4

    .line 282
    iget-object v7, v6, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerProductDetailView;

    invoke-virtual {v7, v2}, Lde/telekom/epub/ui/controller/ControllerProductDetailView;->getFormatText(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;

    move-result-object v14

    .line 283
    iget-object v7, v6, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerProductDetailView;

    invoke-virtual {v7, v2}, Lde/telekom/epub/ui/controller/ControllerProductDetailView;->getSizeText(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;

    move-result-object v15

    .line 284
    iget-object v7, v6, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerProductDetailView;

    invoke-virtual {v7, v2}, Lde/telekom/epub/ui/controller/ControllerProductDetailView;->getSourcesString(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;

    move-result-object v16

    .line 285
    iget-object v7, v6, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerProductDetailView;

    invoke-virtual {v7, v2}, Lde/telekom/epub/ui/controller/ControllerProductDetailView;->getSaveLocationString(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;

    move-result-object v17

    .line 286
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLoanExpirationDate()J

    move-result-wide v18

    .line 287
    iget-object v7, v6, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerProductDetailView;

    invoke-virtual {v7, v2}, Lde/telekom/epub/ui/controller/ControllerProductDetailView;->getAsterixName(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;

    move-result-object v20

    .line 288
    iget-object v7, v6, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerProductDetailView;

    invoke-virtual {v7, v2}, Lde/telekom/epub/ui/controller/ControllerProductDetailView;->getEncryptionInfo(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;

    move-result-object v21

    .line 290
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLastReadDate()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    const v11, 0x7f0e03ea

    cmp-long v12, v7, v9

    if-eqz v12, :cond_1

    .line 292
    iget-object v9, v6, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->activity:Landroid/app/Activity;

    const v10, 0x7f0e03f2

    invoke-virtual {v9, v10}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v9

    .line 293
    iget-object v10, v6, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {v10, v11}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v7, v8}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object v7

    .line 294
    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v23, v7

    move-object/from16 v22, v9

    goto :goto_1

    .line 296
    :cond_1
    iget-object v7, v6, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->activity:Landroid/app/Activity;

    const v8, 0x7f0e03e5

    invoke-virtual {v7, v8}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 297
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPurchaseDate()J

    move-result-wide v8

    .line 298
    iget-object v10, v6, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {v10, v11}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v8, v9}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object v8

    .line 299
    invoke-interface {v8}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v8

    move-object/from16 v22, v7

    move-object/from16 v23, v8

    .line 301
    :goto_1
    iget-object v7, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    iget-object v8, v6, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v12, 0x0

    move-object v9, v2

    invoke-virtual/range {v7 .. v12}, Lde/telekom/epub/ui/views/GridCoverImageView;->initialize(Lde/telekom/epub/provider/CoverImageProvider;Lde/telekom/epub/business/beans/BeanDeliverable;ZZZ)V

    .line 303
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isLoanedDocument()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isLoanExpired()Z

    move-result v7

    if-nez v7, :cond_2

    .line 304
    iget-object v7, v6, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {v7}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f06024f

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v7

    goto :goto_2

    .line 306
    :cond_2
    iget-object v7, v6, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {v7}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f06024e

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v7

    .line 308
    :goto_2
    iget-object v8, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    invoke-virtual {v8}, Lde/telekom/epub/ui/views/GridCoverImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    iput v7, v8, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 309
    iget-object v7, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    new-instance v8, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$StartReaderButtonClickListener;

    invoke-direct {v8, v6, v2}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$StartReaderButtonClickListener;-><init>(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    invoke-virtual {v7, v8}, Lde/telekom/epub/ui/views/GridCoverImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 310
    iget-object v7, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->resetReadingPosButton:Landroid/widget/Button;

    new-instance v8, Lde/telekom/epub/ui/adapter/-$$Lambda$ProductDetailViewAdapter$DLBLQZwvpQkyZUPReogRgnVRwWY;

    invoke-direct {v8, v6, v2, v1}, Lde/telekom/epub/ui/adapter/-$$Lambda$ProductDetailViewAdapter$DLBLQZwvpQkyZUPReogRgnVRwWY;-><init>(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;)V

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 321
    invoke-direct {v6, v2, v1}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->setSharingView(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;)V

    .line 322
    invoke-direct {v6, v2, v1}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->setabstractView(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;)V

    .line 323
    invoke-direct {v6, v2, v1}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->handlePreviewDownload(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;)V

    move-object v7, v3

    move-object v8, v4

    move-object/from16 v25, v15

    move-object/from16 v11, v16

    move-object/from16 v24, v17

    move-wide/from16 v3, v18

    move-object/from16 v12, v20

    move-object/from16 v15, v21

    move-object/from16 v9, v22

    move-object/from16 v10, v23

    goto :goto_3

    .line 334
    :cond_3
    sget-object v7, Lde/telekom/epub/business/types/PublishingType;->BOOK:Lde/telekom/epub/business/types/PublishingType;

    .line 336
    iget-object v14, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    invoke-virtual/range {v14 .. v22}, Lde/telekom/epub/ui/views/GridCoverImageView;->initialize(Lde/telekom/epub/provider/CoverImageProvider;Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    move-object v8, v5

    move-object v9, v8

    move-object v10, v9

    move-object v11, v10

    move-object v12, v11

    move-object v14, v12

    move-object v15, v14

    move-object/from16 v24, v15

    move-object/from16 v25, v24

    .line 339
    :goto_3
    iget-object v0, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->authorText:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 340
    iget-object v0, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->titleText:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 341
    iget-object v0, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->titleText:Landroid/widget/TextView;

    const/4 v5, 0x1

    const/4 v8, 0x0

    invoke-virtual {v0, v8, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 342
    iget-object v0, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->sharing:Landroid/widget/TextView;

    invoke-virtual {v0, v8, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 343
    iget-object v0, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->abstractView:Landroid/widget/TextView;

    invoke-virtual {v0, v8, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 344
    iget-object v0, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->details:Landroid/widget/TextView;

    invoke-virtual {v0, v8, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 345
    iget-object v0, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->formatText:Landroid/widget/TextView;

    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 346
    iget-object v0, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->readDateTextKey:Landroid/widget/TextView;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 347
    iget-object v0, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->readDateTextValue:Landroid/widget/TextView;

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 348
    iget-object v0, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->sourcesTextValue:Landroid/widget/TextView;

    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 349
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/16 v5, 0x8

    const/4 v8, 0x0

    if-eqz v0, :cond_4

    .line 350
    iget-object v0, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->asterixNameValue:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 351
    iget-object v0, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->asterixNameKey:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_4

    .line 353
    :cond_4
    iget-object v0, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->asterixNameValue:Landroid/widget/TextView;

    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 354
    iget-object v0, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->asterixNameKey:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 355
    iget-object v0, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->asterixNameValue:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 357
    :goto_4
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_6

    if-eqz v15, :cond_6

    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_5

    .line 361
    :cond_5
    iget-object v0, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->encryptionInfoKey:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 362
    iget-object v0, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->encryptionInfoValue:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 363
    iget-object v0, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->encryptionInfoValue:Landroid/widget/TextView;

    invoke-virtual {v0, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_6

    .line 358
    :cond_6
    :goto_5
    iget-object v0, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->encryptionInfoKey:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 359
    iget-object v0, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->encryptionInfoValue:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_6
    move-object/from16 v0, v24

    if-eqz v0, :cond_7

    .line 365
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_7

    .line 366
    iget-object v9, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->saveLocationTextValue:Landroid/widget/TextView;

    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 367
    iget-object v0, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->saveLocationTextKey:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 368
    iget-object v0, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->saveLocationTextValue:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_7

    .line 370
    :cond_7
    iget-object v0, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->saveLocationTextKey:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 371
    iget-object v0, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->saveLocationTextValue:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_7
    move-object/from16 v15, v25

    if-eqz v15, :cond_8

    .line 373
    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8

    .line 374
    iget-object v0, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->sizeText:Landroid/widget/TextView;

    invoke-virtual {v0, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 375
    iget-object v0, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->sizeArea:Landroid/widget/TableRow;

    invoke-virtual {v0, v8}, Landroid/widget/TableRow;->setVisibility(I)V

    goto :goto_8

    .line 377
    :cond_8
    iget-object v0, v1, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->sizeArea:Landroid/widget/TableRow;

    invoke-virtual {v0, v5}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 380
    :goto_8
    invoke-direct {v6, v1, v3, v4}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->initLoanViews(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;J)Z

    move-result v5

    .line 381
    invoke-direct {v6, v1, v2}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->initReadingProgressArea(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result v3

    move-object/from16 v0, p0

    move-object v4, v7

    .line 382
    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->initButtons(Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;Lde/telekom/epub/business/beans/BeanDeliverable;ZLde/telekom/epub/business/types/PublishingType;Z)V

    return-object v13
.end method

.method public synthetic lambda$getView$0$ProductDetailViewAdapter(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;Landroid/view/View;)V
    .locals 1

    .line 312
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p3

    invoke-virtual {p3, p1}, Lde/telekom/epub/persistence/db/DbHelper;->resetReadingPos(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    const/4 p3, 0x0

    .line 314
    invoke-virtual {p1, p3}, Lde/telekom/epub/business/beans/BeanDeliverable;->setBookmarkPosition(Ljava/lang/String;)V

    .line 316
    iget-object p1, p2, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->normalButton:Landroid/widget/Button;

    iget-object p3, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->activity:Landroid/app/Activity;

    const v0, 0x7f0e03e9

    invoke-virtual {p3, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 317
    iget-object p1, p2, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->firstChoiceButton:Landroid/widget/Button;

    iget-object p3, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {p3, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 319
    iget-object p1, p2, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setProgress(I)V

    return-void
.end method

.method public synthetic lambda$handlePreviewDownload$2$ProductDetailViewAdapter(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/widget/Button;Landroid/view/View;)V
    .locals 2

    .line 391
    iget-object p3, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->activity:Landroid/app/Activity;

    invoke-static {p3, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->startDeliverableUpload(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 392
    invoke-static {}, Lio/reactivex/rxjava3/internal/functions/Functions;->emptyConsumer()Lio/reactivex/rxjava3/functions/Consumer;

    move-result-object p3

    sget-object v0, Lio/reactivex/rxjava3/internal/functions/Functions;->ON_ERROR_MISSING:Lio/reactivex/rxjava3/functions/Consumer;

    new-instance v1, Lde/telekom/epub/ui/adapter/-$$Lambda$ProductDetailViewAdapter$IsSGA7c4AcntxGbdhJaSfg8xCHE;

    invoke-direct {v1, p2}, Lde/telekom/epub/ui/adapter/-$$Lambda$ProductDetailViewAdapter$IsSGA7c4AcntxGbdhJaSfg8xCHE;-><init>(Landroid/widget/Button;)V

    invoke-virtual {p1, p3, v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    .line 394
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method

.method public setSkoti(Z)V
    .locals 0

    .line 610
    iput-boolean p1, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->isSkoti:Z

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

    .line 603
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 605
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->contentList:Ljava/util/List;

    .line 606
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/ProductDetailViewAdapter;->notifyDataSetChanged()V

    return-void
.end method
