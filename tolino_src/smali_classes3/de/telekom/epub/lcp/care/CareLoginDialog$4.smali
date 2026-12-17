.class Lde/telekom/epub/lcp/care/CareLoginDialog$4;
.super Ljava/lang/Object;
.source "CareLoginDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/lcp/care/CareLoginDialog;->getInputFieldClickListenerWithErrorHandling()Landroid/view/View$OnClickListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/lcp/care/CareLoginDialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/lcp/care/CareLoginDialog;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lde/telekom/epub/lcp/care/CareLoginDialog$4;->this$0:Lde/telekom/epub/lcp/care/CareLoginDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 106
    iget-object p1, p0, Lde/telekom/epub/lcp/care/CareLoginDialog$4;->this$0:Lde/telekom/epub/lcp/care/CareLoginDialog;

    invoke-static {p1}, Lde/telekom/epub/lcp/care/CareLoginDialog;->access$400(Lde/telekom/epub/lcp/care/CareLoginDialog;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/TextView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    .line 107
    iget-object p1, p0, Lde/telekom/epub/lcp/care/CareLoginDialog$4;->this$0:Lde/telekom/epub/lcp/care/CareLoginDialog;

    invoke-static {p1}, Lde/telekom/epub/lcp/care/CareLoginDialog;->access$400(Lde/telekom/epub/lcp/care/CareLoginDialog;)Landroid/widget/TextView;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_0
    return-void
.end method
