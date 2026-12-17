.class public Lde/telekom/epub/ui/dialog/DialogFactory;
.super Ljava/lang/Object;
.source "DialogFactory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/dialog/DialogFactory$ReaderInfoDialogCheckboxListener;,
        Lde/telekom/epub/ui/dialog/DialogFactory$NetworkSettingsButtonListener;,
        Lde/telekom/epub/ui/dialog/DialogFactory$DismissButtonListener;,
        Lde/telekom/epub/ui/dialog/DialogFactory$DefaultKeyListener;,
        Lde/telekom/epub/ui/dialog/DialogFactory$DefaultCancelListener;,
        Lde/telekom/epub/ui/dialog/DialogFactory$CollectionOverviewRemoveTitleInfoDialogCheckboxListener;,
        Lde/telekom/epub/ui/dialog/DialogFactory$CollectionOverviewDeleteInfoDialogCheckboxListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 225
    const-class v0, Lde/telekom/epub/ui/dialog/DialogFactory;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/dialog/DialogFactory;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createAcsmErrorDialog(Landroid/content/Context;Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;
    .locals 8

    .line 231
    sget-object v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_ACCOUT_MISSING_ACTIVATION:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    if-eq p1, v0, :cond_3

    sget-object v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_CONTENT_ALREADY_ASSIGNED:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    if-eq p1, v0, :cond_3

    sget-object v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_EXPIRED_USAGE_RIGHT:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    if-ne p1, v0, :cond_0

    goto :goto_2

    :cond_0
    const p3, 0x7f0e01b6

    .line 237
    invoke-virtual {p0, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 p3, 0x0

    if-eqz p1, :cond_2

    .line 241
    invoke-virtual {p1}, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->getDialogMessage()Ljava/lang/String;

    move-result-object v0

    .line 242
    invoke-virtual {p1}, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->getDrmWorkflowErrorString()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    const p3, 0x7f0e01c2

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v1, v3

    .line 244
    invoke-virtual {p0, p3, v1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    move-object v4, p1

    goto :goto_0

    :cond_1
    move-object v4, p3

    :goto_0
    move-object v3, v0

    goto :goto_1

    :cond_2
    move-object v3, p3

    move-object v4, v3

    :goto_1
    const/4 v0, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x1

    move-object v1, p0

    move-object v7, p2

    .line 247
    invoke-static/range {v0 .. v7}, Lde/telekom/epub/ui/dialog/DialogFactory;->createNoButtonDialog(ZLandroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    goto :goto_3

    .line 234
    :cond_3
    :goto_2
    invoke-static {p0, p3, p2, p1}, Lde/telekom/epub/ui/dialog/DialogFactory;->createViewerAdobeErrorDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;)Landroid/app/Dialog;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    .line 250
    :goto_3
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f050047

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    .line 251
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p3, 0x7f0602d9

    invoke-virtual {p0, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    .line 252
    invoke-virtual {p1, p2, p0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setSubmessageColorAndSize(II)V

    return-object p1
.end method

.method public static createAutoCloseDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLandroid/content/DialogInterface$OnCancelListener;)Landroid/app/Dialog;
    .locals 10

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-wide v5, p5

    move-object/from16 v7, p7

    .line 282
    invoke-static/range {v0 .. v9}, Lde/telekom/epub/ui/dialog/DialogFactory;->createAutoCloseDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLandroid/content/DialogInterface$OnCancelListener;ZI)Landroid/app/Dialog;

    move-result-object v0

    return-object v0
.end method

.method public static createAutoCloseDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLandroid/content/DialogInterface$OnCancelListener;ZI)Landroid/app/Dialog;
    .locals 2

    .line 318
    new-instance v0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1, p9}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;-><init>(Landroid/content/Context;ZI)V

    .line 319
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 320
    invoke-virtual {v0, p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setMessage(Ljava/lang/String;)V

    .line 321
    invoke-virtual {v0, p3}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setSubmessage(Ljava/lang/String;)V

    .line 322
    invoke-virtual {v0, p4}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setFooterMessage(Ljava/lang/String;)V

    .line 323
    invoke-virtual {v0, p5, p6}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->enableAutoClose(J)V

    .line 324
    invoke-virtual {v0, p8}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setShouldFinishActivityAfterAutoClose(Z)V

    if-nez p7, :cond_0

    .line 328
    new-instance p7, Lde/telekom/epub/ui/dialog/DialogFactory$DefaultCancelListener;

    new-instance p0, Lde/telekom/epub/ui/dialog/DialogFactory$DismissButtonListener;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/DialogFactory$DismissButtonListener;-><init>(Lde/telekom/epub/ui/dialog/DialogFactory$1;)V

    invoke-direct {p7, p0}, Lde/telekom/epub/ui/dialog/DialogFactory$DefaultCancelListener;-><init>(Landroid/content/DialogInterface$OnClickListener;)V

    .line 331
    :cond_0
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->showCornerCloseButton(Z)V

    .line 333
    invoke-virtual {v0, p7}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    return-object v0
.end method

.method public static createAutoCloseDialogIconOnly(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLandroid/content/DialogInterface$OnCancelListener;)Landroid/app/Dialog;
    .locals 10

    const/4 v8, 0x0

    const/4 v9, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-wide v5, p5

    move-object/from16 v7, p7

    .line 340
    invoke-static/range {v0 .. v9}, Lde/telekom/epub/ui/dialog/DialogFactory;->createAutoCloseDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLandroid/content/DialogInterface$OnCancelListener;ZI)Landroid/app/Dialog;

    move-result-object v0

    return-object v0
.end method

.method public static createAutoCloseDialogIconOnlyMessage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLandroid/content/DialogInterface$OnCancelListener;)Landroid/app/Dialog;
    .locals 10

    const/4 v8, 0x0

    const/4 v9, 0x4

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-wide v5, p5

    move-object/from16 v7, p7

    .line 348
    invoke-static/range {v0 .. v9}, Lde/telekom/epub/ui/dialog/DialogFactory;->createAutoCloseDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLandroid/content/DialogInterface$OnCancelListener;ZI)Landroid/app/Dialog;

    move-result-object v0

    return-object v0
.end method

.method public static createAutoCloseDialogIconOnlySubmessage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLandroid/content/DialogInterface$OnCancelListener;)Landroid/app/Dialog;
    .locals 10

    const/4 v8, 0x0

    const/4 v9, 0x2

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-wide v5, p5

    move-object/from16 v7, p7

    .line 356
    invoke-static/range {v0 .. v9}, Lde/telekom/epub/ui/dialog/DialogFactory;->createAutoCloseDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLandroid/content/DialogInterface$OnCancelListener;ZI)Landroid/app/Dialog;

    move-result-object v0

    return-object v0
.end method

.method public static createAutoLightInfoDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;
    .locals 11

    const v0, 0x7f0e0608

    .line 1291
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v0, 0x7f0e00ee

    .line 1292
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v0, 0x7f0e0181

    .line 1293
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    move-object v1, p0

    move-object v7, p1

    move-object v10, p1

    .line 1294
    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p0

    return-object p0
.end method

.method public static createBackendWrongUserExceptionDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;
    .locals 13

    const v1, 0x7f0e0217

    .line 370
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f0e0218

    .line 371
    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f0e009e

    .line 372
    invoke-virtual {p0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "${CLOUD_NAME}"

    .line 371
    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f0e008f

    .line 373
    invoke-virtual {p0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const v3, 0x7f0e0180

    .line 374
    invoke-virtual {p0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v0, p0

    move-object v7, p1

    move-object v8, p2

    .line 375
    invoke-static/range {v0 .. v12}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    return-object v0
.end method

.method public static createCollectionDeleteInfoDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;
    .locals 11

    const v0, 0x7f0e0113

    .line 389
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v0, 0x7f0e0115

    .line 390
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x0

    move-object v1, p0

    move-object v7, p1

    .line 391
    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    const v0, 0x7f0e0114

    .line 393
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 394
    new-instance v0, Lde/telekom/epub/ui/dialog/DialogFactory$CollectionOverviewDeleteInfoDialogCheckboxListener;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lde/telekom/epub/ui/dialog/DialogFactory$CollectionOverviewDeleteInfoDialogCheckboxListener;-><init>(Lde/telekom/epub/ui/dialog/DialogFactory$1;)V

    invoke-virtual {p1, p0, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->showCheckboxArea(Ljava/lang/String;Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-object p1
.end method

.method public static createCollectionRemoveTitleInfoDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;
    .locals 11

    const v0, 0x7f0e01b6

    .line 409
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v0, 0x7f0e011e

    .line 410
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    move-object v1, p0

    move-object v7, p1

    move-object v10, p1

    .line 411
    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    const v0, 0x7f0e011d

    .line 413
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 414
    new-instance v0, Lde/telekom/epub/ui/dialog/DialogFactory$CollectionOverviewRemoveTitleInfoDialogCheckboxListener;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lde/telekom/epub/ui/dialog/DialogFactory$CollectionOverviewRemoveTitleInfoDialogCheckboxListener;-><init>(Lde/telekom/epub/ui/dialog/DialogFactory$1;)V

    invoke-virtual {p1, p0, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->showCheckboxArea(Ljava/lang/String;Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const p0, 0x7f0e0319

    .line 415
    invoke-virtual {p1, p0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setDialogImage(I)V

    return-object p1
.end method

.method public static createCustomProgressDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZLandroid/content/DialogInterface$OnCancelListener;Lde/telekom/epub/business/beans/BeanDeliverable;)Landroid/app/Dialog;
    .locals 8

    const/16 v7, 0x3e8

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    .line 510
    invoke-static/range {v0 .. v7}, Lde/telekom/epub/ui/dialog/DialogFactory;->createCustomProgressDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZLandroid/content/DialogInterface$OnCancelListener;Lde/telekom/epub/business/beans/BeanDeliverable;I)Landroid/app/Dialog;

    move-result-object p0

    return-object p0
.end method

.method public static createCustomProgressDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZLandroid/content/DialogInterface$OnCancelListener;Lde/telekom/epub/business/beans/BeanDeliverable;I)Landroid/app/Dialog;
    .locals 2

    .line 436
    new-instance v0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x0

    const/4 v1, 0x1

    if-eqz p3, :cond_1

    .line 438
    new-instance p1, Lde/telekom/epub/ui/dialog/DialogFactory$1;

    invoke-direct {p1, p5}, Lde/telekom/epub/ui/dialog/DialogFactory$1;-><init>(Landroid/content/DialogInterface$OnCancelListener;)V

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setCornerCloseListener(Landroid/content/DialogInterface$OnClickListener;)V

    if-eqz p4, :cond_0

    .line 448
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->showCornerCloseButton(Z)V

    goto :goto_0

    .line 450
    :cond_0
    invoke-virtual {v0, p0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->showCornerCloseButton(Z)V

    .line 452
    :goto_0
    invoke-virtual {v0, p2}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setIndeterminateMessage(Ljava/lang/String;)V

    goto :goto_2

    .line 454
    :cond_1
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 455
    new-instance p1, Lde/telekom/epub/ui/dialog/DialogFactory$2;

    invoke-direct {p1, p5}, Lde/telekom/epub/ui/dialog/DialogFactory$2;-><init>(Landroid/content/DialogInterface$OnCancelListener;)V

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setCornerCloseListener(Landroid/content/DialogInterface$OnClickListener;)V

    if-eqz p4, :cond_2

    .line 465
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->showCornerCloseButton(Z)V

    goto :goto_1

    .line 467
    :cond_2
    invoke-virtual {v0, p0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->showCornerCloseButton(Z)V

    .line 469
    :goto_1
    invoke-virtual {v0, p6}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setProgressInformation(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 470
    invoke-virtual {v0, p2}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setDeterminateMessage(Ljava/lang/String;)V

    :goto_2
    xor-int/lit8 p1, p3, 0x1

    .line 473
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setDeterminate(Z)V

    if-eqz p4, :cond_3

    .line 476
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setCancelable(Z)V

    .line 477
    new-instance p0, Lde/telekom/epub/ui/dialog/DialogFactory$3;

    invoke-direct {p0, p5}, Lde/telekom/epub/ui/dialog/DialogFactory$3;-><init>(Landroid/content/DialogInterface$OnCancelListener;)V

    invoke-virtual {v0, p0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 487
    new-instance p0, Lde/telekom/epub/ui/dialog/DialogFactory$4;

    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/DialogFactory$4;-><init>()V

    invoke-virtual {v0, p0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    goto :goto_3

    .line 501
    :cond_3
    invoke-virtual {v0, p0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setCancelable(Z)V

    .line 503
    :goto_3
    invoke-virtual {v0, p7}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setDelay(I)V

    return-object v0
.end method

.method public static createDefaultProgressDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZLandroid/content/DialogInterface$OnCancelListener;Lde/telekom/epub/business/beans/BeanDeliverable;)Landroid/app/Dialog;
    .locals 8

    const/16 v7, 0x3e8

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    .line 540
    invoke-static/range {v0 .. v7}, Lde/telekom/epub/ui/dialog/DialogFactory;->createDefaultProgressDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZLandroid/content/DialogInterface$OnCancelListener;Lde/telekom/epub/business/beans/BeanDeliverable;I)Landroid/app/Dialog;

    move-result-object p0

    return-object p0
.end method

.method public static createDefaultProgressDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZLandroid/content/DialogInterface$OnCancelListener;Lde/telekom/epub/business/beans/BeanDeliverable;I)Landroid/app/Dialog;
    .locals 8

    if-nez p2, :cond_1

    if-eqz p3, :cond_1

    if-eqz p4, :cond_0

    const p2, 0x7f0e0400

    .line 529
    invoke-virtual {p0, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    const p2, 0x7f0e0401

    .line 531
    invoke-virtual {p0, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    :cond_1
    :goto_0
    move-object v2, p2

    move-object v0, p0

    move-object v1, p1

    move v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    move v7, p7

    .line 534
    invoke-static/range {v0 .. v7}, Lde/telekom/epub/ui/dialog/DialogFactory;->createCustomProgressDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZLandroid/content/DialogInterface$OnCancelListener;Lde/telekom/epub/business/beans/BeanDeliverable;I)Landroid/app/Dialog;

    move-result-object p0

    return-object p0
.end method

.method public static createDeletionConfirmationDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;
    .locals 2

    .line 546
    new-instance v0, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1, v1, p2}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;-><init>(Landroid/content/Context;ZILandroid/content/DialogInterface$OnClickListener;)V

    const p2, 0x7f0e0087

    .line 548
    invoke-virtual {p0, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 549
    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->setCancelListener()V

    .line 550
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->showCornerCloseButton(Z)V

    .line 551
    new-instance p2, Lde/telekom/epub/ui/dialog/DialogFactory$DefaultCancelListener;

    invoke-direct {p2, p1}, Lde/telekom/epub/ui/dialog/DialogFactory$DefaultCancelListener;-><init>(Landroid/content/DialogInterface$OnClickListener;)V

    invoke-virtual {v0, p2}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 552
    new-instance p2, Lde/telekom/epub/ui/dialog/DialogFactory$DefaultKeyListener;

    invoke-direct {p2, p1, p0}, Lde/telekom/epub/ui/dialog/DialogFactory$DefaultKeyListener;-><init>(Landroid/content/DialogInterface$OnClickListener;Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    return-object v0
.end method

.method public static createDeliverableNotAvailableErrorDialog(Landroid/app/Activity;)Landroid/app/Dialog;
    .locals 11

    const v0, 0x7f0e01b6

    .line 918
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v0, 0x7f0e01d4

    .line 919
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v0, 0x7f0e0181

    .line 920
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 921
    new-instance v7, Lde/telekom/epub/ui/dialog/DialogFactory$10;

    invoke-direct {v7, p0}, Lde/telekom/epub/ui/dialog/DialogFactory$10;-><init>(Landroid/app/Activity;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v1, p0

    .line 929
    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p0

    return-object p0
.end method

.method public static createDeviceResetDialog(Lde/telekom/epub/ui/activities/BaseActivity;)Landroid/app/Dialog;
    .locals 13

    .line 558
    new-instance v7, Lde/telekom/epub/ui/dialog/DialogFactory$5;

    invoke-direct {v7, p0}, Lde/telekom/epub/ui/dialog/DialogFactory$5;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;)V

    const v0, 0x7f0e01b6

    .line 604
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v0, 0x0

    .line 607
    invoke-static {v0}, Lde/telekom/epub/application/Globals;->isHotelMode(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x7f0e018f

    .line 608
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    const v0, 0x7f0e018e

    .line 611
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v2, 0x7f0e0191

    .line 612
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/BaseActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    :goto_0
    move-object v3, v2

    move-object v2, v0

    const v0, 0x7f0e0190

    .line 614
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x1

    const/4 v11, 0x1

    const/4 v12, 0x0

    move-object v0, p0

    .line 615
    invoke-static/range {v0 .. v12}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p0

    return-object p0
.end method

.method public static createEpub3NotSupportedDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)Lde/telekom/epub/ui/dialog/TelekomAlertDialog;
    .locals 14

    move-object v13, p0

    const v0, 0x7f0e01b6

    .line 1342
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v0, 0x7f0e01d7

    .line 1343
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v0, 0x7f0e0183

    .line 1346
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const v0, 0x7f0e0184

    .line 1347
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v0, p0

    move-object v7, p1

    move-object/from16 v8, p2

    .line 1345
    invoke-static/range {v0 .. v12}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    const v1, 0x7f0e0604

    .line 1350
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 1351
    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->showCheckboxArea(Ljava/lang/String;Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-object v0
.end method

.method public static createExceptionDialog(Ljava/lang/Throwable;Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v14, p1

    .line 634
    sget-object v1, Lde/telekom/epub/ui/dialog/DialogFactory;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "createExceptionDialog("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    if-nez p2, :cond_0

    .line 637
    new-instance v2, Lde/telekom/epub/ui/dialog/DialogFactory$DismissButtonListener;

    invoke-direct {v2, v1}, Lde/telekom/epub/ui/dialog/DialogFactory$DismissButtonListener;-><init>(Lde/telekom/epub/ui/dialog/DialogFactory$1;)V

    move-object v15, v2

    goto :goto_0

    :cond_0
    move-object/from16 v15, p2

    .line 640
    :goto_0
    invoke-static/range {p0 .. p1}, Lde/telekom/epub/ui/dialog/DialogFactory;->getErrorMessage(Ljava/lang/Throwable;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v16

    .line 641
    invoke-static/range {p0 .. p1}, Lde/telekom/epub/ui/dialog/DialogFactory;->getErrorTitle(Ljava/lang/Throwable;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v17

    const/4 v5, 0x0

    .line 644
    invoke-static/range {p0 .. p1}, Lde/telekom/epub/ui/dialog/DialogFactory;->getCloseButtonText(Ljava/lang/Throwable;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v18

    .line 646
    instance-of v2, v0, Lio/reactivex/rxjava3/exceptions/CompositeException;

    const v3, 0x7f0e0206

    if-eqz v2, :cond_1

    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result v2

    if-nez v2, :cond_1

    const v1, 0x7f0e01ac

    .line 647
    invoke-virtual {v14, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v16

    const-string v17, ""

    .line 650
    invoke-virtual {v14, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    new-instance v8, Lde/telekom/epub/ui/dialog/DialogFactory$6;

    invoke-direct {v8, v14}, Lde/telekom/epub/ui/dialog/DialogFactory$6;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x1

    const/4 v11, 0x1

    const/4 v12, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v1, p1

    move-object/from16 v2, v16

    move-object/from16 v3, v17

    move-object v9, v15

    move-object v13, v15

    .line 649
    invoke-static/range {v1 .. v13}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    goto/16 :goto_4

    .line 660
    :cond_1
    instance-of v2, v0, Lde/telekom/epub/business/exceptions/BackendRefusedDeviceUserCombinationException;

    if-eqz v2, :cond_3

    .line 661
    move-object v1, v0

    check-cast v1, Lde/telekom/epub/business/exceptions/BackendRefusedDeviceUserCombinationException;

    .line 664
    invoke-virtual {v1}, Lde/telekom/epub/business/exceptions/BackendRefusedDeviceUserCombinationException;->isDeviceLimitExceeded()Z

    move-result v1

    if-eqz v1, :cond_2

    const v1, 0x7f0e0086

    .line 665
    invoke-virtual {v14, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 666
    new-instance v2, Lde/telekom/epub/ui/dialog/DialogFactory$7;

    invoke-direct {v2, v14}, Lde/telekom/epub/ui/dialog/DialogFactory$7;-><init>(Landroid/content/Context;)V

    move-object v6, v1

    move-object v8, v2

    goto :goto_1

    .line 676
    :cond_2
    new-instance v1, Lde/telekom/epub/ui/dialog/DialogFactory$8;

    invoke-direct {v1, v14}, Lde/telekom/epub/ui/dialog/DialogFactory$8;-><init>(Landroid/content/Context;)V

    .line 686
    invoke-virtual {v14, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object v8, v1

    move-object v6, v2

    :goto_1
    const/4 v7, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x1

    const/4 v12, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v1, p1

    move-object/from16 v2, v17

    move-object/from16 v3, v16

    move-object v9, v15

    move-object v13, v15

    .line 688
    invoke-static/range {v1 .. v13}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    goto/16 :goto_4

    .line 691
    :cond_3
    instance-of v2, v0, Lde/telekom/epub/business/exceptions/network/HotSpotLoginNotSuccessfulException;

    if-nez v2, :cond_b

    instance-of v2, v0, Lde/telekom/epub/business/exceptions/network/HotSpotNotAllowedException;

    if-eqz v2, :cond_4

    goto/16 :goto_3

    .line 695
    :cond_4
    instance-of v2, v0, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    if-eqz v2, :cond_6

    .line 696
    sget-object v2, Lde/telekom/epub/ui/dialog/DialogFactory;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "throwable instanceof BackendNoNetworkException"

    invoke-static {v2, v3}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 697
    instance-of v2, v14, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    if-eqz v2, :cond_5

    .line 698
    sget-object v2, Lde/telekom/epub/ui/dialog/DialogFactory;->LOG_TAG:Ljava/lang/String;

    const-string v3, "context instanceof SettingsWifiActivity"

    invoke-static {v2, v3}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const v2, 0x7f0e01f9

    .line 701
    invoke-virtual {v14, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 703
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "${PRODUCT_NAME}"

    .line 701
    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    const v2, 0x7f0e01af

    .line 704
    invoke-virtual {v14, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lde/telekom/epub/ui/dialog/DialogFactory$DismissButtonListener;

    invoke-direct {v7, v1}, Lde/telekom/epub/ui/dialog/DialogFactory$DismissButtonListener;-><init>(Lde/telekom/epub/ui/dialog/DialogFactory$1;)V

    const/4 v8, 0x1

    const/4 v9, 0x1

    new-instance v10, Lde/telekom/epub/ui/dialog/DialogFactory$DismissButtonListener;

    invoke-direct {v10, v1}, Lde/telekom/epub/ui/dialog/DialogFactory$DismissButtonListener;-><init>(Lde/telekom/epub/ui/dialog/DialogFactory$1;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v1, p1

    move-object/from16 v2, v17

    .line 700
    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    move-object/from16 v3, v16

    goto/16 :goto_4

    :cond_5
    const v1, 0x7f0e01fa

    .line 708
    invoke-virtual {v14, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    .line 709
    new-instance v8, Lde/telekom/epub/ui/dialog/DialogFactory$NetworkSettingsButtonListener;

    invoke-direct {v8, v14, v15}, Lde/telekom/epub/ui/dialog/DialogFactory$NetworkSettingsButtonListener;-><init>(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)V

    const/4 v10, 0x1

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v1, p1

    move-object/from16 v2, v17

    move-object/from16 v3, v16

    move-object v9, v15

    move-object v13, v15

    invoke-static/range {v1 .. v13}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    goto/16 :goto_4

    .line 714
    :cond_6
    instance-of v2, v0, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;

    if-eqz v2, :cond_8

    .line 715
    move-object v2, v0

    check-cast v2, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;

    .line 717
    invoke-virtual {v2}, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;->isDictionaryDownload()Z

    move-result v2

    .line 718
    invoke-static {v14, v15, v1, v2}, Lde/telekom/epub/ui/dialog/DialogFactory;->createNoSpaceOnSdCardWithDeleteOptionDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/String;Z)Landroid/app/Dialog;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    :cond_7
    :goto_2
    move-object/from16 v3, v16

    move-object/from16 v2, v17

    goto/16 :goto_4

    .line 720
    :cond_8
    instance-of v2, v0, Lde/telekom/epub/business/exceptions/BackendUpdateWrongMD5DownloadException;

    if-eqz v2, :cond_9

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v1, p1

    move-object/from16 v2, v17

    move-object/from16 v3, v16

    move-object/from16 v6, v18

    move-object v7, v15

    move-object v10, v15

    .line 722
    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    goto/16 :goto_4

    .line 724
    :cond_9
    instance-of v2, v0, Lde/telekom/epub/business/exceptions/BackendResponseException;

    if-eqz v2, :cond_a

    .line 725
    move-object v2, v0

    check-cast v2, Lde/telekom/epub/business/exceptions/BackendResponseException;

    .line 726
    invoke-virtual {v2}, Lde/telekom/epub/business/exceptions/BackendResponseException;->getServiceName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_7

    const-string v4, "/downloadinfo"

    .line 727
    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 728
    invoke-virtual {v2}, Lde/telekom/epub/business/exceptions/BackendResponseException;->getErrorCode()I

    move-result v2

    const/16 v3, -0x48

    if-ne v2, v3, :cond_7

    const v1, 0x7f0e0209

    .line 730
    invoke-virtual {v14, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 731
    new-instance v8, Lde/telekom/epub/ui/dialog/DialogFactory$9;

    invoke-direct {v8, v14}, Lde/telekom/epub/ui/dialog/DialogFactory$9;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/4 v4, 0x0

    move-object/from16 v1, p1

    move-object/from16 v2, v17

    move-object/from16 v3, v16

    move-object v9, v15

    move-object v13, v15

    .line 758
    invoke-static/range {v1 .. v13}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    goto :goto_2

    .line 763
    :cond_a
    instance-of v2, v0, Ljavax/net/ssl/SSLException;

    if-eqz v2, :cond_7

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v1, p1

    move-object/from16 v2, v17

    move-object/from16 v3, v16

    move-object/from16 v6, v18

    move-object/from16 v7, p2

    .line 764
    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    goto :goto_4

    :cond_b
    :goto_3
    const/4 v8, 0x1

    const/4 v9, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v1, p1

    move-object/from16 v2, v17

    move-object/from16 v3, v16

    move-object/from16 v6, v18

    move-object v7, v15

    move-object v10, v15

    .line 693
    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    :goto_4
    if-nez v1, :cond_c

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v1, p1

    move-object/from16 v6, v18

    move-object v7, v15

    move-object v10, v15

    .line 772
    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    :cond_c
    if-eqz v0, :cond_11

    .line 777
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_e

    .line 779
    instance-of v4, v0, Lde/telekom/epub/business/exceptions/BackendServerException;

    const-string v5, "; errorCode:"

    if-eqz v4, :cond_d

    .line 780
    check-cast v0, Lde/telekom/epub/business/exceptions/BackendServerException;

    .line 781
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lde/telekom/epub/business/exceptions/BackendServerException;->getErrorMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lde/telekom/epub/business/exceptions/BackendServerException;->getErrorCode()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "; errorName:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 782
    invoke-virtual {v0}, Lde/telekom/epub/business/exceptions/BackendServerException;->getErrorName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_5

    .line 783
    :cond_d
    instance-of v4, v0, Lde/telekom/epub/business/exceptions/BackendResponseException;

    if-eqz v4, :cond_f

    .line 784
    check-cast v0, Lde/telekom/epub/business/exceptions/BackendResponseException;

    .line 785
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lde/telekom/epub/business/exceptions/BackendResponseException;->getErrorMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lde/telekom/epub/business/exceptions/BackendResponseException;->getErrorCode()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "; serviceName:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 786
    invoke-virtual {v0}, Lde/telekom/epub/business/exceptions/BackendResponseException;->getServiceName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_5

    .line 788
    :cond_e
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_f

    .line 789
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    aget-object v0, v0, v3

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 791
    :cond_f
    :goto_5
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setSubmessage(Ljava/lang/String;)V

    .line 792
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f050047

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    .line 793
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f0602d9

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    .line 794
    invoke-virtual {v1, v0, v2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setSubmessageColorAndSize(II)V

    .line 796
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_6

    :cond_10
    const/16 v3, 0x8

    .line 795
    :goto_6
    invoke-virtual {v1, v3}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setSubmessageVisibilitySwitchable(I)V

    :cond_11
    return-object v1
.end method

.method public static createExceptionTwoButtonDialog(Ljava/lang/Throwable;Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;
    .locals 13

    move-object v0, p1

    .line 813
    sget-object v1, Lde/telekom/epub/ui/dialog/DialogFactory;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "createExceptionTwoButtonDialog(, "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 814
    invoke-static {p0, p1}, Lde/telekom/epub/ui/dialog/DialogFactory;->getErrorMessage(Ljava/lang/Throwable;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 815
    invoke-static {p0, p1}, Lde/telekom/epub/ui/dialog/DialogFactory;->getErrorTitle(Ljava/lang/Throwable;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const v3, 0x7f0e01af

    .line 818
    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const v3, 0x7f0e0180

    .line 819
    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    move-object v3, p0

    .line 821
    instance-of v3, v3, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    if-eqz v3, :cond_0

    const v3, 0x7f0e01fa

    .line 822
    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    .line 823
    new-instance v7, Lde/telekom/epub/ui/dialog/DialogFactory$NetworkSettingsButtonListener;

    move-object v8, p2

    invoke-direct {v7, p1, p2}, Lde/telekom/epub/ui/dialog/DialogFactory$NetworkSettingsButtonListener;-><init>(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)V

    const/4 v9, 0x1

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p1

    move-object/from16 v8, p3

    move-object/from16 v12, p3

    invoke-static/range {v0 .. v12}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v8, p2

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p1

    move-object v7, p2

    move-object/from16 v8, p3

    .line 827
    invoke-static/range {v0 .. v12}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public static createExtendedLightInfoDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;
    .locals 11

    const v0, 0x7f0e0608

    .line 1301
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v0, 0x7f0e00ec

    .line 1302
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v0, 0x7f0e0181

    .line 1303
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    move-object v1, p0

    move-object v7, p1

    move-object v10, p1

    .line 1304
    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p0

    return-object p0
.end method

.method public static createNoButtonDialog(ZLandroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;
    .locals 2

    .line 861
    new-instance v0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    const/4 v1, 0x5

    invoke-direct {v0, p1, p0, v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;-><init>(Landroid/content/Context;ZI)V

    .line 862
    invoke-virtual {v0, p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 863
    invoke-virtual {v0, p3}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setMessage(Ljava/lang/String;)V

    .line 864
    invoke-virtual {v0, p4}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setSubmessage(Ljava/lang/String;)V

    .line 865
    invoke-virtual {v0, p5}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setFooterMessage(Ljava/lang/String;)V

    if-nez p7, :cond_0

    .line 869
    new-instance p7, Lde/telekom/epub/ui/dialog/DialogFactory$DismissButtonListener;

    const/4 p0, 0x0

    invoke-direct {p7, p0}, Lde/telekom/epub/ui/dialog/DialogFactory$DismissButtonListener;-><init>(Lde/telekom/epub/ui/dialog/DialogFactory$1;)V

    :cond_0
    if-eqz p6, :cond_1

    .line 873
    invoke-virtual {v0, p7}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setCornerCloseListener(Landroid/content/DialogInterface$OnClickListener;)V

    const/4 p0, 0x1

    .line 874
    invoke-virtual {v0, p0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->showCornerCloseButton(Z)V

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    .line 876
    invoke-virtual {v0, p0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->showCornerCloseButton(Z)V

    .line 879
    :goto_0
    new-instance p0, Lde/telekom/epub/ui/dialog/DialogFactory$DefaultCancelListener;

    invoke-direct {p0, p7}, Lde/telekom/epub/ui/dialog/DialogFactory$DefaultCancelListener;-><init>(Landroid/content/DialogInterface$OnClickListener;)V

    invoke-virtual {v0, p0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 880
    new-instance p0, Lde/telekom/epub/ui/dialog/DialogFactory$DefaultKeyListener;

    invoke-direct {p0, p7, p1}, Lde/telekom/epub/ui/dialog/DialogFactory$DefaultKeyListener;-><init>(Landroid/content/DialogInterface$OnClickListener;Landroid/content/Context;)V

    invoke-virtual {v0, p0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    return-object v0
.end method

.method public static createNoSpaceOnSdCardWithDeleteOptionDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/String;Z)Landroid/app/Dialog;
    .locals 11

    const v0, 0x7f0e01b6

    .line 899
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    if-eqz p3, :cond_0

    const p2, 0x7f0e0200

    .line 902
    invoke-virtual {p0, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    :goto_0
    move-object v3, p2

    goto :goto_1

    :cond_0
    if-nez p2, :cond_1

    const p2, 0x7f0e0201

    .line 905
    invoke-virtual {p0, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_1
    const p3, 0x7f0e01ff

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    .line 907
    invoke-virtual {p0, p3, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :goto_1
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v1, p0

    move-object v7, p1

    move-object v10, p1

    .line 911
    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p0

    return-object p0
.end method

.method public static createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;
    .locals 11

    const/4 v10, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move-object/from16 v9, p9

    .line 1009
    invoke-static/range {v0 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;Landroid/text/SpannableString;)Landroid/app/Dialog;

    move-result-object v0

    return-object v0
.end method

.method public static createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;Landroid/text/SpannableString;)Landroid/app/Dialog;
    .locals 3

    .line 967
    sget-object v0, Lde/telekom/epub/ui/dialog/DialogFactory;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "createSingleButtonDialog("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 968
    new-instance v0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1, v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;-><init>(Landroid/content/Context;ZI)V

    .line 969
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    if-eqz p10, :cond_0

    .line 970
    invoke-virtual {v0, p10}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setMessage(Landroid/text/SpannableString;)V

    goto :goto_0

    .line 971
    :cond_0
    invoke-virtual {v0, p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setMessage(Ljava/lang/String;)V

    .line 972
    :goto_0
    invoke-virtual {v0, p3}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setSubmessage(Ljava/lang/String;)V

    .line 973
    invoke-virtual {v0, p4}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setFooterMessage(Ljava/lang/String;)V

    if-nez p5, :cond_1

    const p1, 0x7f0e01af

    .line 977
    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p5

    :cond_1
    const/4 p1, 0x0

    if-nez p6, :cond_2

    .line 981
    new-instance p6, Lde/telekom/epub/ui/dialog/DialogFactory$DismissButtonListener;

    invoke-direct {p6, p1}, Lde/telekom/epub/ui/dialog/DialogFactory$DismissButtonListener;-><init>(Lde/telekom/epub/ui/dialog/DialogFactory$1;)V

    :cond_2
    const/4 p2, -0x1

    .line 983
    invoke-virtual {v0, p2, p5, p6}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    if-eqz p7, :cond_3

    .line 985
    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->highlightPositiveButton()V

    :cond_3
    if-nez p9, :cond_4

    .line 990
    new-instance p9, Lde/telekom/epub/ui/dialog/DialogFactory$DismissButtonListener;

    invoke-direct {p9, p1}, Lde/telekom/epub/ui/dialog/DialogFactory$DismissButtonListener;-><init>(Lde/telekom/epub/ui/dialog/DialogFactory$1;)V

    :cond_4
    if-eqz p8, :cond_5

    .line 994
    invoke-virtual {v0, p9}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setCornerCloseListener(Landroid/content/DialogInterface$OnClickListener;)V

    const/4 p1, 0x1

    .line 995
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->showCornerCloseButton(Z)V

    goto :goto_1

    .line 997
    :cond_5
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->showCornerCloseButton(Z)V

    .line 1000
    :goto_1
    new-instance p1, Lde/telekom/epub/ui/dialog/DialogFactory$DefaultCancelListener;

    invoke-direct {p1, p9}, Lde/telekom/epub/ui/dialog/DialogFactory$DefaultCancelListener;-><init>(Landroid/content/DialogInterface$OnClickListener;)V

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 1001
    new-instance p1, Lde/telekom/epub/ui/dialog/DialogFactory$DefaultKeyListener;

    invoke-direct {p1, p9, p0}, Lde/telekom/epub/ui/dialog/DialogFactory$DefaultKeyListener;-><init>(Landroid/content/DialogInterface$OnClickListener;Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    return-object v0
.end method

.method public static createTelekomEncryptionDialog(Landroid/app/Activity;Z)Lde/telekom/epub/ui/dialog/TelekomAlertDialog;
    .locals 11

    const v0, 0x7f0e01b6

    .line 1366
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v0, 0x7f0e01b4

    .line 1367
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v0, 0x7f0e01b5

    .line 1368
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v4

    const v0, 0x7f0e0182

    .line 1369
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 1370
    new-instance v10, Lde/telekom/epub/ui/dialog/DialogFactory$11;

    invoke-direct {v10, p1, p0}, Lde/telekom/epub/ui/dialog/DialogFactory$11;-><init>(ZLandroid/app/Activity;)V

    const/4 v5, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    move-object v1, p0

    move-object v7, v10

    .line 1379
    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    .line 1381
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    :goto_0
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setSubmessageVisibilitySwitchable(I)V

    .line 1382
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050047

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    .line 1383
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v1, 0x7f0602d9

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    .line 1384
    invoke-virtual {p1, v0, p0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setSubmessageColorAndSize(II)V

    return-object p1
.end method

.method public static createThreeButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;
    .locals 7

    move-object v0, p0

    .line 1061
    new-instance v1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2, v2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;-><init>(Landroid/content/Context;ZI)V

    move-object v3, p1

    .line 1062
    invoke-virtual {v1, p1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    move-object v3, p2

    .line 1063
    invoke-virtual {v1, p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setMessage(Ljava/lang/String;)V

    move-object v3, p3

    .line 1064
    invoke-virtual {v1, p3}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setSubmessage(Ljava/lang/String;)V

    move-object v3, p4

    .line 1065
    invoke-virtual {v1, p4}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setFooterMessage(Ljava/lang/String;)V

    if-nez p5, :cond_0

    const v3, 0x7f0e01af

    .line 1069
    invoke-virtual {p0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object v3, p5

    :goto_0
    const/4 v4, 0x0

    if-nez p8, :cond_1

    .line 1073
    new-instance v5, Lde/telekom/epub/ui/dialog/DialogFactory$DismissButtonListener;

    invoke-direct {v5, v4}, Lde/telekom/epub/ui/dialog/DialogFactory$DismissButtonListener;-><init>(Lde/telekom/epub/ui/dialog/DialogFactory$1;)V

    goto :goto_1

    :cond_1
    move-object v5, p8

    :goto_1
    const/4 v6, -0x1

    .line 1075
    invoke-virtual {v1, v6, v3, v5}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    if-nez p9, :cond_2

    .line 1079
    new-instance v3, Lde/telekom/epub/ui/dialog/DialogFactory$DismissButtonListener;

    invoke-direct {v3, v4}, Lde/telekom/epub/ui/dialog/DialogFactory$DismissButtonListener;-><init>(Lde/telekom/epub/ui/dialog/DialogFactory$1;)V

    goto :goto_2

    :cond_2
    move-object/from16 v3, p9

    :goto_2
    const/4 v5, -0x3

    move-object v6, p6

    .line 1081
    invoke-virtual {v1, v5, p6, v3}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    if-nez p7, :cond_3

    const v3, 0x7f0e0180

    .line 1085
    invoke-virtual {p0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_3

    :cond_3
    move-object v3, p7

    :goto_3
    if-nez p10, :cond_4

    .line 1089
    new-instance v5, Lde/telekom/epub/ui/dialog/DialogFactory$DismissButtonListener;

    invoke-direct {v5, v4}, Lde/telekom/epub/ui/dialog/DialogFactory$DismissButtonListener;-><init>(Lde/telekom/epub/ui/dialog/DialogFactory$1;)V

    goto :goto_4

    :cond_4
    move-object/from16 v5, p10

    :goto_4
    const/4 v6, -0x2

    .line 1091
    invoke-virtual {v1, v6, v3, v5}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    if-eqz p11, :cond_5

    .line 1094
    invoke-virtual {v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->highlightPositiveButton()V

    :cond_5
    if-nez p12, :cond_6

    .line 1097
    invoke-virtual {v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setButtonOrientationToVertical()V

    :cond_6
    if-nez p14, :cond_7

    .line 1102
    new-instance v3, Lde/telekom/epub/ui/dialog/DialogFactory$DismissButtonListener;

    invoke-direct {v3, v4}, Lde/telekom/epub/ui/dialog/DialogFactory$DismissButtonListener;-><init>(Lde/telekom/epub/ui/dialog/DialogFactory$1;)V

    goto :goto_5

    :cond_7
    move-object/from16 v3, p14

    :goto_5
    if-eqz p13, :cond_8

    .line 1106
    invoke-virtual {v1, v3}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setCornerCloseListener(Landroid/content/DialogInterface$OnClickListener;)V

    const/4 v2, 0x1

    .line 1107
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->showCornerCloseButton(Z)V

    goto :goto_6

    .line 1109
    :cond_8
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->showCornerCloseButton(Z)V

    .line 1112
    :goto_6
    new-instance v2, Lde/telekom/epub/ui/dialog/DialogFactory$DefaultCancelListener;

    invoke-direct {v2, v3}, Lde/telekom/epub/ui/dialog/DialogFactory$DefaultCancelListener;-><init>(Landroid/content/DialogInterface$OnClickListener;)V

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 1113
    new-instance v2, Lde/telekom/epub/ui/dialog/DialogFactory$DefaultKeyListener;

    invoke-direct {v2, v3, p0}, Lde/telekom/epub/ui/dialog/DialogFactory$DefaultKeyListener;-><init>(Landroid/content/DialogInterface$OnClickListener;Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    return-object v1
.end method

.method public static createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/text/Spanned;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;
    .locals 13

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    move-object/from16 v7, p8

    move-object/from16 v8, p9

    move/from16 v9, p10

    move/from16 v10, p11

    move/from16 v11, p12

    move-object/from16 v12, p13

    .line 1129
    invoke-static/range {v0 .. v12}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    move-object/from16 v1, p4

    .line 1133
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setSubmessageExtra(Landroid/text/Spanned;)V

    return-object v0
.end method

.method public static createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;
    .locals 2

    .line 1182
    new-instance v0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1, v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;-><init>(Landroid/content/Context;ZI)V

    .line 1183
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 1184
    invoke-virtual {v0, p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setMessage(Ljava/lang/String;)V

    .line 1185
    invoke-virtual {v0, p3}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setSubmessage(Ljava/lang/String;)V

    .line 1186
    invoke-virtual {v0, p4}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setFooterMessage(Ljava/lang/String;)V

    if-nez p5, :cond_0

    const p1, 0x7f0e01af

    .line 1190
    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p5

    :cond_0
    const/4 p1, 0x0

    if-nez p7, :cond_1

    .line 1194
    new-instance p7, Lde/telekom/epub/ui/dialog/DialogFactory$DismissButtonListener;

    invoke-direct {p7, p1}, Lde/telekom/epub/ui/dialog/DialogFactory$DismissButtonListener;-><init>(Lde/telekom/epub/ui/dialog/DialogFactory$1;)V

    :cond_1
    const/4 p2, -0x1

    .line 1196
    invoke-virtual {v0, p2, p5, p7}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    if-nez p6, :cond_2

    const p2, 0x7f0e0180

    .line 1200
    invoke-virtual {p0, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p6

    :cond_2
    if-nez p8, :cond_3

    .line 1204
    new-instance p8, Lde/telekom/epub/ui/dialog/DialogFactory$DismissButtonListener;

    invoke-direct {p8, p1}, Lde/telekom/epub/ui/dialog/DialogFactory$DismissButtonListener;-><init>(Lde/telekom/epub/ui/dialog/DialogFactory$1;)V

    :cond_3
    const/4 p2, -0x3

    .line 1206
    invoke-virtual {v0, p2, p6, p8}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    if-eqz p9, :cond_4

    .line 1209
    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->highlightPositiveButton()V

    :cond_4
    if-nez p10, :cond_5

    .line 1212
    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setButtonOrientationToVertical()V

    :cond_5
    if-nez p12, :cond_6

    .line 1217
    new-instance p12, Lde/telekom/epub/ui/dialog/DialogFactory$DismissButtonListener;

    invoke-direct {p12, p1}, Lde/telekom/epub/ui/dialog/DialogFactory$DismissButtonListener;-><init>(Lde/telekom/epub/ui/dialog/DialogFactory$1;)V

    :cond_6
    if-eqz p11, :cond_7

    .line 1221
    invoke-virtual {v0, p12}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setCornerCloseListener(Landroid/content/DialogInterface$OnClickListener;)V

    const/4 p1, 0x1

    .line 1222
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->showCornerCloseButton(Z)V

    goto :goto_0

    .line 1224
    :cond_7
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->showCornerCloseButton(Z)V

    .line 1227
    :goto_0
    new-instance p1, Lde/telekom/epub/ui/dialog/DialogFactory$DefaultCancelListener;

    invoke-direct {p1, p12}, Lde/telekom/epub/ui/dialog/DialogFactory$DefaultCancelListener;-><init>(Landroid/content/DialogInterface$OnClickListener;)V

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 1228
    new-instance p1, Lde/telekom/epub/ui/dialog/DialogFactory$DefaultKeyListener;

    invoke-direct {p1, p12, p0}, Lde/telekom/epub/ui/dialog/DialogFactory$DefaultKeyListener;-><init>(Landroid/content/DialogInterface$OnClickListener;Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    return-object v0
.end method

.method public static createViewerAdobeErrorDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;)Landroid/app/Dialog;
    .locals 14

    move-object v0, p0

    move-object/from16 v1, p3

    .line 1250
    sget-object v2, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_EXPIRED_USAGE_RIGHT:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ne v1, v2, :cond_0

    const v2, 0x7f0e01e8

    .line 1251
    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 1252
    invoke-virtual/range {p3 .. p3}, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->getDialogMessage()Ljava/lang/String;

    move-result-object v6

    const v7, 0x7f0e01e7

    .line 1253
    invoke-virtual {p0, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const v8, 0x7f0e01e6

    .line 1254
    invoke-virtual {p0, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x1

    move-object v13, v7

    move-object v7, v6

    move-object v6, v13

    goto :goto_1

    :cond_0
    const v2, 0x7f0e01be

    .line 1256
    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v6, 0x7f0e0180

    .line 1257
    invoke-virtual {p0, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 1258
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->isAdobeIdSet()Z

    move-result v7

    const-string v8, "${PRODUCT_NAME}"

    if-nez v7, :cond_1

    const v7, 0x7f0e01bc

    .line 1259
    invoke-virtual {p0, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 1260
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    move-object v8, v6

    const/4 v9, 0x0

    goto :goto_0

    :cond_1
    const v7, 0x7f0e01bd

    .line 1263
    invoke-virtual {p0, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 1264
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    move-object v8, v6

    const/4 v9, 0x1

    :goto_0
    move-object v6, v2

    move-object v2, v5

    :goto_1
    if-nez v2, :cond_2

    const v2, 0x7f0e01b6

    .line 1268
    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    :cond_2
    if-eqz v9, :cond_3

    .line 1271
    invoke-virtual/range {p3 .. p3}, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->getDrmWorkflowErrorString()Ljava/lang/String;

    move-result-object v9

    if-eqz v1, :cond_3

    if-eqz v9, :cond_3

    const v1, 0x7f0e01c2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v9, v4, v3

    .line 1273
    invoke-virtual {p0, v1, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    move-object v3, v1

    goto :goto_2

    :cond_3
    move-object v3, v5

    :goto_2
    const/4 v4, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x1

    const/4 v11, 0x0

    move-object v0, p0

    move-object v1, v2

    move-object v2, v7

    move-object v5, v6

    move-object v6, v8

    move-object v7, p1

    move-object/from16 v8, p2

    move-object/from16 v12, p2

    .line 1276
    invoke-static/range {v0 .. v12}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    return-object v0
.end method

.method public static createViewerErrorDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;
    .locals 11

    const v0, 0x7f0e01b6

    .line 1282
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v0, 0x7f0e0619

    .line 1283
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v0, 0x7f0e0181

    .line 1284
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    move-object v1, p0

    move-object v7, p1

    move-object v10, p1

    .line 1285
    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p0

    return-object p0
.end method

.method public static createViewerInfoDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;
    .locals 13

    const v0, 0x7f0e0608

    .line 1313
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 1315
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_CTM_DEVICE()Z

    move-result v0

    const/4 v12, 0x0

    if-nez v0, :cond_0

    invoke-static {}, Lde/telekom/epub/application/Globals;->noHomeButtonDevice()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1316
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->getConfigModelNameMarketing()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1319
    invoke-static {}, Lde/telekom/epub/application/Globals;->noHomeButtonDevice()Z

    move-result v1

    if-eqz v1, :cond_1

    const v0, 0x7f0e0607

    .line 1320
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const v1, 0x7f0e0606

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    .line 1322
    invoke-virtual {p0, v1, v3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1324
    :goto_0
    new-instance v1, Landroid/text/SpannableString;

    invoke-direct {v1, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_2
    move-object v1, v12

    :goto_1
    if-nez v1, :cond_3

    const v0, 0x7f0e0605

    const v1, 0x7f0e030b

    .line 1328
    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/utils/IconFontUtils;->createIconFontSpannableString(Landroid/content/Context;II)Landroid/text/SpannableString;

    move-result-object v0

    move-object v11, v0

    goto :goto_2

    :cond_3
    move-object v11, v1

    :goto_2
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    move-object v1, p0

    move-object v7, p1

    move-object v10, p2

    .line 1331
    invoke-static/range {v1 .. v11}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;Landroid/text/SpannableString;)Landroid/app/Dialog;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    const p2, 0x7f0e0604

    .line 1333
    invoke-virtual {p0, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 1334
    new-instance p2, Lde/telekom/epub/ui/dialog/DialogFactory$ReaderInfoDialogCheckboxListener;

    invoke-direct {p2, v12}, Lde/telekom/epub/ui/dialog/DialogFactory$ReaderInfoDialogCheckboxListener;-><init>(Lde/telekom/epub/ui/dialog/DialogFactory$1;)V

    invoke-virtual {p1, p0, p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->showCheckboxArea(Ljava/lang/String;Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-object p1
.end method

.method private static getCloseButtonText(Ljava/lang/Throwable;Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    const v0, 0x7f0e0182

    .line 1391
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 1392
    instance-of v1, p0, Lde/telekom/epub/business/exceptions/BackendFirstTimeUsageException;

    if-eqz v1, :cond_0

    const p0, 0x7f0e008f

    .line 1393
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 1394
    :cond_0
    instance-of p0, p0, Ljavax/net/ssl/SSLException;

    if-eqz p0, :cond_1

    const p0, 0x7f0e0180

    .line 1395
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    :cond_1
    :goto_0
    return-object v0
.end method

.method private static getErrorMessage(Ljava/lang/Throwable;Landroid/content/Context;)Ljava/lang/String;
    .locals 7

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 1403
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const-string/jumbo v1, "throwable.getMessage():%s\nthrowable.getCause():%s"

    invoke-static {p0, v1, v0}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1405
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;

    const v1, 0x7f0e020e

    const-string v4, "message=%s"

    if-eqz v0, :cond_1

    .line 1406
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 1407
    instance-of p0, p0, Ljava/net/SocketTimeoutException;

    if-eqz p0, :cond_0

    .line 1408
    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    :cond_0
    const p0, 0x7f0e01ea

    .line 1410
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1412
    :cond_1
    instance-of v0, p0, Ljava/lang/OutOfMemoryError;

    if-eqz v0, :cond_2

    const p0, 0x7f0e0203

    .line 1413
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1414
    :cond_2
    instance-of v0, p0, Landroid/content/ActivityNotFoundException;

    if-eqz v0, :cond_3

    const p0, 0x7f0e01db

    .line 1415
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1416
    :cond_3
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;

    if-eqz v0, :cond_6

    .line 1417
    check-cast p0, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;

    .line 1418
    invoke-virtual {p0}, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;->getDeliverableTitle()Ljava/lang/String;

    move-result-object v0

    .line 1419
    invoke-virtual {p0}, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;->isDictionaryDownload()Z

    move-result p0

    if-eqz p0, :cond_4

    const p0, 0x7f0e0200

    .line 1421
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    :cond_4
    if-nez v0, :cond_5

    const p0, 0x7f0e0201

    .line 1424
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    :cond_5
    const p0, 0x7f0e01ff

    new-array v1, v3, [Ljava/lang/Object;

    aput-object v0, v1, v2

    .line 1426
    invoke-virtual {p1, p0, v1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1429
    :cond_6
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/BackendNoSDCardException;

    if-eqz v0, :cond_7

    const p0, 0x7f0e01fe

    .line 1430
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1431
    :cond_7
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/network/HotSpotLoginNotSuccessfulException;

    const v5, 0x7f0e01f6

    const-string v6, "${PRODUCT_NAME}"

    if-eqz v0, :cond_8

    .line 1432
    invoke-virtual {p1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 1434
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object p1

    .line 1433
    invoke-virtual {p0, v6, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1435
    :cond_8
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/network/HotSpotNotAllowedException;

    if-eqz v0, :cond_9

    .line 1436
    invoke-virtual {p1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 1438
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object p1

    .line 1437
    invoke-virtual {p0, v6, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1439
    :cond_9
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/network/WifiIsOffException;

    if-eqz v0, :cond_a

    const p0, 0x7f0e01fc

    .line 1440
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1441
    :cond_a
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/network/NoWifiConnectionEstablishedException;

    const v5, 0x7f0e01fb

    if-eqz v0, :cond_b

    .line 1442
    invoke-virtual {p1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 1444
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object p1

    .line 1443
    invoke-virtual {p0, v6, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1445
    :cond_b
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/network/NoNewWifiCheckBecauseLastIsToShortAgo;

    if-eqz v0, :cond_c

    .line 1446
    invoke-virtual {p1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1447
    :cond_c
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/network/NoInternetConnectionException;

    if-eqz v0, :cond_e

    .line 1448
    check-cast p0, Lde/telekom/epub/business/exceptions/network/NoInternetConnectionException;

    .line 1449
    invoke-virtual {p0}, Lde/telekom/epub/business/exceptions/network/NoInternetConnectionException;->isTestOnlyBosh()Z

    move-result p0

    if-eqz p0, :cond_d

    const p0, 0x7f0e01f8

    .line 1450
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_d
    const p0, 0x7f0e01f9

    .line 1452
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 1455
    :goto_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object p1

    .line 1454
    invoke-virtual {p0, v6, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1456
    :cond_e
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    if-eqz v0, :cond_f

    const p0, 0x7f0e01f7

    .line 1457
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 1459
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object p1

    .line 1458
    invoke-virtual {p0, v6, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1460
    :cond_f
    instance-of v0, p0, Ljava/net/SocketException;

    if-eqz v0, :cond_10

    const p0, 0x7f0e020d

    .line 1461
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1462
    :cond_10
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/BackendServerException;

    if-eqz v0, :cond_12

    .line 1463
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_11

    const-string v0, "org.bouncycastle.jce.exception.ExtCertPathValidatorException"

    .line 1465
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_11

    const p0, 0x7f0e01c7

    .line 1466
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    :cond_11
    const p0, 0x7f0e01dd

    .line 1468
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1470
    :cond_12
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/BackendJsonException;

    if-eqz v0, :cond_14

    .line 1471
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    instance-of p0, p0, Ljava/lang/NullPointerException;

    if-eqz p0, :cond_13

    const p0, 0x7f0e0214

    .line 1472
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    :cond_13
    const p0, 0x7f0e0205

    .line 1474
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1476
    :cond_14
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/BackendResponseException;

    if-eqz v0, :cond_17

    .line 1477
    check-cast p0, Lde/telekom/epub/business/exceptions/BackendResponseException;

    .line 1478
    invoke-virtual {p0}, Lde/telekom/epub/business/exceptions/BackendResponseException;->getServiceName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_16

    const-string v1, "/downloadinfo"

    .line 1480
    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_15

    invoke-virtual {p0}, Lde/telekom/epub/business/exceptions/BackendResponseException;->getErrorCode()I

    move-result v1

    const/16 v5, -0x48

    if-ne v1, v5, :cond_15

    const p0, 0x7f0e020a

    .line 1481
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    new-array p1, v3, [Ljava/lang/Object;

    aput-object p0, p1, v2

    .line 1482
    invoke-static {v4, p1}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p0

    :cond_15
    const-string v1, "OAUTH"

    .line 1484
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    const p0, 0x7f0e020b

    .line 1485
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    new-array p1, v3, [Ljava/lang/Object;

    aput-object p0, p1, v2

    .line 1486
    invoke-static {v4, p1}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p0

    .line 1490
    :cond_16
    new-instance v1, Lde/telekom/epub/bosherrors/BOSHError;

    invoke-virtual {p0}, Lde/telekom/epub/business/exceptions/BackendResponseException;->getErrorCode()I

    move-result v5

    invoke-direct {v1, p1, v5, v0}, Lde/telekom/epub/bosherrors/BOSHError;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    .line 1491
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Lde/telekom/epub/bosherrors/BOSHError;->getCustomerText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " (BOSH #"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lde/telekom/epub/business/exceptions/BackendResponseException;->getErrorCode()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-array p1, v3, [Ljava/lang/Object;

    aput-object p0, p1, v2

    .line 1492
    invoke-static {v4, p1}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p0

    .line 1494
    :cond_17
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/BackendRefusedDeviceUserCombinationException;

    if-eqz v0, :cond_19

    .line 1495
    check-cast p0, Lde/telekom/epub/business/exceptions/BackendRefusedDeviceUserCombinationException;

    .line 1496
    invoke-virtual {p0}, Lde/telekom/epub/business/exceptions/BackendRefusedDeviceUserCombinationException;->isDeviceLimitExceeded()Z

    move-result p0

    if-eqz p0, :cond_18

    const p0, 0x7f0e01f4

    .line 1497
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 1498
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object p1

    .line 1497
    invoke-virtual {p0, v6, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    :cond_18
    const p0, 0x7f0e0207

    .line 1500
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 1502
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object p1

    .line 1501
    invoke-virtual {p0, v6, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1504
    :cond_19
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/BackendFailedAcsmFullfillmentException;

    if-eqz v0, :cond_1a

    .line 1505
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1506
    :cond_1a
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/BackendUpdateWrongMD5DownloadException;

    if-eqz v0, :cond_1b

    .line 1507
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object p0

    const v0, 0x7f0e0215

    .line 1508
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 1509
    invoke-virtual {p1, v6, p0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1510
    :cond_1b
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/BackendUpdateDownloadException;

    if-eqz v0, :cond_1d

    .line 1511
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    .line 1512
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/BackendHttpException;

    if-eqz v0, :cond_1c

    check-cast p0, Lde/telekom/epub/business/exceptions/BackendHttpException;

    .line 1513
    invoke-virtual {p0}, Lde/telekom/epub/business/exceptions/BackendHttpException;->getHttpErrorCode()I

    move-result p0

    const/16 v0, 0x194

    if-ne p0, v0, :cond_1c

    const p0, 0x7f0e01cc

    .line 1514
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1516
    :cond_1c
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object p0

    const v0, 0x7f0e0211

    .line 1517
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 1518
    invoke-virtual {p1, v6, p0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1520
    :cond_1d
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/BackendHandshakeReLoginException;

    if-eqz v0, :cond_1e

    const p0, 0x7f0e01d5

    .line 1521
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 1523
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringBrandName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "${BRAND_NAME}"

    .line 1522
    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1524
    :cond_1e
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/BackendFirstTimeUsageException;

    if-eqz v0, :cond_1f

    const v0, 0x7f0e01d9

    .line 1525
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 1526
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v6, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 1527
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " [r:"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    check-cast p0, Lde/telekom/epub/business/exceptions/BackendFirstTimeUsageException;

    invoke-virtual {p0}, Lde/telekom/epub/business/exceptions/BackendFirstTimeUsageException;->getRequestType()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "/e:"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lde/telekom/epub/business/exceptions/BackendFirstTimeUsageException;->getErrorType()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1528
    :cond_1f
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/BackendException;

    if-eqz v0, :cond_29

    .line 1529
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    .line 1530
    instance-of v0, p0, Ljavax/net/ssl/SSLProtocolException;

    if-eqz v0, :cond_20

    const p0, 0x7f0e01c9

    .line 1531
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1532
    :cond_20
    instance-of v0, p0, Ljava/net/SocketTimeoutException;

    if-eqz v0, :cond_21

    .line 1533
    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1534
    :cond_21
    instance-of v0, p0, Lorg/json/JSONException;

    if-eqz v0, :cond_22

    const p0, 0x7f0e01cf

    .line 1535
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1536
    :cond_22
    instance-of v0, p0, Ljava/io/IOException;

    if-eqz v0, :cond_23

    const p0, 0x7f0e01ce

    .line 1537
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1538
    :cond_23
    instance-of v0, p0, Ljava/net/MalformedURLException;

    if-eqz v0, :cond_24

    const p0, 0x7f0e01d0

    .line 1539
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 1540
    :cond_24
    instance-of v0, p0, Ljava/lang/IllegalStateException;

    if-eqz v0, :cond_25

    const p0, 0x7f0e01cd

    .line 1541
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 1542
    :cond_25
    instance-of v0, p0, Lde/telekom/epub/dom/RenderException;

    if-eqz v0, :cond_26

    const p0, 0x7f0e01d2

    .line 1543
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 1544
    :cond_26
    instance-of v0, p0, Ljava/io/UnsupportedEncodingException;

    if-eqz v0, :cond_27

    const p0, 0x7f0e01d3

    .line 1545
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 1546
    :cond_27
    instance-of p0, p0, Ljava/io/FileNotFoundException;

    if-eqz p0, :cond_28

    const p0, 0x7f0e01ca

    .line 1547
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_28
    const p0, 0x7f0e01d1

    .line 1549
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 1551
    :cond_29
    instance-of v0, p0, Ljavax/net/ssl/SSLException;

    if-eqz v0, :cond_2a

    .line 1552
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const v1, 0x7f0e05b5

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    check-cast p0, Ljavax/net/ssl/SSLException;

    .line 1553
    invoke-virtual {p0}, Ljavax/net/ssl/SSLException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_2a
    const p0, 0x7f0e0210

    .line 1555
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    :goto_1
    if-nez p0, :cond_2b

    const-string p0, ""

    :cond_2b
    new-array p1, v3, [Ljava/lang/Object;

    aput-object p0, p1, v2

    .line 1560
    invoke-static {v4, p1}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p0
.end method

.method private static getErrorTitle(Ljava/lang/Throwable;Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .line 1567
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;

    if-eqz v0, :cond_0

    const p0, 0x7f0e01e9

    .line 1568
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1569
    :cond_0
    instance-of v0, p0, Ljava/lang/OutOfMemoryError;

    if-eqz v0, :cond_1

    const p0, 0x7f0e0202

    .line 1570
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1571
    :cond_1
    instance-of v0, p0, Landroid/content/ActivityNotFoundException;

    if-eqz v0, :cond_2

    const p0, 0x7f0e01da

    .line 1572
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1573
    :cond_2
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;

    const v1, 0x7f0e01b6

    if-eqz v0, :cond_3

    .line 1574
    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1575
    :cond_3
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/BackendNoSDCardException;

    if-eqz v0, :cond_4

    const p0, 0x7f0e01fd

    .line 1576
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1577
    :cond_4
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    if-eqz v0, :cond_5

    .line 1578
    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1579
    :cond_5
    instance-of v0, p0, Ljava/net/SocketException;

    if-eqz v0, :cond_6

    const p0, 0x7f0e020c

    .line 1580
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1581
    :cond_6
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/BackendServerException;

    if-eqz v0, :cond_8

    .line 1582
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 1583
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    const-string v0, "org.bouncycastle.jce.exception.ExtCertPathValidatorException"

    .line 1584
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_7

    const p0, 0x7f0e01c6

    .line 1585
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    :cond_7
    const p0, 0x7f0e01dc

    .line 1587
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1589
    :cond_8
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/BackendJsonException;

    if-eqz v0, :cond_a

    .line 1590
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    instance-of p0, p0, Ljava/lang/NullPointerException;

    if-eqz p0, :cond_9

    const p0, 0x7f0e0213

    .line 1591
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    :cond_9
    const p0, 0x7f0e0204

    .line 1593
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1595
    :cond_a
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/BackendResponseException;

    if-eqz v0, :cond_e

    .line 1596
    check-cast p0, Lde/telekom/epub/business/exceptions/BackendResponseException;

    .line 1597
    invoke-virtual {p0}, Lde/telekom/epub/business/exceptions/BackendResponseException;->getServiceName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b

    const-string v2, "/downloadinfo"

    .line 1598
    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 1599
    invoke-virtual {p0}, Lde/telekom/epub/business/exceptions/BackendResponseException;->getErrorCode()I

    move-result p0

    const/16 v0, -0x48

    if-ne p0, v0, :cond_c

    .line 1600
    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_b
    if-eqz v0, :cond_c

    const-string p0, "OAUTH"

    .line 1602
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    .line 1603
    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_c
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_d

    .line 1605
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_19

    :cond_d
    const p0, 0x7f0e0208

    .line 1606
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1608
    :cond_e
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/BackendRefusedDeviceUserCombinationException;

    if-eqz v0, :cond_f

    .line 1609
    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1610
    :cond_f
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/BackendFailedAcsmFullfillmentException;

    if-eqz v0, :cond_10

    .line 1611
    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1612
    :cond_10
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/BackendUpdateWrongMD5DownloadException;

    if-eqz v0, :cond_11

    const p0, 0x7f0e0216

    .line 1613
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 1614
    :cond_11
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/BackendUpdateDownloadException;

    if-eqz v0, :cond_13

    .line 1615
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    .line 1616
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/BackendHttpException;

    if-eqz v0, :cond_12

    check-cast p0, Lde/telekom/epub/business/exceptions/BackendHttpException;

    .line 1617
    invoke-virtual {p0}, Lde/telekom/epub/business/exceptions/BackendHttpException;->getHttpErrorCode()I

    move-result p0

    const/16 v0, 0x194

    if-ne p0, v0, :cond_12

    const p0, 0x7f0e01cb

    .line 1618
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_12
    const p0, 0x7f0e0212

    .line 1620
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 1622
    :cond_13
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/BackendHandshakeReLoginException;

    if-eqz v0, :cond_14

    const p0, 0x7f0e01d6

    .line 1623
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 1624
    :cond_14
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/BackendFirstTimeUsageException;

    if-eqz v0, :cond_15

    .line 1625
    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 1626
    :cond_15
    instance-of v0, p0, Lde/telekom/epub/business/exceptions/BackendException;

    if-eqz v0, :cond_17

    .line 1627
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    .line 1628
    instance-of p0, p0, Ljavax/net/ssl/SSLProtocolException;

    if-eqz p0, :cond_16

    const p0, 0x7f0e01c8

    .line 1629
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_16
    const p0, 0x7f0e01c5

    .line 1631
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 1633
    :cond_17
    instance-of p0, p0, Ljavax/net/ssl/SSLException;

    if-eqz p0, :cond_18

    const p0, 0x7f0e0431

    .line 1634
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_18
    const p0, 0x7f0e020f

    .line 1636
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    :cond_19
    :goto_1
    if-nez p0, :cond_1a

    const-string p0, ""

    :cond_1a
    return-object p0
.end method
