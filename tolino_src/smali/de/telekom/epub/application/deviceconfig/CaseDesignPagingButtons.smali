.class public Lde/telekom/epub/application/deviceconfig/CaseDesignPagingButtons;
.super Lde/telekom/epub/application/deviceconfig/CaseDesignDefault;
.source "CaseDesignPagingButtons.java"

# interfaces
.implements Lde/telekom/epub/application/deviceconfig/CaseDesign;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Lde/telekom/epub/application/deviceconfig/CaseDesignDefault;-><init>()V

    return-void
.end method


# virtual methods
.method public getOnOffButtonTextPosition(Lde/telekom/epub/ui/views/TelekomTextView;)Landroid/graphics/Point;
    .locals 3

    .line 32
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v0

    const/16 v1, 0x12

    if-ne v0, v1, :cond_0

    .line 33
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v0

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/TelekomTextView;->getTextSize()F

    move-result v1

    const/high16 v2, 0x40400000    # 3.0f

    mul-float v1, v1, v2

    float-to-int v1, v1

    sub-int/2addr v0, v1

    .line 34
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/TelekomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    mul-int/lit8 p1, p1, 0xf

    add-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x2

    .line 35
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1, v0, v1}, Landroid/graphics/Point;-><init>(II)V

    return-object p1

    .line 37
    :cond_0
    invoke-super {p0, p1}, Lde/telekom/epub/application/deviceconfig/CaseDesignDefault;->getOnOffButtonTextPosition(Lde/telekom/epub/ui/views/TelekomTextView;)Landroid/graphics/Point;

    move-result-object p1

    return-object p1
.end method

.method public getOnOffButtonTextResourceId()I
    .locals 2

    .line 18
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v0

    const/16 v1, 0x12

    if-ne v0, v1, :cond_0

    const v0, 0x7f0e00c2

    return v0

    :cond_0
    const v0, 0x7f0e00c0

    return v0
.end method

.method public getOnoffButtonTextRotation()I
    .locals 1

    const/16 v0, -0x5a

    return v0
.end method
