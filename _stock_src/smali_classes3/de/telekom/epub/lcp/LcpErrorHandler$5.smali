.class Lde/telekom/epub/lcp/LcpErrorHandler$5;
.super Ljava/lang/Object;
.source "LcpErrorHandler.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/lcp/LcpErrorHandler;->handleNotStartedYetError()V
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

    .line 315
    iput-object p1, p0, Lde/telekom/epub/lcp/LcpErrorHandler$5;->this$0:Lde/telekom/epub/lcp/LcpErrorHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 318
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    return-void
.end method
