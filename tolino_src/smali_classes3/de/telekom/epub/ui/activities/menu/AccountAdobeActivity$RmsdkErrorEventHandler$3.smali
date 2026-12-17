.class Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$3;
.super Ljava/lang/Object;
.source "AccountAdobeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->onWorkflowError(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;

.field final synthetic val$acsmErrorType:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

.field final synthetic val$buttonText:Ljava/lang/String;

.field final synthetic val$message:Ljava/lang/String;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 139
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$3;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$3;->val$acsmErrorType:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$3;->val$title:Ljava/lang/String;

    iput-object p4, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$3;->val$message:Ljava/lang/String;

    iput-object p5, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$3;->val$buttonText:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 144
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$3;->val$acsmErrorType:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    invoke-virtual {v0}, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->getDrmWorkflowErrorString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 146
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$3;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    const v2, 0x7f0e01c2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    invoke-virtual {v1, v2, v3}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 148
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$3;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$3;->val$title:Ljava/lang/String;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$3;->val$message:Ljava/lang/String;

    const/4 v5, 0x0

    iget-object v6, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$3;->val$buttonText:Ljava/lang/String;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v4, v0

    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    if-eqz v0, :cond_1

    .line 152
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$3;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f050047

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    .line 153
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$3;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-virtual {v2}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0602d9

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    .line 155
    invoke-virtual {v1, v0, v2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setSubmessageColorAndSize(II)V

    .line 157
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$3;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    .line 158
    invoke-virtual {v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->show()V

    :cond_2
    return-void
.end method
