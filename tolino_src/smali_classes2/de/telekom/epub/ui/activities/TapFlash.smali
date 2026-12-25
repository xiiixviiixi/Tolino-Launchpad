.class public final Lde/telekom/epub/ui/activities/TapFlash;
.super Ljava/lang/Object;
.source "TapFlash.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Ljava/lang/Runnable;


# static fields
.field private static final DELAY_MS:J = 0x96L

.field private static final HANDLER:Landroid/os/Handler;


# instance fields
.field private final action:Ljava/lang/Runnable;

.field private colors:[I

.field private oldBg:Landroid/graphics/drawable/Drawable;

.field private pending:Z

.field private final row:Landroid/view/View;

.field private final texts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 16
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lde/telekom/epub/ui/activities/TapFlash;->HANDLER:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>(Landroid/view/View;Ljava/lang/Runnable;)V
    .registers 4

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/TapFlash;->texts:Ljava/util/List;

    .line 20
    const/4 v0, 0x0

    new-array v0, v0, [I

    iput-object v0, p0, Lde/telekom/epub/ui/activities/TapFlash;->colors:[I

    .line 25
    iput-object p1, p0, Lde/telekom/epub/ui/activities/TapFlash;->row:Landroid/view/View;

    .line 26
    iput-object p2, p0, Lde/telekom/epub/ui/activities/TapFlash;->action:Ljava/lang/Runnable;

    .line 27
    return-void
.end method

.method public static attach(Landroid/view/View;Ljava/lang/Runnable;)V
    .registers 3

    .line 30
    if-eqz p0, :cond_a

    new-instance v0, Lde/telekom/epub/ui/activities/TapFlash;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/activities/TapFlash;-><init>(Landroid/view/View;Ljava/lang/Runnable;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 31
    :cond_a
    return-void
.end method

.method private collect(Landroid/view/View;)V
    .registers 4

    .line 49
    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_c

    .line 50
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TapFlash;->texts:Ljava/util/List;

    move-object v1, p1

    check-cast v1, Landroid/widget/TextView;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 52
    :cond_c
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_23

    .line 53
    check-cast p1, Landroid/view/ViewGroup;

    .line 54
    const/4 v0, 0x0

    :goto_13
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_23

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/TapFlash;->collect(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    .line 56
    :cond_23
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 35
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/TapFlash;->pending:Z

    if-nez p1, :cond_7a

    iget-object p1, p0, Lde/telekom/epub/ui/activities/TapFlash;->row:Landroid/view/View;

    if-nez p1, :cond_9

    goto :goto_7a

    .line 36
    :cond_9
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/TapFlash;->pending:Z

    .line 37
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/TapFlash;->oldBg:Landroid/graphics/drawable/Drawable;

    .line 38
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TapFlash;->texts:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 39
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TapFlash;->row:Landroid/view/View;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/TapFlash;->collect(Landroid/view/View;)V

    .line 40
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TapFlash;->colors:[I

    array-length p1, p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/TapFlash;->texts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_31

    iget-object p1, p0, Lde/telekom/epub/ui/activities/TapFlash;->texts:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [I

    iput-object p1, p0, Lde/telekom/epub/ui/activities/TapFlash;->colors:[I

    .line 41
    :cond_31
    const/4 p1, 0x0

    const/4 v0, 0x0

    :goto_33
    iget-object v1, p0, Lde/telekom/epub/ui/activities/TapFlash;->texts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_4e

    iget-object v1, p0, Lde/telekom/epub/ui/activities/TapFlash;->colors:[I

    iget-object v2, p0, Lde/telekom/epub/ui/activities/TapFlash;->texts:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_33

    .line 42
    :cond_4e
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TapFlash;->row:Landroid/view/View;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 43
    nop

    :goto_56
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TapFlash;->texts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_6d

    iget-object v0, p0, Lde/telekom/epub/ui/activities/TapFlash;->texts:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_56

    .line 44
    :cond_6d
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TapFlash;->row:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    .line 45
    sget-object p1, Lde/telekom/epub/ui/activities/TapFlash;->HANDLER:Landroid/os/Handler;

    const-wide/16 v0, 0x96

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 46
    return-void

    .line 35
    :cond_7a
    :goto_7a
    return-void
.end method

.method public run()V
    .registers 4

    .line 60
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TapFlash;->row:Landroid/view/View;

    if-eqz v0, :cond_30

    .line 61
    iget-object v1, p0, Lde/telekom/epub/ui/activities/TapFlash;->oldBg:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_c

    .line 62
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_10

    .line 64
    :cond_c
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 66
    :goto_10
    const/4 v0, 0x0

    :goto_11
    iget-object v1, p0, Lde/telekom/epub/ui/activities/TapFlash;->texts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2b

    .line 67
    iget-object v1, p0, Lde/telekom/epub/ui/activities/TapFlash;->texts:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/TapFlash;->colors:[I

    aget v2, v2, v0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 66
    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    .line 69
    :cond_2b
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TapFlash;->row:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 71
    :cond_30
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TapFlash;->action:Ljava/lang/Runnable;

    if-eqz v0, :cond_37

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 72
    :cond_37
    return-void
.end method
