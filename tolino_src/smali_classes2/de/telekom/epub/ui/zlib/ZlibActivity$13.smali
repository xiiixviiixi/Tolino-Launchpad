.class Lde/telekom/epub/ui/zlib/ZlibActivity$13;
.super Ljava/lang/Object;
.source "ZlibActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/zlib/ZlibActivity;->downloadBook(Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$book:Lorg/json/JSONObject;

.field final synthetic val$id:Ljava/lang/String;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/zlib/ZlibActivity;Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 489
    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->val$app:Landroid/content/Context;

    iput-object p3, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->val$book:Lorg/json/JSONObject;

    iput-object p4, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->val$id:Ljava/lang/String;

    iput-object p5, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->val$title:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 494
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->val$app:Landroid/content/Context;

    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->val$book:Lorg/json/JSONObject;

    new-instance v2, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;-><init>(Lde/telekom/epub/ui/zlib/ZlibActivity$13;)V

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/zlib/ZlibClient;->download(Landroid/content/Context;Lorg/json/JSONObject;Lde/telekom/epub/ui/zlib/ZlibClient$Progress;)Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;

    move-result-object v0
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_e

    .line 521
    goto :goto_51

    .line 517
    :catchall_e
    move-exception v0

    .line 518
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "download failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TOLINO_ZLIB"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 519
    new-instance v1, Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;

    invoke-direct {v1}, Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;-><init>()V

    .line 520
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Download failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_42

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_46

    :cond_42
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    :goto_46
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;->error:Ljava/lang/String;

    move-object v0, v1

    .line 522
    :goto_51
    nop

    .line 523
    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->handler:Landroid/os/Handler;
    invoke-static {v1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$1600(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/zlib/ZlibActivity$13$2;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/zlib/ZlibActivity$13$2;-><init>(Lde/telekom/epub/ui/zlib/ZlibActivity$13;Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 544
    return-void
.end method
