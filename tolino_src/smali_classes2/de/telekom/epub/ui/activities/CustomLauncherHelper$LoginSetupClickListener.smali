.class public final Lde/telekom/epub/ui/activities/CustomLauncherHelper$LoginSetupClickListener;
.super Ljava/lang/Object;

.implements Landroid/view/View$OnClickListener;
.implements Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;

.field private final act:Landroid/app/Activity;

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CustomLauncherHelper$LoginSetupClickListener;->act:Landroid/app/Activity;
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lde/telekom/epub/ui/activities/CustomLauncherHelper$LoginSetupClickListener;->act:Landroid/app/Activity;
    if-eqz v0, :done
    instance-of v1, v0, Lde/telekom/epub/ui/activities/BaseActivity;
    if-eqz v1, :done
    check-cast v0, Lde/telekom/epub/ui/activities/BaseActivity;

    # Stock behaviour: optional update dialog first, action only if none.
    const/4 v1, 0x0
    invoke-virtual {v0, v1, p0}, Lde/telekom/epub/ui/activities/BaseActivity;->alertOptionalUpdateIfAvailable(ZLde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)Z
    move-result v1
    if-nez v1, :done

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper$LoginSetupClickListener;->executeClickAction()V

    :done
    return-void
.end method

.method public executeClickAction()V
    .locals 4

    iget-object v0, p0, Lde/telekom/epub/ui/activities/CustomLauncherHelper$LoginSetupClickListener;->act:Landroid/app/Activity;
    if-eqz v0, :done
    instance-of v1, v0, Lde/telekom/epub/ui/activities/BaseActivity;
    if-eqz v1, :done
    check-cast v0, Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;
    move-result-object v1
    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z
    move-result v1
    if-eqz v1, :setup

    # Config present: stock login flow.
    new-instance v1, Lde/telekom/epub/ui/activities/BaseActivity$StartLoginAction;
    const/4 v2, 0x0
    invoke-direct {v1, v0, v2}, Lde/telekom/epub/ui/activities/BaseActivity$StartLoginAction;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Z)V
    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/BaseActivity$StartLoginAction;->executeClickAction()V
    goto :done

    # Config missing: stock first-run setup flow.
    :setup
    new-instance v1, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;
    const/4 v2, 0x0
    invoke-direct {v1, v0, v2}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AfterAppInitializedListener;)V
    invoke-virtual {v1}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->executeClickAction()V

    :done
    return-void
.end method
