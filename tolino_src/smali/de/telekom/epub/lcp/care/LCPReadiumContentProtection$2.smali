.class Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$2;
.super Lorg/readium/sdk/lcp/StatusDocumentProcessing$Listener;
.source "LCPReadiumContentProtection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->onReturnLicense(Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStateUpdateListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

.field final synthetic val$listener:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStateUpdateListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;Lorg/readium/sdk/lcp/StatusDocumentProcessing;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStateUpdateListener;)V
    .locals 0

    .line 291
    iput-object p1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$2;->this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    iput-object p3, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$2;->val$listener:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStateUpdateListener;

    invoke-direct {p0, p2}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$Listener;-><init>(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)V

    return-void
.end method


# virtual methods
.method public onStatusDocumentProcessingComplete_(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 297
    :cond_0
    invoke-virtual {p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->hasReturnLink()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 298
    new-instance v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$2$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$2$1;-><init>(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$2;)V

    invoke-virtual {p1, v0}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->doReturn(Lorg/readium/sdk/lcp/DoneCallback;)V

    goto :goto_0

    .line 309
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$2;->val$listener:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStateUpdateListener;

    invoke-interface {p1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStateUpdateListener;->onLicenseStateUpdateNotAllowed()V

    :goto_0
    return-void
.end method
