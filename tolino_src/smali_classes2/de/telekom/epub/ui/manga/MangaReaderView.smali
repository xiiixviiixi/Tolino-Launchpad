.class public final Lde/telekom/epub/ui/manga/MangaReaderView;
.super Landroid/view/View;
.source "MangaReaderView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/manga/MangaReaderView$Listener;,
        Lde/telekom/epub/ui/manga/MangaReaderView$StripPage;
    }
.end annotation


# instance fields
.field private continuous:Z

.field private contrast:F

.field private final dst:Landroid/graphics/RectF;

.field private lastBottom:I

.field private lastTop:I

.field private listener:Lde/telekom/epub/ui/manga/MangaReaderView$Listener;

.field private nightMode:Z

.field private offsetY:I

.field private page:Landroid/graphics/Bitmap;

.field private final paint:Landroid/graphics/Paint;

.field private final strip:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/manga/MangaReaderView$StripPage;",
            ">;"
        }
    .end annotation
.end field

.field private zoom:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 51
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 38
    const/4 p1, 0x0

    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    .line 39
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->zoom:F

    .line 40
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->continuous:Z

    .line 41
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->nightMode:Z

    .line 42
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->contrast:F

    .line 43
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->strip:Ljava/util/ArrayList;

    .line 45
    const/4 p1, -0x1

    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->lastTop:I

    .line 46
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->lastBottom:I

    .line 47
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->paint:Landroid/graphics/Paint;

    .line 48
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->dst:Landroid/graphics/RectF;

    .line 52
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderView;->setBackgroundColor(I)V

    .line 53
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    .line 56
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 38
    const/4 p1, 0x0

    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    .line 39
    const/high16 p2, 0x3f800000    # 1.0f

    iput p2, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->zoom:F

    .line 40
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->continuous:Z

    .line 41
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->nightMode:Z

    .line 42
    iput p2, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->contrast:F

    .line 43
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->strip:Ljava/util/ArrayList;

    .line 45
    const/4 p1, -0x1

    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->lastTop:I

    .line 46
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->lastBottom:I

    .line 47
    new-instance p2, Landroid/graphics/Paint;

    const/4 v0, 0x6

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->paint:Landroid/graphics/Paint;

    .line 48
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->dst:Landroid/graphics/RectF;

    .line 57
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderView;->setBackgroundColor(I)V

    .line 58
    return-void
.end method

.method private clamp(I)I
    .registers 3

    .line 196
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderView;->maxScroll()I

    move-result v0

    .line 197
    if-gez p1, :cond_8

    const/4 p1, 0x0

    return p1

    .line 198
    :cond_8
    if-le p1, v0, :cond_b

    return v0

    .line 199
    :cond_b
    return p1
.end method

.method private maxScroll()I
    .registers 4

    .line 190
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->continuous:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_13

    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderView;->totalStripHeight()I

    move-result v0

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderView;->getHeight()I

    move-result v2

    sub-int/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0

    .line 191
    :cond_13
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->page:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2e

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_1e

    goto :goto_2e

    .line 192
    :cond_1e
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->page:Landroid/graphics/Bitmap;

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/MangaReaderView;->pageHeight(Landroid/graphics/Bitmap;)I

    move-result v0

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderView;->getHeight()I

    move-result v2

    sub-int/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0

    .line 191
    :cond_2e
    :goto_2e
    return v1
.end method

