.class Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$1;
.super Ljava/lang/Object;
.source "OpenReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->onCallFinished(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

.field final synthetic val$result:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;Ljava/lang/Object;)V
    .locals 0

    .line 140
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$1;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$1;->val$result:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 144
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$1;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->access$002(Lde/telekom/epub/ui/activities/OpenReaderActivity;Lde/telekom/epub/business/CommandCallBean;)Lde/telekom/epub/business/CommandCallBean;

    .line 145
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$1;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    .line 146
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$1;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->access$100(Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 147
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$1;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->access$100(Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->dismiss()V

    goto :goto_0

    .line 149
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$1;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->hideProgressDialog()V

    .line 151
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$1;->val$result:Ljava/lang/Object;

    instance-of v1, v0, Ljava/lang/Boolean;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 152
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$1;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$1;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->access$200(Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    invoke-static {v0, v1, v2, v2}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->access$300(Lde/telekom/epub/ui/activities/OpenReaderActivity;Lde/telekom/epub/business/beans/BeanDeliverable;ZZ)V

    goto :goto_1

    .line 153
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$1;->val$result:Ljava/lang/Object;

    instance-of v0, v0, Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_2

    .line 154
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$1;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$1;->val$result:Ljava/lang/Object;

    check-cast v1, Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {v0, v1, v2, v2}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->access$300(Lde/telekom/epub/ui/activities/OpenReaderActivity;Lde/telekom/epub/business/beans/BeanDeliverable;ZZ)V

    goto :goto_1

    .line 156
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$1;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->finish()V

    :cond_3
    :goto_1
    return-void
.end method
