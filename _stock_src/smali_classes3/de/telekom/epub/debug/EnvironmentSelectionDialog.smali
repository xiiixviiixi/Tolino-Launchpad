.class public Lde/telekom/epub/debug/EnvironmentSelectionDialog;
.super Landroid/app/Dialog;
.source "EnvironmentSelectionDialog.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const v0, 0x7f0f01a0

    .line 16
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method private init()V
    .locals 2

    .line 27
    new-instance v0, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;-><init>(Z)V

    const v1, 0x7f080346

    .line 28
    invoke-virtual {p0, v1}, Lde/telekom/epub/debug/EnvironmentSelectionDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;->init(Landroid/view/View;)V

    .line 29
    invoke-direct {p0}, Lde/telekom/epub/debug/EnvironmentSelectionDialog;->initCloseButton()V

    return-void
.end method

.method private initCloseButton()V
    .locals 2

    const v0, 0x7f080211

    .line 33
    invoke-virtual {p0, v0}, Lde/telekom/epub/debug/EnvironmentSelectionDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/debug/EnvironmentSelectionDialog$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/debug/EnvironmentSelectionDialog$1;-><init>(Lde/telekom/epub/debug/EnvironmentSelectionDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 21
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0081

    .line 22
    invoke-virtual {p0, p1}, Lde/telekom/epub/debug/EnvironmentSelectionDialog;->setContentView(I)V

    .line 23
    invoke-direct {p0}, Lde/telekom/epub/debug/EnvironmentSelectionDialog;->init()V

    return-void
.end method
