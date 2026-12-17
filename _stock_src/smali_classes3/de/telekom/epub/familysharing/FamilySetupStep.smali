.class public Lde/telekom/epub/familysharing/FamilySetupStep;
.super Ljava/lang/Object;
.source "FamilySetupStep.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/familysharing/FamilySetupStep$Handler;
    }
.end annotation


# instance fields
.field private stepContent:Landroid/view/View;

.field private stepHandler:Lde/telekom/epub/familysharing/FamilySetupStep$Handler;


# direct methods
.method constructor <init>(Landroid/view/View;Lde/telekom/epub/familysharing/FamilySetupStep$Handler;)V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySetupStep;->stepContent:Landroid/view/View;

    .line 11
    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySetupStep;->stepHandler:Lde/telekom/epub/familysharing/FamilySetupStep$Handler;

    return-void
.end method


# virtual methods
.method cleanUp()V
    .locals 0

    .line 38
    invoke-virtual {p0}, Lde/telekom/epub/familysharing/FamilySetupStep;->onStepCancel()V

    return-void
.end method

.method public getView()Landroid/view/View;
    .locals 1

    .line 42
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySetupStep;->stepContent:Landroid/view/View;

    return-object v0
.end method

.method onStepCancel()V
    .locals 1

    .line 32
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySetupStep;->stepHandler:Lde/telekom/epub/familysharing/FamilySetupStep$Handler;

    if-eqz v0, :cond_0

    .line 33
    invoke-interface {v0}, Lde/telekom/epub/familysharing/FamilySetupStep$Handler;->cleanUp()V

    :cond_0
    return-void
.end method

.method onStepFinish()Z
    .locals 2

    .line 21
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySetupStep;->stepHandler:Lde/telekom/epub/familysharing/FamilySetupStep$Handler;

    if-eqz v0, :cond_1

    .line 22
    invoke-interface {v0}, Lde/telekom/epub/familysharing/FamilySetupStep$Handler;->onStepFinish()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 24
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySetupStep;->stepHandler:Lde/telekom/epub/familysharing/FamilySetupStep$Handler;

    invoke-interface {v1}, Lde/telekom/epub/familysharing/FamilySetupStep$Handler;->cleanUp()V

    :cond_0
    return v0

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method onStepStart()V
    .locals 1

    .line 15
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySetupStep;->stepHandler:Lde/telekom/epub/familysharing/FamilySetupStep$Handler;

    if-eqz v0, :cond_0

    .line 16
    invoke-interface {v0}, Lde/telekom/epub/familysharing/FamilySetupStep$Handler;->onStepStart()V

    :cond_0
    return-void
.end method
