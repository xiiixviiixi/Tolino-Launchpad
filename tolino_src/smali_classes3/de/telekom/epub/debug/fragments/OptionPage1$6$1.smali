.class Lde/telekom/epub/debug/fragments/OptionPage1$6$1;
.super Landroid/os/AsyncTask;
.source "OptionPage1.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/fragments/OptionPage1$6;->onClick(Landroid/view/View;)V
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
.field final synthetic this$1:Lde/telekom/epub/debug/fragments/OptionPage1$6;

.field final synthetic val$bugreportProcess:Ljava/lang/Process;

.field final synthetic val$button:Landroid/widget/Button;

.field final synthetic val$filename:Ljava/lang/String;

.field final synthetic val$view:Landroid/view/View;

.field final synthetic val$waitDialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/debug/fragments/OptionPage1$6;Ljava/lang/Process;Ljava/lang/String;Landroid/widget/Button;Landroid/view/View;Landroid/app/Dialog;)V
    .locals 0

    .line 185
    iput-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage1$6$1;->this$1:Lde/telekom/epub/debug/fragments/OptionPage1$6;

    iput-object p2, p0, Lde/telekom/epub/debug/fragments/OptionPage1$6$1;->val$bugreportProcess:Ljava/lang/Process;

    iput-object p3, p0, Lde/telekom/epub/debug/fragments/OptionPage1$6$1;->val$filename:Ljava/lang/String;

    iput-object p4, p0, Lde/telekom/epub/debug/fragments/OptionPage1$6$1;->val$button:Landroid/widget/Button;

    iput-object p5, p0, Lde/telekom/epub/debug/fragments/OptionPage1$6$1;->val$view:Landroid/view/View;

    iput-object p6, p0, Lde/telekom/epub/debug/fragments/OptionPage1$6$1;->val$waitDialog:Landroid/app/Dialog;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 185
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage1$6$1;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 4

    .line 188
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 190
    :try_start_0
    iget-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage1$6$1;->this$1:Lde/telekom/epub/debug/fragments/OptionPage1$6;

    iget-object p1, p1, Lde/telekom/epub/debug/fragments/OptionPage1$6;->this$0:Lde/telekom/epub/debug/fragments/OptionPage1;

    iget-object v0, p0, Lde/telekom/epub/debug/fragments/OptionPage1$6$1;->val$bugreportProcess:Ljava/lang/Process;

    new-instance v1, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/debug/fragments/OptionPage1$6$1;->val$filename:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lde/telekom/epub/debug/fragments/OptionPage1;->access$100(Lde/telekom/epub/debug/fragments/OptionPage1;Ljava/lang/Process;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 192
    invoke-static {p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 185
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage1$6$1;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 5

    .line 199
    iget-object v0, p0, Lde/telekom/epub/debug/fragments/OptionPage1$6$1;->val$button:Landroid/widget/Button;

    iget-object v1, p0, Lde/telekom/epub/debug/fragments/OptionPage1$6$1;->val$view:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lde/telekom/epub/debug/fragments/OptionPage1$6$1;->val$filename:Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const v3, 0x7f0e0426

    invoke-virtual {v1, v3, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 200
    iget-object v0, p0, Lde/telekom/epub/debug/fragments/OptionPage1$6$1;->val$waitDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 201
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    return-void
.end method
