.class Lde/telekom/epub/lcp/care/CareLoginDialog$3$1;
.super Ljava/lang/Object;
.source "CareLoginDialog.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/lcp/care/CareLoginDialog$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/lcp/care/CareLoginDialog$3;


# direct methods
.method constructor <init>(Lde/telekom/epub/lcp/care/CareLoginDialog$3;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lde/telekom/epub/lcp/care/CareLoginDialog$3$1;->this$1:Lde/telekom/epub/lcp/care/CareLoginDialog$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNetworkConnection()V
    .locals 3

    .line 88
    iget-object v0, p0, Lde/telekom/epub/lcp/care/CareLoginDialog$3$1;->this$1:Lde/telekom/epub/lcp/care/CareLoginDialog$3;

    iget-object v0, v0, Lde/telekom/epub/lcp/care/CareLoginDialog$3;->this$0:Lde/telekom/epub/lcp/care/CareLoginDialog;

    invoke-static {v0}, Lde/telekom/epub/lcp/care/CareLoginDialog;->access$300(Lde/telekom/epub/lcp/care/CareLoginDialog;)Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/lcp/care/CareLoginDialog$3$1;->this$1:Lde/telekom/epub/lcp/care/CareLoginDialog$3;

    iget-object v1, v1, Lde/telekom/epub/lcp/care/CareLoginDialog$3;->this$0:Lde/telekom/epub/lcp/care/CareLoginDialog;

    invoke-static {v1}, Lde/telekom/epub/lcp/care/CareLoginDialog;->access$200(Lde/telekom/epub/lcp/care/CareLoginDialog;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/lcp/care/CareLoginDialog$3$1;->this$1:Lde/telekom/epub/lcp/care/CareLoginDialog$3;

    iget-object v2, v2, Lde/telekom/epub/lcp/care/CareLoginDialog$3;->this$0:Lde/telekom/epub/lcp/care/CareLoginDialog;

    invoke-static {v2}, Lde/telekom/epub/lcp/care/CareLoginDialog;->access$000(Lde/telekom/epub/lcp/care/CareLoginDialog;)Landroid/widget/EditText;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->continueWithCredentials(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    iget-object v0, p0, Lde/telekom/epub/lcp/care/CareLoginDialog$3$1;->this$1:Lde/telekom/epub/lcp/care/CareLoginDialog$3;

    iget-object v0, v0, Lde/telekom/epub/lcp/care/CareLoginDialog$3;->this$0:Lde/telekom/epub/lcp/care/CareLoginDialog;

    invoke-virtual {v0}, Lde/telekom/epub/lcp/care/CareLoginDialog;->cancel()V

    return-void
.end method

.method public onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 1

    .line 94
    iget-object v0, p0, Lde/telekom/epub/lcp/care/CareLoginDialog$3$1;->this$1:Lde/telekom/epub/lcp/care/CareLoginDialog$3;

    iget-object v0, v0, Lde/telekom/epub/lcp/care/CareLoginDialog$3;->this$0:Lde/telekom/epub/lcp/care/CareLoginDialog;

    invoke-static {v0}, Lde/telekom/epub/lcp/care/CareLoginDialog;->access$100(Lde/telekom/epub/lcp/care/CareLoginDialog;)Landroid/app/Activity;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    return-void
.end method
