.class public Lorg/readium/sdk/android/launcher/model/Page;
.super Ljava/lang/Object;
.source "Page.java"


# instance fields
.field private final mIdref:Ljava/lang/String;

.field private final mSpineItemIndex:I

.field private final mSpineItemPageCount:I

.field private final mSpineItemPageIndex:I


# direct methods
.method public constructor <init>(IILjava/lang/String;I)V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput p1, p0, Lorg/readium/sdk/android/launcher/model/Page;->mSpineItemPageIndex:I

    .line 44
    iput p2, p0, Lorg/readium/sdk/android/launcher/model/Page;->mSpineItemPageCount:I

    .line 45
    iput-object p3, p0, Lorg/readium/sdk/android/launcher/model/Page;->mIdref:Ljava/lang/String;

    .line 46
    iput p4, p0, Lorg/readium/sdk/android/launcher/model/Page;->mSpineItemIndex:I

    return-void
.end method


# virtual methods
.method public getIdref()Ljava/lang/String;
    .locals 1

    .line 58
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/model/Page;->mIdref:Ljava/lang/String;

    return-object v0
.end method

.method public getSpineItemIndex()I
    .locals 1

    .line 62
    iget v0, p0, Lorg/readium/sdk/android/launcher/model/Page;->mSpineItemIndex:I

    return v0
.end method

.method public getSpineItemPageCount()I
    .locals 1

    .line 54
    iget v0, p0, Lorg/readium/sdk/android/launcher/model/Page;->mSpineItemPageCount:I

    return v0
.end method

.method public getSpineItemPageIndex()I
    .locals 1

    .line 50
    iget v0, p0, Lorg/readium/sdk/android/launcher/model/Page;->mSpineItemPageIndex:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Page [spineItemPageIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/readium/sdk/android/launcher/model/Page;->mSpineItemPageIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", spineItemPageCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/readium/sdk/android/launcher/model/Page;->mSpineItemPageCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", idref="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/readium/sdk/android/launcher/model/Page;->mIdref:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", spineItemIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/readium/sdk/android/launcher/model/Page;->mSpineItemIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
