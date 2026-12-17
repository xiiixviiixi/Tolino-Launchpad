.class Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$3;
.super Ljava/lang/Object;
.source "LCPReadiumContentProtection.java"

# interfaces
.implements Lde/telekom/epub/lcp/care/CareExtension$OnCareProcessingFinishedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->handleDecryption(Lorg/readium/sdk/lcp/License;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

.field final synthetic val$lcpLicense:Lorg/readium/sdk/lcp/License;


# direct methods
.method constructor <init>(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;Lorg/readium/sdk/lcp/License;)V
    .locals 0

    .line 343
    iput-object p1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$3;->this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    iput-object p2, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$3;->val$lcpLicense:Lorg/readium/sdk/lcp/License;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCareHandlingFailed()V
    .locals 3

    .line 353
    invoke-static {}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->getInstance()Lde/telekom/epub/utils/QuicklyOpenedBookFaker;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->deactivate()V

    .line 354
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$3;->this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    invoke-static {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->access$200(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$3;->val$lcpLicense:Lorg/readium/sdk/lcp/License;

    invoke-virtual {v1}, Lorg/readium/sdk/lcp/License;->getPassphraseHint()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$3$1;

    invoke-direct {v2, p0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$3$1;-><init>(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$3;)V

    invoke-static {v0, v1, v2}, Lde/telekom/epub/lcp/LcpDecryptionDialog;->getDecryptionDialog(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/lcp/LcpDecryptionHandler;)Lde/telekom/epub/lcp/LcpDecryptionDialog;

    move-result-object v0

    const/4 v1, 0x0

    .line 373
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 374
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public onCareHandlingSuccessful()V
    .locals 1

    .line 347
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$3;->this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    invoke-static {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->access$100(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;)Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LcpDecryptionListener;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LcpDecryptionListener;->onDecryptionSuccessfulyFinished()V

    return-void
.end method
