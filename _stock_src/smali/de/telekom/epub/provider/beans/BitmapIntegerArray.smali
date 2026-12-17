.class public Lde/telekom/epub/provider/beans/BitmapIntegerArray;
.super Ljava/lang/Object;
.source "BitmapIntegerArray.java"


# instance fields
.field private bitmap:[I

.field private height:I

.field private isRecycled:Z

.field private width:I


# direct methods
.method public constructor <init>([III)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lde/telekom/epub/provider/beans/BitmapIntegerArray;->bitmap:[I

    .line 30
    iput p2, p0, Lde/telekom/epub/provider/beans/BitmapIntegerArray;->width:I

    .line 31
    iput p3, p0, Lde/telekom/epub/provider/beans/BitmapIntegerArray;->height:I

    const/4 p1, 0x0

    .line 32
    iput-boolean p1, p0, Lde/telekom/epub/provider/beans/BitmapIntegerArray;->isRecycled:Z

    return-void
.end method


# virtual methods
.method public getBitmap()[I
    .locals 1

    .line 42
    iget-object v0, p0, Lde/telekom/epub/provider/beans/BitmapIntegerArray;->bitmap:[I

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    .line 52
    iget v0, p0, Lde/telekom/epub/provider/beans/BitmapIntegerArray;->height:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    .line 62
    iget v0, p0, Lde/telekom/epub/provider/beans/BitmapIntegerArray;->width:I

    return v0
.end method

.method public isRecycled()Z
    .locals 1

    .line 70
    iget-boolean v0, p0, Lde/telekom/epub/provider/beans/BitmapIntegerArray;->isRecycled:Z

    return v0
.end method

.method public recycle()V
    .locals 1

    const/4 v0, 0x0

    .line 78
    iput-object v0, p0, Lde/telekom/epub/provider/beans/BitmapIntegerArray;->bitmap:[I

    const/4 v0, 0x0

    .line 79
    iput v0, p0, Lde/telekom/epub/provider/beans/BitmapIntegerArray;->width:I

    .line 80
    iput v0, p0, Lde/telekom/epub/provider/beans/BitmapIntegerArray;->height:I

    const/4 v0, 0x1

    .line 81
    iput-boolean v0, p0, Lde/telekom/epub/provider/beans/BitmapIntegerArray;->isRecycled:Z

    return-void
.end method

.method public size()I
    .locals 1

    .line 91
    iget-object v0, p0, Lde/telekom/epub/provider/beans/BitmapIntegerArray;->bitmap:[I

    if-eqz v0, :cond_0

    .line 92
    array-length v0, v0

    mul-int/lit8 v0, v0, 0x4

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
