.class public Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$CipherData;
.super Ljava/lang/Object;
.source "LcpEncryptionXml.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CipherData"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$CipherData$CipherReference;
    }
.end annotation

.annotation runtime Lorg/simpleframework/xml/Root;
    name = "CipherData"
    strict = false
.end annotation


# instance fields
.field private reference:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$CipherData$CipherReference;
    .annotation runtime Lorg/simpleframework/xml/Element;
        name = "CipherReference"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getReference()Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$CipherData$CipherReference;
    .locals 1

    .line 62
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$CipherData;->reference:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$CipherData$CipherReference;

    return-object v0
.end method
