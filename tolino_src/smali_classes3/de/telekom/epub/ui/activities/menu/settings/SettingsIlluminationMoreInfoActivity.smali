.class public Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;
.super Landroid/app/Activity;
.source "SettingsIlluminationMoreInfoActivity.java"


# static fields
.field private static final IN_BOOK_MENU_EXTRAS_INFO:Ljava/lang/String; = "IN_BOOK_MENU_EXTRAS_INFO"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static calledFromInBook:Z


# instance fields
.field private brightDescription:Landroid/widget/TextView;

.field private buttonClose:Landroid/view/View;

.field private contentListAreaTitle:Landroid/widget/TextView;

.field private darkDescription:Landroid/widget/TextView;

.field private noLightDescription:Landroid/widget/TextView;

.field private nonCtmBrightDescription:Landroid/widget/TextView;

.field private nonCtmDarkDescription:Landroid/widget/TextView;

.field private nonCtmNoLightDescription:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    const-class v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private initNonCTMView()V
    .locals 3

    .line 66
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->brightDescription:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 67
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->nonCtmBrightDescription:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 68
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->noLightDescription:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 69
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->nonCtmNoLightDescription:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 70
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->darkDescription:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 71
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->nonCtmDarkDescription:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private initStatusBar()V
    .locals 2

    .line 86
    sget-boolean v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->calledFromInBook:Z

    if-eqz v0, :cond_0

    .line 87
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 88
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 89
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setLayout(II)V

    :cond_0
    return-void
.end method

.method public static showMoreInfoActivity(Landroid/app/Activity;Z)V
    .locals 2

    .line 75
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    .line 76
    sget-object v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "showMoreInfoActivity()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 79
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "IN_BOOK_MENU_EXTRAS_INFO"

    .line 80
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 81
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    :cond_1
    return-void
.end method


# virtual methods
.method public finishScreen()V
    .locals 1

    .line 109
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->finish()V

    const/4 v0, 0x1

    .line 110
    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->fullRefresh(Z)V

    return-void
.end method

.method public initContentTitle()V
    .locals 2

    const v0, 0x7f0800b9

    .line 95
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->contentListAreaTitle:Landroid/widget/TextView;

    const v1, 0x7f0e00fe

    .line 96
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    const v0, 0x7f0800ba

    .line 98
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->buttonClose:Landroid/view/View;

    const v1, 0x7f060108

    .line 99
    invoke-static {p0, v0, v1}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    .line 100
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->buttonClose:Landroid/view/View;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public initTextViews()V
    .locals 1

    const v0, 0x7f0801da

    .line 57
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->brightDescription:Landroid/widget/TextView;

    const v0, 0x7f0801dc

    .line 58
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->noLightDescription:Landroid/widget/TextView;

    const v0, 0x7f0801db

    .line 59
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->darkDescription:Landroid/widget/TextView;

    const v0, 0x7f08045b

    .line 60
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->nonCtmBrightDescription:Landroid/widget/TextView;

    const v0, 0x7f08045d

    .line 61
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->nonCtmNoLightDescription:Landroid/widget/TextView;

    const v0, 0x7f08045c

    .line 62
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->nonCtmDarkDescription:Landroid/widget/TextView;

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 43
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ChromePage;->attachDeferred(Landroid/app/Activity;)V

    const p1, 0x7f0b0121

    .line 44
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->setContentView(I)V

    .line 45
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "IN_BOOK_MENU_EXTRAS_INFO"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    :cond_0
    sput-boolean v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->calledFromInBook:Z

    .line 46
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->initContentTitle()V

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->initStatusBar()V

    .line 49
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_CTM_DEVICE()Z

    move-result p1

    if-nez p1, :cond_1

    .line 51
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->initTextViews()V

    .line 52
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsIlluminationMoreInfoActivity;->initNonCTMView()V

    :cond_1
    return-void
.end method
