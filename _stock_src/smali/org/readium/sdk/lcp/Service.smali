.class public Lorg/readium/sdk/lcp/Service;
.super Ljava/lang/Object;
.source "Service.java"


# instance fields
.field private final nativePtr:J


# direct methods
.method private constructor <init>(J)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-wide p1, p0, Lorg/readium/sdk/lcp/Service;->nativePtr:J

    return-void
.end method

.method private getNativePtr()J
    .locals 2

    .line 62
    iget-wide v0, p0, Lorg/readium/sdk/lcp/Service;->nativePtr:J

    return-wide v0
.end method

.method private native nativeInjectLicense(JLjava/lang/String;Ljava/lang/String;)V
.end method

.method private native nativeOpenLicense(JLjava/lang/String;)Lorg/readium/sdk/lcp/License;
.end method


# virtual methods
.method public injectLicense(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 48
    iget-wide v0, p0, Lorg/readium/sdk/lcp/Service;->nativePtr:J

    invoke-direct {p0, v0, v1, p1, p2}, Lorg/readium/sdk/lcp/Service;->nativeInjectLicense(JLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public injectLicense(Ljava/lang/String;Lorg/readium/sdk/lcp/License;)V
    .locals 2

    .line 52
    iget-wide v0, p0, Lorg/readium/sdk/lcp/Service;->nativePtr:J

    invoke-virtual {p2}, Lorg/readium/sdk/lcp/License;->getOriginalContent()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, v0, v1, p1, p2}, Lorg/readium/sdk/lcp/Service;->nativeInjectLicense(JLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public openLicense(Ljava/lang/String;)Lorg/readium/sdk/lcp/License;
    .locals 2

    .line 44
    iget-wide v0, p0, Lorg/readium/sdk/lcp/Service;->nativePtr:J

    invoke-direct {p0, v0, v1, p1}, Lorg/readium/sdk/lcp/Service;->nativeOpenLicense(JLjava/lang/String;)Lorg/readium/sdk/lcp/License;

    move-result-object p1

    return-object p1
.end method
