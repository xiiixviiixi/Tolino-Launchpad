.class Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$2;
.super Ljava/lang/Object;
.source "LcpHandler.java"

# interfaces
.implements Lorg/readium/sdk/lcp/CredentialHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->getCredentialHandler(Landroid/content/Context;)Lorg/readium/sdk/lcp/CredentialHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;Landroid/content/Context;)V
    .locals 0

    .line 142
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$2;->this$0:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;

    iput-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$2;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public decrypt(Lorg/readium/sdk/lcp/License;)V
    .locals 3

    .line 145
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$2;->val$context:Landroid/content/Context;

    invoke-virtual {p1}, Lorg/readium/sdk/lcp/License;->getPassphraseHint()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$2$1;

    invoke-direct {v2, p0, p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$2$1;-><init>(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$2;Lorg/readium/sdk/lcp/License;)V

    invoke-static {v0, v1, v2}, Lde/telekom/epub/lcp/LcpDecryptionDialog;->getDecryptionDialog(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/lcp/LcpDecryptionHandler;)Lde/telekom/epub/lcp/LcpDecryptionDialog;

    move-result-object p1

    .line 162
    invoke-virtual {p1}, Lde/telekom/epub/lcp/LcpDecryptionDialog;->show()V

    return-void
.end method
