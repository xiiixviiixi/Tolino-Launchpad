.class Lde/telekom/epub/lcp/LcpErrorHandler$2;
.super Ljava/lang/Object;
.source "LcpErrorHandler.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/lcp/LcpErrorHandler;->handleError(Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;Lde/telekom/epub/business/beans/BeanDeliverable;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/lcp/LcpErrorHandler;

.field final synthetic val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field final synthetic val$finalShouldDelete:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/lcp/LcpErrorHandler;ZLde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    .line 190
    iput-object p1, p0, Lde/telekom/epub/lcp/LcpErrorHandler$2;->this$0:Lde/telekom/epub/lcp/LcpErrorHandler;

    iput-boolean p2, p0, Lde/telekom/epub/lcp/LcpErrorHandler$2;->val$finalShouldDelete:Z

    iput-object p3, p0, Lde/telekom/epub/lcp/LcpErrorHandler$2;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 194
    iget-boolean p1, p0, Lde/telekom/epub/lcp/LcpErrorHandler$2;->val$finalShouldDelete:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lde/telekom/epub/lcp/LcpErrorHandler$2;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz p1, :cond_0

    .line 195
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object p1

    .line 196
    new-instance p2, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;

    iget-object v0, p0, Lde/telekom/epub/lcp/LcpErrorHandler$2;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const/4 v1, 0x1

    invoke-direct {p2, v0, v1}, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;Z)V

    .line 198
    :try_start_0
    invoke-virtual {p2}, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;->execute()V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    const-string v0, "LcpErrorHandler"

    const-string v1, "Deletion of deliverable failed"

    .line 200
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 201
    invoke-virtual {p2}, Lde/telekom/epub/business/exceptions/BackendException;->printStackTrace()V

    .line 203
    :goto_0
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    .line 207
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/lcp/LcpErrorHandler$2;->this$0:Lde/telekom/epub/lcp/LcpErrorHandler;

    iget-object p1, p1, Lde/telekom/epub/lcp/LcpErrorHandler;->view:Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;

    invoke-interface {p1}, Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;->killActivity()V

    return-void
.end method
