.class Lde/telekom/epub/skoti/library/SkotiPresenter$2;
.super Ljava/lang/Object;
.source "SkotiPresenter.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/skoti/library/SkotiPresenter;->lambda$runPendingSync$6(Ljava/lang/Boolean;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/skoti/library/SkotiPresenter;


# direct methods
.method constructor <init>(Lde/telekom/epub/skoti/library/SkotiPresenter;)V
    .locals 0

    .line 219
    iput-object p1, p0, Lde/telekom/epub/skoti/library/SkotiPresenter$2;->this$0:Lde/telekom/epub/skoti/library/SkotiPresenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic lambda$onCallFailed$0$SkotiPresenter$2()V
    .locals 2

    .line 224
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter$2;->this$0:Lde/telekom/epub/skoti/library/SkotiPresenter;

    invoke-static {v0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->access$100(Lde/telekom/epub/skoti/library/SkotiPresenter;)V

    .line 225
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter$2;->this$0:Lde/telekom/epub/skoti/library/SkotiPresenter;

    const-string v1, "offline.period.expired"

    invoke-static {v0, v1}, Lde/telekom/epub/skoti/library/SkotiPresenter;->access$400(Lde/telekom/epub/skoti/library/SkotiPresenter;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 226
    iget-object v1, p0, Lde/telekom/epub/skoti/library/SkotiPresenter$2;->this$0:Lde/telekom/epub/skoti/library/SkotiPresenter;

    invoke-static {v1}, Lde/telekom/epub/skoti/library/SkotiPresenter;->access$000(Lde/telekom/epub/skoti/library/SkotiPresenter;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Lde/telekom/epub/skoti/utils/SkotiUi;->createInfoDialog(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public synthetic lambda$onCallFinished$1$SkotiPresenter$2()V
    .locals 1

    .line 237
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter$2;->this$0:Lde/telekom/epub/skoti/library/SkotiPresenter;

    invoke-static {v0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->access$100(Lde/telekom/epub/skoti/library/SkotiPresenter;)V

    .line 238
    invoke-static {}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->storeRegistrationTime()Z

    return-void
.end method

.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 1

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "skoti -> Library PendingSync failed!"

    .line 222
    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 223
    iget-object p1, p0, Lde/telekom/epub/skoti/library/SkotiPresenter$2;->this$0:Lde/telekom/epub/skoti/library/SkotiPresenter;

    invoke-static {p1}, Lde/telekom/epub/skoti/library/SkotiPresenter;->access$000(Lde/telekom/epub/skoti/library/SkotiPresenter;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    new-instance v0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$2$m9SRjCVHomkky6MoiGykwEMIPOI;

    invoke-direct {v0, p0}, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$2$m9SRjCVHomkky6MoiGykwEMIPOI;-><init>(Lde/telekom/epub/skoti/library/SkotiPresenter$2;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 3

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "skoti -> Library PendingSync Successful"

    .line 232
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 233
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setSkotiSyncPending(Z)V

    .line 234
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter$2;->this$0:Lde/telekom/epub/skoti/library/SkotiPresenter;

    invoke-static {v0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->access$300(Lde/telekom/epub/skoti/library/SkotiPresenter;)Lde/telekom/epub/skoti/library/SkotiBookContainer;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/skoti/library/SkotiBookContainer;->updateThreadAction()V

    .line 236
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter$2;->this$0:Lde/telekom/epub/skoti/library/SkotiPresenter;

    invoke-static {v0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->access$000(Lde/telekom/epub/skoti/library/SkotiPresenter;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$2$gcmUwgy4KMgjzw-QswLggiCX_wo;

    invoke-direct {v1, p0}, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$2$gcmUwgy4KMgjzw-QswLggiCX_wo;-><init>(Lde/telekom/epub/skoti/library/SkotiPresenter$2;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
