.class public Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EngineSelectionController;
.super Ljava/lang/Object;
.source "DebugSettingsTouchController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/debug/fragments/DebugSettingsTouchController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "EngineSelectionController"
.end annotation


# instance fields
.field spinner:Landroid/widget/Spinner;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private initEngineSelection()V
    .locals 2

    .line 117
    invoke-direct {p0}, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EngineSelectionController;->selectCurrentEngine()V

    .line 118
    new-instance v0, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EngineSelectionController$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EngineSelectionController$1;-><init>(Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EngineSelectionController;)V

    .line 127
    iget-object v1, p0, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EngineSelectionController;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    return-void
.end method

.method private selectCurrentEngine()V
    .locals 2

    .line 131
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefRenderingEngineSelection()I

    move-result v0

    invoke-static {v0}, Lde/telekom/epub/application/Globals$ReaderEngines;->fromEngineId(I)Lde/telekom/epub/application/Globals$ReaderEngines;

    move-result-object v0

    .line 132
    iget-object v1, p0, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EngineSelectionController;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v0}, Lde/telekom/epub/application/Globals$ReaderEngines;->ordinal()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    return-void
.end method


# virtual methods
.method public init(Landroid/view/View;)V
    .locals 2

    const v0, 0x7f0801f3

    .line 108
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EngineSelectionController;->spinner:Landroid/widget/Spinner;

    .line 109
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 v0, 0x7f020000

    const v1, 0x1090008

    invoke-static {p1, v0, v1}, Landroid/widget/ArrayAdapter;->createFromResource(Landroid/content/Context;II)Landroid/widget/ArrayAdapter;

    move-result-object p1

    const v0, 0x1090009

    .line 110
    invoke-virtual {p1, v0}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 111
    iget-object v0, p0, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EngineSelectionController;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v0, p1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 113
    invoke-direct {p0}, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EngineSelectionController;->initEngineSelection()V

    return-void
.end method
