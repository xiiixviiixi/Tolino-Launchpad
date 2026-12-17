.class Lde/telekom/epub/lcp/LcpDecryptionDialog$2;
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

    .line 54
    iput-object p1, p0, Lde/telekom/epub/lcp/LcpDecryptionDialog$2;->this$0:Lde/telekom/epub/lcp/LcpDecryptionDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 57
    iget-object p1, p0, Lde/telekom/epub/lcp/LcpDecryptionDialog$2;->this$0:Lde/telekom/epub/lcp/LcpDecryptionDialog;

    invoke-static {p1}, Lde/telekom/epub/lcp/LcpDecryptionDialog;->access$200(Lde/telekom/epub/lcp/LcpDecryptionDialog;)Lde/telekom/epub/lcp/LcpDecryptionHandler;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/lcp/LcpDecryptionDialog$2;->this$0:Lde/telekom/epub/lcp/LcpDecryptionDialog;

    invoke-static {v0}, Lde/telekom/epub/lcp/LcpDecryptionDialog;->access$100(Lde/telekom/epub/lcp/LcpDecryptionDialog;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Lde/telekom/epub/lcp/LcpDecryptionHandler;->onDecryptionDataEntered(Lde/telekom/epub/lcp/LcpDecryptionDialog;Ljava/lang/String;)V

    return-void
.end method
