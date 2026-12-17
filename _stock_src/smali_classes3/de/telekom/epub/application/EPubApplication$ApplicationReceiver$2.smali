.class Lde/telekom/epub/application/EPubApplication$ApplicationReceiver$2;
.super Ljava/lang/Object;
.source "EPubApplication.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;->receiverConnectivity()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;

.field final synthetic val$deliverableBeforeSync:Lde/telekom/epub/business/beans/BeanDeliverable;


# direct methods
.method constructor <init>(Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    .line 276
    iput-object p1, p0, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver$2;->this$1:Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;

    iput-object p2, p0, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver$2;->val$deliverableBeforeSync:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 1

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "sync ApplicationReceiver sync failed"

    .line 280
    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 11

    .line 286
    iget-object v0, p0, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver$2;->val$deliverableBeforeSync:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v0

    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->getDeliverable(J)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 289
    invoke-static {}, Lde/telekom/epub/business/http/MergeConflictManager;->isConflictValid()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 291
    invoke-static {}, Lde/telekom/epub/business/http/MergeConflictManager;->getPosition()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 294
    :cond_0
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getBookmarkPosition()Ljava/lang/String;

    move-result-object v1

    .line 297
    :goto_0
    iget-object v2, p0, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver$2;->val$deliverableBeforeSync:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getBookmarkPosition()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    new-array v4, v3, [Ljava/lang/Object;

    .line 298
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    const-string v5, "sync ApplicationReceiver sync finished isChanged %s"

    invoke-static {v5, v4}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 299
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v4

    invoke-virtual {v4}, Lde/telekom/epub/application/EPubApplication;->getCurrentActivity()Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v4

    instance-of v4, v4, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    if-eqz v2, :cond_2

    new-array v2, v3, [Ljava/lang/Object;

    .line 301
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v2, v6

    const-string v3, "sync ApplicationReceiver sync finished isNowBasicViewerActivity %s"

    invoke-static {v3, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v4, :cond_1

    .line 304
    :try_start_0
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/EPubApplication;->getCurrentActivity()Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    .line 305
    invoke-virtual {v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getDeliverable()Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 306
    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v7

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v9

    cmp-long v0, v7, v9

    if-nez v0, :cond_2

    .line 308
    invoke-virtual {v2, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->showSyncAndNavigationDialog(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    new-array v1, v6, [Ljava/lang/Object;

    const-string v2, "ClassCastException directly after check. Corner case happened."

    .line 312
    invoke-static {v0, v2, v1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1

    .line 315
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver$2;->val$deliverableBeforeSync:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableIdSanitized()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/utils/Utils;->deleteScreenshot(Ljava/lang/String;)Z

    :cond_2
    :goto_1
    if-eqz v4, :cond_3

    .line 320
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/EPubApplication;->getCurrentActivity()Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->updateDeliverableAfterSyncOnWakeUp()V

    .line 323
    :cond_3
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/EPubApplication;->getCurrentActivity()Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    instance-of v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity;

    if-eqz v0, :cond_4

    .line 325
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/EPubApplication;->getCurrentActivity()Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->updateReadingProgress()V

    :cond_4
    return-void
.end method
