.class public Lde/telekom/epub/ui/PosMode/SlideShow;
.super Ljava/lang/Object;
.source "SlideShow.java"

# interfaces
.implements Lde/telekom/epub/ui/PosMode/ISlideShow;


# instance fields
.field private context:Landroid/content/Context;

.field private shouldStop:Z

.field private slideCount:I

.field private slides:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/PosMode/ISlide;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;Landroid/content/Context;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/PosMode/ISlide;",
            ">;",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 16
    iput-boolean v0, p0, Lde/telekom/epub/ui/PosMode/SlideShow;->shouldStop:Z

    .line 17
    iput v0, p0, Lde/telekom/epub/ui/PosMode/SlideShow;->slideCount:I

    .line 20
    iput-object p2, p0, Lde/telekom/epub/ui/PosMode/SlideShow;->context:Landroid/content/Context;

    .line 21
    iput-object p1, p0, Lde/telekom/epub/ui/PosMode/SlideShow;->slides:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/PosMode/SlideShow;)I
    .locals 0

    .line 12
    iget p0, p0, Lde/telekom/epub/ui/PosMode/SlideShow;->slideCount:I

    return p0
.end method

.method static synthetic access$008(Lde/telekom/epub/ui/PosMode/SlideShow;)I
    .locals 2

    .line 12
    iget v0, p0, Lde/telekom/epub/ui/PosMode/SlideShow;->slideCount:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lde/telekom/epub/ui/PosMode/SlideShow;->slideCount:I

    return v0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/PosMode/SlideShow;)Ljava/util/List;
    .locals 0

    .line 12
    iget-object p0, p0, Lde/telekom/epub/ui/PosMode/SlideShow;->slides:Ljava/util/List;

    return-object p0
.end method


# virtual methods
.method public getSlideCount()I
    .locals 1

    .line 50
    iget-object v0, p0, Lde/telekom/epub/ui/PosMode/SlideShow;->slides:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onPauseSlideShow()V
    .locals 1

    const/4 v0, 0x1

    .line 55
    iput-boolean v0, p0, Lde/telekom/epub/ui/PosMode/SlideShow;->shouldStop:Z

    return-void
.end method

.method public play(Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;)Z
    .locals 4

    .line 26
    iget-object v0, p0, Lde/telekom/epub/ui/PosMode/SlideShow;->slides:Ljava/util/List;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    iget-boolean v3, p0, Lde/telekom/epub/ui/PosMode/SlideShow;->shouldStop:Z

    if-eqz v3, :cond_0

    goto :goto_0

    .line 32
    :cond_0
    iget v3, p0, Lde/telekom/epub/ui/PosMode/SlideShow;->slideCount:I

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne v3, v0, :cond_1

    .line 33
    iput v1, p0, Lde/telekom/epub/ui/PosMode/SlideShow;->slideCount:I

    .line 36
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/PosMode/SlideShow;->slides:Ljava/util/List;

    iget v1, p0, Lde/telekom/epub/ui/PosMode/SlideShow;->slideCount:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/PosMode/ISlide;

    iget-object v1, p0, Lde/telekom/epub/ui/PosMode/SlideShow;->context:Landroid/content/Context;

    new-instance v3, Lde/telekom/epub/ui/PosMode/SlideShow$1;

    invoke-direct {v3, p0, p1}, Lde/telekom/epub/ui/PosMode/SlideShow$1;-><init>(Lde/telekom/epub/ui/PosMode/SlideShow;Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;)V

    invoke-interface {v0, v1, p1, v3}, Lde/telekom/epub/ui/PosMode/ISlide;->show(Landroid/content/Context;Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;Lde/telekom/epub/ui/PosMode/ISlide$OnSlideFinishedHandler;)V

    return v2

    .line 27
    :cond_2
    :goto_0
    iput-boolean v2, p0, Lde/telekom/epub/ui/PosMode/SlideShow;->shouldStop:Z

    .line 28
    iget-object p1, p0, Lde/telekom/epub/ui/PosMode/SlideShow;->slides:Ljava/util/List;

    iget v0, p0, Lde/telekom/epub/ui/PosMode/SlideShow;->slideCount:I

    sub-int/2addr v0, v2

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/PosMode/ISlide;

    invoke-interface {p1}, Lde/telekom/epub/ui/PosMode/ISlide;->kill()V

    return v1
.end method
