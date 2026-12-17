.class Lorg/readium/sdk/lcp/StatusDocumentProcessing$4;
.super Lorg/readium/sdk/lcp/DoneCallback;
.source "StatusDocumentProcessing.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/readium/sdk/lcp/StatusDocumentProcessing;->checkLink_REGISTER(Lorg/readium/sdk/lcp/DoneCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

.field final synthetic val$doneCallback_checkLink_REGISTER:Lorg/readium/sdk/lcp/DoneCallback;


# direct methods
.method constructor <init>(Lorg/readium/sdk/lcp/StatusDocumentProcessing;Lorg/readium/sdk/lcp/DoneCallback;)V
    .locals 0

    .line 402
    iput-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$4;->this$0:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    iput-object p2, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$4;->val$doneCallback_checkLink_REGISTER:Lorg/readium/sdk/lcp/DoneCallback;

    invoke-direct {p0}, Lorg/readium/sdk/lcp/DoneCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public Done(Z)V
    .locals 1

    .line 405
    iget-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$4;->val$doneCallback_checkLink_REGISTER:Lorg/readium/sdk/lcp/DoneCallback;

    invoke-virtual {v0, p1}, Lorg/readium/sdk/lcp/DoneCallback;->Done(Z)V

    return-void
.end method
