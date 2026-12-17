.class Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$1;
.super Lorg/readium/sdk/lcp/StatusDocumentProcessing$Listener;
.source "LCPReadiumContentProtection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->onRenewLicense(Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStateUpdateListener;)V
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

    .line 254
    iput-object p1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$1;->this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    iput-object p3, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$1;->val$listener:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStateUpdateListener;

    invoke-direct {p0, p2}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$Listener;-><init>(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)V

    return-void
.end method


# virtual methods
.method public onStatusDocumentProcessingComplete_(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 260
    :cond_0
    invoke-virtual {p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->hasRenewLink()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 261
    new-instance v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$1$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$1$1;-><init>(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$1;)V

    invoke-virtual {p1, v0}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->doRenew(Lorg/readium/sdk/lcp/DoneCallback;)V

    goto :goto_0

    .line 273
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$1;->val$listener:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStateUpdateListener;

    invoke-interface {p1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStateUpdateListener;->onLicenseStateUpdateNotAllowed()V

    :goto_0
    return-void
.end method
