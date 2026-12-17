.class public Lorg/readium/sdk/android/ManifestItem;
.super Ljava/lang/Object;
.source "ManifestItem.java"


# instance fields
.field private final mHref:Ljava/lang/String;

.field private final mMediaType:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lorg/readium/sdk/android/ManifestItem;->mHref:Ljava/lang/String;

    .line 41
    iput-object p2, p0, Lorg/readium/sdk/android/ManifestItem;->mMediaType:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getHref()Ljava/lang/String;
    .locals 1

    .line 45
    iget-object v0, p0, Lorg/readium/sdk/android/ManifestItem;->mHref:Ljava/lang/String;

    return-object v0
.end method

.method public getMediaType()Ljava/lang/String;
    .locals 1

    .line 49
    iget-object v0, p0, Lorg/readium/sdk/android/ManifestItem;->mMediaType:Ljava/lang/String;

    return-object v0
.end method

.method public isHtml()Z
    .locals 2

    .line 58
    iget-object v0, p0, Lorg/readium/sdk/android/ManifestItem;->mMediaType:Ljava/lang/String;

    const-string v1, "application/xhtml+xml"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 63
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ManifestItem [href="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/readium/sdk/android/ManifestItem;->mHref:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mediaType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/readium/sdk/android/ManifestItem;->mMediaType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
