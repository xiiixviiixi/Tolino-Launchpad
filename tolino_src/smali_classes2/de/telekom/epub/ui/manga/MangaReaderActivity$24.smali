.class Lde/telekom/epub/ui/manga/MangaReaderActivity$24;
.super Ljava/lang/Object;
.source "MangaReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaReaderActivity;->resolveOnlineNextIfPossible()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

.field final synthetic val$currentFile:Ljava/io/File;

.field final synthetic val$gen:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;ILjava/io/File;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1273
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iput p2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->val$gen:I

    iput-object p3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->val$currentFile:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 1276
    nop

    .line 1277
    nop

    .line 1279
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_4
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    const-wide/16 v3, 0x4e20

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->ensureRakuBridge(J)Z
    invoke-static {v2, v3, v4}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4900(Lde/telekom/epub/ui/manga/MangaReaderActivity;J)Z

    move-result v2

    if-eqz v2, :cond_30

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z
    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result v2

    if-nez v2, :cond_30

    iget v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->val$gen:I

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->onlineNextGen:I
    invoke-static {v3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$5000(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I

    move-result v3

    if-ne v2, v3, :cond_30

    .line 1280
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    .line 1281
    invoke-virtual {v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->val$currentFile:Ljava/io/File;

    .line 1280
    invoke-static {v2, v3}, Lde/telekom/epub/ui/manga/MangaNextChapter;->lookupOnlineNext(Landroid/content/Context;Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaNextChapter$Lookup;

    move-result-object v2

    .line 1282
    iget-object v0, v2, Lde/telekom/epub/ui/manga/MangaNextChapter$Lookup;->next:Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;

    .line 1283
    iget-boolean v1, v2, Lde/telekom/epub/ui/manga/MangaNextChapter$Lookup;->ok:Z
    :try_end_30
    .catchall {:try_start_4 .. :try_end_30} :catchall_31

    .line 1287
    :cond_30
    goto :goto_4a

    .line 1285
    :catchall_31
    move-exception v2

    .line 1286
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "next online resolve failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "TOLINO_MANGA"

    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1288
    :goto_4a
    nop

    .line 1289
    nop

    .line 1290
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->main:Landroid/os/Handler;
    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3900(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;

    invoke-direct {v3, p0, v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity$24$1;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity$24;Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;Z)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1327
    return-void
.end method
