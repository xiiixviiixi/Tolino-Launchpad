.class Lde/telekom/epub/ui/manga/MangaReaderActivity$23;
.super Ljava/lang/Object;
.source "MangaReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaReaderActivity;->prefetch(I)V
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
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;IILde/telekom/epub/ui/manga/MangaPages$Archive;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1142
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iput p2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->val$request:I

    iput p3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->val$page0:I

    iput-object p4, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->val$a:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1145
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result v0

    if-nez v0, :cond_38

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$2100(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result v0

    if-nez v0, :cond_38

    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->val$request:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->gen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4700(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I

    move-result v1

    if-eq v0, v1, :cond_1b

    goto :goto_38

    .line 1154
    :cond_1b
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->val$a:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->val$page0:I

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->targetW:I
    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3000(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I

    move-result v2

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/manga/MangaPages;->loadPage(Lde/telekom/epub/ui/manga/MangaPages$Archive;II)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1155
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->main:Landroid/os/Handler;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3900(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/manga/MangaReaderActivity$23$2;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$23$2;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity$23;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1171
    return-void

    .line 1146
    :cond_38
    :goto_38
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->main:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3900(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$23$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$23$1;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity$23;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1152
    return-void
.end method
