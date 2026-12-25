.class Lde/telekom/epub/ui/manga/MangaReaderActivity$27;
.super Ljava/lang/Object;
.source "MangaReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaReaderActivity;->postNextDownloadPct(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

.field final synthetic val$gen:I

.field final synthetic val$pct:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1486
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$27;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iput p2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$27;->val$gen:I

    iput p3, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$27;->val$pct:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1489
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$27;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$3300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result v0

    if-nez v0, :cond_33

    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$27;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$27;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->downloadGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$6100(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I

    move-result v1

    if-ne v0, v1, :cond_33

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$27;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->downloadingNext:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$6200(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result v0

    if-nez v0, :cond_1b

    goto :goto_33

    .line 1490
    :cond_1b
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$27;->val$pct:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$27;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadPct:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$6300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I

    move-result v1

    if-ne v0, v1, :cond_26

    return-void

    .line 1491
    :cond_26
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$27;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$27;->val$pct:I

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->nextDownloadPct:I
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$6302(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)I

    .line 1492
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$27;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateNextDownloadButton()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$5600(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    .line 1493
    return-void

    .line 1489
    :cond_33
    :goto_33
    return-void
.end method
