.class final Lde/telekom/epub/ui/manga/MangaSwipe;
.super Ljava/lang/Object;
.source "MangaSwipe.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/manga/MangaSwipe$Listener;
    }
.end annotation


# instance fields
.field private downX:F

.field private downY:F

.field private horizontal:Z

.field private final listener:Lde/telekom/epub/ui/manga/MangaSwipe$Listener;

.field private final threshold:I


# direct methods
.method constructor <init>(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaSwipe$Listener;)V
    .registers 4

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    if-nez p1, :cond_8

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_12

    :cond_8
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    .line 23
    :goto_12
    const/high16 v0, 0x42600000    # 56.0f

    mul-float p1, p1, v0

    float-to-int p1, p1

    const/16 v0, 0x40

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/manga/MangaSwipe;->threshold:I

    .line 24
    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaSwipe;->listener:Lde/telekom/epub/ui/manga/MangaSwipe$Listener;

    .line 25
    return-void
.end method


# virtual methods
.method handle(Landroid/view/MotionEvent;)Z
    .registers 8

    .line 29
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 30
    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    .line 31
    if-nez v1, :cond_19

    .line 32
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iput v1, p0, Lde/telekom/epub/ui/manga/MangaSwipe;->downX:F

    .line 33
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/manga/MangaSwipe;->downY:F

    .line 34
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSwipe;->horizontal:Z

    .line 35
    return v0

    .line 37
    :cond_19
    const/4 v2, 0x2

    const/high16 v3, 0x3fc00000    # 1.5f

    const/4 v4, 0x1

    if-ne v1, v2, :cond_4d

    .line 38
    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaSwipe;->horizontal:Z

    if-nez v1, :cond_4c

    .line 39
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iget v2, p0, Lde/telekom/epub/ui/manga/MangaSwipe;->downX:F

    sub-float/2addr v1, v2

    .line 40
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v2, p0, Lde/telekom/epub/ui/manga/MangaSwipe;->downY:F

    sub-float/2addr p1, v2

    .line 41
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v5, p0, Lde/telekom/epub/ui/manga/MangaSwipe;->threshold:I

    int-to-float v5, v5

    cmpl-float v2, v2, v5

    if-ltz v2, :cond_4c

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    mul-float p1, p1, v3

    cmpl-float p1, v1, p1

    if-lez p1, :cond_4c

    .line 42
    iput-boolean v4, p0, Lde/telekom/epub/ui/manga/MangaSwipe;->horizontal:Z

    .line 45
    :cond_4c
    return v0

    .line 47
    :cond_4d
    if-ne v1, v4, :cond_93

    .line 48
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iget v2, p0, Lde/telekom/epub/ui/manga/MangaSwipe;->downX:F

    sub-float/2addr v1, v2

    .line 49
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v2, p0, Lde/telekom/epub/ui/manga/MangaSwipe;->downY:F

    sub-float/2addr p1, v2

    .line 50
    iget-boolean v2, p0, Lde/telekom/epub/ui/manga/MangaSwipe;->horizontal:Z

    if-nez v2, :cond_7d

    .line 51
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v5, p0, Lde/telekom/epub/ui/manga/MangaSwipe;->threshold:I

    int-to-float v5, v5

    cmpl-float v2, v2, v5

    if-ltz v2, :cond_7b

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    mul-float p1, p1, v3

    cmpl-float p1, v2, p1

    if-lez p1, :cond_7b

    goto :goto_7d

    :cond_7b
    const/4 p1, 0x0

    goto :goto_7e

    :cond_7d
    :goto_7d
    const/4 p1, 0x1

    .line 52
    :goto_7e
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSwipe;->horizontal:Z

    .line 53
    if-eqz p1, :cond_92

    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSwipe;->listener:Lde/telekom/epub/ui/manga/MangaSwipe$Listener;

    if-eqz p1, :cond_92

    .line 54
    const/4 v0, 0x0

    cmpg-float v0, v1, v0

    if-gez v0, :cond_8d

    const/4 v0, 0x1

    goto :goto_8e

    :cond_8d
    const/4 v0, -0x1

    :goto_8e
    invoke-interface {p1, v0}, Lde/telekom/epub/ui/manga/MangaSwipe$Listener;->onSwipe(I)V

    .line 55
    return v4

    .line 57
    :cond_92
    return v0

    .line 59
    :cond_93
    const/4 p1, 0x3

    if-ne v1, p1, :cond_98

    .line 60
    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaSwipe;->horizontal:Z

    .line 62
    :cond_98
    return v0
.end method
