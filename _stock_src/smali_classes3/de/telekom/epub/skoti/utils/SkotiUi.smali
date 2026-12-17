.class public Lde/telekom/epub/skoti/utils/SkotiUi;
.super Ljava/lang/Object;
.source "SkotiUi.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static createAutoCloseDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/app/Dialog;
    .locals 8

    const/4 v2, 0x0

    const/4 v4, 0x0

    const-wide/16 v5, 0xbb8

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    .line 52
    invoke-static/range {v0 .. v7}, Lde/telekom/epub/ui/dialog/DialogFactory;->createAutoCloseDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLandroid/content/DialogInterface$OnCancelListener;)Landroid/app/Dialog;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    const p1, 0x7f0e02f8

    .line 54
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setDialogImage(I)V

    const/4 p1, 0x1

    .line 55
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setSubmessageGravity(I)V

    return-object p0
.end method

.method public static createAutoCloseReturnDialog(Landroid/content/Context;)Landroid/app/Dialog;
    .locals 2

    const v0, 0x7f0e059e

    .line 40
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f0e059d

    .line 41
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 42
    invoke-static {p0, v0, v1}, Lde/telekom/epub/skoti/utils/SkotiUi;->createAutoCloseDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object p0

    return-object p0
.end method

.method public static createAutoCloseSyncDialog(Landroid/content/Context;)Landroid/app/Dialog;
    .locals 2

    const v0, 0x7f0e0143

    .line 46
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f0e0142

    .line 47
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 48
    invoke-static {p0, v0, v1}, Lde/telekom/epub/skoti/utils/SkotiUi;->createAutoCloseDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object p0

    return-object p0
.end method

.method public static createFileProgressDialog(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/Dialog;
    .locals 9

    const v0, 0x7f0e036a

    .line 35
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/16 v8, 0x3e8

    move-object v1, p0

    move-object v6, p2

    move-object v7, p1

    .line 34
    invoke-static/range {v1 .. v8}, Lde/telekom/epub/ui/dialog/DialogFactory;->createDefaultProgressDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZLandroid/content/DialogInterface$OnCancelListener;Lde/telekom/epub/business/beans/BeanDeliverable;I)Landroid/app/Dialog;

    move-result-object p0

    return-object p0
.end method

.method public static createInfoDialog(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Dialog;
    .locals 13

    .line 28
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e03e4

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 29
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e01af

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v2, p0

    move-object v4, p1

    .line 27
    invoke-static/range {v2 .. v12}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;Landroid/text/SpannableString;)Landroid/app/Dialog;

    move-result-object p0

    return-object p0
.end method

.method public static createProgressDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnCancelListener;Ljava/lang/String;)Landroid/app/Dialog;
    .locals 8

    if-nez p2, :cond_0

    .line 19
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f0e0400

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    :cond_0
    move-object v2, p2

    const/4 v1, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x1

    const/4 v6, 0x0

    const/16 v7, 0x32

    move-object v0, p0

    move-object v5, p1

    .line 22
    invoke-static/range {v0 .. v7}, Lde/telekom/epub/ui/dialog/DialogFactory;->createDefaultProgressDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZLandroid/content/DialogInterface$OnCancelListener;Lde/telekom/epub/business/beans/BeanDeliverable;I)Landroid/app/Dialog;

    move-result-object p0

    return-object p0
.end method
