.class Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;
.super Ljava/lang/Object;
.source "BasicContentActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BasicContentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MainMenuButtonClickListener"
.end annotation


# instance fields
.field private onMainMenuButtonClickListener:Lde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Lde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;)V
    .locals 0

    .line 370
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 371
    iput-object p2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->onMainMenuButtonClickListener:Lde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;

    return-void
.end method

.method private onViewModeButtonPressed()V
    .locals 6

    .line 431
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    instance-of v0, v0, Lde/telekom/epub/ui/activities/ContentActivity;

    .line 432
    new-instance v1, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object v3, v2, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentOrderBy:Lde/telekom/epub/utils/OrderBy;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget v4, v4, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentViewMode:I

    new-instance v5, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener$1;

    invoke-direct {v5, p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener$1;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;Z)V

    invoke-direct {v1, v2, v3, v4, v5}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;-><init>(Landroid/content/Context;Lde/telekom/epub/utils/OrderBy;ILde/telekom/epub/ui/dialog/ContentViewModeDialog$ChangeContentViewModeListener;)V

    if-eqz v0, :cond_0

    .line 453
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentShowFinishedReadings:Z

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->enableOptionToHideFinishedReadings(Z)V

    .line 455
    :cond_0
    invoke-virtual {v1}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->show()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 376
    invoke-virtual {p1}, Landroid/view/View;->isSelected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 377
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->clearMainMenuButtons()V

    return-void

    .line 380
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->clearMainMenuButtons()V

    .line 382
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->onMainMenuButtonClickListener:Lde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;

    if-eqz v0, :cond_1

    .line 383
    invoke-interface {v0}, Lde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;->onClickedAnyMenuButton()V

    .line 385
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonFamily:Landroid/view/View;

    if-ne p1, v0, :cond_2

    .line 386
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharing;->start(Landroid/content/Context;)V

    goto/16 :goto_0

    .line 387
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonSearch:Landroid/view/View;

    if-ne p1, v0, :cond_3

    .line 388
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->access$400(Lde/telekom/epub/ui/activities/BasicContentActivity;)V

    goto/16 :goto_0

    .line 389
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonSync:Landroid/view/View;

    if-ne p1, v0, :cond_5

    .line 390
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-boolean p1, p1, Lde/telekom/epub/ui/activities/BasicContentActivity;->isConfigLoaded:Z

    if-eqz p1, :cond_4

    .line 391
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->startCloudSync()V

    goto/16 :goto_0

    .line 393
    :cond_4
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->showNoResellerConfigDialog()V

    goto/16 :goto_0

    .line 395
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonBack:Landroid/view/View;

    const/4 v1, 0x1

    if-ne p1, v0, :cond_8

    .line 396
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-boolean p1, p1, Lde/telekom/epub/ui/activities/BasicContentActivity;->isSelectionMode:Z

    if-eqz p1, :cond_6

    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget p1, p1, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentActionType:I

    const/16 v0, 0x8

    if-eq p1, v0, :cond_6

    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget p1, p1, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentActionType:I

    const/16 v0, 0x9

    if-eq p1, v0, :cond_6

    .line 398
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->leaveSelectionMode(Z)V

    return-void

    .line 401
    :cond_6
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->onMainMenuButtonClickListener:Lde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;

    if-eqz p1, :cond_7

    .line 402
    invoke-interface {p1}, Lde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;->onClickedButtonBack()V

    goto/16 :goto_0

    .line 404
    :cond_7
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->finish()V

    goto :goto_0

    .line 406
    :cond_8
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonViewModeWithSortMode:Landroid/view/View;

    if-ne p1, v0, :cond_9

    .line 407
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->onViewModeButtonPressed()V

    goto :goto_0

    .line 408
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity;->readyButton:Landroid/widget/Button;

    if-ne p1, v0, :cond_b

    .line 409
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->onMainMenuButtonClickListener:Lde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;

    if-eqz p1, :cond_a

    .line 410
    invoke-interface {p1}, Lde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;->onClickedButtonReady()V

    goto :goto_0

    .line 412
    :cond_a
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getSelectedItems()Ljava/util/List;

    move-result-object p1

    .line 413
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->startDeletionDialogs(Ljava/util/List;)V

    goto :goto_0

    .line 415
    :cond_b
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonOverflow:Landroid/view/View;

    if-ne p1, v0, :cond_c

    .line 416
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicContentActivity;->overflowMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    if-eqz p1, :cond_c

    const/4 p1, 0x2

    new-array v0, p1, [I

    .line 418
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonOverflow:Landroid/view/View;

    invoke-virtual {v2, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 421
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 422
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f060146

    .line 423
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    .line 424
    iget-object v3, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/BasicContentActivity;->overflowMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    const/4 v4, 0x0

    aget v4, v0, v4

    iget-object v5, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object v5, v5, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonOverflow:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v5

    div-int/2addr v5, p1

    add-int/2addr v4, v5

    aget v0, v0, v1

    add-int/2addr v0, v2

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonOverflow:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    div-int/2addr v1, p1

    add-int/2addr v0, v1

    invoke-interface {v3, v4, v0}, Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;->showMenu(II)V

    :cond_c
    :goto_0
    return-void
.end method
