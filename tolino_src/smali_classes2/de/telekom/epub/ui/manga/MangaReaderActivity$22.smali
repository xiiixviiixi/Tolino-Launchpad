.class Lde/telekom/epub/ui/manga/MangaReaderActivity$22;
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

.field final synthetic val$a:Lde/telekom/epub/ui/manga/MangaPages$Archive;

.field final synthetic val$page0:I

.field final synthetic val$request:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;ILde/telekom/epub/ui/manga/MangaPages$Archive;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1109
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iput p2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22;->val$request:I

    iput-object p3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22;->val$a:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    iput p4, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22;->val$page0:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1112
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result v0

    if-nez v0, :cond_30

    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22;->val$request:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->gen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4700(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I

    move-result v1

    if-eq v0, v1, :cond_13

    goto :goto_30

    .line 1113
    :cond_13
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22;->val$a:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22;->val$page0:I

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->targetW:I
    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3000(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I

    move-result v2

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/manga/MangaPages;->loadPage(Lde/telekom/epub/ui/manga/MangaPages$Archive;II)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1114
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$22;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->main:Landroid/os/Handler;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3900(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/manga/MangaReaderActivity$22$1;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$22$1;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity$22;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1130
    return-void

    .line 1112
    :cond_30
    :goto_30
    return-void
.end method
