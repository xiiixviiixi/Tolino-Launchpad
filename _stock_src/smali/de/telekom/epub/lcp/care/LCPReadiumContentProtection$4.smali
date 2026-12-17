.class Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4;
.super Lorg/readium/sdk/lcp/StatusDocumentProcessing$Listener;
.source "LCPReadiumContentProtection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->launchStatusDocumentProcessing()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;


# direct methods
.method constructor <init>(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;Lorg/readium/sdk/lcp/StatusDocumentProcessing;)V
    .locals 0

    .line 393
    iput-object p1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4;->this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    invoke-direct {p0, p2}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$Listener;-><init>(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)V

    return-void
.end method


# virtual methods
.method public onStatusDocumentProcessingComplete_(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)V
    .locals 2

    .line 397
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4;->this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    invoke-static {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->access$000(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;)Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 400
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4;->this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->access$002(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;Lorg/readium/sdk/lcp/StatusDocumentProcessing;)Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    .line 402
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4;->this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    invoke-static {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->access$300(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;)Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4$1;-><init>(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4;Lorg/readium/sdk/lcp/StatusDocumentProcessing;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
