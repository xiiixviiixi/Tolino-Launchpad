.class Lde/telekom/epub/ui/manga/MangaReaderActivity$21;
.super Ljava/lang/Object;
.source "MangaReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaReaderActivity;->loadPage(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

.field final synthetic val$page0:I

.field final synthetic val$request:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1063
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iput p2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21;->val$page0:I

    iput p3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21;->val$request:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1066
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->archive:Lde/telekom/epub/ui/manga/MangaPages$Archive;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$2800(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Lde/telekom/epub/ui/manga/MangaPages$Archive;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21;->val$page0:I

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->targetW:I
    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$2900(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I

    move-result v2

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/manga/MangaPages;->loadPage(Lde/telekom/epub/ui/manga/MangaPages$Archive;II)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1067
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$21;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->main:Landroid/os/Handler;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3800(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$1;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$21$1;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity$21;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1083
    return-void
.end method
