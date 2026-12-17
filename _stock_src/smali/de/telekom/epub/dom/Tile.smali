.class public final Lde/telekom/epub/dom/Tile;
.super Ljava/lang/Object;
.source "Tile.java"


# instance fields
.field private description:Ljava/lang/String;

.field private grayScale:Z

.field private height:I

.field private offsetX:I

.field private offsetY:I

.field private page:D

.field private sb:Ljava/lang/StringBuffer;

.field private width:I

.field private x:I

.field private y:I

.field private zoom:I


# direct methods
.method public constructor <init>(DIIIIIIIZ)V
    .locals 2

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Ljava/lang/StringBuffer;

    const/16 v1, 0x50

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    iput-object v0, p0, Lde/telekom/epub/dom/Tile;->sb:Ljava/lang/StringBuffer;

    .line 46
    iput-wide p1, p0, Lde/telekom/epub/dom/Tile;->page:D

    .line 47
    iput p3, p0, Lde/telekom/epub/dom/Tile;->zoom:I

    .line 48
    iput p4, p0, Lde/telekom/epub/dom/Tile;->offsetX:I

    .line 49
    iput p5, p0, Lde/telekom/epub/dom/Tile;->offsetY:I

    .line 50
    iput p6, p0, Lde/telekom/epub/dom/Tile;->x:I

    .line 51
    iput p7, p0, Lde/telekom/epub/dom/Tile;->y:I

    .line 52
    iput p8, p0, Lde/telekom/epub/dom/Tile;->width:I

    .line 53
    iput p9, p0, Lde/telekom/epub/dom/Tile;->height:I

    .line 54
    iput-boolean p10, p0, Lde/telekom/epub/dom/Tile;->grayScale:Z

    const-string p1, ""

    .line 55
    iput-object p1, p0, Lde/telekom/epub/dom/Tile;->description:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    .line 70
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v1

    .line 73
    :cond_2
    check-cast p1, Lde/telekom/epub/dom/Tile;

    .line 74
    iget-object v2, p0, Lde/telekom/epub/dom/Tile;->description:Ljava/lang/String;

    if-nez v2, :cond_3

    .line 75
    iget-object v2, p1, Lde/telekom/epub/dom/Tile;->description:Ljava/lang/String;

    if-eqz v2, :cond_4

    return v1

    .line 78
    :cond_3
    iget-object v3, p1, Lde/telekom/epub/dom/Tile;->description:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    return v1

    .line 81
    :cond_4
    iget v2, p0, Lde/telekom/epub/dom/Tile;->height:I

    iget v3, p1, Lde/telekom/epub/dom/Tile;->height:I

    if-eq v2, v3, :cond_5

    return v1

    .line 84
    :cond_5
    iget v2, p0, Lde/telekom/epub/dom/Tile;->offsetX:I

    iget v3, p1, Lde/telekom/epub/dom/Tile;->offsetX:I

    if-eq v2, v3, :cond_6

    return v1

    .line 87
    :cond_6
    iget v2, p0, Lde/telekom/epub/dom/Tile;->offsetY:I

    iget v3, p1, Lde/telekom/epub/dom/Tile;->offsetY:I

    if-eq v2, v3, :cond_7

    return v1

    .line 90
    :cond_7
    iget-wide v2, p0, Lde/telekom/epub/dom/Tile;->page:D

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    iget-wide v4, p1, Lde/telekom/epub/dom/Tile;->page:D

    invoke-static {v4, v5}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v4

    cmp-long v6, v2, v4

    if-eqz v6, :cond_8

    return v1

    .line 93
    :cond_8
    iget-boolean v2, p0, Lde/telekom/epub/dom/Tile;->grayScale:Z

    iget-boolean v3, p1, Lde/telekom/epub/dom/Tile;->grayScale:Z

    if-eq v2, v3, :cond_9

    return v1

    .line 96
    :cond_9
    iget v2, p0, Lde/telekom/epub/dom/Tile;->width:I

    iget v3, p1, Lde/telekom/epub/dom/Tile;->width:I

    if-eq v2, v3, :cond_a

    return v1

    .line 99
    :cond_a
    iget v2, p0, Lde/telekom/epub/dom/Tile;->x:I

    iget v3, p1, Lde/telekom/epub/dom/Tile;->x:I

    if-eq v2, v3, :cond_b

    return v1

    .line 102
    :cond_b
    iget v2, p0, Lde/telekom/epub/dom/Tile;->y:I

    iget v3, p1, Lde/telekom/epub/dom/Tile;->y:I

    if-eq v2, v3, :cond_c

    return v1

    .line 105
    :cond_c
    iget v2, p0, Lde/telekom/epub/dom/Tile;->zoom:I

    iget p1, p1, Lde/telekom/epub/dom/Tile;->zoom:I

    if-eq v2, p1, :cond_d

    return v1

    :cond_d
    return v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    .line 113
    iget-object v0, p0, Lde/telekom/epub/dom/Tile;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    .line 121
    iget v0, p0, Lde/telekom/epub/dom/Tile;->height:I

    return v0
