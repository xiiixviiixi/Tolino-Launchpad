.class Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EngineSelectionController$1;
.super Ljava/lang/Object;
.source "DebugSettingsTouchController.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EngineSelectionController;->initEngineSelection()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EngineSelectionController;


# direct methods
.method constructor <init>(Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EngineSelectionController;)V
    .locals 0

    .line 118
    iput-object p1, p0, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EngineSelectionController$1;->this$0:Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EngineSelectionController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 121
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1, p3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefsRenderingEngineSelection(I)V

    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method
