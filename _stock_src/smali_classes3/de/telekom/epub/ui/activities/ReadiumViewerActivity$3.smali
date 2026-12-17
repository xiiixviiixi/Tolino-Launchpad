.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$3;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LcpDecryptionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->initLcpService()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    .line 384
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$3;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDecryptionFailed()V
    .locals 3

    .line 418
    new-instance v0, Lde/telekom/epub/lcp/LcpErrorHandler;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$3;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v2, v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->errorHandlerView:Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/lcp/LcpErrorHandler;-><init>(Landroid/content/Context;Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;)V

    sget-object v1, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->Unknown:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    const-string v2, "LcpLicenseStatusErrorUndecryptable"

    invoke-virtual {v0, v2, v1}, Lde/telekom/epub/lcp/LcpErrorHandler;->tryHandleError(Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;)Z

    return-void
.end method

.method public onDecryptionSuccessfulyFinished()V
    .locals 4

    .line 387
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$3$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$3$1;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$3;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onStatusCancelled()V
    .locals 4

    .line 408
    new-instance v0, Lde/telekom/epub/lcp/LcpErrorHandler;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$3;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v2, v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->errorHandlerView:Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/lcp/LcpErrorHandler;-><init>(Landroid/content/Context;Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;)V

    sget-object v1, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->Cancelled:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$3;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const-string v3, "LcpLicenseStatusErrorCancelled"

    invoke-virtual {v0, v3, v1, v2}, Lde/telekom/epub/lcp/LcpErrorHandler;->tryHandleError(Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    return-void
.end method

.method public onStatusInactive()V
    .locals 3

    .line 398
    new-instance v0, Lde/telekom/epub/lcp/LcpErrorHandler;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$3;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v2, v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->errorHandlerView:Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/lcp/LcpErrorHandler;-><init>(Landroid/content/Context;Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;)V

    sget-object v1, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->InActive:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    const-string v2, "LcpLicenseStatusErrorLicenseNotActive"

    invoke-virtual {v0, v2, v1}, Lde/telekom/epub/lcp/LcpErrorHandler;->tryHandleError(Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;)Z

    return-void
.end method

.method public onStatusReturned()V
    .locals 4

    .line 413
    new-instance v0, Lde/telekom/epub/lcp/LcpErrorHandler;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$3;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v2, v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->errorHandlerView:Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/lcp/LcpErrorHandler;-><init>(Landroid/content/Context;Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;)V

    sget-object v1, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->Returned:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$3;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const-string v3, "LcpLicenseStatusErrorReturned"

    invoke-virtual {v0, v3, v1, v2}, Lde/telekom/epub/lcp/LcpErrorHandler;->tryHandleError(Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    return-void
.end method

.method public onStatusRevoked()V
    .locals 4

    .line 403
    new-instance v0, Lde/telekom/epub/lcp/LcpErrorHandler;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$3;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v2, v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->errorHandlerView:Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/lcp/LcpErrorHandler;-><init>(Landroid/content/Context;Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;)V

    sget-object v1, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->Revoked:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$3;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const-string v3, "LcpLicenseStatusErrorRevoked"

    invoke-virtual {v0, v3, v1, v2}, Lde/telekom/epub/lcp/LcpErrorHandler;->tryHandleError(Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    return-void
.end method
