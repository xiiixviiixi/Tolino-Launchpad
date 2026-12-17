.class Lde/telekom/epub/reader/menu/ReaderMenuView$FontSizeSliderChangeListener;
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
    name = "FontSizeSliderChangeListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;


# direct methods
.method private constructor <init>(Lde/telekom/epub/reader/menu/ReaderMenuView;)V
    .locals 0

    .line 1077
    iput-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$FontSizeSliderChangeListener;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/reader/menu/ReaderMenuView;Lde/telekom/epub/reader/menu/ReaderMenuView$1;)V
    .locals 0

    .line 1077
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/ReaderMenuView$FontSizeSliderChangeListener;-><init>(Lde/telekom/epub/reader/menu/ReaderMenuView;)V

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

    .line 1091
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    invoke-static {v0}, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->getOptionAtIndex(I)Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    move-result-object v0

    iget v0, v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->value:F

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    .line 1092
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "seekbar-progress-font-size: %d"

    invoke-static {p1, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1093
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$FontSizeSliderChangeListener;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1, v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$3200(Lde/telekom/epub/reader/menu/ReaderMenuView;F)V

    return-void
.end method
