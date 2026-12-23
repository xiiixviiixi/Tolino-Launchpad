.class Lde/telekom/epub/ui/manga/MangaReaderActivity$11;
.super Ljava/lang/Object;
.source "MangaReaderActivity.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaReaderActivity;->bindControls()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V
    .registers 2

    .line 390
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$11;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 5

    .line 393
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$11;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationUpdating:Z
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$700(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result p1

    if-nez p1, :cond_1d

    if-nez p3, :cond_b

    goto :goto_1d

    .line 394
    :cond_b
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$11;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    const/4 p3, 0x0

    const/16 v0, 0x38

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->clampInt(III)I
    invoke-static {p2, p3, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$1400(III)I

    move-result p2

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->contrastIndex:I
    invoke-static {p1, p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$1302(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)I

    .line 395
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$11;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->applyLook()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$1500(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    .line 396
    return-void

    .line 393
    :cond_1d
    :goto_1d
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .line 398
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 3

    .line 401
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$11;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->savePrefs()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$1600(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    .line 402
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "contrast index="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$11;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->contrastIndex:I
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$1300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TOLINO_MANGA"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 403
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$11;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->rootView:Landroid/view/View;
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$1700(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 404
    return-void
.end method
