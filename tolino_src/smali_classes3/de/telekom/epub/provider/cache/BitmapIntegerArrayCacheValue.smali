.class public Lde/telekom/epub/provider/cache/BitmapIntegerArrayCacheValue;
.super Lde/telekom/epub/provider/cache/ImageCacheValue;
.source "BitmapIntegerArrayCacheValue.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lde/telekom/epub/provider/cache/ImageCacheValue<",
        "Lde/telekom/epub/provider/beans/BitmapIntegerArray;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lde/telekom/epub/provider/beans/BitmapIntegerArray;)V
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Lde/telekom/epub/provider/cache/ImageCacheValue;-><init>(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 28
    iget-object v0, p0, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCacheValue;->value:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 29
    iget-object v0, p0, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCacheValue;->value:Ljava/lang/Object;

    check-cast v0, Lde/telekom/epub/provider/beans/BitmapIntegerArray;

    invoke-virtual {v0}, Lde/telekom/epub/provider/beans/BitmapIntegerArray;->recycle()V

    const/4 v0, 0x0

    .line 30
    iput-object v0, p0, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCacheValue;->value:Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public getValueSize()I
    .locals 1

    .line 40
    iget-object v0, p0, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCacheValue;->value:Ljava/lang/Object;

    check-cast v0, Lde/telekom/epub/provider/beans/BitmapIntegerArray;

    invoke-virtual {v0}, Lde/telekom/epub/provider/beans/BitmapIntegerArray;->size()I

    move-result v0

    return v0
.end method
