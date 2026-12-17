.class public Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$EncryptionProperties;
.super Ljava/lang/Object;
.source "LcpEncryptionXml.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "EncryptionProperties"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$EncryptionProperties$EncryptionProperty;
    }
.end annotation

.annotation runtime Lorg/simpleframework/xml/Root;
    name = "EncryptionProperties"
    strict = false
.end annotation


# instance fields
.field private encryptionProperty:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$EncryptionProperties$EncryptionProperty;
    .annotation runtime Lorg/simpleframework/xml/Element;
        name = "EncryptionProperty"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getEncryptionProperty()Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$EncryptionProperties$EncryptionProperty;
    .locals 1

    .line 85
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$EncryptionProperties;->encryptionProperty:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$EncryptionProperties$EncryptionProperty;

    return-object v0
.end method
