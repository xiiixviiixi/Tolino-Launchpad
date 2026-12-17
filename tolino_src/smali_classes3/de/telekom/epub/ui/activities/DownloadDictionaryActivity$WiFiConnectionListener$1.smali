.class Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener$1;
.super Ljava/lang/Object;
.source "DownloadDictionaryActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;->onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;

.field final synthetic val$exception:Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 0

    .line 458
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener$1;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener$1;->val$exception:Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 462
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener$1;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->hideProgressDialog()V

    .line 464
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener$1;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 465
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener$1;->val$exception:Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener$1;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    new-instance v2, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener$WifiDialogPositiveButton;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener$1;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener$WifiDialogPositiveButton;-><init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$1;)V

    new-instance v3, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener$WifiDialogNegativeButton;

    iget-object v5, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener$1;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;

    invoke-direct {v3, v5, v4}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener$WifiDialogNegativeButton;-><init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$1;)V

    invoke-static {v0, v1, v2, v3}, Lde/telekom/epub/ui/dialog/DialogFactory;->createExceptionTwoButtonDialog(Ljava/lang/Throwable;Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 466
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 468
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener$1;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->access$502(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;Z)Z

    return-void
.end method
