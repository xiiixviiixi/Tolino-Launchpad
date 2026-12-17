.class public Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$EncryptionProperties$EncryptionProperty$Compression;
.super Ljava/lang/Object;
.source "LcpEncryptionXml.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$EncryptionProperties$EncryptionProperty;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Compression"
.end annotation

.annotation runtime Lorg/simpleframework/xml/Root;
    name = "Compression"
    strict = false
.end annotation


# instance fields
.field private method:Ljava/lang/String;
    .annotation runtime Lorg/simpleframework/xml/Attribute;
        name = "Method"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 105
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$EncryptionProperties$EncryptionProperty$Compression;->method:Ljava/lang/String;

    return-object v0
.end method
