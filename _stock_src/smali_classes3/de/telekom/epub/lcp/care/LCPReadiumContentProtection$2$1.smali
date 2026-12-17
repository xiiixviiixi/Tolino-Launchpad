.class Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$2$1;
.super Lorg/readium/sdk/lcp/DoneCallback;
.source "LCPReadiumContentProtection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$2;->onStatusDocumentProcessingComplete_(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$2;


# direct methods
.method constructor <init>(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$2;)V
    .locals 0

    .line 298
    iput-object p1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$2$1;->this$1:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$2;

    invoke-direct {p0}, Lorg/readium/sdk/lcp/DoneCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public Done(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 302
    iget-object p1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$2$1;->this$1:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$2;

    iget-object p1, p1, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$2;->val$listener:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStateUpdateListener;

    invoke-interface {p1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStateUpdateListener;->onLicenseStateUpdateSuccess()V

    goto :goto_0

    .line 304
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$2$1;->this$1:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$2;

    iget-object p1, p1, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$2;->val$listener:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStateUpdateListener;

    invoke-interface {p1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStateUpdateListener;->onLicenseStateUpdateFailed()V

    :goto_0
    return-void
.end method
