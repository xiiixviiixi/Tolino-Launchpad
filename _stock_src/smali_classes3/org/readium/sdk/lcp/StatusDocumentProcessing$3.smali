.class Lorg/readium/sdk/lcp/StatusDocumentProcessing$3;
.super Lorg/readium/sdk/lcp/DoneCallback;
.source "StatusDocumentProcessing.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/readium/sdk/lcp/StatusDocumentProcessing;->processStatusDocument()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/readium/sdk/lcp/StatusDocumentProcessing;


# direct methods
.method constructor <init>(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)V
    .locals 0

    .line 383
    iput-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$3;->this$0:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    invoke-direct {p0}, Lorg/readium/sdk/lcp/DoneCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public Done(Z)V
    .locals 0

    .line 387
    iget-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$3;->this$0:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    invoke-static {p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->access$000(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 388
    iget-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$3;->this$0:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    invoke-static {p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->access$100(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)Lorg/readium/sdk/lcp/StatusDocumentProcessing$IListener;

    move-result-object p1

    invoke-interface {p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$IListener;->onStatusDocumentProcessingComplete()V

    :cond_0
    return-void
.end method
