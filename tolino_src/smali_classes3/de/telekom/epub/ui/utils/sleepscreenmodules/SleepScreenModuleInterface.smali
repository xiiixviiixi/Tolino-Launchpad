.class public interface abstract Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;
.super Ljava/lang/Object;
.source "SleepScreenModuleInterface.java"


# virtual methods
.method public abstract cleanUp()V
.end method

.method public abstract getSleepScreen(Landroid/content/Context;Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;I)Landroid/graphics/Bitmap;
.end method

.method public abstract getSleepScreenName(Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;I)Ljava/lang/String;
.end method

.method public abstract hasBatteryStateInfo()Z
.end method

.method public abstract needToRegenerateSleepScreen()Z
.end method
