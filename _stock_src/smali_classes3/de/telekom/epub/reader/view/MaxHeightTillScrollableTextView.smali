.class public Lde/telekom/epub/reader/view/MaxHeightTillScrollableTextView;
.super Landroid/widget/TextView;
.source "MaxHeightTillScrollableTextView.java"


# instance fields
.field private maxHeight:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/16 p1, 0x1a4

    .line 15
    iput p1, p0, Lde/telekom/epub/reader/view/MaxHeightTillScrollableTextView;->maxHeight:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 22
    invoke-direct {p0, p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 v0, 0x1a4

    .line 15
    iput v0, p0, Lde/telekom/epub/reader/view/MaxHeightTillScrollableTextView;->maxHeight:I

    .line 23
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/reader/view/MaxHeightTillScrollableTextView;->setMaxHeight(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 27
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p3, 0x1a4

    .line 15
    iput p3, p0, Lde/telekom/epub/reader/view/MaxHeightTillScrollableTextView;->maxHeight:I

    .line 28
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/reader/view/MaxHeightTillScrollableTextView;->setMaxHeight(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/16 p3, 0x1a4

    .line 15
    iput p3, p0, Lde/telekom/epub/reader/view/MaxHeightTillScrollableTextView;->maxHeight:I

    .line 34
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/reader/view/MaxHeightTillScrollableTextView;->setMaxHeight(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private setMaxHeight(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    if-eqz p2, :cond_0

    .line 39
    sget-object v0, Lde/telekom/epub/R$styleable;->MaxHeightTillScrollableTextView:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 p2, 0x0

    iget v0, p0, Lde/telekom/epub/reader/view/MaxHeightTillScrollableTextView;->maxHeight:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/reader/view/MaxHeightTillScrollableTextView;->maxHeight:I

    :cond_0
    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 2

    .line 45
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    iget v1, p0, Lde/telekom/epub/reader/view/MaxHeightTillScrollableTextView;->maxHeight:I

    if-le v0, v1, :cond_0

    const/high16 p2, -0x80000000

    .line 46
    invoke-static {v1, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    const/4 v0, 0x1

    .line 47
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/view/MaxHeightTillScrollableTextView;->setVerticalScrollBarEnabled(Z)V

    .line 48
    new-instance v0, Landroid/text/method/ScrollingMovementMethod;

    invoke-direct {v0}, Landroid/text/method/ScrollingMovementMethod;-><init>()V

    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/view/MaxHeightTillScrollableTextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    const/4 v0, 0x0

    .line 49
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/view/MaxHeightTillScrollableTextView;->setScrollBarFadeDuration(I)V

    .line 51
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->onMeasure(II)V

    return-void
.end method
