.class public Lde/telekom/epub/epd/ScreenRefreshReceiver;
.super Landroid/content/BroadcastReceiver;
.source "ScreenRefreshReceiver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;
    }
.end annotation


# static fields
.field public static final EXTRA_DISABLE_REFRESH_AFTER_DETACH:Ljava/lang/String; = "de.telekom.epub.intent.EXTRA_DISABLE_REFRESH_AFTER_DETACH"


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final refreshHandler:Landroid/os/Handler;

.field private final refreshPerformer:Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 2

    .line 41
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 36
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver;->refreshHandler:Landroid/os/Handler;

    .line 37
    new-instance v0, Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;-><init>(Lde/telekom/epub/epd/ScreenRefreshReceiver$1;)V

    iput-object v0, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver;->refreshPerformer:Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;

    .line 42
    iput-object p1, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver;->activity:Landroid/app/Activity;

    return-void
.end method

.method private cancelPendingRefresh()V
    .locals 2

    .line 47
    iget-object v0, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver;->refreshHandler:Landroid/os/Handler;

    iget-object v1, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver;->refreshPerformer:Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private triggerRefresh(Landroid/content/Intent;)V
    .locals 7

    const-string v0, "delay"

    .line 55
    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 56
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    int-to-long v0, v0

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x1f4

    :goto_0
    const-string v2, "rootViewID"

    .line 60
    invoke-virtual {p1, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, -0x1

    .line 61
    invoke-virtual {p1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 62
    iget-object v3, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver;->refreshPerformer:Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;

    iget-object v4, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver;->activity:Landroid/app/Activity;

    invoke-virtual {v4, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v3, v2}, Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;->setViewToRefresh(Landroid/view/View;)V

    const-string v2, "mode"

    .line 65
    invoke-virtual {p1, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 66
    iget-object v3, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver;->refreshPerformer:Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v3, v2}, Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;->setWaveformMode(I)V

    :cond_1
    const-string v2, "regionalRefresh"

    .line 70
    invoke-virtual {p1, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 71
    invoke-virtual {p1, v2}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    .line 72
    new-instance v2, Landroid/graphics/Rect;

    const-string v3, "left"

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    const-string v4, "top"

    invoke-virtual {p1, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    const-string v5, "right"

    invoke-virtual {p1, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v5

    const-string v6, "bottom"

    invoke-virtual {p1, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    invoke-direct {v2, v3, v4, v5, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 73
    iget-object p1, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver;->refreshPerformer:Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;

    invoke-virtual {p1, v2}, Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;->setRectForRegionalRefresh(Landroid/graphics/Rect;)V

    .line 77
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver;->refreshHandler:Landroid/os/Handler;

    iget-object v2, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver;->refreshPerformer:Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;

    invoke-virtual {p1, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method


# virtual methods
.method public dialog_detached(Landroid/content/Intent;)V
    .locals 3

    .line 118
    iget-object v0, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver;->activity:Landroid/app/Activity;

    instance-of v1, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;

    if-eqz v1, :cond_0

    .line 119
    check-cast v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->setLastTimeSurfaceFlingerActive(J)V

    .line 123
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->isPreloading()Z

    move-result v0

    if-nez v0, :cond_3

    .line 125
    :cond_1
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_CTM_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "de.telekom.epub.intent.EXTRA_DISABLE_REFRESH_AFTER_DETACH"

    .line 126
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_3

    .line 129
    invoke-direct {p0, p1}, Lde/telekom/epub/epd/ScreenRefreshReceiver;->triggerRefresh(Landroid/content/Intent;)V

    :cond_3
    const-string v0, "enableSuspend"

    .line 133
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 134
    invoke-virtual {p0}, Lde/telekom/epub/epd/ScreenRefreshReceiver;->enable_2_steps_suspend()V

    :cond_4
    return-void
.end method

.method public eink_refresh(Landroid/content/Intent;)V
    .locals 3

    .line 141
    iget-object v0, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver;->activity:Landroid/app/Activity;

    instance-of v1, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;

    if-eqz v1, :cond_0

    .line 142
    check-cast v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->setLastTimeSurfaceFlingerActive(J)V

    .line 144
    :cond_0
    invoke-direct {p0, p1}, Lde/telekom/epub/epd/ScreenRefreshReceiver;->triggerRefresh(Landroid/content/Intent;)V

    return-void
.end method

.method public enable_2_steps_suspend()V
    .locals 1

    .line 155
    iget-object v0, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->checkConditionsOf2ss(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->is2StepsSuspend()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 156
    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->setEpubDialogOpened(Z)V

    :cond_0
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 7

    .line 82
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 83
    iget-object v0, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver;->refreshPerformer:Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;

    invoke-static {v0}, Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;->access$100(Lde/telekom/epub/epd/ScreenRefreshReceiver$RefreshPerformer;)V

    .line 84
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onReceive(Intent.action = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p1, :cond_6

    const/4 v0, -0x1

    .line 86
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, 0x5

    const/4 v4, 0x4

    const/4 v5, 0x3

    const/4 v6, 0x2

    sparse-switch v2, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "de.telekom.epub.action.OVERLAY_DETACHED"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v1, 0x2

    goto :goto_1

    :sswitch_1
    const-string v1, "de.telekom.epub.action.OVERLAY_ATTACHED"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    goto :goto_1

    :sswitch_2
    const-string v1, "enableSuspend"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v1, 0x5

    goto :goto_1

    :sswitch_3
    const-string v1, "android.intent.action.EINK_REFRESH"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v1, 0x3

    goto :goto_1

    :sswitch_4
    const-string v1, "android.intent.action.epub_refresh_after_useractivity"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v1, 0x4

    goto :goto_1

    :sswitch_5
    const-string v2, "android.intent.action.SCREEN_OFF"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v1, -0x1

    :goto_1
    if-eqz v1, :cond_5

    if-eq v1, v6, :cond_4

    if-eq v1, v5, :cond_3

    if-eq v1, v4, :cond_2

    if-eq v1, v3, :cond_1

    goto :goto_2

    .line 103
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/epd/ScreenRefreshReceiver;->enable_2_steps_suspend()V

    goto :goto_2

    .line 100
    :cond_2
    invoke-virtual {p0}, Lde/telekom/epub/epd/ScreenRefreshReceiver;->refresh_inactivity()V

    goto :goto_2

    .line 97
    :cond_3
    invoke-virtual {p0, p2}, Lde/telekom/epub/epd/ScreenRefreshReceiver;->eink_refresh(Landroid/content/Intent;)V

    goto :goto_2

    .line 94
    :cond_4
    invoke-virtual {p0, p2}, Lde/telekom/epub/epd/ScreenRefreshReceiver;->dialog_detached(Landroid/content/Intent;)V

    goto :goto_2

    .line 88
    :cond_5
    invoke-virtual {p0}, Lde/telekom/epub/epd/ScreenRefreshReceiver;->screen_off()V

    :cond_6
    :goto_2
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7ed8ea7f -> :sswitch_5
        -0x6f9c4bfd -> :sswitch_4
        -0x3e8e28de -> :sswitch_3
        -0x2ba996c7 -> :sswitch_2
        0xc0d6351 -> :sswitch_1
        0x2a33711f -> :sswitch_0
    .end sparse-switch
.end method

.method public refresh_inactivity()V
    .locals 1

    .line 149
    iget-object v0, p0, Lde/telekom/epub/epd/ScreenRefreshReceiver;->activity:Landroid/app/Activity;

    instance-of v0, v0, Lde/telekom/epub/ui/activities/SlideshowActivity;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 150
    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->fullRefresh(Z)V

    :cond_0
    return-void
.end method

.method public screen_off()V
    .locals 0

    .line 110
    invoke-direct {p0}, Lde/telekom/epub/epd/ScreenRefreshReceiver;->cancelPendingRefresh()V

    return-void
.end method
