.class public interface abstract Lde/telekom/epub/ui/interfaces/ViewerGestureAction;
.super Ljava/lang/Object;
.source "ViewerGestureAction.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;
    }
.end annotation


# virtual methods
.method public abstract dragBy(FF)Z
.end method

.method public abstract getHeight()F
.end method

.method public abstract getWidth()F
.end method

.method public abstract handleClick(Landroid/graphics/PointF;)Z
.end method

.method public abstract invalidate()V
.end method

.method public abstract isMenuShownOfInSearchMode()Z
.end method

.method public abstract nextPage()V
.end method

.method public abstract nextPartOfPage()V
.end method

.method public abstract nextPartOfPageBottom(Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;)V
.end method

.method public abstract nextPartOfPageRight(ZLde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;)V
.end method

.method public abstract previousPage()V
.end method

.method public abstract previousPartOfPage()V
.end method

.method public abstract previousPartOfPageLeft(ZLde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;)V
.end method

.method public abstract previousPartOfPageTop(Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;)V
.end method

.method public abstract toggleMenusVisibility()V
.end method

.method public abstract touchSpecialPageArea(Landroid/graphics/PointF;)I
.end method
