.class Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3$1;
.super Lorg/readium/sdk/lcp/StatusDocumentProcessing$Listener;
.source "LcpHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;->process(Lorg/readium/sdk/lcp/License;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;Lorg/readium/sdk/lcp/StatusDocumentProcessing;)V
    .locals 0

    .line 182
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3$1;->this$1:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;

    invoke-direct {p0, p2}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$Listener;-><init>(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)V

    return-void
.end method


# virtual methods
.method public onStatusDocumentProcessingComplete_(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)V
    .locals 2

    .line 185
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3$1;->this$1:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;

    iget-object v0, v0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;->this$0:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->access$100(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;)Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 188
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3$1;->this$1:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;

    iget-object v0, v0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;->this$0:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->access$102(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;Lorg/readium/sdk/lcp/StatusDocumentProcessing;)Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    .line 190
    invoke-virtual {p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 191
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3$1;->this$1:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;

    iget-object p1, p1, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;->this$0:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->access$000(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;)Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$LcpDecryptionListener;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$LcpDecryptionListener;->onDecryptionSuccessfulyFinished()V

    goto :goto_0

    .line 192
    :cond_1
    invoke-virtual {p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->isCancelled()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 193
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3$1;->this$1:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;

    iget-object p1, p1, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;->this$0:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->access$000(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;)Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$LcpDecryptionListener;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$LcpDecryptionListener;->onStatusCancelled()V

    goto :goto_0

    .line 194
    :cond_2
    invoke-virtual {p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->isReturned()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 195
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3$1;->this$1:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;

    iget-object p1, p1, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;->this$0:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->access$000(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;)Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$LcpDecryptionListener;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$LcpDecryptionListener;->onStatusReturned()V

    goto :goto_0

    .line 196
    :cond_3
    invoke-virtual {p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->isRevoked()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 197
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3$1;->this$1:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;

    iget-object p1, p1, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;->this$0:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->access$000(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;)Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$LcpDecryptionListener;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$LcpDecryptionListener;->onStatusRevoked()V

    goto :goto_0

    .line 198
    :cond_4
    invoke-virtual {p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->isActive()Z

    move-result p1

    if-nez p1, :cond_5

    .line 199
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3$1;->this$1:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;

    iget-object p1, p1, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;->this$0:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->access$000(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;)Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$LcpDecryptionListener;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$LcpDecryptionListener;->onStatusInactive()V

    goto :goto_0

    .line 201
    :cond_5
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3$1;->this$1:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;

    iget-object p1, p1, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;->this$0:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->access$000(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;)Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$LcpDecryptionListener;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$LcpDecryptionListener;->onDecryptionSuccessfulyFinished()V

    :goto_0
    return-void
.end method
