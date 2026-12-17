.class public Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;
.super Ljava/lang/Object;
.source "FirstTimeUsageRequestListenerImpl.java"

# interfaces
.implements Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final activity:Lde/telekom/epub/ui/activities/BaseActivity;

.field private finishActivityWhenDone:Z

.field private isFirstTimeUsage:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 28
    const-class v0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;Z)V
    .locals 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    .line 31
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefFirstTimeUsage()Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->isFirstTimeUsage:Z

    const/4 v0, 0x0

    .line 32
    iput-boolean v0, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->finishActivityWhenDone:Z

    .line 36
    iput-object p1, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    .line 37
    iput-boolean p2, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->isFirstTimeUsage:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;Ljava/lang/Throwable;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->showErrorDialog(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;)Z
    .locals 0

    .line 26
    iget-boolean p0, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->isFirstTimeUsage:Z

    return p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;)Lde/telekom/epub/ui/activities/BaseActivity;
    .locals 0

    .line 26
    iget-object p0, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    return-object p0
.end method

.method private showErrorDialog(Ljava/lang/Throwable;)V
    .locals 2

    .line 103
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BaseActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 106
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    instance-of v1, v0, Lde/telekom/epub/ui/activities/HomeActivity;

    if-eqz v1, :cond_1

    .line 107
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 109
    :cond_1
    new-instance v1, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl$2;-><init>(Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;)V

    invoke-virtual {v0, p1, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->showExceptionDialog(Ljava/lang/Throwable;Landroid/content/DialogInterface$OnClickListener;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public onFtuFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 47
    invoke-static {}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->getInstance()Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->clearRequestListener()V

    .line 48
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BaseActivity;->hideProgressDialog()V

    .line 49
    sget-object v0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "FTU failed abort process."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    new-instance v1, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl$1;-><init>(Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onFtuRequestsFinished()V
    .locals 3

    .line 62
    invoke-static {}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->getInstance()Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->clearRequestListener()V

    .line 63
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BaseActivity;->hideProgressDialog()V

    .line 64
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    const-class v2, Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 65
    iget-boolean v1, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->isFirstTimeUsage:Z

    const-string v2, "com.telekom.epub.application.EXTRA_START_GUIDED_TOUR_ACTIVITY_AFTER_LOGIN_OR_CANCEL"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 66
    iget-boolean v1, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->isFirstTimeUsage:Z

    xor-int/lit8 v1, v1, 0x1

    const-string v2, "com.telekom.epub.application.EXTRA_START_HOME_ACTIVITY_AFTER_LOGIN"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 67
    iget-object v1, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->startActivity(Landroid/content/Intent;)V

    .line 68
    iget-boolean v0, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->finishActivityWhenDone:Z

    if-eqz v0, :cond_0

    .line 69
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BaseActivity;->finish()V

    :cond_0
    return-void
.end method

.method public onMoreThanOneCountryOptionsAvailable()V
    .locals 3

    .line 76
    invoke-static {}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->getInstance()Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->clearRequestListener()V

    .line 77
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BaseActivity;->hideProgressDialog()V

    .line 78
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    const-class v2, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 79
    iget-boolean v1, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->isFirstTimeUsage:Z

    const-string v2, "com.telekom.epub.application.EXTRA_START_GUIDED_TOUR_ACTIVITY_AFTER_LOGIN_OR_CANCEL"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 80
    iget-object v1, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onMoreThanOneResellerOptionsAvailable()V
    .locals 3

    .line 86
    invoke-static {}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->getInstance()Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    move-result-object v0

    .line 87
    invoke-virtual {v0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->clearRequestListener()V

    .line 88
    iget-object v1, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/BaseActivity;->hideProgressDialog()V

    .line 89
    invoke-virtual {v0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->getResellerOptions()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    .line 90
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanResellerFtu;

    .line 92
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanResellerFtu;->isShowPromotion()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 93
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    const-class v2, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_0

    .line 95
    :cond_0
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    const-class v2, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 97
    :goto_0
    iget-boolean v1, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->isFirstTimeUsage:Z

    const-string v2, "com.telekom.epub.application.EXTRA_START_GUIDED_TOUR_ACTIVITY_AFTER_LOGIN_OR_CANCEL"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 98
    iget-object v1, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public setFinishActivityWhenDone(Z)V
    .locals 0

    .line 133
    iput-boolean p1, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->finishActivityWhenDone:Z

    return-void
.end method
