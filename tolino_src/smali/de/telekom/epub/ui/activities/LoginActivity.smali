.class public Lde/telekom/epub/ui/activities/LoginActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "LoginActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/LoginActivity$WrongUserDialogListener;,
        Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener;,
        Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedDataListener;,
        Lde/telekom/epub/ui/activities/LoginActivity$SyncOldUserMetaDataBusinessListener;,
        Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;,
        Lde/telekom/epub/ui/activities/LoginActivity$LoginWebViewClient;,
        Lde/telekom/epub/ui/activities/LoginActivity$LoginListener;,
        Lde/telekom/epub/ui/activities/LoginActivity$ListenerDeleteUserData;,
        Lde/telekom/epub/ui/activities/LoginActivity$HardwareRegisteredListener;,
        Lde/telekom/epub/ui/activities/LoginActivity$DataListener;
    }
.end annotation


# static fields
.field private static final LOGIN_ACTIVITY_SCREEN_TYPE_LOAD:I = 0x2

.field private static final LOGIN_ACTIVITY_SCREEN_TYPE_LOGIN:I = 0x1

.field private static final LOG_TAG:Ljava/lang/String;

.field public static final RESULT_RELOGIN_FAILURE:I = 0x2

.field public static final RESULT_RELOGIN_SUCCESS:I = 0x1


# instance fields
.field private compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

.field private currentScreenType:I

.field private headerBar:Landroid/view/ViewGroup;

.field private isFirstStart:Z

.field lightListener:Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity$LightButtonListener;

.field private loadScreen:Landroid/widget/LinearLayout;

.field private mHorizontalProgress:Landroid/widget/ProgressBar;

.field private shopUrlToContinueWithAfterLogin:Ljava/lang/String;

.field private startGuidedTourAfterLoginOrCancel:Z

.field private startHomeActivityAfterLogin:Z

.field private startSkotiAfterLogin:Z

.field private tempAccessToken:Ljava/lang/String;

.field private tempRefreshToken:Ljava/lang/String;

.field private tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

.field private wasUserChanged:Z

.field private webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 555
    const-class v0, Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/LoginActivity;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 68
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    const/4 v0, 0x1

    .line 569
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->startHomeActivityAfterLogin:Z

    const/4 v0, 0x0

    .line 570
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->startGuidedTourAfterLoginOrCancel:Z

    .line 571
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->wasUserChanged:Z

    const-string v1, ""

    .line 573
    iput-object v1, p0, Lde/telekom/epub/ui/activities/LoginActivity;->tempAccessToken:Ljava/lang/String;

    .line 574
    iput-object v1, p0, Lde/telekom/epub/ui/activities/LoginActivity;->tempRefreshToken:Ljava/lang/String;

    .line 577
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->startSkotiAfterLogin:Z

    const/4 v0, 0x0

    .line 700
    iput-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->shopUrlToContinueWithAfterLogin:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 68
    sget-object v0, Lde/telekom/epub/ui/activities/LoginActivity;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/LoginActivity;Ljava/lang/Throwable;)V
    .locals 0

    .line 68
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/LoginActivity;->handleErrors(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/activities/LoginActivity;)Landroid/view/ViewGroup;
    .locals 0

    .line 68
    iget-object p0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->headerBar:Landroid/view/ViewGroup;

    return-object p0
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/activities/LoginActivity;Ljava/lang/String;)V
    .locals 0

    .line 68
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/LoginActivity;->loginAndLoadMetadata(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1500(Lde/telekom/epub/ui/activities/LoginActivity;)Lde/telekom/epub/utils/TolinoCookieManager;
    .locals 0

    .line 68
    iget-object p0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    return-object p0
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/activities/LoginActivity;Z)V
    .locals 0

    .line 68
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/LoginActivity;->restoreOldUser(Z)V

    return-void
.end method

.method static synthetic access$1700(Lde/telekom/epub/ui/activities/LoginActivity;)I
    .locals 0

    .line 68
    iget p0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->currentScreenType:I

    return p0
.end method

.method static synthetic access$1800(Lde/telekom/epub/ui/activities/LoginActivity;Z)V
    .locals 0

    .line 68
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/LoginActivity;->showCancelLoginScreenDialog(Z)V

    return-void
.end method

