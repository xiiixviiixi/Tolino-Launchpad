.class Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;
.super Landroid/os/AsyncTask;
.source "DownloadDictionaryActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CompleteDownloadedDictionaryAsyncTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field private final compressedFilePath:Ljava/lang/String;

.field private final destinationFolderPath:Ljava/lang/String;

.field private final dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;Lde/telekom/epub/business/beans/BeanDictionaryInfo;Ljava/lang/String;Z)V
    .locals 0

    .line 46
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 43
    sget-object p1, Lde/telekom/epub/application/SDCardHelper;->FILE_DICTIONARIES:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->destinationFolderPath:Ljava/lang/String;

    .line 47
    iput-object p2, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    .line 48
    iput-object p3, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->compressedFilePath:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;)Ljava/lang/String;
    .locals 0

    .line 39
    iget-object p0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->compressedFilePath:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;)Ljava/lang/String;
    .locals 0

    .line 39
    iget-object p0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->destinationFolderPath:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;)Lde/telekom/epub/business/beans/BeanDictionaryInfo;
    .locals 0

    .line 39
    iget-object p0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    return-object p0
.end method

.method private backupDictionary()Ljava/io/File;
    .locals 4

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->destinationFolderPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 55
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 56
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 57
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "_temp"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 58
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 59
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 61
    :cond_0
    invoke-virtual {v1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    return-object v2
.end method

.method private cleanBackupDictionary(Ljava/io/File;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 68
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 69
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    :cond_0
    return-void
.end method

.method private restoreBackupDictionary(Ljava/io/File;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 185
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 186
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->destinationFolderPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 187
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 188
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 189
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 191
    :cond_0
    invoke-virtual {p1, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    :cond_1
    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Boolean;
    .locals 7

    .line 76
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 78
    iget-object p1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isUpdateAvailable()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 81
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->backupDictionary()Ljava/io/File;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    .line 84
    :goto_0
    iget-object v2, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->compressedFilePath:Ljava/lang/String;

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, ".zip"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    .line 85
    iget-object v2, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->compressedFilePath:Ljava/lang/String;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->destinationFolderPath:Ljava/lang/String;

    new-instance v5, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener;

    iget-object v6, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    invoke-direct {v5, v6, v0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener;-><init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$1;)V

    invoke-static {v2, v4, v3, v5}, Lde/telekom/epub/application/SDCardHelper;->decompressArchiveFile(Ljava/lang/String;Ljava/lang/String;ZLde/telekom/epub/application/SDCardHelper$DecompressionProgressChangedListener;)Z

    move-result v0

    goto :goto_1

    :cond_1
    const/4 v0, 0x1

    :goto_1
    if-eqz v0, :cond_4

    .line 89
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v0, v3}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setLocal(Z)V

    .line 90
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isUpdateAvailable()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 92
    iget-object v2, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getChecksumUpdate()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setChecksum(Ljava/lang/String;)V

    .line 93
    iget-object v2, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    const-string v3, ""

    invoke-virtual {v2, v3}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setChecksumUpdate(Ljava/lang/String;)V

    .line 95
    iget-object v2, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getFilenameUpdate()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setFilename(Ljava/lang/String;)V

    .line 96
    iget-object v2, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v2, v3}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setFilenameUpdate(Ljava/lang/String;)V

    .line 98
    iget-object v2, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getDownloadUrlUpdate()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setDownloadUrl(Ljava/lang/String;)V

    .line 99
    iget-object v2, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v2, v3}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setDownloadUrlUpdate(Ljava/lang/String;)V

    .line 101
    iget-object v2, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLastModifiedUpdate()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setLastModified(J)V

    .line 102
    iget-object v2, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    const-wide/16 v3, -0x1

    invoke-virtual {v2, v3, v4}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setLastModifiedUpdate(J)V

    .line 104
    iget-object v2, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getDownloadFileSizeUpdate()J

    move-result-wide v5

    invoke-virtual {v2, v5, v6}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setDownloadFileSize(J)V

    .line 105
    iget-object v2, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v2, v3, v4}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setDownloadFileSizeUpdate(J)V

    .line 107
    iget-object v2, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setUpdateAvailable(Z)V

    .line 108
    iget-object v2, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v2, v3}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setShouldShowUpdateDialog(Z)V

    .line 110
    :cond_2
    iget-object v2, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-static {v2, v0}, Lde/telekom/epub/business/DataFacade;->updateInfoForDownloadedDictionary(Lde/telekom/epub/business/beans/BeanDictionaryInfo;Z)V

    if-eqz p1, :cond_3

    .line 112
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->cleanBackupDictionary(Ljava/io/File;)V

    .line 114
    :cond_3
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_4
    if-eqz p1, :cond_5

    .line 117
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->restoreBackupDictionary(Ljava/io/File;)V

    .line 120
    :cond_5
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 39
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method protected onPostExecute(Ljava/lang/Boolean;)V
    .locals 2

    .line 126
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask$1;-><init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;Ljava/lang/Boolean;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 161
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 39
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->onPostExecute(Ljava/lang/Boolean;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 2

    .line 167
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 168
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask$2;-><init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
