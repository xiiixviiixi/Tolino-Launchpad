.class Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$3$1;
.super Ljava/lang/Object;
.source "LCPReadiumContentProtection.java"

# interfaces
.implements Lde/telekom/epub/lcp/LcpDecryptionHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$3;->onCareHandlingFailed()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$3;


# direct methods
.method constructor <init>(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$3;)V
    .locals 0

    .line 354
    iput-object p1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$3$1;->this$1:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDecryptionDataEntered(Lde/telekom/epub/lcp/LcpDecryptionDialog;Ljava/lang/String;)V
    .locals 1

    .line 357
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$3$1;->this$1:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$3;

    iget-object v0, v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$3;->val$lcpLicense:Lorg/readium/sdk/lcp/License;

    invoke-virtual {v0, p2}, Lorg/readium/sdk/lcp/License;->decrypt(Ljava/lang/String;)V

    .line 358
    iget-object p2, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$3$1;->this$1:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$3;

    iget-object p2, p2, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$3;->val$lcpLicense:Lorg/readium/sdk/lcp/License;

    invoke-virtual {p2}, Lorg/readium/sdk/lcp/License;->isDecrypted()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 360
    invoke-virtual {p1}, Lde/telekom/epub/lcp/LcpDecryptionDialog;->cancel()V

    .line 361
    iget-object p1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$3$1;->this$1:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$3;

    iget-object p1, p1, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$3;->this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    invoke-static {p1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->access$100(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;)Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LcpDecryptionListener;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LcpDecryptionListener;->onDecryptionSuccessfulyFinished()V

    goto :goto_0

    .line 363
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/lcp/LcpDecryptionDialog;->onWrongPassphrase()V

    :goto_0
    return-void
.end method

.method public onDecryptionFailure(Lde/telekom/epub/lcp/LcpDecryptionDialog;)V
    .locals 0

    .line 369
    invoke-virtual {p1}, Lde/telekom/epub/lcp/LcpDecryptionDialog;->cancel()V

    .line 370
    iget-object p1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$3$1;->this$1:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$3;

    iget-object p1, p1, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$3;->this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    invoke-static {p1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->access$100(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;)Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LcpDecryptionListener;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LcpDecryptionListener;->onDecryptionFailed()V

    return-void
.end method
