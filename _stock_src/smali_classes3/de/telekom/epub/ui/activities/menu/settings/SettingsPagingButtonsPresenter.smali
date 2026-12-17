.class Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;
.super Ljava/lang/Object;
.source "SettingsPagingButtonsPresenter.java"


# instance fields
.field private context:Landroid/content/Context;

.field private view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsPagingButtonView;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/ISettingsPagingButtonView;Landroid/content/Context;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsPagingButtonView;

    .line 25
    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->context:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;)Lde/telekom/epub/application/ApplicationPreferencesManager;
    .locals 0

    .line 18
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->getPrefernceManager()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;ZZ)Ljava/lang/String;
    .locals 0

    .line 18
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->getPagingButtonFunctionTitle(ZZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;)Lde/telekom/epub/ui/activities/menu/settings/ISettingsPagingButtonView;
    .locals 0

    .line 18
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsPagingButtonView;

    return-object p0
.end method

.method private getFunctions()Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 76
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 77
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->context:Landroid/content/Context;

    const/4 v3, -0x1

    invoke-virtual {v1, v3, v2}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getHotKeyFunctionNameById(ILandroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->context:Landroid/content/Context;

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getHotKeyFunctionNameById(ILandroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->context:Landroid/content/Context;

    const/4 v3, 0x3

    invoke-virtual {v1, v3, v2}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getHotKeyFunctionNameById(ILandroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->context:Landroid/content/Context;

    const/16 v3, 0xb

    invoke-virtual {v1, v3, v2}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getHotKeyFunctionNameById(ILandroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private getPagingButtonFunctionTitle(ZZ)Ljava/lang/String;
    .locals 2

    const v0, 0x7f0e0549

    const v1, 0x7f0e054a

    if-eqz p1, :cond_1

    .line 47
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->context:Landroid/content/Context;

    if-eqz p2, :cond_0

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1

    .line 49
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->context:Landroid/content/Context;

    if-eqz p2, :cond_2

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_2
    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_1
    return-object p1
.end method

.method private getPrefernceManager()Lde/telekom/epub/application/ApplicationPreferencesManager;
    .locals 1

    .line 72
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    return-object v0
.end method

.method private handlePageButtonFunctionDropdownTitle(Z)V
    .locals 5

    .line 41
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsPagingButtonView;

    const/4 v1, 0x0

    invoke-direct {p0, v1, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->getPagingButtonFunctionTitle(ZZ)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v2

    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->getPrefernceManager()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLowerPagingButtonFunction()I

    move-result v3

    iget-object v4, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->context:Landroid/content/Context;

    invoke-virtual {v2, v3, v4}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getHotKeyFunctionNameById(ILandroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsPagingButtonView;->initLowerPageButtonLongPressFunctionView(Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsPagingButtonView;

    const/4 v1, 0x1

    invoke-direct {p0, v1, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->getPagingButtonFunctionTitle(ZZ)Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v1

    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->getPrefernceManager()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefUpperPagingButtonFunction()I

    move-result v2

    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->context:Landroid/content/Context;

    invoke-virtual {v1, v2, v3}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getHotKeyFunctionNameById(ILandroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsPagingButtonView;->initUpperPageButtonLongPressFunctionView(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public handlePageButtonDropDown(Z)V
    .locals 5

    .line 57
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsPagingButtonView;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->context:Landroid/content/Context;

    new-instance v3, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter$1;

    invoke-direct {v3, p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;Z)V

    .line 68
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->getFunctions()Ljava/util/Map;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4, p1}, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;-><init>(Landroid/content/Context;Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog$PageButtonLongClickFunctionSelectionListener;Ljava/util/Map;Z)V

    .line 57
    invoke-interface {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsPagingButtonView;->showDialogView(Landroid/app/Dialog;)V

    return-void
.end method

.method public onHandleBackArrowClicked()V
    .locals 1

    .line 53
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsPagingButtonView;

    invoke-interface {v0}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsPagingButtonView;->endView()V

    return-void
.end method

.method public onHandleInvertPageButtonClicked(Z)V
    .locals 1

    .line 36
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->getPrefernceManager()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsInvertedPageButtonEnabled(Z)V

    .line 37
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->handlePageButtonFunctionDropdownTitle(Z)V

    return-void
.end method

.method public onHandleViewCreation()V
    .locals 3

    .line 29
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsPagingButtonView;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->context:Landroid/content/Context;

    const v2, 0x7f0e02ca

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsPagingButtonView;->initTitle(Ljava/lang/String;)V

    .line 30
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->getPrefernceManager()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsInvertedPageButtonsEnabled()Z

    move-result v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->handlePageButtonFunctionDropdownTitle(Z)V

    .line 31
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsPagingButtonView;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->context:Landroid/content/Context;

    invoke-static {v1}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/rotation/SensorOrientationManager;->getLastUsedSystemScreenOrientation()I

    move-result v1

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsPagingButtonView;->handleOrientationChange(I)V

    .line 32
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsPagingButtonView;

    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->getPrefernceManager()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsInvertedPageButtonsEnabled()Z

    move-result v1

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsPagingButtonView;->initPageButtonInvertView(Z)V

    return-void
.end method
