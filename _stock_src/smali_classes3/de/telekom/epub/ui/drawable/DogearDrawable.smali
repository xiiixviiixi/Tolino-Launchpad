.class public Lde/telekom/epub/ui/drawable/DogearDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "DogearDrawable.java"

# interfaces
.implements Landroid/graphics/drawable/Drawable$Callback;


# instance fields
.field private final dogearHidden:Landroid/graphics/drawable/Drawable;

.field private final dogearShown:Landroid/graphics/drawable/Drawable;

.field private isDogearShown:Z


# direct methods
.method public constructor <init>(Landroid/content/res/Resources;II)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 40
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    const/4 v0, 0x0

    .line 25
    iput-boolean v0, p0, Lde/telekom/epub/ui/drawable/DogearDrawable;->isDogearShown:Z

    if-eqz p1, :cond_0

    .line 44
    invoke-virtual {p0, v0, v0, p2, p3}, Lde/telekom/epub/ui/drawable/DogearDrawable;->setBounds(IIII)V

    const p2, 0x7f0e0307

    .line 47
    invoke-static {p1, p2, v0}, Lde/telekom/epub/ui/utils/IconFontUtils;->createFontIconDrawableWithoutContext(Landroid/content/res/Resources;II)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lde/telekom/epub/ui/drawable/DogearDrawable;->dogearShown:Landroid/graphics/drawable/Drawable;

    const p2, 0x7f0e0306

    .line 48
    invoke-static {p1, p2, v0}, Lde/telekom/epub/ui/utils/IconFontUtils;->createFontIconDrawableWithoutContext(Landroid/content/res/Resources;II)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/drawable/DogearDrawable;->dogearHidden:Landroid/graphics/drawable/Drawable;

    return-void

    .line 42
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Resources must not be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 57
    const-class v0, Lde/telekom/epub/ui/drawable/DogearDrawable;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "draw() getBounds():"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lde/telekom/epub/ui/drawable/DogearDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    iget-boolean v0, p0, Lde/telekom/epub/ui/drawable/DogearDrawable;->isDogearShown:Z

    if-eqz v0, :cond_0

    .line 62
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/DogearDrawable;->dogearShown:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Lde/telekom/epub/ui/drawable/DogearDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 63
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/DogearDrawable;->dogearShown:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    goto :goto_0

    .line 65
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/DogearDrawable;->dogearHidden:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Lde/telekom/epub/ui/drawable/DogearDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 66
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/DogearDrawable;->dogearHidden:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :goto_0
    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public hideDogear()V
    .locals 1

    const/4 v0, 0x1

    .line 85
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/drawable/DogearDrawable;->hideDogear(Z)V

    return-void
.end method

.method public hideDogear(Z)V
    .locals 1

    .line 89
    iget-boolean v0, p0, Lde/telekom/epub/ui/drawable/DogearDrawable;->isDogearShown:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 90
    iput-boolean v0, p0, Lde/telekom/epub/ui/drawable/DogearDrawable;->isDogearShown:Z

    if-eqz p1, :cond_0

    .line 92
    invoke-virtual {p0, p0}, Lde/telekom/epub/ui/drawable/DogearDrawable;->invalidateDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public invalidateDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 105
    invoke-virtual {p0}, Lde/telekom/epub/ui/drawable/DogearDrawable;->invalidateSelf()V

    return-void
.end method

.method public isDogearShown()Z
    .locals 1

    .line 113
    iget-boolean v0, p0, Lde/telekom/epub/ui/drawable/DogearDrawable;->isDogearShown:Z

    return v0
.end method

.method public scheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V
    .locals 0

    .line 122
    invoke-virtual {p0, p2, p3, p4}, Lde/telekom/epub/ui/drawable/DogearDrawable;->scheduleSelf(Ljava/lang/Runnable;J)V

    return-void
.end method

.method public setAlpha(I)V
    .locals 0

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method

.method public showDogear()V
    .locals 1

    const/4 v0, 0x1

    .line 151
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/drawable/DogearDrawable;->showDogear(Z)V

    return-void
.end method

.method public showDogear(Z)V
    .locals 1

    .line 155
    iget-boolean v0, p0, Lde/telekom/epub/ui/drawable/DogearDrawable;->isDogearShown:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 156
    iput-boolean v0, p0, Lde/telekom/epub/ui/drawable/DogearDrawable;->isDogearShown:Z

    if-eqz p1, :cond_0

    .line 158
    invoke-virtual {p0, p0}, Lde/telekom/epub/ui/drawable/DogearDrawable;->invalidateDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public unscheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V
    .locals 0

    .line 170
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/drawable/DogearDrawable;->unscheduleSelf(Ljava/lang/Runnable;)V

    return-void
.end method
