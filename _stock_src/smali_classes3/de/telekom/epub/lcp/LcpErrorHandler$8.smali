.class final Lde/telekom/epub/lcp/LcpErrorHandler$8;
.super Ljava/lang/Object;
.source "LcpErrorHandler.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/lcp/LcpErrorHandler;->getLcplRevokedDialog(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;


# direct methods
.method constructor <init>(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/content/Context;)V
    .locals 0

    .line 393
    iput-object p1, p0, Lde/telekom/epub/lcp/LcpErrorHandler$8;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iput-object p2, p0, Lde/telekom/epub/lcp/LcpErrorHandler$8;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 397
    iget-object p2, p0, Lde/telekom/epub/lcp/LcpErrorHandler$8;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz p2, :cond_0

    .line 398
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object p2

    .line 399
    new-instance v0, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;

    iget-object v1, p0, Lde/telekom/epub/lcp/LcpErrorHandler$8;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;Z)V

    .line 401
    :try_start_0
    invoke-virtual {v0}, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;->execute()V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "LcpErrorHandler"

    const-string v2, "Deletion of deliverable failed"

    .line 403
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 404
    invoke-virtual {v0}, Lde/telekom/epub/business/exceptions/BackendException;->printStackTrace()V

    .line 406
    :goto_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 408
    :cond_0
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    .line 409
    iget-object p1, p0, Lde/telekom/epub/lcp/LcpErrorHandler$8;->val$context:Landroid/content/Context;

    move-object p2, p1

    check-cast p2, Landroid/app/Activity;

    invoke-virtual {p2}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
