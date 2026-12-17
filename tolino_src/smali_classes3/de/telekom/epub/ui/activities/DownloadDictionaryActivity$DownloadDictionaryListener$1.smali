.class Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener$1;
.super Ljava/lang/Object;
.source "DownloadDictionaryActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->onCallFailed(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;

.field final synthetic val$fail:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;Ljava/lang/Throwable;)V
    .locals 0

    .line 272
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener$1;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener$1;->val$fail:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 276
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener$1;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->hideProgressDialog()V

    .line 277
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener$1;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    .line 282
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener$1;->val$fail:Ljava/lang/Throwable;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    .line 283
    instance-of v0, v0, Ljavax/net/ssl/SSLException;

    if-nez v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener$1;->val$fail:Ljava/lang/Throwable;

    instance-of v1, v0, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    if-nez v1, :cond_1

    instance-of v1, v0, Ljava/io/IOException;

    if-nez v1, :cond_1

    instance-of v1, v0, Ljava/net/SocketException;

    if-nez v1, :cond_1

    instance-of v1, v0, Ljava/net/SocketTimeoutException;

    if-eqz v1, :cond_0

    goto :goto_0

    .line 288
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener$1;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    new-instance v2, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener$1$1;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener$1$1;-><init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener$1;)V

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/dialog/DialogFactory;->createExceptionDialog(Ljava/lang/Throwable;Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 297
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    goto :goto_1

    .line 286
    :cond_1
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener$1;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    const/16 v1, 0x6f

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->showDialog(I)V

    :cond_2
    :goto_1
    return-void
.end method
