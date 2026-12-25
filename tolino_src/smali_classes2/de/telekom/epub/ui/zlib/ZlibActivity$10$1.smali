.class Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;
.super Ljava/lang/Object;
.source "ZlibActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/zlib/ZlibActivity$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$10;

.field final synthetic val$res:Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/zlib/ZlibActivity$10;Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 293
    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$10;

    iput-object p2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;->val$res:Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 296
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$10;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->busyLogin:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$1102(Lde/telekom/epub/ui/zlib/ZlibActivity;Z)Z

    .line 297
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$10;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$100(Lde/telekom/epub/ui/zlib/ZlibActivity;)Z

    move-result v0

    if-eqz v0, :cond_13

    return-void

    .line 298
    :cond_13
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$10;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->loginButton:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$1200(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lde/telekom/epub/ui/zlib/ZlibUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 299
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;->val$res:Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->error:Ljava/lang/String;

    if-eqz v0, :cond_60

    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;->val$res:Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->error:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_30

    goto :goto_60

    .line 313
    :cond_30
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$10;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->loginStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$1400(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_49

    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$10;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->loginStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$1400(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;->val$res:Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;

    iget-object v2, v2, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->error:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 314
    :cond_49
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$10;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$1500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_ed

    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$10;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$1500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/zlib/ZlibUi;->fullRefresh(Landroid/view/View;Z)V

    goto/16 :goto_ed

    .line 300
    :cond_60
    :goto_60
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$10;->val$app:Landroid/content/Context;

    iget-object v2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;->val$res:Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;

    iget-object v2, v2, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->userId:Ljava/lang/String;

    iget-object v3, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;->val$res:Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;

    iget-object v3, v3, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->userKey:Ljava/lang/String;

    iget-object v4, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$10;

    iget-object v4, v4, Lde/telekom/epub/ui/zlib/ZlibActivity$10;->val$email:Ljava/lang/String;

    invoke-static {v0, v2, v3, v4}, Lde/telekom/epub/ui/zlib/ZlibPrefs;->saveSession(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 301
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;->val$res:Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->base:Ljava/lang/String;

    if-eqz v0, :cond_8e

    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;->val$res:Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->base:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_8e

    .line 302
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$10;->val$app:Landroid/content/Context;

    iget-object v2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;->val$res:Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;

    iget-object v2, v2, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->base:Ljava/lang/String;

    invoke-static {v0, v2}, Lde/telekom/epub/ui/zlib/ZlibPrefs;->setBase(Landroid/content/Context;Ljava/lang/String;)V

    .line 304
    :cond_8e
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$10;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->passwordInput:Landroid/widget/EditText;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$1300(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/EditText;

    move-result-object v0

    const-string v2, ""

    if-eqz v0, :cond_a5

    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$10;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->passwordInput:Landroid/widget/EditText;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$1300(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 305
    :cond_a5
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$10;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->loginStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$1400(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_ba

    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$10;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->loginStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$1400(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 306
    :cond_ba
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$10;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->searchStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_d1

    .line 307
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$10;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->searchStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v2, "Signed in. Search for a book to download to /storage/sdcard1/Books."

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 310
    :cond_d1
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$10;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # invokes: Lde/telekom/epub/ui/zlib/ZlibActivity;->refreshPanel()V
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$700(Lde/telekom/epub/ui/zlib/ZlibActivity;)V

    .line 311
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$10;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$1500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_ed

    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$10;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$1500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/zlib/ZlibUi;->fullRefresh(Landroid/view/View;Z)V

    .line 316
    :cond_ed
    :goto_ed
    return-void
.end method
