.class public Lde/telekom/epub/lcp/LcpErrorHandler;
.super Ljava/lang/Object;
.source "LcpErrorHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;
    }
.end annotation


# instance fields
.field context:Landroid/content/Context;

.field view:Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    .line 46
    iput-object p2, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->view:Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;

    return-void
.end method

.method public static getLcplRevokedDialog(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;)Landroid/app/Dialog;
    .locals 14

    const v0, 0x7f0e01e3

    .line 388
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v0, 0x7f0e01f1

    .line 389
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v0, 0x7f0e01e7

    .line 391
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const v0, 0x7f0e01e6

    .line 392
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lde/telekom/epub/lcp/LcpErrorHandler$8;

    invoke-direct {v8, p1, p0}, Lde/telekom/epub/lcp/LcpErrorHandler$8;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/content/Context;)V

    new-instance v9, Lde/telekom/epub/lcp/LcpErrorHandler$9;

    invoke-direct {v9}, Lde/telekom/epub/lcp/LcpErrorHandler$9;-><init>()V

    const-string v4, ""

    const-string v5, ""

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object v1, p0

    .line 386
    invoke-static/range {v1 .. v13}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p0

    return-object p0
.end method

.method private getUncancalableDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;
    .locals 10

    .line 269
    iget-object v0, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    const-string v1, ""

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, v1

    :goto_0
    if-eqz p3, :cond_1

    move-object v2, p3

    goto :goto_1

    :cond_1
    move-object v2, v1

    :goto_1
    if-eqz p4, :cond_2

    move-object v3, p4

    goto :goto_2

    :cond_2
    move-object v3, v1

    :goto_2
    if-eqz p2, :cond_3

    goto :goto_3

    :cond_3
    iget-object p2, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    const p3, 0x7f0e01af

    .line 274
    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    :goto_3
    move-object v5, p2

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-string v4, ""

    move-object v1, p1

    move-object v6, p5

    .line 269
    invoke-static/range {v0 .. v9}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    const/4 p2, 0x0

    .line 279
    invoke-virtual {p1, p2}, Landroid/app/Dialog;->setCancelable(Z)V

    return-object p1
.end method

.method private handleError(Ljava/lang/String;)Z
    .locals 8

    .line 109
    iget-object v0, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    const v1, 0x7f0e01b6

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ErrorCode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lde/telekom/epub/lcp/LcpErrorHandler$1;

    invoke-direct {v7, p0}, Lde/telekom/epub/lcp/LcpErrorHandler$1;-><init>(Lde/telekom/epub/lcp/LcpErrorHandler;)V

    const/4 v4, 0x0

    const-string v5, "The action you have tried resulted in an error and was cancelled!"

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lde/telekom/epub/lcp/LcpErrorHandler;->getUncancalableDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    .line 120
    iget-object v0, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->view:Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;

    invoke-interface {v0, p1}, Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;->showDialog(Landroid/app/Dialog;)V

    const/4 p1, 0x1

    return p1
.end method

