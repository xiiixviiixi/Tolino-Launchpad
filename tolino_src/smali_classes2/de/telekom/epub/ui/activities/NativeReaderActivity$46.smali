.class Lde/telekom/epub/ui/activities/NativeReaderActivity$46;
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

    .line 3314
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$46;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 4

    .line 3315
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .line 3316
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 3

    .line 3318
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$46;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->customizeUpdating:Z
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$8400(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 3319
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$46;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->setContrastIndex(I)V
    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$8600(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)V

    .line 3320
    return-void
.end method
