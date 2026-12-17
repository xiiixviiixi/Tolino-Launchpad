.class Lde/telekom/epub/ui/views/PageView$TilesListener;
.super Ljava/lang/Object;
.source "PageView.java"

# interfaces
.implements Lde/telekom/epub/provider/interfaces/TilesProviderListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/views/PageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TilesListener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lde/telekom/epub/provider/interfaces/TilesProviderListener<",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/views/PageView;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/views/PageView;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lde/telekom/epub/ui/views/PageView$TilesListener;->this$0:Lde/telekom/epub/ui/views/PageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/views/PageView;Lde/telekom/epub/ui/views/PageView$1;)V
    .locals 0

    .line 85
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/PageView$TilesListener;-><init>(Lde/telekom/epub/ui/views/PageView;)V

    return-void
.end method


# virtual methods
.method public addNewlyRequestedTile(Lde/telekom/epub/dom/Tile;)V
    .locals 0

    return-void
.end method

.method public clearRequestedTiles()V
    .locals 0

    return-void
.end method

.method public onTileAvailable(Lde/telekom/epub/dom/Tile;Landroid/graphics/Bitmap;Z)V
    .locals 4

    .line 104
    invoke-virtual {p1}, Lde/telekom/epub/dom/Tile;->getPage()D

    move-result-wide p1

    .line 105
    iget-object p3, p0, Lde/telekom/epub/ui/views/PageView$TilesListener;->this$0:Lde/telekom/epub/ui/views/PageView;

    invoke-static {p3}, Lde/telekom/epub/ui/views/PageView;->access$000(Lde/telekom/epub/ui/views/PageView;)D

    move-result-wide v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v0, v2

    cmpl-double p3, p1, v0

    if-lez p3, :cond_0

    iget-object p3, p0, Lde/telekom/epub/ui/views/PageView$TilesListener;->this$0:Lde/telekom/epub/ui/views/PageView;

    .line 106
    invoke-static {p3}, Lde/telekom/epub/ui/views/PageView;->access$000(Lde/telekom/epub/ui/views/PageView;)D

    move-result-wide v0

    iget-object p3, p0, Lde/telekom/epub/ui/views/PageView$TilesListener;->this$0:Lde/telekom/epub/ui/views/PageView;

    invoke-static {p3}, Lde/telekom/epub/ui/views/PageView;->access$100(Lde/telekom/epub/ui/views/PageView;)I

    move-result p3

    iget-object v2, p0, Lde/telekom/epub/ui/views/PageView$TilesListener;->this$0:Lde/telekom/epub/ui/views/PageView;

    invoke-static {v2}, Lde/telekom/epub/ui/views/PageView;->access$200(Lde/telekom/epub/ui/views/PageView;)I

    move-result v2

    mul-int p3, p3, v2

    int-to-double v2, p3

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v0, v2

    cmpg-double p3, p1, v0

    if-gez p3, :cond_0

    .line 107
    iget-object p1, p0, Lde/telekom/epub/ui/views/PageView$TilesListener;->this$0:Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/PageView;->postInvalidate()V

    :cond_0
    return-void
.end method

.method public bridge synthetic onTileAvailable(Lde/telekom/epub/dom/Tile;Ljava/lang/Object;Z)V
    .locals 0

    .line 85
    check-cast p2, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1, p2, p3}, Lde/telekom/epub/ui/views/PageView$TilesListener;->onTileAvailable(Lde/telekom/epub/dom/Tile;Landroid/graphics/Bitmap;Z)V

    return-void
.end method

.method public onTileFailed(Lde/telekom/epub/dom/Tile;Ljava/lang/Throwable;)V
    .locals 0

    .line 115
    invoke-static {}, Lde/telekom/epub/ui/views/PageView;->access$300()Ljava/lang/String;

    move-result-object p1

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    const-string p2, "unknown"

    :goto_0
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    iget-object p1, p0, Lde/telekom/epub/ui/views/PageView$TilesListener;->this$0:Lde/telekom/epub/ui/views/PageView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/PageView;->access$400(Lde/telekom/epub/ui/views/PageView;)Lde/telekom/epub/provider/BitmapTilesProvider;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/provider/BitmapTilesProvider;->clearCache()V

    return-void
.end method

.method public startTileRequests(Z)V
    .locals 0

    return-void
.end method

.method public stopTileRequests()V
    .locals 0

    return-void
.end method
