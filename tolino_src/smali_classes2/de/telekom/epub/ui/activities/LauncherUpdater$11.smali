.class Lde/telekom/epub/ui/activities/LauncherUpdater$11;
.super Ljava/lang/Object;
.source "LauncherUpdater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/LauncherUpdater;->launchVerifiedInstaller(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$apk:Ljava/io/File;

.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$version:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 552
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$11;->val$app:Landroid/content/Context;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$11;->val$activity:Landroid/app/Activity;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$11;->val$apk:Ljava/io/File;

    iput-object p4, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$11;->val$version:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 556
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$11;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/keeper/AppDataKeeper;->flush(Landroid/content/Context;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    .line 559
    goto :goto_1f

    .line 557
    :catchall_6
    move-exception v0

    .line 558
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "backup flush failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_UPDATE"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 560
    :goto_1f
    # getter for: Lde/telekom/epub/ui/activities/LauncherUpdater;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lde/telekom/epub/ui/activities/LauncherUpdater;->access$700()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/LauncherUpdater$11$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/LauncherUpdater$11$1;-><init>(Lde/telekom/epub/ui/activities/LauncherUpdater$11;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 566
    return-void
.end method