.end method

.method public getOffsetX()I
    .locals 1

    .line 129
    iget v0, p0, Lde/telekom/epub/dom/Tile;->offsetX:I

    return v0
.end method

.method public getOffsetY()I
    .locals 1

    .line 137
    iget v0, p0, Lde/telekom/epub/dom/Tile;->offsetY:I

    return v0
.end method

.method public getPage()D
    .locals 2

    .line 145
    iget-wide v0, p0, Lde/telekom/epub/dom/Tile;->page:D

    return-wide v0
.end method

.method public getWidth()I
    .locals 1

    .line 153
    iget v0, p0, Lde/telekom/epub/dom/Tile;->width:I

    return v0
.end method

.method public getX()I
    .locals 1

    .line 161
    iget v0, p0, Lde/telekom/epub/dom/Tile;->x:I

    return v0
.end method

.method public getY()I
    .locals 1

    .line 169
    iget v0, p0, Lde/telekom/epub/dom/Tile;->y:I

    return v0
.end method

.method public getZoom()I
    .locals 1

    .line 177
    iget v0, p0, Lde/telekom/epub/dom/Tile;->zoom:I

    return v0
.end method

.method public hashCode()I
    .locals 6

    .line 188
    iget-object v0, p0, Lde/telekom/epub/dom/Tile;->description:Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_0
    const/16 v1, 0x1f

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 189
    iget v2, p0, Lde/telekom/epub/dom/Tile;->height:I

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    .line 190
    iget v2, p0, Lde/telekom/epub/dom/Tile;->offsetX:I

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    .line 191
    iget v2, p0, Lde/telekom/epub/dom/Tile;->offsetY:I

    add-int/2addr v0, v2

    .line 193
    iget-wide v2, p0, Lde/telekom/epub/dom/Tile;->page:D

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    mul-int/lit8 v0, v0, 0x1f

    const/16 v4, 0x20

    ushr-long v4, v2, v4

    xor-long/2addr v2, v4

    long-to-int v3, v2

    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    .line 195
    iget-boolean v2, p0, Lde/telekom/epub/dom/Tile;->grayScale:Z

    if-eqz v2, :cond_1

    const/16 v2, 0x4cf

    goto :goto_1

    :cond_1
    const/16 v2, 0x4d5

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    .line 196
    iget v2, p0, Lde/telekom/epub/dom/Tile;->width:I

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    .line 197
    iget v2, p0, Lde/telekom/epub/dom/Tile;->x:I

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    .line 198
    iget v2, p0, Lde/telekom/epub/dom/Tile;->y:I

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    .line 199
    iget v1, p0, Lde/telekom/epub/dom/Tile;->zoom:I

    add-int/2addr v0, v1

    return v0
.end method

.method public isGrayScale()Z
    .locals 1

    .line 205
    iget-boolean v0, p0, Lde/telekom/epub/dom/Tile;->grayScale:Z

    return v0
.end method

.method public setDescription(Ljava/lang/String;)V
    .locals 0

    .line 210
    iput-object p1, p0, Lde/telekom/epub/dom/Tile;->description:Ljava/lang/String;

    return-void
.end method

.method public setHeight(I)V
    .locals 0

    .line 215
    iput p1, p0, Lde/telekom/epub/dom/Tile;->height:I

    return-void
