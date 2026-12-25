.class Lde/telekom/epub/ui/manga/RakuBridge$2;
.super Ljava/lang/Object;
.source "RakuBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuBridge;->prepareHelper(Landroid/app/Activity;Lde/telekom/epub/ui/manga/RakuBridge$Callback;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$allowLocal:Z

.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$cb:Lde/telekom/epub/ui/manga/RakuBridge$Callback;


# direct methods
.method constructor <init>(ZLandroid/content/Context;Lde/telekom/epub/ui/manga/RakuBridge$Callback;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 286
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/RakuBridge$2;->val$allowLocal:Z

    iput-object p2, p0, Lde/telekom/epub/ui/manga/RakuBridge$2;->val$app:Landroid/content/Context;

    iput-object p3, p0, Lde/telekom/epub/ui/manga/RakuBridge$2;->val$cb:Lde/telekom/epub/ui/manga/RakuBridge$Callback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 290
    :try_start_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuBridge$2;->val$allowLocal:Z

    if-eqz v0, :cond_b

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuBridge$2;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuBridge;->findLocalHelper(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    .line 291
    :goto_c
    if-eqz v0, :cond_20

    .line 292
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuBridge$2;->val$cb:Lde/telekom/epub/ui/manga/RakuBridge$Callback;

    const-string v2, "Checking helper..."

    # invokes: Lde/telekom/epub/ui/manga/RakuBridge;->postStatus(Lde/telekom/epub/ui/manga/RakuBridge$Callback;Ljava/lang/String;)V
    invoke-static {v1, v2}, Lde/telekom/epub/ui/manga/RakuBridge;->access$400(Lde/telekom/epub/ui/manga/RakuBridge$Callback;Ljava/lang/String;)V

    .line 293
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuBridge$2;->val$app:Landroid/content/Context;

    invoke-static {v1, v0}, Lde/telekom/epub/ui/manga/RakuBridge;->validateApk(Landroid/content/Context;Ljava/io/File;)V

    .line 294
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuBridge$2;->val$cb:Lde/telekom/epub/ui/manga/RakuBridge$Callback;

    # invokes: Lde/telekom/epub/ui/manga/RakuBridge;->postReady(Lde/telekom/epub/ui/manga/RakuBridge$Callback;Ljava/io/File;)V
    invoke-static {v1, v0}, Lde/telekom/epub/ui/manga/RakuBridge;->access$500(Lde/telekom/epub/ui/manga/RakuBridge$Callback;Ljava/io/File;)V

    .line 295
    return-void

    .line 297
    :cond_20
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuBridge$2;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuBridge;->downloadFolder(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 298
    new-instance v1, Ljava/io/File;

    const-string v2, "RakuyomiBridgeHeadless-tolino.apk.part"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 299
    new-instance v2, Ljava/io/File;

    const-string v3, "RakuyomiBridgeHeadless-tolino.apk"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 300
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3d

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 301
    :cond_3d
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuBridge$2;->val$cb:Lde/telekom/epub/ui/manga/RakuBridge$Callback;

    const-string v3, "Downloading helper (about 40 MB)..."

    # invokes: Lde/telekom/epub/ui/manga/RakuBridge;->postStatus(Lde/telekom/epub/ui/manga/RakuBridge$Callback;Ljava/lang/String;)V
    invoke-static {v0, v3}, Lde/telekom/epub/ui/manga/RakuBridge;->access$400(Lde/telekom/epub/ui/manga/RakuBridge$Callback;Ljava/lang/String;)V

    .line 302
    const-string v0, "https://github.com/xiiixviiixi/Tolino-Launchpad/releases/latest/download/RakuyomiBridgeHeadless.apk"

    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuBridge$2;->val$cb:Lde/telekom/epub/ui/manga/RakuBridge$Callback;

    # invokes: Lde/telekom/epub/ui/manga/RakuBridge;->downloadFile(Ljava/lang/String;Ljava/io/File;Lde/telekom/epub/ui/manga/RakuBridge$Callback;)J
    invoke-static {v0, v1, v3}, Lde/telekom/epub/ui/manga/RakuBridge;->access$600(Ljava/lang/String;Ljava/io/File;Lde/telekom/epub/ui/manga/RakuBridge$Callback;)J

    .line 303
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuBridge$2;->val$app:Landroid/content/Context;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuBridge;->validateApk(Landroid/content/Context;Ljava/io/File;)V

    .line 304
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_59

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 305
    :cond_59
    invoke-virtual {v1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_6a

    .line 308
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {v2, v0, v1}, Ljava/io/File;->setReadable(ZZ)Z

    .line 309
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuBridge$2;->val$cb:Lde/telekom/epub/ui/manga/RakuBridge$Callback;

    # invokes: Lde/telekom/epub/ui/manga/RakuBridge;->postReady(Lde/telekom/epub/ui/manga/RakuBridge$Callback;Ljava/io/File;)V
    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/RakuBridge;->access$500(Lde/telekom/epub/ui/manga/RakuBridge$Callback;Ljava/io/File;)V

    .line 314
    goto :goto_9f

    .line 306
    :cond_6a
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Cannot save helper file"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_72
    .catchall {:try_start_0 .. :try_end_72} :catchall_72

    .line 310
    :catchall_72
    move-exception v0

    .line 311
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_7e

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_82

    :cond_7e
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 312
    :goto_82
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "helper prepare failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TOLINO_RAKU"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 313
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuBridge$2;->val$cb:Lde/telekom/epub/ui/manga/RakuBridge$Callback;

    # invokes: Lde/telekom/epub/ui/manga/RakuBridge;->postError(Lde/telekom/epub/ui/manga/RakuBridge$Callback;Ljava/lang/String;)V
    invoke-static {v1, v0}, Lde/telekom/epub/ui/manga/RakuBridge;->access$700(Lde/telekom/epub/ui/manga/RakuBridge$Callback;Ljava/lang/String;)V

    .line 315
    :goto_9f
    return-void
.end method
