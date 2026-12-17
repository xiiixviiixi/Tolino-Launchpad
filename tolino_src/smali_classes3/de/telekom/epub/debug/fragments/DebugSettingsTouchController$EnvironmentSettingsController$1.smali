.class Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController$1;
.super Ljava/lang/Object;
.source "DebugSettingsTouchController.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;->initEnvironmentSelection()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;


# direct methods
.method constructor <init>(Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController$1;->this$0:Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onItemSelected$0(Ljava/lang/Boolean;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 65
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "ResellerConfig Ok -> restarting app!"

    goto :goto_0

    :cond_0
    const-string p0, "ResellerConfig Failed or FTU -> try again!"

    :goto_0
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public synthetic lambda$onItemSelected$1$DebugSettingsTouchController$EnvironmentSettingsController$1(Ljava/lang/Boolean;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 70
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController$1;->this$0:Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;

    invoke-static {v0}, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;->access$000(Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;)Z

    move-result v0

    invoke-static {p1, v0}, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController;->restartApp(Landroid/content/Context;Z)V

    return-void
.end method

.method public synthetic lambda$onItemSelected$2$DebugSettingsTouchController$EnvironmentSettingsController$1(Ljava/lang/Throwable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 72
    invoke-static {p1}, Ltimber/log/Timber;->d(Ljava/lang/Throwable;)V

    .line 73
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController$1;->this$0:Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;

    invoke-static {v0}, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;->access$000(Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;)Z

    move-result v0

    invoke-static {p1, v0}, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController;->restartApp(Landroid/content/Context;Z)V

    return-void
.end method

.method public synthetic lambda$onItemSelected$3$DebugSettingsTouchController$EnvironmentSettingsController$1()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "ResellerConfig - Completed!"

    .line 75
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 76
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController$1;->this$0:Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;

    invoke-static {v1}, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;->access$000(Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;)Z

    move-result v1

    invoke-static {v0, v1}, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController;->restartApp(Landroid/content/Context;Z)V

    return-void
.end method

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

    .line 56
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefsAppproperties()I

    move-result p1

    if-ne p1, p3, :cond_0

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string p2, "Selected environment is already active!"

    .line 57
    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 61
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1, p3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefAppproperties(I)V

    .line 62
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->initDebugTools()V

    .line 64
    iget-object p1, p0, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController$1;->this$0:Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;

    invoke-static {p1}, Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;->access$000(Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController;)Z

    move-result p1

    invoke-static {p1}, Lde/telekom/epub/debug/EnvironmentConstants;->requestNewResellerConfigObs(Z)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    sget-object p2, Lde/telekom/epub/debug/fragments/-$$Lambda$DebugSettingsTouchController$EnvironmentSettingsController$1$iRmn_SXctQhMf7UhuX_FLjf6mk0;->INSTANCE:Lde/telekom/epub/debug/fragments/-$$Lambda$DebugSettingsTouchController$EnvironmentSettingsController$1$iRmn_SXctQhMf7UhuX_FLjf6mk0;

    .line 65
    invoke-virtual {p1, p2}, Lio/reactivex/rxjava3/core/Observable;->doOnNext(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    const-wide/16 p2, 0x7d0

    sget-object p4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 67
    invoke-virtual {p1, p2, p3, p4}, Lio/reactivex/rxjava3/core/Observable;->delay(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 68
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    new-instance p2, Lde/telekom/epub/debug/fragments/-$$Lambda$DebugSettingsTouchController$EnvironmentSettingsController$1$sWV2fcN7woOkHxz8j6mc8r2h3fk;

    invoke-direct {p2, p0}, Lde/telekom/epub/debug/fragments/-$$Lambda$DebugSettingsTouchController$EnvironmentSettingsController$1$sWV2fcN7woOkHxz8j6mc8r2h3fk;-><init>(Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController$1;)V

    new-instance p3, Lde/telekom/epub/debug/fragments/-$$Lambda$DebugSettingsTouchController$EnvironmentSettingsController$1$oT13rsWImejxL8hDaVWJBHoyRdg;

    invoke-direct {p3, p0}, Lde/telekom/epub/debug/fragments/-$$Lambda$DebugSettingsTouchController$EnvironmentSettingsController$1$oT13rsWImejxL8hDaVWJBHoyRdg;-><init>(Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController$1;)V

    new-instance p4, Lde/telekom/epub/debug/fragments/-$$Lambda$DebugSettingsTouchController$EnvironmentSettingsController$1$El2-FpA-vj80gKsWIylxJJ3s-jY;

    invoke-direct {p4, p0}, Lde/telekom/epub/debug/fragments/-$$Lambda$DebugSettingsTouchController$EnvironmentSettingsController$1$El2-FpA-vj80gKsWIylxJJ3s-jY;-><init>(Lde/telekom/epub/debug/fragments/DebugSettingsTouchController$EnvironmentSettingsController$1;)V

    .line 69
    invoke-virtual {p1, p2, p3, p4}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/disposables/Disposable;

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
