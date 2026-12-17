.class public Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;
.super Ljava/lang/Object;
.source "SettingsExtendedActivityPresenter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;
    }
.end annotation


# static fields
.field private static final SETTINGS_VIEW_HEIGHT_SUM:I = 0x3


# instance fields
.field private applicationContext:Landroid/content/Context;

.field private currentView:I

.field private view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;

.field private viewPageAmount:I

.field private views:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;Landroid/content/Context;)V
    .locals 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 37
    iput v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->currentView:I

    const/4 v0, 0x0

    .line 38
    iput v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->viewPageAmount:I

    .line 42
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;

    .line 43
    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->applicationContext:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;)Landroid/content/Context;
    .locals 0

    .line 29
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->applicationContext:Landroid/content/Context;

    return-object p0
.end method

.method private calculatePageAmount(Ljava/util/List;)I
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;",
            ">;)I"
        }
    .end annotation

    .line 166
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;

    .line 167
    invoke-virtual {v3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;->getHeight()I

    move-result v4

    add-int/2addr v1, v4

    const/4 v4, 0x3

    if-ne v1, v4, :cond_1

    add-int/lit8 v2, v2, 0x1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    if-le v1, v4, :cond_0

    add-int/lit8 v2, v2, 0x1

    .line 173
    invoke-virtual {v3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;->getHeight()I

    move-result v1

    goto :goto_0

    :cond_2
    if-lez v1, :cond_3

    add-int/lit8 v2, v2, 0x1

    :cond_3
    return v2
.end method

.method private generateViewsForDevice()I
    .locals 6

    .line 66
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->views:Ljava/util/List;

    .line 67
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_HAS_ENLARGEMENT_MODE()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 68
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->views:Ljava/util/List;

    new-instance v2, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;

    invoke-interface {v3}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;->initVisualImpairedModeView()Landroid/view/View;

    move-result-object v3

    invoke-direct {v2, p0, v1, v3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;ILandroid/view/View;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 70
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_FRONTLIGHT_DEVICE()Z

    move-result v0

    if-nez v0, :cond_1

    .line 72
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->views:Ljava/util/List;

    new-instance v2, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;

    invoke-interface {v3}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;->initNightModeView()Landroid/view/View;

    move-result-object v3

    invoke-direct {v2, p0, v1, v3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;ILandroid/view/View;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 74
    :cond_1
    invoke-static {}, Lde/telekom/epub/application/Globals;->noHomeButtonDevice()Z

    move-result v0

    if-nez v0, :cond_2

    .line 75
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->views:Ljava/util/List;

    new-instance v2, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;

    invoke-interface {v3}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;->initGestureSettingsView()Landroid/view/View;

    move-result-object v3

    invoke-direct {v2, p0, v1, v3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;ILandroid/view/View;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    const/4 v0, 0x0

    .line 77
    invoke-static {v0}, Lde/telekom/epub/application/Globals;->isHotelMode(Z)Z

    move-result v2

    if-nez v2, :cond_3

    .line 78
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->getCloudSyncOption()I

    move-result v2

    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->getCloudSyncMenuItemText(I)Ljava/lang/String;

    move-result-object v2

    .line 79
    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->views:Ljava/util/List;

    new-instance v4, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;

    iget-object v5, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;

    invoke-interface {v5, v2}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;->initCloudSyncView(Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    invoke-direct {v4, p0, v1, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;ILandroid/view/View;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 81
    :cond_3
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->views:Ljava/util/List;

    new-instance v3, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;

    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->getTimeout()I

    move-result v5

    invoke-virtual {p0, v5}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->getTimeoutText(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;->initTimeoutView(Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    invoke-direct {v3, p0, v1, v4}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;ILandroid/view/View;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 82
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->views:Ljava/util/List;

    new-instance v3, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;

    const/4 v4, 0x2

    iget-object v5, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;

    invoke-interface {v5}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;->initSleepScreenView()Landroid/view/View;

    move-result-object v5

    invoke-direct {v3, p0, v4, v5}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;ILandroid/view/View;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 83
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_AUTO_SHUTDOWN()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 84
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->views:Ljava/util/List;

    new-instance v3, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;

    invoke-interface {v4}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;->initAutoShutDownView()Landroid/view/View;

    move-result-object v4

    invoke-direct {v3, p0, v1, v4}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;ILandroid/view/View;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 86
    :cond_4
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->views:Ljava/util/List;

    new-instance v3, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;

    invoke-interface {v4}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;->initDefaultSettingsView()Landroid/view/View;

    move-result-object v4

    invoke-direct {v3, p0, v1, v4}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;ILandroid/view/View;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 87
    invoke-static {v0}, Lde/telekom/epub/application/Globals;->isHotelMode(Z)Z

    move-result v0

    if-nez v0, :cond_5

    .line 88
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->views:Ljava/util/List;

    new-instance v2, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;

    invoke-interface {v3}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;->initShopModeView()Landroid/view/View;

    move-result-object v3

    invoke-direct {v2, p0, v1, v3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;ILandroid/view/View;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 89
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->views:Ljava/util/List;

    new-instance v2, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;

    invoke-interface {v3}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;->initBatteryLogView()Landroid/view/View;

    move-result-object v3

    invoke-direct {v2, p0, v1, v3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;ILandroid/view/View;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 92
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->views:Ljava/util/List;

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->calculatePageAmount(Ljava/util/List;)I

    move-result v0

    return v0
.end method

.method private static getCloudSyncOption()I
    .locals 1

    .line 102
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isAutoSyncDisabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 106
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getCloudSyncState()I

    move-result v0

    return v0
.end method

.method private getTimeout()I
    .locals 4

    .line 96
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->applicationContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "screen_off_timeout"

    const v2, 0x493e0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    .line 97
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string/jumbo v2, "timeout=%s"

    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return v0
.end method

.method private getViewsForPage(I)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;",
            ">;"
        }
    .end annotation

    .line 185
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 187
    :goto_0
    iget-object v5, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->views:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_2

    .line 188
    iget-object v5, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->views:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;

    invoke-virtual {v5}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;->getHeight()I

    move-result v5

    add-int/2addr v5, v4

    const/4 v6, 0x3

    if-le v5, v6, :cond_0

    add-int/lit8 v2, v2, 0x1

    const/4 v4, 0x0

    :cond_0
    if-ne v2, p1, :cond_1

    .line 193
    iget-object v5, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->views:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 195
    :cond_1
    iget-object v5, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->views:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;

    invoke-virtual {v5}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;->getHeight()I

    move-result v5

    add-int/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static isCloudSyncAllEnabled()Z
    .locals 2

    .line 140
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->getCloudSyncOption()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isCloudSyncDownloadsOnly()Z
    .locals 2

    .line 152
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->getCloudSyncOption()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isCloudSyncNewBooksOnlyEnabled()Z
    .locals 2

    .line 144
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->getCloudSyncOption()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static isCloudSyncOff()Z
    .locals 1

    .line 148
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->getCloudSyncOption()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private updateDisplayedView(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;",
            ">;)V"
        }
    .end annotation

    .line 55
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;

    invoke-interface {v0}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;->removeAllViews()V

    .line 56
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;

    .line 57
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;->getView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;->getHeight()I

    move-result v0

    invoke-interface {v1, v2, v0}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;->addViewToPagingView(Landroid/view/View;I)V

    .line 58
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;

    invoke-interface {v0}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;->addDividerToPagingView()V

    goto :goto_0

    .line 60
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;

    iget v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->currentView:I

    iget v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->viewPageAmount:I

    invoke-interface {p1, v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;->setNavigationBarLabel(II)V

    .line 61
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;

    iget v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->currentView:I

    iget v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->viewPageAmount:I

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-ne v0, v1, :cond_1

    const/16 v0, 0x8

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    invoke-interface {p1, v0}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;->setNavigationArrowRightVisibility(I)V

    .line 62
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;

    iget v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->currentView:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    goto :goto_2

    :cond_2
    const/4 v2, 0x0

    :goto_2
    invoke-interface {p1, v2}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;->setNavigationArrowLeftVisibility(I)V

    return-void
.end method


# virtual methods
.method public getCloudSyncMenuItemText(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    .line 135
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->applicationContext:Landroid/content/Context;

    const v0, 0x7f0e052b

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 128
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->applicationContext:Landroid/content/Context;

    const v0, 0x7f0e052e

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 130
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->applicationContext:Landroid/content/Context;

    const v0, 0x7f0e052d

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 132
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->applicationContext:Landroid/content/Context;

    const v0, 0x7f0e052c

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getTimeoutText(I)Ljava/lang/String;
    .locals 1

    const v0, 0x493e0

    if-ne p1, v0, :cond_0

    .line 112
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->applicationContext:Landroid/content/Context;

    const v0, 0x7f0e0542

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const v0, 0xdbba0

    if-ne p1, v0, :cond_1

    .line 114
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->applicationContext:Landroid/content/Context;

    const v0, 0x7f0e0543

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    const v0, 0x1b7740

    if-ne p1, v0, :cond_2

    .line 116
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->applicationContext:Landroid/content/Context;

    const v0, 0x7f0e0544

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_2
    const v0, 0x36ee80

    if-ne p1, v0, :cond_3

    .line 118
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->applicationContext:Landroid/content/Context;

    const v0, 0x7f0e0545

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 119
    :cond_3
    sget v0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->TIMEOUT_LEVEL_5:I

    if-ne p1, v0, :cond_4

    .line 120
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->applicationContext:Landroid/content/Context;

    const v0, 0x7f0e0546

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_4
    const-string p1, ""

    :goto_0
    return-object p1
.end method

.method public handleCloudSyncButtonClicked(Landroid/content/Context;Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog$OnCloudSyncChangedListener;)V
    .locals 3

    .line 160
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;

    new-instance v1, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;

    invoke-static {}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->getCloudSyncOption()I

    move-result v2

    invoke-direct {v1, p1, p2, v2}, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;-><init>(Landroid/content/Context;Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog$OnCloudSyncChangedListener;I)V

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;->showDialog(Landroid/app/Dialog;)V

    return-void
.end method

.method public handleNextPageRequest()V
    .locals 2

    .line 201
    iget v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->currentView:I

    add-int/lit8 v0, v0, 0x1

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->getViewsForPage(I)Ljava/util/List;

    move-result-object v0

    .line 202
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 205
    :cond_0
    iget v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->currentView:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->currentView:I

    .line 206
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->updateDisplayedView(Ljava/util/List;)V

    return-void
.end method

.method public handleOnCreate()V
    .locals 3

    .line 47
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->applicationContext:Landroid/content/Context;

    const v2, 0x7f0e050a

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;->initTitle(Ljava/lang/String;)V

    .line 48
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;

    invoke-interface {v0}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;->initPagingView()V

    .line 49
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->generateViewsForDevice()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->viewPageAmount:I

    .line 51
    iget v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->currentView:I

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->getViewsForPage(I)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->updateDisplayedView(Ljava/util/List;)V

    return-void
.end method

.method public handlePreviousPageRequest()V
    .locals 2

    .line 210
    iget v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->currentView:I

    add-int/lit8 v0, v0, -0x1

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->getViewsForPage(I)Ljava/util/List;

    move-result-object v0

    .line 211
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 214
    :cond_0
    iget v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->currentView:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->currentView:I

    .line 215
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->updateDisplayedView(Ljava/util/List;)V

    return-void
.end method

.method public handleScreenTimeoutButtonPenetrated(Landroid/content/Context;Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$OnTimeoutChangedListener;)V
    .locals 3

    .line 156
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;

    new-instance v1, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;

    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->getTimeout()I

    move-result v2

    invoke-direct {v1, p1, p2, v2}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;-><init>(Landroid/content/Context;Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$OnTimeoutChangedListener;I)V

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;->showDialog(Landroid/app/Dialog;)V

    return-void
.end method

.method public handleVisualImpairedModeCheckedChanged(Z)V
    .locals 4

    .line 219
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 220
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->applicationContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    if-eqz p1, :cond_0

    const v2, 0x7f0601a7

    goto :goto_0

    :cond_0
    const v2, 0x7f0601a6

    :goto_0
    const/4 v3, 0x1

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    .line 221
    invoke-virtual {v0}, Landroid/util/TypedValue;->getFloat()F

    move-result v0

    .line 222
    invoke-static {v0}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->setFontScale(F)V

    .line 223
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "android.intent.action.DOCK_EVENT"

    .line 224
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.extra.DOCK_STATE"

    .line 225
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    .line 226
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 227
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->applicationContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 228
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefXlReaderEnabled(Z)V

    .line 229
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    if-eqz p1, :cond_1

    sget-object p1, Lde/telekom/epub/ui/types/FontSizeCategory;->XXXXL:Lde/telekom/epub/ui/types/FontSizeCategory;

    goto :goto_1

    :cond_1
    sget-object p1, Lde/telekom/epub/application/Constants;->DEFAULT_FONT_SIZE_CATEGORY:Lde/telekom/epub/ui/types/FontSizeCategory;

    :goto_1
    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontSizeCategory;->toPoints()I

    move-result p1

    invoke-virtual {v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefEPubReaderFontsize(I)V

    .line 231
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;)V

    const-wide/16 v1, 0x3e8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
