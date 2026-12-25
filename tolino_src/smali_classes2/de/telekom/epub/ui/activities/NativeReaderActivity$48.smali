.class Lde/telekom/epub/ui/activities/NativeReaderActivity$48;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->buildCustomizePanel(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V
    .registers 2

    .line 3344
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$48;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 4

    .line 3346
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$48;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pagesValue:Landroid/widget/TextView;
    invoke-static {p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$8800(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Landroid/widget/TextView;

    move-result-object p1

    if-eqz p1, :cond_1d

    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$48;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshEnabled:Z
    invoke-static {p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$8900(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Z

    move-result p1

    if-eqz p1, :cond_1d

    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$48;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pagesValue:Landroid/widget/TextView;
    invoke-static {p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$8800(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Landroid/widget/TextView;

    move-result-object p1

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pagesTitleText(I)Ljava/lang/String;
    invoke-static {p2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$9000(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3347
    :cond_1d
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .line 3348
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 4

    .line 3350
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$48;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->customizeUpdating:Z
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$8400(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Z

    move-result v0

    if-nez v0, :cond_4f

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$48;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshEnabled:Z
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$8900(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_4f

    .line 3351
    :cond_11
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    const/16 v0, 0x14

    const/4 v1, 0x0

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->clampInt(III)I
    invoke-static {p1, v1, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$9100(III)I

    move-result p1

    .line 3352
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$48;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshEveryPages:I
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$9200(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v0

    if-ne p1, v0, :cond_25

    return-void

    .line 3353
    :cond_25
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$48;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->refreshEveryPages:I
    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$9202(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I

    .line 3354
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$48;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageTurnsSinceRefresh:I
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2302(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I

    .line 3355
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$48;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    const-string v1, "refresh_every_pages"

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->saveCustomizationInt(Ljava/lang/String;I)V
    invoke-static {v0, v1, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$6000(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;I)V

    .line 3356
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "refresh every pages="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TOLINO_NATIVE"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3357
    return-void

    .line 3350
    :cond_4f
    :goto_4f
    return-void
.end method
