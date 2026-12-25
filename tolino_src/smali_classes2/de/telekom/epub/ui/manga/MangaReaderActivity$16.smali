.class Lde/telekom/epub/ui/manga/MangaReaderActivity$16;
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

    .line 484
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$16;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 5

    .line 487
    add-int/lit8 p2, p2, 0x5

    mul-int/lit8 p2, p2, 0xa

    .line 488
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$16;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomValue:Landroid/widget/TextView;
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$2500(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/widget/TextView;

    move-result-object p1

    if-eqz p1, :cond_28

    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$16;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomValue:Landroid/widget/TextView;
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$2500(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/widget/TextView;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "%"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 489
    :cond_28
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$16;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsUpdating:Z
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$1900(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result p1

    if-eqz p1, :cond_31

    return-void

    .line 490
    :cond_31
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$16;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$2600(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I

    move-result p1

    if-ne p2, p1, :cond_3a

    return-void

    .line 491
    :cond_3a
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$16;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->zoomPercent:I
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$2600(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I

    move-result p3

    sub-int/2addr p2, p3

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->adjustZoom(I)V
    invoke-static {p1, p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$2700(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)V

    .line 492
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .line 494
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .line 496
    return-void
.end method
