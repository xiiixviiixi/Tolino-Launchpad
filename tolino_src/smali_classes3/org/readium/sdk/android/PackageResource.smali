.class public Lorg/readium/sdk/android/PackageResource;
.super Ljava/lang/Object;
.source "PackageResource.java"


# static fields
.field private static final BUFFER_SIZE:I = 0x20000

.field private static final TAG:Ljava/lang/String; = "PackageResource"


# instance fields
.field private mContentLength:I

.field private mHasProperStream:Z

.field private mPackage:Lorg/readium/sdk/android/Package;

.field private mRelativePath:Ljava/lang/String;

.field private mResourceInputStream:Lorg/readium/sdk/android/util/ResourceInputStream;


# direct methods
.method public constructor <init>(Lorg/readium/sdk/android/Package;Ljava/lang/String;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Lorg/readium/sdk/android/PackageResource;->mPackage:Lorg/readium/sdk/android/Package;

    .line 37
    iput-object p2, p0, Lorg/readium/sdk/android/PackageResource;->mRelativePath:Ljava/lang/String;

    return-void
.end method

.method private closeByteStream()V
    .locals 1

    .line 123
    :try_start_0
    iget-object v0, p0, Lorg/readium/sdk/android/PackageResource;->mResourceInputStream:Lorg/readium/sdk/android/util/ResourceInputStream;

    invoke-virtual {v0}, Lorg/readium/sdk/android/util/ResourceInputStream;->close()V

    const/4 v0, 0x0

    .line 124
    iput-boolean v0, p0, Lorg/readium/sdk/android/PackageResource;->mHasProperStream:Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private ensureProperByteStream(Z)Z
    .locals 3

    .line 107
    iget-boolean v0, p0, Lorg/readium/sdk/android/PackageResource;->mHasProperStream:Z

    if-nez v0, :cond_0

    .line 108
    iget-object v0, p0, Lorg/readium/sdk/android/PackageResource;->mPackage:Lorg/readium/sdk/android/Package;

    iget-object v1, p0, Lorg/readium/sdk/android/PackageResource;->mRelativePath:Ljava/lang/String;

    const/high16 v2, 0x20000

    invoke-virtual {v0, v1, v2, p1}, Lorg/readium/sdk/android/Package;->getInputStream(Ljava/lang/String;IZ)Ljava/io/InputStream;

    move-result-object p1

    check-cast p1, Lorg/readium/sdk/android/util/ResourceInputStream;

    iput-object p1, p0, Lorg/readium/sdk/android/PackageResource;->mResourceInputStream:Lorg/readium/sdk/android/util/ResourceInputStream;

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    .line 110
    iput-boolean v0, p0, Lorg/readium/sdk/android/PackageResource;->mHasProperStream:Z

    .line 112
    :try_start_0
    invoke-virtual {p1}, Lorg/readium/sdk/android/util/ResourceInputStream;->available()I

    move-result p1

    iput p1, p0, Lorg/readium/sdk/android/PackageResource;->mContentLength:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    .line 114
    iput-boolean p1, p0, Lorg/readium/sdk/android/PackageResource;->mHasProperStream:Z

    .line 118
    :cond_0
    :goto_0
    iget-boolean p1, p0, Lorg/readium/sdk/android/PackageResource;->mHasProperStream:Z

    return p1
.end method


# virtual methods
.method public findPositionOfId(Ljava/lang/String;)D
    .locals 5

    .line 75
    invoke-virtual {p0}, Lorg/readium/sdk/android/PackageResource;->readDataFull()[B

    move-result-object v0

    .line 77
    :try_start_0
    new-instance v1, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 78
    invoke-virtual {v1, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    int-to-double v1, p1

    .line 79
    array-length p1, v0
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    int-to-double v3, p1

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v1, v3

    return-wide v1

    :catch_0
    move-exception p1

    .line 82
    invoke-virtual {p1}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    return-wide v0
.end method

.method public getContentLength()I
    .locals 1

    .line 103
    iget v0, p0, Lorg/readium/sdk/android/PackageResource;->mContentLength:I

    return v0
.end method

.method public getInputStream(Z)Ljava/io/InputStream;
    .locals 0

    .line 92
    invoke-direct {p0, p1}, Lorg/readium/sdk/android/PackageResource;->ensureProperByteStream(Z)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 95
    :cond_0
    iget-object p1, p0, Lorg/readium/sdk/android/PackageResource;->mResourceInputStream:Lorg/readium/sdk/android/util/ResourceInputStream;

    return-object p1
.end method

.method public getRelativePath()Ljava/lang/String;
    .locals 1

    .line 99
    iget-object v0, p0, Lorg/readium/sdk/android/PackageResource;->mRelativePath:Ljava/lang/String;

    return-object v0
.end method

.method public hasProperStream()Z
    .locals 1

    .line 88
    iget-boolean v0, p0, Lorg/readium/sdk/android/PackageResource;->mHasProperStream:Z

    return v0
.end method

.method public readDataFull()[B
    .locals 1

    const/4 v0, 0x0

    .line 45
    invoke-direct {p0, v0}, Lorg/readium/sdk/android/PackageResource;->ensureProperByteStream(Z)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 48
    :cond_0
    iget-object v0, p0, Lorg/readium/sdk/android/PackageResource;->mResourceInputStream:Lorg/readium/sdk/android/util/ResourceInputStream;

    invoke-virtual {v0}, Lorg/readium/sdk/android/util/ResourceInputStream;->getAllBytes()[B

    move-result-object v0

    .line 49
    invoke-direct {p0}, Lorg/readium/sdk/android/PackageResource;->closeByteStream()V

    return-object v0
.end method

.method public readDataOfLength(II)[B
    .locals 3

    const/4 v0, 0x1

    .line 58
    invoke-direct {p0, v0}, Lorg/readium/sdk/android/PackageResource;->ensureProperByteStream(Z)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 61
    :cond_0
    iget-object v0, p0, Lorg/readium/sdk/android/PackageResource;->mResourceInputStream:Lorg/readium/sdk/android/util/ResourceInputStream;

    int-to-long v1, p2

    int-to-long p1, p1

    invoke-virtual {v0, v1, v2, p1, p2}, Lorg/readium/sdk/android/util/ResourceInputStream;->getRangeBytes(JJ)[B

    move-result-object p1

    .line 62
    invoke-direct {p0}, Lorg/readium/sdk/android/PackageResource;->closeByteStream()V

    return-object p1
.end method