.method private notifyVisible(Z)V
    .registers 10

    .line 222
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->continuous:Z

    if-eqz v0, :cond_7b

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->listener:Lde/telekom/epub/ui/manga/MangaReaderView$Listener;

    if-nez v0, :cond_a

    goto/16 :goto_7b

    .line 223
    :cond_a
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderView;->getHeight()I

    move-result v0

    .line 224
    if-gtz v0, :cond_11

    return-void

    .line 225
    :cond_11
    nop

    .line 226
    nop

    .line 227
    nop

    .line 228
    const/4 v1, 0x0

    const/4 v2, -0x1

    const/4 v2, 0x0

    const/4 v3, -0x1

    const/4 v4, -0x1

    :goto_19
    iget-object v5, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->strip:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v1, v5, :cond_46

    .line 229
    iget-object v5, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->strip:Ljava/util/ArrayList;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lde/telekom/epub/ui/manga/MangaReaderView$StripPage;

    .line 230
    iget-object v6, v5, Lde/telekom/epub/ui/manga/MangaReaderView$StripPage;->bmp:Landroid/graphics/Bitmap;

    invoke-direct {p0, v6}, Lde/telekom/epub/ui/manga/MangaReaderView;->pageHeight(Landroid/graphics/Bitmap;)I

    move-result v6

    .line 231
    if-gtz v6, :cond_32

    goto :goto_43

    .line 232
    :cond_32
    add-int/2addr v6, v2

    iget v7, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    if-le v6, v7, :cond_3b

    if-gez v3, :cond_3b

    iget v3, v5, Lde/telekom/epub/ui/manga/MangaReaderView$StripPage;->page0:I

    .line 233
    :cond_3b
    iget v7, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    add-int/2addr v7, v0

    if-ge v2, v7, :cond_42

    iget v4, v5, Lde/telekom/epub/ui/manga/MangaReaderView$StripPage;->page0:I

    .line 234
    :cond_42
    move v2, v6

    .line 228
    :goto_43
    add-int/lit8 v1, v1, 0x1

    goto :goto_19

    .line 236
    :cond_46
    if-gez v3, :cond_60

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->strip:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_60

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->strip:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/manga/MangaReaderView$StripPage;

    iget v3, v0, Lde/telekom/epub/ui/manga/MangaReaderView$StripPage;->page0:I

    .line 237
    :cond_60
    if-gez v4, :cond_63

    move v4, v3

    .line 238
    :cond_63
    if-gez v3, :cond_66

    return-void

    .line 239
    :cond_66
    if-nez p1, :cond_71

    iget p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->lastTop:I

    if-ne v3, p1, :cond_71

    iget p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->lastBottom:I

    if-ne v4, p1, :cond_71

    return-void

    .line 240
    :cond_71
    iput v3, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->lastTop:I

    .line 241
    iput v4, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->lastBottom:I

    .line 242
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->listener:Lde/telekom/epub/ui/manga/MangaReaderView$Listener;

    invoke-interface {p1, v3, v4}, Lde/telekom/epub/ui/manga/MangaReaderView$Listener;->onVisiblePagesChanged(II)V

    .line 243
    return-void

    .line 222
    :cond_7b
    :goto_7b
    return-void
.end method

.method private pageHeight(Landroid/graphics/Bitmap;)I
    .registers 3

    .line 179
    if-eqz p1, :cond_19

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-gtz v0, :cond_9

    goto :goto_19

    .line 180
    :cond_9
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderView;->scaleFor(Landroid/graphics/Bitmap;)F

    move-result p1

    mul-float v0, v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1

    .line 179
    :cond_19
    :goto_19
    const/4 p1, 0x0

    return p1
.end method

