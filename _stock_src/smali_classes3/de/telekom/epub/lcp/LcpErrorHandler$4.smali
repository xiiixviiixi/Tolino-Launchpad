.class Lde/telekom/epub/lcp/LcpErrorHandler$4;
.super Ljava/lang/Object;
.source "LcpErrorHandler.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/lcp/LcpErrorHandler;->handleExpiredError(Lde/telekom/epub/business/beans/BeanDeliverable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/lcp/LcpErrorHandler;


# direct methods
.method constructor <init>(Lde/telekom/epub/lcp/LcpErrorHandler;)V
    .locals 0

    .line 247
    iput-object p1, p0, Lde/telekom/epub/lcp/LcpErrorHandler$4;->this$0:Lde/telekom/epub/lcp/LcpErrorHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 250
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    .line 251
    iget-object p1, p0, Lde/telekom/epub/lcp/LcpErrorHandler$4;->this$0:Lde/telekom/epub/lcp/LcpErrorHandler;

    iget-object p1, p1, Lde/telekom/epub/lcp/LcpErrorHandler;->view:Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;

    invoke-interface {p1}, Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;->killActivity()V

    return-void
.end method
