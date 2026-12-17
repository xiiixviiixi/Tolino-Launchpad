.class public Lde/telekom/epub/ui/views/MenuSliderInfoBubble;
.super Landroid/widget/LinearLayout;
.source "MenuSliderInfoBubble.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;
    }
.end annotation


# static fields
.field public static final GONE:I = 0x0

.field public static final INVISIBLE:I = 0x2

.field protected static final LOG_TAG:Ljava/lang/String;

.field public static final VISIBLE:I = 0x1


# instance fields
.field private bubble:Landroid/widget/LinearLayout;

.field private bubbleHeight:I

.field private bubbleIconPaddingBottom:I

.field private bubbleIconPaddingTop:I

.field private bubbleIndicatorBottom:Landroid/widget/ImageView;

.field private bubbleIndicatorEnabled:Z

.field private bubbleIndicatorHeight:I

.field private bubbleIndicatorTop:Landroid/widget/ImageView;

.field private bubbleIndicatorWidth:I

.field private bubbleLabelTextCentered:Z

.field private bubbleWidth:I

.field private context:Landroid/content/Context;

.field private currentXPosition:I

.field private currentYPosition:I

.field private firstLabel:Lde/telekom/epub/ui/views/TelekomTextView;

.field private iconOverlayImage:Landroid/graphics/drawable/Drawable;

.field private iconScaleXY:Z

.field private iconView:Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;

.field private indicatorLeft:I

.field private isIndicatorOnTop:Z

.field final scale:F

.field private scrollHeight:I

.field private scrollWidth:I

.field private secondLabel:Lde/telekom/epub/ui/views/TelekomTextView;

