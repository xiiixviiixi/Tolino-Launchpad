.class public Lde/telekom/epub/ui/views/ContextMenu;
.super Landroid/widget/LinearLayout;
.source "ContextMenu.java"


# instance fields
.field private contentArea:Landroid/widget/LinearLayout;

.field private contentId:I

.field private final context:Landroid/content/Context;

.field private contextMenu:Landroid/widget/RelativeLayout;

.field private contextMenuBackgroundAttribute:I

.field private contextMenuContent:Landroid/view/View;

.field private contextMenuHandle:Landroid/view/View;

.field private contextMenuHeight:I

.field private contextMenuIndicatorBottom:Landroid/widget/ImageView;

.field private contextMenuIndicatorBottomImageAttribute:I

.field private contextMenuIndicatorEnabled:Z

.field private contextMenuIndicatorHeightAttribute:I

.field private contextMenuIndicatorTop:Landroid/widget/ImageView;

.field private contextMenuIndicatorTopImageAttribute:I

.field private contextMenuIndicatorWidth:I

.field private contextMenuIndicatorWidthAttribute:I

.field private contextMenuWidth:I

.field private currentXPosition:I

.field private currentYOffset:I

.field private currentYPosition:I

.field private forceIndicatorTop:Z

.field private handleId:I

.field private hitTestRect:Landroid/graphics/Rect;

.field private hitTextOffsetPoint:Landroid/graphics/Point;

.field private indicatorLeft:I

