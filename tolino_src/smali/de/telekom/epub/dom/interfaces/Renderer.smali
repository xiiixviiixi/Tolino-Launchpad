.class public interface abstract Lde/telekom/epub/dom/interfaces/Renderer;
.super Ljava/lang/Object;
.source "Renderer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;
    }
.end annotation


# virtual methods
.method public abstract addHighlight(Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)I
.end method

.method public abstract changeHighlight(ILde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Ljava/lang/String;)I
.end method

.method public abstract freeBitmap(Ljava/nio/ByteBuffer;)V
.end method

.method public abstract getBboxOfLocations(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;ZLandroid/graphics/RectF;)Z
.end method

.method public abstract getCoordinatesOfLocations(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;ZLandroid/graphics/RectF;)Z
.end method

.method public abstract getCurrentLocation()Lde/telekom/epub/dom/interfaces/Location;
.end method

.method public abstract getMiddleOfLocations(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;ZLandroid/graphics/PointF;)Z
.end method

.method public abstract getRangeInfo(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)Lde/telekom/epub/dom/interfaces/RangeInfo;
.end method

.method public abstract getScreenBeginning()Lde/telekom/epub/dom/interfaces/Location;
.end method

.method public abstract getScreenEnd()Lde/telekom/epub/dom/interfaces/Location;
.end method

.method public abstract handleTap(II)Z
.end method

.method public abstract hitTest(DD)Lde/telekom/epub/dom/interfaces/Location;
.end method

.method public abstract hitTest(DDI)Lde/telekom/epub/dom/interfaces/Location;
.end method

.method public abstract isAtBeginning()Z
.end method

.method public abstract isAtEnd()Z
.end method

.method public abstract removeHighlight(Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;I)V
.end method

.method public abstract render(DIIIIIZ)[I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation
.end method

.method public abstract render(IIIIIZ)[I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation
.end method

.method public abstract render(Lde/telekom/epub/dom/Tile;)[I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation
.end method

.method public abstract renderDirectly(Ljava/nio/ByteBuffer;IIIIIZ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation
.end method

.method public abstract renderTarget([IIIIIIZ)[I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation
.end method

.method public abstract resetZoom()V
.end method

.method public abstract setDefaultFont()V
.end method

.method public abstract setFontsize(D)V
.end method

.method public abstract setHighlightColor(Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;ILjava/lang/String;)V
.end method

.method public abstract setMargins(DDDD)V
.end method

.method public abstract setParams(DDZDDDDDZ)V
.end method

.method public abstract setSelectionColor(Ljava/lang/String;)V
.end method

.method public abstract setViewport(DDZ)V
.end method

.method public abstract updateSelection(ILde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;Z)I
.end method

.method public abstract updateSelectionWithoutImage(ILde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;Z)I
.end method
