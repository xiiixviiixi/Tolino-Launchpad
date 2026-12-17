.class public Lde/telekom/epub/debug/fragments/OptionPage3;
.super Landroidx/fragment/app/Fragment;
.source "OptionPage3.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/debug/fragments/OptionPage3$LOGger;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method private init(Landroid/view/ViewGroup;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage3;->initLogger(Landroid/view/ViewGroup;)V

    .line 44
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage3;->initLastCrashUploader(Landroid/view/ViewGroup;)V

    .line 45
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage3;->initClickBotSwitch(Landroid/view/ViewGroup;)V

    .line 46
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage3;->initEndlessReadingMode(Landroid/view/ViewGroup;)V

    .line 47
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage3;->initTouchTestButton(Landroid/view/ViewGroup;)V

    .line 48
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage3;->initAospSettingsButton(Landroid/view/ViewGroup;)V

    return-void
.end method

.method private initAospSettingsButton(Landroid/view/ViewGroup;)V
    .locals 1

    const v0, 0x7f0801fc

    .line 300
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 301
    sget-object v0, Lde/telekom/epub/debug/fragments/-$$Lambda$OptionPage3$oELq5UVSgTzGEv8xh4tHXRDKlPE;->INSTANCE:Lde/telekom/epub/debug/fragments/-$$Lambda$OptionPage3$oELq5UVSgTzGEv8xh4tHXRDKlPE;

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initClickBotSwitch(Landroid/view/ViewGroup;)V
    .locals 1

    const v0, 0x7f0801f0

    .line 209
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Switch;

    .line 210
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isClickBotDialogEnabled()Z

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    .line 211
    new-instance v0, Lde/telekom/epub/debug/fragments/OptionPage3$6;

    invoke-direct {v0, p0}, Lde/telekom/epub/debug/fragments/OptionPage3$6;-><init>(Lde/telekom/epub/debug/fragments/OptionPage3;)V

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

.method private initEndlessReadingMode(Landroid/view/ViewGroup;)V
    .locals 1

    const v0, 0x7f0801f1

    .line 226
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Switch;

    .line 227
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsEndlessReadModeEnabled()Z

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    .line 228
    new-instance v0, Lde/telekom/epub/debug/fragments/OptionPage3$7;

    invoke-direct {v0, p0}, Lde/telekom/epub/debug/fragments/OptionPage3$7;-><init>(Lde/telekom/epub/debug/fragments/OptionPage3;)V

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

.method private initIdET(ILandroid/view/ViewGroup;)V
    .locals 2

    .line 145
    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getLastUsedDebugDialogId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 146
    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    new-instance v0, Lde/telekom/epub/debug/fragments/OptionPage3$4;

    invoke-direct {v0, p0, p2}, Lde/telekom/epub/debug/fragments/OptionPage3$4;-><init>(Lde/telekom/epub/debug/fragments/OptionPage3;Landroid/view/ViewGroup;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    return-void
.end method

.method private initLastCrashUploader(Landroid/view/ViewGroup;)V
    .locals 3

    .line 165
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0801f6

    .line 166
    invoke-direct {p0, v1, p1}, Lde/telekom/epub/debug/fragments/OptionPage3;->initIdET(ILandroid/view/ViewGroup;)V

    .line 167
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    const v2, 0x7f08020f

    .line 168
    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v2, Lde/telekom/epub/debug/fragments/OptionPage3$5;

    invoke-direct {v2, p0, v1, v0}, Lde/telekom/epub/debug/fragments/OptionPage3$5;-><init>(Lde/telekom/epub/debug/fragments/OptionPage3;Landroid/widget/EditText;Landroid/content/Context;)V

    invoke-virtual {p1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initLogger(Landroid/view/ViewGroup;)V
    .locals 3

    .line 52
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0801f7

    .line 53
    invoke-direct {p0, v1, p1}, Lde/telekom/epub/debug/fragments/OptionPage3;->initIdET(ILandroid/view/ViewGroup;)V

    const v1, 0x7f08020a

    .line 55
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/debug/fragments/OptionPage3$1;

    invoke-direct {v2, p0, p1, v0}, Lde/telekom/epub/debug/fragments/OptionPage3$1;-><init>(Lde/telekom/epub/debug/fragments/OptionPage3;Landroid/view/ViewGroup;Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0801f2

    .line 90
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/debug/fragments/OptionPage3$2;

    invoke-direct {v2, p0}, Lde/telekom/epub/debug/fragments/OptionPage3$2;-><init>(Lde/telekom/epub/debug/fragments/OptionPage3;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f080210

    .line 101
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/debug/fragments/OptionPage3$3;

    invoke-direct {v2, p0, p1, v0}, Lde/telekom/epub/debug/fragments/OptionPage3$3;-><init>(Lde/telekom/epub/debug/fragments/OptionPage3;Landroid/view/ViewGroup;Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initTouchTestButton(Landroid/view/ViewGroup;)V
    .locals 1

    const v0, 0x7f0801fe

    .line 289
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/debug/fragments/OptionPage3$8;

    invoke-direct {v0, p0}, Lde/telekom/epub/debug/fragments/OptionPage3$8;-><init>(Lde/telekom/epub/debug/fragments/OptionPage3;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic lambda$initAospSettingsButton$0(Landroid/view/View;)V
    .locals 2

    .line 301
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0b0059

    const/4 v0, 0x0

    .line 37
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage3;->init(Landroid/view/ViewGroup;)V

    return-object p1
.end method
