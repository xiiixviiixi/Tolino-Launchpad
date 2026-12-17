.class public Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$EncryptionMethod;
.super Ljava/lang/Object;
.source "LcpEncryptionXml.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "EncryptionMethod"
.end annotation

.annotation runtime Lorg/simpleframework/xml/Root;
    name = "EncryptionMethod"
    strict = false
.end annotation


# instance fields
.field private algorithm:Ljava/lang/String;
    .annotation runtime Lorg/simpleframework/xml/Attribute;
        name = "Algorithm"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAlgorithm()Ljava/lang/String;
    .locals 1

    .line 50
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$EncryptionMethod;->algorithm:Ljava/lang/String;

    return-object v0
.end method