.method static synthetic access$2100(Lde/telekom/epub/ui/activities/LoginActivity;)Landroid/widget/ProgressBar;
    .locals 0

    .line 68
    iget-object p0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->mHorizontalProgress:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method static synthetic access$2202(Lde/telekom/epub/ui/activities/LoginActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 68
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity;->shopUrlToContinueWithAfterLogin:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2300(Lde/telekom/epub/ui/activities/LoginActivity;)Z
    .locals 0

    .line 68
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->startGuidedTourAfterLoginOrCancel:Z

    return p0
.end method

.method static synthetic access$2402(Lde/telekom/epub/ui/activities/LoginActivity;Z)Z
    .locals 0

    .line 68
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/LoginActivity;->startHomeActivityAfterLogin:Z

    return p1
.end method

.method static synthetic access$2500(Lde/telekom/epub/ui/activities/LoginActivity;)V
    .locals 0

    .line 68
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/LoginActivity;->continueApplication()V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/LoginActivity;)V
    .locals 0

    .line 68
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/LoginActivity;->onLoginSuccessful()V

    return-void
.end method

.method static synthetic access$502(Lde/telekom/epub/ui/activities/LoginActivity;Z)Z
    .locals 0

    .line 68
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/LoginActivity;->wasUserChanged:Z

    return p1
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/LoginActivity;I)V
    .locals 0

    .line 68
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/LoginActivity;->initCommonViewsForType(I)V

    return-void
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/LoginActivity;)V
    .locals 0

    .line 68
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/LoginActivity;->logoutOldUser()V

    return-void
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/activities/LoginActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;
    .locals 0

    .line 68
    iget-object p0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    return-object p0
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/activities/LoginActivity;Ljava/lang/String;)V
    .locals 0

    .line 68
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/LoginActivity;->trySyncThenLoginAndLoadMetadata(Ljava/lang/String;)V

    return-void
.end method

