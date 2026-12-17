.class public interface abstract Lde/telekom/epub/provider/interfaces/TilesProviderListener;
.super Ljava/lang/Object;
.source "TilesProviderListener.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<BitmapType:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract addNewlyRequestedTile(Lde/telekom/epub/dom/Tile;)V
.end method

.method public abstract clearRequestedTiles()V
.end method

.method public abstract onTileAvailable(Lde/telekom/epub/dom/Tile;Ljava/lang/Object;Z)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/dom/Tile;",
            "TBitmapType;Z)V"
        }
    .end annotation
.end method

.method public abstract onTileFailed(Lde/telekom/epub/dom/Tile;Ljava/lang/Throwable;)V
.end method

.method public abstract startTileRequests(Z)V
.end method

.method public abstract stopTileRequests()V
.end method
