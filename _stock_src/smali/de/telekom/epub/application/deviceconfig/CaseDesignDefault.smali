.class public Lde/telekom/epub/application/deviceconfig/CaseDesignDefault;
.super Ljava/lang/Object;
.source "CaseDesignDefault.java"

# interfaces
.implements Lde/telekom/epub/application/deviceconfig/CaseDesign;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getOnOffButtonTextPosition(Lde/telekom/epub/ui/views/TelekomTextView;)Landroid/graphics/Point;
    .locals 3

    .line 21
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x10

    if-ne v0, v2, :cond_0

    const/4 v0, 0x5

    .line 22
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setGravity(I)V

    .line 23
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1, v1, v1}, Landroid/graphics/Point;-><init>(II)V

    return-object p1

    .line 25
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/TelekomTextView;->getHeight()I

    move-result v0

    invoke-static {v0, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 26
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/TelekomTextView;->getWidth()I

    move-result v2

    invoke-static {v2, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 25
    invoke-virtual {p1, v0, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->measure(II)V

    .line 27
    new-instance v0, Landroid/graphics/Point;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/TelekomTextView;->getMeasuredWidth()I

    move-result p1

    invoke-direct {v0, v1, p1}, Landroid/graphics/Point;-><init>(II)V

    return-object v0
.end method

.method public getOnOffButtonTextResourceId()I
    .locals 1

    const v0, 0x7f0e00c3

    return v0
.end method

.method public getOnoffButtonTextRotation()I
    .locals 2

    .line 34
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v0

    const/16 v1, 0x10

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/16 v0, -0x5a

    return v0
.end method
