.class public Lde/telekom/epub/provider/cache/BitmapCacheValue;
.super Lde/telekom/epub/provider/cache/ImageCacheValue;
.source "BitmapCacheValue.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lde/telekom/epub/provider/cache/ImageCacheValue<",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 14
    invoke-direct {p0, p1}, Lde/telekom/epub/provider/cache/ImageCacheValue;-><init>(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 20
    iget-object v0, p0, Lde/telekom/epub/provider/cache/BitmapCacheValue;->value:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 21
    iget-object v0, p0, Lde/telekom/epub/provider/cache/BitmapCacheValue;->value:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    const/4 v0, 0x0

    .line 22
    iput-object v0, p0, Lde/telekom/epub/provider/cache/BitmapCacheValue;->value:Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public getValueSize()I
    .locals 1

    .line 29
    iget-object v0, p0, Lde/telekom/epub/provider/cache/BitmapCacheValue;->value:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 30
    iget-object v0, p0, Lde/telekom/epub/provider/cache/BitmapCacheValue;->value:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-static {v0}, Lde/telekom/epub/utils/UtilsDrawables;->computeBitmapSize(Landroid/graphics/Bitmap;)I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
