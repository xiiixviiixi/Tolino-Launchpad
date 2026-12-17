.class public Lde/telekom/epub/application/deviceconfig/CaseDesignNoHomeButton;
.super Lde/telekom/epub/application/deviceconfig/CaseDesignDefault;
.source "CaseDesignNoHomeButton.java"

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
    .locals 2

    const/4 v0, 0x1

    .line 29
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setGravity(I)V

    .line 30
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result p1

    add-int/lit8 p1, p1, -0x3c

    .line 31
    new-instance v0, Landroid/graphics/Point;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p1}, Landroid/graphics/Point;-><init>(II)V

    return-object v0
.end method

.method public getOnOffButtonTextResourceId()I
    .locals 1

    const v0, 0x7f0e00c1

    return v0
.end method

.method public getOnoffButtonTextRotation()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
