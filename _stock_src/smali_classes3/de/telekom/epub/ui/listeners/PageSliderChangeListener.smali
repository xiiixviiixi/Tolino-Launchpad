.class public Lde/telekom/epub/ui/listeners/PageSliderChangeListener;
.super Ljava/lang/Object;
.source "PageSliderChangeListener.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/listeners/PageSliderChangeListener$OnPageSelectedListener;
    }
.end annotation


# static fields
.field protected static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final pageCount:D

.field private final seekbarEventListener:Lde/telekom/epub/ui/listeners/PageSliderChangeListener$OnPageSelectedListener;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 34
    const-class v0, Lde/telekom/epub/ui/listeners/PageSliderChangeListener;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/listeners/PageSliderChangeListener;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(DLde/telekom/epub/ui/listeners/PageSliderChangeListener$OnPageSelectedListener;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-wide p1, p0, Lde/telekom/epub/ui/listeners/PageSliderChangeListener;->pageCount:D

    .line 49
    iput-object p3, p0, Lde/telekom/epub/ui/listeners/PageSliderChangeListener;->seekbarEventListener:Lde/telekom/epub/ui/listeners/PageSliderChangeListener$OnPageSelectedListener;

    return-void
.end method

.method private getSelectedPage(F)I
    .locals 4

    .line 58
    iget-wide v0, p0, Lde/telekom/epub/ui/listeners/PageSliderChangeListener;->pageCount:D

    float-to-double v2, p1

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int p1, v0

    return p1
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 2

    if-eqz p3, :cond_0

    int-to-float p1, p2

    .line 66
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/listeners/PageSliderChangeListener;->getSelectedPage(F)I

    move-result p1

    .line 67
    iget-object p2, p0, Lde/telekom/epub/ui/listeners/PageSliderChangeListener;->seekbarEventListener:Lde/telekom/epub/ui/listeners/PageSliderChangeListener$OnPageSelectedListener;

    if-eqz p2, :cond_0

    int-to-double v0, p1

    .line 68
    invoke-interface {p2, v0, v1}, Lde/telekom/epub/ui/listeners/PageSliderChangeListener$OnPageSelectedListener;->onPageProgressChangedFromUser(D)V

    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 5

    .line 84
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    int-to-float v0, v0

    .line 85
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/listeners/PageSliderChangeListener;->getSelectedPage(F)I

    move-result v0

    mul-int/lit8 v1, v0, 0x64

    int-to-double v1, v1

    .line 86
    iget-wide v3, p0, Lde/telekom/epub/ui/listeners/PageSliderChangeListener;->pageCount:D

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v2, v1

    .line 88
    iget-object v1, p0, Lde/telekom/epub/ui/listeners/PageSliderChangeListener;->seekbarEventListener:Lde/telekom/epub/ui/listeners/PageSliderChangeListener$OnPageSelectedListener;

    if-eqz v1, :cond_0

    int-to-double v3, v0

    .line 89
    invoke-interface {v1, v3, v4}, Lde/telekom/epub/ui/listeners/PageSliderChangeListener$OnPageSelectedListener;->onPageSelectedFromSeekbar(D)V

    .line 90
    invoke-virtual {p1, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    :cond_0
    return-void
.end method
