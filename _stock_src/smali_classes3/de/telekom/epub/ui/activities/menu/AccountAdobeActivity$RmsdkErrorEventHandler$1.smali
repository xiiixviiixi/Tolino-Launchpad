.class Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$1;
.super Ljava/lang/Object;
.source "AccountAdobeActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->onWorkflowDone(Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 60
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 61
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$100(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$200(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 62
    :cond_0
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->isAdobeIdSet()Z

    move-result p1

    .line 63
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    .line 64
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$100(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Z

    move-result v0

    if-eqz v0, :cond_1

    if-nez p1, :cond_2

    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    .line 65
    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$200(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Z

    move-result v0

    if-eqz v0, :cond_4

    if-eqz p1, :cond_4

    invoke-static {}, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->getAdobeId()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    .line 66
    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$300(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Ljava/lang/String;

    move-result-object v0

    .line 65
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 67
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    const/4 v0, -0x1

    invoke-virtual {p1, v0, p2}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->setResult(ILandroid/content/Intent;)V

    .line 68
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$400(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)J

    move-result-wide p1

    const-wide/16 v0, -0x1

    cmp-long v2, p1, v0

    if-eqz v2, :cond_3

    .line 69
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$400(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)J

    move-result-wide p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {p1, p2, v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startOpenReaderActivity(JLandroid/content/Context;)V

    .line 72
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->finish()V

    goto :goto_0

    .line 74
    :cond_4
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$RmsdkErrorEventHandler;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p2}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->setResult(ILandroid/content/Intent;)V

    :cond_5
    :goto_0
    return-void
.end method
