.class public final Lde/telekom/epub/ui/activities/HomeLayouts;
.super Ljava/lang/Object;
.source "HomeLayouts.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/HomeLayouts$Item;
    }
.end annotation


# static fields
.field private static final KEY_MODE:Ljava/lang/String; = "home_layout_mode"

.field private static final LAYOUT_NAMES:[Ljava/lang/String;

.field private static final LOG:Ljava/lang/String; = "TOLINO_LAYOUT"

.field private static final PREFS:Ljava/lang/String; = "tolino_home"

.field private static appliedMode:I

.field private static books:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 39
    const-string v0, "classic"

    const-string v1, "editorial"

    const-string v2, "list"

    const-string v3, "focus"

    const-string v4, "quote"

    const-string v5, "zen"

    const-string v6, "stats"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/HomeLayouts;->LAYOUT_NAMES:[Ljava/lang/String;

    .line 44
    const/4 v0, -0x1

    sput v0, Lde/telekom/epub/ui/activities/HomeLayouts;->appliedMode:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .registers 2

    .line 35
    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/HomeLayouts;->openBook(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method static synthetic access$200(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .registers 2

    .line 35
    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/HomeLayouts;->v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Landroid/content/Context;F)F
    .registers 2

    .line 35
    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/HomeLayouts;->dp(Landroid/content/Context;F)F

    move-result p0

    return p0
.end method

.method private static bindEditorial(Landroid/app/Activity;Landroid/view/View;)V
    .registers 6

    .line 467
    const/4 v0, 0x5

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->loadItems(I)Ljava/util/List;

    move-result-object v0

    .line 468
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    return-void

    .line 469
    :cond_c
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/HomeLayouts$Item;

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->bindHero(Landroid/app/Activity;Landroid/view/View;Lde/telekom/epub/ui/activities/HomeLayouts$Item;)V

    .line 471
    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReadingStats;->todaySeconds(Landroid/content/Context;)I

    move-result v0

    div-int/lit8 v0, v0, 0x3c

    .line 472
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " / "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x1e

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " min"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "today_val"

    invoke-static {p1, v3, v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 473
    const-string v1, "today_bar"

    invoke-static {p1, v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/activities/EinkBar;

    .line 474
    if-eqz v1, :cond_56

    .line 475
    const/16 v3, 0x64

    mul-int/lit8 v0, v0, 0x64

    div-int/2addr v0, v2

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/activities/EinkBar;->setProgress(I)V

    .line 477
    :cond_56
    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReadingStats;->streakDays(Landroid/content/Context;)I

    move-result v0

    .line 478
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x1

    if-ne v0, v2, :cond_69

    const-string v0, " day"

    goto :goto_6b

    :cond_69
    const-string v0, " days"

    :goto_6b
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "streak_text"

    invoke-static {p1, v1, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 479
    const/4 v0, 0x4

    const-string v1, "home_item_shelf"

    invoke-static {p0, p1, v2, v0, v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->bindShelf(Landroid/app/Activity;Landroid/view/View;IILjava/lang/String;)V

    .line 481
    const-string p0, "hero_cover_box"

    invoke-static {p1, p0}, Lde/telekom/epub/ui/activities/HomeLayouts;->v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 482
    if-eqz p0, :cond_8e

    .line 483
    new-instance p1, Lde/telekom/epub/ui/activities/HomeLayouts$6;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/activities/HomeLayouts$6;-><init>(Landroid/view/View;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 496
    :cond_8e
    return-void
.end method

.method private static bindEmpty(Landroid/app/Activity;Landroid/view/View;)V
    .registers 3

    .line 347
    const-string v0, "empty_button"

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    .line 348
    new-instance v0, Lde/telekom/epub/ui/activities/HomeLayouts$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/HomeLayouts$3;-><init>(Landroid/app/Activity;)V

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/TapFlash;->attach(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 351
    return-void
.end method

.method private static bindFocus(Landroid/app/Activity;Landroid/view/View;)V
    .registers 11

    .line 532
    const/4 v0, 0x4

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->loadItems(I)Ljava/util/List;

    move-result-object v0

    .line 533
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    return-void

    .line 534
    :cond_c
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/activities/HomeLayouts$Item;

    invoke-static {p0, p1, v2}, Lde/telekom/epub/ui/activities/HomeLayouts;->bindHero(Landroid/app/Activity;Landroid/view/View;Lde/telekom/epub/ui/activities/HomeLayouts$Item;)V

    .line 535
    const-string v2, "hero_cover_box"

    invoke-static {p1, v2}, Lde/telekom/epub/ui/activities/HomeLayouts;->v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lde/telekom/epub/ui/activities/HomeLayouts;->fitHeroBox(Landroid/view/View;)V

    .line 537
    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReadingStats;->todaySeconds(Landroid/content/Context;)I

    move-result v2

    div-int/lit8 v2, v2, 0x3c

    .line 538
    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReadingStats;->streakDays(Landroid/content/Context;)I

    move-result v3

    .line 539
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Streak: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 540
    const/4 v5, 0x1

    if-ne v3, v5, :cond_3e

    const-string v3, " day"

    goto :goto_40

    :cond_3e
    const-string v3, " days"

    :goto_40
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u00b7 Today: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "m"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 539
    const-string v3, "focus_telemetry"

    invoke-static {p1, v3, v2}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 543
    const-string v2, "queue_container"

    invoke-static {p1, v2}, Lde/telekom/epub/ui/activities/HomeLayouts;->v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    .line 544
    if-nez p1, :cond_68

    return-void

    .line 545
    :cond_68
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 546
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-gt v2, v5, :cond_93

    .line 547
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 548
    const-string v2, "Nothing queued yet"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 549
    const/high16 v2, -0x1000000

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 550
    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 551
    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {p0, v2}, Lde/telekom/epub/ui/activities/HomeLayouts;->dp(Landroid/content/Context;F)F

    move-result p0

    float-to-int p0, p0

    .line 552
    invoke-virtual {v0, v1, p0, v1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 553
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 554
    return-void

    .line 556
    :cond_93
    const-string v2, "layout"

    const-string v3, "home_item_queue"

    invoke-static {p0, v2, v3}, Lde/telekom/epub/ui/activities/HomeLayouts;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 557
    const/4 v3, 0x1

    :goto_9c
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_100

    .line 558
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/ui/activities/HomeLayouts$Item;

    .line 559
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v6

    invoke-virtual {v6, v2, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v6

    .line 560
    new-array v7, v5, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v1

    const-string v8, "%02d"

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "row_rank"

    invoke-static {v6, v8, v7}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 561
    const-string v7, "row_title"

    iget-object v8, v4, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->title:Ljava/lang/String;

    invoke-static {v6, v7, v8}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 562
    const-string v7, "row_author"

    iget-object v8, v4, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->author:Ljava/lang/String;

    invoke-static {v6, v7, v8}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 563
    const-string v7, "row_pct"

    invoke-static {v4}, Lde/telekom/epub/ui/activities/HomeLayouts;->statusShort(Lde/telekom/epub/ui/activities/HomeLayouts$Item;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v7, v8}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 564
    const-string v7, "row_bar"

    invoke-static {v6, v7}, Lde/telekom/epub/ui/activities/HomeLayouts;->v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lde/telekom/epub/ui/activities/EinkBar;

    .line 565
    if-eqz v7, :cond_e9

    iget v8, v4, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->pct:I

    invoke-virtual {v7, v8}, Lde/telekom/epub/ui/activities/EinkBar;->setProgress(I)V

    .line 566
    :cond_e9
    iget-object v4, v4, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->book:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {p0, v4}, Lde/telekom/epub/ui/activities/HomeLayouts;->openAction(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/Runnable;

    move-result-object v4

    invoke-static {v6, v4}, Lde/telekom/epub/ui/activities/TapFlash;->attach(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 567
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v4, v7, v1, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 557
    add-int/lit8 v3, v3, 0x1

    goto :goto_9c

    .line 570
    :cond_100
    return-void
.end method

.method private static bindHero(Landroid/app/Activity;Landroid/view/View;Lde/telekom/epub/ui/activities/HomeLayouts$Item;)V
    .registers 8

    .line 354
    const-string v0, "hero_title"

    iget-object v1, p2, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->title:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 355
    const-string v0, "hero_author"

    iget-object v1, p2, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->author:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 356
    const-string v0, "hero_bar"

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/EinkBar;

    .line 357
    if-eqz v0, :cond_1d

    iget v1, p2, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->pct:I

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/EinkBar;->setProgress(I)V

    .line 358
    :cond_1d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p2, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->pct:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "hero_pct"

    invoke-static {p1, v2, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 359
    iget-object v0, p2, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->book:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->pagesReadText(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;

    move-result-object v0

    .line 360
    iget-object v2, p2, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->book:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/HomeLayouts;->pagesLeftText(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;

    move-result-object v2

    .line 361
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_62

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " \u00b7 "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_64

    :cond_62
    const-string v0, ""

    :goto_64
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p2, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->pct:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "hero_status"

    invoke-static {p1, v1, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 362
    const-string v0, "hero_meta"

    invoke-static {p1, v0, v2}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 363
    const-string v0, "hero_cover"

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 364
    if-eqz v0, :cond_97

    iget-object v1, p2, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->book:Lde/telekom/epub/business/beans/BeanDeliverable;

    const/16 v2, 0x12c

    const/16 v3, 0x1c2

    invoke-static {v1, v2, v3}, Lde/telekom/epub/ui/activities/HomeLayouts;->loadCover(Lde/telekom/epub/business/beans/BeanDeliverable;II)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 365
    :cond_97
    iget-object p2, p2, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->book:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {p0, p2}, Lde/telekom/epub/ui/activities/HomeLayouts;->openAction(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/Runnable;

    move-result-object p0

    .line 366
    const-string p2, "hero_tap"

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/HomeLayouts;->v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    .line 367
    if-nez p2, :cond_ab

    const-string p2, "hero_block"

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/HomeLayouts;->v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    .line 368
    :cond_ab
    if-eqz p2, :cond_b0

    invoke-static {p2, p0}, Lde/telekom/epub/ui/activities/TapFlash;->attach(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 369
    :cond_b0
    const-string p2, "hero_resume"

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/HomeLayouts;->v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    .line 370
    if-eqz p1, :cond_bb

    invoke-static {p1, p0}, Lde/telekom/epub/ui/activities/TapFlash;->attach(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 371
    :cond_bb
    return-void
.end method

.method private static bindList(Landroid/app/Activity;Landroid/view/View;)V
    .registers 11

    .line 500
    const/4 v0, 0x7

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->loadItems(I)Ljava/util/List;

    move-result-object v0

    .line 501
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    return-void

    .line 502
    :cond_c
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/activities/HomeLayouts$Item;

    invoke-static {p0, p1, v2}, Lde/telekom/epub/ui/activities/HomeLayouts;->bindHero(Landroid/app/Activity;Landroid/view/View;Lde/telekom/epub/ui/activities/HomeLayouts$Item;)V

    .line 503
    const-string v2, "list_container"

    invoke-static {p1, v2}, Lde/telekom/epub/ui/activities/HomeLayouts;->v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    .line 504
    if-nez p1, :cond_21

    return-void

    .line 505
    :cond_21
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 506
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-gt v2, v3, :cond_4d

    .line 507
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 508
    const-string v1, "Nothing queued yet"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 509
    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 510
    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 511
    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->dp(Landroid/content/Context;F)F

    move-result p0

    float-to-int p0, p0

    .line 512
    invoke-virtual {v0, p0, p0, p0, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 513
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 514
    return-void

    .line 516
    :cond_4d
    const-string v2, "layout"

    const-string v4, "home_item_list"

    invoke-static {p0, v2, v4}, Lde/telekom/epub/ui/activities/HomeLayouts;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 517
    const/4 v4, 0x1

    :goto_56
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_aa

    .line 518
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lde/telekom/epub/ui/activities/HomeLayouts$Item;

    .line 519
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v6

    invoke-virtual {v6, v2, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v6

    .line 520
    new-array v7, v3, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v1

    const-string v8, "%02d"

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "row_rank"

    invoke-static {v6, v8, v7}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 521
    const-string v7, "row_title"

    iget-object v8, v5, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->title:Ljava/lang/String;

    invoke-static {v6, v7, v8}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 522
    const-string v7, "row_author"

    iget-object v8, v5, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->author:Ljava/lang/String;

    invoke-static {v6, v7, v8}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 523
    const-string v7, "row_pct"

    invoke-static {v5}, Lde/telekom/epub/ui/activities/HomeLayouts;->statusShort(Lde/telekom/epub/ui/activities/HomeLayouts$Item;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v7, v8}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 524
    iget-object v5, v5, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->book:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {p0, v5}, Lde/telekom/epub/ui/activities/HomeLayouts;->openAction(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/Runnable;

    move-result-object v5

    invoke-static {v6, v5}, Lde/telekom/epub/ui/activities/TapFlash;->attach(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 525
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/4 v8, -0x2

    invoke-direct {v5, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 517
    add-int/lit8 v4, v4, 0x1

    goto :goto_56

    .line 528
    :cond_aa
    return-void
.end method

.method private static bindMini(Landroid/app/Activity;Landroid/view/View;Lde/telekom/epub/ui/activities/HomeLayouts$Item;Z)V
    .registers 8

    .line 450
    const-string v0, "row_cover"

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 451
    if-eqz v0, :cond_17

    iget-object v1, p2, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->book:Lde/telekom/epub/business/beans/BeanDeliverable;

    const/16 v2, 0x6e

    const/16 v3, 0xa0

    invoke-static {v1, v2, v3}, Lde/telekom/epub/ui/activities/HomeLayouts;->loadCover(Lde/telekom/epub/business/beans/BeanDeliverable;II)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 452
    :cond_17
    const-string v0, "row_title"

    iget-object v1, p2, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->title:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 453
    const-string v0, "row_author"

    if-eqz p3, :cond_28

    .line 454
    iget-object p3, p2, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->author:Ljava/lang/String;

    invoke-static {p1, v0, p3}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_33

    .line 456
    :cond_28
    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p3

    .line 457
    if-eqz p3, :cond_33

    const/16 v0, 0x8

    invoke-virtual {p3, v0}, Landroid/view/View;->setVisibility(I)V

    .line 459
    :cond_33
    :goto_33
    const-string p3, "row_bar"

    invoke-static {p1, p3}, Lde/telekom/epub/ui/activities/HomeLayouts;->v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lde/telekom/epub/ui/activities/EinkBar;

    .line 460
    if-eqz p3, :cond_42

    iget v0, p2, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->pct:I

    invoke-virtual {p3, v0}, Lde/telekom/epub/ui/activities/EinkBar;->setProgress(I)V

    .line 461
    :cond_42
    const-string p3, "row_pct"

    invoke-static {p2}, Lde/telekom/epub/ui/activities/HomeLayouts;->statusShort(Lde/telekom/epub/ui/activities/HomeLayouts$Item;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p3, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 462
    iget-object p2, p2, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->book:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {p0, p2}, Lde/telekom/epub/ui/activities/HomeLayouts;->openAction(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/Runnable;

    move-result-object p0

    invoke-static {p1, p0}, Lde/telekom/epub/ui/activities/TapFlash;->attach(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 463
    return-void
.end method

.method private static bindQuote(Landroid/app/Activity;Landroid/view/View;)V
    .registers 6

    .line 574
    const/4 v0, 0x4

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->loadItems(I)Ljava/util/List;

    move-result-object v0

    .line 575
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    return-void

    .line 576
    :cond_c
    const-string v1, "home_quote_text"

    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 577
    const-string v2, "home_quote_source"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/activities/HomeLayouts;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 578
    const-string v3, "quote_text"

    invoke-static {p1, v3, v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 579
    const-string v1, "quote_source"

    invoke-static {p1, v1, v2}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 580
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/HomeLayouts$Item;

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->bindHero(Landroid/app/Activity;Landroid/view/View;Lde/telekom/epub/ui/activities/HomeLayouts$Item;)V

    .line 581
    const-string v0, "hero_cover_box"

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->fitHeroBox(Landroid/view/View;)V

    .line 582
    const/4 v0, 0x1

    const/4 v1, 0x3

    invoke-static {p0, p1, v0, v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->bindShelf(Landroid/app/Activity;Landroid/view/View;II)V

    .line 583
    const-string v0, "shelf_container"

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    .line 584
    nop

    .line 585
    if-eqz p1, :cond_4d

    .line 586
    new-instance v0, Lde/telekom/epub/ui/activities/HomeLayouts$7;

    invoke-direct {v0, p1, p0}, Lde/telekom/epub/ui/activities/HomeLayouts$7;-><init>(Landroid/widget/LinearLayout;Landroid/content/Context;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    .line 605
    :cond_4d
    return-void
.end method

.method public static bindSettingsRow(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 3

    .line 278
    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/HomeLayouts;->find(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    .line 279
    if-nez p1, :cond_7

    return-void

    .line 280
    :cond_7
    new-instance v0, Lde/telekom/epub/ui/activities/HomeLayouts$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/HomeLayouts$2;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 289
    return-void
.end method

.method private static bindShelf(Landroid/app/Activity;Landroid/view/View;II)V
    .registers 5

    .line 374
    const-string v0, "home_item_cover"

    invoke-static {p0, p1, p2, p3, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->bindShelf(Landroid/app/Activity;Landroid/view/View;IILjava/lang/String;)V

    .line 375
    return-void
.end method

.method private static bindShelf(Landroid/app/Activity;Landroid/view/View;IILjava/lang/String;)V
    .registers 12

    .line 378
    const-string v0, "shelf_container"

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    .line 379
    if-nez p1, :cond_b

    return-void

    .line 380
    :cond_b
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 381
    add-int v0, p2, p3

    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->loadItems(I)Ljava/util/List;

    move-result-object v0

    .line 382
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 383
    nop

    :goto_1c
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge p2, v2, :cond_34

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v2, p3, :cond_34

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/activities/HomeLayouts$Item;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_1c

    .line 384
    :cond_34
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_52

    .line 385
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 386
    const-string p0, "No recent books yet"

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 387
    const/high16 p0, -0x1000000

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 388
    const/high16 p0, 0x41500000    # 13.0f

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 389
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 390
    return-void

    .line 392
    :cond_52
    const-string p2, "layout"

    invoke-static {p0, p2, p4}, Lde/telekom/epub/ui/activities/HomeLayouts;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 393
    const-string p3, "home_item_shelf"

    invoke-virtual {p3, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    .line 394
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :goto_62
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_d0

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/HomeLayouts$Item;

    .line 395
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, p2, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 396
    const-string v3, "row_cover"

    invoke-static {v1, v3}, Lde/telekom/epub/ui/activities/HomeLayouts;->v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    .line 397
    if-eqz v3, :cond_8e

    iget-object v4, v0, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->book:Lde/telekom/epub/business/beans/BeanDeliverable;

    const/16 v5, 0xb4

    const/16 v6, 0x104

    invoke-static {v4, v5, v6}, Lde/telekom/epub/ui/activities/HomeLayouts;->loadCover(Lde/telekom/epub/business/beans/BeanDeliverable;II)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 398
    :cond_8e
    const-string v3, "row_title"

    iget-object v4, v0, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->title:Ljava/lang/String;

    invoke-static {v1, v3, v4}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 399
    if-eqz p3, :cond_9f

    .line 400
    const-string v3, "row_author"

    iget-object v4, v0, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->author:Ljava/lang/String;

    invoke-static {v1, v3, v4}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_a8

    .line 402
    :cond_9f
    const-string v3, "row_pct"

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->statusShort(Lde/telekom/epub/ui/activities/HomeLayouts$Item;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v3, v4}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 404
    :goto_a8
    iget-object v0, v0, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->book:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->openAction(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {v1, v0}, Lde/telekom/epub/ui/activities/TapFlash;->attach(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 405
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 406
    if-eqz p3, :cond_b7

    const/4 v3, -0x2

    goto :goto_b8

    :cond_b7
    const/4 v3, -0x1

    :goto_b8
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 407
    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {p0, v3}, Lde/telekom/epub/ui/activities/HomeLayouts;->dp(Landroid/content/Context;F)F

    move-result v4

    float-to-int v4, v4

    invoke-static {p0, v3}, Lde/telekom/epub/ui/activities/HomeLayouts;->dp(Landroid/content/Context;F)F

    move-result v3

    float-to-int v3, v3

    invoke-virtual {v0, v4, v2, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 408
    invoke-virtual {p1, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 409
    goto :goto_62

    .line 410
    :cond_d0
    if-eqz p3, :cond_da

    .line 412
    new-instance p0, Lde/telekom/epub/ui/activities/HomeLayouts$4;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/HomeLayouts$4;-><init>(Landroid/widget/LinearLayout;)V

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    .line 430
    :cond_da
    return-void
.end method

.method private static bindStatCard(Landroid/app/Activity;Landroid/view/View;Lde/telekom/epub/ui/activities/HomeLayouts$Item;)V
    .registers 7

    .line 632
    const-string v0, "row_cover"

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 633
    if-eqz v0, :cond_17

    iget-object v1, p2, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->book:Lde/telekom/epub/business/beans/BeanDeliverable;

    const/16 v2, 0xf0

    const/16 v3, 0x168

    invoke-static {v1, v2, v3}, Lde/telekom/epub/ui/activities/HomeLayouts;->loadCover(Lde/telekom/epub/business/beans/BeanDeliverable;II)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 634
    :cond_17
    const-string v0, "row_title"

    iget-object v1, p2, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->title:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 635
    const-string v0, "row_author"

    iget-object v1, p2, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->author:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 636
    const-string v0, "row_bar"

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/EinkBar;

    .line 637
    if-eqz v0, :cond_34

    iget v1, p2, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->pct:I

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/EinkBar;->setProgress(I)V

    .line 638
    :cond_34
    const-string v0, "row_pct"

    invoke-static {p2}, Lde/telekom/epub/ui/activities/HomeLayouts;->statusShort(Lde/telekom/epub/ui/activities/HomeLayouts$Item;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 639
    iget-object v0, p2, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->book:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->pagesReadText(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;

    move-result-object v0

    .line 640
    iget-object v1, p2, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->book:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->minsLeft(Lde/telekom/epub/business/beans/BeanDeliverable;)I

    move-result v1

    .line 641
    nop

    .line 642
    if-lez v1, :cond_77

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const-string v3, " min left"

    if-lez v2, :cond_60

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u00b7 ~"

    goto :goto_67

    :cond_60
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "~"

    :goto_67
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 643
    :cond_77
    const-string v1, "row_meta"

    invoke-static {p1, v1, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 644
    iget-object p2, p2, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->book:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {p0, p2}, Lde/telekom/epub/ui/activities/HomeLayouts;->openAction(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/Runnable;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/TapFlash;->attach(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 645
    const-string p2, "row_cover_box"

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/HomeLayouts;->v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    .line 646
    nop

    .line 647
    if-eqz p2, :cond_96

    .line 648
    new-instance v0, Lde/telekom/epub/ui/activities/HomeLayouts$9;

    invoke-direct {v0, p2, p1, p0}, Lde/telekom/epub/ui/activities/HomeLayouts$9;-><init>(Landroid/view/View;Landroid/view/View;Landroid/content/Context;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 663
    :cond_96
    return-void
.end method

.method private static bindStats(Landroid/app/Activity;Landroid/view/View;)V
    .registers 16

    .line 667
    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReadingStats;->weekSeconds(Landroid/content/Context;)[I

    move-result-object v0

    .line 668
    const-string v1, "chart"

    invoke-static {p1, v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/activities/EinkChart;

    .line 669
    if-eqz v1, :cond_11

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/activities/EinkChart;->setValues([I)V

    .line 670
    :cond_11
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReadingStats;->weekTotal(Landroid/content/Context;)J

    move-result-wide v1

    invoke-static {v1, v2}, Lde/telekom/epub/ui/activities/HomeLayouts;->formatDuration(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " total"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "week_total"

    invoke-static {p1, v1, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 671
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReadingStats;->todaySeconds(Landroid/content/Context;)I

    move-result v1

    div-int/lit8 v1, v1, 0x3c

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x1e

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "m"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "goal_val"

    invoke-static {p1, v1, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 672
    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReadingStats;->streakDays(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "streak_val"

    invoke-static {p1, v1, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 673
    sget-object v0, Lde/telekom/epub/ui/activities/HomeLayouts;->books:Ljava/util/List;

    const/4 v1, 0x0

    if-nez v0, :cond_6f

    const/4 v0, 0x0

    goto :goto_73

    :cond_6f
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_73
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "books_val"

    invoke-static {p1, v2, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 675
    const-string v0, "grid_container"

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    .line 676
    if-nez p1, :cond_87

    return-void

    .line 677
    :cond_87
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 678
    const/4 v0, 0x4

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->loadItems(I)Ljava/util/List;

    move-result-object v0

    .line 679
    const-string v2, "layout"

    const-string v3, "home_item_stat"

    invoke-static {p0, v2, v3}, Lde/telekom/epub/ui/activities/HomeLayouts;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 680
    const/4 v3, 0x0

    :goto_98
    const/4 v4, 0x2

    if-ge v3, v4, :cond_10e

    .line 681
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 682
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 683
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v7, v1, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 685
    const/high16 v9, 0x40800000    # 4.0f

    if-nez v3, :cond_b1

    const/4 v10, 0x0

    goto :goto_b6

    :cond_b1
    invoke-static {p0, v9}, Lde/telekom/epub/ui/activities/HomeLayouts;->dp(Landroid/content/Context;F)F

    move-result v10

    float-to-int v10, v10

    :goto_b6
    if-nez v3, :cond_be

    invoke-static {p0, v9}, Lde/telekom/epub/ui/activities/HomeLayouts;->dp(Landroid/content/Context;F)F

    move-result v11

    float-to-int v11, v11

    goto :goto_bf

    :cond_be
    const/4 v11, 0x0

    :goto_bf
    invoke-virtual {v6, v1, v10, v1, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 686
    invoke-virtual {p1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 687
    const/4 v6, 0x0

    :goto_c6
    if-ge v6, v4, :cond_10b

    .line 688
    mul-int/lit8 v10, v3, 0x2

    add-int/2addr v10, v6

    .line 689
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v1, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 691
    if-nez v6, :cond_d4

    const/4 v12, 0x0

    goto :goto_d9

    :cond_d4
    invoke-static {p0, v9}, Lde/telekom/epub/ui/activities/HomeLayouts;->dp(Landroid/content/Context;F)F

    move-result v12

    float-to-int v12, v12

    :goto_d9
    if-nez v6, :cond_e1

    invoke-static {p0, v9}, Lde/telekom/epub/ui/activities/HomeLayouts;->dp(Landroid/content/Context;F)F

    move-result v13

    float-to-int v13, v13

    goto :goto_e2

    :cond_e1
    const/4 v13, 0x0

    :goto_e2
    invoke-virtual {v11, v12, v1, v13, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 692
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v12

    if-ge v10, v12, :cond_100

    .line 693
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v12

    invoke-virtual {v12, v2, v5, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v12

    .line 694
    invoke-interface {v0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lde/telekom/epub/ui/activities/HomeLayouts$Item;

    invoke-static {p0, v12, v10}, Lde/telekom/epub/ui/activities/HomeLayouts;->bindStatCard(Landroid/app/Activity;Landroid/view/View;Lde/telekom/epub/ui/activities/HomeLayouts$Item;)V

    .line 695
    invoke-virtual {v5, v12, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 696
    goto :goto_108

    .line 697
    :cond_100
    new-instance v10, Landroid/view/View;

    invoke-direct {v10, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 687
    :goto_108
    add-int/lit8 v6, v6, 0x1

    goto :goto_c6

    .line 680
    :cond_10b
    add-int/lit8 v3, v3, 0x1

    goto :goto_98

    .line 701
    :cond_10e
    return-void
.end method

.method private static bindZen(Landroid/app/Activity;Landroid/view/View;)V
    .registers 7

    .line 614
    const/4 v0, 0x1

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->loadItems(I)Ljava/util/List;

    move-result-object v0

    .line 615
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    return-void

    .line 616
    :cond_c
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/HomeLayouts$Item;

    .line 617
    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->bindHero(Landroid/app/Activity;Landroid/view/View;Lde/telekom/epub/ui/activities/HomeLayouts$Item;)V

    .line 618
    iget-object v1, v0, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->book:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->minsLeft(Lde/telekom/epub/business/beans/BeanDeliverable;)I

    move-result v1

    .line 619
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, v0, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->pct:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "%"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-lez v1, :cond_49

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " \u00b7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "m left"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_4b

    :cond_49
    const-string v1, ""

    :goto_4b
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "hero_status"

    invoke-static {p1, v2, v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 621
    const-string v1, "hero_tap"

    invoke-static {p1, v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    .line 622
    if-eqz p1, :cond_68

    .line 623
    new-instance v1, Lde/telekom/epub/ui/activities/HomeLayouts$8;

    invoke-direct {v1, p0, v0}, Lde/telekom/epub/ui/activities/HomeLayouts$8;-><init>(Landroid/app/Activity;Lde/telekom/epub/ui/activities/HomeLayouts$Item;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 629
    :cond_68
    return-void
.end method

.method private static clearHost(Landroid/view/ViewGroup;)V
    .registers 3

    .line 92
    if-nez p0, :cond_3

    return-void

    .line 93
    :cond_3
    const/4 v0, 0x0

    :goto_4
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_14

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->recycle(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 94
    :cond_14
    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 95
    return-void
.end method

.method private static dp(Landroid/content/Context;F)F
    .registers 3

    .line 82
    nop

    .line 83
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 82
    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    return p0
.end method

.method private static etaText(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;
    .registers 5

    .line 178
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 179
    :cond_5
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPageCount()I

    move-result v1

    .line 180
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getCurrentDisplayedPageNumber()I

    move-result v2

    .line 181
    const/4 v3, 0x1

    if-le v1, v3, :cond_4a

    if-ltz v2, :cond_4a

    if-gt v2, v1, :cond_4a

    .line 182
    if-lez v2, :cond_17

    goto :goto_18

    :cond_17
    const/4 v2, 0x1

    .line 183
    :goto_18
    invoke-static {p0}, Lde/telekom/epub/ui/activities/HomeLayouts;->minsLeft(Lde/telekom/epub/business/beans/BeanDeliverable;)I

    move-result p0

    .line 184
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Page "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " of "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 ~"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " min left"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 186
    :cond_4a
    return-object v0
.end method

.method private static find(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;
    .registers 3

    .line 70
    const-string v0, "id"

    invoke-static {p0, v0, p1}, Lde/telekom/epub/ui/activities/HomeLayouts;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 71
    if-eqz p1, :cond_14

    instance-of v0, p0, Landroid/app/Activity;

    if-nez v0, :cond_d

    goto :goto_14

    .line 72
    :cond_d
    check-cast p0, Landroid/app/Activity;

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    return-object p0

    .line 71
    :cond_14
    :goto_14
    const/4 p0, 0x0

    return-object p0
.end method

.method private static fitHeroBox(Landroid/view/View;)V
    .registers 2

    .line 434
    if-nez p0, :cond_3

    return-void

    .line 435
    :cond_3
    new-instance v0, Lde/telekom/epub/ui/activities/HomeLayouts$5;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/HomeLayouts$5;-><init>(Landroid/view/View;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 447
    return-void
.end method

.method private static formatDuration(J)Ljava/lang/String;
    .registers 8

    .line 216
    const-wide/16 v0, 0x3c

    div-long/2addr p0, v0

    .line 217
    const-string v2, "m"

    cmp-long v3, p0, v0

    if-gez v3, :cond_1b

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 218
    :cond_1b
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    div-long v4, p0, v0

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "h "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    rem-long/2addr p0, v0

    invoke-virtual {v3, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static loadCover(Lde/telekom/epub/business/beans/BeanDeliverable;II)Landroid/graphics/Bitmap;
    .registers 9

    .line 117
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 118
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableIdSanitized()Ljava/lang/String;

    move-result-object p0

    .line 119
    if-eqz p0, :cond_5c

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_11

    goto :goto_5c

    .line 120
    :cond_11
    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_BITMAP_ORIGINAL:Ljava/io/File;

    .line 121
    if-nez v1, :cond_16

    return-object v0

    .line 122
    :cond_16
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 123
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_22

    return-object v0

    .line 124
    :cond_22
    new-instance p0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 125
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 126
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 127
    iget v3, p0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 128
    iget p0, p0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 129
    if-lez v3, :cond_5b

    if-gtz p0, :cond_3a

    goto :goto_5b

    .line 130
    :cond_3a
    nop

    .line 131
    :goto_3b
    mul-int/lit8 v4, v1, 0x2

    div-int v5, v3, v4

    if-lt v5, p1, :cond_47

    div-int v5, p0, v4

    if-lt v5, p2, :cond_47

    move v1, v4

    goto :goto_3b

    .line 132
    :cond_47
    new-instance p0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 133
    iput v1, p0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 134
    sget-object p1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iput-object p1, p0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 135
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_5a
    .catchall {:try_start_4 .. :try_end_5a} :catchall_5d

    return-object p0

    .line 129
    :cond_5b
    :goto_5b
    return-object v0

    .line 119
    :cond_5c
    :goto_5c
    return-object v0

    .line 136
    :catchall_5d
    move-exception p0

    .line 137
    return-object v0
.end method

.method private static loadItems(I)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/activities/HomeLayouts$Item;",
            ">;"
        }
    .end annotation

    .line 222
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 223
    sget-object v1, Lde/telekom/epub/ui/activities/HomeLayouts;->books:Ljava/util/List;

    if-nez v1, :cond_a

    return-object v0

    .line 224
    :cond_a
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {p0, v1}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 225
    const/4 v1, 0x0

    :goto_13
    if-ge v1, p0, :cond_4e

    .line 226
    sget-object v2, Lde/telekom/epub/ui/activities/HomeLayouts;->books:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 227
    if-nez v2, :cond_20

    goto :goto_4b

    .line 228
    :cond_20
    new-instance v3, Lde/telekom/epub/ui/activities/HomeLayouts$Item;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lde/telekom/epub/ui/activities/HomeLayouts$Item;-><init>(Lde/telekom/epub/ui/activities/HomeLayouts$1;)V

    .line 229
    iput-object v2, v3, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->book:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 230
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v4

    .line 231
    if-eqz v4, :cond_34

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_36

    :cond_34
    const-string v4, "Untitled"

    :cond_36
    iput-object v4, v3, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->title:Ljava/lang/String;

    .line 232
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthorString()Ljava/lang/String;

    move-result-object v4

    .line 233
    if-nez v4, :cond_40

    const-string v4, ""

    :cond_40
    iput-object v4, v3, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->author:Ljava/lang/String;

    .line 234
    invoke-static {v2}, Lde/telekom/epub/ui/utils/ReadProgressBadge;->compute(Lde/telekom/epub/business/beans/BeanDeliverable;)I

    move-result v2

    iput v2, v3, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->pct:I

    .line 235
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 225
    :goto_4b
    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    .line 237
    :cond_4e
    return-object v0
.end method

.method private static minsLeft(Lde/telekom/epub/business/beans/BeanDeliverable;)I
    .registers 4

    .line 166
    const/4 v0, -0x1

    if-nez p0, :cond_4

    return v0

    .line 167
    :cond_4
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPageCount()I

    move-result v1

    .line 168
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getCurrentDisplayedPageNumber()I

    move-result p0

    .line 169
    const/4 v2, 0x1

    if-le v1, v2, :cond_23

    if-ltz p0, :cond_23

    if-gt p0, v1, :cond_23

    .line 170
    if-lez p0, :cond_16

    goto :goto_17

    :cond_16
    const/4 p0, 0x1

    .line 171
    :goto_17
    sub-int/2addr v1, p0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 172
    div-int/lit8 p0, p0, 0x2

    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0

    .line 174
    :cond_23
    return v0
.end method

.method public static mode(Landroid/content/Context;)I
    .registers 3

    .line 56
    const-string v0, "tolino_home"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "home_layout_mode"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static onBooks(Landroid/app/Activity;Ljava/util/List;)Z
    .registers 2

    .line 245
    sput-object p1, Lde/telekom/epub/ui/activities/HomeLayouts;->books:Ljava/util/List;

    .line 246
    invoke-static {p0}, Lde/telekom/epub/ui/activities/HomeLayouts;->mode(Landroid/content/Context;)I

    move-result p1

    if-nez p1, :cond_a

    .line 247
    const/4 p0, 0x0

    return p0

    .line 249
    :cond_a
    invoke-static {p0}, Lde/telekom/epub/ui/activities/HomeLayouts;->render(Landroid/app/Activity;)V

    .line 250
    const/4 p0, 0x1

    return p0
.end method

.method public static onResume(Landroid/app/Activity;)V
    .registers 5

    .line 255
    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReadingStats;->endSession(Landroid/content/Context;)V

    .line 256
    invoke-static {p0}, Lde/telekom/epub/ui/activities/HomeLayouts;->mode(Landroid/content/Context;)I

    move-result v0

    .line 257
    const/4 v1, 0x0

    if-nez v0, :cond_14

    .line 258
    sget v0, Lde/telekom/epub/ui/activities/HomeLayouts;->appliedMode:I

    if-lez v0, :cond_11

    invoke-static {p0}, Lde/telekom/epub/ui/activities/HomeLayouts;->restoreClassic(Landroid/app/Activity;)V

    .line 259
    :cond_11
    sput v1, Lde/telekom/epub/ui/activities/HomeLayouts;->appliedMode:I

    .line 260
    return-void

    .line 262
    :cond_14
    const-string v2, "id"

    const-string v3, "home_activity_layout_host"

    invoke-static {p0, v2, v3}, Lde/telekom/epub/ui/activities/HomeLayouts;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 263
    if-nez v2, :cond_1f

    return-void

    .line 264
    :cond_1f
    sget v3, Lde/telekom/epub/ui/activities/HomeLayouts;->appliedMode:I

    if-eq v0, v3, :cond_41

    .line 265
    sget-object v0, Lde/telekom/epub/ui/activities/HomeLayouts;->books:Ljava/util/List;

    if-eqz v0, :cond_2b

    .line 266
    invoke-static {p0}, Lde/telekom/epub/ui/activities/HomeLayouts;->render(Landroid/app/Activity;)V

    goto :goto_41

    .line 268
    :cond_2b
    const-string v0, "home_activity_app_area_first_part_paging"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->find(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 269
    if-eqz v0, :cond_38

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 270
    :cond_38
    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 271
    if-eqz p0, :cond_41

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 274
    :cond_41
    :goto_41
    return-void
.end method

.method private static openAction(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/Runnable;
    .registers 3

    .line 142
    new-instance v0, Lde/telekom/epub/ui/activities/HomeLayouts$1;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/activities/HomeLayouts$1;-><init>(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-object v0
.end method

.method private static openBook(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .registers 5

    .line 150
    if-eqz p0, :cond_21

    if-nez p1, :cond_5

    goto :goto_21

    .line 152
    :cond_5
    :try_start_5
    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReadingStats;->beginSession(Landroid/content/Context;)V

    .line 153
    instance-of v0, p0, Lde/telekom/epub/reader/ReaderOpeningActivity;

    if-eqz v0, :cond_17

    .line 154
    move-object v0, p0

    check-cast v0, Lde/telekom/epub/reader/ReaderOpeningActivity;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    const/4 p1, 0x0

    invoke-virtual {v0, v1, v2, p0, p1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->startReader(JLandroid/app/Activity;Z)V
    :try_end_17
    .catchall {:try_start_5 .. :try_end_17} :catchall_18

    .line 158
    :cond_17
    goto :goto_20

    .line 156
    :catchall_18
    move-exception p0

    .line 157
    const-string p1, "TOLINO_LAYOUT"

    const-string v0, "open failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 159
    :goto_20
    return-void

    .line 150
    :cond_21
    :goto_21
    return-void
.end method

.method private static pagesLeftText(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;
    .registers 5

    .line 203
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 204
    :cond_5
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPageCount()I

    move-result v1

    .line 205
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getCurrentDisplayedPageNumber()I

    move-result v2

    .line 206
    const/4 v3, 0x1

    if-le v1, v3, :cond_4b

    if-ltz v2, :cond_4b

    if-gt v2, v1, :cond_4b

    .line 207
    if-lez v2, :cond_17

    goto :goto_18

    :cond_17
    const/4 v2, 0x1

    .line 208
    :goto_18
    const/4 v0, 0x0

    sub-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 209
    invoke-static {p0}, Lde/telekom/epub/ui/activities/HomeLayouts;->minsLeft(Lde/telekom/epub/business/beans/BeanDeliverable;)I

    move-result p0

    .line 210
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    if-ne v0, v3, :cond_30

    const-string v0, " page left"

    goto :goto_32

    :cond_30
    const-string v0, " pages left"

    :goto_32
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 ~"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " min left"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 212
    :cond_4b
    return-object v0
.end method

.method private static pagesReadText(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;
    .registers 4

    .line 191
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 192
    :cond_5
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPageCount()I

    move-result v1

    .line 193
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getCurrentDisplayedPageNumber()I

    move-result p0

    .line 194
    const/4 v2, 0x1

    if-le v1, v2, :cond_36

    if-ltz p0, :cond_36

    if-gt p0, v1, :cond_36

    .line 195
    if-lez p0, :cond_17

    goto :goto_18

    :cond_17
    const/4 p0, 0x1

    .line 196
    :goto_18
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " of "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " pages read"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 198
    :cond_36
    return-object v0
.end method

.method private static recycle(Landroid/view/View;)V
    .registers 4

    .line 98
    if-nez p0, :cond_3

    return-void

    .line 99
    :cond_3
    instance-of v0, p0, Landroid/widget/ImageView;

    if-eqz v0, :cond_29

    .line 100
    move-object v0, p0

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 101
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 102
    instance-of v0, v1, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_29

    .line 103
    check-cast v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 104
    if-eqz v0, :cond_29

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_29

    .line 105
    :try_start_24
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_27
    .catchall {:try_start_24 .. :try_end_27} :catchall_28

    goto :goto_29

    :catchall_28
    move-exception v0

    .line 109
    :cond_29
    :goto_29
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_40

    .line 110
    check-cast p0, Landroid/view/ViewGroup;

    .line 111
    const/4 v0, 0x0

    :goto_30
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_40

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->recycle(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_30

    .line 113
    :cond_40
    return-void
.end method

.method private static render(Landroid/app/Activity;)V
    .registers 9

    .line 303
    const-string v0, "home_activity_layout_host"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->find(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 304
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-nez v1, :cond_b

    return-void

    .line 305
    :cond_b
    check-cast v0, Landroid/view/ViewGroup;

    .line 306
    const-string v1, "home_activity_app_area_first_part_paging"

    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->find(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 307
    invoke-static {p0}, Lde/telekom/epub/ui/activities/HomeLayouts;->mode(Landroid/content/Context;)I

    move-result v2

    .line 308
    sput v2, Lde/telekom/epub/ui/activities/HomeLayouts;->appliedMode:I

    .line 309
    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->clearHost(Landroid/view/ViewGroup;)V

    .line 310
    const/4 v3, -0x1

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->setBackgroundColor(I)V

    .line 311
    const/16 v4, 0x8

    const/4 v5, 0x0

    if-nez v2, :cond_2e

    .line 312
    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 313
    if-eqz v1, :cond_2d

    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    .line 314
    :cond_2d
    return-void

    .line 316
    :cond_2e
    if-eqz v1, :cond_33

    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    .line 317
    :cond_33
    invoke-virtual {v0, v5}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 319
    sget-object v1, Lde/telekom/epub/ui/activities/HomeLayouts;->books:Ljava/util/List;

    .line 320
    const-string v4, "layout"

    if-eqz v1, :cond_95

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_43

    goto :goto_95

    .line 329
    :cond_43
    const/4 v1, 0x1

    if-lt v2, v1, :cond_94

    sget-object v1, Lde/telekom/epub/ui/activities/HomeLayouts;->LAYOUT_NAMES:[Ljava/lang/String;

    array-length v6, v1

    if-lt v2, v6, :cond_4c

    goto :goto_94

    .line 330
    :cond_4c
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "home_layout_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    aget-object v1, v1, v2

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v4, v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 331
    if-nez v1, :cond_68

    return-void

    .line 332
    :cond_68
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    invoke-virtual {v4, v1, v0, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 333
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 335
    packed-switch v2, :pswitch_data_b2

    goto :goto_93

    .line 341
    :pswitch_7c
    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->bindStats(Landroid/app/Activity;Landroid/view/View;)V

    goto :goto_93

    .line 340
    :pswitch_80
    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->bindZen(Landroid/app/Activity;Landroid/view/View;)V

    goto :goto_93

    .line 339
    :pswitch_84
    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->bindQuote(Landroid/app/Activity;Landroid/view/View;)V

    goto :goto_93

    .line 338
    :pswitch_88
    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->bindFocus(Landroid/app/Activity;Landroid/view/View;)V

    goto :goto_93

    .line 337
    :pswitch_8c
    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->bindList(Landroid/app/Activity;Landroid/view/View;)V

    goto :goto_93

    .line 336
    :pswitch_90
    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->bindEditorial(Landroid/app/Activity;Landroid/view/View;)V

    .line 344
    :goto_93
    return-void

    .line 329
    :cond_94
    :goto_94
    return-void

    .line 321
    :cond_95
    :goto_95
    const-string v1, "home_layout_empty"

    invoke-static {p0, v4, v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 322
    if-nez v1, :cond_9e

    return-void

    .line 323
    :cond_9e
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    invoke-virtual {v2, v1, v0, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 324
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 326
    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->bindEmpty(Landroid/app/Activity;Landroid/view/View;)V

    .line 327
    return-void

    :pswitch_data_b2
    .packed-switch 0x1
        :pswitch_90
        :pswitch_8c
        :pswitch_88
        :pswitch_84
        :pswitch_80
        :pswitch_7c
    .end packed-switch
.end method

.method private static res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .registers 4

    .line 66
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p2, p1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static restoreClassic(Landroid/app/Activity;)V
    .registers 3

    .line 292
    const-string v0, "home_activity_layout_host"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->find(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 293
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_15

    .line 294
    move-object v1, v0

    check-cast v1, Landroid/view/ViewGroup;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->clearHost(Landroid/view/ViewGroup;)V

    .line 295
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 297
    :cond_15
    const-string v0, "home_activity_app_area_first_part_paging"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->find(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 298
    const/4 v0, 0x0

    if-eqz p0, :cond_21

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 299
    :cond_21
    sput v0, Lde/telekom/epub/ui/activities/HomeLayouts;->appliedMode:I

    .line 300
    return-void
.end method

.method public static setMode(Landroid/content/Context;I)V
    .registers 4

    .line 60
    const/4 v0, 0x0

    if-ltz p1, :cond_8

    sget-object v1, Lde/telekom/epub/ui/activities/HomeLayouts;->LAYOUT_NAMES:[Ljava/lang/String;

    array-length v1, v1

    if-lt p1, v1, :cond_9

    :cond_8
    const/4 p1, 0x0

    .line 61
    :cond_9
    const-string v1, "tolino_home"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 62
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "home_layout_mode"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 63
    return-void
.end method

.method private static setTxt(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 87
    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/HomeLayouts;->v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 88
    instance-of p1, p0, Landroid/widget/TextView;

    if-eqz p1, :cond_11

    check-cast p0, Landroid/widget/TextView;

    if-nez p2, :cond_e

    const-string p2, ""

    :cond_e
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 89
    :cond_11
    return-void
.end method

.method private static statusShort(Lde/telekom/epub/ui/activities/HomeLayouts$Item;)Ljava/lang/String;
    .registers 2

    .line 162
    iget v0, p0, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->pct:I

    if-gtz v0, :cond_7

    const-string p0, "NEW"

    goto :goto_1c

    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget p0, p0, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->pct:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "%"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_1c
    return-object p0
.end method

.method private static str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 608
    const-string v0, "string"

    invoke-static {p0, v0, p1}, Lde/telekom/epub/ui/activities/HomeLayouts;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 609
    if-nez p1, :cond_b

    const-string p0, ""

    goto :goto_f

    :cond_b
    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    :goto_f
    return-object p0
.end method

.method private static v(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .registers 5

    .line 76
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 77
    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "id"

    invoke-static {v1, v2, p1}, Lde/telekom/epub/ui/activities/HomeLayouts;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 78
    if-nez p1, :cond_11

    goto :goto_15

    :cond_11
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    :goto_15
    return-object v0
.end method
