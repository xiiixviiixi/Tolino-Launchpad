.class Lde/telekom/epub/ui/activities/menu/MenuActivity$EnableWifiAsyncTask;
.super Landroid/os/AsyncTask;
.source "MenuActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/MenuActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EnableWifiAsyncTask"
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
.field private switchOn:Z

.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/menu/MenuActivity;Z)V
    .locals 0

    .line 93
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$EnableWifiAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 94
    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$EnableWifiAsyncTask;->switchOn:Z

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 89
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity$EnableWifiAsyncTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 2

    .line 99
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 100
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$EnableWifiAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$300(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$400()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "EnableWifiAsyncTask pre setWifiEnabled("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$EnableWifiAsyncTask;->switchOn:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$EnableWifiAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$100(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/net/wifi/WifiManager;

    move-result-object p1

    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$EnableWifiAsyncTask;->switchOn:Z

    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    .line 102
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$EnableWifiAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$300(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$400()Ljava/lang/String;

    move-result-object p1

    const-string v0, "EnableWifiAsyncTask post setWifiEnabled("

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method protected onPreExecute()V
    .locals 3

    .line 108
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 109
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$EnableWifiAsyncTask;->switchOn:Z

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    .line 110
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$EnableWifiAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$000(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$EnableWifiAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$000(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/TextView;->getPaintFlags()I

    move-result v2

    or-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setPaintFlags(I)V

    .line 111
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$EnableWifiAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    const v1, 0x7f0e057e

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 112
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$EnableWifiAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$000(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 113
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$EnableWifiAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$000(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 115
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$EnableWifiAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$000(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    return-void
.end method
