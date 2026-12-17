.class public Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml;
.super Ljava/lang/Object;
.source "LcpEncryptionXml.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData;
    }
.end annotation

.annotation runtime Lorg/simpleframework/xml/Root;
    name = "encryption"
    strict = false
.end annotation


# instance fields
.field public encryptedData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData;",
            ">;"
        }
    .end annotation

    .annotation runtime Lorg/simpleframework/xml/ElementList;
        inline = true
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