.field private initLocationOnScreen:[I

.field private initialized:Z

.field private isIndicatorOnTop:Z

.field private marginOffset:I

.field private readiumRect:Landroid/graphics/Rect;

.field private scrollHeight:I

.field private scrollWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 172
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 114
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->initialized:Z

    .line 115
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->isIndicatorOnTop:Z

    const/4 v1, 0x1

    .line 130
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorEnabled:Z

    .line 131
    iput v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->currentXPosition:I

    .line 132
    iput v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->currentYPosition:I

    .line 134
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->forceIndicatorTop:Z

    .line 137
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 138
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060140

    .line 139
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->marginOffset:I

    .line 140
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->hitTestRect:Landroid/graphics/Rect;

    .line 141
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->hitTextOffsetPoint:Landroid/graphics/Point;

    .line 173
    iput-object p1, p0, Lde/telekom/epub/ui/views/ContextMenu;->context:Landroid/content/Context;

    .line 174
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/views/ContextMenu;->getParameterFromXml(Landroid/util/AttributeSet;)V

    return-void
.end method

.method private getParameterFromXml(Landroid/util/AttributeSet;)V
    .locals 2

    .line 266
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->context:Landroid/content/Context;

    sget-object v1, Lde/telekom/epub/R$styleable;->ContextMenu:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 v0, 0x2

    const/4 v1, -0x1

    .line 269
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->handleId:I

    const/4 v0, 0x1

    .line 272
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contentId:I

    const/4 v0, 0x0

    .line 275
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuBackgroundAttribute:I

    const/4 v0, 0x5

    .line 278
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorTopImageAttribute:I

    const/4 v0, 0x3

    .line 282
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorBottomImageAttribute:I

    const/4 v0, 0x6

    const/high16 v1, -0x40800000    # -1.0f

    .line 286
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorWidthAttribute:I

    const/4 v0, 0x4

    .line 288
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorHeightAttribute:I

    .line 290
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private getViewVisibleRect(Landroid/view/View;)Landroid/graphics/Rect;
    .locals 5

    .line 295
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 296
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 298
    invoke-virtual {p1, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 299
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result p1

    .line 300
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    .line 301
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/views/ContextMenu;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 303
    iget v3, v0, Landroid/graphics/Rect;->left:I

    iget v4, v1, Landroid/graphics/Rect;->left:I

    sub-int/2addr v3, v4

    iput v3, v0, Landroid/graphics/Rect;->left:I

    .line 304
    iget v3, v0, Landroid/graphics/Rect;->left:I

    add-int/2addr v3, p1

    iput v3, v0, Landroid/graphics/Rect;->right:I

    .line 305
    iget p1, v0, Landroid/graphics/Rect;->top:I

    iget v1, v1, Landroid/graphics/Rect;->top:I

    sub-int/2addr p1, v1

    iput p1, v0, Landroid/graphics/Rect;->top:I

    .line 306
    iget p1, v0, Landroid/graphics/Rect;->top:I

    add-int/2addr p1, v2

    iput p1, v0, Landroid/graphics/Rect;->bottom:I

    return-object v0
.end method

.method private init()V
    .locals 2

    .line 331
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->initialized:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 332
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->initialized:Z

    .line 333
    invoke-direct {p0}, Lde/telekom/epub/ui/views/ContextMenu;->initContextMenuIndicator()V

    .line 334
    invoke-direct {p0}, Lde/telekom/epub/ui/views/ContextMenu;->initContextMenuContent()V

    .line 335
    invoke-direct {p0}, Lde/telekom/epub/ui/views/ContextMenu;->initContextMenu()V

    .line 336
    invoke-direct {p0}, Lde/telekom/epub/ui/views/ContextMenu;->setParameterFromXml()V

    .line 337
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenu:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v0

    iget-object v1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorBottom:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    const/4 v1, 0x2

    div-int/2addr v0, v1

    iput v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->indicatorLeft:I

    new-array v0, v1, [I

    .line 339
    iput-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->initLocationOnScreen:[I

    .line 340
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/ContextMenu;->getLocationOnScreen([I)V

    :cond_0
    return-void
.end method

.method private initContextMenu()V
    .locals 3

    .line 347
    new-instance v0, Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lde/telekom/epub/ui/views/ContextMenu;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenu:Landroid/widget/RelativeLayout;

    .line 348
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 351
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenu:Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contentArea:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;I)V

    .line 352
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenu:Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorTop:Landroid/widget/ImageView;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;I)V

    .line 353
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenu:Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorBottom:Landroid/widget/ImageView;

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;I)V

    .line 355
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenu:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/ContextMenu;->addView(Landroid/view/View;)V

    return-void
.end method

.method private initContextMenuContent()V
    .locals 3

    .line 360
    iget v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->handleId:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuHandle:Landroid/view/View;

    .line 361
    iget v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contentId:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuContent:Landroid/view/View;

    .line 363
    iget-object v1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuHandle:Landroid/view/View;

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    .line 367
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ContextMenu;->removeAllViews()V

    .line 369
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lde/telekom/epub/ui/views/ContextMenu;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contentArea:Landroid/widget/LinearLayout;

    .line 370
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 372
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contentArea:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ContextMenu;->getOrientation()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 373
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contentArea:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuHandle:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 374
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contentArea:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuContent:Landroid/view/View;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    return-void

    .line 364
    :cond_0
    new-instance v0, Landroid/view/InflateException;

    const-string v1, "the handle or the content couldn\'t be found in xml"

    invoke-direct {v0, v1}, Landroid/view/InflateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private initContextMenuIndicator()V
    .locals 4

    .line 448
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xa

    .line 450
    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 451
    new-instance v2, Landroid/widget/ImageView;

    iget-object v3, p0, Lde/telekom/epub/ui/views/ContextMenu;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorTop:Landroid/widget/ImageView;

    .line 452
    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 454
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v0, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xc

    .line 456
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 457
    new-instance v1, Landroid/widget/ImageView;

    iget-object v2, p0, Lde/telekom/epub/ui/views/ContextMenu;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorBottom:Landroid/widget/ImageView;

    .line 458
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private layoutContextMenuIndicator(Z)V
    .locals 4

    .line 473
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/ContextMenu;->isIndicatorOnTop:Z

    .line 474
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorEnabled:Z

    const/4 v1, 0x4

    if-nez v0, :cond_0

    .line 475
    iget-object p1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorTop:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 476
    iget-object p1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorBottom:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    :cond_0
    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 480
    iget-object p1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorTop:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 481
    iget-object p1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorBottom:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 482
    iget-object p1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorTop:Landroid/widget/ImageView;

    iget v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->indicatorLeft:I

    invoke-virtual {p1}, Landroid/widget/ImageView;->getTop()I

    move-result v1

    iget v2, p0, Lde/telekom/epub/ui/views/ContextMenu;->indicatorLeft:I

    iget-object v3, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorTop:Landroid/widget/ImageView;

    .line 483
    invoke-virtual {v3}, Landroid/widget/ImageView;->getWidth()I

    move-result v3

    add-int/2addr v2, v3

    iget-object v3, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorTop:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getBottom()I

    move-result v3

    .line 482
    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/widget/ImageView;->layout(IIII)V

    goto :goto_0

    .line 485
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorTop:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 486
    iget-object p1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorBottom:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 487
    iget-object p1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorBottom:Landroid/widget/ImageView;

    iget v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->indicatorLeft:I

    invoke-virtual {p1}, Landroid/widget/ImageView;->getTop()I

    move-result v1

    iget v2, p0, Lde/telekom/epub/ui/views/ContextMenu;->indicatorLeft:I

    iget-object v3, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorBottom:Landroid/widget/ImageView;

    .line 488
    invoke-virtual {v3}, Landroid/widget/ImageView;->getWidth()I

    move-result v3

    add-int/2addr v2, v3

    iget-object v3, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorBottom:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getBottom()I

    move-result v3

    .line 487
    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/widget/ImageView;->layout(IIII)V

    :goto_0
    return-void
.end method

.method private positionContextMenu()V
    .locals 8

    .line 636
    iget v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuWidth:I

    div-int/lit8 v0, v0, 0x2

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ContextMenu;->getScrollX()I

    move-result v1

    sub-int v3, v0, v1

    .line 637
    iget v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuHeight:I

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ContextMenu;->getScrollY()I

    move-result v1

    sub-int v4, v0, v1

    .line 638
    iget-boolean v7, p0, Lde/telekom/epub/ui/views/ContextMenu;->forceIndicatorTop:Z

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Lde/telekom/epub/ui/views/ContextMenu;->moveTo(IIILandroid/graphics/Rect;Z)Z

    return-void
.end method

.method private setParameterFromXml()V
    .locals 4

    .line 784
    iget v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuBackgroundAttribute:I

    const/4 v1, -0x1

    if-le v0, v1, :cond_0

    .line 785
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/ContextMenu;->setContextMenuBackgroundImageResource(I)V

    .line 789
    :cond_0
    iget v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorTopImageAttribute:I

    if-le v0, v1, :cond_1

    .line 790
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/ContextMenu;->setContextMenuIndicatorTopImageResource(I)V

    .line 794
    :cond_1
    iget v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorBottomImageAttribute:I

    if-le v0, v1, :cond_2

    .line 795
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/ContextMenu;->setContextMenuIndicatorBottomImageResource(I)V

    .line 799
    :cond_2
    iget v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorWidthAttribute:I

    const/4 v1, -0x2

    const/4 v2, 0x1

    if-ge v0, v2, :cond_3

    .line 800
    iput v1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorWidthAttribute:I

    .line 802
    :cond_3
    iget v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorHeightAttribute:I

    if-ge v0, v2, :cond_4

    .line 803
    iput v1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorHeightAttribute:I

    .line 805
    :cond_4
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget v1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorWidthAttribute:I

    iget v2, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorHeightAttribute:I

    invoke-direct {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xa

    .line 807
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 809
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    iget v2, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorWidthAttribute:I

    iget v3, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorHeightAttribute:I

    invoke-direct {v1, v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xc

    .line 811
    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 813
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/ContextMenu;->setContextMenuIndicatorTopLayoutParameter(Landroid/widget/RelativeLayout$LayoutParams;)V

    .line 814
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/views/ContextMenu;->setContextMenuIndicatorBottomLayoutParameter(Landroid/widget/RelativeLayout$LayoutParams;)V

    return-void
.end method


# virtual methods
.method public getContent()Landroid/view/View;
    .locals 1

    .line 184
    invoke-direct {p0}, Lde/telekom/epub/ui/views/ContextMenu;->init()V

    .line 185
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuContent:Landroid/view/View;

    return-object v0
.end method

.method public getContextMenuBackgroundImage()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 197
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenu:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method public getContextMenuIndicatorBottomImage()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 210
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorBottom:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method public getContextMenuIndicatorBottomLayoutParameter()Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .line 223
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorBottom:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public getContextMenuIndicatorTopImage()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 236
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorTop:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method public getContextMenuIndicatorTopLayoutParameter()Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .line 249
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorTop:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public getHandle()Landroid/view/View;
    .locals 1

    .line 259
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuHandle:Landroid/view/View;

    return-object v0
.end method

.method public hideContextMenuIndicator()V
    .locals 1

    const/4 v0, 0x0

    .line 315
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorEnabled:Z

    .line 316
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->isIndicatorOnTop:Z

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/views/ContextMenu;->layoutContextMenuIndicator(Z)V

    return-void
.end method

.method public hitTest(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 327
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenu:Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lde/telekom/epub/ui/views/ContextMenu;->hitTestRect:Landroid/graphics/Rect;

    iget-object v2, p0, Lde/telekom/epub/ui/views/ContextMenu;->hitTextOffsetPoint:Landroid/graphics/Point;

    invoke-virtual {v0, v1, v2}, Landroid/widget/RelativeLayout;->getGlobalVisibleRect(Landroid/graphics/Rect;Landroid/graphics/Point;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->hitTestRect:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {v0, v1, p1}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public isContextMenuVisible()Z
    .locals 1

    .line 468
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ContextMenu;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public moveTo(IIILandroid/graphics/Rect;Z)Z
    .locals 5

    .line 505
    iput p1, p0, Lde/telekom/epub/ui/views/ContextMenu;->currentXPosition:I

    .line 506
    iput p2, p0, Lde/telekom/epub/ui/views/ContextMenu;->currentYPosition:I

    .line 507
    iput p3, p0, Lde/telekom/epub/ui/views/ContextMenu;->currentYOffset:I

    .line 508
    iput-boolean p5, p0, Lde/telekom/epub/ui/views/ContextMenu;->forceIndicatorTop:Z

    .line 509
    iput-object p4, p0, Lde/telekom/epub/ui/views/ContextMenu;->readiumRect:Landroid/graphics/Rect;

    .line 511
    iget v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuWidth:I

    div-int/lit8 v1, v0, 0x2

    sub-int/2addr p1, v1

    neg-int p1, p1

    .line 512
    iget v1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuHeight:I

    sub-int/2addr p2, v1

    neg-int p2, p2

    const/4 v1, 0x0

    if-lez p1, :cond_0

    .line 515
    iget v2, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorWidth:I

    sub-int/2addr v0, v2

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr v0, p1

    iput v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->indicatorLeft:I

    const/4 p1, 0x0

    goto :goto_0

    .line 517
    :cond_0
    iget v2, p0, Lde/telekom/epub/ui/views/ContextMenu;->scrollWidth:I

    sub-int v3, v2, v0

    neg-int v3, v3

    if-ge p1, v3, :cond_1

    .line 518
    iget v3, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorWidth:I

    sub-int v3, v0, v3

    div-int/lit8 v3, v3, 0x2

    sub-int v4, v2, v0

    add-int/2addr p1, v4

    sub-int/2addr v3, p1

    iput v3, p0, Lde/telekom/epub/ui/views/ContextMenu;->indicatorLeft:I

    sub-int/2addr v2, v0

    neg-int p1, v2

    goto :goto_0

    .line 522
    :cond_1
    iget v2, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorWidth:I

    sub-int/2addr v0, v2

    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->indicatorLeft:I

    :goto_0
    add-int v0, p2, p3

    const/4 v2, 0x1

    if-gtz v0, :cond_3

    if-eqz p5, :cond_2

    goto :goto_1

    :cond_2
    const/4 p2, 0x0

    goto :goto_3

    :cond_3
    :goto_1
    if-eqz p4, :cond_4

    .line 529
    iget p2, p4, Landroid/graphics/Rect;->bottom:I

    iget p4, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuHeight:I

    sub-int/2addr p2, p4

    neg-int p2, p2

    sub-int/2addr p2, p3

    sub-int/2addr p2, p4

    goto :goto_2

    :cond_4
    sub-int/2addr p2, p3

    .line 531
    iget p3, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuHeight:I

    sub-int/2addr p2, p3

    :goto_2
    move v0, p2

    const/4 p2, 0x1

    .line 539
    :goto_3
    iget p3, p0, Lde/telekom/epub/ui/views/ContextMenu;->scrollHeight:I

    iget p4, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuHeight:I

    sub-int p5, p3, p4

    neg-int p5, p5

    if-ge v0, p5, :cond_5

    sub-int/2addr p3, p4

    neg-int v0, p3

    .line 545
    :cond_5
    iget-object p3, p0, Lde/telekom/epub/ui/views/ContextMenu;->initLocationOnScreen:[I

    aget p4, p3, v1

    add-int/2addr p1, p4

    if-eqz p2, :cond_6

    .line 547
    aget p3, p3, v2

    goto :goto_4

    .line 550
    :cond_6
    iget-object p3, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorTop:Landroid/widget/ImageView;

    invoke-virtual {p3}, Landroid/widget/ImageView;->getTop()I

    move-result p3

    iget-object p4, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorTop:Landroid/widget/ImageView;

    invoke-virtual {p4}, Landroid/widget/ImageView;->getBottom()I

    move-result p4

    sub-int/2addr p3, p4

    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p3

    :goto_4
    add-int/2addr v0, p3

    if-gtz p1, :cond_7

    .line 554
    iget p3, p0, Lde/telekom/epub/ui/views/ContextMenu;->marginOffset:I

    neg-int p4, p3

    if-le p1, p4, :cond_7

    .line 555
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    sub-int/2addr p3, p1

    .line 556
    iget p1, p0, Lde/telekom/epub/ui/views/ContextMenu;->marginOffset:I

    neg-int p1, p1

    .line 557
    iget p4, p0, Lde/telekom/epub/ui/views/ContextMenu;->indicatorLeft:I

    sub-int/2addr p4, p3

    iput p4, p0, Lde/telekom/epub/ui/views/ContextMenu;->indicatorLeft:I

    .line 559
    :cond_7
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/views/ContextMenu;->layoutContextMenuIndicator(Z)V

    .line 560
    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/ui/views/ContextMenu;->scrollTo(II)V

    return p2
.end method

.method public moveToView(Landroid/view/View;Z)Z
    .locals 8

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 577
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/ContextMenu;->getViewVisibleRect(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object p1

    .line 578
    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-eqz p2, :cond_0

    .line 580
    iget p1, p1, Landroid/graphics/Rect;->top:I

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_0

    .line 582
    :cond_0
    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result v0

    :goto_0
    move v4, v0

    move v3, v1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_1
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    .line 585
    invoke-virtual/range {v2 .. v7}, Lde/telekom/epub/ui/views/ContextMenu;->moveTo(IIILandroid/graphics/Rect;Z)Z

    move-result p1

    return p1
.end method

.method public notifyContentChanged()V
    .locals 1

    .line 593
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuContent:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public notifyHandleChanged()V
    .locals 1

    .line 601
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuHandle:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 6

    .line 610
    invoke-super/range {p0 .. p5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V

    .line 611
    invoke-direct {p0}, Lde/telekom/epub/ui/views/ContextMenu;->init()V

    .line 612
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ContextMenu;->getWidth()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/views/ContextMenu;->scrollWidth:I

    .line 613
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ContextMenu;->getHeight()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/views/ContextMenu;->scrollHeight:I

    .line 614
    iget-object p1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenu:Landroid/widget/RelativeLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuWidth:I

    .line 615
    iget-object p1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenu:Landroid/widget/RelativeLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getHeight()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuHeight:I

    .line 616
    iget-object p1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorTop:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getWidth()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorWidth:I

    .line 617
    iget v1, p0, Lde/telekom/epub/ui/views/ContextMenu;->currentXPosition:I

    iget v2, p0, Lde/telekom/epub/ui/views/ContextMenu;->currentYPosition:I

    iget v3, p0, Lde/telekom/epub/ui/views/ContextMenu;->currentYOffset:I

    iget-object v4, p0, Lde/telekom/epub/ui/views/ContextMenu;->readiumRect:Landroid/graphics/Rect;

    iget-boolean v5, p0, Lde/telekom/epub/ui/views/ContextMenu;->forceIndicatorTop:Z

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lde/telekom/epub/ui/views/ContextMenu;->moveTo(IIILandroid/graphics/Rect;Z)Z

    return-void
.end method

.method protected onMeasure(II)V
    .locals 2

    .line 626
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    .line 627
    iget-object p1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contentArea:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_0

    .line 628
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result p1

    .line 629
    iget-object p2, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenu:Landroid/widget/RelativeLayout;

    invoke-virtual {p2}, Landroid/widget/RelativeLayout;->getMeasuredWidth()I

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v0, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 630
    invoke-static {p1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    .line 629
    invoke-virtual {p2, v0, p1}, Landroid/widget/RelativeLayout;->measure(II)V

    :cond_0
    return-void
.end method

.method public setContent(Landroid/view/View;)V
    .locals 2

    .line 649
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contentArea:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuContent:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 650
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contentArea:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 651
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contentArea:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->requestLayout()V

    .line 652
    invoke-direct {p0}, Lde/telekom/epub/ui/views/ContextMenu;->positionContextMenu()V

    .line 653
    iput-object p1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuContent:Landroid/view/View;

    return-void
.end method

.method public setContextMenuBackgroundImage(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 665
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenu:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setContextMenuBackgroundImageResource(I)V
    .locals 1

    .line 677
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenu:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout;->setBackgroundResource(I)V

    return-void
.end method

.method public setContextMenuIndicatorBottomImage(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 691
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorBottom:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public setContextMenuIndicatorBottomImageResource(I)V
    .locals 1

    const/4 v0, -0x1

    if-le p1, v0, :cond_0

    .line 706
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorBottom:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_0
    return-void
.end method

.method public setContextMenuIndicatorBottomLayoutParameter(Landroid/widget/RelativeLayout$LayoutParams;)V
    .locals 1

    .line 720
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorBottom:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setContextMenuIndicatorTopImage(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 734
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorTop:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public setContextMenuIndicatorTopImageResource(I)V
    .locals 1

    const/4 v0, -0x1

    if-le p1, v0, :cond_0

    .line 749
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorTop:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_0
    return-void
.end method

.method public setContextMenuIndicatorTopLayoutParameter(Landroid/widget/RelativeLayout$LayoutParams;)V
    .locals 1

    .line 763
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorTop:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setHandle(Landroid/view/View;)V
    .locals 2

    .line 774
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contentArea:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuHandle:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 775
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contentArea:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 776
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contentArea:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->requestLayout()V

    .line 777
    invoke-direct {p0}, Lde/telekom/epub/ui/views/ContextMenu;->positionContextMenu()V

    .line 778
    iput-object p1, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuHandle:Landroid/view/View;

    return-void
.end method

.method public showContextMenuIndicator()V
    .locals 1

    const/4 v0, 0x1

    .line 822
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contextMenuIndicatorEnabled:Z

    .line 823
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->isIndicatorOnTop:Z

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/views/ContextMenu;->layoutContextMenuIndicator(Z)V

    return-void
.end method

.method public updateMenuButtonLayout()Z
    .locals 11

    .line 382
    iget-object v0, p0, Lde/telekom/epub/ui/views/ContextMenu;->contentArea:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 384
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-nez v2, :cond_0

    return v1

    :cond_0
    const/4 v3, 0x0

    :goto_0
    const/4 v4, -0x1

    if-ge v3, v2, :cond_2

    .line 391
    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 392
    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-nez v5, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    const/4 v3, -0x1

    :goto_1
    const/4 v5, 0x1

    sub-int/2addr v2, v5

    :goto_2
    if-ltz v2, :cond_4

    .line 398
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 399
    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-nez v6, :cond_3

    goto :goto_3

    :cond_3
    add-int/lit8 v2, v2, -0x1

    goto :goto_2

    :cond_4
    const/4 v2, -0x1

    :goto_3
    if-eq v3, v4, :cond_b

    if-ne v2, v4, :cond_5

    goto/16 :goto_6

    .line 407
    :cond_5
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ContextMenu;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v4, 0x7f0602c4

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 408
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ContextMenu;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v6, 0x7f060145

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    move v6, v3

    :goto_4
    if-gt v6, v2, :cond_a

    .line 410
    invoke-virtual {v0, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    if-eqz v7, :cond_9

    .line 411
    invoke-virtual {v7}, Landroid/view/View;->getVisibility()I

    move-result v8

    if-nez v8, :cond_9

    if-ne v6, v3, :cond_6

    if-eq v3, v2, :cond_6

    .line 413
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ContextMenu;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const v9, 0x7f0700a5

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 414
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ContextMenu;->getPaddingBottom()I

    move-result v8

    invoke-virtual {v7, v1, v4, v1, v8}, Landroid/view/View;->setPadding(IIII)V

    .line 415
    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    check-cast v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 416
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ContextMenu;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f060144

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 418
    invoke-virtual {v7, v8}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_5

    :cond_6
    if-ne v6, v2, :cond_7

    if-eq v3, v2, :cond_7

    .line 421
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ContextMenu;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const v9, 0x7f07009c

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 422
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ContextMenu;->getPaddingTop()I

    move-result v8

    invoke-virtual {v7, v1, v8, v1, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 423
    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    check-cast v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 424
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ContextMenu;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f060141

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 426
    invoke-virtual {v7, v8}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_5

    :cond_7
    if-eq v3, v2, :cond_8

    .line 429
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ContextMenu;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const v9, 0x7f07009f

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 430
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ContextMenu;->getPaddingTop()I

    move-result v8

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ContextMenu;->getPaddingBottom()I

    move-result v9

    invoke-virtual {v7, v1, v8, v1, v9}, Landroid/view/View;->setPadding(IIII)V

    .line 431
    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    check-cast v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 432
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ContextMenu;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f060142

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 433
    invoke-virtual {v7, v8}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_5

    .line 435
    :cond_8
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ContextMenu;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const v9, 0x7f0700a2

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 436
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ContextMenu;->getPaddingTop()I

    move-result v8

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ContextMenu;->getPaddingBottom()I

    move-result v9

    invoke-virtual {v7, v1, v8, v1, v9}, Landroid/view/View;->setPadding(IIII)V

    .line 437
    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    check-cast v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 438
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ContextMenu;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f060143

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 439
    invoke-virtual {v7, v8}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_9
    :goto_5
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_4

    .line 443
    :cond_a
    invoke-virtual {v0}, Landroid/view/ViewGroup;->invalidate()V

    return v5

    :cond_b
    :goto_6
    return v1
.end method
