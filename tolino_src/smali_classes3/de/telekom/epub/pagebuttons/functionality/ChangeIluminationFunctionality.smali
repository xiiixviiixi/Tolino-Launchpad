.class public Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;
.super Ljava/lang/Object;
.source "ChangeIluminationFunctionality.java"

# interfaces
.implements Lde/telekom/epub/pagebuttons/functionality/PageButtonHotKeyFunction;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;
    }
.end annotation


# instance fields
.field private action:Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;

.field private final changeDeltaBrightness:I

.field private final changeDeltaCtm:I

.field private context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;)V
    .locals 2

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    invoke-static {}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getColorTempMax()I

    move-result v0

    invoke-static {}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getColorTempMin()I

    move-result v1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0xa

    iput v0, p0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;->changeDeltaCtm:I

    .line 17
    invoke-static {}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getBrightnessMaxValue()I

    move-result v0

    invoke-static {}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getBrightnessMinValue()I

    move-result v1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0xa

    iput v0, p0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;->changeDeltaBrightness:I

    .line 35
    iput-object p1, p0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;->context:Landroid/content/Context;

    .line 36
    iput-object p2, p0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;->action:Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;

    return-void
.end method


# virtual methods
.method public getId()I
    .locals 1

    const/4 v0, -0x4

    return v0
.end method

.method public run()V
    .locals 2

    .line 50
    sget-object v0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$1;->$SwitchMap$de$telekom$epub$pagebuttons$functionality$ChangeIluminationFunctionality$Actions:[I

    iget-object v1, p0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;->action:Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;

    invoke-virtual {v1}, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_6

    const/4 v1, 0x2

    if-eq v0, v1, :cond_4

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    goto/16 :goto_4

    .line 80
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;->context:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getCurrentFrontLightTemperature(Landroid/content/Context;)I

    move-result v0

    iget v1, p0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;->changeDeltaCtm:I

    add-int/2addr v0, v1

    invoke-static {}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getColorTempMax()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 81
    iget-object v0, p0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;->context:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getCurrentFrontLightTemperature(Landroid/content/Context;)I

    move-result v0

    iget v1, p0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;->changeDeltaCtm:I

    add-int/2addr v0, v1

    goto :goto_0

    .line 83
    :cond_1
    invoke-static {}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getColorTempMax()I

    move-result v0

    .line 85
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;->context:Landroid/content/Context;

    invoke-static {v1, v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->setFrontLightTemperature(Landroid/content/Context;I)V

    goto :goto_4

    .line 71
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;->context:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getCurrentFrontLightTemperature(Landroid/content/Context;)I

    move-result v0

    iget v1, p0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;->changeDeltaCtm:I

    sub-int/2addr v0, v1

    invoke-static {}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getColorTempMin()I

    move-result v1

    if-le v0, v1, :cond_3

    .line 72
    iget-object v0, p0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;->context:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getCurrentFrontLightTemperature(Landroid/content/Context;)I

    move-result v0

    iget v1, p0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;->changeDeltaCtm:I

    sub-int/2addr v0, v1

    goto :goto_1

    .line 74
    :cond_3
    invoke-static {}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getColorTempMin()I

    move-result v0

    .line 76
    :goto_1
    iget-object v1, p0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;->context:Landroid/content/Context;

    invoke-static {v1, v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->setFrontLightTemperature(Landroid/content/Context;I)V

    goto :goto_4

    .line 62
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;->context:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getCurrentBrightness(Landroid/content/Context;)I

    move-result v0

    iget v1, p0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;->changeDeltaBrightness:I

    sub-int/2addr v0, v1

    invoke-static {}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getBrightnessMinValue()I

    move-result v1

    if-le v0, v1, :cond_5

    .line 63
    iget-object v0, p0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;->context:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getCurrentBrightness(Landroid/content/Context;)I

    move-result v0

    iget v1, p0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;->changeDeltaBrightness:I

    sub-int/2addr v0, v1

    goto :goto_2

    .line 65
    :cond_5
    invoke-static {}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getBrightnessMinValue()I

    move-result v0

    .line 67
    :goto_2
    iget-object v1, p0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;->context:Landroid/content/Context;

    invoke-static {v1, v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->setFrontLightBrightness(Landroid/content/Context;I)V

    goto :goto_4

    .line 53
    :cond_6
    iget-object v0, p0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;->context:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getCurrentBrightness(Landroid/content/Context;)I

    move-result v0

    iget v1, p0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;->changeDeltaBrightness:I

    add-int/2addr v0, v1

    invoke-static {}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getBrightnessMaxValue()I

    move-result v1

    if-ge v0, v1, :cond_7

    .line 54
    iget-object v0, p0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;->context:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getCurrentBrightness(Landroid/content/Context;)I

    move-result v0

    iget v1, p0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;->changeDeltaBrightness:I

    add-int/2addr v0, v1

    goto :goto_3

    .line 56
    :cond_7
    invoke-static {}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getBrightnessMaxValue()I

    move-result v0

    .line 58
    :goto_3
    iget-object v1, p0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;->context:Landroid/content/Context;

    invoke-static {v1, v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->setFrontLightBrightness(Landroid/content/Context;I)V

    :goto_4
    return-void
.end method
