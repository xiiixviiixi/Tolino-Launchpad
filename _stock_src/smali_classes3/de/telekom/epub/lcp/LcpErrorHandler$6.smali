.class Lde/telekom/epub/lcp/LcpErrorHandler$6;
.super Ljava/lang/Object;
.source "LcpErrorHandler.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/lcp/LcpErrorHandler;->handleIsExpiredError(Lde/telekom/epub/business/beans/BeanDeliverable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/lcp/LcpErrorHandler;

.field final synthetic val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;


# direct methods
.method constructor <init>(Lde/telekom/epub/lcp/LcpErrorHandler;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    .line 331
    iput-object p1, p0, Lde/telekom/epub/lcp/LcpErrorHandler$6;->this$0:Lde/telekom/epub/lcp/LcpErrorHandler;

    iput-object p2, p0, Lde/telekom/epub/lcp/LcpErrorHandler$6;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 335
    iget-object p2, p0, Lde/telekom/epub/lcp/LcpErrorHandler$6;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz p2, :cond_0

    .line 336
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object p2

    .line 337
    new-instance v0, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;

    iget-object v1, p0, Lde/telekom/epub/lcp/LcpErrorHandler$6;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;Z)V

    .line 339
    :try_start_0
    invoke-virtual {v0}, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;->execute()V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "LcpErrorHandler"

    const-string v2, "Deletion of deliverable failed"

    .line 341
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 342
    invoke-virtual {v0}, Lde/telekom/epub/business/exceptions/BackendException;->printStackTrace()V

    .line 344
    :goto_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 346
    :cond_0
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    .line 347
    iget-object p1, p0, Lde/telekom/epub/lcp/LcpErrorHandler$6;->this$0:Lde/telekom/epub/lcp/LcpErrorHandler;

    iget-object p1, p1, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    iget-object p2, p0, Lde/telekom/epub/lcp/LcpErrorHandler$6;->this$0:Lde/telekom/epub/lcp/LcpErrorHandler;

    iget-object p2, p2, Lde/telekom/epub/lcp/LcpErrorHandler;->context:Landroid/content/Context;

    check-cast p2, Landroid/app/Activity;

    invoke-virtual {p2}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
