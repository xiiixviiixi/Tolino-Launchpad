.class public Lde/telekom/epub/ui/views/TelekomRotationLinearLayout;
.super Landroid/widget/LinearLayout;
.source "TelekomRotationLinearLayout.java"


# instance fields
.field private mRotationLevel:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 21
    iput p1, p0, Lde/telekom/epub/ui/views/TelekomRotationLinearLayout;->mRotationLevel:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 44
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 21
    iput v0, p0, Lde/telekom/epub/ui/views/TelekomRotationLinearLayout;->mRotationLevel:I

    .line 45
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/views/TelekomRotationLinearLayout;->getParameterFromXml(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 46
    invoke-direct {p0}, Lde/telekom/epub/ui/views/TelekomRotationLinearLayout;->setRotationAnimation()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 62
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x0

    .line 21
    iput p3, p0, Lde/telekom/epub/ui/views/TelekomRotationLinearLayout;->mRotationLevel:I

    .line 63
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/views/TelekomRotationLinearLayout;->getParameterFromXml(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 64
    invoke-direct {p0}, Lde/telekom/epub/ui/views/TelekomRotationLinearLayout;->setRotationAnimation()V

    return-void
.end method

.method private getParameterFromXml(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 77
    sget-object v0, Lde/telekom/epub/R$styleable;->TelekomRotationText:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 p2, 0x0

    .line 78
    invoke-virtual {p1, p2, p2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p2

    iput p2, p0, Lde/telekom/epub/ui/views/TelekomRotationLinearLayout;->mRotationLevel:I

    .line 79
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 80
    invoke-direct {p0}, Lde/telekom/epub/ui/views/TelekomRotationLinearLayout;->setRotationAnimation()V

    return-void
.end method

.method private setRotationAnimation()V
    .locals 4

    .line 97
    new-instance v0, Landroid/view/animation/RotateAnimation;

    iget v1, p0, Lde/telekom/epub/ui/views/TelekomRotationLinearLayout;->mRotationLevel:I

    int-to-float v2, v1

    int-to-float v1, v1

    const/4 v3, 0x0

    invoke-direct {v0, v2, v1, v3, v3}, Landroid/view/animation/RotateAnimation;-><init>(FFFF)V

    const/4 v1, 0x1

    .line 98
    invoke-virtual {v0, v1}, Landroid/view/animation/RotateAnimation;->setFillAfter(Z)V

    const-wide/16 v1, 0x0

    .line 99
    invoke-virtual {v0, v1, v2}, Landroid/view/animation/RotateAnimation;->setDuration(J)V

    .line 100
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/TelekomRotationLinearLayout;->setAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 89
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 90
    iget v0, p0, Lde/telekom/epub/ui/views/TelekomRotationLinearLayout;->mRotationLevel:I

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->rotate(F)V

    .line 91
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onDraw(Landroid/graphics/Canvas;)V

    .line 92
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method
