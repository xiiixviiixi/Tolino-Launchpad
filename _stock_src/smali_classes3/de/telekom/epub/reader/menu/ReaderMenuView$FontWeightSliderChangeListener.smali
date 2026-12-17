.class Lde/telekom/epub/reader/menu/ReaderMenuView$FontWeightSliderChangeListener;
.super Ljava/lang/Object;
.source "ReaderMenuView.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/menu/ReaderMenuView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FontWeightSliderChangeListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;


# direct methods
.method private constructor <init>(Lde/telekom/epub/reader/menu/ReaderMenuView;)V
    .locals 0

    .line 1107
    iput-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$FontWeightSliderChangeListener;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/reader/menu/ReaderMenuView;Lde/telekom/epub/reader/menu/ReaderMenuView$1;)V
    .locals 0

    .line 1107
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/ReaderMenuView$FontWeightSliderChangeListener;-><init>(Lde/telekom/epub/reader/menu/ReaderMenuView;)V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 3

    .line 1121
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$FontWeightSliderChangeListener;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->getOptionWeightAtIndex(I)I

    move-result v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    .line 1122
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x1

    aput-object p1, v1, v2

    const-string p1, "seekbar-progress-font-weight: %d, %d"

    invoke-static {p1, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1123
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$FontWeightSliderChangeListener;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1, v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$3300(Lde/telekom/epub/reader/menu/ReaderMenuView;I)V

    return-void
.end method
