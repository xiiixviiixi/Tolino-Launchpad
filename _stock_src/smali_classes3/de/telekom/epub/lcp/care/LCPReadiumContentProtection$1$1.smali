.class Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$1$1;
.super Lorg/readium/sdk/lcp/DoneCallback;
.source "LCPReadiumContentProtection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$1;->onStatusDocumentProcessingComplete_(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$1;)V
    .locals 0

    .line 261
    iput-object p1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$1$1;->this$1:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$1;

    invoke-direct {p0}, Lorg/readium/sdk/lcp/DoneCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public Done(Z)V
    .locals 2

    .line 264
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$1$1;->this$1:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$1;

    iget-object v0, v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$1;->this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->access$002(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;Lorg/readium/sdk/lcp/StatusDocumentProcessing;)Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    if-eqz p1, :cond_0

    .line 266
    iget-object p1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$1$1;->this$1:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$1;

    iget-object p1, p1, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$1;->val$listener:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStateUpdateListener;

    invoke-interface {p1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStateUpdateListener;->onLicenseStateUpdateSuccess()V

    goto :goto_0

    .line 268
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$1$1;->this$1:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$1;

    iget-object p1, p1, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$1;->val$listener:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStateUpdateListener;

    invoke-interface {p1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStateUpdateListener;->onLicenseStateUpdateFailed()V

    :goto_0
    return-void
.end method
