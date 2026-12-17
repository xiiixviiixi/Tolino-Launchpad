.class public Lde/telekom/epub/ui/activities/BaseActivity$SynchronizeServiceListener;
.super Ljava/lang/Object;
.source "BaseActivity.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BaseActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "SynchronizeServiceListener"
.end annotation


# instance fields
.field private final runnableToRunOnUiThreadIfCalledFinished:Ljava/lang/Runnable;

.field private showStatusbarNotification:Z

.field final synthetic this$0:Lde/telekom/epub/ui/activities/BaseActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;Ljava/lang/Runnable;Z)V
    .locals 0

    .line 366
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x1

    .line 362
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$SynchronizeServiceListener;->showStatusbarNotification:Z

    .line 367
    iput-object p2, p0, Lde/telekom/epub/ui/activities/BaseActivity$SynchronizeServiceListener;->runnableToRunOnUiThreadIfCalledFinished:Ljava/lang/Runnable;

    .line 368
    iput-boolean p3, p0, Lde/telekom/epub/ui/activities/BaseActivity$SynchronizeServiceListener;->showStatusbarNotification:Z

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 6

    .line 374
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$SynchronizeServiceListener;->showStatusbarNotification:Z

    if-eqz p1, :cond_1

    .line 375
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result p1

    if-eqz p1, :cond_0

    const p1, 0x7f070114

    const v0, 0x7f070114

    goto :goto_0

    :cond_0
    const p1, 0x7f02000a

    const v0, 0x7f02000a

    .line 376
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    .line 377
    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BaseActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const v1, 0x7f0e05b7

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v4, p0, Lde/telekom/epub/ui/activities/BaseActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    const/4 v5, 0x1

    const-string v2, "PagePlace"

    const-string v3, "sync failed!"

    .line 376
    invoke-static/range {v0 .. v5}, Lde/telekom/epub/utils/StatusNotificationHelper;->statusNotifyWithinSeconds(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;I)Landroid/app/Notification;

    .line 380
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BaseActivity;->hideProgressDialog()V

    return-void
.end method

.method public onCallFinished()V
    .locals 7

    .line 386
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefHomescreenSyncTimestamp(J)V

    .line 387
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$SynchronizeServiceListener;->runnableToRunOnUiThreadIfCalledFinished:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 388
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 390
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$SynchronizeServiceListener;->showStatusbarNotification:Z

    if-eqz v0, :cond_2

    .line 391
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0x7f070115

    const v1, 0x7f070115

    goto :goto_0

    :cond_1
    const v0, 0x7f02000b

    const v1, 0x7f02000b

    .line 392
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    .line 393
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BaseActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const v2, 0x7f0e05b8

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v5, p0, Lde/telekom/epub/ui/activities/BaseActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    const/4 v6, 0x1

    const-string v3, "PagePlace"

    const-string v4, "sync is successful!"

    .line 392
    invoke-static/range {v1 .. v6}, Lde/telekom/epub/utils/StatusNotificationHelper;->statusNotify(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;I)Landroid/app/Notification;

    .line 395
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/utils/StatusNotificationHelper;->cancelNotificationAfterSeconds(Landroid/app/Activity;I)V

    :cond_2
    return-void
.end method
