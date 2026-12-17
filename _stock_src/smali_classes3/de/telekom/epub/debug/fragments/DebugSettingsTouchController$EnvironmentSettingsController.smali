.class public Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;
.super Ljava/lang/Object;
.source "DebugSettingsTouchController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/debug/fragments/DebugSettingsTouchController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "EnvironmentSettingsController"
.end annotation


# instance fields
.field private final fromFTU:Z

.field private isInit:Z

.field private spinner:Landroid/widget/Spinner;


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-boolean p1, p0, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;->fromFTU:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;)Z
    .locals 0

    .line 29
    iget-boolean p0, p0, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;->fromFTU:Z

    return p0
.end method

.method private initEnvironmentSelection()V
    .locals 2

    .line 50
    iget-object v0, p0, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;->spinner:Landroid/widget/Spinner;

    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefsAppproperties()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 51
    new-instance v0, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController$1;-><init>(Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;)V

    .line 84
    iget-object v1, p0, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    return-void
.end method


# virtual methods
.method public init(Landroid/view/View;)V
    .locals 2

    const v0, 0x7f0801f4

    .line 41
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;->spinner:Landroid/widget/Spinner;

    .line 42
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f020001

    const v1, 0x1090008

    invoke-static {p1, v0, v1}, Landroid/widget/ArrayAdapter;->createFromResource(Landroid/content/Context;II)Landroid/widget/ArrayAdapter;

    move-result-object p1

    const v0, 0x1090009

    .line 43
    invoke-virtual {p1, v0}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 44
    iget-object v0, p0, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v0, p1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 46
    invoke-direct {p0}, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;->initEnvironmentSelection()V

    return-void
.end method
