.class public Lorg/readium/sdk/lcp/License;
.super Ljava/lang/Object;
.source "License.java"


# instance fields
.field private final nativePtr:J

.field private final servicePtr:J


# direct methods
.method private constructor <init>(JJ)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-wide p1, p0, Lorg/readium/sdk/lcp/License;->nativePtr:J

    .line 39
    iput-wide p3, p0, Lorg/readium/sdk/lcp/License;->servicePtr:J

    return-void
.end method

.method private getNativePtr()J
    .locals 2

    .line 93
    iget-wide v0, p0, Lorg/readium/sdk/lcp/License;->nativePtr:J

    return-wide v0
.end method

.method private native nativeDecrypt(JJLjava/lang/String;)V
.end method

.method private native nativeDecryptByUserKey(JJLjava/lang/String;)V
.end method

.method private native nativeGetCareAuthenticationHint(J)Ljava/lang/String;
.end method

.method private native nativeGetLinkAuthentication(J)Ljava/lang/String;
.end method

.method private native nativeGetLinkPublication(J)Ljava/lang/String;
.end method

.method private native nativeGetLinkResource(J)Ljava/lang/String;
.end method

.method private native nativeGetLinkStatus(J)Ljava/lang/String;
.end method

.method private native nativeGetOriginalContent(J)Ljava/lang/String;
.end method

.method private native nativeGetPassphraseHint(J)Ljava/lang/String;
.end method

.method private native nativeIsDecrypted(J)Z
.end method

.method private native nativeIsOlderThan(JJLjava/lang/String;)Z
.end method

.method private native nativeSetStatusDocumentProcessingFlag(JZ)V
.end method


# virtual methods
.method public decrypt(Ljava/lang/String;)V
    .locals 6

    .line 52
    iget-wide v1, p0, Lorg/readium/sdk/lcp/License;->nativePtr:J

    iget-wide v3, p0, Lorg/readium/sdk/lcp/License;->servicePtr:J

    move-object v0, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lorg/readium/sdk/lcp/License;->nativeDecrypt(JJLjava/lang/String;)V

    return-void
.end method

.method public decryptByUserKey(Ljava/lang/String;)V
    .locals 6

    .line 56
    iget-wide v1, p0, Lorg/readium/sdk/lcp/License;->nativePtr:J

    iget-wide v3, p0, Lorg/readium/sdk/lcp/License;->servicePtr:J

    move-object v0, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lorg/readium/sdk/lcp/License;->nativeDecryptByUserKey(JJLjava/lang/String;)V

    return-void
.end method

.method public getCareAuthenticationHint()Ljava/lang/String;
    .locals 2

    .line 49
    iget-wide v0, p0, Lorg/readium/sdk/lcp/License;->nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/lcp/License;->nativeGetCareAuthenticationHint(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getLink_Authentication()Ljava/lang/String;
    .locals 2

    .line 73
    iget-wide v0, p0, Lorg/readium/sdk/lcp/License;->nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/lcp/License;->nativeGetLinkAuthentication(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getLink_Publication()Ljava/lang/String;
    .locals 2

    .line 68
    iget-wide v0, p0, Lorg/readium/sdk/lcp/License;->nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/lcp/License;->nativeGetLinkPublication(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getLink_Resource()Ljava/lang/String;
    .locals 2

    .line 74
    iget-wide v0, p0, Lorg/readium/sdk/lcp/License;->nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/lcp/License;->nativeGetLinkResource(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getLink_Status()Ljava/lang/String;
    .locals 2

    .line 71
    iget-wide v0, p0, Lorg/readium/sdk/lcp/License;->nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/lcp/License;->nativeGetLinkStatus(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getOriginalContent()Ljava/lang/String;
    .locals 2

    .line 43
    iget-wide v0, p0, Lorg/readium/sdk/lcp/License;->nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/lcp/License;->nativeGetOriginalContent(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPassphraseHint()Ljava/lang/String;
    .locals 2

    .line 47
    iget-wide v0, p0, Lorg/readium/sdk/lcp/License;->nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/lcp/License;->nativeGetPassphraseHint(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isDecrypted()Z
    .locals 2

    .line 64
    iget-wide v0, p0, Lorg/readium/sdk/lcp/License;->nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/lcp/License;->nativeIsDecrypted(J)Z

    move-result v0

    return v0
.end method

.method public isOlderThan(Ljava/lang/String;)Z
    .locals 6

    .line 60
    iget-wide v1, p0, Lorg/readium/sdk/lcp/License;->nativePtr:J

    iget-wide v3, p0, Lorg/readium/sdk/lcp/License;->servicePtr:J

    move-object v0, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lorg/readium/sdk/lcp/License;->nativeIsOlderThan(JJLjava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public setStatusDocumentProcessingFlag(Z)V
    .locals 2

    .line 78
    iget-wide v0, p0, Lorg/readium/sdk/lcp/License;->nativePtr:J

    invoke-direct {p0, v0, v1, p1}, Lorg/readium/sdk/lcp/License;->nativeSetStatusDocumentProcessingFlag(JZ)V

    return-void
.end method
