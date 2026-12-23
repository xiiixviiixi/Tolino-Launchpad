.class Lde/telekom/epub/ui/activities/LauncherUpdater$7;
.super Ljava/lang/Object;
.source "LauncherUpdater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/LauncherUpdater;->startDownload(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$current:Ljava/lang/String;

.field final synthetic val$progress:Landroid/app/ProgressDialog;

.field final synthetic val$remoteVersion:Ljava/lang/String;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroid/app/ProgressDialog;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 358
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$7;->val$app:Landroid/content/Context;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$7;->val$url:Ljava/lang/String;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$7;->val$progress:Landroid/app/ProgressDialog;

    iput-object p4, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$7;->val$activity:Landroid/app/Activity;

    iput-object p5, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$7;->val$remoteVersion:Ljava/lang/String;

    iput-object p6, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$7;->val$current:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .line 361
    const-string v0, "TOLINO_UPDATE"

    .line 362
    nop

    .line 364
    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_5
    sget-object v3, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v3}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    .line 366
    if-nez v3, :cond_18

    .line 367
    new-instance v3, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    const-string v5, "Download"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 369
    :cond_18
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_2a

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-nez v4, :cond_2a

    .line 370
    iget-object v3, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$7;->val$app:Landroid/content/Context;

    invoke-virtual {v3, v2}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    .line 372
    :cond_2a
    if-eqz v3, :cond_d2

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_38

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-eqz v4, :cond_d2

    .line 375
    :cond_38
    new-instance v4, Ljava/io/File;

    const-string v5, "TolinoLaunchpad-update.apk.part"

    invoke-direct {v4, v3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 376
    new-instance v5, Ljava/io/File;

    const-string v6, "TolinoLaunchpad-update.apk"

    invoke-direct {v5, v3, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 377
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_4f

    .line 378
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 380
    :cond_4f
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "download start "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v6, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$7;->val$url:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " -> "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 381
    iget-object v3, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$7;->val$url:Ljava/lang/String;

    new-instance v6, Lde/telekom/epub/ui/activities/LauncherUpdater$7$1;

    invoke-direct {v6, p0}, Lde/telekom/epub/ui/activities/LauncherUpdater$7$1;-><init>(Lde/telekom/epub/ui/activities/LauncherUpdater$7;)V

    # invokes: Lde/telekom/epub/ui/activities/LauncherUpdater;->downloadFile(Ljava/lang/String;Ljava/io/File;Lde/telekom/epub/ui/activities/LauncherUpdater$Progress;)J
    invoke-static {v3, v4, v6}, Lde/telekom/epub/ui/activities/LauncherUpdater;->access$1000(Ljava/lang/String;Ljava/io/File;Lde/telekom/epub/ui/activities/LauncherUpdater$Progress;)J

    move-result-wide v6

    .line 397
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "download done bytes="

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 398
    iget-object v3, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$7;->val$activity:Landroid/app/Activity;

    iget-object v6, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$7;->val$remoteVersion:Ljava/lang/String;

    iget-object v7, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$7;->val$current:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/activities/LauncherUpdater;->validateApk(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v3, v4, v6, v7}, Lde/telekom/epub/ui/activities/LauncherUpdater;->access$1100(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 399
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_a5

    .line 400
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 402
    :cond_a5
    invoke-virtual {v4, v5}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_ca

    .line 405
    const/4 v4, 0x1

    invoke-virtual {v5, v4, v1}, Ljava/io/File;->setReadable(ZZ)Z
    :try_end_af
    .catchall {:try_start_5 .. :try_end_af} :catchall_da

    .line 406
    nop

    .line 407
    :try_start_b0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "update file verified version="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c6
    .catchall {:try_start_b0 .. :try_end_c6} :catchall_c7

    .line 418
    goto :goto_12e

    .line 408
    :catchall_c7
    move-exception v3

    move-object v2, v5

    goto :goto_db

    .line 403
    :cond_ca
    :try_start_ca
    new-instance v3, Ljava/io/IOException;

    const-string v4, "Cannot save update file"

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 373
    :cond_d2
    new-instance v3, Ljava/io/IOException;

    const-string v4, "Cannot create download folder"

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_da
    .catchall {:try_start_ca .. :try_end_da} :catchall_da

    .line 408
    :catchall_da
    move-exception v3

    .line 409
    :goto_db
    instance-of v4, v3, Lde/telekom/epub/ui/activities/LauncherUpdater$UpdateException;

    if-eqz v4, :cond_e4

    .line 410
    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    goto :goto_116

    .line 412
    :cond_e4
    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_ef

    invoke-virtual {v3}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_f3

    :cond_ef
    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    .line 413
    :goto_f3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$7;->val$activity:Landroid/app/Activity;

    const-string v6, "Could not download the update. Check your connection and try again."

    new-array v1, v1, [Ljava/lang/Object;

    const-string v7, "launcher_update_download_error"

    # invokes: Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    invoke-static {v5, v7, v6, v1}, Lde/telekom/epub/ui/activities/LauncherUpdater;->access$200(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "\n\n"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 417
    :goto_116
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "update failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object v5, v2

    move-object v2, v1

    .line 419
    :goto_12e
    nop

    .line 420
    nop

    .line 421
    # getter for: Lde/telekom/epub/ui/activities/LauncherUpdater;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lde/telekom/epub/ui/activities/LauncherUpdater;->access$700()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/LauncherUpdater$7$2;

    invoke-direct {v1, p0, v2, v5}, Lde/telekom/epub/ui/activities/LauncherUpdater$7$2;-><init>(Lde/telekom/epub/ui/activities/LauncherUpdater$7;Ljava/lang/String;Ljava/io/File;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 440
    return-void
.end method
