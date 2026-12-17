.class Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2$1;
.super Landroid/os/AsyncTask;
.source "AccountMenuActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$2:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2;

.field final synthetic val$dialogInterface:Landroid/content/DialogInterface;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2;Landroid/content/DialogInterface;)V
    .locals 0

    .line 375
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2$1;->this$2:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2$1;->val$dialogInterface:Landroid/content/DialogInterface;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 375
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2$1;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 1

    .line 387
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 389
    :try_start_0
    new-instance p1, Lde/telekom/epub/business/commands/login/CommandLogout;

    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->getRefreshToken()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lde/telekom/epub/business/commands/login/CommandLogout;-><init>(Ljava/lang/String;)V

    .line 390
    invoke-virtual {p1}, Lde/telekom/epub/business/commands/login/CommandLogout;->execute()V

    .line 391
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2$1;->this$2:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2;->this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;->access$700(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 394
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 375
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2$1;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 0

    .line 401
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 402
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2$1;->this$2:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2;->this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->hideProgressDialog()V

    .line 403
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2$1;->this$2:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2;->this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->access$800(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 3

    .line 379
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2$1;->val$dialogInterface:Landroid/content/DialogInterface;

    invoke-interface {v0}, Landroid/content/DialogInterface;->dismiss()V

    .line 380
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2$1;->this$2:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2;->this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->showProgressDialog(ZZ)V

    return-void
.end method
