.class final Lde/telekom/epub/ui/utils/SleepscreenUtil$1;
.super Ljava/lang/Object;
.source "SleepscreenUtil.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/utils/SleepscreenUtil;->onSleepScreenChanged(Landroid/content/Context;)V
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

    .line 68
    iput-object p1, p0, Lde/telekom/epub/ui/utils/SleepscreenUtil$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 71
    invoke-static {}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->access$100()Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->access$002(Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;)Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;

    .line 72
    invoke-static {}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->access$000()Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;->needToRegenerateSleepScreen()Z

    move-result v0

    const-string v1, ".jpg"

    if-nez v0, :cond_0

    new-instance v0, Ljava/io/File;

    .line 73
    invoke-static {}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->access$200()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->access$000()Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;

    move-result-object v4

    sget-object v5, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;->SUSPEND:Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;

    const/4 v6, 0x1

    invoke-interface {v4, v5, v6}, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;->getSleepScreenName(Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    .line 74
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/utils/SleepscreenUtil$1;->val$context:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->access$300(Landroid/content/Context;)Z

    .line 78
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/utils/SleepscreenUtil$1;->val$context:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getLastUsedSystemScreenOrientation()I

    move-result v0

    .line 79
    invoke-static {}, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;->values()[Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, v2, v4

    .line 80
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->access$000()Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;

    move-result-object v7

    invoke-interface {v7, v5, v0}, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;->getSleepScreenName(Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 81
    invoke-static {}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->access$200()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5}, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;->name()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v6, v5}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->access$400(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/utils/SleepscreenUtil$1;->val$context:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/ExternalSleepScreen;->sync(Landroid/content/Context;)V

    return-void
.end method
