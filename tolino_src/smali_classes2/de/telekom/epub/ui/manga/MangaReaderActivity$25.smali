.class Lde/telekom/epub/ui/manga/MangaReaderActivity$25;
.super Ljava/lang/Object;
.source "MangaReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaReaderActivity;->ensureRakuBridge(J)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

.field final synthetic val$app:Landroid/content/Context;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1338
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$25;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$25;->val$app:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1341
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$25;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result v0

    if-nez v0, :cond_13

    .line 1342
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$25;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuBridge;->start(Landroid/content/Context;)V

    .line 1343
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$25;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    const/4 v1, 0x1

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->bridgeStartedByReader:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$5902(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)Z

    .line 1345
    :cond_13
    return-void
.end method
