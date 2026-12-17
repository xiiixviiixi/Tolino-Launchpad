.class public Lde/telekom/epub/ui/views/TelekomRotationTextView;
.super Lde/telekom/epub/ui/views/TelekomTextView;
.source "TelekomRotationTextView.java"


# instance fields
.field private mRotationLevel:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/TelekomTextView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 17
    iput p1, p0, Lde/telekom/epub/ui/views/TelekomRotationTextView;->mRotationLevel:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 40
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/views/TelekomTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 17
    iput v0, p0, Lde/telekom/epub/ui/views/TelekomRotationTextView;->mRotationLevel:I

    .line 41
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/views/TelekomRotationTextView;->getParameterFromXml(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 42
    invoke-direct {p0}, Lde/telekom/epub/ui/views/TelekomRotationTextView;->setRotationAnimation()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 57
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/views/TelekomTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x0

    .line 17
    iput p3, p0, Lde/telekom/epub/ui/views/TelekomRotationTextView;->mRotationLevel:I

    .line 58
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/views/TelekomRotationTextView;->getParameterFromXml(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 59
    invoke-direct {p0}, Lde/telekom/epub/ui/views/TelekomRotationTextView;->setRotationAnimation()V

    return-void
.end method

.method private getParameterFromXml(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 73
    sget-object v0, Lde/telekom/epub/R$styleable;->TelekomRotationText:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 p2, 0x0

    .line 74
    invoke-virtual {p1, p2, p2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p2

    iput p2, p0, Lde/telekom/epub/ui/views/TelekomRotationTextView;->mRotationLevel:I

    .line 75
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 76
    invoke-direct {p0}, Lde/telekom/epub/ui/views/TelekomRotationTextView;->setRotationAnimation()V

    return-void
.end method

.method private setRotationAnimation()V
    .locals 4

    .line 87
    new-instance v0, Landroid/view/animation/RotateAnimation;

    iget v1, p0, Lde/telekom/epub/ui/views/TelekomRotationTextView;->mRotationLevel:I

    int-to-float v2, v1

    int-to-float v1, v1

    const/4 v3, 0x0

    invoke-direct {v0, v2, v1, v3, v3}, Landroid/view/animation/RotateAnimation;-><init>(FFFF)V

    const/4 v1, 0x1

    .line 88
    invoke-virtual {v0, v1}, Landroid/view/animation/RotateAnimation;->setFillAfter(Z)V

    const-wide/16 v1, 0x0

    .line 89
    invoke-virtual {v0, v1, v2}, Landroid/view/animation/RotateAnimation;->setDuration(J)V

    .line 90
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/TelekomRotationTextView;->setAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method


# virtual methods
.method protected onLayout(ZIIII)V
    .locals 0

    .line 82
    invoke-super/range {p0 .. p5}, Lde/telekom/epub/ui/views/TelekomTextView;->onLayout(ZIIII)V

    return-void
.end method
