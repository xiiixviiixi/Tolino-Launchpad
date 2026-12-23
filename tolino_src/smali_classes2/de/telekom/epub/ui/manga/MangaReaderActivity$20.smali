.class Lde/telekom/epub/ui/manga/MangaReaderActivity$20;
.super Ljava/lang/Object;
.source "MangaReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaReaderActivity;->openVolume(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

.field final synthetic val$startPageExtra:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 887
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$20;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iput p2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$20;->val$startPageExtra:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 890
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$20;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->file:Ljava/io/File;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3900(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaPages;->open(Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaPages$Archive;

    move-result-object v4

    .line 891
    if-nez v4, :cond_1b

    .line 892
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$20;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->main:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3800(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$20$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$20$1;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity$20;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 898
    return-void

    .line 900
    :cond_1b
    invoke-virtual {v4}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->pageCount()I

    move-result v5

    .line 901
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$20;->val$startPageExtra:I

    if-lez v0, :cond_24

    goto :goto_2e

    :cond_24
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$20;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->file:Ljava/io/File;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3900(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Ljava/io/File;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaStore;->savedPage(Landroid/content/Context;Ljava/io/File;)I

    move-result v0

    .line 902
    :goto_2e
    const/4 v1, 0x1

    if-gtz v0, :cond_32

    const/4 v0, 0x1

    .line 903
    :cond_32
    if-le v0, v5, :cond_35

    move v0, v5

    .line 904
    :cond_35
    add-int/lit8 v6, v0, -0x1

    .line 905
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$20;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->targetW:I
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$2900(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I

    move-result v0

    invoke-static {v4, v6, v0}, Lde/telekom/epub/ui/manga/MangaPages;->loadPage(Lde/telekom/epub/ui/manga/MangaPages$Archive;II)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 906
    if-nez v3, :cond_55

    .line 907
    invoke-virtual {v4}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V

    .line 908
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$20;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->main:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3800(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$20$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/MangaReaderActivity$20$2;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity$20;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 914
    return-void

    .line 916
    :cond_55
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$20;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->main:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3800(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v7, Lde/telekom/epub/ui/manga/MangaReaderActivity$20$3;

    move-object v1, v7

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/ui/manga/MangaReaderActivity$20$3;-><init>(Lde/telekom/epub/ui/manga/MangaReaderActivity$20;Landroid/graphics/Bitmap;Lde/telekom/epub/ui/manga/MangaPages$Archive;II)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 931
    return-void
.end method
