.class final Lde/telekom/epub/utils/ScreenHelper$4;
.super Ljava/lang/Thread;
.source "ScreenHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/utils/ScreenHelper;->enable2StepssuspendWithoutCancer(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 660
    iput-object p1, p0, Lde/telekom/epub/utils/ScreenHelper$4;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "enable2StepssuspendWithoutCancer() shutdown wifi"

    new-array v3, v1, [Ljava/lang/Object;

    .line 664
    invoke-static {v2, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 665
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->getInstance()Lde/telekom/epub/utils/wifi/WiFiUtils;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/utils/wifi/WiFiUtils;->WiFiUnload()V

    const-string v2, "enable2StepssuspendWithoutCancer() 2-steps-suspend starts"

    new-array v3, v1, [Ljava/lang/Object;

    .line 666
    invoke-static {v2, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 667
    iget-object v2, p0, Lde/telekom/epub/utils/ScreenHelper$4;->val$context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "power_enhance_enable"

    invoke-static {v2, v3, v0}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 668
    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->access$102(Z)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    new-array v0, v0, [Ljava/lang/Object;

    .line 671
    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const-string v1, "enable2StepssuspendWithoutCancer() shutdown wifi %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method