.end method

.method public setOffsetX(I)V
    .locals 0

    .line 220
    iput p1, p0, Lde/telekom/epub/dom/Tile;->offsetX:I

    return-void
.end method

.method public setOffsetY(I)V
    .locals 0

    .line 225
    iput p1, p0, Lde/telekom/epub/dom/Tile;->offsetY:I

    return-void
.end method

.method public setPage(D)V
    .locals 0

    .line 230
    iput-wide p1, p0, Lde/telekom/epub/dom/Tile;->page:D

    return-void
.end method

.method public setSwappedColor(Z)V
    .locals 0

    .line 235
    iput-boolean p1, p0, Lde/telekom/epub/dom/Tile;->grayScale:Z

    return-void
.end method

.method public setWidth(I)V
    .locals 0

    .line 240
    iput p1, p0, Lde/telekom/epub/dom/Tile;->width:I

    return-void
.end method

.method public setX(I)V
    .locals 0

    .line 245
    iput p1, p0, Lde/telekom/epub/dom/Tile;->x:I

    return-void
.end method

.method public setY(I)V
    .locals 0

    .line 250
    iput p1, p0, Lde/telekom/epub/dom/Tile;->y:I

    return-void
.end method

.method public setZoom(I)V
    .locals 0

    .line 255
    iput p1, p0, Lde/telekom/epub/dom/Tile;->zoom:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 264
    iget-object v0, p0, Lde/telekom/epub/dom/Tile;->sb:Ljava/lang/StringBuffer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 265
    iget-object v0, p0, Lde/telekom/epub/dom/Tile;->sb:Ljava/lang/StringBuffer;

    const-string v1, "Tile("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 266
    iget-object v0, p0, Lde/telekom/epub/dom/Tile;->sb:Ljava/lang/StringBuffer;

    const-string v1, "page:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-wide v1, p0, Lde/telekom/epub/dom/Tile;->page:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;

    .line 267
    iget-object v0, p0, Lde/telekom/epub/dom/Tile;->sb:Ljava/lang/StringBuffer;

    const-string/jumbo v1, "|zoom:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v1, p0, Lde/telekom/epub/dom/Tile;->zoom:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 268
    iget-object v0, p0, Lde/telekom/epub/dom/Tile;->sb:Ljava/lang/StringBuffer;

    const-string/jumbo v1, "|offsetX:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v1, p0, Lde/telekom/epub/dom/Tile;->offsetX:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 269
    iget-object v0, p0, Lde/telekom/epub/dom/Tile;->sb:Ljava/lang/StringBuffer;

    const-string/jumbo v1, "|offsetY:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v1, p0, Lde/telekom/epub/dom/Tile;->offsetY:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 270
    iget-object v0, p0, Lde/telekom/epub/dom/Tile;->sb:Ljava/lang/StringBuffer;

    const-string/jumbo v1, "|x:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v1, p0, Lde/telekom/epub/dom/Tile;->x:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 271
    iget-object v0, p0, Lde/telekom/epub/dom/Tile;->sb:Ljava/lang/StringBuffer;

    const-string/jumbo v1, "|y:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v1, p0, Lde/telekom/epub/dom/Tile;->y:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 272
    iget-object v0, p0, Lde/telekom/epub/dom/Tile;->sb:Ljava/lang/StringBuffer;

    const-string/jumbo v1, "|width:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v1, p0, Lde/telekom/epub/dom/Tile;->width:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 273
    iget-object v0, p0, Lde/telekom/epub/dom/Tile;->sb:Ljava/lang/StringBuffer;

    const-string/jumbo v1, "|height:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v1, p0, Lde/telekom/epub/dom/Tile;->height:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 274
    iget-object v0, p0, Lde/telekom/epub/dom/Tile;->sb:Ljava/lang/StringBuffer;

    const-string/jumbo v1, "|description:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lde/telekom/epub/dom/Tile;->description:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 275
    iget-object v0, p0, Lde/telekom/epub/dom/Tile;->sb:Ljava/lang/StringBuffer;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 276
    iget-object v0, p0, Lde/telekom/epub/dom/Tile;->sb:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
