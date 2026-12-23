.class final Lde/telekom/epub/keeper/AppDataKeeper$Lifecycle;
.super Ljava/lang/Object;
.source "AppDataKeeper.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/keeper/AppDataKeeper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Lifecycle"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/keeper/AppDataKeeper$1;)V
    .registers 2

    .line 99
    invoke-direct {p0}, Lde/telekom/epub/keeper/AppDataKeeper$Lifecycle;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    .line 102
    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .registers 2

    .line 128
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .registers 2

    .line 114
    # invokes: Lde/telekom/epub/keeper/AppDataKeeper;->requestBackup()V
    invoke-static {}, Lde/telekom/epub/keeper/AppDataKeeper;->access$200()V

    .line 115
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .registers 2

    .line 110
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    .line 124
    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .registers 2

    .line 106
    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .registers 2

    .line 119
    # invokes: Lde/telekom/epub/keeper/AppDataKeeper;->requestBackup()V
    invoke-static {}, Lde/telekom/epub/keeper/AppDataKeeper;->access$200()V

    .line 120
    return-void
.end method
