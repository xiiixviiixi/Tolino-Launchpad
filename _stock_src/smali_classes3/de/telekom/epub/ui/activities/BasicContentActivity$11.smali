.class Lde/telekom/epub/ui/activities/BasicContentActivity$11;
.super Ljava/lang/Object;
.source "BasicContentActivity.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicContentActivity;->startLCPRenew(Lde/telekom/epub/business/beans/BeanDeliverable;)V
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

    .line 1294
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$11;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$11;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public licenseUpdateFailed(Ljava/lang/String;)V
    .locals 4

    .line 1306
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$11;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$11;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    const v3, 0x7f0e05c6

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
    .locals 3

    .line 1297
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$11;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    const v1, 0x7f0e05c7

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1298
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$11;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->setLoanExpirationDate(J)V

    .line 1299
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$11;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {p1}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->contentValuesFor(Lde/telekom/epub/business/beans/BeanDeliverable;)Landroid/content/ContentValues;

    move-result-object p1

    .line 1300
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p2

    invoke-virtual {p2, p1}, Lde/telekom/epub/persistence/db/DbHelper;->writeDeliverable(Landroid/content/ContentValues;)J

    .line 1301
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$11;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
