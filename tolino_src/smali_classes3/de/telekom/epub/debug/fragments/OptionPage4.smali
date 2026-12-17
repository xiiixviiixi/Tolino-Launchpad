.class public Lde/telekom/epub/debug/fragments/OptionPage4;
.super Landroidx/fragment/app/Fragment;
.source "OptionPage4.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method private init(Landroid/view/ViewGroup;)V
    .locals 0

    .line 39
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage4;->initMitmButton(Landroid/view/ViewGroup;)V

    .line 40
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage4;->initRequestNewResellerConfig(Landroid/view/ViewGroup;)V

    .line 41
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage4;->initSkotiDeviceRegisterSwitch(Landroid/view/ViewGroup;)V

    .line 42
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage4;->resetNpsTrigger(Landroid/view/ViewGroup;)V

    .line 43
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage4;->initStartRefreshTestActivity(Landroid/view/ViewGroup;)V

    return-void
.end method

.method private initMitmButton(Landroid/view/ViewGroup;)V
    .locals 1

    const v0, 0x7f0801fa

    .line 47
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/debug/fragments/OptionPage4$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/debug/fragments/OptionPage4$1;-><init>(Lde/telekom/epub/debug/fragments/OptionPage4;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initRequestNewResellerConfig(Landroid/view/ViewGroup;)V
    .locals 1

    const v0, 0x7f080206

    .line 67
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/debug/fragments/-$$Lambda$OptionPage4$BFok7YeXHCqdVATZV8Mhc89TFCk;->INSTANCE:Lde/telekom/epub/debug/fragments/-$$Lambda$OptionPage4$BFok7YeXHCqdVATZV8Mhc89TFCk;

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initSkotiDeviceRegisterSwitch(Landroid/view/ViewGroup;)V
    .locals 1

    const v0, 0x7f080209

    .line 72
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Switch;

    .line 73
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isSkotiRegistrationSkipped()Z

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    .line 74
    new-instance v0, Lde/telekom/epub/debug/fragments/OptionPage4$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/debug/fragments/OptionPage4$2;-><init>(Lde/telekom/epub/debug/fragments/OptionPage4;)V

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

.method private initStartRefreshTestActivity(Landroid/view/ViewGroup;)V
    .locals 2

    .line 92
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    const v1, 0x7f0801fd

    if-eqz v0, :cond_0

    .line 93
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/debug/fragments/-$$Lambda$OptionPage4$UThMEFKwx0-TsMeJYoYy9_eHiUM;

    invoke-direct {v0, p0}, Lde/telekom/epub/debug/fragments/-$$Lambda$OptionPage4$UThMEFKwx0-TsMeJYoYy9_eHiUM;-><init>(Lde/telekom/epub/debug/fragments/OptionPage4;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 96
    :cond_0
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method static synthetic lambda$initRequestNewResellerConfig$0(Landroid/view/View;)V
    .locals 0

    const/4 p0, 0x0

    .line 68
    invoke-static {p0}, Lde/telekom/epub/debug/EnvironmentConstants;->requestNewResellerConfig(Z)V

    return-void
.end method

.method private resetNpsTrigger(Landroid/view/ViewGroup;)V
    .locals 1

    const v0, 0x7f0801fb

    .line 84
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 85
    new-instance v0, Lde/telekom/epub/debug/fragments/-$$Lambda$OptionPage4$6SAs5XN6WtsdHznkn1lKpYhUPXk;

    invoke-direct {v0, p0}, Lde/telekom/epub/debug/fragments/-$$Lambda$OptionPage4$6SAs5XN6WtsdHznkn1lKpYhUPXk;-><init>(Lde/telekom/epub/debug/fragments/OptionPage4;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public synthetic lambda$initStartRefreshTestActivity$2$OptionPage4(Landroid/view/View;)V
    .locals 2

    .line 94
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lde/telekom/epub/debug/fragments/OptionPage4;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lde/telekom/epub/debug/RefreshTestActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage4;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public synthetic lambda$resetNpsTrigger$1$OptionPage4(Landroid/view/View;)V
    .locals 1

    .line 86
    invoke-static {}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->resetNpsTrigger()V

    .line 87
    invoke-virtual {p0}, Lde/telekom/epub/debug/fragments/OptionPage4;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Context;

    const-string v0, "Reset successful"

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/TelekomToast;->showToast(Landroid/content/Context;Ljava/lang/String;)Lde/telekom/epub/ui/dialog/TelekomToast;

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0b005a

    const/4 v0, 0x0

    .line 33
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    .line 34
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage4;->init(Landroid/view/ViewGroup;)V

    return-object p1
.end method
