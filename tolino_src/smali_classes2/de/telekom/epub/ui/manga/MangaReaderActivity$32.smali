.class Lde/telekom/epub/ui/manga/MangaReaderActivity$32;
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

.field final synthetic val$a:Lde/telekom/epub/ui/manga/MangaPages$Archive;

.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$completed:Z

.field final synthetic val$completedFile:Ljava/io/File;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;Lde/telekom/epub/ui/manga/MangaPages$Archive;ZLandroid/content/Context;Ljava/io/File;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1830
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$32;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$32;->val$a:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    iput-boolean p3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$32;->val$completed:Z

    iput-object p4, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$32;->val$app:Landroid/content/Context;

    iput-object p5, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$32;->val$completedFile:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1833
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$32;->val$a:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    if-eqz v0, :cond_9

    .line 1834
    :try_start_4
    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_8

    goto :goto_9

    :catchall_8
    move-exception v0

    .line 1836
    :cond_9
    :goto_9
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$32;->val$completed:Z

    if-eqz v0, :cond_1b

    .line 1837
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$32;->val$app:Landroid/content/Context;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$32;->val$completedFile:Ljava/io/File;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/AniListSync;->onChapterCompleted(Landroid/content/Context;Ljava/io/File;)V

    .line 1838
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$32;->val$app:Landroid/content/Context;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$32;->val$completedFile:Ljava/io/File;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaStore;->handleAutoDelete(Landroid/content/Context;Ljava/io/File;)V

    .line 1840
    :cond_1b
    return-void
.end method
