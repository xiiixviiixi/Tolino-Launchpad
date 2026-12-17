.class Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;
.super Ljava/lang/Object;
.source "OpenExternalFileActivity.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessBaseListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/OpenExternalFileActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EdataAddListener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lde/telekom/epub/business/listener/BusinessBaseListener<",
        "Lde/telekom/epub/business/beans/BeanDeliverable;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;)V
    .locals 0

    .line 493
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;Lde/telekom/epub/ui/activities/OpenExternalFileActivity$1;)V
    .locals 0

    .line 493
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;)V

    return-void
.end method


# virtual methods
.method public onCallCanceled()V
    .locals 0

    return-void
.end method

.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 503
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 504
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener$1;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFinished(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 3

    if-eqz p1, :cond_1

    .line 517
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v0

    .line 518
    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->access$1600(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;)Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->access$1600(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;)Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;->isValide()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->access$1600(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;)Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;

    move-result-object p1

    iget-boolean p1, p1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;->updateHiddenDeliverableOnly:Z

    if-nez p1, :cond_0

    .line 519
    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->access$1600(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;)Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;

    move-result-object p1

    iget-object p1, p1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;->purchaseURL:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lde/telekom/epub/business/DataFacade;->saveExtractPurchaseUrl(JLjava/lang/String;)V

    .line 521
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    new-instance v2, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener$2;

    invoke-direct {v2, p0, v0, v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener$2;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;J)V

    invoke-virtual {p1, v2}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 530
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    new-instance v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener$3;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method

.method public bridge synthetic onCallFinished(Ljava/lang/Object;)V
    .locals 0

    .line 493
    check-cast p1, Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;->onCallFinished(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method
