.class public interface abstract Lde/telekom/epub/dom/interfaces/TocItem;
.super Ljava/lang/Object;
.source "TocItem.java"


# virtual methods
.method public abstract getChild(I)Lde/telekom/epub/dom/interfaces/TocItem;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IndexOutOfBoundsException;
        }
    .end annotation
.end method

.method public abstract getChildCount()I
.end method

.method public abstract getLocation()Lde/telekom/epub/dom/interfaces/Location;
.end method

.method public abstract getTitle()Ljava/lang/String;
.end method

.method public abstract release()V
.end method
