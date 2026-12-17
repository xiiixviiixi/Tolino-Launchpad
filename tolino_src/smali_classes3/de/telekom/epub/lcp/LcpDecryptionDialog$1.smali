.class Lde/telekom/epub/lcp/LcpDecryptionDialog$1;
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

    .line 47
    iput-object p1, p0, Lde/telekom/epub/lcp/LcpDecryptionDialog$1;->this$0:Lde/telekom/epub/lcp/LcpDecryptionDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 50
    iget-object p1, p0, Lde/telekom/epub/lcp/LcpDecryptionDialog$1;->this$0:Lde/telekom/epub/lcp/LcpDecryptionDialog;

    invoke-static {p1}, Lde/telekom/epub/lcp/LcpDecryptionDialog;->access$000(Lde/telekom/epub/lcp/LcpDecryptionDialog;)Landroid/widget/TextView;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method
