.class Lde/telekom/epub/ui/views/PageView$4;
.super Ljava/lang/Object;
.source "PageView.java"

# interfaces
.implements Lde/telekom/epub/ui/views/PageView$PageDrawableFunction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/views/PageView;->prerender(Landroid/graphics/Rect;D)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/views/PageView;

.field final synthetic val$viewPort:Landroid/graphics/Rect;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/views/PageView;Landroid/graphics/Rect;)V
    .locals 0

    .line 1083
    iput-object p1, p0, Lde/telekom/epub/ui/views/PageView$4;->this$0:Lde/telekom/epub/ui/views/PageView;

    iput-object p2, p0, Lde/telekom/epub/ui/views/PageView$4;->val$viewPort:Landroid/graphics/Rect;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Lde/telekom/epub/ui/drawable/PageDrawable;)V
    .locals 4

    .line 1088
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView$4;->this$0:Lde/telekom/epub/ui/views/PageView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/PageView;->access$400(Lde/telekom/epub/ui/views/PageView;)Lde/telekom/epub/provider/BitmapTilesProvider;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1090
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView$4;->val$viewPort:Landroid/graphics/Rect;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/drawable/PageDrawable;->getTiles(Landroid/graphics/Rect;)Ljava/util/Vector;

    move-result-object p1

    .line 1091
    invoke-virtual {p1}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object p1

    .line 1092
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1093
    invoke-interface {p1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    .line 1094
    iget-object v1, p0, Lde/telekom/epub/ui/views/PageView$4;->this$0:Lde/telekom/epub/ui/views/PageView;

    invoke-static {v1}, Lde/telekom/epub/ui/views/PageView;->access$400(Lde/telekom/epub/ui/views/PageView;)Lde/telekom/epub/provider/BitmapTilesProvider;

    move-result-object v1

    iget-object v2, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Lde/telekom/epub/dom/Tile;

    invoke-virtual {v1, v2}, Lde/telekom/epub/provider/BitmapTilesProvider;->getBitmapForTile(Lde/telekom/epub/dom/Tile;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_0

    .line 1095
    iget-object v1, p0, Lde/telekom/epub/ui/views/PageView$4;->this$0:Lde/telekom/epub/ui/views/PageView;

    invoke-static {v1}, Lde/telekom/epub/ui/views/PageView;->access$400(Lde/telekom/epub/ui/views/PageView;)Lde/telekom/epub/provider/BitmapTilesProvider;

    move-result-object v1

    const-class v2, Landroid/graphics/Bitmap;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Lde/telekom/epub/dom/Tile;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v0, v3, v3}, Lde/telekom/epub/provider/BitmapTilesProvider;->requestTile(Ljava/lang/Class;Lde/telekom/epub/dom/Tile;ZZ)V

    goto :goto_0

    :cond_1
    return-void
.end method
