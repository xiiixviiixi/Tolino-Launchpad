.class public Lde/telekom/epub/debug/fragments/OptionPage1;
.super Landroidx/fragment/app/Fragment;
.source "OptionPage1.java"


# instance fields
.field private batteryLowWarningAndSelectionSwitch:Landroid/widget/Switch;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/debug/fragments/OptionPage1;Landroid/content/Context;)Z
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage1;->isAdbEnabled(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lde/telekom/epub/debug/fragments/OptionPage1;Ljava/lang/Process;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/debug/fragments/OptionPage1;->writeProcessOutputToFile(Ljava/lang/Process;Ljava/lang/String;)V

    return-void
.end method

.method private init(Landroid/view/ViewGroup;)V
    .locals 2

    .line 54
    new-instance v0, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;-><init>(Z)V

    .line 55
    invoke-virtual {v0, p1}, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;->init(Landroid/view/View;)V

    .line 56
    new-instance v0, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EngineSelectionController;

    invoke-direct {v0}, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EngineSelectionController;-><init>()V

    .line 57
    invoke-virtual {v0, p1}, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EngineSelectionController;->init(Landroid/view/View;)V

    .line 59
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage1;->initAdbSwitch(Landroid/view/ViewGroup;)V

    .line 60
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage1;->initTouchLog(Landroid/view/ViewGroup;)V

    .line 61
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage1;->initQuickAccessButtonSwitch(Landroid/view/ViewGroup;)V

    .line 62
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage1;->initHomeScreenDebugTextSwitch(Landroid/view/ViewGroup;)V

    .line 64
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage1;->initBatteryLowWarningSwitch(Landroid/view/ViewGroup;)V

    .line 65
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage1;->initBatteryLogSwitch(Landroid/view/ViewGroup;)V

    .line 67
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage1;->initPmClearButton(Landroid/view/ViewGroup;)V

    .line 68
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage1;->resetNpsTrigger(Landroid/view/ViewGroup;)V

    .line 69
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage1;->initPrintDeviceInfoToSDcard(Landroid/view/ViewGroup;)V

    .line 70
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage1;->initBatteryStatsButton(Landroid/view/ViewGroup;)V

    .line 71
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage1;->initBugreportButton(Landroid/view/ViewGroup;)V

    return-void
.end method

.method private initAdbSwitch(Landroid/view/ViewGroup;)V
    .locals 1

    const v0, 0x7f0801e9

    .line 87
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    .line 88
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage1;->isAdbEnabled(Landroid/content/Context;)Z

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 89
    new-instance p1, Lde/telekom/epub/debug/fragments/OptionPage1$2;

    invoke-direct {p1, p0}, Lde/telekom/epub/debug/fragments/OptionPage1$2;-><init>(Lde/telekom/epub/debug/fragments/OptionPage1;)V

    invoke-virtual {v0, p1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

.method private initBatteryLogSwitch(Landroid/view/ViewGroup;)V
    .locals 1

    const v0, 0x7f0801eb

    .line 151
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Switch;

    .line 152
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsBatteryLogEnabled()Z

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    .line 153
    new-instance v0, Lde/telekom/epub/debug/fragments/-$$Lambda$OptionPage1$BZvgHc668tU8LENiA6bkgF_9cek;

    invoke-direct {v0, p0}, Lde/telekom/epub/debug/fragments/-$$Lambda$OptionPage1$BZvgHc668tU8LENiA6bkgF_9cek;-><init>(Lde/telekom/epub/debug/fragments/OptionPage1;)V

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

.method private initBatteryLowWarningSwitch(Landroid/view/ViewGroup;)V
    .locals 1

    const v0, 0x7f0801ec

    .line 142
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Switch;

    iput-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage1;->batteryLowWarningAndSelectionSwitch:Landroid/widget/Switch;

    .line 143
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isBatteryLowWarningAndSelectionEnabled()Z

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    .line 144
    iget-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage1;->batteryLowWarningAndSelectionSwitch:Landroid/widget/Switch;

    sget-object v0, Lde/telekom/epub/debug/fragments/-$$Lambda$OptionPage1$E7BsiKcs2YHfGZ8RIe-YqJSwfS4;->INSTANCE:Lde/telekom/epub/debug/fragments/-$$Lambda$OptionPage1$E7BsiKcs2YHfGZ8RIe-YqJSwfS4;

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

.method private initBatteryStatsButton(Landroid/view/ViewGroup;)V
    .locals 1

    const v0, 0x7f0801ed

    .line 222
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/debug/fragments/OptionPage1$7;

    invoke-direct {v0, p0}, Lde/telekom/epub/debug/fragments/OptionPage1$7;-><init>(Lde/telekom/epub/debug/fragments/OptionPage1;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initBugreportButton(Landroid/view/ViewGroup;)V
    .locals 1

    const v0, 0x7f0801ee

    .line 174
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/debug/fragments/OptionPage1$6;

    invoke-direct {v0, p0}, Lde/telekom/epub/debug/fragments/OptionPage1$6;-><init>(Lde/telekom/epub/debug/fragments/OptionPage1;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initHomeScreenDebugTextSwitch(Landroid/view/ViewGroup;)V
    .locals 2

    .line 129
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isHomeScreenDebugStringEnabled()Z

    move-result v0

    const v1, 0x7f0801f5

    .line 130
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Switch;

    .line 131
    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    .line 132
    new-instance v0, Lde/telekom/epub/debug/fragments/OptionPage1$4;

    invoke-direct {v0, p0}, Lde/telekom/epub/debug/fragments/OptionPage1$4;-><init>(Lde/telekom/epub/debug/fragments/OptionPage1;)V

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

.method private initPmClearButton(Landroid/view/ViewGroup;)V
    .locals 1

    const v0, 0x7f0801ef

    .line 164
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/debug/fragments/OptionPage1$5;

    invoke-direct {v0, p0}, Lde/telekom/epub/debug/fragments/OptionPage1$5;-><init>(Lde/telekom/epub/debug/fragments/OptionPage1;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initPrintDeviceInfoToSDcard(Landroid/view/ViewGroup;)V
    .locals 2

    const v0, 0x7f080205

    .line 248
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 249
    new-instance v1, Lde/telekom/epub/debug/fragments/OptionPage1$8;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage1$8;-><init>(Lde/telekom/epub/debug/fragments/OptionPage1;Landroid/view/ViewGroup;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initQuickAccessButtonSwitch(Landroid/view/ViewGroup;)V
    .locals 1

    const v0, 0x7f080208

    .line 117
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Switch;

    .line 118
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isDebugDialogQuickAccessButtonEnabled()Z

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    .line 119
    new-instance v0, Lde/telekom/epub/debug/fragments/OptionPage1$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/debug/fragments/OptionPage1$3;-><init>(Lde/telekom/epub/debug/fragments/OptionPage1;)V

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

.method private initTouchLog(Landroid/view/ViewGroup;)V
    .locals 1

    const v0, 0x7f08020d

    .line 75
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Switch;

    .line 76
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isDebugDialogTouchLogEnabled()Z

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    .line 77
    new-instance v0, Lde/telekom/epub/debug/fragments/OptionPage1$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/debug/fragments/OptionPage1$1;-><init>(Lde/telekom/epub/debug/fragments/OptionPage1;)V

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

.method private isAdbEnabled(Landroid/content/Context;)Z
    .locals 2

    const/4 v0, 0x0

    .line 107
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v1, "adb_enabled"

    invoke-static {p1, v1}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 111
    invoke-virtual {p1}, Landroid/provider/Settings$SettingNotFoundException;->printStackTrace()V

    :cond_0
    :goto_0
    return v0
.end method

.method static synthetic lambda$initBatteryLowWarningSwitch$0(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 145
    invoke-virtual {p0, p1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 146
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setBatteryLowWarningAndSelectionEnabled(Z)V

    return-void
.end method

.method private resetNpsTrigger(Landroid/view/ViewGroup;)V
    .locals 1

    const v0, 0x7f0801fb

    .line 241
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/debug/fragments/-$$Lambda$OptionPage1$Ynnja-C4kAJ6qw7aIbsU3UKzNAo;

    invoke-direct {v0, p0}, Lde/telekom/epub/debug/fragments/-$$Lambda$OptionPage1$Ynnja-C4kAJ6qw7aIbsU3UKzNAo;-><init>(Lde/telekom/epub/debug/fragments/OptionPage1;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private writeProcessOutputToFile(Ljava/lang/Process;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 212
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 214
    new-instance p1, Ljava/io/BufferedWriter;

    new-instance v1, Ljava/io/FileWriter;

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    invoke-direct {p1, v1}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    .line 215
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 216
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\n"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    goto :goto_0

    .line 218
    :cond_0
    invoke-virtual {p1}, Ljava/io/BufferedWriter;->close()V

    return-void
.end method


# virtual methods
.method public synthetic lambda$initBatteryLogSwitch$1$OptionPage1(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 154
    invoke-virtual {p1, p2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 155
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsBatteryLogEnabled(Z)V

    .line 158
    iget-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage1;->batteryLowWarningAndSelectionSwitch:Landroid/widget/Switch;

    xor-int/lit8 p2, p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/Switch;->setChecked(Z)V

    return-void
.end method

.method public synthetic lambda$resetNpsTrigger$2$OptionPage1(Landroid/view/View;)V
    .locals 1

    .line 242
    invoke-static {}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->resetNpsTrigger()V

    .line 243
    invoke-virtual {p0}, Lde/telekom/epub/debug/fragments/OptionPage1;->getContext()Landroid/content/Context;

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

    const p3, 0x7f0b0057

    const/4 v0, 0x0

    .line 48
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    .line 49
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage1;->init(Landroid/view/ViewGroup;)V

    return-object p1
.end method
