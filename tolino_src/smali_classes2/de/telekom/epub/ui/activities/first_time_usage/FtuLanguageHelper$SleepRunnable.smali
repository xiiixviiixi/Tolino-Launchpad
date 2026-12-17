.class public final Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper$SleepRunnable;
.super Ljava/lang/Object;
.source "FtuLanguageHelper.java"

.implements Ljava/lang/Runnable;

.field private context:Landroid/content/Context;

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper$SleepRunnable;->context:Landroid/content/Context;
    return-void
.end method

.method public run()V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper$SleepRunnable;->context:Landroid/content/Context;
    invoke-static {v0}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->onSleepScreenChanged(Landroid/content/Context;)V
    return-void
.end method
