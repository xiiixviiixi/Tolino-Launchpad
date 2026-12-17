.class Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;
.super Ljava/lang/Object;
.source "AccountAdobeActivity.java"

# interfaces
.implements Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDRMWorkflowListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RmsdkErrorEventHandler"
.end annotation


# instance fields
.field private activation:Z

.field private gotError:Z

.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x1

    .line 42
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->activation:Z

    const/4 p1, 0x0

    .line 43
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->gotError:Z

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;-><init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)V

    return-void
.end method


# virtual methods
.method public onWorkflowDocumentWritten(Ljava/lang/String;)V
    .locals 3

    .line 48
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onWorkflowDocumentWritten, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onWorkflowDone(Ljava/lang/String;Z)V
    .locals 3

    .line 54
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onWorkflowDone, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->activation:Z

    if-eqz v0, :cond_0

    if-eqz p2, :cond_0

    const-string p2, "DW_ACTIVATE"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->gotError:Z

    if-nez p1, :cond_0

    .line 56
    new-instance p1, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$1;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$1;-><init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;)V

    .line 79
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    new-instance v0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$2;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$2;-><init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;Landroid/content/DialogInterface$OnClickListener;)V

    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 95
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$500(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)V

    :cond_0
    return-void
.end method

.method public onWorkflowError(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    const/4 p1, 0x1

    .line 102
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->gotError:Z

    .line 103
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->hideProgressDialog()V

    .line 107
    invoke-static {p2}, Lde/telekom/epub/utils/UtilsAcsmErrors;->detectAcsmError(Ljava/lang/String;)Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    move-result-object v2

    .line 108
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->activation:Z

    const v0, 0x7f0e01af

    const-string v1, "${PRODUCT_NAME}"

    if-eqz p1, :cond_3

    const-string p1, "E_AUTH_FAILED"

    .line 109
    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 110
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    const p2, 0x7f0e01b6

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 111
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    const v0, 0x7f0e0455

    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 112
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    const v1, 0x7f0e0457

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 113
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$600(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)V

    goto :goto_0

    .line 115
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    const v3, 0x7f0e0458

    invoke-virtual {p1, v3}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 116
    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-virtual {v3, v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v3, "E_ACT_TOO_MANY_ACTIVATIONS"

    .line 117
    invoke-virtual {p2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 118
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    const v1, 0x7f0e0454

    invoke-virtual {p2, v1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 119
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$600(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)V

    goto :goto_0

    .line 120
    :cond_1
    sget-object p2, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_NETWORK_CONNECTION:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    if-ne v2, p2, :cond_2

    .line 121
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    const v3, 0x7f0e0451

    invoke-virtual {p2, v3}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 123
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object v3

    .line 122
    invoke-virtual {p2, v1, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 125
    :cond_2
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    const v3, 0x7f0e0450

    invoke-virtual {p2, v3}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 127
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object v3

    .line 126
    invoke-virtual {p2, v1, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    .line 128
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$600(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)V

    goto :goto_0

    .line 132
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    const p2, 0x7f0e045a

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 133
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    const v3, 0x7f0e0453

    invoke-virtual {p2, v3}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 135
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object v3

    .line 134
    invoke-virtual {p2, v1, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    .line 136
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_0
    move-object v3, p1

    move-object v4, p2

    move-object v5, v0

    .line 139
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    new-instance p2, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$3;

    move-object v0, p2

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$3;-><init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onWorkflowFollowUpURL(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 167
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$000()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onWorkflowFollowUpUrl, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onWorkflowProgress(Ljava/lang/String;Ljava/lang/String;D)V
    .locals 0

    .line 174
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$000()Ljava/lang/String;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "onWorkflowProgress, "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public reset()V
    .locals 1

    const/4 v0, 0x0

    .line 180
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->gotError:Z

    return-void
.end method

.method public setActivation(Z)V
    .locals 0

    .line 189
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->activation:Z

    return-void
.end method