.field private textArea:Landroid/widget/LinearLayout;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 197
    const-class v0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 248
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 237
    iput-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->iconOverlayImage:Landroid/graphics/drawable/Drawable;

    const/4 v0, 0x0

    .line 249
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setWillNotDraw(Z)V

    .line 250
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->context:Landroid/content/Context;

    .line 251
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->scale:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 294
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 237
    iput-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->iconOverlayImage:Landroid/graphics/drawable/Drawable;

    const/4 v0, 0x0

    .line 295
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setWillNotDraw(Z)V

    .line 296
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->context:Landroid/content/Context;

    .line 297
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->scale:F

    .line 298
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/views/MenuSliderInfoBubble;)Z
    .locals 0

    .line 122
    iget-boolean p0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->iconScaleXY:Z

    return p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/views/MenuSliderInfoBubble;)I
    .locals 0

    .line 122
    iget p0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIconPaddingBottom:I

    return p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/views/MenuSliderInfoBubble;)I
    .locals 0

    .line 122
    iget p0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIconPaddingTop:I

    return p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/views/MenuSliderInfoBubble;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 122
    iget-object p0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->iconOverlayImage:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method private getParameterFromXml(Landroid/util/AttributeSet;)V
    .locals 11

    .line 467
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->context:Landroid/content/Context;

    sget-object v1, Lde/telekom/epub/R$styleable;->MenuSliderInfoBubble:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, -0x1

    .line 471
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    if-le v2, v1, :cond_0

    .line 473
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setBubbleBackgroundImageResource(I)V

    :cond_0
    const/16 v2, 0x10

    .line 477
    invoke-virtual {p1, v2, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    if-le v2, v1, :cond_1

    .line 480
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setBubbleIndicatorBottomImageResource(I)V

    :cond_1
    const/16 v2, 0x12

    .line 484
    invoke-virtual {p1, v2, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    if-le v2, v1, :cond_2

    .line 487
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setBubbleIndicatorTopImageResource(I)V

    :cond_2
    const/16 v2, 0xa

    .line 491
    invoke-virtual {p1, v2, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    if-le v2, v1, :cond_3

    .line 494
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->iconOverlayImage:Landroid/graphics/drawable/Drawable;

    :cond_3
    const/16 v2, 0xd

    .line 497
    invoke-virtual {p1, v2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    iput-boolean v2, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->iconScaleXY:Z

    const/16 v2, 0x13

    .line 499
    invoke-virtual {p1, v2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 502
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->showBubbleIndicator()V

    goto :goto_0

    .line 504
    :cond_4
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->hideBubbleIndicator()V

    :goto_0
    const/16 v2, 0x14

    const/high16 v3, -0x40800000    # -1.0f

    .line 508
    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v2

    float-to-int v2, v2

    const/16 v4, 0x11

    .line 510
    invoke-virtual {p1, v4, v3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v3

    float-to-int v3, v3

    const/4 v4, -0x2

    const/4 v5, 0x1

    if-ge v2, v5, :cond_5

    const/4 v2, -0x2

    :cond_5
    if-ge v3, v5, :cond_6

    const/4 v3, -0x2

    .line 518
    :cond_6
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 519
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setBubbleIndicatorLayoutParameter(Landroid/widget/LinearLayout$LayoutParams;)V

    const/16 v2, 0x1b

    .line 522
    invoke-virtual {p1, v2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    const/16 v3, 0x15

    const/4 v4, 0x0

    .line 525
    invoke-virtual {p1, v3, v4}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v3

    float-to-int v3, v3

    const/16 v6, 0x8

    .line 527
    invoke-virtual {p1, v6, v4}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v6

    float-to-int v6, v6

    if-eqz v2, :cond_7

    .line 530
    iget-object v2, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->textArea:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 531
    iget-object v2, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->firstLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v2, v0, v0, v3, v6}, Lde/telekom/epub/ui/views/TelekomTextView;->setPadding(IIII)V

    .line 532
    iget-object v2, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->secondLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v2, v0, v0, v0, v6}, Lde/telekom/epub/ui/views/TelekomTextView;->setPadding(IIII)V

    goto :goto_1

    .line 534
    :cond_7
    iget-object v2, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->textArea:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 535
    iget-object v2, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->firstLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v2, v0, v0, v0, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setPadding(IIII)V

    .line 536
    iget-object v2, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->secondLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v2, v0, v0, v0, v6}, Lde/telekom/epub/ui/views/TelekomTextView;->setPadding(IIII)V

    :goto_1
    const/4 v2, 0x5

    .line 540
    invoke-virtual {p1, v2, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    const-string v3, " "

    if-le v2, v1, :cond_8

    .line 543
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setBubbleFirstLabelText(I)V

    goto :goto_2

    .line 545
    :cond_8
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setBubbleFirstLabelText(Ljava/lang/String;)V

    :goto_2
    const/4 v2, 0x3

    .line 549
    iget v6, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->scale:F

    const/high16 v7, 0x41400000    # 12.0f

    mul-float v6, v6, v7

    const/high16 v8, 0x3f000000    # 0.5f

    add-float/2addr v6, v8

    invoke-virtual {p1, v2, v6}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v2

    float-to-int v2, v2

    if-le v2, v1, :cond_9

    .line 552
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setBubbleFirstLabelSize(I)V

    :cond_9
    const/4 v2, 0x2

    const/high16 v6, -0x1000000

    .line 556
    invoke-virtual {p1, v2, v6}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v2

    .line 558
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setBubbleFirstLabelColor(I)V

    .line 561
    invoke-virtual {p1, v5, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    .line 563
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setBubbleFirstLabelBold(Z)V

    const/4 v2, 0x7

    .line 566
    iget v9, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->scale:F

    const/high16 v10, 0x42c80000    # 100.0f

    mul-float v9, v9, v10

    add-float/2addr v9, v8

    invoke-virtual {p1, v2, v9}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v2

    float-to-int v2, v2

    if-le v2, v1, :cond_a

    .line 569
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setBubbleFirstLabelWidth(I)V

    :cond_a
    const/4 v2, 0x6

    .line 572
    invoke-virtual {p1, v2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setFirstLableVisibility(I)V

    const/16 v2, 0x20

    .line 576
    invoke-virtual {p1, v2, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    if-le v2, v1, :cond_b

    .line 579
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setBubbleSecondLabelText(I)V

    goto :goto_3

    .line 581
    :cond_b
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setBubbleSecondLabelText(Ljava/lang/String;)V

    :goto_3
    const/16 v2, 0x1e

    .line 585
    iget v3, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->scale:F

    mul-float v3, v3, v7

    add-float/2addr v3, v8

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v2

    float-to-int v2, v2

    if-le v2, v1, :cond_c

    .line 588
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setBubbleSecondLabelSize(I)V

    :cond_c
    const/16 v2, 0x1d

    .line 592
    invoke-virtual {p1, v2, v6}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v2

    .line 594
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setBubbleSecondLabelColor(I)V

    const/16 v2, 0x1c

    .line 597
    invoke-virtual {p1, v2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    .line 599
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setBubbleSecondLabelBold(Z)V

    const/16 v2, 0x22

    .line 602
    iget v3, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->scale:F

    mul-float v3, v3, v10

    add-float/2addr v3, v8

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v2

    float-to-int v2, v2

    if-le v2, v1, :cond_d

    .line 605
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setBubbleSecondLabelWidth(I)V

    :cond_d
    const/16 v2, 0x21

    .line 608
    invoke-virtual {p1, v2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setSecondLableVisibility(I)V

    const/16 v2, 0x1a

    .line 611
    invoke-virtual {p1, v2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 614
    invoke-virtual {p0, v5}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setBubbleLabelTextCentered(Z)V

    :cond_e
    const/16 v2, 0xe

    .line 617
    invoke-virtual {p1, v2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setIconVisibility(I)V

    const/16 v0, 0xf

    .line 620
    invoke-virtual {p1, v0, v4}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    if-le v0, v1, :cond_f

    .line 623
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setBubbleIconWidth(I)V

    :cond_f
    const/16 v0, 0xb

    .line 626
    invoke-virtual {p1, v0, v4}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    if-le v0, v1, :cond_10

    .line 629
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setBubbleIconPaddingBottom(I)V

    :cond_10
    const/16 v0, 0xc

    .line 632
    invoke-virtual {p1, v0, v4}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    if-le v0, v1, :cond_11

    .line 635
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setBubbleIconPaddingTop(I)V

    :cond_11
    const/16 v0, 0x9

    .line 638
    invoke-virtual {p1, v0, v4}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    if-le v0, v1, :cond_12

    .line 641
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setBubbleIconHeight(I)V

    :cond_12
    const/4 v0, 0x4

    .line 644
    invoke-virtual {p1, v0, v5}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    invoke-static {v0}, Lde/telekom/epub/ui/utils/TelekomTypeface;->getTelekomTypefaceById(I)Lde/telekom/epub/ui/utils/TelekomTypeface;

    move-result-object v0

    const/16 v1, 0x1f

    .line 646
    invoke-virtual {p1, v1, v5}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v1

    invoke-static {v1}, Lde/telekom/epub/ui/utils/TelekomTypeface;->getTelekomTypefaceById(I)Lde/telekom/epub/ui/utils/TelekomTypeface;

    move-result-object v1

    .line 649
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setBubbleFirstLabelTypeface(Lde/telekom/epub/ui/utils/TelekomTypeface;)V

    .line 650
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setBubbleSecondLabelTypeface(Lde/telekom/epub/ui/utils/TelekomTypeface;)V

    const/16 v0, 0x19

    .line 652
    invoke-virtual {p1, v0, v4}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    const/16 v1, 0x16

    .line 654
    invoke-virtual {p1, v1, v4}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v1

    float-to-int v1, v1

    const/16 v2, 0x17

    .line 656
    invoke-virtual {p1, v2, v4}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v2

    float-to-int v2, v2

    const/16 v3, 0x18

    .line 658
    invoke-virtual {p1, v3, v4}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v3

    float-to-int v3, v3

    .line 661
    invoke-virtual {p0, v2, v0, v3, v1}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setTextAreaPadding(IIII)V

    .line 664
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private init(Landroid/util/AttributeSet;)V
    .locals 0

    .line 678
    invoke-direct {p0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->initBubbleIndicator()V

    .line 679
    invoke-direct {p0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->initTextViews()V

    .line 680
    invoke-direct {p0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->initIconView()V

    .line 681
    invoke-direct {p0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->initInfoBubble()V

    .line 682
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->getParameterFromXml(Landroid/util/AttributeSet;)V

    return-void
.end method

.method private initBubbleIndicator()V
    .locals 3

    .line 687
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorBottom:Landroid/widget/ImageView;

    .line 688
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 690
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorTop:Landroid/widget/ImageView;

    .line 691
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private initIconView()V
    .locals 2

    .line 697
    new-instance v0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;

    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->context:Landroid/content/Context;

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;-><init>(Lde/telekom/epub/ui/views/MenuSliderInfoBubble;Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->iconView:Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;

    .line 698
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v1, 0x1

    .line 699
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 700
    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->iconView:Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private initInfoBubble()V
    .locals 3

    .line 705
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubble:Landroid/widget/LinearLayout;

    .line 706
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v1, 0x1

    .line 708
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 709
    iget-object v2, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubble:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 710
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubble:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 712
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubble:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorTop:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 713
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubble:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->iconView:Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 714
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubble:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->textArea:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 715
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubble:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorBottom:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 717
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubble:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->addView(Landroid/view/View;)V

    return-void
.end method

.method private initTextViews()V
    .locals 3

    .line 722
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->textArea:Landroid/widget/LinearLayout;

    .line 724
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 726
    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->textArea:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 728
    new-instance v0, Lde/telekom/epub/ui/views/TelekomTextView;

    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->firstLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    .line 729
    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setSingleLine()V

    .line 730
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->firstLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 732
    new-instance v0, Lde/telekom/epub/ui/views/TelekomTextView;

    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->secondLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    .line 733
    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setSingleLine()V

    .line 734
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->secondLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 736
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->textArea:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->firstLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 737
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->textArea:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->secondLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    return-void
.end method

.method private layoutBubbleIndicator(Z)V
    .locals 4

    .line 751
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->isIndicatorOnTop:Z

    .line 752
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorEnabled:Z

    const/4 v1, 0x4

    if-nez v0, :cond_0

    .line 753
    iget-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorTop:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 754
    iget-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorBottom:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    :cond_0
    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 758
    iget-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorTop:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 759
    iget-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorBottom:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 760
    iget-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorTop:Landroid/widget/ImageView;

    iget v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->indicatorLeft:I

    invoke-virtual {p1}, Landroid/widget/ImageView;->getTop()I

    move-result v1

    iget v2, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->indicatorLeft:I

    iget-object v3, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorTop:Landroid/widget/ImageView;

    .line 761
    invoke-virtual {v3}, Landroid/widget/ImageView;->getWidth()I

    move-result v3

    add-int/2addr v2, v3

    iget-object v3, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorTop:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getBottom()I

    move-result v3

    .line 760
    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/widget/ImageView;->layout(IIII)V

    goto :goto_0

    .line 763
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorTop:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 764
    iget-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorBottom:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 765
    iget-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorBottom:Landroid/widget/ImageView;

    iget v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->indicatorLeft:I

    invoke-virtual {p1}, Landroid/widget/ImageView;->getTop()I

    move-result v1

    iget v2, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->indicatorLeft:I

    iget-object v3, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorBottom:Landroid/widget/ImageView;

    .line 766
    invoke-virtual {v3}, Landroid/widget/ImageView;->getWidth()I

    move-result v3

    add-int/2addr v2, v3

    iget-object v3, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorBottom:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getBottom()I

    move-result v3

    .line 765
    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/widget/ImageView;->layout(IIII)V

    :goto_0
    return-void
.end method

.method private setBubbleElementVisibility(ILandroid/view/View;)V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x2

    if-eqz p1, :cond_1

    if-eq p1, v1, :cond_1

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 886
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "must be VISIBLE,INVISIBLE or GONE"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    if-eqz p2, :cond_4

    if-nez p1, :cond_2

    const/16 p1, 0x8

    .line 876
    invoke-virtual {p2, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    :cond_2
    if-ne p1, v0, :cond_3

    const/4 p1, 0x0

    .line 878
    invoke-virtual {p2, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    :cond_3
    if-ne p1, v1, :cond_4

    const/4 p1, 0x4

    .line 880
    invoke-virtual {p2, p1}, Landroid/view/View;->setVisibility(I)V

    .line 883
    :cond_4
    :goto_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->requestLayout()V

    .line 884
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->invalidate()V

    return-void
.end method


# virtual methods
.method public getBubbleBackgroundImageResource()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 308
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubble:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method public getBubbleFirstLabelColor()Landroid/content/res/ColorStateList;
    .locals 1

    .line 320
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->firstLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomTextView;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object v0

    return-object v0
.end method

.method public getBubbleFirstLabelSize()F
    .locals 1

    .line 332
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->firstLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomTextView;->getTextSize()F

    move-result v0

    return v0
.end method

.method public getBubbleFirstLabelText()Ljava/lang/String;
    .locals 1

    .line 342
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->firstLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getBubbleFirstLabelWidth()I
    .locals 1

    .line 354
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->firstLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomTextView;->getWidth()I

    move-result v0

    return v0
.end method

.method public getBubbleHeight()I
    .locals 1

    .line 359
    iget v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleHeight:I

    return v0
.end method

.method public getBubbleIconHeight()I
    .locals 1

    .line 364
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->iconView:Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    return v0
.end method

.method public getBubbleIconPaddingBottom()I
    .locals 1

    .line 369
    iget v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIconPaddingBottom:I

    return v0
.end method

.method public getBubbleIconPaddingTop()I
    .locals 1

    .line 374
    iget v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIconPaddingTop:I

    return v0
.end method

.method public getBubbleIconWidth()I
    .locals 1

    .line 379
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->iconView:Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    return v0
.end method

.method public getBubbleIndicatorBottomImageDrawable()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 389
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorBottom:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method public getBubbleIndicatorLayoutParameter()Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .line 399
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorBottom:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public getBubbleIndicatorTopImageDrawable()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 409
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorTop:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method public getBubbleSecondLabelColor()Landroid/content/res/ColorStateList;
    .locals 1

    .line 421
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->secondLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomTextView;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object v0

    return-object v0
.end method

.method public getBubbleSecondLabelSize()F
    .locals 1

    .line 433
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->secondLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomTextView;->getTextSize()F

    move-result v0

    return v0
.end method

.method public getBubbleSecondLabelText()Ljava/lang/String;
    .locals 1

    .line 443
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->secondLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getBubbleSecondLabelWidth()I
    .locals 1

    .line 455
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->secondLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomTextView;->getWidth()I

    move-result v0

    return v0
.end method

.method public getBubbleWidth()I
    .locals 1

    .line 460
    iget v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleWidth:I

    return v0
.end method

.method public hideBubbleIndicator()V
    .locals 1

    const/4 v0, 0x0

    .line 672
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorEnabled:Z

    .line 673
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->isIndicatorOnTop:Z

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->layoutBubbleIndicator(Z)V

    return-void
.end method

.method public isBubbleLabelTextCentered()Z
    .locals 1

    .line 746
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleLabelTextCentered:Z

    return v0
.end method

.method public moveTo(IIIZ)Z
    .locals 4

    .line 782
    iput p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->currentXPosition:I

    .line 783
    iput p2, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->currentYPosition:I

    .line 786
    iget v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleWidth:I

    div-int/lit8 v1, v0, 0x2

    sub-int/2addr p1, v1

    neg-int p1, p1

    .line 787
    iget v1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleHeight:I

    iget v2, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorHeight:I

    sub-int/2addr v1, v2

    sub-int/2addr p2, v1

    neg-int p2, p2

    const/4 v1, 0x0

    if-eqz p4, :cond_3

    if-lez p1, :cond_0

    .line 791
    iget p4, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorWidth:I

    sub-int/2addr v0, p4

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr v0, p1

    iput v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->indicatorLeft:I

    const/4 p1, 0x0

    goto :goto_0

    .line 793
    :cond_0
    iget p4, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->scrollWidth:I

    sub-int v2, p4, v0

    neg-int v2, v2

    if-ge p1, v2, :cond_1

    .line 794
    iget v2, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorWidth:I

    sub-int v2, v0, v2

    div-int/lit8 v2, v2, 0x2

    sub-int v3, p4, v0

    add-int/2addr p1, v3

    sub-int/2addr v2, p1

    iput v2, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->indicatorLeft:I

    sub-int/2addr p4, v0

    neg-int p1, p4

    goto :goto_0

    .line 797
    :cond_1
    iget p4, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorWidth:I

    sub-int/2addr v0, p4

    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->indicatorLeft:I

    :goto_0
    add-int p4, p2, p3

    if-lez p4, :cond_2

    sub-int/2addr p2, p3

    .line 800
    iget p3, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleHeight:I

    iget p4, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorHeight:I

    sub-int/2addr p3, p4

    sub-int p4, p2, p3

    const/4 p2, 0x1

    const/4 v1, 0x1

    .line 807
    :cond_2
    iget p2, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->scrollHeight:I

    iget p3, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleHeight:I

    sub-int v0, p2, p3

    iget v2, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorHeight:I

    add-int/2addr v0, v2

    neg-int v0, v0

    if-ge p4, v0, :cond_4

    sub-int/2addr p2, p3

    add-int/2addr p2, v2

    neg-int p4, p2

    goto :goto_1

    :cond_3
    add-int p4, p2, p3

    .line 814
    :cond_4
    :goto_1
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->layoutBubbleIndicator(Z)V

    .line 815
    invoke-virtual {p0, p1, p4}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->scrollTo(II)V

    return v1
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 825
    invoke-super/range {p0 .. p5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V

    if-eqz p1, :cond_0

    .line 827
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->getWidth()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->scrollWidth:I

    .line 828
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->getHeight()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->scrollHeight:I

    .line 829
    iget-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubble:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getWidth()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleWidth:I

    .line 830
    iget-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubble:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getHeight()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleHeight:I

    .line 831
    iget-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorBottom:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getWidth()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorWidth:I

    .line 832
    iget-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorBottom:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getHeight()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorHeight:I

    .line 833
    iget p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->currentXPosition:I

    iget p2, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->currentYPosition:I

    const/4 p3, 0x0

    const/4 p4, 0x1

    invoke-virtual {p0, p1, p2, p3, p4}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->moveTo(IIIZ)Z

    :cond_0
    return-void
.end method

.method public setBubbleBackgroundColor(I)V
    .locals 1

    .line 845
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubble:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    return-void
.end method

.method public setBubbleBackgroundImageDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 856
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubble:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setBubbleBackgroundImageResource(I)V
    .locals 1

    .line 867
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubble:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    return-void
.end method

.method public setBubbleFirstLabelBold(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 901
    iget-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->firstLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_0

    .line 903
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->firstLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setTypeface(Landroid/graphics/Typeface;)V

    :goto_0
    return-void
.end method

.method public setBubbleFirstLabelColor(I)V
    .locals 1

    .line 917
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->firstLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextColor(I)V

    return-void
.end method

.method public setBubbleFirstLabelSize(I)V
    .locals 2

    .line 930
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->firstLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    int-to-float p1, p1

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextSize(IF)V

    return-void
.end method

.method public setBubbleFirstLabelText(I)V
    .locals 1

    .line 943
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->firstLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(I)V

    return-void
.end method

.method public setBubbleFirstLabelText(Ljava/lang/String;)V
    .locals 1

    .line 954
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->firstLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setBubbleFirstLabelTypeface(Lde/telekom/epub/ui/utils/TelekomTypeface;)V
    .locals 1

    .line 959
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->firstLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTelekomTypeface(Lde/telekom/epub/ui/utils/TelekomTypeface;)V

    return-void
.end method

.method public setBubbleFirstLabelWidth(I)V
    .locals 3

    if-lez p1, :cond_0

    .line 973
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->firstLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, p1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    return-void
.end method

.method public setBubbleIconHeight(I)V
    .locals 2

    if-lez p1, :cond_0

    .line 980
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->iconView:Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIconPaddingBottom:I

    add-int/2addr p1, v1

    iget v1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIconPaddingTop:I

    add-int/2addr p1, v1

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_0
    return-void
.end method

.method public setBubbleIconPaddingBottom(I)V
    .locals 0

    .line 986
    iput p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIconPaddingBottom:I

    return-void
.end method

.method public setBubbleIconPaddingTop(I)V
    .locals 0

    .line 991
    iput p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIconPaddingTop:I

    return-void
.end method

.method public setBubbleIconWidth(I)V
    .locals 1

    if-lez p1, :cond_0

    .line 997
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->iconView:Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    :cond_0
    return-void
.end method

.method public setBubbleIndicatorBottomImageBitmap(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 1009
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorBottom:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public setBubbleIndicatorBottomImageDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 1020
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorBottom:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setBubbleIndicatorBottomImageResource(I)V
    .locals 1

    .line 1031
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorBottom:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method public setBubbleIndicatorLayoutParameter(Landroid/widget/LinearLayout$LayoutParams;)V
    .locals 1

    .line 1042
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorBottom:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1043
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorTop:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setBubbleIndicatorTopImageBitmap(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 1054
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorTop:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public setBubbleIndicatorTopImageDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 1065
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorTop:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setBubbleIndicatorTopImageResource(I)V
    .locals 1

    .line 1076
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorTop:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method public setBubbleLabelTextCentered(Z)V
    .locals 1

    .line 1085
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleLabelTextCentered:Z

    if-eqz p1, :cond_0

    .line 1087
    iget-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->firstLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setGravity(I)V

    .line 1088
    iget-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->secondLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setGravity(I)V

    goto :goto_0

    .line 1090
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->firstLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setGravity(I)V

    .line 1091
    iget-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->secondLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setGravity(I)V

    :goto_0
    return-void
.end method

.method public setBubbleSecondLabelBold(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 1106
    iget-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->secondLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_0

    .line 1108
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->secondLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setTypeface(Landroid/graphics/Typeface;)V

    :goto_0
    return-void
.end method

.method public setBubbleSecondLabelColor(I)V
    .locals 1

    .line 1122
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->secondLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextColor(I)V

    return-void
.end method

.method public setBubbleSecondLabelSize(I)V
    .locals 2

    .line 1135
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->secondLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    int-to-float p1, p1

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextSize(IF)V

    return-void
.end method

.method public setBubbleSecondLabelText(I)V
    .locals 1

    .line 1148
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->secondLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(I)V

    return-void
.end method

.method public setBubbleSecondLabelText(Ljava/lang/String;)V
    .locals 1

    .line 1159
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->secondLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setBubbleSecondLabelTypeface(Lde/telekom/epub/ui/utils/TelekomTypeface;)V
    .locals 1

    .line 1164
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->secondLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTelekomTypeface(Lde/telekom/epub/ui/utils/TelekomTypeface;)V

    return-void
.end method

.method public setBubbleSecondLabelWidth(I)V
    .locals 3

    if-lez p1, :cond_0

    .line 1178
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->secondLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, p1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    return-void
.end method

.method public setFirstLableVisibility(I)V
    .locals 1

    .line 1184
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->firstLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setBubbleElementVisibility(ILandroid/view/View;)V

    return-void
.end method

.method public setIconBitmap(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 1194
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->iconView:Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 1196
    iget-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->iconView:Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->postInvalidate()V

    .line 1197
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->postInvalidate()V

    return-void
.end method

.method public setIconVisibility(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 1211
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->iconView:Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;

    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setBubbleElementVisibility(ILandroid/view/View;)V

    return-void
.end method

.method public setSecondLableVisibility(I)V
    .locals 1

    .line 1216
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->secondLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->setBubbleElementVisibility(ILandroid/view/View;)V

    return-void
.end method

.method public setTextAreaPadding(IIII)V
    .locals 1

    .line 1227
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->textArea:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1228
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->requestLayout()V

    .line 1229
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->invalidate()V

    return-void
.end method

.method public showBubbleIndicator()V
    .locals 1

    const/4 v0, 0x1

    .line 1237
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->bubbleIndicatorEnabled:Z

    .line 1238
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->isIndicatorOnTop:Z

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->layoutBubbleIndicator(Z)V

    return-void
.end method
