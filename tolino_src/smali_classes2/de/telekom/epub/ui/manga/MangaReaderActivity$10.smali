.class Lde/telekom/epub/ui/manga/MangaReaderActivity$10;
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

    .line 397
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$10;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 5

    .line 400
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$10;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationUpdating:Z
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$800(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result p1

    if-nez p1, :cond_5b

    if-nez p3, :cond_b

    goto :goto_5b

    .line 401
    :cond_b
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$10;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationSwitch:Landroid/widget/CompoundButton;
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$1000(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/widget/CompoundButton;

    move-result-object p1

    if-eqz p1, :cond_39

    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$10;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationSwitch:Landroid/widget/CompoundButton;
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$1000(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/widget/CompoundButton;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    if-nez p1, :cond_39

    .line 402
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$10;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    const/4 p3, 0x1

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationUpdating:Z
    invoke-static {p1, p3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$802(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)Z

    .line 403
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$10;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationSwitch:Landroid/widget/CompoundButton;
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$1000(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Landroid/widget/CompoundButton;

    move-result-object p1

    invoke-virtual {p1, p3}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 404
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$10;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    const/4 v0, 0x0

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationUpdating:Z
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$802(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)Z

    .line 405
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$10;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->setLightEnabled(Z)V
    invoke-static {p1, p3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$900(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)V

    .line 407
    :cond_39
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$10;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->percentToBrightness(I)I
    invoke-static {p1, p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$1100(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)I

    move-result p3

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->setLightBrightness(I)V
    invoke-static {p1, p3}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$1200(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)V

    .line 408
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "illumination brightness="

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "TOLINO_MANGA"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 409
    return-void

    .line 400
    :cond_5b
    :goto_5b
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .line 411
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .line 413
    return-void
.end method
