.class Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;
.super Ljava/lang/Object;
.source "DownloadDictionaryActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "WiFiConnectionListener"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener$WifiDialogPositiveButton;,
        Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener$WifiDialogNegativeButton;
    }
.end annotation


# instance fields
.field private final dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;Lde/telekom/epub/business/beans/BeanDictionaryInfo;)V
    .locals 0

    .line 389
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 390
    iput-object p2, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    return-void
.end method

.method private getDestinationPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 397
    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 398
    array-length v1, p1

    add-int/lit8 v1, v1, -0x1

    aget-object p1, p1, v1

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    if-eqz p1, :cond_1

    .line 402
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_DICTIONARIES:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method private isDownloadResumePossible()Z
    .locals 8

    .line 434
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    .line 435
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefDictionaryResumeDownloadLastModified()J

    move-result-wide v1

    .line 436
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefDictionaryResumeDownloadChecksum()Ljava/lang/String;

    move-result-object v0

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-eqz v5, :cond_2

    if-eqz v0, :cond_2

    .line 438
    iget-object v5, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v5}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLastModifiedUpdate()J

    move-result-wide v5

    cmp-long v7, v5, v3

    if-nez v7, :cond_0

    .line 440
    iget-object v3, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLastModified()J

    move-result-wide v5

    :cond_0
    cmp-long v3, v1, v5

    if-nez v3, :cond_2

    .line 443
    iget-object v1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getChecksumUpdate()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    .line 445
    iget-object v1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getChecksum()Ljava/lang/String;

    move-result-object v1

    .line 447
    :cond_1
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method public hasNetworkConnection()V
    .locals 7

    .line 410
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getDownloadUrlUpdate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 411
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 412
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getDownloadUrl()Ljava/lang/String;

    move-result-object v0

    .line 414
    :cond_1
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;->getDestinationPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 416
    iget-object v3, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    const v4, 0x7f0e04f1

    .line 417
    invoke-virtual {v3, v4}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 416
    invoke-virtual {v3, v4}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->updateProgressDialogMessage(Ljava/lang/String;)V

    .line 418
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;->isDownloadResumePossible()Z

    move-result v3

    .line 419
    iget-object v4, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    new-instance v5, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;

    iget-object v6, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-direct {v5, v4, v6, v1, v2}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;-><init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;Lde/telekom/epub/business/beans/BeanDictionaryInfo;Ljava/lang/String;Z)V

    invoke-static {v0, v1, v5, v3, v2}, Lde/telekom/epub/business/ContentFacade;->downloadFileResumeAble(Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/business/listener/BusinessBaseProgressListener;ZZ)Lde/telekom/epub/business/CommandCallBean;

    move-result-object v0

    invoke-static {v4, v0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->access$402(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;Lde/telekom/epub/business/CommandCallBean;)Lde/telekom/epub/business/CommandCallBean;

    .line 422
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    invoke-static {v0, v2}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->access$502(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;Z)Z

    return-void
.end method

.method public onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 2

    .line 458
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener$1;-><init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
