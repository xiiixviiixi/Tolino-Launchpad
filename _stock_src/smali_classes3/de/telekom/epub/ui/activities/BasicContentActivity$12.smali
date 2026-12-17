.class Lde/telekom/epub/ui/activities/BasicContentActivity$12;
.super Ljava/lang/Object;
.source "BasicContentActivity.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicContentActivity;->startLCPReturn(Lde/telekom/epub/business/beans/BeanDeliverable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

.field final synthetic val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    .line 1326
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$12;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$12;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public licenseUpdateFailed(Ljava/lang/String;)V
    .locals 4

    .line 1337
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$12;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$12;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    const v3, 0x7f0e05c8

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public licenseUpdateSuccessful(J)V
    .locals 2

    .line 1329
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$12;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    const p2, 0x7f0e05c9

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1330
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$12;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->deleteDeliverable(J)I

    .line 1331
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$12;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
