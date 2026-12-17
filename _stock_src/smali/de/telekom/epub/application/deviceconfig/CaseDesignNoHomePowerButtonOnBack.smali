.class public Lde/telekom/epub/application/deviceconfig/CaseDesignNoHomePowerButtonOnBack;
.super Lde/telekom/epub/application/deviceconfig/CaseDesignDefault;
.source "CaseDesignNoHomePowerButtonOnBack.java"

# interfaces
.implements Lde/telekom/epub/application/deviceconfig/CaseDesign;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Lde/telekom/epub/application/deviceconfig/CaseDesignDefault;-><init>()V

    return-void
.end method


# virtual methods
.method public getOnOffButtonTextPosition(Lde/telekom/epub/ui/views/TelekomTextView;)Landroid/graphics/Point;
    .locals 3

    .line 27
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/TelekomTextView;->getHeight()I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 28
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/TelekomTextView;->getWidth()I

    move-result v2

    invoke-static {v2, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 27
    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->measure(II)V

    .line 29
    new-instance p1, Landroid/graphics/Point;

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v0

    const/16 v1, 0x3c

    invoke-direct {p1, v0, v1}, Landroid/graphics/Point;-><init>(II)V

    return-object p1
.end method

.method public getOnOffButtonTextResourceId()I
    .locals 1

    const v0, 0x7f0e00c0

    return v0
.end method

.method public getOnoffButtonTextRotation()I
    .locals 1

    const/16 v0, 0x5a

    return v0
.end method
