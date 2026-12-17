.class Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;
.super Ljava/lang/Object;
.source "LcpHandler.java"

# interfaces
.implements Lorg/readium/sdk/lcp/StatusDocumentHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->getStatusDocumentHandler(Landroid/content/Context;)Lorg/readium/sdk/lcp/StatusDocumentHandler;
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

    .line 176
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;->this$0:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;

    iput-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public process(Lorg/readium/sdk/lcp/License;)V
    .locals 8

    .line 179
    new-instance v5, Lde/telekom/epub/lcp/LCPDeviceIDManager;

    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;->val$context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v5, v0}, Lde/telekom/epub/lcp/LCPDeviceIDManager;-><init>(Landroid/content/Context;)V

    .line 180
    iget-object v6, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;->this$0:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;

    new-instance v7, Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;->val$context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;->this$0:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->access$200(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;)Lorg/readium/sdk/lcp/Service;

    move-result-object v2

    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;->this$0:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->access$300(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;)Ljava/lang/String;

    move-result-object v3

    move-object v0, v7

    move-object v4, p1

    invoke-direct/range {v0 .. v5}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;-><init>(Landroid/content/Context;Lorg/readium/sdk/lcp/Service;Ljava/lang/String;Lorg/readium/sdk/lcp/License;Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;)V

    invoke-static {v6, v7}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->access$102(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;Lorg/readium/sdk/lcp/StatusDocumentProcessing;)Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    .line 182
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;->this$0:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->access$100(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;)Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3$1;

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;->this$0:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;

    invoke-static {v1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->access$100(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;)Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3$1;-><init>(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;Lorg/readium/sdk/lcp/StatusDocumentProcessing;)V

    invoke-virtual {p1, v0}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->start(Lorg/readium/sdk/lcp/StatusDocumentProcessing$IListener;)V

    return-void
.end method