.method private handleError(Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;)Z
    .locals 1

    const/4 v0, 0x0

    .line 133
    invoke-direct {p0, p1, p2, v0}, Lde/telekom/epub/lcp/LcpErrorHandler;->handleError(Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result p1

    return p1
.end method

.method private handleError(Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;Lde/telekom/epub/business/beans/BeanDeliverable;)Z
    .locals 10

    .line 149
    sget-object v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->Active:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    invoke-virtual {p2, v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 150
    iget-object p2, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    const v0, 0x7f0e01eb

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto/16 :goto_1

    .line 152
    :cond_0
    sget-object v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->Ready:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    invoke-virtual {p2, v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 153
    iget-object p2, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    const v0, 0x7f0e01ef

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto/16 :goto_1

    .line 155
    :cond_1
    sget-object v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->Cancelled:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    invoke-virtual {p2, v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->equals(Ljava/lang/Object;)Z

    move-result v0

    const v3, 0x7f0e01f3

    const-string v4, "\n"

    if-eqz v0, :cond_2

    .line 157
    iget-object p2, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    const v0, 0x7f0e01ec

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 158
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    invoke-virtual {p2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_0
    const/4 v2, 0x1

    goto/16 :goto_1

    .line 160
    :cond_2
    sget-object v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->Returned:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    invoke-virtual {p2, v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 162
    iget-object p2, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    const v0, 0x7f0e01f0

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 163
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    invoke-virtual {p2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 165
    :cond_3
    sget-object v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->Revoked:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    invoke-virtual {p2, v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 167
    iget-object p2, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    const v0, 0x7f0e01f1

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 168
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    invoke-virtual {p2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 170
    :cond_4
    sget-object v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->RevokedProvider:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    invoke-virtual {p2, v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 172
    iget-object p2, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    const v0, 0x7f0e01f2

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 173
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    invoke-virtual {p2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto/16 :goto_0

    .line 175
    :cond_5
    sget-object v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->Expired:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    invoke-virtual {p2, v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 177
    iget-object p2, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    const v0, 0x7f0e01ed

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 178
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    invoke-virtual {p2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto/16 :goto_0

    .line 180
    :cond_6
    sget-object v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->NotStarted:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    invoke-virtual {p2, v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 181
    iget-object p2, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    const v0, 0x7f0e01ee

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_7
    const-string p2, ""

    .line 186
    :goto_1
    iget-object v0, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    const v3, 0x7f0e01b6

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    const v4, 0x7f0e01d8

    .line 188
    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "ErrorCode: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lde/telekom/epub/lcp/LcpErrorHandler$2;

    invoke-direct {v9, p0, v2, p3}, Lde/telekom/epub/lcp/LcpErrorHandler$2;-><init>(Lde/telekom/epub/lcp/LcpErrorHandler;ZLde/telekom/epub/business/beans/BeanDeliverable;)V

    move-object v4, p0

    .line 186
    invoke-direct/range {v4 .. v9}, Lde/telekom/epub/lcp/LcpErrorHandler;->getUncancalableDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    .line 211
    iget-object p2, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->view:Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;

    invoke-interface {p2, p1}, Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;->showDialog(Landroid/app/Dialog;)V

    return v1
.end method

.method private isAHandledLcpErrorCode(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "ErrorOpeningNoRootCertificate"

    .line 290
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ErrorOpeningLicenseExpired"

    .line 291
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ErrorOpeningLicenseNotStarted"

    .line 292
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ErrorOpeningLicenseNotValid"

    .line 293
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ErrorOpeningLicenseSignatureNotValid"

    .line 294
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ErrorOpeningRootCertificateNotValid"

    .line 295
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ErrorOpeningContentProviderCertificateNotValid"

    .line 296
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ErrorOpeningContentProviderCertificateRevoked"

    .line 297
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ErrorOpeningContentProviderCertificateExpired"

    .line 298
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ZIP Path not recognised: \'META-INF/container.xml\'"

    .line 299
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "LcpLicenseStatusErrorCancelled"

    .line 301
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "LcpLicenseStatusErrorReturned"

    .line 302
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "LcpLicenseStatusErrorRevoked"

    .line 303
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "LcpLicenseStatusErrorLicenseNotActive"

    .line 304
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "LcpLicenseStatusErrorUndecryptable"

    .line 305
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method


# virtual methods
.method public checkForExpireAndNotStarted(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/Boolean;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/json/JSONException;
        }
    .end annotation

    .line 365
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    if-eq v0, v1, :cond_0

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isLoanedDocument()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 368
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/types/DocumentType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 369
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->getExpireDateAsLong(Ljava/lang/String;)J

    move-result-wide v0

    .line 370
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->getStartDateAsLong(Ljava/lang/String;)J

    move-result-wide v2

    goto :goto_0

    .line 372
    :cond_1
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLoanExpirationDate()J

    move-result-wide v0

    .line 373
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->getEpubLcpLicenseContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->getStartDateAsLongFromLicenseContent(Ljava/lang/String;)J

    move-result-wide v2

    .line 376
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/16 v6, -0x1

    cmp-long p1, v0, v4

    if-gez p1, :cond_2

    cmp-long p1, v0, v6

    if-eqz p1, :cond_2

    const/4 p1, 0x1

    .line 377
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 378
    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    cmp-long p1, v2, v0

    if-lez p1, :cond_3

    cmp-long p1, v2, v6

    if-eqz p1, :cond_3

    const/4 p1, 0x0

    .line 379
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_3
    const/4 p1, 0x0

    return-object p1
.end method

.method public handleExpiredError(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 13

    .line 220
    iget-object v0, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    const v1, 0x7f0e01e8

    .line 222
    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    const v3, 0x7f0e01e5

    .line 223
    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    const v4, 0x7f0e01e7

    .line 225
    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    iget-object v3, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    const v4, 0x7f0e01e6

    .line 226
    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lde/telekom/epub/lcp/LcpErrorHandler$3;

    invoke-direct {v7, p0, p1}, Lde/telekom/epub/lcp/LcpErrorHandler$3;-><init>(Lde/telekom/epub/lcp/LcpErrorHandler;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    new-instance v8, Lde/telekom/epub/lcp/LcpErrorHandler$4;

    invoke-direct {v8, p0}, Lde/telekom/epub/lcp/LcpErrorHandler$4;-><init>(Lde/telekom/epub/lcp/LcpErrorHandler;)V

    const-string v3, ""

    const-string v4, ""

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v12, 0x0

    .line 220
    invoke-static/range {v0 .. v12}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    const/4 v0, 0x0

    .line 254
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setCancelable(Z)V

    .line 255
    iget-object v0, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->view:Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;

    invoke-interface {v0, p1}, Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;->showDialog(Landroid/app/Dialog;)V

    return-void
.end method

.method public handleIsExpiredError(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 14

    .line 324
    iget-object v0, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->view:Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;

    iget-object v1, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    const v2, 0x7f0e01e8

    .line 326
    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    const v4, 0x7f0e01e5

    .line 327
    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    const v5, 0x7f0e01e7

    .line 329
    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    iget-object v4, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    const v5, 0x7f0e01e6

    .line 330
    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lde/telekom/epub/lcp/LcpErrorHandler$6;

    invoke-direct {v8, p0, p1}, Lde/telekom/epub/lcp/LcpErrorHandler$6;-><init>(Lde/telekom/epub/lcp/LcpErrorHandler;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    new-instance v9, Lde/telekom/epub/lcp/LcpErrorHandler$7;

    invoke-direct {v9, p0}, Lde/telekom/epub/lcp/LcpErrorHandler$7;-><init>(Lde/telekom/epub/lcp/LcpErrorHandler;)V

    const-string v4, ""

    const-string v5, ""

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    .line 324
    invoke-static/range {v1 .. v13}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    invoke-interface {v0, p1}, Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;->showDialog(Landroid/app/Dialog;)V

    return-void
.end method

.method public handleNotStartedYetError()V
    .locals 11

    .line 309
    iget-object v0, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->view:Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;

    iget-object v1, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    const v2, 0x7f0e01e1

    .line 311
    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    const v4, 0x7f0e01e0

    .line 312
    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    const v5, 0x7f0e0180

    .line 314
    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lde/telekom/epub/lcp/LcpErrorHandler$5;

    invoke-direct {v7, p0}, Lde/telekom/epub/lcp/LcpErrorHandler$5;-><init>(Lde/telekom/epub/lcp/LcpErrorHandler;)V

    const-string v4, ""

    const-string v5, ""

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 309
    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v1

    invoke-interface {v0, v1}, Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;->showDialog(Landroid/app/Dialog;)V

    return-void
.end method

.method public tryHandleError(Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x0

    .line 59
    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/lcp/LcpErrorHandler;->tryHandleError(Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;)Z

    move-result p1

    return p1
.end method

.method public tryHandleError(Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;)Z
    .locals 1

    const/4 v0, 0x0

    .line 73
    invoke-virtual {p0, p1, p2, v0}, Lde/telekom/epub/lcp/LcpErrorHandler;->tryHandleError(Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result p1

    return p1
.end method

.method public tryHandleError(Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;Lde/telekom/epub/business/beans/BeanDeliverable;)Z
    .locals 1

    .line 88
    invoke-direct {p0, p1}, Lde/telekom/epub/lcp/LcpErrorHandler;->isAHandledLcpErrorCode(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    if-eqz p2, :cond_2

    if-eqz p3, :cond_1

    .line 94
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/lcp/LcpErrorHandler;->handleError(Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result p1

    return p1

    .line 96
    :cond_1
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/lcp/LcpErrorHandler;->handleError(Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;)Z

    move-result p1

    return p1

    .line 98
    :cond_2
    invoke-direct {p0, p1}, Lde/telekom/epub/lcp/LcpErrorHandler;->handleError(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
