.class Lde/telekom/epub/ui/manga/MangaReaderActivity$31;
.super Ljava/lang/Object;
.source "MangaReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaReaderActivity;->onDestroy()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

.field final synthetic val$cancelJobId:Ljava/lang/String;

.field final synthetic val$stopBridge:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;Ljava/lang/String;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1805
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$31;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$31;->val$cancelJobId:Ljava/lang/String;

    iput-boolean p3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$31;->val$stopBridge:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 1809
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$31;->val$cancelJobId:Ljava/lang/String;

    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuClient;->cancelJob(Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    .line 1811
    goto :goto_7

    .line 1810
    :catchall_6
    move-exception v0

    .line 1812
    :goto_7
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$31;->val$stopBridge:Z

    if-eqz v0, :cond_16

    .line 1814
    :try_start_b
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$31;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuBridge;->stop(Landroid/content/Context;)V
    :try_end_14
    .catchall {:try_start_b .. :try_end_14} :catchall_15

    .line 1816
    goto :goto_16

    .line 1815
    :catchall_15
    move-exception v0

    .line 1818
    :cond_16
    :goto_16
    return-void
.end method
