.class Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1$1;
.super Ljava/lang/Object;
.source "HardcoverLoginDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;

.field final synthetic val$ferror:Ljava/lang/String;

.field final synthetic val$fme:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 102
    iput-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1$1;->this$2:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;

    iput-object p2, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1$1;->val$fme:Lorg/json/JSONObject;

    iput-object p3, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1$1;->val$ferror:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 105
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1$1;->this$2:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;

    iget-object v0, v0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;->this$1:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;

    iget-object v0, v0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->busy:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->access$102(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;Z)Z

    .line 106
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1$1;->this$2:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;

    iget-object v0, v0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;->this$1:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;

    iget-object v0, v0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;

    # getter for: Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->access$300(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_d1

    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1$1;->this$2:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;

    iget-object v0, v0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;->this$1:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;

    iget-object v0, v0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;

    # getter for: Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->activity:Landroid/app/Activity;
    invoke-static {v0}, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->access$200(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_28

    goto/16 :goto_d1

    .line 107
    :cond_28
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1$1;->this$2:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;

    iget-object v0, v0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;->this$1:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;

    iget-object v0, v0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;->val$submit:Landroid/widget/TextView;

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lde/telekom/epub/ui/hardcover/HardcoverUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 108
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1$1;->val$fme:Lorg/json/JSONObject;

    if-eqz v0, :cond_97

    const-string v3, "id"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_97

    .line 109
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1$1;->this$2:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;

    iget-object v0, v0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;->this$1:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;

    iget-object v0, v0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;

    # getter for: Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->activity:Landroid/app/Activity;
    invoke-static {v0}, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->access$200(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;)Landroid/app/Activity;

    move-result-object v0

    iget-object v4, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1$1;->this$2:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;

    iget-object v4, v4, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;->val$token:Ljava/lang/String;

    iget-object v5, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1$1;->val$fme:Lorg/json/JSONObject;

    .line 110
    invoke-virtual {v5, v3, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1$1;->val$fme:Lorg/json/JSONObject;

    .line 111
    const-string v5, "username"

    const-string v6, ""

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v5, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1$1;->val$fme:Lorg/json/JSONObject;

    .line 112
    const-string v6, "account_privacy_setting_id"

    invoke-virtual {v5, v6, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    .line 109
    invoke-static {v0, v4, v1, v3, v5}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->saveLogin(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 113
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1$1;->this$2:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;

    iget-object v0, v0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;->this$1:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;

    iget-object v0, v0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;

    # setter for: Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->done:Z
    invoke-static {v0, v2}, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->access$402(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;Z)Z

    .line 114
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1$1;->this$2:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;

    iget-object v0, v0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;->this$1:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;

    iget-object v0, v0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;

    # invokes: Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->dismiss()V
    invoke-static {v0}, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->access$000(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;)V

    .line 115
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1$1;->this$2:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;

    iget-object v0, v0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;->this$1:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;

    iget-object v0, v0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;

    # getter for: Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->onLoggedIn:Ljava/lang/Runnable;
    invoke-static {v0}, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->access$500(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;)Ljava/lang/Runnable;

    move-result-object v0

    if-eqz v0, :cond_d0

    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1$1;->this$2:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;

    iget-object v0, v0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;->this$1:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;

    iget-object v0, v0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;

    # getter for: Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->onLoggedIn:Ljava/lang/Runnable;
    invoke-static {v0}, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->access$500(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_d0

    .line 117
    :cond_97
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1$1;->this$2:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;

    iget-object v0, v0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;->this$1:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;

    iget-object v0, v0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;->val$status:Landroid/widget/TextView;

    if-eqz v0, :cond_b7

    .line 118
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1$1;->this$2:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;

    iget-object v0, v0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;->this$1:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;

    iget-object v0, v0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;->val$status:Landroid/widget/TextView;

    iget-object v2, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1$1;->val$ferror:Ljava/lang/String;

    if-eqz v2, :cond_b2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_b2

    .line 119
    iget-object v2, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1$1;->val$ferror:Ljava/lang/String;

    goto :goto_b4

    .line 120
    :cond_b2
    const-string v2, "Login failed. Check the API token."

    .line 118
    :goto_b4
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 122
    :cond_b7
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1$1;->this$2:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;

    iget-object v0, v0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;->this$1:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;

    iget-object v0, v0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;

    # getter for: Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->access$300(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_d0

    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1$1;->this$2:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;

    iget-object v0, v0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;->this$1:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;

    iget-object v0, v0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;

    # getter for: Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->access$300(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/hardcover/HardcoverUi;->fullRefresh(Landroid/view/View;Z)V

    .line 124
    :cond_d0
    :goto_d0
    return-void

    .line 106
    :cond_d1
    :goto_d1
    return-void
.end method
