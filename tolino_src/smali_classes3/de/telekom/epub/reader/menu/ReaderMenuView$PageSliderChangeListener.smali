.class Lde/telekom/epub/reader/menu/ReaderMenuView$PageSliderChangeListener;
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
    name = "PageSliderChangeListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;


# direct methods
.method private constructor <init>(Lde/telekom/epub/reader/menu/ReaderMenuView;)V
    .locals 0

    .line 1058
    iput-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$PageSliderChangeListener;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/reader/menu/ReaderMenuView;Lde/telekom/epub/reader/menu/ReaderMenuView$1;)V
    .locals 0

    .line 1058
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/ReaderMenuView$PageSliderChangeListener;-><init>(Lde/telekom/epub/reader/menu/ReaderMenuView;)V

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
    .locals 2

    .line 1072
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$PageSliderChangeListener;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1400(Lde/telekom/epub/reader/menu/ReaderMenuView;IZ)V

    return-void
.end method
