.class public Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$EncryptionProperties$EncryptionProperty;
.super Ljava/lang/Object;
.source "LcpEncryptionXml.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$EncryptionProperties;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "EncryptionProperty"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$EncryptionProperties$EncryptionProperty$Compression;
    }
.end annotation

.annotation runtime Lorg/simpleframework/xml/Root;
    name = "EncryptionProperty"
    strict = false
.end annotation


# instance fields
.field private compression:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$EncryptionProperties$EncryptionProperty$Compression;
    .annotation runtime Lorg/simpleframework/xml/Element;
        name = "Compression"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCompression()Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$EncryptionProperties$EncryptionProperty$Compression;
    .locals 1

    .line 95
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$EncryptionProperties$EncryptionProperty;->compression:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$EncryptionProperties$EncryptionProperty$Compression;

    return-object v0
.end method