.method private removeStripPage(IZ)V
    .registers 8

    .line 152
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->strip:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_5a

    .line 153
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->strip:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/manga/MangaReaderView$StripPage;

    .line 154
    iget v3, v2, Lde/telekom/epub/ui/manga/MangaReaderView$StripPage;->page0:I

    if-eq v3, p1, :cond_19

    .line 152
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 155
    :cond_19
    nop

    .line 156
    const/4 p1, 0x0

    const/4 v3, 0x0

    :goto_1c
    if-ge p1, v1, :cond_30

    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->strip:Ljava/util/ArrayList;

    invoke-virtual {v4, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/ui/manga/MangaReaderView$StripPage;

    iget-object v4, v4, Lde/telekom/epub/ui/manga/MangaReaderView$StripPage;->bmp:Landroid/graphics/Bitmap;

    invoke-direct {p0, v4}, Lde/telekom/epub/ui/manga/MangaReaderView;->pageHeight(Landroid/graphics/Bitmap;)I

    move-result v4

    add-int/2addr v3, v4

    add-int/lit8 p1, p1, 0x1

    goto :goto_1c

    .line 157
    :cond_30
    iget-object p1, v2, Lde/telekom/epub/ui/manga/MangaReaderView$StripPage;->bmp:Landroid/graphics/Bitmap;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderView;->pageHeight(Landroid/graphics/Bitmap;)I

    move-result p1

    .line 158
    add-int v2, v3, p1

    iget v4, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    if-gt v2, v4, :cond_40

    .line 159
    sub-int/2addr v4, p1

    iput v4, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    goto :goto_44

    .line 160
    :cond_40
    if-ge v3, v4, :cond_44

    .line 161
    iput v3, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    .line 163
    :cond_44
    :goto_44
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->strip:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 164
    iget p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderView;->clamp(I)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    .line 165
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderView;->invalidate()V

    .line 166
    if-eqz p2, :cond_59

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/MangaReaderView;->notifyVisible(Z)V

    .line 167
    :cond_59
    return-void

    .line 169
    :cond_5a
    return-void
.end method

.method private scaleFor(Landroid/graphics/Bitmap;)F
    .registers 5

    .line 172
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderView;->getWidth()I

    move-result v0

    .line 173
    const/high16 v1, 0x3f800000    # 1.0f

    if-lez v0, :cond_23

    if-eqz p1, :cond_23

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    if-gtz v2, :cond_11

    goto :goto_23

    .line 174
    :cond_11
    int-to-float v0, v0

    iget v2, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->zoom:F

    mul-float v0, v0, v2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr v0, p1

    .line 175
    cmpl-float p1, v0, v1

    if-lez p1, :cond_21

    goto :goto_22

    :cond_21
    move v1, v0

    :goto_22
    return v1

    .line 173
    :cond_23
    :goto_23
    return v1
.end method

.method private totalStripHeight()I
    .registers 4

    .line 184
    nop

    .line 185
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_3
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->strip:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_1d

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->strip:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/manga/MangaReaderView$StripPage;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/MangaReaderView$StripPage;->bmp:Landroid/graphics/Bitmap;

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/manga/MangaReaderView;->pageHeight(Landroid/graphics/Bitmap;)I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 186
    :cond_1d
    return v1
.end method


# virtual methods
.method addStripPage(ILandroid/graphics/Bitmap;)V
    .registers 9

    .line 125
    if-nez p2, :cond_3

    return-void

    .line 126
    :cond_3
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/manga/MangaReaderView;->removeStripPage(IZ)V

    .line 127
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->strip:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    .line 128
    nop

    .line 129
    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 130
    :goto_10
    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->strip:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v2, v4, :cond_2f

    .line 131
    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->strip:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/ui/manga/MangaReaderView$StripPage;

    .line 132
    iget v5, v4, Lde/telekom/epub/ui/manga/MangaReaderView$StripPage;->page0:I

    if-le v5, p1, :cond_25

    goto :goto_2f

    .line 133
    :cond_25
    iget-object v4, v4, Lde/telekom/epub/ui/manga/MangaReaderView$StripPage;->bmp:Landroid/graphics/Bitmap;

    invoke-direct {p0, v4}, Lde/telekom/epub/ui/manga/MangaReaderView;->pageHeight(Landroid/graphics/Bitmap;)I

    move-result v4

    add-int/2addr v3, v4

    .line 134
    add-int/lit8 v2, v2, 0x1

    .line 135
    goto :goto_10

    .line 136
    :cond_2f
    :goto_2f
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/manga/MangaReaderView;->pageHeight(Landroid/graphics/Bitmap;)I

    move-result v4

    .line 137
    if-eqz v1, :cond_38

    .line 138
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    goto :goto_3f

    .line 139
    :cond_38
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    if-gt v3, v0, :cond_3f

    .line 140
    add-int/2addr v0, v4

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    .line 142
    :cond_3f
    :goto_3f
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->strip:Ljava/util/ArrayList;

    new-instance v1, Lde/telekom/epub/ui/manga/MangaReaderView$StripPage;

    invoke-direct {v1, p1, p2}, Lde/telekom/epub/ui/manga/MangaReaderView$StripPage;-><init>(ILandroid/graphics/Bitmap;)V

    invoke-virtual {v0, v2, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 143
    iget p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderView;->clamp(I)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    .line 144
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderView;->invalidate()V

    .line 145
    return-void
.end method

.method clearStrip()V
    .registers 2

    .line 116
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->strip:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 117
    const/4 v0, 0x0

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    .line 118
    const/4 v0, -0x1

    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->lastTop:I

    .line 119
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->lastBottom:I

    .line 120
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderView;->invalidate()V

    .line 121
    return-void
.end method

.method isAtBottom()Z
    .registers 3

    .line 204
    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderView;->maxScroll()I

    move-result v1

    if-lt v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method isContinuous()Z
    .registers 2

    .line 65
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->continuous:Z

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 15

    .line 254
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->nightMode:Z

    if-eqz v0, :cond_7

    const/high16 v0, -0x1000000

    goto :goto_8

    :cond_7
    const/4 v0, -0x1

    :goto_8
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 255
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderView;->getWidth()I

    move-result v0

    .line 256
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderView;->getHeight()I

    move-result v1

    .line 257
    if-lez v0, :cond_b5

    if-gtz v1, :cond_19

    goto/16 :goto_b5

    .line 258
    :cond_19
    iget v2, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/manga/MangaReaderView;->clamp(I)I

    move-result v2

    iput v2, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    .line 260
    iget-boolean v2, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->continuous:Z

    const/4 v3, 0x0

    const/high16 v4, 0x3f000000    # 0.5f

    if-eqz v2, :cond_7f

    .line 261
    nop

    .line 262
    const/4 v2, 0x0

    const/4 v5, 0x0

    :goto_2b
    iget-object v6, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->strip:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v2, v6, :cond_7e

    .line 263
    iget-object v6, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->strip:Ljava/util/ArrayList;

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lde/telekom/epub/ui/manga/MangaReaderView$StripPage;

    .line 264
    iget-object v6, v6, Lde/telekom/epub/ui/manga/MangaReaderView$StripPage;->bmp:Landroid/graphics/Bitmap;

    .line 265
    if-eqz v6, :cond_7b

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v7

    if-eqz v7, :cond_46

    goto :goto_7b

    .line 266
    :cond_46
    invoke-direct {p0, v6}, Lde/telekom/epub/ui/manga/MangaReaderView;->pageHeight(Landroid/graphics/Bitmap;)I

    move-result v7

    .line 267
    if-gtz v7, :cond_4d

    goto :goto_7b

    .line 268
    :cond_4d
    iget v8, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    sub-int v8, v5, v8

    int-to-float v8, v8

    .line 269
    int-to-float v9, v7

    add-float/2addr v9, v8

    const/4 v10, 0x0

    cmpl-float v10, v9, v10

    if-lez v10, :cond_7a

    int-to-float v10, v1

    cmpg-float v10, v8, v10

    if-gez v10, :cond_7a

    .line 270
    invoke-direct {p0, v6}, Lde/telekom/epub/ui/manga/MangaReaderView;->scaleFor(Landroid/graphics/Bitmap;)F

    move-result v10

    .line 271
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    int-to-float v11, v11

    mul-float v11, v11, v10

    .line 272
    int-to-float v10, v0

    sub-float/2addr v10, v11

    mul-float v10, v10, v4

    .line 273
    iget-object v12, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->dst:Landroid/graphics/RectF;

    add-float/2addr v11, v10

    invoke-virtual {v12, v10, v8, v11, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 274
    iget-object v8, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->dst:Landroid/graphics/RectF;

    iget-object v9, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v3, v8, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 276
    :cond_7a
    add-int/2addr v5, v7

    .line 262
    :cond_7b
    :goto_7b
    add-int/lit8 v2, v2, 0x1

    goto :goto_2b

    .line 278
    :cond_7e
    return-void

    .line 281
    :cond_7f
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->page:Landroid/graphics/Bitmap;

    .line 282
    if-eqz v1, :cond_b4

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-eqz v2, :cond_8a

    goto :goto_b4

    .line 283
    :cond_8a
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/manga/MangaReaderView;->pageHeight(Landroid/graphics/Bitmap;)I

    move-result v2

    .line 284
    if-gtz v2, :cond_91

    return-void

    .line 285
    :cond_91
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/manga/MangaReaderView;->scaleFor(Landroid/graphics/Bitmap;)F

    move-result v5

    .line 286
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    mul-float v6, v6, v5

    .line 287
    int-to-float v0, v0

    sub-float/2addr v0, v6

    mul-float v0, v0, v4

    .line 288
    iget v4, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    neg-int v4, v4

    int-to-float v4, v4

    .line 289
    iget-object v5, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->dst:Landroid/graphics/RectF;

    add-float/2addr v6, v0

    int-to-float v2, v2

    add-float/2addr v2, v4

    invoke-virtual {v5, v0, v4, v6, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 290
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->dst:Landroid/graphics/RectF;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v0, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 291
    return-void

    .line 282
    :cond_b4
    :goto_b4
    return-void

    .line 257
    :cond_b5
    :goto_b5
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 247
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 248
    iget p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderView;->clamp(I)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    .line 249
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderView;->notifyVisible(Z)V

    .line 250
    return-void
.end method

.method removeStripPage(I)V
    .registers 3

    .line 148
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/manga/MangaReaderView;->removeStripPage(IZ)V

    .line 149
    return-void
.end method

.method scrollBy(I)Z
    .registers 5

    .line 209
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaReaderView;->maxScroll()I

    move-result v0

    .line 210
    const/4 v1, 0x0

    if-gtz v0, :cond_8

    return v1

    .line 211
    :cond_8
    iget v2, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    add-int/2addr p1, v2

    .line 212
    if-gez p1, :cond_e

    const/4 p1, 0x0

    .line 213
    :cond_e
    if-le p1, v0, :cond_11

    goto :goto_12

    :cond_11
    move v0, p1

    .line 214
    :goto_12
    if-ne v0, v2, :cond_15

    return v1

    .line 215
    :cond_15
    iput v0, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    .line 216
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderView;->invalidate()V

    .line 217
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/manga/MangaReaderView;->notifyVisible(Z)V

    .line 218
    const/4 p1, 0x1

    return p1
.end method

.method setContinuous(Z)V
    .registers 2

    .line 106
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->continuous:Z

    .line 107
    const/4 p1, 0x0

    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->page:Landroid/graphics/Bitmap;

    .line 108
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->strip:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 109
    const/4 p1, 0x0

    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    .line 110
    const/4 p1, -0x1

    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->lastTop:I

    .line 111
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->lastBottom:I

    .line 112
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderView;->invalidate()V

    .line 113
    return-void
.end method

.method public setListener(Lde/telekom/epub/ui/manga/MangaReaderView$Listener;)V
    .registers 2

    .line 61
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->listener:Lde/telekom/epub/ui/manga/MangaReaderView$Listener;

    .line 62
    return-void
.end method

.method setLook(ZF)V
    .registers 8

    .line 88
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->nightMode:Z

    .line 89
    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    cmpg-float v2, p2, v1

    if-gtz v2, :cond_b

    const/high16 p2, 0x3f800000    # 1.0f

    :cond_b
    iput p2, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->contrast:F

    .line 90
    if-nez p1, :cond_22

    sub-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const p2, 0x3a83126f    # 0.001f

    cmpg-float p1, p1, p2

    if-gez p1, :cond_22

    .line 91
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->paint:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    goto :goto_96

    .line 93
    :cond_22
    iget-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->nightMode:Z

    iget p2, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->contrast:F

    if-eqz p1, :cond_29

    neg-float p2, p2

    .line 94
    :cond_29
    const/high16 v2, 0x43000000    # 128.0f

    if-eqz p1, :cond_35

    iget p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->contrast:F

    mul-float p1, p1, v2

    const/high16 v2, 0x42fe0000    # 127.0f

    add-float/2addr p1, v2

    goto :goto_3b

    :cond_35
    iget p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->contrast:F

    sub-float p1, v0, p1

    mul-float p1, p1, v2

    .line 95
    :goto_3b
    new-instance v2, Landroid/graphics/ColorMatrix;

    const/16 v3, 0x14

    new-array v3, v3, [F

    const/4 v4, 0x0

    aput p2, v3, v4

    const/4 v4, 0x1

    aput v1, v3, v4

    const/4 v4, 0x2

    aput v1, v3, v4

    const/4 v4, 0x3

    aput v1, v3, v4

    const/4 v4, 0x4

    aput p1, v3, v4

    const/4 v4, 0x5

    aput v1, v3, v4

    const/4 v4, 0x6

    aput p2, v3, v4

    const/4 v4, 0x7

    aput v1, v3, v4

    const/16 v4, 0x8

    aput v1, v3, v4

    const/16 v4, 0x9

    aput p1, v3, v4

    const/16 v4, 0xa

    aput v1, v3, v4

    const/16 v4, 0xb

    aput v1, v3, v4

    const/16 v4, 0xc

    aput p2, v3, v4

    const/16 p2, 0xd

    aput v1, v3, p2

    const/16 p2, 0xe

    aput p1, v3, p2

    const/16 p1, 0xf

    aput v1, v3, p1

    const/16 p1, 0x10

    aput v1, v3, p1

    const/16 p1, 0x11

    aput v1, v3, p1

    const/16 p1, 0x12

    aput v0, v3, p1

    const/16 p1, 0x13

    aput v1, v3, p1

    invoke-direct {v2, v3}, Landroid/graphics/ColorMatrix;-><init>([F)V

    .line 100
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->paint:Landroid/graphics/Paint;

    new-instance p2, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {p2, v2}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 102
    :goto_96
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderView;->invalidate()V

    .line 103
    return-void
.end method

.method setPage(Landroid/graphics/Bitmap;)V
    .registers 2

    .line 81
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->page:Landroid/graphics/Bitmap;

    .line 82
    const/4 p1, 0x0

    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    .line 83
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderView;->invalidate()V

    .line 84
    return-void
.end method

.method setZoom(F)V
    .registers 4

    .line 69
    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-lez v0, :cond_2f

    iget v0, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->zoom:F

    cmpl-float v1, p1, v0

    if-nez v1, :cond_c

    goto :goto_2f

    .line 70
    :cond_c
    nop

    .line 71
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->zoom:F

    .line 72
    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->continuous:Z

    if-nez v1, :cond_1f

    .line 73
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    int-to-float v1, v1

    div-float/2addr p1, v0

    mul-float v1, v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    .line 75
    :cond_1f
    iget p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderView;->clamp(I)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/manga/MangaReaderView;->offsetY:I

    .line 76
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaReaderView;->invalidate()V

    .line 77
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/MangaReaderView;->notifyVisible(Z)V

    .line 78
    return-void

    .line 69
    :cond_2f
    :goto_2f
    return-void
.end method