.method private continueApplication()V
    .locals 5

    .line 582
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 583
    iget-boolean v4, p0, Lde/telekom/epub/ui/activities/LoginActivity;->startHomeActivityAfterLogin:Z

    .line 584
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    aput-object v4, v0, v3

    iget-boolean v3, p0, Lde/telekom/epub/ui/activities/LoginActivity;->startGuidedTourAfterLoginOrCancel:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v0, v2

    iget-boolean v3, p0, Lde/telekom/epub/ui/activities/LoginActivity;->wasUserChanged:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v0, v1

    const-string v3, "continueApplication()  startHomeActivityAfterLogin=%s  startGuidedTourAfterLoginOrCancel=%s  wasUserChanged=%s"

    .line 583
    invoke-static {v3, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 586
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->startSkotiAfterLogin:Z

    if-nez v0, :cond_3

    .line 587
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->startHomeActivityAfterLogin:Z

    if-eqz v0, :cond_1

    .line 588
    new-instance v0, Landroid/content/Intent;

    const-class v3, Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {v0, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 589
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/LoginActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 590
    :cond_1
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->startGuidedTourAfterLoginOrCancel:Z

    if-eqz v0, :cond_2

    .line 591
    new-instance v0, Landroid/content/Intent;

    const-class v3, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;

    invoke-direct {v0, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 592
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/LoginActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 593
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->shopUrlToContinueWithAfterLogin:Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 594
    invoke-static {p0, v0}, Lde/telekom/epub/ui/utils/ActivitySwitcher;->startShop(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 598
    :cond_3
    invoke-static {p0}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->startSkotiSection(Landroid/content/Context;)V

    .line 600
    :cond_4
    :goto_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->wasUserChanged:Z

    if-nez v0, :cond_5

    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->isAuthenticated()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 601
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/LoginActivity;->setResult(I)V

    goto :goto_1

    .line 603
    :cond_5
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/LoginActivity;->setResult(I)V

    .line 605
    :goto_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/LoginActivity;->finish()V

    return-void
.end method

.method private findCommonViews()V
    .locals 1

    .line 630
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/LoginActivity;->initHeaderViews()V

    const v0, 0x7f08041d

    .line 631
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    const v0, 0x7f08041a

    .line 632
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->loadScreen:Landroid/widget/LinearLayout;

    return-void
.end method

.method private handleErrors(Ljava/lang/Throwable;)V
    .locals 3

    .line 665
    sget-object v0, Lde/telekom/epub/ui/activities/LoginActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleErrors(): fail="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    .line 666
    new-instance v0, Lde/telekom/epub/ui/activities/LoginActivity$2;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/activities/LoginActivity$2;-><init>(Lde/telekom/epub/ui/activities/LoginActivity;Ljava/lang/Throwable;)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/LoginActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private handleIntent(Landroid/content/Intent;)V
    .locals 3

    const-string v0, "de.telekom.epub.intent.EXTRA_BOOLEAN_START_SKOTI_SECTION"

    const/4 v1, 0x0

    .line 704
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->startSkotiAfterLogin:Z

    const-string v0, "com.telekom.epub.application.EXTRA_START_HOME_ACTIVITY_AFTER_LOGIN"

    const/4 v2, 0x1

    .line 705
    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->startHomeActivityAfterLogin:Z

    if-nez v0, :cond_0

    const-string v0, "com.telekom.epub.application.EXTRA_START_SHOP_ACTIVITY_AFTER_LOGIN"

    .line 707
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->shopUrlToContinueWithAfterLogin:Ljava/lang/String;

    :cond_0
    const-string v0, "com.telekom.epub.application.EXTRA_START_GUIDED_TOUR_ACTIVITY_AFTER_LOGIN_OR_CANCEL"

    .line 709
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/LoginActivity;->startGuidedTourAfterLoginOrCancel:Z

    if-eqz p1, :cond_1

    .line 712
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/LoginActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x400

    invoke-virtual {p1, v0}, Landroid/view/Window;->clearFlags(I)V

    :cond_1
    return-void
.end method

.method private hideKeyboard()V
    .locals 3

    .line 748
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/LoginActivity;->getRootViewId()I

    move-result v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "input_method"

    .line 750
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/LoginActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    .line 751
    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const/4 v2, 0x2

    invoke-virtual {v1, v0, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_0
    return-void
.end method

.method private init()V
    .locals 2

    .line 868
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/LoginActivity;->enableHomeButton()V

    .line 869
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isAResellerBrandedDevice()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 870
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->isFirstStart:Z

    .line 871
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/LoginActivity;->findCommonViews()V

    .line 872
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/LoginActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/LoginActivity;->handleIntent(Landroid/content/Intent;)V

    .line 873
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/LoginActivity;->initCommonViewsForType(I)V

    .line 874
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/LoginActivity;->initWebView()V

    .line 875
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    .line 876
    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->isAuthenticated()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 877
    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->getAccessToken()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/activities/LoginActivity;->tempAccessToken:Ljava/lang/String;

    .line 878
    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->getRefreshToken()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->tempRefreshToken:Ljava/lang/String;

    goto :goto_0

    .line 881
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/LoginActivity;->finish()V

    :cond_1
    :goto_0
    return-void
.end method

.method private initCommonViewsForType(I)V
    .locals 3

    .line 719
    iput p1, p0, Lde/telekom/epub/ui/activities/LoginActivity;->currentScreenType:I

    const/4 v0, 0x0

    const/16 v1, 0x8

    const/4 v2, 0x1

    if-ne p1, v2, :cond_0

    .line 721
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/LoginActivity;->hideProgressDialog()V

    .line 722
    iget-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity;->loadScreen:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 723
    iget-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    if-ne p1, v2, :cond_1

    const p1, 0x7f080419

    .line 725
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    const p1, 0x7f0e038c

    .line 727
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/LoginActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 729
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringBrandName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "${BRAND_NAME}"

    .line 728
    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const v1, 0x7f08041c

    .line 730
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 731
    invoke-virtual {v1, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 732
    iget-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity;->loadScreen:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const p1, 0x7f08041b

    .line 733
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 734
    invoke-virtual {p1}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/AnimationDrawable;

    .line 736
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/LoginActivity;->hideKeyboard()V

    .line 737
    invoke-virtual {p1}, Landroid/graphics/drawable/AnimationDrawable;->isRunning()Z

    move-result v0

    if-nez v0, :cond_1

    .line 738
    invoke-virtual {p1}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    .line 741
    :cond_1
    :goto_0
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/LoginActivity;->isFirstStart:Z

    if-nez p1, :cond_2

    .line 743
    iget-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity;->rootView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->postInvalidate()V

    :cond_2
    return-void
.end method

.method private initHeaderViews()V
    .locals 2

    const v0, 0x7f0800b8

    .line 637
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->headerBar:Landroid/view/ViewGroup;

    const v0, 0x7f0800ba

    .line 638
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f060108

    .line 639
    invoke-static {p0, v0, v1}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    .line 640
    new-instance v1, Lde/telekom/epub/ui/activities/LoginActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/LoginActivity$1;-><init>(Lde/telekom/epub/ui/activities/LoginActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0800b9

    .line 649
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    const v1, 0x7f0e038e

    .line 650
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(I)V

    const v0, 0x7f0804ba

    .line 651
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->mHorizontalProgress:Landroid/widget/ProgressBar;

    return-void
.end method

.method private initWebView()V
    .locals 8

    const/4 v0, 0x1

    .line 758
    invoke-virtual {p0, v0, v0}, Lde/telekom/epub/ui/activities/LoginActivity;->showProgressDialog(ZZ)V

    .line 759
    new-instance v5, Lde/telekom/epub/ui/activities/LoginActivity$3;

    invoke-direct {v5, p0}, Lde/telekom/epub/ui/activities/LoginActivity$3;-><init>(Lde/telekom/epub/ui/activities/LoginActivity;)V

    const/4 v2, 0x1

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lde/telekom/epub/ui/activities/LoginActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    return-void
.end method

.method private loginAndLoadMetadata(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 827
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/LoginActivity;->showProgressDialog(ZZ)V

    .line 828
    new-instance v0, Lde/telekom/epub/ui/activities/LoginActivity$DataListener;

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/LoginActivity$DataListener;-><init>(Lde/telekom/epub/ui/activities/LoginActivity;Z)V

    .line 829
    new-instance v1, Lde/telekom/epub/ui/activities/LoginActivity$LoginListener;

    invoke-direct {v1, p0, v0}, Lde/telekom/epub/ui/activities/LoginActivity$LoginListener;-><init>(Lde/telekom/epub/ui/activities/LoginActivity;Lde/telekom/epub/business/listener/BusinessServiceListener;)V

    .line 830
    invoke-static {p1, v1}, Lde/telekom/epub/business/LoginFacade;->loginWithAuthorisationCode(Ljava/lang/String;Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    return-void
.end method

.method private logoutOldUser()V
    .locals 3

    .line 835
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->tempRefreshToken:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 836
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->tempRefreshToken:Ljava/lang/String;

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/LoginActivity;->revokeToken(Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 838
    iget-object v2, p0, Lde/telekom/epub/ui/activities/LoginActivity;->tempRefreshToken:Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/LoginActivity;->tempAccessToken:Ljava/lang/String;

    aput-object v2, v0, v1

    const-string v1, "oauth -> clean all tokens, tempRefreshToken: %s, tempAccessToken: %s "

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v0, ""

    .line 840
    iput-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->tempAccessToken:Ljava/lang/String;

    .line 841
    iput-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->tempRefreshToken:Ljava/lang/String;

    return-void
.end method

.method private onLoginSuccessful()V
    .locals 3

    .line 887
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/LoginActivity;->hideProgressDialog()V

    .line 889
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefHomescreenSyncTimestamp(J)V

    .line 890
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/LoginActivity;->continueApplication()V

    return-void
.end method

.method private restoreOldUser(Z)V
    .locals 2

    .line 955
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 958
    :try_start_0
    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 959
    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->getRefreshToken()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/LoginActivity;->revokeToken(Ljava/lang/String;)V

    .line 962
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity;->tempAccessToken:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lde/telekom/epub/business/TokenManager;->setAccessToken(Ljava/lang/String;)V

    .line 963
    iget-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity;->tempRefreshToken:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lde/telekom/epub/business/TokenManager;->setRefreshToken(Ljava/lang/String;)V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 965
    sget-object v0, Lde/telekom/epub/ui/activities/LoginActivity;->LOG_TAG:Ljava/lang/String;

    .line 968
    invoke-virtual {p1}, Lde/telekom/epub/business/exceptions/BackendException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    const-string v1, "Unable to restore the oauth tokens - library content will mismatch with the tokens, downloads e.g. will fail."

    .line 965
    invoke-static {v0, v1, p1}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method private revokeToken(Ljava/lang/String;)V
    .locals 3

    .line 1039
    :try_start_0
    invoke-static {p1}, Lde/telekom/epub/business/rxnet/RxManager;->revokeRefreshToken(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 1040
    invoke-virtual {p1}, Lio/reactivex/rxjava3/core/Observable;->blockingFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lokhttp3/ResponseBody;

    const-string v0, "oauth -> revoke token acknowledge: %s"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 1041
    invoke-virtual {p1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v2

    invoke-static {v0, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1044
    invoke-static {p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method private showCancelLoginScreenDialog(Z)V
    .locals 15

    move-object v13, p0

    move/from16 v0, p1

    .line 974
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/LoginActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_3

    .line 975
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/LoginActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0e01b6

    .line 976
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    if-nez v0, :cond_1

    .line 978
    iget-boolean v3, v13, Lde/telekom/epub/ui/activities/LoginActivity;->startGuidedTourAfterLoginOrCancel:Z

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    const v3, 0x7f0e038a

    .line 981
    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_1
    :goto_0
    const v3, 0x7f0e0389

    .line 979
    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    :goto_1
    const v4, 0x7f0e0388

    if-eqz v0, :cond_2

    .line 985
    iget-boolean v5, v13, Lde/telekom/epub/ui/activities/LoginActivity;->startGuidedTourAfterLoginOrCancel:Z

    if-eqz v5, :cond_2

    .line 987
    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    .line 990
    :cond_2
    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    :goto_2
    move-object v6, v4

    const v4, 0x7f0e0387

    .line 993
    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 994
    new-instance v8, Lde/telekom/epub/ui/activities/LoginActivity$4;

    invoke-direct {v8, p0, v0}, Lde/telekom/epub/ui/activities/LoginActivity$4;-><init>(Lde/telekom/epub/ui/activities/LoginActivity;Z)V

    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x1

    const/4 v12, 0x1

    const/4 v14, 0x0

    move-object v0, p0

    move-object v1, v2

    move-object v2, v3

    move-object v3, v4

    move-object v4, v7

    move-object v7, v9

    move v9, v10

    move v10, v11

    move v11, v12

    move-object v12, v14

    .line 1015
    invoke-static/range {v0 .. v12}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 1018
    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-nez v1, :cond_3

    .line 1019
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_3
    return-void
.end method

.method private trySyncThenLoginAndLoadMetadata(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 1026
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/LoginActivity;->showProgressDialog(ZZ)V

    .line 1027
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1028
    sget-object v0, Lde/telekom/epub/ui/activities/LoginActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "an old user is logged in, try to sync his metadata"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1029
    new-instance v0, Lde/telekom/epub/ui/activities/LoginActivity$SyncOldUserMetaDataBusinessListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lde/telekom/epub/ui/activities/LoginActivity$SyncOldUserMetaDataBusinessListener;-><init>(Lde/telekom/epub/ui/activities/LoginActivity;Ljava/lang/String;Lde/telekom/epub/ui/activities/LoginActivity$1;)V

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->synchronizeAllMetaData(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    goto :goto_0

    .line 1031
    :cond_0
    sget-object v0, Lde/telekom/epub/ui/activities/LoginActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "No User is logged in, so simple logged in the new user and load metadata!"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1032
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/LoginActivity;->loginAndLoadMetadata(Ljava/lang/String;)V

    :goto_0
    return-void
.end method


# virtual methods
.method addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 1049
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1050
    :cond_0
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 1052
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0, p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    .line 614
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 624
    :cond_0
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 616
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/LoginActivity;->isHomeButtonDisabled()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    return v1

    .line 619
    :cond_2
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_3

    const/4 p1, 0x0

    .line 620
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/LoginActivity;->showCancelLoginScreenDialog(Z)V

    :cond_3
    return v1
.end method

.method disposeAll()V
    .locals 3

    .line 1056
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1057
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V

    .line 1060
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    if-eqz v0, :cond_1

    .line 1061
    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->removeAllViews()V

    .line 1063
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 1064
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 1065
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 1066
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    const-string v2, "screenController"

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->removeJavascriptInterface(Ljava/lang/String;)V

    .line 1067
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1068
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1069
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->clearHistory()V

    .line 1070
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->clearCache(Z)V

    .line 1071
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    const-string v2, "about:blank"

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->loadUrl(Ljava/lang/String;)V

    .line 1072
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->onPause()V

    .line 1073
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->removeAllViews()V

    .line 1074
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->destroyDrawingCache()V

    .line 1075
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->destroy()V

    .line 1076
    iput-object v1, p0, Lde/telekom/epub/ui/activities/LoginActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    :cond_1
    return-void
.end method

.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f080418

    return v0
.end method

.method public hideProgressDialog()V
    .locals 0

    return-void
.end method

.method public synthetic lambda$onResume$0$LoginActivity(Ljava/lang/Boolean;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 913
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_0

    .line 914
    new-instance p1, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    invoke-direct {p1}, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;-><init>()V

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/LoginActivity;->handleErrors(Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public synthetic lambda$onResume$1$LoginActivity(Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 917
    invoke-static {p1}, Ltimber/log/Timber;->d(Ljava/lang/Throwable;)V

    .line 918
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/LoginActivity;->handleErrors(Ljava/lang/Throwable;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 207
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/BaseActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 p3, 0xd

    if-ne p1, p3, :cond_2

    const/4 p1, -0x1

    const/4 p3, 0x0

    if-ne p2, p1, :cond_0

    const/4 p1, 0x1

    .line 211
    invoke-virtual {p0, p1, p3}, Lde/telekom/epub/ui/activities/LoginActivity;->showProgressDialog(ZZ)V

    .line 212
    new-instance p1, Lde/telekom/epub/ui/activities/LoginActivity$DataListener;

    invoke-direct {p1, p0, p3}, Lde/telekom/epub/ui/activities/LoginActivity$DataListener;-><init>(Lde/telekom/epub/ui/activities/LoginActivity;Z)V

    .line 213
    new-instance p2, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener;

    invoke-direct {p2, p0, p1}, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedLoginListener;-><init>(Lde/telekom/epub/ui/activities/LoginActivity;Lde/telekom/epub/business/listener/BusinessServiceListener;)V

    invoke-static {p2}, Lde/telekom/epub/business/DataFacade;->registerUser(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    goto :goto_1

    .line 215
    :cond_0
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/LoginActivity;->startGuidedTourAfterLoginOrCancel:Z

    if-eqz p1, :cond_1

    .line 217
    :try_start_0
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/business/TokenManager;->deleteOAuthTokensOnly()V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 219
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 221
    :goto_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/LoginActivity;->init()V

    goto :goto_1

    .line 226
    :cond_1
    invoke-direct {p0, p3}, Lde/telekom/epub/ui/activities/LoginActivity;->restoreOldUser(Z)V

    .line 227
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/LoginActivity;->finish()V

    :cond_2
    :goto_1
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 850
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 851
    new-instance p1, Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-direct {p1, p0}, Lde/telekom/epub/utils/TolinoCookieManager;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    .line 852
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/LoginActivity;->showStatusBarNonFullscreen()V

    const p1, 0x7f0b00e0

    .line 853
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/LoginActivity;->setContentView(I)V

    .line 854
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/LoginActivity;->init()V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "onDestroy LoginActivity"

    .line 859
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 860
    iput-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->lightListener:Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity$LightButtonListener;

    .line 861
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/LoginActivity;->disposeAll()V

    const-wide/16 v0, 0x2bc

    .line 862
    invoke-static {v0, v1}, Lde/telekom/epub/utils/ScreenHelper;->fullRefreshDelay(J)V

    .line 863
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 928
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-virtual {v0}, Lde/telekom/epub/utils/TolinoCookieManager;->handlePause()V

    .line 929
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onPause()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    .line 899
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/LoginActivity;->finish()V

    return-void
.end method

.method protected onResume()V
    .locals 3

    .line 908
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    .line 909
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-virtual {v0}, Lde/telekom/epub/utils/TolinoCookieManager;->handleResume()V

    .line 910
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/LoginActivity;->isFirstStart:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 911
    invoke-static {p0, v0, v1, v0}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnection(Landroid/app/Activity;ZZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/-$$Lambda$LoginActivity$q-49WhABlVlcCFFcOtQAGThvdaM;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$LoginActivity$q-49WhABlVlcCFFcOtQAGThvdaM;-><init>(Lde/telekom/epub/ui/activities/LoginActivity;)V

    new-instance v2, Lde/telekom/epub/ui/activities/-$$Lambda$LoginActivity$Y4qWnvVKT9XXQ6U48zSTUzPNYEM;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$LoginActivity$Y4qWnvVKT9XXQ6U48zSTUzPNYEM;-><init>(Lde/telekom/epub/ui/activities/LoginActivity;)V

    .line 912
    invoke-virtual {v0, v1, v2}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    .line 920
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/LoginActivity;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    goto :goto_0

    .line 922
    :cond_0
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/LoginActivity;->isFirstStart:Z

    :goto_0
    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 0

    .line 937
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/LoginActivity;->finish()V

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 1

    const/4 v0, 0x1

    .line 946
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/LoginActivity;->initCommonViewsForType(I)V

    .line 947
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/LoginActivity;->initWebView()V

    return-void
.end method

.method public showProgressDialog(ZZ)V
    .locals 0

    return-void
.end method

.method public showProgressDialog(ZZZ)V
    .locals 0

    return-void
.end method
