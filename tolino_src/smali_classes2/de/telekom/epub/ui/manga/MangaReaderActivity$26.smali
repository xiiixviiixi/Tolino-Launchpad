.class Lde/telekom/epub/ui/manga/MangaReaderActivity$26;
.super Ljava/lang/Object;
.source "MangaReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaReaderActivity;->startNextDownload()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$gen:I

.field final synthetic val$target:Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1477
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$26;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$26;->val$app:Landroid/content/Context;

    iput-object p3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$26;->val$target:Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;

    iput p4, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$26;->val$gen:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1480
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$26;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$26;->val$app:Landroid/content/Context;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$26;->val$target:Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;

    iget v3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$26;->val$gen:I

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->runNextDownload(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;I)V
    invoke-static {v0, v1, v2, v3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$6000(Lde/telekom/epub/ui/manga/MangaReaderActivity;Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;I)V

    .line 1481
    return-void
.end method
