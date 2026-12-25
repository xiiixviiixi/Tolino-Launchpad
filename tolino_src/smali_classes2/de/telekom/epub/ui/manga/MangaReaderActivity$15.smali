.class Lde/telekom/epub/ui/manga/MangaReaderActivity$15;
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

    .line 466
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$15;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 5

    .line 469
    add-int/lit8 p2, p2, 0x1

    mul-int/lit8 p2, p2, 0xa

    .line 470
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$15;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollValue:Landroid/widget/TextView;
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$2300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/widget/TextView;

    move-result-object p1

    if-eqz p1, :cond_28

    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$15;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollValue:Landroid/widget/TextView;
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$2300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/widget/TextView;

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

    .line 471
    :cond_28
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$15;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsUpdating:Z
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$1900(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result p1

    if-eqz p1, :cond_31

    return-void

    .line 472
    :cond_31
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$15;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollPercent:I
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$2400(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I

    move-result p1

    if-ne p2, p1, :cond_3a

    return-void

    .line 473
    :cond_3a
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$15;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollPercent:I
    invoke-static {p1, p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$2402(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)I

    .line 474
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$15;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->savePrefs()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$1700(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    .line 475
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "controls scroll="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$15;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->scrollPercent:I
    invoke-static {p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$2400(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "TOLINO_MANGA"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 476
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .line 478
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .line 480
    return-void
.end method
