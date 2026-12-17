.class Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4$1;
.super Ljava/lang/Object;
.source "LCPReadiumContentProtection.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4;->onStatusDocumentProcessingComplete_(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4;

.field final synthetic val$lsd:Lorg/readium/sdk/lcp/StatusDocumentProcessing;


# direct methods
.method constructor <init>(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4;Lorg/readium/sdk/lcp/StatusDocumentProcessing;)V
    .locals 0

    .line 402
    iput-object p1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4$1;->this$1:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4;

    iput-object p2, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4$1;->val$lsd:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 405
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4$1;->val$lsd:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    invoke-virtual {v0}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 406
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4$1;->this$1:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4;

    iget-object v0, v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4;->this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    invoke-static {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->access$100(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;)Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LcpDecryptionListener;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LcpDecryptionListener;->onDecryptionSuccessfulyFinished()V

    goto :goto_0

    .line 408
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4$1;->val$lsd:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    invoke-virtual {v0}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->isCancelled()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 409
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4$1;->this$1:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4;

    iget-object v0, v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4;->this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    invoke-static {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->access$100(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;)Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LcpDecryptionListener;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LcpDecryptionListener;->onStatusCancelled()V

    goto :goto_0

    .line 411
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4$1;->val$lsd:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    invoke-virtual {v0}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->isReturned()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 412
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4$1;->this$1:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4;

    iget-object v0, v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4;->this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    invoke-static {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->access$100(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;)Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LcpDecryptionListener;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LcpDecryptionListener;->onStatusReturned()V

    goto :goto_0

    .line 414
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4$1;->val$lsd:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    invoke-virtual {v0}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->isRevoked()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 415
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4$1;->this$1:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4;

    iget-object v0, v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4;->this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    invoke-static {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->access$100(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;)Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LcpDecryptionListener;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LcpDecryptionListener;->onStatusRevoked()V

    goto :goto_0

    .line 417
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4$1;->val$lsd:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    invoke-virtual {v0}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->isActive()Z

    move-result v0

    if-nez v0, :cond_4

    .line 418
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4$1;->this$1:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4;

    iget-object v0, v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4;->this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    invoke-static {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->access$100(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;)Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LcpDecryptionListener;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LcpDecryptionListener;->onStatusInactive()V

    goto :goto_0

    .line 421
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4$1;->this$1:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4;

    iget-object v0, v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4;->this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    invoke-static {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->access$100(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;)Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LcpDecryptionListener;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LcpDecryptionListener;->onDecryptionSuccessfulyFinished()V

    :goto_0
    return-void
.end method
