.class Lde/telekom/epub/ui/manga/RakuBridge$1;
.super Ljava/lang/Object;
.source "RakuBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuBridge;->checkForUpdate(Landroid/content/Context;Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$cb:Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;


# direct methods
.method constructor <init>(Landroid/content/Context;Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 247
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuBridge$1;->val$app:Landroid/content/Context;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/RakuBridge$1;->val$cb:Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 251
    const-string v0, "TOLINO_RAKU"

    :try_start_2
    const-string v1, "https://github.com/xiiixviiixi/Tolino-Launchpad/releases/latest/download/RakuyomiBridgeHeadless.apk"

    # invokes: Lde/telekom/epub/ui/manga/RakuBridge;->fetchRemoteModified(Ljava/lang/String;)J
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuBridge;->access$000(Ljava/lang/String;)J

    move-result-wide v1

    .line 252
    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuBridge$1;->val$app:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    const-string v4, "git.shin.rakuyomi_bridge.headless"

    .line 253
    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v3

    .line 254
    iget-wide v3, v3, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    .line 255
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "helper update check remote="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " local="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    cmp-long v5, v1, v3

    if-lez v5, :cond_41

    .line 257
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuBridge$1;->val$cb:Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;

    # invokes: Lde/telekom/epub/ui/manga/RakuBridge;->postUpdateAvailable(Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;)V
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuBridge;->access$100(Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;)V

    goto :goto_46

    .line 259
    :cond_41
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuBridge$1;->val$cb:Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;

    # invokes: Lde/telekom/epub/ui/manga/RakuBridge;->postUpToDate(Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;)V
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuBridge;->access$200(Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;)V
    :try_end_46
    .catchall {:try_start_2 .. :try_end_46} :catchall_47

    .line 265
    :goto_46
    goto :goto_72

    .line 261
    :catchall_47
    move-exception v1

    .line 262
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_53

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_57

    :cond_53
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    .line 263
    :goto_57
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "helper update check failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 264
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuBridge$1;->val$cb:Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;

    # invokes: Lde/telekom/epub/ui/manga/RakuBridge;->postUpdateError(Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;Ljava/lang/String;)V
    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/RakuBridge;->access$300(Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;Ljava/lang/String;)V

    .line 266
    :goto_72
    return-void
.end method
