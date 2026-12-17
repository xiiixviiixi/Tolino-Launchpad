.class public Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "AccountAdobeActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private actionChangeAccount:Z

.field private actionEnterAccount:Z

.field private activateArea:Landroid/widget/LinearLayout;

.field private activateDrmButton:Landroid/widget/Button;

.field private deactivateArea:Landroid/widget/LinearLayout;

.field private drmDescriptionText:Landroid/widget/TextView;

.field private drmId:Landroid/widget/TextView;

.field private drmIdEditText:Landroid/widget/EditText;

.field private drmPasswordEditText:Landroid/widget/EditText;

.field private eventHandler:Lde/telekom/epub/dom/rmsdk/RMEventHandler;

.field private footerArea:Landroid/widget/LinearLayout;

.field private initialEnteredAdobeId:Ljava/lang/String;

.field private isActivating:Z

.field private pkDeliverable:J

.field private rmsdkWorkflowListener:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 193
    const-class v0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 203
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->isActivating:Z

    .line 205
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->actionChangeAccount:Z

    .line 206
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->actionEnterAccount:Z

    const/4 v0, 0x0

    .line 207
    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->initialEnteredAdobeId:Ljava/lang/String;

    const-wide/16 v0, -0x1

    .line 208
    iput-wide v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->pkDeliverable:J

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 38
    sget-object v0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Z
    .locals 0

    .line 38
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->actionEnterAccount:Z

    return p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Landroid/widget/TextView;
    .locals 0

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->drmId:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->activateArea:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->deactivateArea:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->footerArea:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$1400(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Landroid/widget/EditText;
    .locals 0

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->drmIdEditText:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$1500(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Landroid/widget/EditText;
    .locals 0

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->drmPasswordEditText:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->activateDrm()V

    return-void
.end method

.method static synthetic access$1700(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->deactivateDrm()V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Z
    .locals 0

    .line 38
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->actionChangeAccount:Z

    return p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Ljava/lang/String;
    .locals 0

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->initialEnteredAdobeId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$302(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 38
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->initialEnteredAdobeId:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)J
    .locals 2

    .line 38
    iget-wide v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->pkDeliverable:J

    return-wide v0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->checkAdobeId()V

    return-void
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->deleteUserInputFields()V

    return-void
.end method

.method static synthetic access$702(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;Z)Z
    .locals 0

    .line 38
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->isActivating:Z

    return p1
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Landroid/widget/Button;
    .locals 0

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->activateDrmButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Landroid/widget/TextView;
    .locals 0

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->drmDescriptionText:Landroid/widget/TextView;

    return-object p0
.end method

.method private activateDrm()V
    .locals 11

    .line 214
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->drmIdEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 215
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->drmPasswordEditText:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 217
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_3

    .line 218
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->activateDrmButton:Landroid/widget/Button;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setEnabled(Z)V

    .line 221
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getActivationUsernames()[Ljava/lang/String;

    move-result-object v2

    .line 222
    array-length v4, v2

    const/4 v5, 0x0

    :goto_0
    const/4 v6, 0x1

    if-ge v5, v4, :cond_1

    aget-object v7, v2, v5

    .line 223
    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "["

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "]"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_1
    if-nez v2, :cond_2

    .line 229
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->deactivateApp()V

    .line 231
    :cond_2
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->rmsdkWorkflowListener:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;

    invoke-virtual {v2}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->reset()V

    .line 232
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->rmsdkWorkflowListener:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;

    invoke-virtual {v2, v6}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->setActivation(Z)V

    .line 233
    iget-boolean v2, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->isActivating:Z

    if-nez v2, :cond_4

    .line 234
    invoke-virtual {p0, v6, v3}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->showProgressDialog(ZZ)V

    .line 235
    iput-boolean v6, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->isActivating:Z

    .line 236
    new-instance v2, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$2;

    new-instance v3, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;

    invoke-direct {v3, p0, v0, v1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;-><init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v2, p0, v3}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$2;-><init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;Ljava/lang/Runnable;)V

    .line 281
    invoke-virtual {v2}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$2;->start()V

    goto :goto_2

    :cond_3
    const v0, 0x7f0e01b6

    .line 284
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v0, 0x7f0e0456

    .line 285
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const v0, 0x7f0e0457

    .line 287
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v1, p0

    .line 286
    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 289
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_4

    .line 290
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_4
    :goto_2
    return-void
.end method

.method private checkAdobeId()V
    .locals 4

    .line 298
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->getAdobeId()Ljava/lang/String;

    move-result-object v0

    .line 299
    const-class v1, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "adobeId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 300
    new-instance v1, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$3;

    invoke-direct {v1, p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$3;-><init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private deactivateDrm()V
    .locals 2

    .line 333
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->rmsdkWorkflowListener:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->reset()V

    .line 334
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->rmsdkWorkflowListener:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->setActivation(Z)V

    const/4 v0, 0x1

    .line 335
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->showProgressDialog(ZZ)V

    .line 336
    new-instance v0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$5;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$4;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$4;-><init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)V

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$5;-><init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;Ljava/lang/Runnable;)V

    .line 346
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$5;->start()V

    return-void
.end method

.method private deleteUserInputFields()V
    .locals 1

    .line 351
    new-instance v0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$6;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$6;-><init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private handleIntent(Landroid/content/Intent;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    .line 376
    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "de.telekom.epub.intent.ACTION_ADOBE_ID_ENTER"

    .line 377
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 378
    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->actionEnterAccount:Z

    goto :goto_0

    :cond_1
    const-string v1, "de.telekom.epub.intent.ACTION_ADOBE_ID_CHANGE_ACCOUNT"

    .line 379
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 380
    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->actionChangeAccount:Z

    :cond_2
    :goto_0
    const-string v0, "com.telekom.epub.application.EXTRA_PK_DELIVERABLE"

    .line 382
    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-wide/16 v1, -0x1

    .line 383
    invoke-virtual {p1, v0, v1, v2}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->pkDeliverable:J

    :cond_3
    return-void
.end method

.method private initCommenViews()V
    .locals 4

    const v0, 0x7f0800b9

    .line 389
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0e0461

    .line 390
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    const v0, 0x7f0800ba

    .line 392
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 393
    new-instance v1, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$7;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$7;-><init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f060108

    .line 400
    invoke-static {p0, v0, v1}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    const v0, 0x7f08003c

    .line 402
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->drmIdEditText:Landroid/widget/EditText;

    const v0, 0x7f08003a

    .line 403
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->drmPasswordEditText:Landroid/widget/EditText;

    const v0, 0x7f080034

    .line 405
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->activateDrmButton:Landroid/widget/Button;

    .line 406
    new-instance v1, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$8;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$8;-><init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 428
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->drmPasswordEditText:Landroid/widget/EditText;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$9;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$9;-><init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 439
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->drmPasswordEditText:Landroid/widget/EditText;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$10;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$10;-><init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const v0, 0x7f080036

    .line 449
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 450
    new-instance v1, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$11;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$11;-><init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080037

    .line 458
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->drmDescriptionText:Landroid/widget/TextView;

    const v0, 0x7f080039

    .line 460
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    .line 462
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const v2, 0x7f0e045e

    .line 460
    invoke-virtual {p0, v2, v1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f080038

    .line 464
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->footerArea:Landroid/widget/LinearLayout;

    .line 466
    new-instance v1, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$12;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$12;-><init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080033

    .line 475
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->activateArea:Landroid/widget/LinearLayout;

    const v0, 0x7f080035

    .line 476
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->deactivateArea:Landroid/widget/LinearLayout;

    const v0, 0x7f08003b

    .line 477
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->drmId:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f080032

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 486
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 487
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->showStatusBarNonFullscreen()V

    const p1, 0x7f0b001c

    .line 488
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->setContentView(I)V

    .line 489
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->handleIntent(Landroid/content/Intent;)V

    .line 490
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->initCommenViews()V

    .line 492
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getRMEventHandler()Lde/telekom/epub/dom/rmsdk/RMEventHandler;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->eventHandler:Lde/telekom/epub/dom/rmsdk/RMEventHandler;

    .line 493
    new-instance p1, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;-><init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;)V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->rmsdkWorkflowListener:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;

    .line 495
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->checkAdobeId()V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 504
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->eventHandler:Lde/telekom/epub/dom/rmsdk/RMEventHandler;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->rmsdkWorkflowListener:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;

    invoke-virtual {v0, v1}, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->removeDRMWorkflowListener(Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDRMWorkflowListener;)V

    .line 505
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onPause()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 523
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    .line 524
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->checkAdobeId()V

    .line 525
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->eventHandler:Lde/telekom/epub/dom/rmsdk/RMEventHandler;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->rmsdkWorkflowListener:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;

    invoke-virtual {v0, v1}, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->addDRMWorkflowListener(Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDRMWorkflowListener;)V

    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 0

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 0

    .line 543
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->activateDrm()V

    return-void
.end method
