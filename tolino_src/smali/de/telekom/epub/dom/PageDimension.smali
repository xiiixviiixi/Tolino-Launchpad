.class public Lde/telekom/epub/dom/PageDimension;
.super Ljava/lang/Object;
.source "PageDimension.java"


# instance fields
.field private final height:D

.field private final pageNumber:D

.field private final width:D


# direct methods
.method public constructor <init>(DDD)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-wide p1, p0, Lde/telekom/epub/dom/PageDimension;->pageNumber:D

    .line 28
    iput-wide p3, p0, Lde/telekom/epub/dom/PageDimension;->width:D

    .line 29
    iput-wide p5, p0, Lde/telekom/epub/dom/PageDimension;->height:D

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    .line 39
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 42
    :cond_1
    check-cast p1, Lde/telekom/epub/dom/PageDimension;

    .line 43
    iget-wide v2, p0, Lde/telekom/epub/dom/PageDimension;->pageNumber:D

    iget-wide v4, p1, Lde/telekom/epub/dom/PageDimension;->pageNumber:D

    invoke-static {v2, v3, v4, v5}, Lde/telekom/epub/utils/MathUtils;->equals(DD)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-wide v2, p0, Lde/telekom/epub/dom/PageDimension;->width:D

    iget-wide v4, p1, Lde/telekom/epub/dom/PageDimension;->width:D

    invoke-static {v2, v3, v4, v5}, Lde/telekom/epub/utils/MathUtils;->equals(DD)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-wide v2, p0, Lde/telekom/epub/dom/PageDimension;->height:D

    iget-wide v4, p1, Lde/telekom/epub/dom/PageDimension;->height:D

    invoke-static {v2, v3, v4, v5}, Lde/telekom/epub/utils/MathUtils;->equals(DD)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_3
    :goto_1
    return v1
.end method

.method public getHeight()D
    .locals 2

    .line 52
    iget-wide v0, p0, Lde/telekom/epub/dom/PageDimension;->height:D

    return-wide v0
.end method

.method public getPageNumber()D
    .locals 2

    .line 60
    iget-wide v0, p0, Lde/telekom/epub/dom/PageDimension;->pageNumber:D

    return-wide v0
.end method

.method public getWidth()D
    .locals 2

    .line 68
    iget-wide v0, p0, Lde/telekom/epub/dom/PageDimension;->width:D

    return-wide v0
.end method

.method public hashCode()I
    .locals 3

    .line 75
    iget-wide v0, p0, Lde/telekom/epub/dom/PageDimension;->pageNumber:D

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Double;->hashCode()I

    move-result v0

    iget-wide v1, p0, Lde/telekom/epub/dom/PageDimension;->width:D

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->hashCode()I

    move-result v1

    xor-int/2addr v0, v1

    iget-wide v1, p0, Lde/telekom/epub/dom/PageDimension;->height:D

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    .line 76
    invoke-virtual {v1}, Ljava/lang/Double;->hashCode()I

    move-result v1

    xor-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 82
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PageDimension [pageNumber="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lde/telekom/epub/dom/PageDimension;->pageNumber:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", width="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lde/telekom/epub/dom/PageDimension;->width:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", height="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lde/telekom/epub/dom/PageDimension;->height:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
