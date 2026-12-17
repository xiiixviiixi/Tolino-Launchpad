.class Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$2$1;
.super Ljava/lang/Object;
.source "LcpHandler.java"

# interfaces
.implements Lde/telekom/epub/lcp/LcpDecryptionHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$2;->decrypt(Lorg/readium/sdk/lcp/License;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$2;

.field final synthetic val$license:Lorg/readium/sdk/lcp/License;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$2;Lorg/readium/sdk/lcp/License;)V
    .locals 0

    .line 145
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$2$1;->this$1:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$2;

    iput-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$2$1;->val$license:Lorg/readium/sdk/lcp/License;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDecryptionDataEntered(Lde/telekom/epub/lcp/LcpDecryptionDialog;Ljava/lang/String;)V
    .locals 1

    .line 148
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$2$1;->val$license:Lorg/readium/sdk/lcp/License;

    invoke-virtual {v0, p2}, Lorg/readium/sdk/lcp/License;->decrypt(Ljava/lang/String;)V

    .line 149
    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$2$1;->val$license:Lorg/readium/sdk/lcp/License;

    invoke-virtual {p2}, Lorg/readium/sdk/lcp/License;->isDecrypted()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 150
    invoke-virtual {p1}, Lde/telekom/epub/lcp/LcpDecryptionDialog;->cancel()V

    .line 151
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$2$1;->this$1:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$2;

    iget-object p1, p1, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$2;->this$0:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->access$000(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;)Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$LcpDecryptionListener;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$LcpDecryptionListener;->onDecryptionSuccessfulyFinished()V

    goto :goto_0

    .line 153
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/lcp/LcpDecryptionDialog;->onWrongPassphrase()V

    :goto_0
    return-void
.end method

.method public onDecryptionFailure(Lde/telekom/epub/lcp/LcpDecryptionDialog;)V
    .locals 0

    .line 159
    invoke-virtual {p1}, Lde/telekom/epub/lcp/LcpDecryptionDialog;->cancel()V

    .line 160
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$2$1;->this$1:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$2;

    iget-object p1, p1, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$2;->this$0:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->access$000(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;)Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$LcpDecryptionListener;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$LcpDecryptionListener;->onDecryptionFailed()V

    return-void
.end method
