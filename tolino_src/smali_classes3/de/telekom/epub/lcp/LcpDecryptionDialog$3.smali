.class Lde/telekom/epub/lcp/LcpDecryptionDialog$3;
.super Ljava/lang/Object;
.source "LcpDecryptionDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/lcp/LcpDecryptionDialog;->initViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/lcp/LcpDecryptionDialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/lcp/LcpDecryptionDialog;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lde/telekom/epub/lcp/LcpDecryptionDialog$3;->this$0:Lde/telekom/epub/lcp/LcpDecryptionDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 64
    iget-object p1, p0, Lde/telekom/epub/lcp/LcpDecryptionDialog$3;->this$0:Lde/telekom/epub/lcp/LcpDecryptionDialog;

    invoke-static {p1}, Lde/telekom/epub/lcp/LcpDecryptionDialog;->access$200(Lde/telekom/epub/lcp/LcpDecryptionDialog;)Lde/telekom/epub/lcp/LcpDecryptionHandler;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/lcp/LcpDecryptionDialog$3;->this$0:Lde/telekom/epub/lcp/LcpDecryptionDialog;

    invoke-interface {p1, v0}, Lde/telekom/epub/lcp/LcpDecryptionHandler;->onDecryptionFailure(Lde/telekom/epub/lcp/LcpDecryptionDialog;)V

    return-void
.end method
