.class Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;
.super Lde/telekom/epub/business/listener/BusinessBaseProgressListener;
.source "DownloadDictionaryActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DownloadDictionaryListener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lde/telekom/epub/business/listener/BusinessBaseProgressListener<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field private compressedFilePath:Ljava/lang/String;

.field private final dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;Lde/telekom/epub/business/beans/BeanDictionaryInfo;Ljava/lang/String;Z)V
    .locals 0

    .line 231
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    invoke-direct {p0}, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;-><init>()V

    const/4 p1, 0x0

    .line 228
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->compressedFilePath:Ljava/lang/String;

    .line 232
    iput-object p2, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    .line 233
    iput-object p3, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->compressedFilePath:Ljava/lang/String;

    return-void
.end method

.method private deleteAllOtherInterruptedDownloads(Lde/telekom/epub/business/beans/BeanDictionaryInfo;)V
    .locals 5

    .line 238
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_DICTIONARIES:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 240
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getFilename()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    .line 241
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_1

    .line 242
    aget-object v2, v0, v1

    .line 243
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "_tmpDownload"

    .line 244
    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 245
    invoke-virtual {v3, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 246
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private removeDictionaryResumeDownloadData()V
    .locals 1

    .line 332
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    .line 333
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefDictionaryResumeDownloadChecksum()V

    .line 334
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefDictionaryResumeDownloadLastModified()V

    return-void
.end method

.method private setDictionaryResumeDonwloadData()V
    .locals 6

    .line 339
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    .line 340
    iget-object v1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getChecksumUpdate()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    .line 342
    iget-object v1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getChecksum()Ljava/lang/String;

    move-result-object v1

    .line 344
    :cond_0
    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefDictionaryResumeDownloadChecksum(Ljava/lang/String;)V

    .line 346
    iget-object v1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLastModifiedUpdate()J

    move-result-wide v1

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-nez v5, :cond_1

    .line 348
    iget-object v1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLastModified()J

    move-result-wide v1

    .line 350
    :cond_1
    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefDictionaryResumeDownloadLastModified(J)V

    .line 352
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->deleteAllOtherInterruptedDownloads(Lde/telekom/epub/business/beans/BeanDictionaryInfo;)V

    return-void
.end method


# virtual methods
.method public onCallCanceled()V
    .locals 1

    .line 255
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->setDictionaryResumeDonwloadData()V

    .line 256
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->finish()V

    return-void
.end method

.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 270
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->setDictionaryResumeDonwloadData()V

    .line 271
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->access$402(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;Lde/telekom/epub/business/CommandCallBean;)Lde/telekom/epub/business/CommandCallBean;

    .line 272
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener$1;-><init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFinished(Ljava/lang/Boolean;)V
    .locals 4

    .line 309
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->access$402(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;Lde/telekom/epub/business/CommandCallBean;)Lde/telekom/epub/business/CommandCallBean;

    .line 310
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 311
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->removeDictionaryResumeDownloadData()V

    .line 313
    new-instance p1, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->compressedFilePath:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-direct {p1, v0, v1, v2, v3}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;-><init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;Lde/telekom/epub/business/beans/BeanDictionaryInfo;Ljava/lang/String;Z)V

    new-array v0, v3, [Ljava/lang/Void;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_0
    return-void
.end method

.method public bridge synthetic onCallFinished(Ljava/lang/Object;)V
    .locals 0

    .line 225
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->onCallFinished(Ljava/lang/Boolean;)V

    return-void
.end method

.method public onProgressChanged()V
    .locals 2

    .line 321
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener$2;-><init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
